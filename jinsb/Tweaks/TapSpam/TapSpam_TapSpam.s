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
	tbz	x16, #62, Ltmp2286
	brk	#0xc471
Ltmp2286:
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
Ltmp2287:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2287
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_handle_touches
lCPI1_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
lCPI1_1:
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
	sub	sp, sp, #384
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
	mov	x19, x0
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-152]
	bl	_objc_retain
	cbz	w20, LBB1_3
; %bb.1:
Ltmp3:
Lloh3:
	adrp	x0, _gLock@PAGE
Lloh4:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp4:
; %bb.2:
Lloh5:
	adrp	x8, _gShared@PAGE+16
Lloh6:
	ldr	x22, [x8, _gShared@PAGEOFF+16]
Ltmp5:
Lloh7:
	adrp	x0, _gLock@PAGE
Lloh8:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp6:
	b	LBB1_4
LBB1_3:
	mov	x22, #0                         ; =0x0
LBB1_4:
	mov	x0, x19
	bl	_objc_retain
Lloh9:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.933@PAGE
Lloh10:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.933@PAGEOFF]
Ltmp8:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp9:
; %bb.5:
Ltmp10:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp11:
; %bb.6:
	tbnz	w0, #0, LBB1_10
; %bb.7:
Lloh11:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh12:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp12:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp13:
; %bb.8:
Ltmp14:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp15:
; %bb.9:
	tbz	w0, #0, LBB1_64
LBB1_10:
	add	x8, sp, #160
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8]
	mov	x0, x19
	bl	_objc_retain
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.722@PAGE
Lloh14:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.722@PAGEOFF]
Ltmp17:
	add	x2, sp, #160
	add	x3, sp, #232
	mov	x0, x19
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	str	w20, [sp, #12]                  ; 4-byte Folded Spill
	bl	_objc_msgSend
Ltmp18:
; %bb.11:
	mov	x24, x0
	cbz	x0, LBB1_35
; %bb.12:
	str	xzr, [sp, #16]                  ; 8-byte Folded Spill
	mov	x20, #0                         ; =0x0
	ldr	x8, [sp, #176]
	ldr	x23, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.935@PAGE
LBB1_13:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_14 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.935@PAGEOFF]
LBB1_14:                                ;   Parent Loop BB1_13 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB1_16
; %bb.15:                               ;   in Loop: Header=BB1_14 Depth=2
Ltmp20:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp21:
LBB1_16:                                ;   in Loop: Header=BB1_14 Depth=2
	ldr	x8, [sp, #168]
	add	x8, x8, x21, lsl #3
	ldr	x26, [x8]
	mov	x0, x26
	bl	_objc_retain
	cbz	x26, LBB1_21
; %bb.17:                               ;   in Loop: Header=BB1_14 Depth=2
Ltmp23:
	mov	x0, x26
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp24:
; %bb.18:                               ;   in Loop: Header=BB1_14 Depth=2
	mov	x28, x0
	cbz	x0, LBB1_22
; %bb.19:                               ;   in Loop: Header=BB1_14 Depth=2
Ltmp25:
	mov	x0, x28
	mov	x1, x25
	bl	_objc_msgSend
Ltmp26:
; %bb.20:                               ;   in Loop: Header=BB1_14 Depth=2
	mov	x27, x0
	b	LBB1_23
LBB1_21:                                ;   in Loop: Header=BB1_14 Depth=2
	mov	x27, #0                         ; =0x0
	b	LBB1_24
LBB1_22:                                ;   in Loop: Header=BB1_14 Depth=2
	mov	x27, #0                         ; =0x0
LBB1_23:                                ;   in Loop: Header=BB1_14 Depth=2
Ltmp28:
	mov	x0, x28
	bl	_objc_release
Ltmp29:
LBB1_24:                                ;   in Loop: Header=BB1_14 Depth=2
	cbz	x20, LBB1_26
; %bb.25:                               ;   in Loop: Header=BB1_14 Depth=2
	cbnz	x22, LBB1_27
	b	LBB1_28
LBB1_26:                                ;   in Loop: Header=BB1_14 Depth=2
	mov	x0, x26
	bl	_objc_retain
	str	x27, [sp, #16]                  ; 8-byte Folded Spill
	mov	x20, x26
	cbz	x22, LBB1_28
LBB1_27:                                ;   in Loop: Header=BB1_14 Depth=2
	cmp	x27, x22
	b.eq	LBB1_32
LBB1_28:                                ;   in Loop: Header=BB1_14 Depth=2
Ltmp30:
	mov	x0, x26
	bl	_objc_release
Ltmp31:
; %bb.29:                               ;   in Loop: Header=BB1_14 Depth=2
	add	x21, x21, #1
	cmp	x24, x21
	b.ne	LBB1_14
; %bb.30:                               ;   in Loop: Header=BB1_13 Depth=1
Ltmp32:
	add	x2, sp, #160
	add	x3, sp, #232
	mov	x0, x19
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp33:
; %bb.31:                               ;   in Loop: Header=BB1_13 Depth=1
	mov	x24, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.935@PAGE
	cbnz	x0, LBB1_13
	b	LBB1_36
LBB1_32:
Ltmp35:
	mov	x0, x19
	bl	_objc_release
Ltmp36:
; %bb.33:
Ltmp37:
	mov	x0, x20
	bl	_objc_release
Ltmp38:
; %bb.34:
	str	x22, [sp, #16]                  ; 8-byte Folded Spill
	mov	x20, x26
	b	LBB1_37
LBB1_35:
	str	xzr, [sp, #16]                  ; 8-byte Folded Spill
	mov	x20, #0                         ; =0x0
LBB1_36:
Ltmp39:
	mov	x0, x19
	bl	_objc_release
Ltmp40:
LBB1_37:
Ltmp41:
	mov	x0, x19
	bl	_objc_release
Ltmp42:
; %bb.38:
	cbz	x20, LBB1_100
; %bb.39:
	stp	xzr, xzr, [sp, #144]
	mov	x0, x20
	bl	_objc_retain
Ltmp43:
Lloh15:
	adrp	x0, _gLock@PAGE
Lloh16:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp44:
; %bb.40:
Lloh17:
	adrp	x25, _gShared@PAGE+64
Lloh18:
	add	x25, x25, _gShared@PAGEOFF+64
	ldp	d8, d9, [x25]
	ldp	w23, w24, [x25, #16]
	ldp	d10, d11, [x25, #24]
	ldr	w22, [x25, #56]
Ltmp45:
Lloh19:
	adrp	x0, _gLock@PAGE
Lloh20:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp46:
; %bb.41:
	mov	w21, #0                         ; =0x0
	cbz	w22, LBB1_52
; %bb.42:
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.le	LBB1_52
; %bb.43:
	fcmp	d9, d0
	b.le	LBB1_52
; %bb.44:
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.937@PAGE
Lloh22:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.937@PAGEOFF]
Ltmp47:
	mov	x0, x20
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp48:
; %bb.45:
	mov.16b	v4, v0
	mov.16b	v5, v1
	fmov	x8, d5
	fmov	x9, d4
	and	x9, x9, #0x7fffffffffffffff
	and	x8, x8, #0x7fffffffffffffff
	mov	x10, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x10
	cset	w8, gt
	cmp	x9, x10
	b.gt	LBB1_47
; %bb.46:
	tbz	w8, #0, LBB1_50
LBB1_47:
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.939@PAGE
Lloh24:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.939@PAGEOFF]
Ltmp50:
	mov	x0, x20
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp51:
; %bb.48:
	mov.16b	v4, v0
	mov.16b	v5, v1
	mov	w21, #0                         ; =0x0
	fmov	x8, d5
	fmov	x9, d4
	and	x9, x9, #0x7fffffffffffffff
	and	x8, x8, #0x7fffffffffffffff
	mov	x10, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x10
	cset	w8, gt
	cmp	x9, x10
	b.gt	LBB1_52
; %bb.49:
	tbnz	w8, #0, LBB1_52
LBB1_50:
	str	xzr, [sp, #232]
	str	xzr, [sp, #160]
Ltmp53:
	add	x2, sp, #232
	add	x3, sp, #160
	add	x4, sp, #152
	add	x5, sp, #144
	mov	x0, x24
	mov	x1, x23
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_ti_window_local_to_natural
Ltmp54:
; %bb.51:
	ldr	x8, [sp, #152]
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405312        ; =0x7ff0000000000000
	cmp	x8, x9
	ldr	d0, [sp, #144]
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	ccmp	x8, x9, #0, lt
	cset	w21, lt
LBB1_52:
Ltmp56:
	mov	x0, x20
	bl	_objc_release
Ltmp57:
; %bb.53:
	ldr	w8, [sp, #12]                   ; 4-byte Folded Reload
	cmp	w8, #1
	b.eq	LBB1_65
; %bb.54:
	cbnz	w8, LBB1_71
; %bb.55:
	tbz	w21, #0, LBB1_99
; %bb.56:
Ltmp80:
Lloh25:
	adrp	x0, _gLock@PAGE
Lloh26:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp81:
; %bb.57:
Ltmp82:
Lloh27:
	adrp	x0, _gShared@PAGE
Lloh28:
	add	x0, x0, _gShared@PAGEOFF
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_tsp_gate_begin
Ltmp83:
; %bb.58:
	cbz	w0, LBB1_86
; %bb.59:
Lloh29:
	adrp	x8, _gShared@PAGE+56
Lloh30:
	add	x8, x8, _gShared@PAGEOFF+56
	ldr	w9, [x8, #152]
	add	w22, w9, #1
	str	w22, [x8, #152]
	str	xzr, [x8]
	ldp	d1, d0, [sp, #144]
	stp	d0, d1, [x8, #88]
	stp	d0, d1, [x8, #104]
	ldur	q2, [x8, #72]
	mov.d	v0[1], v1[0]
	fsub.2d	v0, v2, v0
	stur	q0, [x8, #120]
Ltmp84:
Lloh31:
	adrp	x0, _gLock@PAGE
Lloh32:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp85:
; %bb.60:
Lloh33:
	adrp	x8, _gPassThrough@PAGE
Lloh34:
	add	x8, x8, _gPassThrough@PAGEOFF
	mov	w9, #1                          ; =0x1
	stlr	w9, [x8]
	ldp	d9, d8, [sp, #144]
Ltmp86:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp87:
; %bb.61:
	mov	x21, x0
	add	x8, sp, #88
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #88]
Lloh35:
	adrp	x9, lCPI1_0@PAGE
Lloh36:
	ldr	d0, [x9, lCPI1_0@PAGEOFF]
	str	d0, [sp, #96]
	add	x8, x8, #16
	adrp	x16, ___tsp_handle_touches_block_invoke@PAGE
	add	x16, x16, ___tsp_handle_touches_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh37:
	adrp	x8, "___block_descriptor_52_e5_v8?0l"@PAGE
Lloh38:
	add	x8, x8, "___block_descriptor_52_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #104]
	str	w22, [sp, #136]
	stp	d8, d9, [sp, #120]
Ltmp88:
	add	x0, sp, #88
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp89:
; %bb.62:
	mov	x22, x0
	mov	x0, x21
	mov	x1, x22
	bl	_dispatch_async
Ltmp91:
	mov	x0, x22
	bl	_objc_release
Ltmp92:
; %bb.63:
Ltmp93:
	mov	x0, x21
	bl	_objc_release
Ltmp94:
	b	LBB1_99
LBB1_64:
	mov	x0, x19
	bl	_objc_release
	b	LBB1_100
LBB1_65:
	cbz	w21, LBB1_99
; %bb.66:
Ltmp58:
Lloh39:
	adrp	x0, _gLock@PAGE
Lloh40:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp59:
; %bb.67:
Ltmp60:
Lloh41:
	adrp	x23, _gShared@PAGE
Lloh42:
	add	x23, x23, _gShared@PAGEOFF
	mov	x0, x23
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_tsp_gate_move
Ltmp61:
; %bb.68:
	cbz	w0, LBB1_70
; %bb.69:
	ldp	d1, d0, [sp, #144]
Lloh43:
	adrp	x8, _gShared@PAGE+60
Lloh44:
	add	x8, x8, _gShared@PAGEOFF+60
	stur	d0, [x8, #100]
	stur	d1, [x8, #108]
	ldr	w8, [x8]
	cbz	w8, LBB1_87
LBB1_70:
Ltmp77:
Lloh45:
	adrp	x0, _gLock@PAGE
Lloh46:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp78:
	b	LBB1_99
LBB1_71:
	mov	x25, x8
	str	wzr, [sp, #232]
Ltmp98:
Lloh47:
	adrp	x0, _gLock@PAGE
Lloh48:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp99:
; %bb.72:
Lloh49:
	adrp	x0, _gShared@PAGE
Lloh50:
	add	x0, x0, _gShared@PAGEOFF
	ldp	w22, w24, [x0, #56]
	cmp	w25, #3
	cset	w2, eq
Ltmp100:
	add	x3, sp, #232
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_tsp_gate_end
Ltmp101:
; %bb.73:
	cbz	w0, LBB1_85
; %bb.74:
	cbz	w21, LBB1_76
; %bb.75:
	ldp	d1, d0, [sp, #144]
Lloh51:
	adrp	x8, _gShared@PAGE+160
Lloh52:
	add	x8, x8, _gShared@PAGEOFF+160
	stp	d0, d1, [x8]
LBB1_76:
Lloh53:
	adrp	x8, _gShared@PAGE+56
Lloh54:
	add	x8, x8, _gShared@PAGEOFF+56
	ldr	w23, [x8, #152]
	str	wzr, [x8]
Ltmp102:
Lloh55:
	adrp	x0, _gLock@PAGE
Lloh56:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp103:
; %bb.77:
	ldr	w8, [sp, #232]
	orr	w8, w24, w8
	cbnz	w8, LBB1_79
; %bb.78:
Lloh57:
	adrp	x8, _gPassThrough@PAGE
Lloh58:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
LBB1_79:
Lloh59:
	adrp	x8, l__unnamed_cfstring_.926@PAGE
Lloh60:
	add	x8, x8, l__unnamed_cfstring_.926@PAGEOFF
Lloh61:
	adrp	x9, l__unnamed_cfstring_.929@PAGE
Lloh62:
	add	x9, x9, l__unnamed_cfstring_.929@PAGEOFF
	cmp	w22, #0
	csel	x8, x9, x8, eq
Lloh63:
	adrp	x9, l__unnamed_cfstring_.923@PAGE
Lloh64:
	add	x9, x9, l__unnamed_cfstring_.923@PAGEOFF
	cmp	w25, #3
	csel	x21, x9, x8, eq
	mov	x0, x21
	bl	_objc_retain
Ltmp104:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp105:
; %bb.80:
	mov	x22, x0
	add	x8, sp, #24
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #24]
Lloh65:
	adrp	x9, lCPI1_1@PAGE
Lloh66:
	ldr	d0, [x9, lCPI1_1@PAGEOFF]
	str	d0, [sp, #32]
	add	x8, x8, #16
	adrp	x16, ___tsp_handle_touches_block_invoke_2@PAGE
	add	x16, x16, ___tsp_handle_touches_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh67:
	adrp	x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGE
Lloh68:
	add	x8, x8, "___block_descriptor_44_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #40]
	str	w23, [sp, #64]
	mov	x0, x21
	bl	_objc_retain
	str	x21, [sp, #56]
Ltmp106:
	add	x0, sp, #24
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp107:
; %bb.81:
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	_dispatch_async
Ltmp109:
	mov	x0, x23
	bl	_objc_release
Ltmp110:
; %bb.82:
Ltmp111:
	mov	x0, x22
	bl	_objc_release
Ltmp112:
; %bb.83:
	ldr	x0, [sp, #56]
Ltmp113:
	bl	_objc_release
Ltmp114:
; %bb.84:
Ltmp115:
	mov	x0, x21
	bl	_objc_release
Ltmp116:
	b	LBB1_99
LBB1_85:
Ltmp117:
Lloh69:
	adrp	x0, _gLock@PAGE
Lloh70:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp118:
	b	LBB1_99
LBB1_86:
Ltmp95:
Lloh71:
	adrp	x0, _gLock@PAGE
Lloh72:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp96:
	b	LBB1_99
LBB1_87:
	adrp	x8, _gShared@PAGE+56
	ldr	w9, [x8, _gShared@PAGEOFF+56]
	cbnz	w9, LBB1_90
; %bb.88:
Lloh73:
	adrp	x9, _gShared@PAGE+144
Lloh74:
	add	x9, x9, _gShared@PAGEOFF+144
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
	b.le	LBB1_70
; %bb.89:
	mov	w9, #1                          ; =0x1
	str	w9, [x8, _gShared@PAGEOFF+56]
LBB1_90:
	ldr	w22, [x25, #16]
	ldp	d9, d10, [x25]
	ldp	d12, d11, [x25, #112]
	ldr	d0, [x25, #136]
	fcmp	d0, #0.0
	mov	x8, #4634766966517661696        ; =0x4052000000000000
	fmov	d1, x8
	fcsel	d8, d0, d1, gt
Ltmp62:
Lloh75:
	adrp	x0, _gLock@PAGE
Lloh76:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp63:
; %bb.91:
	str	xzr, [sp, #232]
	str	xzr, [sp, #160]
Ltmp65:
	add	x1, sp, #232
	add	x2, sp, #160
	mov	x0, x22
	mov.16b	v0, v9
	mov.16b	v1, v10
	bl	_ti_logical_size
Ltmp66:
; %bb.92:
	stp	xzr, xzr, [sp, #72]
	ldp	d1, d0, [sp, #144]
	fadd	d0, d12, d0
	fadd	d1, d11, d1
	ldr	d2, [sp, #232]
	ldr	d3, [sp, #160]
Ltmp68:
	add	x0, sp, #80
	add	x1, sp, #72
	mov.16b	v4, v8
	bl	_tsp_clamp_button_center
Ltmp69:
; %bb.93:
Ltmp70:
Lloh77:
	adrp	x0, _gLock@PAGE
Lloh78:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp71:
; %bb.94:
	ldr	w8, [x23]
	cmp	w8, #0
	ldr	w8, [x23, #56]
	ccmp	w8, #0, #4, ne
	cset	w21, ne
	b.eq	LBB1_96
; %bb.95:
	ldp	d1, d0, [sp, #72]
Lloh79:
	adrp	x8, _gShared@PAGE+128
Lloh80:
	add	x8, x8, _gShared@PAGEOFF+128
	stp	d0, d1, [x8]
LBB1_96:
Ltmp72:
Lloh81:
	adrp	x0, _gLock@PAGE
Lloh82:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp73:
; %bb.97:
	cbz	w21, LBB1_99
; %bb.98:
Ltmp74:
	bl	_tsp_schedule_drag_layout
Ltmp75:
LBB1_99:
Ltmp120:
	mov	x0, x20
	bl	_objc_release
Ltmp121:
LBB1_100:
Ltmp122:
	mov	x0, x19
	bl	_objc_release
Ltmp123:
; %bb.101:
	ldur	x8, [x29, #-152]
Lloh83:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh84:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh85:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_103
; %bb.102:
	add	sp, sp, #384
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
LBB1_103:
	bl	___stack_chk_fail
LBB1_104:
Ltmp67:
	b	LBB1_126
LBB1_105:
Ltmp64:
	b	LBB1_126
LBB1_106:
Ltmp76:
	b	LBB1_126
LBB1_107:
Ltmp90:
	b	LBB1_126
LBB1_108:
Ltmp52:
	cmp	w1, #1
	b.ne	LBB1_126
; %bb.109:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB1_52
LBB1_110:
Ltmp108:
	b	LBB1_126
LBB1_111:
Ltmp79:
	b	LBB1_126
LBB1_112:
Ltmp97:
	b	LBB1_126
LBB1_113:
Ltmp49:
	cmp	w1, #1
	b.ne	LBB1_126
; %bb.114:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_47
LBB1_115:
Ltmp34:
	b	LBB1_124
LBB1_116:
Ltmp119:
	b	LBB1_126
LBB1_117:
Ltmp19:
	b	LBB1_121
LBB1_118:
Ltmp55:
	b	LBB1_126
LBB1_119:
Ltmp7:
	b	LBB1_126
LBB1_120:
Ltmp16:
	str	w20, [sp, #12]                  ; 4-byte Folded Spill
LBB1_121:
	str	xzr, [sp, #16]                  ; 8-byte Folded Spill
	mov	x20, #0                         ; =0x0
	b	LBB1_124
LBB1_122:
Ltmp22:
	b	LBB1_124
LBB1_123:
Ltmp27:
LBB1_124:
	cmp	w1, #1
	b.ne	LBB1_126
; %bb.125:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_37
LBB1_126:
	cmp	w1, #1
	b.ne	LBB1_129
; %bb.127:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_100
LBB1_128:
Ltmp124:
LBB1_129:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpAdd	Lloh3, Lloh4
	.loh AdrpAdd	Lloh7, Lloh8
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpAdd	Lloh31, Lloh32
	.loh AdrpAdd	Lloh29, Lloh30
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpAdd	Lloh37, Lloh38
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpAdd	Lloh39, Lloh40
	.loh AdrpAdd	Lloh41, Lloh42
	.loh AdrpAdd	Lloh43, Lloh44
	.loh AdrpAdd	Lloh45, Lloh46
	.loh AdrpAdd	Lloh47, Lloh48
	.loh AdrpAdd	Lloh49, Lloh50
	.loh AdrpAdd	Lloh51, Lloh52
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpAdd	Lloh53, Lloh54
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpAdd	Lloh63, Lloh64
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpAdd	Lloh59, Lloh60
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpAdd	Lloh69, Lloh70
	.loh AdrpAdd	Lloh71, Lloh72
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpAdd	Lloh75, Lloh76
	.loh AdrpAdd	Lloh77, Lloh78
	.loh AdrpAdd	Lloh79, Lloh80
	.loh AdrpAdd	Lloh81, Lloh82
	.loh AdrpLdrGotLdr	Lloh83, Lloh84, Lloh85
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
	.uleb128 Ltmp8-Ltmp6                    ;   Call between Ltmp6 and Ltmp8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp8-Lfunc_begin1             ; >> Call Site 4 <<
	.uleb128 Ltmp15-Ltmp8                   ;   Call between Ltmp8 and Ltmp15
	.uleb128 Ltmp16-Lfunc_begin1            ;     jumps to Ltmp16
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp17-Ltmp15                  ;   Call between Ltmp15 and Ltmp17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp17-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp18-Ltmp17                  ;   Call between Ltmp17 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin1            ;     jumps to Ltmp19
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp20-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin1            ;     jumps to Ltmp22
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp21-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp23-Ltmp21                  ;   Call between Ltmp21 and Ltmp23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp23-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp26-Ltmp23                  ;   Call between Ltmp23 and Ltmp26
	.uleb128 Ltmp27-Lfunc_begin1            ;     jumps to Ltmp27
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp28-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp29-Ltmp28                  ;   Call between Ltmp28 and Ltmp29
	.uleb128 Ltmp124-Lfunc_begin1           ;     jumps to Ltmp124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp29-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp30-Ltmp29                  ;   Call between Ltmp29 and Ltmp30
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp30-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp31-Ltmp30                  ;   Call between Ltmp30 and Ltmp31
	.uleb128 Ltmp124-Lfunc_begin1           ;     jumps to Ltmp124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp32-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp33-Ltmp32                  ;   Call between Ltmp32 and Ltmp33
	.uleb128 Ltmp34-Lfunc_begin1            ;     jumps to Ltmp34
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp35-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp42-Ltmp35                  ;   Call between Ltmp35 and Ltmp42
	.uleb128 Ltmp124-Lfunc_begin1           ;     jumps to Ltmp124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp42-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Ltmp43-Ltmp42                  ;   Call between Ltmp42 and Ltmp43
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin1            ; >> Call Site 16 <<
	.uleb128 Ltmp46-Ltmp43                  ;   Call between Ltmp43 and Ltmp46
	.uleb128 Ltmp55-Lfunc_begin1            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp47-Lfunc_begin1            ; >> Call Site 17 <<
	.uleb128 Ltmp48-Ltmp47                  ;   Call between Ltmp47 and Ltmp48
	.uleb128 Ltmp49-Lfunc_begin1            ;     jumps to Ltmp49
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp50-Lfunc_begin1            ; >> Call Site 18 <<
	.uleb128 Ltmp51-Ltmp50                  ;   Call between Ltmp50 and Ltmp51
	.uleb128 Ltmp52-Lfunc_begin1            ;     jumps to Ltmp52
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp53-Lfunc_begin1            ; >> Call Site 19 <<
	.uleb128 Ltmp54-Ltmp53                  ;   Call between Ltmp53 and Ltmp54
	.uleb128 Ltmp55-Lfunc_begin1            ;     jumps to Ltmp55
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp56-Lfunc_begin1            ; >> Call Site 20 <<
	.uleb128 Ltmp57-Ltmp56                  ;   Call between Ltmp56 and Ltmp57
	.uleb128 Ltmp124-Lfunc_begin1           ;     jumps to Ltmp124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin1            ; >> Call Site 21 <<
	.uleb128 Ltmp85-Ltmp80                  ;   Call between Ltmp80 and Ltmp85
	.uleb128 Ltmp97-Lfunc_begin1            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp86-Lfunc_begin1            ; >> Call Site 22 <<
	.uleb128 Ltmp89-Ltmp86                  ;   Call between Ltmp86 and Ltmp89
	.uleb128 Ltmp90-Lfunc_begin1            ;     jumps to Ltmp90
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp91-Lfunc_begin1            ; >> Call Site 23 <<
	.uleb128 Ltmp94-Ltmp91                  ;   Call between Ltmp91 and Ltmp94
	.uleb128 Ltmp124-Lfunc_begin1           ;     jumps to Ltmp124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp94-Lfunc_begin1            ; >> Call Site 24 <<
	.uleb128 Ltmp58-Ltmp94                  ;   Call between Ltmp94 and Ltmp58
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin1            ; >> Call Site 25 <<
	.uleb128 Ltmp78-Ltmp58                  ;   Call between Ltmp58 and Ltmp78
	.uleb128 Ltmp79-Lfunc_begin1            ;     jumps to Ltmp79
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp98-Lfunc_begin1            ; >> Call Site 26 <<
	.uleb128 Ltmp103-Ltmp98                 ;   Call between Ltmp98 and Ltmp103
	.uleb128 Ltmp119-Lfunc_begin1           ;     jumps to Ltmp119
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp103-Lfunc_begin1           ; >> Call Site 27 <<
	.uleb128 Ltmp104-Ltmp103                ;   Call between Ltmp103 and Ltmp104
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp104-Lfunc_begin1           ; >> Call Site 28 <<
	.uleb128 Ltmp105-Ltmp104                ;   Call between Ltmp104 and Ltmp105
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp105-Lfunc_begin1           ; >> Call Site 29 <<
	.uleb128 Ltmp106-Ltmp105                ;   Call between Ltmp105 and Ltmp106
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin1           ; >> Call Site 30 <<
	.uleb128 Ltmp107-Ltmp106                ;   Call between Ltmp106 and Ltmp107
	.uleb128 Ltmp108-Lfunc_begin1           ;     jumps to Ltmp108
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp109-Lfunc_begin1           ; >> Call Site 31 <<
	.uleb128 Ltmp116-Ltmp109                ;   Call between Ltmp109 and Ltmp116
	.uleb128 Ltmp124-Lfunc_begin1           ;     jumps to Ltmp124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin1           ; >> Call Site 32 <<
	.uleb128 Ltmp118-Ltmp117                ;   Call between Ltmp117 and Ltmp118
	.uleb128 Ltmp119-Lfunc_begin1           ;     jumps to Ltmp119
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp95-Lfunc_begin1            ; >> Call Site 33 <<
	.uleb128 Ltmp96-Ltmp95                  ;   Call between Ltmp95 and Ltmp96
	.uleb128 Ltmp97-Lfunc_begin1            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp62-Lfunc_begin1            ; >> Call Site 34 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin1            ;     jumps to Ltmp64
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp65-Lfunc_begin1            ; >> Call Site 35 <<
	.uleb128 Ltmp66-Ltmp65                  ;   Call between Ltmp65 and Ltmp66
	.uleb128 Ltmp67-Lfunc_begin1            ;     jumps to Ltmp67
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp68-Lfunc_begin1            ; >> Call Site 36 <<
	.uleb128 Ltmp75-Ltmp68                  ;   Call between Ltmp68 and Ltmp75
	.uleb128 Ltmp76-Lfunc_begin1            ;     jumps to Ltmp76
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp120-Lfunc_begin1           ; >> Call Site 37 <<
	.uleb128 Ltmp123-Ltmp120                ;   Call between Ltmp120 and Ltmp123
	.uleb128 Ltmp124-Lfunc_begin1           ;     jumps to Ltmp124
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin1           ; >> Call Site 38 <<
	.uleb128 Lfunc_end1-Ltmp123             ;   Call between Ltmp123 and Lfunc_end1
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
Ltmp2288:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2288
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
Ltmp125:
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	bl	_tsp_handle_touches
Ltmp126:
LBB2_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2289
	brk	#0xc471
Ltmp2289:
	b	_objc_release
LBB2_2:
Ltmp127:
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
	.uleb128 Ltmp125-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp125
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp125-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp126-Ltmp125                ;   Call between Ltmp125 and Ltmp126
	.uleb128 Ltmp127-Lfunc_begin2           ;     jumps to Ltmp127
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp126-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp126             ;   Call between Ltmp126 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2290:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2290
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
Ltmp128:
	mov	x0, x19
	mov	w1, #2                          ; =0x2
	bl	_tsp_handle_touches
Ltmp129:
LBB3_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2291
	brk	#0xc471
Ltmp2291:
	b	_objc_release
LBB3_2:
Ltmp130:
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
	.uleb128 Ltmp128-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp128
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp129-Ltmp128                ;   Call between Ltmp128 and Ltmp129
	.uleb128 Ltmp130-Lfunc_begin3           ;     jumps to Ltmp130
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp129-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp129             ;   Call between Ltmp129 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2292:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2292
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
Ltmp131:
	mov	x0, x19
	mov	w1, #3                          ; =0x3
	bl	_tsp_handle_touches
Ltmp132:
LBB4_1:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2293
	brk	#0xc471
Ltmp2293:
	b	_objc_release
LBB4_2:
Ltmp133:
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
	.uleb128 Ltmp131-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp131
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp131-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp132-Ltmp131                ;   Call between Ltmp131 and Ltmp132
	.uleb128 Ltmp133-Lfunc_begin4           ;     jumps to Ltmp133
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp132-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp132             ;   Call between Ltmp132 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2294:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2294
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
Lloh86:
	adrp	x8, _gPassThrough@PAGE
Lloh87:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB5_2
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
Ltmp134:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v3, v2
	bl	_tsp_point_in_button
Ltmp135:
; %bb.5:
	cmp	w0, #0
	cset	w20, ne
	b	LBB5_3
LBB5_6:
Ltmp136:
	cmp	w1, #1
	b.ne	LBB5_8
; %bb.7:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB5_2
LBB5_8:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh86, Lloh87
	.loh AdrpAdd	Lloh90, Lloh91
	.loh AdrpAdd	Lloh88, Lloh89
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
	.uleb128 Ltmp134-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp134
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp134-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp135-Ltmp134                ;   Call between Ltmp134 and Ltmp135
	.uleb128 Ltmp136-Lfunc_begin5           ;     jumps to Ltmp136
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp135             ;   Call between Ltmp135 and Lfunc_end5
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
Ltmp2295:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2295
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
Lloh92:
	adrp	x8, _gPassThrough@PAGE
Lloh93:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB6_7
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
	b.mi	LBB6_7
; %bb.2:
Ltmp137:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v3, v2
	bl	_tsp_point_in_button
Ltmp138:
; %bb.3:
	cbz	w0, LBB6_7
; %bb.4:
	mov	x0, x20
	bl	_objc_retain
	b	LBB6_8
LBB6_5:
Ltmp139:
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
	tbz	x16, #62, Ltmp2296
	brk	#0xc471
Ltmp2296:
	b	_objc_autoreleaseReturnValue
LBB6_9:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh92, Lloh93
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpAdd	Lloh94, Lloh95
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
	.uleb128 Ltmp137-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp137
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp137-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp138-Ltmp137                ;   Call between Ltmp137 and Ltmp138
	.uleb128 Ltmp139-Lfunc_begin6           ;     jumps to Ltmp139
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp138-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Lfunc_end6-Ltmp138             ;   Call between Ltmp138 and Lfunc_end6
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
Ltmp2297:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2297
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
Lloh98:
	adrp	x8, _gPassThrough@PAGE
Lloh99:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB7_2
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
Ltmp140:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v3, v2
	bl	_tsp_point_in_button
Ltmp141:
; %bb.5:
	cmp	w0, #0
	cset	w20, ne
	b	LBB7_3
LBB7_6:
Ltmp142:
	cmp	w1, #1
	b.ne	LBB7_8
; %bb.7:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_2
LBB7_8:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh98, Lloh99
	.loh AdrpAdd	Lloh102, Lloh103
	.loh AdrpAdd	Lloh100, Lloh101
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
	.uleb128 Ltmp140-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp140
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp140-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp141-Ltmp140                ;   Call between Ltmp140 and Ltmp141
	.uleb128 Ltmp142-Lfunc_begin7           ;     jumps to Ltmp142
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp141-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Lfunc_end7-Ltmp141             ;   Call between Ltmp141 and Lfunc_end7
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
Ltmp2298:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2298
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
Lloh104:
	adrp	x8, _gPassThrough@PAGE
Lloh105:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB8_10
; %bb.1:
Lloh106:
	adrp	x8, _gTSShapeAtomic@PAGE
Lloh107:
	add	x8, x8, _gTSShapeAtomic@PAGEOFF
	ldar	w0, [x8]
Lloh108:
	adrp	x8, _gTSSizeMilliPt@PAGE
Lloh109:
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
Ltmp143:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v3, v2
	bl	_tsp_point_in_button
Ltmp144:
; %bb.3:
	cbz	w0, LBB8_10
; %bb.4:
Lloh110:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh111:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x20, x8, [sp]
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp146:
	mov	x0, sp
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x19
	bl	_objc_msgSendSuper2
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp147:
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
Ltmp148:
	b	LBB8_8
LBB8_7:
Ltmp145:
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
	tbz	x16, #62, Ltmp2299
	brk	#0xc471
Ltmp2299:
	b	_objc_autoreleaseReturnValue
LBB8_12:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh104, Lloh105
	.loh AdrpAdd	Lloh108, Lloh109
	.loh AdrpAdd	Lloh106, Lloh107
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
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
	.uleb128 Ltmp143-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp143
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp143-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp144-Ltmp143                ;   Call between Ltmp143 and Ltmp144
	.uleb128 Ltmp145-Lfunc_begin8           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp146-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp147-Ltmp146                ;   Call between Ltmp146 and Ltmp147
	.uleb128 Ltmp148-Lfunc_begin8           ;     jumps to Ltmp148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp147-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Lfunc_end8-Ltmp147             ;   Call between Ltmp147 and Lfunc_end8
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
Ltmp2300:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2300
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
	mov	w9, #4208                       ; =0x1070
Lloh114:
	adrp	x17, l___chkstk_darwin$auth_ptr$ia$0$addr@PAGE
Lloh115:
	add	x17, x17, l___chkstk_darwin$auth_ptr$ia$0$addr@PAGEOFF
	ldr	x16, [x17]
	blraa	x16, x17
	sub	sp, sp, #1, lsl #12             ; =4096
	sub	sp, sp, #112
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
Lloh116:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh117:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh118:
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
Ltmp149:
	bl	_tsp_drop_stale_button
Ltmp150:
; %bb.1:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh119:
	adrp	x25, _g_rl_ready@GOTPAGE
Lloh120:
	ldr	x25, [x25, _g_rl_ready@GOTPAGEOFF]
	ldr	w9, [x25]
Lloh121:
	adrp	x26, _g_inj_ready@GOTPAGE
Lloh122:
	ldr	x26, [x26, _g_inj_ready@GOTPAGEOFF]
	ldr	w10, [x26]
	adrp	x11, _gSessionActive@PAGE
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	b.eq	LBB9_8
; %bb.2:
	ldrb	w8, [x11, _gSessionActive@PAGEOFF]
	tbnz	w8, #0, LBB9_8
; %bb.3:
Ltmp151:
Lloh123:
	adrp	x0, _gMachine@PAGE
Lloh124:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
Ltmp152:
; %bb.4:
	cbnz	w0, LBB9_8
; %bb.5:
Ltmp153:
	bl	_tsp_refresh_geometry
Ltmp154:
; %bb.6:
Lloh125:
	adrp	x8, _gButtonWin@PAGE
Lloh126:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB9_8
; %bb.7:
Ltmp155:
	bl	_tsp_layout_button
Ltmp156:
LBB9_8:
	str	xzr, [sp, #752]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #720]
	str	q0, [sp, #704]
Ltmp158:
Lloh127:
	adrp	x0, _gLock@PAGE
Lloh128:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp159:
; %bb.9:
Lloh129:
	adrp	x8, _gShared@PAGE
Lloh130:
	add	x8, x8, _gShared@PAGEOFF
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #704]
	ldr	q0, [x8, #32]
	str	q0, [sp, #736]
	ldr	x9, [x8, #48]
	str	x9, [sp, #752]
	ldp	w22, w23, [x8, #56]
	ldr	w24, [sp, #704]
	ldr	w21, [sp, #708]
	ldr	w20, [x8, #84]
	ldr	w19, [x8, #120]
	ldp	d13, d12, [x8, #88]
	ldp	d11, d10, [x8, #104]
Ltmp160:
Lloh131:
	adrp	x0, _gLock@PAGE
Lloh132:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp161:
; %bb.10:
Ltmp163:
	str	w24, [sp, #400]                 ; 4-byte Folded Spill
	str	w22, [sp, #392]                 ; 4-byte Folded Spill
	str	w21, [sp, #376]                 ; 4-byte Folded Spill
	str	w20, [sp, #160]                 ; 4-byte Folded Spill
	str	w19, [sp, #136]                 ; 4-byte Folded Spill
Lloh133:
	adrp	x0, _gMachine@PAGE
Lloh134:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
Ltmp164:
; %bb.11:
	orr	w8, w23, w0
	cmp	w8, #0
	cset	w1, ne
Ltmp165:
	add	x0, sp, #704
	bl	_tsp_gate_should_pass_through
Ltmp166:
; %bb.12:
	cmp	w0, #0
	cset	w24, ne
Lloh135:
	adrp	x8, _gTSShapeAtomic@PAGE
Lloh136:
	add	x8, x8, _gTSShapeAtomic@PAGEOFF
	ldar	wzr, [x8]
	str	xzr, [sp, #696]
	str	xzr, [sp, #688]
Lloh137:
	adrp	x8, _gRotation@PAGE
Lloh138:
	ldr	w0, [x8, _gRotation@PAGEOFF]
Lloh139:
	adrp	x8, _gNatW@PAGE
Lloh140:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Lloh141:
	adrp	x8, _gNatH@PAGE
Lloh142:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp168:
	add	x1, sp, #696
	add	x2, sp, #688
	bl	_ti_logical_size
Ltmp169:
; %bb.13:
	str	xzr, [sp, #680]
	str	xzr, [sp, #672]
	ldr	d0, [sp, #696]
	ldr	d1, [sp, #688]
Lloh143:
	adrp	x8, _gCfg@PAGE
Lloh144:
	ldr	d2, [x8, _gCfg@PAGEOFF]
Ltmp171:
	add	x0, sp, #680
	add	x1, sp, #672
	bl	_tsp_default_button_center
Ltmp172:
; %bb.14:
Ltmp174:
	bl	_touchinject_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp175:
; %bb.15:
	mov	x21, x0
	cbz	x0, LBB9_21
; %bb.16:
Lloh145:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh146:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp177:
Lloh147:
	adrp	x2, l__unnamed_cfstring_.15@PAGE
Lloh148:
	add	x2, x2, l__unnamed_cfstring_.15@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp178:
; %bb.17:
	mov	x20, x0
Lloh149:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh150:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp179:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp180:
; %bb.18:
Ltmp181:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp182:
; %bb.19:
	str	x21, [sp, #360]                 ; 8-byte Folded Spill
	tbz	w0, #0, LBB9_23
; %bb.20:
Ltmp183:
Lloh151:
	adrp	x2, l__unnamed_cfstring_.15@PAGE
Lloh152:
	add	x2, x2, l__unnamed_cfstring_.15@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp184:
	b	LBB9_24
LBB9_21:
	mov	x21, x23
	mov	x23, x24
	mov	x24, x26
	mov	x26, x25
LBB9_22:
	str	xzr, [sp, #360]                 ; 8-byte Folded Spill
	mov	x22, #0                         ; =0x0
	str	wzr, [sp, #140]                 ; 4-byte Folded Spill
Lloh153:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh154:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #368]                  ; 8-byte Folded Spill
	b	LBB9_44
LBB9_23:
Lloh155:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh156:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #368]                  ; 8-byte Folded Spill
LBB9_24:
Ltmp186:
	mov	x0, x20
	bl	_objc_release
Ltmp187:
; %bb.25:
Ltmp188:
Lloh157:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh158:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp189:
; %bb.26:
	mov	x20, x0
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp190:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp191:
; %bb.27:
Ltmp192:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp193:
; %bb.28:
	tbz	w0, #0, LBB9_32
; %bb.29:
Ltmp194:
Lloh159:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh160:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp195:
; %bb.30:
	mov	x21, x0
Lloh161:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh162:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
Ltmp196:
	bl	_objc_msgSend
Ltmp197:
; %bb.31:
Ltmp199:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
Ltmp200:
	b	LBB9_33
LBB9_32:
	mov	x22, #0                         ; =0x0
LBB9_33:
Ltmp201:
	mov	x0, x20
	bl	_objc_release
Ltmp202:
; %bb.34:
Ltmp203:
Lloh163:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh164:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp204:
; %bb.35:
	mov	x20, x0
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp205:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp206:
; %bb.36:
Ltmp207:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp208:
; %bb.37:
	tbz	w0, #0, LBB9_41
; %bb.38:
Ltmp209:
Lloh165:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh166:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp210:
; %bb.39:
	mov	x19, x0
Lloh167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh168:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp211:
	bl	_objc_msgSend
	str	w0, [sp, #140]                  ; 4-byte Folded Spill
Ltmp212:
; %bb.40:
Ltmp214:
	mov	x0, x19
	bl	_objc_release
Ltmp215:
	b	LBB9_42
LBB9_41:
	str	wzr, [sp, #140]                 ; 4-byte Folded Spill
LBB9_42:
Ltmp216:
	mov	x0, x20
	bl	_objc_release
Ltmp217:
; %bb.43:
	mov	x21, x23
	mov	x23, x24
	mov	x24, x26
	mov	x26, x25
LBB9_44:
Lloh169:
	adrp	x8, _gDowns@PAGE
Lloh170:
	ldr	x8, [x8, _gDowns@PAGEOFF]
	adrp	x27, _gUps@PAGE
	ldr	x9, [x27, _gUps@PAGEOFF]
	subs	x8, x8, x9
	stp	x22, x8, [sp, #32]              ; 16-byte Folded Spill
	adrp	x17, _gPendingDown@PAGE
	cset	w9, gt
	cmp	x22, #0
	cset	w8, gt
	stp	w8, w9, [sp, #24]               ; 8-byte Folded Spill
	adrp	x28, _gIntervalSampleCount@PAGE
	ldr	w8, [x28, _gIntervalSampleCount@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB9_49
; %bb.45:
	mov	w1, #0                          ; =0x0
	cmp	w8, #64
	mov	w9, #64                         ; =0x40
	csel	w8, w8, w9, lo
	mov	x9, #-4503599627370496          ; =0xfff0000000000000
	mov	w10, #1022                      ; =0x3fe
	mov	x11, #4503599627370494          ; =0xffffffffffffe
Lloh171:
	adrp	x12, lCPI9_0@PAGE
Lloh172:
	ldr	d0, [x12, lCPI9_0@PAGEOFF]
	add	x12, sp, #3672
Lloh173:
	adrp	x13, _gIntervalSamples@PAGE
Lloh174:
	add	x13, x13, _gIntervalSamples@PAGEOFF
LBB9_46:                                ; =>This Inner Loop Header: Depth=1
	ldr	d1, [x13], #8
	fmov	x14, d1
	and	x15, x14, #0x7fffffffffffffff
	add	x15, x15, x9
	lsr	x15, x15, #53
	sub	x16, x14, #1
	cmp	x14, #0
	ccmp	x15, x10, #2, ge
	ccmp	x16, x11, #0, hi
	b.hi	LBB9_48
; %bb.47:                               ;   in Loop: Header=BB9_46 Depth=1
	fdiv	d1, d0, d1
	str	d1, [x12, w1, sxtw #3]
	add	w1, w1, #1
LBB9_48:                                ;   in Loop: Header=BB9_46 Depth=1
	subs	x8, x8, #1
	b.eq	LBB9_50
	b	LBB9_46
LBB9_49:
	mov	w1, #0                          ; =0x0
LBB9_50:
Ltmp218:
	ldrb	w8, [x17, _gPendingDown@PAGEOFF]
	str	w8, [sp, #20]                   ; 4-byte Folded Spill
	add	x0, sp, #3672
	add	x2, sp, #632
	bl	_tsp_summarize
Ltmp219:
; %bb.51:
	ldr	w1, [x28, _gIntervalSampleCount@PAGEOFF]
Ltmp220:
Lloh175:
	adrp	x19, _gIntervalSamples@PAGE
Lloh176:
	add	x19, x19, _gIntervalSamples@PAGEOFF
	add	x2, sp, #592
	mov	x0, x19
	bl	_tsp_summarize
Ltmp221:
; %bb.52:
	adrp	x22, _gHoldSampleCount@PAGE
	ldr	w1, [x22, _gHoldSampleCount@PAGEOFF]
Ltmp222:
Lloh177:
	adrp	x20, _gHoldSamples@PAGE
Lloh178:
	add	x20, x20, _gHoldSamples@PAGEOFF
	add	x2, sp, #552
	mov	x0, x20
	bl	_tsp_summarize
Ltmp223:
; %bb.53:
	adrp	x25, _gPointSampleCount@PAGE
	ldr	w1, [x25, _gPointSampleCount@PAGEOFF]
Ltmp224:
Lloh179:
	adrp	x0, _gPointXs@PAGE
Lloh180:
	add	x0, x0, _gPointXs@PAGEOFF
	add	x2, sp, #512
	bl	_tsp_summarize
Ltmp225:
; %bb.54:
	ldr	w1, [x25, _gPointSampleCount@PAGEOFF]
Ltmp226:
Lloh181:
	adrp	x0, _gPointYs@PAGE
Lloh182:
	add	x0, x0, _gPointYs@PAGEOFF
	add	x2, sp, #472
	bl	_tsp_summarize
Ltmp227:
; %bb.55:
	ldr	w8, [x28, _gIntervalSampleCount@PAGEOFF]
	movi.2d	v8, #0000000000000000
	movi.2d	v9, #0000000000000000
	subs	w8, w8, #1
	b.lt	LBB9_57
; %bb.56:
	ldr	d9, [x19, w8, uxtw #3]
LBB9_57:
	ldr	w8, [x22, _gHoldSampleCount@PAGEOFF]
	subs	w8, w8, #1
	mov	x22, x23
	b.lt	LBB9_59
; %bb.58:
	ldr	d8, [x20, w8, uxtw #3]
LBB9_59:
Lloh183:
	adrp	x8, _gTaps@PAGE
Lloh184:
	ldr	x9, [x8, _gTaps@PAGEOFF]
Lloh185:
	adrp	x8, _gDowns@PAGE
Lloh186:
	ldr	x8, [x8, _gDowns@PAGEOFF]
	str	x8, [sp, #128]                  ; 8-byte Folded Spill
	ldr	x8, [x27, _gUps@PAGEOFF]
	stp	x9, x8, [sp, #112]              ; 16-byte Folded Spill
Lloh187:
	adrp	x8, _gFailures@PAGE
Lloh188:
	ldr	x9, [x8, _gFailures@PAGEOFF]
Lloh189:
	adrp	x8, _gSessions@PAGE
Lloh190:
	ldr	x8, [x8, _gSessions@PAGEOFF]
	stp	x8, x9, [sp, #96]               ; 16-byte Folded Spill
Lloh191:
	adrp	x8, _gLongPressStarts@PAGE
Lloh192:
	ldr	x9, [x8, _gLongPressStarts@PAGEOFF]
Lloh193:
	adrp	x8, _gDrags@PAGE
Lloh194:
	ldr	x8, [x8, _gDrags@PAGEOFF]
	stp	x8, x9, [sp, #80]               ; 16-byte Folded Spill
Lloh195:
	adrp	x8, _gShortPresses@PAGE
Lloh196:
	ldr	x9, [x8, _gShortPresses@PAGEOFF]
Lloh197:
	adrp	x8, _gCancels@PAGE
Lloh198:
	ldr	x8, [x8, _gCancels@PAGEOFF]
	stp	x8, x9, [sp, #64]               ; 16-byte Folded Spill
Lloh199:
	adrp	x8, _gUpFails@PAGE
Lloh200:
	ldr	x9, [x8, _gUpFails@PAGEOFF]
Lloh201:
	adrp	x8, _gResidualReleases@PAGE
Lloh202:
	ldr	x8, [x8, _gResidualReleases@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh203:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh204:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp229:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]                  ; 8-byte Folded Spill
Ltmp230:
; %bb.60:
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh208:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp231:
Lloh209:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh210:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh211:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh212:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	ldr	x0, [sp, #424]                  ; 8-byte Folded Reload
	str	x1, [sp, #416]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp232:
; %bb.61:
Ltmp233:
Lloh213:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh214:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh215:
	adrp	x3, l__unnamed_cfstring_.39@PAGE
Lloh216:
	add	x3, x3, l__unnamed_cfstring_.39@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp234:
; %bb.62:
Ltmp235:
Lloh217:
	adrp	x2, l__unnamed_cfstring_.42@PAGE
Lloh218:
	add	x2, x2, l__unnamed_cfstring_.42@PAGEOFF
Lloh219:
	adrp	x3, l__unnamed_cfstring_.45@PAGE
Lloh220:
	add	x3, x3, l__unnamed_cfstring_.45@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp236:
; %bb.63:
Lloh221:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh222:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh223:
	adrp	x8, _gInstalled@PAGE
	ldrb	w2, [x8, _gInstalled@PAGEOFF]
Lloh224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh225:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp237:
	str	x1, [sp, #384]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp238:
; %bb.64:
Ltmp239:
	mov	x19, x0
Lloh226:
	adrp	x3, l__unnamed_cfstring_.50@PAGE
Lloh227:
	add	x3, x3, l__unnamed_cfstring_.50@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp240:
; %bb.65:
Ltmp241:
	mov	x0, x19
	bl	_objc_release
Ltmp242:
; %bb.66:
Lloh228:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh229:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w8, [x26]
	cmp	w8, #0
	ldr	w8, [x24]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
Lloh230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp243:
	str	x1, [sp, #408]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.67:
Ltmp245:
	mov	x19, x0
Lloh232:
	adrp	x3, l__unnamed_cfstring_.55@PAGE
Lloh233:
	add	x3, x3, l__unnamed_cfstring_.55@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp246:
; %bb.68:
Ltmp247:
	mov	x0, x19
	bl	_objc_release
Ltmp248:
; %bb.69:
Lloh234:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh235:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh236:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w2, [x8, _gEnabledPref@PAGEOFF]
Ltmp249:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp250:
; %bb.70:
Ltmp251:
	mov	x19, x0
Lloh237:
	adrp	x3, l__unnamed_cfstring_.58@PAGE
Lloh238:
	add	x3, x3, l__unnamed_cfstring_.58@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp252:
; %bb.71:
Ltmp253:
	mov	x0, x19
	bl	_objc_release
Ltmp254:
; %bb.72:
Lloh239:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh240:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh241:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w8, [x8, _gButtonShown@PAGEOFF]
Lloh242:
	adrp	x9, _gButtonWin@PAGE
Lloh243:
	ldr	x9, [x9, _gButtonWin@PAGEOFF]
	cmp	x9, #0
	csel	w8, wzr, w8, eq
	adrp	x9, _gPassThroughWindowHidden@PAGE
	ldrb	w9, [x9, _gPassThroughWindowHidden@PAGEOFF]
	eor	w9, w9, #0x1
Ltmp255:
	and	w2, w8, w9
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp256:
; %bb.73:
Ltmp257:
	mov	x19, x0
Lloh244:
	adrp	x3, l__unnamed_cfstring_.61@PAGE
Lloh245:
	add	x3, x3, l__unnamed_cfstring_.61@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp258:
; %bb.74:
Ltmp259:
	mov	x0, x19
	bl	_objc_release
Ltmp260:
; %bb.75:
Lloh246:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh247:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh248:
	adrp	x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh249:
	ldr	x0, [x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh250:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d14, d0, d1
Lloh251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh252:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp261:
	mov	x1, x27
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp262:
; %bb.76:
Ltmp263:
	mov	x19, x0
Lloh253:
	adrp	x3, l__unnamed_cfstring_.66@PAGE
Lloh254:
	add	x3, x3, l__unnamed_cfstring_.66@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp264:
; %bb.77:
Ltmp265:
	mov	x0, x19
	bl	_objc_release
Ltmp266:
; %bb.78:
Ltmp267:
Lloh255:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh256:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
Lloh257:
	adrp	x3, l__unnamed_cfstring_.72@PAGE
Lloh258:
	add	x3, x3, l__unnamed_cfstring_.72@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp268:
; %bb.79:
	ldr	w8, [sp, #400]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Lloh259:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh260:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp269:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp270:
; %bb.80:
Ltmp271:
	mov	x19, x0
Lloh261:
	adrp	x3, l__unnamed_cfstring_.75@PAGE
Lloh262:
	add	x3, x3, l__unnamed_cfstring_.75@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp272:
; %bb.81:
	ldr	w8, [sp, #392]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w20, ne
Ltmp273:
	mov	x0, x19
	bl	_objc_release
Ltmp274:
; %bb.82:
Lloh263:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh264:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp275:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp276:
; %bb.83:
Ltmp277:
	mov	x19, x0
Lloh265:
	adrp	x3, l__unnamed_cfstring_.78@PAGE
Lloh266:
	add	x3, x3, l__unnamed_cfstring_.78@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp278:
; %bb.84:
	cmp	w21, #0
	cset	w20, ne
Ltmp279:
	mov	x0, x19
	bl	_objc_release
Ltmp280:
; %bb.85:
Lloh267:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh268:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	tbz	w20, #0, LBB9_87
; %bb.86:
	mov	w2, #1                          ; =0x1
	b	LBB9_89
LBB9_87:
Ltmp281:
Lloh269:
	adrp	x0, _gMachine@PAGE
Lloh270:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
Ltmp282:
; %bb.88:
	cmp	w0, #0
	cset	w2, ne
LBB9_89:
Ltmp283:
	mov	x0, x19
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp284:
; %bb.90:
Ltmp285:
	mov	x19, x0
Lloh271:
	adrp	x3, l__unnamed_cfstring_.81@PAGE
Lloh272:
	add	x3, x3, l__unnamed_cfstring_.81@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp286:
; %bb.91:
	ldr	w8, [sp, #376]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w20, ne
Ltmp287:
	mov	x0, x19
	bl	_objc_release
Ltmp288:
; %bb.92:
Lloh273:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh274:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp289:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp290:
; %bb.93:
Ltmp291:
	mov	x19, x0
Lloh275:
	adrp	x3, l__unnamed_cfstring_.84@PAGE
Lloh276:
	add	x3, x3, l__unnamed_cfstring_.84@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp292:
; %bb.94:
Ltmp293:
	mov	x0, x19
	bl	_objc_release
Ltmp294:
; %bb.95:
Lloh277:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh278:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp295:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp296:
; %bb.96:
Ltmp297:
	mov	x19, x0
Lloh279:
	adrp	x3, l__unnamed_cfstring_.87@PAGE
Lloh280:
	add	x3, x3, l__unnamed_cfstring_.87@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp298:
; %bb.97:
Ltmp299:
	mov	x0, x19
	bl	_objc_release
Ltmp300:
; %bb.98:
Lloh281:
	adrp	x8, l__unnamed_cfstring_.90@PAGE
Lloh282:
	add	x8, x8, l__unnamed_cfstring_.90@PAGEOFF
	str	x8, [sp, #3208]
Lloh283:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh284:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp301:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp302:
; %bb.99:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	str	x8, [sp, #3440]
Lloh285:
	adrp	x8, l__unnamed_cfstring_.93@PAGE
Lloh286:
	add	x8, x8, l__unnamed_cfstring_.93@PAGEOFF
	str	x8, [sp, #3216]
Lloh287:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh288:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #704]
Ltmp303:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp304:
; %bb.100:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [sp, #3448]
Lloh289:
	adrp	x8, l__unnamed_cfstring_.96@PAGE
Lloh290:
	add	x8, x8, l__unnamed_cfstring_.96@PAGEOFF
	str	x8, [sp, #3224]
Lloh291:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh292:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #708]
Ltmp305:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp306:
; %bb.101:
	ldr	x8, [sp, #344]                  ; 8-byte Folded Reload
	str	x8, [sp, #3456]
Lloh293:
	adrp	x8, l__unnamed_cfstring_.99@PAGE
Lloh294:
	add	x8, x8, l__unnamed_cfstring_.99@PAGEOFF
	str	x8, [sp, #3232]
Lloh295:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh296:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #712]
Ltmp307:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp308:
; %bb.102:
Lloh297:
	adrp	x8, l__unnamed_cfstring_.102@PAGE
Lloh298:
	add	x8, x8, l__unnamed_cfstring_.102@PAGEOFF
	ldr	x9, [sp, #336]                  ; 8-byte Folded Reload
	str	x9, [sp, #3464]
	str	x8, [sp, #3240]
Lloh299:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh300:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #720]
Lloh301:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh302:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
Ltmp309:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp310:
; %bb.103:
Lloh303:
	adrp	x8, l__unnamed_cfstring_.107@PAGE
Lloh304:
	add	x8, x8, l__unnamed_cfstring_.107@PAGEOFF
	ldr	x9, [sp, #328]                  ; 8-byte Folded Reload
	str	x9, [sp, #3472]
	str	x8, [sp, #3248]
Lloh305:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh306:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #728]
Lloh307:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh308:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Ltmp311:
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp312:
; %bb.104:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #3480]
Lloh309:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh310:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #3256]
Lloh311:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh312:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #752]
Ltmp313:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp314:
; %bb.105:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #3488]
Lloh313:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh314:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #3264]
Lloh315:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh316:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #736]
Ltmp315:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp316:
; %bb.106:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #3496]
Lloh317:
	adrp	x8, l__unnamed_cfstring_.118@PAGE
Lloh318:
	add	x8, x8, l__unnamed_cfstring_.118@PAGEOFF
	str	x8, [sp, #3272]
Lloh319:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh320:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #744]
Ltmp317:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp318:
; %bb.107:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #3504]
Lloh321:
	adrp	x8, l__unnamed_cfstring_.121@PAGE
Lloh322:
	add	x8, x8, l__unnamed_cfstring_.121@PAGEOFF
	str	x8, [sp, #3280]
Lloh323:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh324:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh325:
	adrp	x8, _gPassThrough@PAGE
Lloh326:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp319:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp320:
; %bb.108:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #3512]
Lloh327:
	adrp	x8, l__unnamed_cfstring_.124@PAGE
Lloh328:
	add	x8, x8, l__unnamed_cfstring_.124@PAGEOFF
	str	x8, [sp, #3288]
Lloh329:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh330:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh331:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w2, [x8, _gRemotePassThroughOn@PAGEOFF]
Ltmp321:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp322:
; %bb.109:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #3520]
Lloh332:
	adrp	x8, l__unnamed_cfstring_.127@PAGE
Lloh333:
	add	x8, x8, l__unnamed_cfstring_.127@PAGEOFF
	str	x8, [sp, #3296]
Lloh334:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh335:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x20, _gRemotePassThroughVerified@PAGE
	ldrb	w2, [x20, _gRemotePassThroughVerified@PAGEOFF]
Ltmp323:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp324:
; %bb.110:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #3528]
Lloh336:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh337:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	str	x8, [sp, #3304]
Lloh338:
	adrp	x8, _gRemoteWinClass@PAGE
Lloh339:
	ldr	x9, [x8, _gRemoteWinClass@PAGEOFF]
	str	x9, [sp, #232]                  ; 8-byte Folded Spill
	cbz	x9, LBB9_112
; %bb.111:
Lloh340:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh341:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp325:
	str	x9, [sp]
Lloh344:
	adrp	x2, l__unnamed_cfstring_.134@PAGE
Lloh345:
	add	x2, x2, l__unnamed_cfstring_.134@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp326:
	b	LBB9_113
LBB9_112:
Lloh346:
	adrp	x0, l__unnamed_cfstring_.139@PAGE
Lloh347:
	add	x0, x0, l__unnamed_cfstring_.139@PAGEOFF
LBB9_113:
Lloh348:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh349:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x0, [sp, #3536]
	str	x8, [sp, #3312]
Lloh350:
	adrp	x8, _gRemoteViewClass@PAGE
Lloh351:
	ldr	x9, [x8, _gRemoteViewClass@PAGEOFF]
Lloh352:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh353:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	stp	x0, x9, [sp, #216]              ; 16-byte Folded Spill
	cbz	x9, LBB9_115
; %bb.114:
Lloh354:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh355:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp327:
	str	x9, [sp]
Lloh358:
	adrp	x2, l__unnamed_cfstring_.134@PAGE
Lloh359:
	add	x2, x2, l__unnamed_cfstring_.134@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp328:
	b	LBB9_116
LBB9_115:
	mov	x0, x8
LBB9_116:
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
	str	x0, [sp, #3544]
Lloh360:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh361:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #3320]
Lloh362:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh363:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh364:
	adrp	x8, _gRemoteWinHitOrig@PAGE
Lloh365:
	ldr	x2, [x8, _gRemoteWinHitOrig@PAGEOFF]
Ltmp329:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp330:
; %bb.117:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #3552]
Lloh366:
	adrp	x8, l__unnamed_cfstring_.148@PAGE
Lloh367:
	add	x8, x8, l__unnamed_cfstring_.148@PAGEOFF
	str	x8, [sp, #3328]
Lloh368:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh369:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh370:
	adrp	x8, _gRemoteWinInsideOrig@PAGE
Lloh371:
	ldr	x2, [x8, _gRemoteWinInsideOrig@PAGEOFF]
Ltmp331:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp332:
; %bb.118:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #3560]
Lloh372:
	adrp	x8, l__unnamed_cfstring_.151@PAGE
Lloh373:
	add	x8, x8, l__unnamed_cfstring_.151@PAGEOFF
	str	x8, [sp, #3336]
Lloh374:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh375:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh376:
	adrp	x8, _gRemoteViewHitOrig@PAGE
Lloh377:
	ldr	x2, [x8, _gRemoteViewHitOrig@PAGEOFF]
Ltmp333:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp334:
; %bb.119:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	str	x8, [sp, #3568]
Lloh378:
	adrp	x8, l__unnamed_cfstring_.154@PAGE
Lloh379:
	add	x8, x8, l__unnamed_cfstring_.154@PAGEOFF
	str	x8, [sp, #3344]
Lloh380:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh381:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh382:
	adrp	x8, _gRemoteViewInsideOrig@PAGE
Lloh383:
	ldr	x2, [x8, _gRemoteViewInsideOrig@PAGEOFF]
Ltmp335:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp336:
; %bb.120:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #3576]
Lloh384:
	adrp	x8, l__unnamed_cfstring_.157@PAGE
Lloh385:
	add	x8, x8, l__unnamed_cfstring_.157@PAGEOFF
	str	x8, [sp, #3352]
Lloh386:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh387:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh388:
	adrp	x8, _gRemoteZeroImp@PAGE
Lloh389:
	ldr	x2, [x8, _gRemoteZeroImp@PAGEOFF]
Ltmp337:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp338:
; %bb.121:
	mov	x25, x0
	str	x0, [sp, #3584]
Lloh390:
	adrp	x8, l__unnamed_cfstring_.160@PAGE
Lloh391:
	add	x8, x8, l__unnamed_cfstring_.160@PAGEOFF
	str	x8, [sp, #3360]
Lloh392:
	adrp	x8, l__unnamed_cfstring_.163@PAGE
Lloh393:
	add	x8, x8, l__unnamed_cfstring_.163@PAGEOFF
	str	x8, [sp, #3176]
Lloh394:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh395:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh396:
	adrp	x8, _gRemoteWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gRemoteWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp339:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.122:
	mov	x24, x0
	str	x0, [sp, #3192]
Lloh397:
	adrp	x8, l__unnamed_cfstring_.166@PAGE
Lloh398:
	add	x8, x8, l__unnamed_cfstring_.166@PAGEOFF
	str	x8, [sp, #3184]
Lloh399:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh400:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh401:
	adrp	x8, _gRemoteViewHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gRemoteViewHasIgnoresHitTestIvar@PAGEOFF]
Ltmp341:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp342:
; %bb.123:
	mov	x23, x0
	str	x0, [sp, #3200]
Lloh402:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh403:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Lloh404:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh405:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Ltmp343:
	add	x2, sp, #3192
	add	x3, sp, #3176
	str	x1, [sp, #392]                  ; 8-byte Folded Spill
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp344:
; %bb.124:
	mov	x26, x0
	str	x0, [sp, #3592]
Lloh406:
	adrp	x8, l__unnamed_cfstring_.172@PAGE
Lloh407:
	add	x8, x8, l__unnamed_cfstring_.172@PAGEOFF
	str	x8, [sp, #3368]
Lloh408:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh409:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh410:
	adrp	x8, _gRemoteClassOk@PAGE
	ldrb	w2, [x8, _gRemoteClassOk@PAGEOFF]
Ltmp345:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp346:
; %bb.125:
	mov	x22, x0
Lloh411:
	adrp	x8, l__unnamed_cfstring_.175@PAGE
Lloh412:
	add	x8, x8, l__unnamed_cfstring_.175@PAGEOFF
Lloh413:
	adrp	x9, _gRemoteWinClassName@PAGE
Lloh414:
	ldr	x9, [x9, _gRemoteWinClassName@PAGEOFF]
	cmp	x9, #0
Lloh415:
	adrp	x11, l__unnamed_cfstring_.139@PAGE
Lloh416:
	add	x11, x11, l__unnamed_cfstring_.139@PAGEOFF
	csel	x9, x11, x9, eq
Lloh417:
	adrp	x10, l__unnamed_cfstring_.178@PAGE
Lloh418:
	add	x10, x10, l__unnamed_cfstring_.178@PAGEOFF
	str	x0, [sp, #3600]
	str	x9, [sp, #3608]
	str	x8, [sp, #3376]
	str	x10, [sp, #3384]
Lloh419:
	adrp	x8, _gRemoteViewClassName@PAGE
Lloh420:
	ldr	x8, [x8, _gRemoteViewClassName@PAGEOFF]
	cmp	x8, #0
	csel	x8, x11, x8, eq
Lloh421:
	adrp	x9, l__unnamed_cfstring_.181@PAGE
Lloh422:
	add	x9, x9, l__unnamed_cfstring_.181@PAGEOFF
Lloh423:
	adrp	x10, _gRemoteWinSuperName@PAGE
Lloh424:
	ldr	x10, [x10, _gRemoteWinSuperName@PAGEOFF]
	cmp	x10, #0
	csel	x10, x11, x10, eq
	str	x8, [sp, #3616]
	str	x10, [sp, #3624]
Lloh425:
	adrp	x8, l__unnamed_cfstring_.184@PAGE
Lloh426:
	add	x8, x8, l__unnamed_cfstring_.184@PAGEOFF
	str	x9, [sp, #3392]
	str	x8, [sp, #3400]
Lloh427:
	adrp	x8, _gRemoteViewSuperName@PAGE
Lloh428:
	ldr	x8, [x8, _gRemoteViewSuperName@PAGEOFF]
	cmp	x8, #0
	csel	x8, x11, x8, eq
	str	x8, [sp, #3632]
Lloh429:
	adrp	x8, l__unnamed_cfstring_.187@PAGE
Lloh430:
	add	x8, x8, l__unnamed_cfstring_.187@PAGEOFF
	str	x8, [sp, #3408]
Lloh431:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh432:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh433:
	adrp	x8, _gWindowInteractionDisabled@PAGE
	ldrb	w2, [x8, _gWindowInteractionDisabled@PAGEOFF]
Ltmp347:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp348:
; %bb.126:
	mov	x21, x0
	str	x0, [sp, #3640]
Lloh434:
	adrp	x8, l__unnamed_cfstring_.190@PAGE
Lloh435:
	add	x8, x8, l__unnamed_cfstring_.190@PAGEOFF
	str	x8, [sp, #3416]
Lloh436:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh437:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh438:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	ldrb	w2, [x8, _gPassThroughWindowHidden@PAGEOFF]
Ltmp349:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp350:
; %bb.127:
	mov	x19, x0
	str	x0, [sp, #3648]
Lloh439:
	adrp	x8, l__unnamed_cfstring_.193@PAGE
Lloh440:
	add	x8, x8, l__unnamed_cfstring_.193@PAGEOFF
	str	x8, [sp, #3424]
Lloh441:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh442:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh443:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	ldrb	w8, [x8, _gPassThroughWindowHidden@PAGEOFF]
	adrp	x9, _gWindowInteractionDisabled@PAGE
	ldrb	w9, [x9, _gWindowInteractionDisabled@PAGEOFF]
	orr	w8, w8, w9
	ldrb	w9, [x20, _gRemotePassThroughVerified@PAGEOFF]
	orr	w8, w8, w9
Ltmp351:
	and	w2, w8, #0x1
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp352:
; %bb.128:
	mov	x28, x0
Lloh444:
	adrp	x8, l__unnamed_cfstring_.196@PAGE
Lloh445:
	add	x8, x8, l__unnamed_cfstring_.196@PAGEOFF
	str	x8, [sp, #3432]
Lloh446:
	adrp	x8, _gRemotePassThroughError@PAGE
Lloh447:
	ldr	x8, [x8, _gRemotePassThroughError@PAGEOFF]
	cmp	x8, #0
Lloh448:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh449:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x8, x9, x8, eq
	str	x0, [sp, #3656]
	str	x8, [sp, #3664]
Lloh450:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh451:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp353:
	add	x2, sp, #3440
	add	x3, sp, #3208
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #29                         ; =0x1d
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp354:
; %bb.129:
Ltmp355:
	mov	x20, x0
Lloh452:
	adrp	x3, l__unnamed_cfstring_.199@PAGE
Lloh453:
	add	x3, x3, l__unnamed_cfstring_.199@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp356:
; %bb.130:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	cmp	x8, #0
	cset	w8, eq
	str	w8, [sp, #224]                  ; 4-byte Folded Spill
Ltmp357:
	mov	x0, x20
	bl	_objc_release
Ltmp358:
	ldr	x20, [sp, #232]                 ; 8-byte Folded Reload
; %bb.131:
Ltmp359:
	mov	x0, x28
	bl	_objc_release
Ltmp360:
; %bb.132:
Ltmp361:
	mov	x0, x19
	bl	_objc_release
Ltmp362:
; %bb.133:
Ltmp363:
	mov	x0, x21
	bl	_objc_release
Ltmp364:
; %bb.134:
Ltmp365:
	mov	x0, x22
	bl	_objc_release
Ltmp366:
; %bb.135:
Ltmp367:
	mov	x0, x26
	bl	_objc_release
Ltmp368:
; %bb.136:
Ltmp369:
	mov	x0, x23
	bl	_objc_release
Ltmp370:
; %bb.137:
Ltmp371:
	mov	x0, x24
	bl	_objc_release
Ltmp372:
; %bb.138:
Ltmp373:
	mov	x0, x25
	bl	_objc_release
Ltmp374:
; %bb.139:
Ltmp375:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp376:
; %bb.140:
Ltmp377:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp378:
; %bb.141:
Ltmp379:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp380:
; %bb.142:
Ltmp381:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp382:
; %bb.143:
	ldr	w8, [sp, #224]                  ; 4-byte Folded Reload
	tbnz	w8, #0, LBB9_145
; %bb.144:
Ltmp383:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp384:
LBB9_145:
	cbz	x20, LBB9_147
; %bb.146:
Ltmp385:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp386:
LBB9_147:
Ltmp387:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp388:
; %bb.148:
Ltmp389:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp390:
; %bb.149:
Ltmp391:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp392:
; %bb.150:
Ltmp393:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp394:
; %bb.151:
Ltmp395:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp396:
; %bb.152:
Ltmp397:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp398:
; %bb.153:
Ltmp399:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp400:
; %bb.154:
Ltmp401:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp402:
; %bb.155:
Ltmp403:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp404:
; %bb.156:
Ltmp405:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp406:
; %bb.157:
Ltmp407:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp408:
; %bb.158:
Ltmp409:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp410:
; %bb.159:
Lloh454:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh455:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	adrp	x20, _gMachine@PAGE
	ldr	w0, [x20, _gMachine@PAGEOFF]
Ltmp411:
	bl	_tsp_state_name
Ltmp412:
; %bb.160:
	mov	x2, x0
Lloh456:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh457:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
Ltmp413:
	mov	x0, x19
	str	x1, [sp, #376]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp414:
; %bb.161:
Ltmp415:
	mov	x19, x0
Lloh458:
	adrp	x3, l__unnamed_cfstring_.204@PAGE
Lloh459:
	add	x3, x3, l__unnamed_cfstring_.204@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp416:
; %bb.162:
Ltmp417:
	mov	x0, x19
	bl	_objc_release
Ltmp418:
; %bb.163:
Lloh460:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh461:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [x20, _gMachine@PAGEOFF]
Ltmp419:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp420:
; %bb.164:
Ltmp421:
	mov	x19, x0
Lloh462:
	adrp	x3, l__unnamed_cfstring_.207@PAGE
Lloh463:
	add	x3, x3, l__unnamed_cfstring_.207@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp422:
; %bb.165:
Ltmp423:
	mov	x0, x19
	bl	_objc_release
Ltmp424:
; %bb.166:
Lloh464:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh465:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh466:
	adrp	x8, _gSessionActive@PAGE
	ldrb	w2, [x8, _gSessionActive@PAGEOFF]
Ltmp425:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp426:
; %bb.167:
Ltmp427:
	mov	x19, x0
Lloh467:
	adrp	x3, l__unnamed_cfstring_.210@PAGE
Lloh468:
	add	x3, x3, l__unnamed_cfstring_.210@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp428:
; %bb.168:
Ltmp429:
	mov	x0, x19
	bl	_objc_release
Ltmp430:
; %bb.169:
Lloh469:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh470:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x20, _gFastTimer@PAGE
	ldr	x8, [x20, _gFastTimer@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp431:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp432:
; %bb.170:
Ltmp433:
	mov	x19, x0
Lloh471:
	adrp	x3, l__unnamed_cfstring_.213@PAGE
Lloh472:
	add	x3, x3, l__unnamed_cfstring_.213@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp434:
; %bb.171:
Ltmp435:
	mov	x0, x19
	bl	_objc_release
Ltmp436:
; %bb.172:
Lloh473:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh474:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x8, [x20, _gFastTimer@PAGEOFF]
Lloh475:
	adrp	x9, _gIdleTimer@PAGE
Lloh476:
	ldr	x9, [x9, _gIdleTimer@PAGEOFF]
	cmp	x9, #0
Lloh477:
	adrp	x9, lCPI9_1@PAGE
Lloh478:
	ldr	d0, [x9, lCPI9_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d0, d1, d0, eq
	cmp	x8, #0
	fmov	d1, #2.00000000
	fcsel	d0, d0, d1, eq
Ltmp437:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp438:
; %bb.173:
Ltmp439:
	mov	x19, x0
Lloh479:
	adrp	x3, l__unnamed_cfstring_.216@PAGE
Lloh480:
	add	x3, x3, l__unnamed_cfstring_.216@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp440:
; %bb.174:
Ltmp441:
	mov	x0, x19
	bl	_objc_release
Ltmp442:
; %bb.175:
Lloh481:
	adrp	x22, l__unnamed_cfstring_.219@PAGE
Lloh482:
	add	x22, x22, l__unnamed_cfstring_.219@PAGEOFF
	str	x22, [sp, #3144]
Lloh483:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh484:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x24, _gButtonUx@PAGE
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
Ltmp443:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp444:
; %bb.176:
	mov	x19, x0
	str	x0, [sp, #3160]
Lloh485:
	adrp	x23, l__unnamed_cfstring_.222@PAGE
Lloh486:
	add	x23, x23, l__unnamed_cfstring_.222@PAGEOFF
	str	x23, [sp, #3152]
Lloh487:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh488:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x25, _gButtonUy@PAGE
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
Ltmp445:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp446:
; %bb.177:
	mov	x20, x0
	str	x0, [sp, #3168]
Lloh489:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh490:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp447:
	add	x2, sp, #3160
	add	x3, sp, #3144
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp448:
; %bb.178:
Ltmp449:
	mov	x21, x0
Lloh491:
	adrp	x3, l__unnamed_cfstring_.225@PAGE
Lloh492:
	add	x3, x3, l__unnamed_cfstring_.225@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
Ltmp450:
; %bb.179:
Ltmp451:
	mov	x0, x21
	bl	_objc_release
Ltmp452:
; %bb.180:
Ltmp453:
	mov	x0, x20
	bl	_objc_release
Ltmp454:
; %bb.181:
Ltmp455:
	mov	x0, x19
	bl	_objc_release
Ltmp456:
; %bb.182:
	str	x22, [sp, #3112]
Lloh493:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh494:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh495:
	adrp	x8, _gButtonNatX@PAGE
Lloh496:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp457:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp458:
; %bb.183:
	mov	x19, x0
	str	x0, [sp, #3128]
	str	x23, [sp, #3120]
Lloh497:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh498:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh499:
	adrp	x8, _gButtonNatY@PAGE
Lloh500:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp459:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp460:
; %bb.184:
	mov	x20, x0
	str	x0, [sp, #3136]
Lloh501:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh502:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp461:
	add	x2, sp, #3128
	add	x3, sp, #3112
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp462:
; %bb.185:
Ltmp463:
	mov	x21, x0
Lloh503:
	adrp	x3, l__unnamed_cfstring_.228@PAGE
Lloh504:
	add	x3, x3, l__unnamed_cfstring_.228@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
Ltmp464:
; %bb.186:
Ltmp466:
	mov	x0, x21
	bl	_objc_release
Ltmp467:
; %bb.187:
Ltmp468:
	mov	x0, x20
	bl	_objc_release
Ltmp469:
; %bb.188:
Ltmp470:
	mov	x0, x19
	bl	_objc_release
Ltmp471:
; %bb.189:
Lloh505:
	adrp	x8, _gCfg@PAGE
Lloh506:
	ldr	d15, [x8, _gCfg@PAGEOFF]
Lloh507:
	adrp	x8, l__unnamed_cfstring_.231@PAGE
Lloh508:
	add	x8, x8, l__unnamed_cfstring_.231@PAGEOFF
	str	x8, [sp, #2792]
	str	x22, [sp, #2760]
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
Ltmp472:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp473:
; %bb.190:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [sp, #2776]
	str	x23, [sp, #2768]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
Ltmp474:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp475:
; %bb.191:
	ldr	x8, [sp, #344]                  ; 8-byte Folded Reload
	str	x8, [sp, #2784]
Lloh509:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh510:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp476:
	add	x2, sp, #2776
	add	x3, sp, #2760
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp477:
; %bb.192:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #2952]
Lloh511:
	adrp	x8, l__unnamed_cfstring_.234@PAGE
Lloh512:
	add	x8, x8, l__unnamed_cfstring_.234@PAGEOFF
	str	x8, [sp, #2800]
	str	x22, [sp, #2728]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh513:
	adrp	x8, _gButtonNatX@PAGE
Lloh514:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp478:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp479:
; %bb.193:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #2744]
	str	x23, [sp, #2736]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh515:
	adrp	x8, _gButtonNatY@PAGE
Lloh516:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp480:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp481:
; %bb.194:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #2752]
Lloh517:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh518:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp482:
	add	x2, sp, #2744
	add	x3, sp, #2728
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp483:
; %bb.195:
	fmov	d0, #0.50000000
	fmul	d15, d15, d0
Lloh519:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh520:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	ldr	x9, [sp, #312]                  ; 8-byte Folded Reload
	str	x9, [sp, #2960]
	str	x8, [sp, #2808]
	str	x22, [sp, #2664]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
	fsub	d0, d0, d15
Ltmp484:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp485:
; %bb.196:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #2696]
	str	x23, [sp, #2672]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
	fsub	d0, d0, d15
Ltmp486:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp487:
; %bb.197:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #2704]
Lloh521:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh522:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #2680]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh523:
	adrp	x8, _gCfg@PAGE
Lloh524:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp488:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp489:
; %bb.198:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #2712]
Lloh525:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh526:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
	str	x8, [sp, #2688]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh527:
	adrp	x8, _gCfg@PAGE
Lloh528:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp490:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp491:
; %bb.199:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #2720]
Lloh529:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh530:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp492:
	add	x2, sp, #2696
	add	x3, sp, #2664
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp493:
; %bb.200:
Lloh531:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh532:
	add	x8, x8, l__unnamed_cfstring_.246@PAGEOFF
	ldr	x9, [sp, #272]                  ; 8-byte Folded Reload
	str	x9, [sp, #2968]
	str	x8, [sp, #2816]
	str	x22, [sp, #2600]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh533:
	adrp	x8, _gButtonNatX@PAGE
Lloh534:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
	fsub	d0, d0, d15
Ltmp494:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp495:
; %bb.201:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #2632]
	str	x23, [sp, #2608]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh535:
	adrp	x8, _gButtonNatY@PAGE
Lloh536:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
	fsub	d0, d0, d15
Ltmp496:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp497:
; %bb.202:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #2640]
Lloh537:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh538:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #2616]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh539:
	adrp	x8, _gCfg@PAGE
Lloh540:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp498:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp499:
; %bb.203:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	str	x8, [sp, #2648]
Lloh541:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh542:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
	str	x8, [sp, #2624]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh543:
	adrp	x8, _gCfg@PAGE
Lloh544:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp500:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp501:
; %bb.204:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #2656]
Lloh545:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh546:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp502:
	add	x2, sp, #2632
	add	x3, sp, #2600
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp503:
; %bb.205:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	str	x8, [sp, #2976]
Lloh547:
	adrp	x8, l__unnamed_cfstring_.249@PAGE
Lloh548:
	add	x8, x8, l__unnamed_cfstring_.249@PAGEOFF
	str	x8, [sp, #2824]
	str	x22, [sp, #2568]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #680]
Ltmp504:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp505:
; %bb.206:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	str	x8, [sp, #2584]
	str	x23, [sp, #2576]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #672]
Ltmp506:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp507:
; %bb.207:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp, #2592]
Lloh549:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh550:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp508:
	add	x2, sp, #2584
	add	x3, sp, #2568
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp509:
; %bb.208:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	str	x8, [sp, #2984]
Lloh551:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh552:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #2832]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh553:
	adrp	x8, _gCfg@PAGE
Lloh554:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp510:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp511:
; %bb.209:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	str	x8, [sp, #2992]
Lloh555:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh556:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
	str	x8, [sp, #2840]
Lloh557:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh558:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh559:
	adrp	x8, _gCfg@PAGE+80
Lloh560:
	ldr	w0, [x8, _gCfg@PAGEOFF+80]
Ltmp512:
	bl	_tsp_shape_name
Ltmp513:
; %bb.210:
Ltmp514:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp515:
; %bb.211:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	str	x8, [sp, #3000]
Lloh561:
	adrp	x8, l__unnamed_cfstring_.258@PAGE
Lloh562:
	add	x8, x8, l__unnamed_cfstring_.258@PAGEOFF
	str	x8, [sp, #2848]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh563:
	adrp	x8, _gCfg@PAGE+8
Lloh564:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
Ltmp516:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp517:
; %bb.212:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	str	x8, [sp, #3008]
Lloh565:
	adrp	x8, l__unnamed_cfstring_.261@PAGE
Lloh566:
	add	x8, x8, l__unnamed_cfstring_.261@PAGEOFF
	str	x8, [sp, #2856]
	ldr	x19, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh567:
	adrp	x8, _gCfg@PAGE
Lloh568:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	w0, [x8, #80]
	ldr	d0, [x8]
Ltmp518:
	bl	_tsp_corner_radius
Ltmp519:
; %bb.213:
Ltmp520:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp521:
; %bb.214:
Lloh569:
	adrp	x8, l__unnamed_cfstring_.264@PAGE
Lloh570:
	add	x8, x8, l__unnamed_cfstring_.264@PAGEOFF
Lloh571:
	adrp	x9, l__unnamed_cfstring_.267@PAGE
Lloh572:
	add	x9, x9, l__unnamed_cfstring_.267@PAGEOFF
	ldr	x10, [sp, #176]                 ; 8-byte Folded Reload
	str	x10, [sp, #3016]
	str	x9, [sp, #3024]
Lloh573:
	adrp	x9, l__unnamed_cfstring_.270@PAGE
Lloh574:
	add	x9, x9, l__unnamed_cfstring_.270@PAGEOFF
Lloh575:
	adrp	x10, l__unnamed_cfstring_.273@PAGE
Lloh576:
	add	x10, x10, l__unnamed_cfstring_.273@PAGEOFF
	str	x8, [sp, #2864]
	str	x9, [sp, #2872]
	str	x10, [sp, #3032]
Lloh577:
	adrp	x8, l__unnamed_cfstring_.276@PAGE
Lloh578:
	add	x8, x8, l__unnamed_cfstring_.276@PAGEOFF
	str	x8, [sp, #2880]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp522:
	mov	x1, x27
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp523:
; %bb.215:
Lloh579:
	adrp	x8, l__unnamed_cfstring_.279@PAGE
Lloh580:
	add	x8, x8, l__unnamed_cfstring_.279@PAGEOFF
Lloh581:
	adrp	x9, l__unnamed_cfstring_.285@PAGE
Lloh582:
	add	x9, x9, l__unnamed_cfstring_.285@PAGEOFF
Lloh583:
	adrp	x10, l__unnamed_cfstring_.282@PAGE
Lloh584:
	add	x10, x10, l__unnamed_cfstring_.282@PAGEOFF
	ldr	w11, [sp, #160]                 ; 4-byte Folded Reload
	cmp	w11, #1
	csel	x9, x10, x9, eq
	ldr	x10, [sp, #168]                 ; 8-byte Folded Reload
	str	x10, [sp, #3040]
	str	x9, [sp, #3048]
Lloh585:
	adrp	x9, l__unnamed_cfstring_.288@PAGE
Lloh586:
	add	x9, x9, l__unnamed_cfstring_.288@PAGEOFF
	str	x8, [sp, #2888]
	str	x9, [sp, #2896]
	str	x22, [sp, #2504]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp524:
	mov	x1, x27
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp525:
; %bb.216:
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	str	x8, [sp, #2536]
	str	x23, [sp, #2512]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp526:
	mov	x1, x27
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp527:
; %bb.217:
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	str	x8, [sp, #2544]
Lloh587:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh588:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #2520]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp528:
	mov	x1, x27
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp529:
; %bb.218:
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	str	x8, [sp, #2552]
Lloh589:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh590:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
	str	x8, [sp, #2528]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp530:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp531:
; %bb.219:
	mov	x23, x0
	str	x0, [sp, #2560]
Lloh591:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh592:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp532:
	add	x2, sp, #2536
	add	x3, sp, #2504
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp533:
; %bb.220:
	mov	x28, x0
	str	x0, [sp, #3056]
Lloh593:
	adrp	x8, l__unnamed_cfstring_.291@PAGE
Lloh594:
	add	x8, x8, l__unnamed_cfstring_.291@PAGEOFF
	str	x8, [sp, #2904]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w8, [sp, #136]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp534:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp535:
; %bb.221:
	mov	x22, x0
	str	x0, [sp, #3064]
Lloh595:
	adrp	x8, l__unnamed_cfstring_.294@PAGE
Lloh596:
	add	x8, x8, l__unnamed_cfstring_.294@PAGEOFF
	str	x8, [sp, #2912]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh597:
	adrp	x8, _gNatW@PAGE
Lloh598:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Ltmp536:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp537:
; %bb.222:
	mov	x25, x0
	str	x0, [sp, #3072]
Lloh599:
	adrp	x8, l__unnamed_cfstring_.297@PAGE
Lloh600:
	add	x8, x8, l__unnamed_cfstring_.297@PAGEOFF
	str	x8, [sp, #2920]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh601:
	adrp	x8, _gNatH@PAGE
Lloh602:
	ldr	d0, [x8, _gNatH@PAGEOFF]
Ltmp538:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp539:
; %bb.223:
	mov	x21, x0
	str	x0, [sp, #3080]
Lloh603:
	adrp	x8, l__unnamed_cfstring_.300@PAGE
Lloh604:
	add	x8, x8, l__unnamed_cfstring_.300@PAGEOFF
	str	x8, [sp, #2928]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gPassThroughWindowHidden@PAGE
	ldrb	w2, [x8, _gPassThroughWindowHidden@PAGEOFF]
Ltmp540:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp541:
; %bb.224:
	mov	x20, x0
	str	x0, [sp, #3088]
Lloh605:
	adrp	x8, l__unnamed_cfstring_.187@PAGE
Lloh606:
	add	x8, x8, l__unnamed_cfstring_.187@PAGEOFF
	str	x8, [sp, #2936]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gWindowInteractionDisabled@PAGE
	ldrb	w2, [x8, _gWindowInteractionDisabled@PAGEOFF]
Ltmp542:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp543:
; %bb.225:
	mov	x19, x0
Lloh607:
	adrp	x8, l__unnamed_cfstring_.303@PAGE
Lloh608:
	add	x8, x8, l__unnamed_cfstring_.303@PAGEOFF
	str	x0, [sp, #3096]
	str	x8, [sp, #2944]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh609:
	adrp	x8, _gButtonWin@PAGE
Lloh610:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp544:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp545:
; %bb.226:
	mov	x26, x0
	str	x0, [sp, #3104]
Lloh611:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh612:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp546:
	add	x2, sp, #2952
	add	x3, sp, #2792
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #20                         ; =0x14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp547:
; %bb.227:
Ltmp548:
	mov	x24, x0
Lloh613:
	adrp	x3, l__unnamed_cfstring_.306@PAGE
Lloh614:
	add	x3, x3, l__unnamed_cfstring_.306@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
Ltmp549:
; %bb.228:
Ltmp551:
	mov	x0, x24
	bl	_objc_release
Ltmp552:
; %bb.229:
Ltmp553:
	mov	x0, x26
	bl	_objc_release
Ltmp554:
; %bb.230:
Ltmp555:
	mov	x0, x19
	bl	_objc_release
Ltmp556:
; %bb.231:
Ltmp557:
	mov	x0, x20
	bl	_objc_release
Ltmp558:
; %bb.232:
Ltmp559:
	mov	x0, x21
	bl	_objc_release
Ltmp560:
; %bb.233:
Ltmp561:
	mov	x0, x25
	bl	_objc_release
Ltmp562:
; %bb.234:
Ltmp563:
	mov	x0, x22
	bl	_objc_release
Ltmp564:
; %bb.235:
Ltmp565:
	mov	x0, x28
	bl	_objc_release
Ltmp566:
; %bb.236:
Ltmp567:
	mov	x0, x23
	bl	_objc_release
Ltmp568:
; %bb.237:
Ltmp569:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp570:
; %bb.238:
Ltmp571:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp572:
; %bb.239:
Ltmp573:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp574:
; %bb.240:
Ltmp575:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp576:
; %bb.241:
Ltmp577:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp578:
; %bb.242:
Ltmp579:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp580:
; %bb.243:
Ltmp581:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp582:
; %bb.244:
Ltmp583:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp584:
; %bb.245:
Ltmp585:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp586:
; %bb.246:
Ltmp587:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp588:
; %bb.247:
Ltmp589:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp590:
; %bb.248:
Ltmp591:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp592:
; %bb.249:
Ltmp593:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp594:
; %bb.250:
Ltmp595:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp596:
; %bb.251:
Ltmp597:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp598:
; %bb.252:
Ltmp599:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp600:
; %bb.253:
Ltmp601:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp602:
; %bb.254:
Ltmp603:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp604:
; %bb.255:
Ltmp605:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp606:
; %bb.256:
Ltmp607:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp608:
; %bb.257:
Ltmp609:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp610:
; %bb.258:
Ltmp611:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp612:
; %bb.259:
Ltmp613:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp614:
; %bb.260:
Ltmp615:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp616:
; %bb.261:
Ltmp617:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp618:
; %bb.262:
Ltmp619:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp620:
; %bb.263:
Ltmp621:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp622:
; %bb.264:
Lloh615:
	adrp	x9, _gCfg@PAGE
Lloh616:
	add	x9, x9, _gCfg@PAGEOFF
	ldr	d10, [x9]
Lloh617:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh618:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
	str	x8, [sp, #2344]
Lloh619:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh620:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	w0, [x9, #80]
Ltmp623:
	bl	_tsp_shape_name
Ltmp624:
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
; %bb.265:
Ltmp625:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp626:
; %bb.266:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [sp, #2424]
Lloh621:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh622:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #2352]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh623:
	adrp	x8, _gCfg@PAGE
Lloh624:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp627:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp628:
; %bb.267:
	mov	x20, x0
	str	x0, [sp, #2432]
Lloh625:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh626:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #2360]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh627:
	adrp	x8, _gCfg@PAGE
Lloh628:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp629:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp630:
; %bb.268:
	mov	x23, x0
	str	x0, [sp, #2440]
Lloh629:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh630:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
	str	x8, [sp, #2368]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh631:
	adrp	x8, _gCfg@PAGE
Lloh632:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp631:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp632:
; %bb.269:
	mov	x24, x0
Lloh633:
	adrp	x8, l__unnamed_cfstring_.309@PAGE
Lloh634:
	add	x8, x8, l__unnamed_cfstring_.309@PAGEOFF
	str	x0, [sp, #2448]
	str	x8, [sp, #2376]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh635:
	adrp	x8, _gCfg@PAGE
Lloh636:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	d11, #0.50000000
	fmul	d0, d0, d11
Ltmp633:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp634:
; %bb.270:
	mov	x22, x0
Lloh637:
	adrp	x8, lCPI9_2@PAGE
Lloh638:
	ldr	d0, [x8, lCPI9_2@PAGEOFF]
	fmul	d0, d10, d0
	fmov	d1, #1.50000000
	fminnm	d10, d0, d1
Lloh639:
	adrp	x8, l__unnamed_cfstring_.312@PAGE
Lloh640:
	add	x8, x8, l__unnamed_cfstring_.312@PAGEOFF
	str	x0, [sp, #2456]
	str	x8, [sp, #2384]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh641:
	adrp	x8, _gCfg@PAGE
Lloh642:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmul	d0, d0, d11
	fsub	d0, d0, d10
Ltmp635:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp636:
; %bb.271:
	mov	x25, x0
	str	x0, [sp, #2464]
Lloh643:
	adrp	x8, l__unnamed_cfstring_.315@PAGE
Lloh644:
	add	x8, x8, l__unnamed_cfstring_.315@PAGEOFF
	str	x8, [sp, #2392]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh645:
	adrp	x8, _gCfg@PAGE
Lloh646:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fsub	d0, d0, d10
Ltmp637:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp638:
; %bb.272:
	mov	x21, x0
	str	x0, [sp, #2472]
Lloh647:
	adrp	x8, l__unnamed_cfstring_.318@PAGE
Lloh648:
	add	x8, x8, l__unnamed_cfstring_.318@PAGEOFF
	str	x8, [sp, #2400]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp639:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp640:
; %bb.273:
	mov	x26, x0
	str	x0, [sp, #2480]
Lloh649:
	adrp	x8, l__unnamed_cfstring_.261@PAGE
Lloh650:
	add	x8, x8, l__unnamed_cfstring_.261@PAGEOFF
	str	x8, [sp, #2408]
	ldr	x19, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh651:
	adrp	x8, _gCfg@PAGE
Lloh652:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	w0, [x8, #80]
	ldr	d0, [x8]
Ltmp641:
	bl	_tsp_corner_radius
Ltmp642:
; %bb.274:
Ltmp643:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp644:
; %bb.275:
	mov	x28, x0
Lloh653:
	adrp	x8, l__unnamed_cfstring_.321@PAGE
Lloh654:
	add	x8, x8, l__unnamed_cfstring_.321@PAGEOFF
	str	x8, [sp, #2416]
Lloh655:
	adrp	x8, l__unnamed_cfstring_.330@PAGE
Lloh656:
	add	x8, x8, l__unnamed_cfstring_.330@PAGEOFF
Lloh657:
	adrp	x9, _gCfg@PAGE+80
Lloh658:
	ldr	w9, [x9, _gCfg@PAGEOFF+80]
Lloh659:
	adrp	x10, l__unnamed_cfstring_.327@PAGE
Lloh660:
	add	x10, x10, l__unnamed_cfstring_.327@PAGEOFF
	cmp	w9, #1
Lloh661:
	adrp	x11, l__unnamed_cfstring_.324@PAGE
Lloh662:
	add	x11, x11, l__unnamed_cfstring_.324@PAGEOFF
	csel	x8, x10, x8, eq
	cmp	w9, #0
	csel	x8, x11, x8, eq
	str	x0, [sp, #2488]
	str	x8, [sp, #2496]
Lloh663:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh664:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp645:
	add	x2, sp, #2424
	add	x3, sp, #2344
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #10                         ; =0xa
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp646:
; %bb.276:
Ltmp647:
	mov	x19, x0
Lloh665:
	adrp	x3, l__unnamed_cfstring_.333@PAGE
Lloh666:
	add	x3, x3, l__unnamed_cfstring_.333@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp648:
; %bb.277:
Ltmp649:
	mov	x0, x19
	bl	_objc_release
Ltmp650:
; %bb.278:
Ltmp651:
	mov	x0, x28
	bl	_objc_release
Ltmp652:
; %bb.279:
Ltmp653:
	mov	x0, x26
	bl	_objc_release
Ltmp654:
; %bb.280:
Ltmp655:
	mov	x0, x21
	bl	_objc_release
Ltmp656:
; %bb.281:
Ltmp657:
	mov	x0, x25
	bl	_objc_release
Ltmp658:
; %bb.282:
Ltmp659:
	mov	x0, x22
	bl	_objc_release
Ltmp660:
; %bb.283:
Ltmp661:
	mov	x0, x24
	bl	_objc_release
Ltmp662:
; %bb.284:
Ltmp663:
	mov	x0, x23
	bl	_objc_release
Ltmp664:
; %bb.285:
Ltmp665:
	mov	x0, x20
	bl	_objc_release
Ltmp666:
; %bb.286:
Ltmp667:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp668:
; %bb.287:
Lloh667:
	adrp	x8, l__unnamed_cfstring_.58@PAGE
Lloh668:
	add	x8, x8, l__unnamed_cfstring_.58@PAGEOFF
	str	x8, [sp, #1960]
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w2, [x8, _gEnabledPref@PAGEOFF]
Ltmp669:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp670:
; %bb.288:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [sp, #2152]
Lloh669:
	adrp	x8, l__unnamed_cfstring_.336@PAGE
Lloh670:
	add	x8, x8, l__unnamed_cfstring_.336@PAGEOFF
	str	x8, [sp, #1968]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh671:
	adrp	x8, _gButtonNatX@PAGE
Lloh672:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp671:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp672:
; %bb.289:
	ldr	x8, [sp, #344]                  ; 8-byte Folded Reload
	str	x8, [sp, #2160]
Lloh673:
	adrp	x8, l__unnamed_cfstring_.339@PAGE
Lloh674:
	add	x8, x8, l__unnamed_cfstring_.339@PAGEOFF
	str	x8, [sp, #1976]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh675:
	adrp	x8, _gButtonNatY@PAGE
Lloh676:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp673:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp674:
; %bb.290:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #2168]
Lloh677:
	adrp	x8, l__unnamed_cfstring_.342@PAGE
Lloh678:
	add	x8, x8, l__unnamed_cfstring_.342@PAGEOFF
	str	x8, [sp, #1984]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gHasSavedPos@PAGE
	ldrb	w2, [x8, _gHasSavedPos@PAGEOFF]
Ltmp675:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp676:
; %bb.291:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #2176]
Lloh679:
	adrp	x8, l__unnamed_cfstring_.345@PAGE
Lloh680:
	add	x8, x8, l__unnamed_cfstring_.345@PAGEOFF
	str	x8, [sp, #1992]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh681:
	adrp	x8, _gCfg@PAGE
Lloh682:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp677:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp678:
; %bb.292:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #2184]
Lloh683:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh684:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
	str	x8, [sp, #2000]
Lloh685:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh686:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh687:
	adrp	x8, _gCfg@PAGE+80
Lloh688:
	ldr	w0, [x8, _gCfg@PAGEOFF+80]
Ltmp679:
	bl	_tsp_shape_name
Ltmp680:
; %bb.293:
Ltmp681:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp682:
; %bb.294:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	str	x8, [sp, #2192]
Lloh689:
	adrp	x8, l__unnamed_cfstring_.258@PAGE
Lloh690:
	add	x8, x8, l__unnamed_cfstring_.258@PAGEOFF
	str	x8, [sp, #2008]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh691:
	adrp	x8, _gCfg@PAGE+8
Lloh692:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
Ltmp683:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp684:
; %bb.295:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #2200]
Lloh693:
	adrp	x8, l__unnamed_cfstring_.348@PAGE
Lloh694:
	add	x8, x8, l__unnamed_cfstring_.348@PAGEOFF
	str	x8, [sp, #2016]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh695:
	adrp	x8, _gCfg@PAGE+16
Lloh696:
	ldr	d0, [x8, _gCfg@PAGEOFF+16]
Ltmp685:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp686:
; %bb.296:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #2208]
Lloh697:
	adrp	x8, l__unnamed_cfstring_.351@PAGE
Lloh698:
	add	x8, x8, l__unnamed_cfstring_.351@PAGEOFF
	str	x8, [sp, #2024]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh699:
	adrp	x8, _gCfg@PAGE+24
Lloh700:
	ldr	d0, [x8, _gCfg@PAGEOFF+24]
Ltmp687:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp688:
; %bb.297:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #2216]
Lloh701:
	adrp	x8, l__unnamed_cfstring_.354@PAGE
Lloh702:
	add	x8, x8, l__unnamed_cfstring_.354@PAGEOFF
	str	x8, [sp, #2032]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh703:
	adrp	x8, _gCfg@PAGE+32
Lloh704:
	ldr	d0, [x8, _gCfg@PAGEOFF+32]
Ltmp689:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp690:
; %bb.298:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #2224]
Lloh705:
	adrp	x8, l__unnamed_cfstring_.357@PAGE
Lloh706:
	add	x8, x8, l__unnamed_cfstring_.357@PAGEOFF
	str	x8, [sp, #2040]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x19, _gCfg@PAGE+40
	ldr	d0, [x19, _gCfg@PAGEOFF+40]
Ltmp691:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp692:
; %bb.299:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #2232]
Lloh707:
	adrp	x8, l__unnamed_cfstring_.360@PAGE
Lloh708:
	add	x8, x8, l__unnamed_cfstring_.360@PAGEOFF
	str	x8, [sp, #2048]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x19, _gCfg@PAGEOFF+40]
Ltmp693:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp694:
; %bb.300:
	mov	x24, x0
	str	x0, [sp, #2240]
Lloh709:
	adrp	x8, l__unnamed_cfstring_.363@PAGE
Lloh710:
	add	x8, x8, l__unnamed_cfstring_.363@PAGEOFF
	str	x8, [sp, #2056]
	ldr	x19, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp695:
Lloh711:
	adrp	x0, _gCfg@PAGE
Lloh712:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_rate_lower_hz
Ltmp696:
; %bb.301:
Ltmp697:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp698:
; %bb.302:
	mov	x19, x0
	str	x0, [sp, #2248]
Lloh713:
	adrp	x8, l__unnamed_cfstring_.366@PAGE
Lloh714:
	add	x8, x8, l__unnamed_cfstring_.366@PAGEOFF
	str	x8, [sp, #2064]
	ldr	x20, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp699:
Lloh715:
	adrp	x0, _gCfg@PAGE
Lloh716:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_rate_upper_hz
Ltmp700:
; %bb.303:
Ltmp701:
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp702:
; %bb.304:
	mov	x23, x0
	str	x0, [sp, #2256]
Lloh717:
	adrp	x8, l__unnamed_cfstring_.369@PAGE
Lloh718:
	add	x8, x8, l__unnamed_cfstring_.369@PAGEOFF
	str	x8, [sp, #2072]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh719:
	adrp	x8, _gCfg@PAGE+48
Lloh720:
	ldr	d0, [x8, _gCfg@PAGEOFF+48]
Ltmp703:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp704:
; %bb.305:
	mov	x22, x0
	str	x0, [sp, #2264]
Lloh721:
	adrp	x8, l__unnamed_cfstring_.372@PAGE
Lloh722:
	add	x8, x8, l__unnamed_cfstring_.372@PAGEOFF
	str	x8, [sp, #2080]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh723:
	adrp	x8, _gCfg@PAGE+56
Lloh724:
	ldr	d0, [x8, _gCfg@PAGEOFF+56]
Ltmp705:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp706:
; %bb.306:
	mov	x20, x0
	str	x0, [sp, #2272]
Lloh725:
	adrp	x8, l__unnamed_cfstring_.375@PAGE
Lloh726:
	add	x8, x8, l__unnamed_cfstring_.375@PAGEOFF
	str	x8, [sp, #2088]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh727:
	adrp	x8, _gCfg@PAGE+64
Lloh728:
	ldr	d0, [x8, _gCfg@PAGEOFF+64]
Ltmp707:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp708:
; %bb.307:
	mov	x21, x0
	str	x0, [sp, #2280]
Lloh729:
	adrp	x8, l__unnamed_cfstring_.378@PAGE
Lloh730:
	add	x8, x8, l__unnamed_cfstring_.378@PAGEOFF
	str	x8, [sp, #2096]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh731:
	adrp	x8, _gCfg@PAGE+72
Lloh732:
	ldr	d0, [x8, _gCfg@PAGEOFF+72]
Ltmp709:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp710:
; %bb.308:
	mov	x25, x0
	str	x0, [sp, #2288]
Lloh733:
	adrp	x8, l__unnamed_cfstring_.381@PAGE
Lloh734:
	add	x8, x8, l__unnamed_cfstring_.381@PAGEOFF
	str	x8, [sp, #2104]
	ldr	x26, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp711:
Lloh735:
	adrp	x0, _gCfg@PAGE
Lloh736:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_effective_max_hold_ms
Ltmp712:
; %bb.309:
Ltmp713:
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp714:
; %bb.310:
	mov	x26, x0
Lloh737:
	adrp	x8, l__unnamed_nsarray_@PAGE
Lloh738:
	add	x8, x8, l__unnamed_nsarray_@PAGEOFF
	str	x0, [sp, #2296]
	str	x8, [sp, #2304]
Lloh739:
	adrp	x8, l__unnamed_cfstring_.384@PAGE
Lloh740:
	add	x8, x8, l__unnamed_cfstring_.384@PAGEOFF
Lloh741:
	adrp	x9, l__unnamed_cfstring_.402@PAGE
Lloh742:
	add	x9, x9, l__unnamed_cfstring_.402@PAGEOFF
	str	x8, [sp, #2112]
	str	x9, [sp, #2120]
Lloh743:
	adrp	x8, l__unnamed_nsarray_.409@PAGE
Lloh744:
	add	x8, x8, l__unnamed_nsarray_.409@PAGEOFF
Lloh745:
	adrp	x9, l__unnamed_cfstring_.412@PAGE
Lloh746:
	add	x9, x9, l__unnamed_cfstring_.412@PAGEOFF
Lloh747:
	adrp	x10, l__unnamed_nsdictionary_@PAGE
Lloh748:
	add	x10, x10, l__unnamed_nsdictionary_@PAGEOFF
	str	x8, [sp, #2312]
	str	x10, [sp, #2320]
Lloh749:
	adrp	x8, l__unnamed_cfstring_.427@PAGE
Lloh750:
	add	x8, x8, l__unnamed_cfstring_.427@PAGEOFF
	str	x9, [sp, #2128]
	str	x8, [sp, #2136]
Lloh751:
	adrp	x8, l__unnamed_nsdictionary_.433@PAGE
Lloh752:
	add	x8, x8, l__unnamed_nsdictionary_.433@PAGEOFF
Lloh753:
	adrp	x9, l__unnamed_cfstring_.436@PAGE
Lloh754:
	add	x9, x9, l__unnamed_cfstring_.436@PAGEOFF
	str	x9, [sp, #2144]
Lloh755:
	adrp	x9, l__unnamed_nsarray_.448@PAGE
Lloh756:
	add	x9, x9, l__unnamed_nsarray_.448@PAGEOFF
	str	x8, [sp, #2328]
	str	x9, [sp, #2336]
Lloh757:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh758:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp715:
	add	x2, sp, #2152
	add	x3, sp, #1960
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #24                         ; =0x18
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp716:
; %bb.311:
Ltmp717:
	mov	x28, x0
Lloh759:
	adrp	x3, l__unnamed_cfstring_.451@PAGE
Lloh760:
	add	x3, x3, l__unnamed_cfstring_.451@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
Ltmp718:
; %bb.312:
Ltmp719:
	mov	x0, x28
	bl	_objc_release
Ltmp720:
; %bb.313:
Ltmp721:
	mov	x0, x26
	bl	_objc_release
Ltmp722:
; %bb.314:
Ltmp723:
	mov	x0, x25
	bl	_objc_release
Ltmp724:
; %bb.315:
Ltmp725:
	mov	x0, x21
	bl	_objc_release
Ltmp726:
; %bb.316:
Ltmp727:
	mov	x0, x20
	bl	_objc_release
Ltmp728:
; %bb.317:
Ltmp729:
	mov	x0, x22
	bl	_objc_release
Ltmp730:
; %bb.318:
Ltmp731:
	mov	x0, x23
	bl	_objc_release
Ltmp732:
; %bb.319:
Ltmp733:
	mov	x0, x19
	bl	_objc_release
Ltmp734:
; %bb.320:
Ltmp735:
	mov	x0, x24
	bl	_objc_release
Ltmp736:
; %bb.321:
Ltmp737:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp738:
; %bb.322:
Ltmp739:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp740:
; %bb.323:
Ltmp741:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp742:
; %bb.324:
Ltmp743:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp744:
; %bb.325:
Ltmp745:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp746:
; %bb.326:
Ltmp747:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp748:
; %bb.327:
Ltmp749:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp750:
; %bb.328:
Ltmp751:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp752:
; %bb.329:
Ltmp753:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp754:
; %bb.330:
Ltmp755:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp756:
; %bb.331:
Ltmp757:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp758:
; %bb.332:
Lloh761:
	adrp	x8, l__unnamed_cfstring_.454@PAGE
Lloh762:
	add	x8, x8, l__unnamed_cfstring_.454@PAGEOFF
	str	x8, [sp, #1720]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp759:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp760:
; %bb.333:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	str	x8, [sp, #1840]
Lloh763:
	adrp	x8, l__unnamed_cfstring_.457@PAGE
Lloh764:
	add	x8, x8, l__unnamed_cfstring_.457@PAGEOFF
	str	x8, [sp, #1728]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp761:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp762:
; %bb.334:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [sp, #1848]
Lloh765:
	adrp	x8, l__unnamed_cfstring_.460@PAGE
Lloh766:
	add	x8, x8, l__unnamed_cfstring_.460@PAGEOFF
	str	x8, [sp, #1736]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp763:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp764:
; %bb.335:
	ldr	x8, [sp, #344]                  ; 8-byte Folded Reload
	str	x8, [sp, #1856]
Lloh767:
	adrp	x8, l__unnamed_cfstring_.463@PAGE
Lloh768:
	add	x8, x8, l__unnamed_cfstring_.463@PAGEOFF
	str	x8, [sp, #1744]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp765:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp766:
; %bb.336:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #1864]
Lloh769:
	adrp	x8, l__unnamed_cfstring_.466@PAGE
Lloh770:
	add	x8, x8, l__unnamed_cfstring_.466@PAGEOFF
	str	x8, [sp, #1752]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp767:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp768:
; %bb.337:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #1872]
Lloh771:
	adrp	x8, l__unnamed_cfstring_.469@PAGE
Lloh772:
	add	x8, x8, l__unnamed_cfstring_.469@PAGEOFF
	str	x8, [sp, #1760]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp769:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp770:
; %bb.338:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #1880]
Lloh773:
	adrp	x8, l__unnamed_cfstring_.472@PAGE
Lloh774:
	add	x8, x8, l__unnamed_cfstring_.472@PAGEOFF
	str	x8, [sp, #1768]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp771:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp772:
; %bb.339:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #1888]
Lloh775:
	adrp	x8, l__unnamed_cfstring_.475@PAGE
Lloh776:
	add	x8, x8, l__unnamed_cfstring_.475@PAGEOFF
	str	x8, [sp, #1776]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp773:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp774:
; %bb.340:
	mov	x19, x0
	str	x0, [sp, #1896]
Lloh777:
	adrp	x8, l__unnamed_cfstring_.478@PAGE
Lloh778:
	add	x8, x8, l__unnamed_cfstring_.478@PAGEOFF
	str	x8, [sp, #1784]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp775:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp776:
; %bb.341:
	mov	x22, x0
	str	x0, [sp, #1904]
Lloh779:
	adrp	x8, l__unnamed_cfstring_.481@PAGE
Lloh780:
	add	x8, x8, l__unnamed_cfstring_.481@PAGEOFF
	str	x8, [sp, #1792]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp777:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp778:
; %bb.342:
	mov	x20, x0
	str	x0, [sp, #1912]
Lloh781:
	adrp	x8, l__unnamed_cfstring_.484@PAGE
Lloh782:
	add	x8, x8, l__unnamed_cfstring_.484@PAGEOFF
	str	x8, [sp, #1800]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp779:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp780:
; %bb.343:
	mov	x21, x0
	str	x0, [sp, #1920]
Lloh783:
	adrp	x8, l__unnamed_cfstring_.107@PAGE
Lloh784:
	add	x8, x8, l__unnamed_cfstring_.107@PAGEOFF
	str	x8, [sp, #1808]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #728]
Ltmp781:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp782:
; %bb.344:
	mov	x24, x0
	str	x0, [sp, #1928]
Lloh785:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh786:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #1816]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #752]
Ltmp783:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp784:
; %bb.345:
	mov	x25, x0
	str	x0, [sp, #1936]
Lloh787:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh788:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #1824]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #736]
Ltmp785:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp786:
; %bb.346:
	mov	x26, x0
	str	x0, [sp, #1944]
Lloh789:
	adrp	x8, l__unnamed_cfstring_.118@PAGE
Lloh790:
	add	x8, x8, l__unnamed_cfstring_.118@PAGEOFF
	str	x8, [sp, #1832]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #744]
Ltmp787:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp788:
; %bb.347:
	mov	x28, x0
	str	x0, [sp, #1952]
Lloh791:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh792:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp789:
	add	x2, sp, #1840
	add	x3, sp, #1720
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #15                         ; =0xf
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp790:
; %bb.348:
Ltmp791:
	mov	x23, x0
Lloh793:
	adrp	x3, l__unnamed_cfstring_.487@PAGE
Lloh794:
	add	x3, x3, l__unnamed_cfstring_.487@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp792:
; %bb.349:
Ltmp793:
	mov	x0, x23
	bl	_objc_release
Ltmp794:
; %bb.350:
Ltmp795:
	mov	x0, x28
	bl	_objc_release
Ltmp796:
; %bb.351:
Ltmp797:
	mov	x0, x26
	bl	_objc_release
Ltmp798:
; %bb.352:
Ltmp799:
	mov	x0, x25
	bl	_objc_release
Ltmp800:
; %bb.353:
Ltmp801:
	mov	x0, x24
	bl	_objc_release
Ltmp802:
; %bb.354:
Ltmp803:
	mov	x0, x21
	bl	_objc_release
Ltmp804:
; %bb.355:
Ltmp805:
	mov	x0, x20
	bl	_objc_release
Ltmp806:
; %bb.356:
Ltmp807:
	mov	x0, x22
	bl	_objc_release
Ltmp808:
; %bb.357:
Ltmp809:
	mov	x0, x19
	bl	_objc_release
Ltmp810:
; %bb.358:
Ltmp811:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp812:
; %bb.359:
Ltmp813:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp814:
; %bb.360:
Ltmp815:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp816:
; %bb.361:
Ltmp817:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp818:
; %bb.362:
Ltmp819:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp820:
; %bb.363:
Ltmp821:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp822:
; %bb.364:
Ltmp823:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp824:
; %bb.365:
Lloh795:
	adrp	x8, l__unnamed_cfstring_.490@PAGE
Lloh796:
	add	x8, x8, l__unnamed_cfstring_.490@PAGEOFF
	str	x8, [sp, #1176]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #632]
Ltmp825:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp826:
; %bb.366:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	str	x8, [sp, #1448]
Lloh797:
	adrp	x8, l__unnamed_cfstring_.493@PAGE
Lloh798:
	add	x8, x8, l__unnamed_cfstring_.493@PAGEOFF
	str	x8, [sp, #1184]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #656]
Ltmp827:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp828:
; %bb.367:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [sp, #1456]
Lloh799:
	adrp	x8, l__unnamed_cfstring_.496@PAGE
Lloh800:
	add	x8, x8, l__unnamed_cfstring_.496@PAGEOFF
	str	x8, [sp, #1192]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #640]
Ltmp829:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp830:
; %bb.368:
	ldr	x8, [sp, #344]                  ; 8-byte Folded Reload
	str	x8, [sp, #1464]
Lloh801:
	adrp	x8, l__unnamed_cfstring_.499@PAGE
Lloh802:
	add	x8, x8, l__unnamed_cfstring_.499@PAGEOFF
	str	x8, [sp, #1200]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #648]
Ltmp831:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp832:
; %bb.369:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #1472]
Lloh803:
	adrp	x8, l__unnamed_cfstring_.502@PAGE
Lloh804:
	add	x8, x8, l__unnamed_cfstring_.502@PAGEOFF
	str	x8, [sp, #1208]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #664]
Ltmp833:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp834:
; %bb.370:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #1480]
Lloh805:
	adrp	x8, l__unnamed_cfstring_.505@PAGE
Lloh806:
	add	x8, x8, l__unnamed_cfstring_.505@PAGEOFF
	str	x8, [sp, #1216]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #592]
Ltmp835:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp836:
; %bb.371:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #1488]
Lloh807:
	adrp	x8, l__unnamed_cfstring_.508@PAGE
Lloh808:
	add	x8, x8, l__unnamed_cfstring_.508@PAGEOFF
	str	x8, [sp, #1224]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #616]
Ltmp837:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp838:
; %bb.372:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #1496]
Lloh809:
	adrp	x8, l__unnamed_cfstring_.511@PAGE
Lloh810:
	add	x8, x8, l__unnamed_cfstring_.511@PAGEOFF
	str	x8, [sp, #1232]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #600]
Ltmp839:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp840:
; %bb.373:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #1504]
Lloh811:
	adrp	x8, l__unnamed_cfstring_.514@PAGE
Lloh812:
	add	x8, x8, l__unnamed_cfstring_.514@PAGEOFF
	str	x8, [sp, #1240]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #608]
Ltmp841:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp842:
; %bb.374:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #1512]
Lloh813:
	adrp	x8, l__unnamed_cfstring_.517@PAGE
Lloh814:
	add	x8, x8, l__unnamed_cfstring_.517@PAGEOFF
	str	x8, [sp, #1248]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #624]
Ltmp843:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp844:
; %bb.375:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #1520]
Lloh815:
	adrp	x8, l__unnamed_cfstring_.520@PAGE
Lloh816:
	add	x8, x8, l__unnamed_cfstring_.520@PAGEOFF
	str	x8, [sp, #1256]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp845:
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp846:
; %bb.376:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #1528]
Lloh817:
	adrp	x8, l__unnamed_cfstring_.523@PAGE
Lloh818:
	add	x8, x8, l__unnamed_cfstring_.523@PAGEOFF
	str	x8, [sp, #1264]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #552]
Ltmp847:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp848:
; %bb.377:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #1536]
Lloh819:
	adrp	x8, l__unnamed_cfstring_.526@PAGE
Lloh820:
	add	x8, x8, l__unnamed_cfstring_.526@PAGEOFF
	str	x8, [sp, #1272]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #576]
Ltmp849:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp850:
; %bb.378:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #1544]
Lloh821:
	adrp	x8, l__unnamed_cfstring_.529@PAGE
Lloh822:
	add	x8, x8, l__unnamed_cfstring_.529@PAGEOFF
	str	x8, [sp, #1280]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #560]
Ltmp851:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp852:
; %bb.379:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #1552]
Lloh823:
	adrp	x8, l__unnamed_cfstring_.532@PAGE
Lloh824:
	add	x8, x8, l__unnamed_cfstring_.532@PAGEOFF
	str	x8, [sp, #1288]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #568]
Ltmp853:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp854:
; %bb.380:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	str	x8, [sp, #1560]
Lloh825:
	adrp	x8, l__unnamed_cfstring_.535@PAGE
Lloh826:
	add	x8, x8, l__unnamed_cfstring_.535@PAGEOFF
	str	x8, [sp, #1296]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #584]
Ltmp855:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp856:
; %bb.381:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #1568]
Lloh827:
	adrp	x8, l__unnamed_cfstring_.538@PAGE
Lloh828:
	add	x8, x8, l__unnamed_cfstring_.538@PAGEOFF
	str	x8, [sp, #1304]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp857:
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp858:
; %bb.382:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	str	x8, [sp, #1576]
Lloh829:
	adrp	x8, l__unnamed_cfstring_.541@PAGE
Lloh830:
	add	x8, x8, l__unnamed_cfstring_.541@PAGEOFF
	str	x8, [sp, #1312]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #512]
Ltmp859:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp860:
; %bb.383:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	str	x8, [sp, #1584]
Lloh831:
	adrp	x8, l__unnamed_cfstring_.544@PAGE
Lloh832:
	add	x8, x8, l__unnamed_cfstring_.544@PAGEOFF
	str	x8, [sp, #1320]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #544]
Ltmp861:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp862:
; %bb.384:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp, #1592]
Lloh833:
	adrp	x8, l__unnamed_cfstring_.547@PAGE
Lloh834:
	add	x8, x8, l__unnamed_cfstring_.547@PAGEOFF
	str	x8, [sp, #1328]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #504]
Ltmp863:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp864:
; %bb.385:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	str	x8, [sp, #1600]
Lloh835:
	adrp	x8, l__unnamed_cfstring_.550@PAGE
Lloh836:
	add	x8, x8, l__unnamed_cfstring_.550@PAGEOFF
	str	x8, [sp, #1336]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #520]
Ltmp865:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp866:
; %bb.386:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	str	x8, [sp, #1608]
Lloh837:
	adrp	x8, l__unnamed_cfstring_.553@PAGE
Lloh838:
	add	x8, x8, l__unnamed_cfstring_.553@PAGEOFF
	str	x8, [sp, #1344]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #528]
Ltmp867:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp868:
; %bb.387:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	str	x8, [sp, #1616]
Lloh839:
	adrp	x8, l__unnamed_cfstring_.556@PAGE
Lloh840:
	add	x8, x8, l__unnamed_cfstring_.556@PAGEOFF
	str	x8, [sp, #1352]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #480]
Ltmp869:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp870:
; %bb.388:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	str	x8, [sp, #1624]
Lloh841:
	adrp	x8, l__unnamed_cfstring_.559@PAGE
Lloh842:
	add	x8, x8, l__unnamed_cfstring_.559@PAGEOFF
	str	x8, [sp, #1360]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #488]
Ltmp871:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp872:
; %bb.389:
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	str	x8, [sp, #1632]
Lloh843:
	adrp	x8, l__unnamed_cfstring_.562@PAGE
Lloh844:
	add	x8, x8, l__unnamed_cfstring_.562@PAGEOFF
	str	x8, [sp, #1368]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #536]
Ltmp873:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp874:
; %bb.390:
	mov	x28, x0
	str	x0, [sp, #1640]
Lloh845:
	adrp	x8, l__unnamed_cfstring_.565@PAGE
Lloh846:
	add	x8, x8, l__unnamed_cfstring_.565@PAGEOFF
	str	x8, [sp, #1376]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #496]
Ltmp875:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp876:
; %bb.391:
	mov	x23, x0
Lloh847:
	adrp	x8, l__unnamed_cfstring_.568@PAGE
Lloh848:
	add	x8, x8, l__unnamed_cfstring_.568@PAGEOFF
Lloh849:
	adrp	x9, l__unnamed_cfstring_.571@PAGE
Lloh850:
	add	x9, x9, l__unnamed_cfstring_.571@PAGEOFF
	str	x0, [sp, #1648]
	str	x9, [sp, #1656]
Lloh851:
	adrp	x9, l__unnamed_cfstring_.574@PAGE
Lloh852:
	add	x9, x9, l__unnamed_cfstring_.574@PAGEOFF
	str	x8, [sp, #1384]
	str	x9, [sp, #1392]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh853:
	adrp	x8, _gPointSampleCount@PAGE
Lloh854:
	ldr	w2, [x8, _gPointSampleCount@PAGEOFF]
Ltmp877:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp878:
; %bb.392:
	mov	x19, x0
Lloh855:
	adrp	x8, l__unnamed_cfstring_.577@PAGE
Lloh856:
	add	x8, x8, l__unnamed_cfstring_.577@PAGEOFF
Lloh857:
	adrp	x9, l__unnamed_cfstring_.580@PAGE
Lloh858:
	add	x9, x9, l__unnamed_cfstring_.580@PAGEOFF
	str	x0, [sp, #1664]
	str	x9, [sp, #1672]
Lloh859:
	adrp	x9, l__unnamed_cfstring_.583@PAGE
Lloh860:
	add	x9, x9, l__unnamed_cfstring_.583@PAGEOFF
	str	x8, [sp, #1400]
	str	x9, [sp, #1408]
	ldp	q0, q1, [sp, #512]
	stp	q0, q1, [sp, #432]
	ldr	x8, [sp, #544]
	str	x8, [sp, #464]
Ltmp879:
	add	x0, sp, #432
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp880:
; %bb.393:
	mov	x22, x0
	str	x0, [sp, #1680]
Lloh861:
	adrp	x8, l__unnamed_cfstring_.586@PAGE
Lloh862:
	add	x8, x8, l__unnamed_cfstring_.586@PAGEOFF
	str	x8, [sp, #1416]
	add	x8, sp, #217
	ldur	q0, [x8, #255]
	add	x8, sp, #233
	ldur	q1, [x8, #255]
	stp	q0, q1, [sp, #432]
	ldr	x8, [sp, #504]
	str	x8, [sp, #464]
Ltmp881:
	add	x0, sp, #432
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp882:
; %bb.394:
	mov	x21, x0
	add	x24, sp, #552
	str	x0, [sp, #1688]
Lloh863:
	adrp	x8, l__unnamed_cfstring_.589@PAGE
Lloh864:
	add	x8, x8, l__unnamed_cfstring_.589@PAGEOFF
	str	x8, [sp, #1424]
	ldp	q0, q1, [x24, #80]
	stp	q0, q1, [sp, #432]
	ldr	x8, [sp, #664]
	str	x8, [sp, #464]
Ltmp883:
	add	x0, sp, #432
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp884:
; %bb.395:
	mov	x20, x0
	str	x0, [sp, #1696]
Lloh865:
	adrp	x8, l__unnamed_cfstring_.592@PAGE
Lloh866:
	add	x8, x8, l__unnamed_cfstring_.592@PAGEOFF
	str	x8, [sp, #1432]
	ldp	q0, q1, [sp, #592]
	stp	q0, q1, [sp, #432]
	ldr	x8, [sp, #624]
	str	x8, [sp, #464]
Ltmp885:
	add	x0, sp, #432
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp886:
; %bb.396:
	mov	x26, x0
	str	x0, [sp, #1704]
Lloh867:
	adrp	x8, l__unnamed_cfstring_.595@PAGE
Lloh868:
	add	x8, x8, l__unnamed_cfstring_.595@PAGEOFF
	str	x8, [sp, #1440]
	add	x8, sp, #297
	ldur	q0, [x8, #255]
	ldr	q1, [x24, #16]
	stp	q0, q1, [sp, #432]
	ldr	x8, [sp, #584]
	str	x8, [sp, #464]
Ltmp887:
	add	x0, sp, #432
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp888:
; %bb.397:
	mov	x24, x0
	str	x0, [sp, #1712]
Lloh869:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh870:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp889:
	add	x2, sp, #1448
	add	x3, sp, #1176
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #34                         ; =0x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp890:
; %bb.398:
Ltmp891:
	mov	x25, x0
Lloh871:
	adrp	x3, l__unnamed_cfstring_.598@PAGE
Lloh872:
	add	x3, x3, l__unnamed_cfstring_.598@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp892:
; %bb.399:
Ltmp894:
	mov	x0, x25
	bl	_objc_release
Ltmp895:
; %bb.400:
Ltmp896:
	mov	x0, x24
	bl	_objc_release
Ltmp897:
; %bb.401:
Ltmp898:
	mov	x0, x26
	bl	_objc_release
Ltmp899:
; %bb.402:
Ltmp900:
	mov	x0, x20
	bl	_objc_release
Ltmp901:
; %bb.403:
Ltmp902:
	mov	x0, x21
	bl	_objc_release
Ltmp903:
; %bb.404:
Ltmp904:
	mov	x0, x22
	bl	_objc_release
Ltmp905:
; %bb.405:
Ltmp906:
	mov	x0, x19
	bl	_objc_release
Ltmp907:
; %bb.406:
Ltmp908:
	mov	x0, x23
	bl	_objc_release
Ltmp909:
; %bb.407:
Ltmp910:
	mov	x0, x28
	bl	_objc_release
Ltmp911:
; %bb.408:
Ltmp912:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp913:
; %bb.409:
Ltmp914:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp915:
; %bb.410:
Ltmp916:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp917:
; %bb.411:
Ltmp918:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp919:
; %bb.412:
Ltmp920:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp921:
; %bb.413:
Ltmp922:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp923:
; %bb.414:
Ltmp924:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp925:
; %bb.415:
Ltmp926:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp927:
; %bb.416:
Ltmp928:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp929:
; %bb.417:
Ltmp930:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp931:
; %bb.418:
Ltmp932:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp933:
; %bb.419:
Ltmp934:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp935:
; %bb.420:
Ltmp936:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp937:
; %bb.421:
Ltmp938:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp939:
; %bb.422:
Ltmp940:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp941:
; %bb.423:
Ltmp942:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp943:
; %bb.424:
Ltmp944:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp945:
; %bb.425:
Ltmp946:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp947:
; %bb.426:
Ltmp948:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp949:
; %bb.427:
Ltmp950:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp951:
; %bb.428:
Ltmp952:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp953:
; %bb.429:
Ltmp954:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp955:
; %bb.430:
Ltmp956:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp957:
; %bb.431:
Ltmp958:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp959:
; %bb.432:
Lloh873:
	adrp	x8, _gLastPoints@PAGE
Lloh874:
	ldr	x0, [x8, _gLastPoints@PAGEOFF]
	cbz	x0, LBB9_435
; %bb.433:
Lloh875:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh876:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
Ltmp960:
	bl	_objc_msgSend
Ltmp961:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
; %bb.434:
	mov	x2, x0
	b	LBB9_436
LBB9_435:
Lloh877:
	adrp	x2, ___NSArray0__struct@GOTPAGE
Lloh878:
	ldr	x2, [x2, ___NSArray0__struct@GOTPAGEOFF]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
LBB9_436:
Ltmp962:
Lloh879:
	adrp	x3, l__unnamed_cfstring_.603@PAGE
Lloh880:
	add	x3, x3, l__unnamed_cfstring_.603@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	str	x2, [sp, #376]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp963:
; %bb.437:
Lloh881:
	adrp	x8, _gLastPoint@PAGE
Lloh882:
	ldr	x8, [x8, _gLastPoint@PAGEOFF]
Lloh883:
	adrp	x9, ___NSDictionary0__struct@GOTPAGE
Lloh884:
	ldr	x9, [x9, ___NSDictionary0__struct@GOTPAGEOFF]
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp964:
Lloh885:
	adrp	x3, l__unnamed_cfstring_.606@PAGE
Lloh886:
	add	x3, x3, l__unnamed_cfstring_.606@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp965:
; %bb.438:
Lloh887:
	adrp	x8, l__unnamed_cfstring_.609@PAGE
Lloh888:
	add	x8, x8, l__unnamed_cfstring_.609@PAGEOFF
	str	x8, [sp, #1128]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gPendingDown@PAGE
	ldrb	w2, [x8, _gPendingDown@PAGEOFF]
Ltmp966:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp967:
; %bb.439:
	mov	x20, x0
	str	x0, [sp, #1152]
Lloh889:
	adrp	x8, l__unnamed_cfstring_.612@PAGE
Lloh890:
	add	x8, x8, l__unnamed_cfstring_.612@PAGEOFF
	str	x8, [sp, #1136]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh891:
	adrp	x8, _gPendingUx@PAGE
Lloh892:
	ldr	d0, [x8, _gPendingUx@PAGEOFF]
Ltmp968:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp969:
; %bb.440:
	mov	x21, x0
	str	x0, [sp, #1160]
Lloh893:
	adrp	x8, l__unnamed_cfstring_.615@PAGE
Lloh894:
	add	x8, x8, l__unnamed_cfstring_.615@PAGEOFF
	str	x8, [sp, #1144]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh895:
	adrp	x8, _gPendingUy@PAGE
Lloh896:
	ldr	d0, [x8, _gPendingUy@PAGEOFF]
Ltmp970:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp971:
; %bb.441:
	mov	x19, x0
	str	x0, [sp, #1168]
Lloh897:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh898:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp972:
	add	x2, sp, #1152
	add	x3, sp, #1128
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp973:
; %bb.442:
Ltmp974:
	mov	x22, x0
Lloh899:
	adrp	x3, l__unnamed_cfstring_.618@PAGE
Lloh900:
	add	x3, x3, l__unnamed_cfstring_.618@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
Ltmp975:
; %bb.443:
Ltmp976:
	mov	x0, x22
	bl	_objc_release
Ltmp977:
; %bb.444:
Ltmp978:
	mov	x0, x19
	bl	_objc_release
Ltmp979:
; %bb.445:
Ltmp980:
	mov	x0, x21
	bl	_objc_release
Ltmp981:
; %bb.446:
Ltmp982:
	mov	x0, x20
	bl	_objc_release
Ltmp983:
; %bb.447:
Lloh901:
	adrp	x8, l__unnamed_cfstring_.621@PAGE
Lloh902:
	add	x8, x8, l__unnamed_cfstring_.621@PAGEOFF
	str	x8, [sp, #1048]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gPendingDown@PAGE
	ldrb	w2, [x8, _gPendingDown@PAGEOFF]
Ltmp984:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp985:
; %bb.448:
	mov	x20, x0
	str	x0, [sp, #1088]
Lloh903:
	adrp	x8, l__unnamed_cfstring_.624@PAGE
Lloh904:
	add	x8, x8, l__unnamed_cfstring_.624@PAGEOFF
	str	x8, [sp, #1056]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp986:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp987:
; %bb.449:
	mov	x21, x0
	str	x0, [sp, #1096]
Lloh905:
	adrp	x8, l__unnamed_cfstring_.627@PAGE
Lloh906:
	add	x8, x8, l__unnamed_cfstring_.627@PAGEOFF
	str	x8, [sp, #1064]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp988:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp989:
; %bb.450:
	mov	x22, x0
	str	x0, [sp, #1104]
Lloh907:
	adrp	x8, l__unnamed_cfstring_.630@PAGE
Lloh908:
	add	x8, x8, l__unnamed_cfstring_.630@PAGEOFF
	str	x8, [sp, #1072]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp990:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	ldr	w2, [sp, #140]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp991:
; %bb.451:
	mov	x19, x0
Lloh909:
	adrp	x8, l__unnamed_cfstring_.633@PAGE
Lloh910:
	add	x8, x8, l__unnamed_cfstring_.633@PAGEOFF
	str	x8, [sp, #1080]
	str	x0, [sp, #1112]
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	str	x8, [sp, #1120]
Lloh911:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh912:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp992:
	add	x2, sp, #1088
	add	x3, sp, #1048
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp993:
; %bb.452:
Ltmp994:
	mov	x23, x0
Lloh913:
	adrp	x3, l__unnamed_cfstring_.636@PAGE
Lloh914:
	add	x3, x3, l__unnamed_cfstring_.636@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp995:
; %bb.453:
Ltmp996:
	mov	x0, x23
	bl	_objc_release
Ltmp997:
; %bb.454:
Ltmp998:
	mov	x0, x19
	bl	_objc_release
Ltmp999:
; %bb.455:
Ltmp1000:
	mov	x0, x22
	bl	_objc_release
Ltmp1001:
; %bb.456:
Ltmp1002:
	mov	x0, x21
	bl	_objc_release
Ltmp1003:
; %bb.457:
Ltmp1004:
	mov	x0, x20
	bl	_objc_release
Ltmp1005:
; %bb.458:
	ldp	w9, w8, [sp, #20]               ; 8-byte Folded Reload
	orr	w8, w9, w8
	ldr	w9, [sp, #140]                  ; 4-byte Folded Reload
	orr	w8, w8, w9
	ldr	w9, [sp, #28]                   ; 4-byte Folded Reload
	orr	w8, w8, w9
Lloh915:
	adrp	x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh916:
	ldr	x0, [x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1006:
	and	w2, w8, #0x1
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1007:
; %bb.459:
Ltmp1008:
	mov	x19, x0
Lloh917:
	adrp	x3, l__unnamed_cfstring_.26@PAGE
Lloh918:
	add	x3, x3, l__unnamed_cfstring_.26@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1009:
; %bb.460:
Ltmp1010:
	mov	x0, x19
	bl	_objc_release
Ltmp1011:
; %bb.461:
Ltmp1012:
Lloh919:
	adrp	x3, l__unnamed_cfstring_.639@PAGE
Lloh920:
	add	x3, x3, l__unnamed_cfstring_.639@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	ldr	x2, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1013:
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
; %bb.462:
	adrp	x19, _gLastError@PAGE
	ldr	x8, [x19, _gLastError@PAGEOFF]
	cmp	x8, #0
Lloh921:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh922:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x2, x9, x8, eq
Ltmp1014:
Lloh923:
	adrp	x3, l__unnamed_cfstring_.642@PAGE
Lloh924:
	add	x3, x3, l__unnamed_cfstring_.642@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1015:
; %bb.463:
	ldr	x8, [x19, _gLastError@PAGEOFF]
	cmp	x8, #0
Lloh925:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh926:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x2, x9, x8, eq
Ltmp1016:
Lloh927:
	adrp	x3, l__unnamed_cfstring_.645@PAGE
Lloh928:
	add	x3, x3, l__unnamed_cfstring_.645@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1017:
; %bb.464:
Lloh929:
	adrp	x8, _gLastAction@PAGE
Lloh930:
	ldr	x8, [x8, _gLastAction@PAGEOFF]
	cmp	x8, #0
Lloh931:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh932:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x2, x9, x8, eq
Ltmp1018:
Lloh933:
	adrp	x3, l__unnamed_cfstring_.648@PAGE
Lloh934:
	add	x3, x3, l__unnamed_cfstring_.648@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1019:
; %bb.465:
Lloh935:
	adrp	x8, _gLastStopReason@PAGE
Lloh936:
	ldr	x8, [x8, _gLastStopReason@PAGEOFF]
	cmp	x8, #0
Lloh937:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh938:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x2, x9, x8, eq
Ltmp1020:
Lloh939:
	adrp	x3, l__unnamed_cfstring_.651@PAGE
Lloh940:
	add	x3, x3, l__unnamed_cfstring_.651@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1021:
; %bb.466:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh941:
	adrp	x8, _gLastStartAt@PAGE
Lloh942:
	ldr	d0, [x8, _gLastStartAt@PAGEOFF]
Ltmp1022:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1023:
; %bb.467:
Ltmp1024:
	mov	x19, x0
Lloh943:
	adrp	x3, l__unnamed_cfstring_.654@PAGE
Lloh944:
	add	x3, x3, l__unnamed_cfstring_.654@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1025:
; %bb.468:
Ltmp1026:
	mov	x0, x19
	bl	_objc_release
Ltmp1027:
; %bb.469:
Lloh945:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh946:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh947:
	adrp	x8, _gLastStopAt@PAGE
Lloh948:
	ldr	d0, [x8, _gLastStopAt@PAGEOFF]
Ltmp1028:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1029:
; %bb.470:
Ltmp1030:
	mov	x19, x0
Lloh949:
	adrp	x3, l__unnamed_cfstring_.657@PAGE
Lloh950:
	add	x3, x3, l__unnamed_cfstring_.657@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1031:
; %bb.471:
Ltmp1032:
	mov	x0, x19
	bl	_objc_release
Ltmp1033:
; %bb.472:
Lloh951:
	adrp	x8, _gInitCleanup@PAGE
Lloh952:
	ldr	x8, [x8, _gInitCleanup@PAGEOFF]
Lloh953:
	adrp	x9, l__unnamed_nsdictionary_.664@PAGE
Lloh954:
	add	x9, x9, l__unnamed_nsdictionary_.664@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1034:
Lloh955:
	adrp	x3, l__unnamed_cfstring_.667@PAGE
Lloh956:
	add	x3, x3, l__unnamed_cfstring_.667@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1035:
; %bb.473:
Lloh957:
	adrp	x8, l__unnamed_cfstring_.670@PAGE
Lloh958:
	add	x8, x8, l__unnamed_cfstring_.670@PAGEOFF
	str	x8, [sp, #856]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh959:
	adrp	x8, _gRotation@PAGE
Lloh960:
	ldr	w2, [x8, _gRotation@PAGEOFF]
Ltmp1036:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]                  ; 8-byte Folded Spill
Ltmp1037:
; %bb.474:
Lloh961:
	adrp	x8, l__unnamed_cfstring_.673@PAGE
Lloh962:
	add	x8, x8, l__unnamed_cfstring_.673@PAGEOFF
Lloh963:
	adrp	x9, _gRotationSource@PAGE
Lloh964:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh965:
	adrp	x10, l__unnamed_cfstring_.12@PAGE
Lloh966:
	add	x10, x10, l__unnamed_cfstring_.12@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	ldr	x10, [sp, #400]                 ; 8-byte Folded Reload
	str	x10, [sp, #952]
	str	x9, [sp, #960]
Lloh967:
	adrp	x9, l__unnamed_cfstring_.676@PAGE
Lloh968:
	add	x9, x9, l__unnamed_cfstring_.676@PAGEOFF
	str	x8, [sp, #864]
	str	x9, [sp, #872]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh969:
	adrp	x8, _gNatW@PAGE
Lloh970:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Ltmp1038:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp1039:
; %bb.475:
	ldr	x8, [sp, #384]                  ; 8-byte Folded Reload
	str	x8, [sp, #968]
Lloh971:
	adrp	x8, l__unnamed_cfstring_.679@PAGE
Lloh972:
	add	x8, x8, l__unnamed_cfstring_.679@PAGEOFF
	str	x8, [sp, #880]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh973:
	adrp	x8, _gNatH@PAGE
Lloh974:
	ldr	d0, [x8, _gNatH@PAGEOFF]
Ltmp1040:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1041:
; %bb.476:
	mov	x25, x0
	str	x0, [sp, #976]
Lloh975:
	adrp	x8, l__unnamed_cfstring_.682@PAGE
Lloh976:
	add	x8, x8, l__unnamed_cfstring_.682@PAGEOFF
	str	x8, [sp, #888]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #696]
Ltmp1042:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1043:
; %bb.477:
	mov	x23, x0
	str	x0, [sp, #984]
Lloh977:
	adrp	x8, l__unnamed_cfstring_.685@PAGE
Lloh978:
	add	x8, x8, l__unnamed_cfstring_.685@PAGEOFF
	str	x8, [sp, #896]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #688]
Ltmp1044:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1045:
; %bb.478:
	mov	x26, x0
	str	x0, [sp, #992]
Lloh979:
	adrp	x8, l__unnamed_cfstring_.688@PAGE
Lloh980:
	add	x8, x8, l__unnamed_cfstring_.688@PAGEOFF
	str	x8, [sp, #904]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w2, [x8, _gHaveGeometry@PAGEOFF]
Ltmp1046:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1047:
; %bb.479:
	mov	x22, x0
	str	x0, [sp, #1000]
Lloh981:
	adrp	x8, l__unnamed_cfstring_.691@PAGE
Lloh982:
	add	x8, x8, l__unnamed_cfstring_.691@PAGEOFF
	str	x8, [sp, #912]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh983:
	adrp	x8, _gRotRawDevice@PAGE
Lloh984:
	ldr	w2, [x8, _gRotRawDevice@PAGEOFF]
Ltmp1048:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1049:
; %bb.480:
	mov	x27, x0
	str	x0, [sp, #1008]
Lloh985:
	adrp	x8, l__unnamed_cfstring_.694@PAGE
Lloh986:
	add	x8, x8, l__unnamed_cfstring_.694@PAGEOFF
	str	x8, [sp, #920]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh987:
	adrp	x8, _gRotRawUI@PAGE
Lloh988:
	ldr	w2, [x8, _gRotRawUI@PAGEOFF]
Ltmp1050:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1051:
; %bb.481:
	mov	x21, x0
	str	x0, [sp, #1016]
Lloh989:
	adrp	x8, l__unnamed_cfstring_.697@PAGE
Lloh990:
	add	x8, x8, l__unnamed_cfstring_.697@PAGEOFF
	str	x8, [sp, #928]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh991:
	adrp	x8, _gRotRawScene@PAGE
Lloh992:
	ldr	w2, [x8, _gRotRawScene@PAGEOFF]
Ltmp1052:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1053:
; %bb.482:
	mov	x28, x0
	str	x0, [sp, #1024]
Lloh993:
	adrp	x8, l__unnamed_cfstring_.700@PAGE
Lloh994:
	add	x8, x8, l__unnamed_cfstring_.700@PAGEOFF
	str	x8, [sp, #936]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh995:
	adrp	x8, _gRotRawActive@PAGE
Lloh996:
	ldr	w2, [x8, _gRotRawActive@PAGEOFF]
Ltmp1054:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1055:
; %bb.483:
	mov	x19, x0
	str	x0, [sp, #1032]
Lloh997:
	adrp	x8, l__unnamed_cfstring_.703@PAGE
Lloh998:
	add	x8, x8, l__unnamed_cfstring_.703@PAGEOFF
	str	x8, [sp, #944]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh999:
	adrp	x8, _gRotRawFBS@PAGE
Lloh1000:
	ldr	w2, [x8, _gRotRawFBS@PAGEOFF]
Ltmp1056:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1057:
; %bb.484:
	mov	x20, x0
	str	x0, [sp, #1040]
Lloh1001:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1002:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp1058:
	add	x2, sp, #952
	add	x3, sp, #856
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1059:
; %bb.485:
Ltmp1060:
	mov	x24, x0
Lloh1003:
	adrp	x3, l__unnamed_cfstring_.706@PAGE
Lloh1004:
	add	x3, x3, l__unnamed_cfstring_.706@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1061:
; %bb.486:
Ltmp1062:
	mov	x0, x24
	bl	_objc_release
Ltmp1063:
; %bb.487:
Ltmp1064:
	mov	x0, x20
	bl	_objc_release
Ltmp1065:
; %bb.488:
Ltmp1066:
	mov	x0, x19
	bl	_objc_release
Ltmp1067:
; %bb.489:
Ltmp1068:
	mov	x0, x28
	bl	_objc_release
Ltmp1069:
; %bb.490:
Ltmp1070:
	mov	x0, x21
	bl	_objc_release
Ltmp1071:
; %bb.491:
Ltmp1072:
	mov	x0, x27
	bl	_objc_release
Ltmp1073:
; %bb.492:
Ltmp1074:
	mov	x0, x22
	bl	_objc_release
Ltmp1075:
; %bb.493:
Ltmp1076:
	mov	x0, x26
	bl	_objc_release
Ltmp1077:
; %bb.494:
Ltmp1078:
	mov	x0, x23
	bl	_objc_release
Ltmp1079:
; %bb.495:
Ltmp1080:
	mov	x0, x25
	bl	_objc_release
Ltmp1081:
; %bb.496:
Ltmp1082:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1083:
; %bb.497:
Ltmp1084:
	ldr	x0, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1085:
; %bb.498:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB9_503
; %bb.499:
Ltmp1086:
Lloh1005:
	adrp	x2, l__unnamed_cfstring_.709@PAGE
Lloh1006:
	add	x2, x2, l__unnamed_cfstring_.709@PAGEOFF
Lloh1007:
	adrp	x3, l__unnamed_cfstring_.642@PAGE
Lloh1008:
	add	x3, x3, l__unnamed_cfstring_.642@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1087:
; %bb.500:
Lloh1009:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1010:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1088:
Lloh1011:
	adrp	x2, l__unnamed_cfstring_.642@PAGE
Lloh1012:
	add	x2, x2, l__unnamed_cfstring_.642@PAGEOFF
	ldr	x0, [sp, #424]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1089:
; %bb.501:
Ltmp1090:
	mov	x19, x0
Lloh1013:
	adrp	x3, l__unnamed_cfstring_.645@PAGE
Lloh1014:
	add	x3, x3, l__unnamed_cfstring_.645@PAGEOFF
	ldp	x1, x0, [sp, #416]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1091:
; %bb.502:
Ltmp1106:
	mov	x0, x19
	bl	_objc_release
Ltmp1107:
LBB9_503:
Ltmp1108:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1109:
; %bb.504:
Ltmp1110:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1111:
; %bb.505:
Ltmp1112:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1113:
LBB9_506:
	ldur	x8, [x29, #-168]
Lloh1015:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1016:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1017:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB9_508
; %bb.507:
	ldr	x0, [sp, #424]                  ; 8-byte Folded Reload
	add	sp, sp, #1, lsl #12             ; =4096
	add	sp, sp, #112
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
	tbz	x16, #62, Ltmp2301
	brk	#0xc471
Ltmp2301:
	b	_objc_autoreleaseReturnValue
LBB9_508:
	bl	___stack_chk_fail
LBB9_509:
Ltmp176:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB9_526
; %bb.510:
	mov	x21, x23
	mov	x23, x24
	mov	x24, x26
	mov	x26, x25
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB9_22
LBB9_511:
Ltmp173:
	b	LBB9_513
LBB9_512:
Ltmp170:
LBB9_513:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB9_526
LBB9_514:
Ltmp157:
	mov	x19, x0
	cbnz	w1, LBB9_526
	b	LBB9_536
LBB9_515:
Ltmp167:
	b	LBB9_525
LBB9_516:
Ltmp162:
	b	LBB9_525
LBB9_517:
Ltmp185:
	b	LBB9_525
LBB9_518:
Ltmp213:
	b	LBB9_525
LBB9_519:
Ltmp198:
	b	LBB9_525
LBB9_520:
Ltmp228:
	b	LBB9_525
LBB9_521:
Ltmp550:
	b	LBB9_525
LBB9_522:
Ltmp1092:
	b	LBB9_525
LBB9_523:
Ltmp465:
	b	LBB9_525
LBB9_524:
Ltmp893:
LBB9_525:
	mov	x19, x0
LBB9_526:
	cmp	w1, #1
	b.ne	LBB9_536
; %bb.527:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1018:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1019:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1020:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1021:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1093:
	str	x19, [sp]
Lloh1022:
	adrp	x2, l__unnamed_cfstring_.712@PAGE
Lloh1023:
	add	x2, x2, l__unnamed_cfstring_.712@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1094:
; %bb.528:
	mov	x20, x0
Lloh1024:
	adrp	x8, l__unnamed_cfstring_.34@PAGE
Lloh1025:
	add	x8, x8, l__unnamed_cfstring_.34@PAGEOFF
Lloh1026:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1027:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1028:
	adrp	x10, l__unnamed_cfstring_.39@PAGE
Lloh1029:
	add	x10, x10, l__unnamed_cfstring_.39@PAGEOFF
Lloh1030:
	adrp	x11, l__unnamed_cfstring_@PAGE
Lloh1031:
	add	x11, x11, l__unnamed_cfstring_@PAGEOFF
	str	x8, [sp, #760]
	str	x10, [sp, #768]
	str	x9, [sp, #808]
	str	x11, [sp, #816]
Lloh1032:
	adrp	x8, l__unnamed_cfstring_.50@PAGE
Lloh1033:
	add	x8, x8, l__unnamed_cfstring_.50@PAGEOFF
	str	x8, [sp, #776]
Lloh1034:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1035:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1036:
	adrp	x8, _gInstalled@PAGE
	ldrb	w2, [x8, _gInstalled@PAGEOFF]
Lloh1037:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1038:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp1095:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1096:
; %bb.529:
	mov	x21, x0
Lloh1039:
	adrp	x8, l__unnamed_cfstring_.645@PAGE
Lloh1040:
	add	x8, x8, l__unnamed_cfstring_.645@PAGEOFF
	str	x0, [sp, #824]
	str	x20, [sp, #832]
Lloh1041:
	adrp	x9, l__unnamed_cfstring_.642@PAGE
Lloh1042:
	add	x9, x9, l__unnamed_cfstring_.642@PAGEOFF
	str	x8, [sp, #784]
	str	x9, [sp, #792]
Lloh1043:
	adrp	x8, l__unnamed_cfstring_.72@PAGE
Lloh1044:
	add	x8, x8, l__unnamed_cfstring_.72@PAGEOFF
	str	x8, [sp, #800]
Lloh1045:
	adrp	x8, l__unnamed_cfstring_.69@PAGE
Lloh1046:
	add	x8, x8, l__unnamed_cfstring_.69@PAGEOFF
	str	x20, [sp, #840]
	str	x8, [sp, #848]
Lloh1047:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1048:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Lloh1049:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh1050:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Ltmp1097:
	add	x2, sp, #808
	add	x3, sp, #760
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]                  ; 8-byte Folded Spill
Ltmp1098:
; %bb.530:
Ltmp1100:
	mov	x0, x21
	bl	_objc_release
Ltmp1101:
; %bb.531:
Ltmp1102:
	mov	x0, x20
	bl	_objc_release
Ltmp1103:
; %bb.532:
Ltmp1104:
	mov	x0, x19
	bl	_objc_release
Ltmp1105:
; %bb.533:
	bl	_objc_end_catch
	b	LBB9_506
LBB9_534:
Ltmp1099:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB9_536
LBB9_535:
Ltmp1114:
	mov	x19, x0
LBB9_536:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh116, Lloh117, Lloh118
	.loh AdrpLdrGot	Lloh121, Lloh122
	.loh AdrpLdrGot	Lloh119, Lloh120
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpAdd	Lloh131, Lloh132
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpLdr	Lloh141, Lloh142
	.loh AdrpAdrp	Lloh139, Lloh141
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpAdrp	Lloh137, Lloh139
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpAdd	Lloh135, Lloh136
	.loh AdrpLdr	Lloh143, Lloh144
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpLdr	Lloh149, Lloh150
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpLdrGot	Lloh153, Lloh154
	.loh AdrpLdrGot	Lloh155, Lloh156
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdd	Lloh173, Lloh174
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpAdd	Lloh175, Lloh176
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpAdd	Lloh179, Lloh180
	.loh AdrpAdd	Lloh181, Lloh182
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpAdrp	Lloh203, Lloh205
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpAdrp	Lloh199, Lloh201
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpAdrp	Lloh195, Lloh197
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpAdrp	Lloh191, Lloh193
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpAdrp	Lloh187, Lloh189
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpAdrp	Lloh183, Lloh185
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpAdd	Lloh211, Lloh212
	.loh AdrpLdrGot	Lloh209, Lloh210
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpAdd	Lloh215, Lloh216
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpAdrp	Lloh223, Lloh224
	.loh AdrpAdrp	Lloh221, Lloh223
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpAdd	Lloh232, Lloh233
	.loh AdrpAdrp	Lloh234, Lloh236
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpAdd	Lloh237, Lloh238
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpAdrp	Lloh239, Lloh241
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpAdd	Lloh244, Lloh245
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdrGotLdr	Lloh246, Lloh247, Lloh250
	.loh AdrpAdd	Lloh253, Lloh254
	.loh AdrpAdd	Lloh257, Lloh258
	.loh AdrpAdd	Lloh255, Lloh256
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpAdd	Lloh261, Lloh262
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpAdd	Lloh265, Lloh266
	.loh AdrpLdr	Lloh267, Lloh268
	.loh AdrpAdd	Lloh269, Lloh270
	.loh AdrpAdd	Lloh271, Lloh272
	.loh AdrpLdr	Lloh273, Lloh274
	.loh AdrpAdd	Lloh275, Lloh276
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpAdd	Lloh279, Lloh280
	.loh AdrpLdr	Lloh283, Lloh284
	.loh AdrpAdd	Lloh281, Lloh282
	.loh AdrpLdr	Lloh287, Lloh288
	.loh AdrpAdd	Lloh285, Lloh286
	.loh AdrpLdr	Lloh291, Lloh292
	.loh AdrpAdd	Lloh289, Lloh290
	.loh AdrpLdr	Lloh295, Lloh296
	.loh AdrpAdd	Lloh293, Lloh294
	.loh AdrpLdr	Lloh301, Lloh302
	.loh AdrpAdrp	Lloh299, Lloh301
	.loh AdrpLdr	Lloh299, Lloh300
	.loh AdrpAdd	Lloh297, Lloh298
	.loh AdrpLdr	Lloh307, Lloh308
	.loh AdrpAdrp	Lloh305, Lloh307
	.loh AdrpLdr	Lloh305, Lloh306
	.loh AdrpAdd	Lloh303, Lloh304
	.loh AdrpLdr	Lloh311, Lloh312
	.loh AdrpAdd	Lloh309, Lloh310
	.loh AdrpLdr	Lloh315, Lloh316
	.loh AdrpAdd	Lloh313, Lloh314
	.loh AdrpLdr	Lloh319, Lloh320
	.loh AdrpAdd	Lloh317, Lloh318
	.loh AdrpAdd	Lloh325, Lloh326
	.loh AdrpAdrp	Lloh323, Lloh325
	.loh AdrpLdr	Lloh323, Lloh324
	.loh AdrpAdd	Lloh321, Lloh322
	.loh AdrpAdrp	Lloh329, Lloh331
	.loh AdrpLdr	Lloh329, Lloh330
	.loh AdrpAdd	Lloh327, Lloh328
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpAdd	Lloh332, Lloh333
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpAdd	Lloh344, Lloh345
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpAdrp	Lloh340, Lloh342
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpAdd	Lloh346, Lloh347
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpAdrp	Lloh350, Lloh352
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdd	Lloh348, Lloh349
	.loh AdrpAdd	Lloh358, Lloh359
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpAdrp	Lloh354, Lloh356
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpAdrp	Lloh362, Lloh364
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpAdd	Lloh360, Lloh361
	.loh AdrpLdr	Lloh370, Lloh371
	.loh AdrpAdrp	Lloh368, Lloh370
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpAdd	Lloh366, Lloh367
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpAdrp	Lloh374, Lloh376
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpAdd	Lloh372, Lloh373
	.loh AdrpLdr	Lloh382, Lloh383
	.loh AdrpAdrp	Lloh380, Lloh382
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpAdd	Lloh378, Lloh379
	.loh AdrpLdr	Lloh388, Lloh389
	.loh AdrpAdrp	Lloh386, Lloh388
	.loh AdrpLdr	Lloh386, Lloh387
	.loh AdrpAdd	Lloh384, Lloh385
	.loh AdrpAdrp	Lloh394, Lloh396
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpAdd	Lloh392, Lloh393
	.loh AdrpAdd	Lloh390, Lloh391
	.loh AdrpAdrp	Lloh399, Lloh401
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpAdd	Lloh397, Lloh398
	.loh AdrpLdr	Lloh404, Lloh405
	.loh AdrpAdrp	Lloh402, Lloh404
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpAdrp	Lloh408, Lloh410
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpAdd	Lloh406, Lloh407
	.loh AdrpAdrp	Lloh431, Lloh433
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpAdd	Lloh425, Lloh426
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpAdrp	Lloh436, Lloh438
	.loh AdrpLdr	Lloh436, Lloh437
	.loh AdrpAdd	Lloh434, Lloh435
	.loh AdrpAdrp	Lloh441, Lloh443
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpAdd	Lloh439, Lloh440
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpAdd	Lloh448, Lloh449
	.loh AdrpLdr	Lloh446, Lloh447
	.loh AdrpAdd	Lloh444, Lloh445
	.loh AdrpAdd	Lloh452, Lloh453
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpAdd	Lloh458, Lloh459
	.loh AdrpLdr	Lloh460, Lloh461
	.loh AdrpAdd	Lloh462, Lloh463
	.loh AdrpAdrp	Lloh464, Lloh466
	.loh AdrpLdr	Lloh464, Lloh465
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpAdd	Lloh471, Lloh472
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpAdd	Lloh479, Lloh480
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpAdd	Lloh481, Lloh482
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpAdd	Lloh485, Lloh486
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdd	Lloh491, Lloh492
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpAdrp	Lloh493, Lloh495
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpAdrp	Lloh497, Lloh499
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpAdd	Lloh503, Lloh504
	.loh AdrpAdd	Lloh507, Lloh508
	.loh AdrpAdrp	Lloh505, Lloh507
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpLdr	Lloh509, Lloh510
	.loh AdrpLdr	Lloh513, Lloh514
	.loh AdrpAdd	Lloh511, Lloh512
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpLdr	Lloh517, Lloh518
	.loh AdrpAdd	Lloh519, Lloh520
	.loh AdrpLdr	Lloh523, Lloh524
	.loh AdrpAdd	Lloh521, Lloh522
	.loh AdrpLdr	Lloh527, Lloh528
	.loh AdrpAdd	Lloh525, Lloh526
	.loh AdrpLdr	Lloh529, Lloh530
	.loh AdrpLdr	Lloh533, Lloh534
	.loh AdrpAdd	Lloh531, Lloh532
	.loh AdrpLdr	Lloh535, Lloh536
	.loh AdrpLdr	Lloh539, Lloh540
	.loh AdrpAdd	Lloh537, Lloh538
	.loh AdrpLdr	Lloh543, Lloh544
	.loh AdrpAdd	Lloh541, Lloh542
	.loh AdrpLdr	Lloh545, Lloh546
	.loh AdrpAdd	Lloh547, Lloh548
	.loh AdrpLdr	Lloh549, Lloh550
	.loh AdrpLdr	Lloh553, Lloh554
	.loh AdrpAdd	Lloh551, Lloh552
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpAdrp	Lloh557, Lloh559
	.loh AdrpLdr	Lloh557, Lloh558
	.loh AdrpAdd	Lloh555, Lloh556
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpAdd	Lloh567, Lloh568
	.loh AdrpAdd	Lloh565, Lloh566
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpAdd	Lloh573, Lloh574
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpAdd	Lloh569, Lloh570
	.loh AdrpAdd	Lloh585, Lloh586
	.loh AdrpAdd	Lloh583, Lloh584
	.loh AdrpAdd	Lloh581, Lloh582
	.loh AdrpAdd	Lloh579, Lloh580
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpLdr	Lloh591, Lloh592
	.loh AdrpAdd	Lloh593, Lloh594
	.loh AdrpLdr	Lloh597, Lloh598
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpLdr	Lloh601, Lloh602
	.loh AdrpAdd	Lloh599, Lloh600
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpLdr	Lloh609, Lloh610
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpAdd	Lloh613, Lloh614
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdd	Lloh617, Lloh618
	.loh AdrpAdd	Lloh615, Lloh616
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpAdd	Lloh621, Lloh622
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpAdd	Lloh625, Lloh626
	.loh AdrpLdr	Lloh631, Lloh632
	.loh AdrpAdd	Lloh629, Lloh630
	.loh AdrpLdr	Lloh635, Lloh636
	.loh AdrpAdd	Lloh633, Lloh634
	.loh AdrpLdr	Lloh641, Lloh642
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpAdrp	Lloh637, Lloh639
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpLdr	Lloh645, Lloh646
	.loh AdrpAdd	Lloh643, Lloh644
	.loh AdrpAdd	Lloh647, Lloh648
	.loh AdrpAdd	Lloh651, Lloh652
	.loh AdrpAdd	Lloh649, Lloh650
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpAdd	Lloh661, Lloh662
	.loh AdrpAdd	Lloh659, Lloh660
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpAdd	Lloh655, Lloh656
	.loh AdrpAdd	Lloh653, Lloh654
	.loh AdrpAdd	Lloh665, Lloh666
	.loh AdrpAdd	Lloh667, Lloh668
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpLdr	Lloh675, Lloh676
	.loh AdrpAdd	Lloh673, Lloh674
	.loh AdrpAdd	Lloh677, Lloh678
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpAdd	Lloh679, Lloh680
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpAdrp	Lloh685, Lloh687
	.loh AdrpLdr	Lloh685, Lloh686
	.loh AdrpAdd	Lloh683, Lloh684
	.loh AdrpLdr	Lloh691, Lloh692
	.loh AdrpAdd	Lloh689, Lloh690
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpAdd	Lloh701, Lloh702
	.loh AdrpAdd	Lloh705, Lloh706
	.loh AdrpAdd	Lloh707, Lloh708
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdd	Lloh717, Lloh718
	.loh AdrpLdr	Lloh723, Lloh724
	.loh AdrpAdd	Lloh721, Lloh722
	.loh AdrpLdr	Lloh727, Lloh728
	.loh AdrpAdd	Lloh725, Lloh726
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpAdd	Lloh733, Lloh734
	.loh AdrpLdr	Lloh757, Lloh758
	.loh AdrpAdd	Lloh755, Lloh756
	.loh AdrpAdd	Lloh753, Lloh754
	.loh AdrpAdd	Lloh751, Lloh752
	.loh AdrpAdd	Lloh749, Lloh750
	.loh AdrpAdd	Lloh747, Lloh748
	.loh AdrpAdd	Lloh745, Lloh746
	.loh AdrpAdd	Lloh743, Lloh744
	.loh AdrpAdd	Lloh741, Lloh742
	.loh AdrpAdd	Lloh739, Lloh740
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpAdd	Lloh759, Lloh760
	.loh AdrpAdd	Lloh761, Lloh762
	.loh AdrpAdd	Lloh763, Lloh764
	.loh AdrpAdd	Lloh765, Lloh766
	.loh AdrpAdd	Lloh767, Lloh768
	.loh AdrpAdd	Lloh769, Lloh770
	.loh AdrpAdd	Lloh771, Lloh772
	.loh AdrpAdd	Lloh773, Lloh774
	.loh AdrpAdd	Lloh775, Lloh776
	.loh AdrpAdd	Lloh777, Lloh778
	.loh AdrpAdd	Lloh779, Lloh780
	.loh AdrpAdd	Lloh781, Lloh782
	.loh AdrpAdd	Lloh783, Lloh784
	.loh AdrpAdd	Lloh785, Lloh786
	.loh AdrpAdd	Lloh787, Lloh788
	.loh AdrpAdd	Lloh789, Lloh790
	.loh AdrpLdr	Lloh791, Lloh792
	.loh AdrpAdd	Lloh793, Lloh794
	.loh AdrpAdd	Lloh795, Lloh796
	.loh AdrpAdd	Lloh797, Lloh798
	.loh AdrpAdd	Lloh799, Lloh800
	.loh AdrpAdd	Lloh801, Lloh802
	.loh AdrpAdd	Lloh803, Lloh804
	.loh AdrpAdd	Lloh805, Lloh806
	.loh AdrpAdd	Lloh807, Lloh808
	.loh AdrpAdd	Lloh809, Lloh810
	.loh AdrpAdd	Lloh811, Lloh812
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpAdd	Lloh815, Lloh816
	.loh AdrpAdd	Lloh817, Lloh818
	.loh AdrpAdd	Lloh819, Lloh820
	.loh AdrpAdd	Lloh821, Lloh822
	.loh AdrpAdd	Lloh823, Lloh824
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpAdd	Lloh827, Lloh828
	.loh AdrpAdd	Lloh829, Lloh830
	.loh AdrpAdd	Lloh831, Lloh832
	.loh AdrpAdd	Lloh833, Lloh834
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpAdd	Lloh837, Lloh838
	.loh AdrpAdd	Lloh839, Lloh840
	.loh AdrpAdd	Lloh841, Lloh842
	.loh AdrpAdd	Lloh843, Lloh844
	.loh AdrpAdd	Lloh845, Lloh846
	.loh AdrpLdr	Lloh853, Lloh854
	.loh AdrpAdd	Lloh851, Lloh852
	.loh AdrpAdd	Lloh849, Lloh850
	.loh AdrpAdd	Lloh847, Lloh848
	.loh AdrpAdd	Lloh859, Lloh860
	.loh AdrpAdd	Lloh857, Lloh858
	.loh AdrpAdd	Lloh855, Lloh856
	.loh AdrpAdd	Lloh861, Lloh862
	.loh AdrpAdd	Lloh863, Lloh864
	.loh AdrpAdd	Lloh865, Lloh866
	.loh AdrpAdd	Lloh867, Lloh868
	.loh AdrpLdr	Lloh869, Lloh870
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpLdr	Lloh873, Lloh874
	.loh AdrpLdr	Lloh875, Lloh876
	.loh AdrpLdrGot	Lloh877, Lloh878
	.loh AdrpAdd	Lloh879, Lloh880
	.loh AdrpAdd	Lloh885, Lloh886
	.loh AdrpLdrGot	Lloh883, Lloh884
	.loh AdrpLdr	Lloh881, Lloh882
	.loh AdrpAdd	Lloh887, Lloh888
	.loh AdrpLdr	Lloh891, Lloh892
	.loh AdrpAdd	Lloh889, Lloh890
	.loh AdrpLdr	Lloh895, Lloh896
	.loh AdrpAdd	Lloh893, Lloh894
	.loh AdrpLdr	Lloh897, Lloh898
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpAdd	Lloh901, Lloh902
	.loh AdrpAdd	Lloh903, Lloh904
	.loh AdrpAdd	Lloh905, Lloh906
	.loh AdrpAdd	Lloh907, Lloh908
	.loh AdrpLdr	Lloh911, Lloh912
	.loh AdrpAdd	Lloh909, Lloh910
	.loh AdrpAdd	Lloh913, Lloh914
	.loh AdrpLdr	Lloh915, Lloh916
	.loh AdrpAdd	Lloh917, Lloh918
	.loh AdrpAdd	Lloh919, Lloh920
	.loh AdrpAdd	Lloh923, Lloh924
	.loh AdrpAdd	Lloh921, Lloh922
	.loh AdrpAdd	Lloh927, Lloh928
	.loh AdrpAdd	Lloh925, Lloh926
	.loh AdrpAdd	Lloh933, Lloh934
	.loh AdrpAdd	Lloh931, Lloh932
	.loh AdrpLdr	Lloh929, Lloh930
	.loh AdrpAdd	Lloh939, Lloh940
	.loh AdrpAdd	Lloh937, Lloh938
	.loh AdrpLdr	Lloh935, Lloh936
	.loh AdrpLdr	Lloh941, Lloh942
	.loh AdrpAdd	Lloh943, Lloh944
	.loh AdrpLdr	Lloh947, Lloh948
	.loh AdrpAdrp	Lloh945, Lloh947
	.loh AdrpLdr	Lloh945, Lloh946
	.loh AdrpAdd	Lloh949, Lloh950
	.loh AdrpAdd	Lloh955, Lloh956
	.loh AdrpAdd	Lloh953, Lloh954
	.loh AdrpLdr	Lloh951, Lloh952
	.loh AdrpLdr	Lloh959, Lloh960
	.loh AdrpAdd	Lloh957, Lloh958
	.loh AdrpLdr	Lloh969, Lloh970
	.loh AdrpAdd	Lloh967, Lloh968
	.loh AdrpAdd	Lloh965, Lloh966
	.loh AdrpLdr	Lloh963, Lloh964
	.loh AdrpAdd	Lloh961, Lloh962
	.loh AdrpLdr	Lloh973, Lloh974
	.loh AdrpAdd	Lloh971, Lloh972
	.loh AdrpAdd	Lloh975, Lloh976
	.loh AdrpAdd	Lloh977, Lloh978
	.loh AdrpAdd	Lloh979, Lloh980
	.loh AdrpLdr	Lloh983, Lloh984
	.loh AdrpAdd	Lloh981, Lloh982
	.loh AdrpLdr	Lloh987, Lloh988
	.loh AdrpAdd	Lloh985, Lloh986
	.loh AdrpLdr	Lloh991, Lloh992
	.loh AdrpAdd	Lloh989, Lloh990
	.loh AdrpLdr	Lloh995, Lloh996
	.loh AdrpAdd	Lloh993, Lloh994
	.loh AdrpLdr	Lloh999, Lloh1000
	.loh AdrpAdd	Lloh997, Lloh998
	.loh AdrpLdr	Lloh1001, Lloh1002
	.loh AdrpAdd	Lloh1003, Lloh1004
	.loh AdrpAdd	Lloh1007, Lloh1008
	.loh AdrpAdd	Lloh1005, Lloh1006
	.loh AdrpAdd	Lloh1011, Lloh1012
	.loh AdrpLdr	Lloh1009, Lloh1010
	.loh AdrpAdd	Lloh1013, Lloh1014
	.loh AdrpLdrGotLdr	Lloh1015, Lloh1016, Lloh1017
	.loh AdrpAdd	Lloh1022, Lloh1023
	.loh AdrpLdr	Lloh1020, Lloh1021
	.loh AdrpAdrp	Lloh1018, Lloh1020
	.loh AdrpLdr	Lloh1018, Lloh1019
	.loh AdrpLdr	Lloh1037, Lloh1038
	.loh AdrpAdrp	Lloh1036, Lloh1037
	.loh AdrpAdrp	Lloh1034, Lloh1036
	.loh AdrpLdr	Lloh1034, Lloh1035
	.loh AdrpAdd	Lloh1032, Lloh1033
	.loh AdrpAdd	Lloh1030, Lloh1031
	.loh AdrpAdd	Lloh1028, Lloh1029
	.loh AdrpLdrGot	Lloh1026, Lloh1027
	.loh AdrpAdd	Lloh1024, Lloh1025
	.loh AdrpLdr	Lloh1049, Lloh1050
	.loh AdrpAdrp	Lloh1047, Lloh1049
	.loh AdrpLdr	Lloh1047, Lloh1048
	.loh AdrpAdd	Lloh1045, Lloh1046
	.loh AdrpAdd	Lloh1043, Lloh1044
	.loh AdrpAdd	Lloh1041, Lloh1042
	.loh AdrpAdd	Lloh1039, Lloh1040
	.loh AdrpAdd	Lloh114, Lloh115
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
	.uleb128 Lfunc_begin9-Lfunc_begin9      ; >> Call Site 1 <<
	.uleb128 Ltmp149-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp149
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp149-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp156-Ltmp149                ;   Call between Ltmp149 and Ltmp156
	.uleb128 Ltmp157-Lfunc_begin9           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp158-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp161-Ltmp158                ;   Call between Ltmp158 and Ltmp161
	.uleb128 Ltmp162-Lfunc_begin9           ;     jumps to Ltmp162
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp163-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp166-Ltmp163                ;   Call between Ltmp163 and Ltmp166
	.uleb128 Ltmp167-Lfunc_begin9           ;     jumps to Ltmp167
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp168-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp169-Ltmp168                ;   Call between Ltmp168 and Ltmp169
	.uleb128 Ltmp170-Lfunc_begin9           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp172-Ltmp171                ;   Call between Ltmp171 and Ltmp172
	.uleb128 Ltmp173-Lfunc_begin9           ;     jumps to Ltmp173
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp174-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp175-Ltmp174                ;   Call between Ltmp174 and Ltmp175
	.uleb128 Ltmp176-Lfunc_begin9           ;     jumps to Ltmp176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp177-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp184-Ltmp177                ;   Call between Ltmp177 and Ltmp184
	.uleb128 Ltmp185-Lfunc_begin9           ;     jumps to Ltmp185
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp186-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp187-Ltmp186                ;   Call between Ltmp186 and Ltmp187
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp188-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Ltmp197-Ltmp188                ;   Call between Ltmp188 and Ltmp197
	.uleb128 Ltmp198-Lfunc_begin9           ;     jumps to Ltmp198
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin9           ; >> Call Site 11 <<
	.uleb128 Ltmp202-Ltmp199                ;   Call between Ltmp199 and Ltmp202
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp203-Lfunc_begin9           ; >> Call Site 12 <<
	.uleb128 Ltmp212-Ltmp203                ;   Call between Ltmp203 and Ltmp212
	.uleb128 Ltmp213-Lfunc_begin9           ;     jumps to Ltmp213
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp214-Lfunc_begin9           ; >> Call Site 13 <<
	.uleb128 Ltmp217-Ltmp214                ;   Call between Ltmp214 and Ltmp217
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp218-Lfunc_begin9           ; >> Call Site 14 <<
	.uleb128 Ltmp227-Ltmp218                ;   Call between Ltmp218 and Ltmp227
	.uleb128 Ltmp228-Lfunc_begin9           ;     jumps to Ltmp228
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp229-Lfunc_begin9           ; >> Call Site 15 <<
	.uleb128 Ltmp240-Ltmp229                ;   Call between Ltmp229 and Ltmp240
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp241-Lfunc_begin9           ; >> Call Site 16 <<
	.uleb128 Ltmp242-Ltmp241                ;   Call between Ltmp241 and Ltmp242
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp243-Lfunc_begin9           ; >> Call Site 17 <<
	.uleb128 Ltmp246-Ltmp243                ;   Call between Ltmp243 and Ltmp246
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp247-Lfunc_begin9           ; >> Call Site 18 <<
	.uleb128 Ltmp248-Ltmp247                ;   Call between Ltmp247 and Ltmp248
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin9           ; >> Call Site 19 <<
	.uleb128 Ltmp252-Ltmp249                ;   Call between Ltmp249 and Ltmp252
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp253-Lfunc_begin9           ; >> Call Site 20 <<
	.uleb128 Ltmp254-Ltmp253                ;   Call between Ltmp253 and Ltmp254
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp255-Lfunc_begin9           ; >> Call Site 21 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp259-Lfunc_begin9           ; >> Call Site 22 <<
	.uleb128 Ltmp260-Ltmp259                ;   Call between Ltmp259 and Ltmp260
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin9           ; >> Call Site 23 <<
	.uleb128 Ltmp264-Ltmp261                ;   Call between Ltmp261 and Ltmp264
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp265-Lfunc_begin9           ; >> Call Site 24 <<
	.uleb128 Ltmp266-Ltmp265                ;   Call between Ltmp265 and Ltmp266
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp267-Lfunc_begin9           ; >> Call Site 25 <<
	.uleb128 Ltmp272-Ltmp267                ;   Call between Ltmp267 and Ltmp272
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp273-Lfunc_begin9           ; >> Call Site 26 <<
	.uleb128 Ltmp274-Ltmp273                ;   Call between Ltmp273 and Ltmp274
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp275-Lfunc_begin9           ; >> Call Site 27 <<
	.uleb128 Ltmp278-Ltmp275                ;   Call between Ltmp275 and Ltmp278
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp279-Lfunc_begin9           ; >> Call Site 28 <<
	.uleb128 Ltmp280-Ltmp279                ;   Call between Ltmp279 and Ltmp280
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp281-Lfunc_begin9           ; >> Call Site 29 <<
	.uleb128 Ltmp286-Ltmp281                ;   Call between Ltmp281 and Ltmp286
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp287-Lfunc_begin9           ; >> Call Site 30 <<
	.uleb128 Ltmp288-Ltmp287                ;   Call between Ltmp287 and Ltmp288
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin9           ; >> Call Site 31 <<
	.uleb128 Ltmp292-Ltmp289                ;   Call between Ltmp289 and Ltmp292
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp293-Lfunc_begin9           ; >> Call Site 32 <<
	.uleb128 Ltmp294-Ltmp293                ;   Call between Ltmp293 and Ltmp294
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp295-Lfunc_begin9           ; >> Call Site 33 <<
	.uleb128 Ltmp298-Ltmp295                ;   Call between Ltmp295 and Ltmp298
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp299-Lfunc_begin9           ; >> Call Site 34 <<
	.uleb128 Ltmp300-Ltmp299                ;   Call between Ltmp299 and Ltmp300
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp301-Lfunc_begin9           ; >> Call Site 35 <<
	.uleb128 Ltmp356-Ltmp301                ;   Call between Ltmp301 and Ltmp356
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp357-Lfunc_begin9           ; >> Call Site 36 <<
	.uleb128 Ltmp410-Ltmp357                ;   Call between Ltmp357 and Ltmp410
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp411-Lfunc_begin9           ; >> Call Site 37 <<
	.uleb128 Ltmp416-Ltmp411                ;   Call between Ltmp411 and Ltmp416
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp417-Lfunc_begin9           ; >> Call Site 38 <<
	.uleb128 Ltmp418-Ltmp417                ;   Call between Ltmp417 and Ltmp418
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp419-Lfunc_begin9           ; >> Call Site 39 <<
	.uleb128 Ltmp422-Ltmp419                ;   Call between Ltmp419 and Ltmp422
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp423-Lfunc_begin9           ; >> Call Site 40 <<
	.uleb128 Ltmp424-Ltmp423                ;   Call between Ltmp423 and Ltmp424
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp425-Lfunc_begin9           ; >> Call Site 41 <<
	.uleb128 Ltmp428-Ltmp425                ;   Call between Ltmp425 and Ltmp428
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp429-Lfunc_begin9           ; >> Call Site 42 <<
	.uleb128 Ltmp430-Ltmp429                ;   Call between Ltmp429 and Ltmp430
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp431-Lfunc_begin9           ; >> Call Site 43 <<
	.uleb128 Ltmp434-Ltmp431                ;   Call between Ltmp431 and Ltmp434
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp435-Lfunc_begin9           ; >> Call Site 44 <<
	.uleb128 Ltmp436-Ltmp435                ;   Call between Ltmp435 and Ltmp436
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp437-Lfunc_begin9           ; >> Call Site 45 <<
	.uleb128 Ltmp440-Ltmp437                ;   Call between Ltmp437 and Ltmp440
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp441-Lfunc_begin9           ; >> Call Site 46 <<
	.uleb128 Ltmp442-Ltmp441                ;   Call between Ltmp441 and Ltmp442
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp443-Lfunc_begin9           ; >> Call Site 47 <<
	.uleb128 Ltmp450-Ltmp443                ;   Call between Ltmp443 and Ltmp450
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp451-Lfunc_begin9           ; >> Call Site 48 <<
	.uleb128 Ltmp456-Ltmp451                ;   Call between Ltmp451 and Ltmp456
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp457-Lfunc_begin9           ; >> Call Site 49 <<
	.uleb128 Ltmp464-Ltmp457                ;   Call between Ltmp457 and Ltmp464
	.uleb128 Ltmp465-Lfunc_begin9           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp466-Lfunc_begin9           ; >> Call Site 50 <<
	.uleb128 Ltmp471-Ltmp466                ;   Call between Ltmp466 and Ltmp471
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp472-Lfunc_begin9           ; >> Call Site 51 <<
	.uleb128 Ltmp549-Ltmp472                ;   Call between Ltmp472 and Ltmp549
	.uleb128 Ltmp550-Lfunc_begin9           ;     jumps to Ltmp550
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp551-Lfunc_begin9           ; >> Call Site 52 <<
	.uleb128 Ltmp622-Ltmp551                ;   Call between Ltmp551 and Ltmp622
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp623-Lfunc_begin9           ; >> Call Site 53 <<
	.uleb128 Ltmp648-Ltmp623                ;   Call between Ltmp623 and Ltmp648
	.uleb128 Ltmp893-Lfunc_begin9           ;     jumps to Ltmp893
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp649-Lfunc_begin9           ; >> Call Site 54 <<
	.uleb128 Ltmp668-Ltmp649                ;   Call between Ltmp649 and Ltmp668
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp669-Lfunc_begin9           ; >> Call Site 55 <<
	.uleb128 Ltmp718-Ltmp669                ;   Call between Ltmp669 and Ltmp718
	.uleb128 Ltmp893-Lfunc_begin9           ;     jumps to Ltmp893
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp719-Lfunc_begin9           ; >> Call Site 56 <<
	.uleb128 Ltmp758-Ltmp719                ;   Call between Ltmp719 and Ltmp758
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp759-Lfunc_begin9           ; >> Call Site 57 <<
	.uleb128 Ltmp792-Ltmp759                ;   Call between Ltmp759 and Ltmp792
	.uleb128 Ltmp893-Lfunc_begin9           ;     jumps to Ltmp893
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp793-Lfunc_begin9           ; >> Call Site 58 <<
	.uleb128 Ltmp824-Ltmp793                ;   Call between Ltmp793 and Ltmp824
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp825-Lfunc_begin9           ; >> Call Site 59 <<
	.uleb128 Ltmp892-Ltmp825                ;   Call between Ltmp825 and Ltmp892
	.uleb128 Ltmp893-Lfunc_begin9           ;     jumps to Ltmp893
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp894-Lfunc_begin9           ; >> Call Site 60 <<
	.uleb128 Ltmp959-Ltmp894                ;   Call between Ltmp894 and Ltmp959
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp960-Lfunc_begin9           ; >> Call Site 61 <<
	.uleb128 Ltmp975-Ltmp960                ;   Call between Ltmp960 and Ltmp975
	.uleb128 Ltmp1092-Lfunc_begin9          ;     jumps to Ltmp1092
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp976-Lfunc_begin9           ; >> Call Site 62 <<
	.uleb128 Ltmp983-Ltmp976                ;   Call between Ltmp976 and Ltmp983
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp984-Lfunc_begin9           ; >> Call Site 63 <<
	.uleb128 Ltmp995-Ltmp984                ;   Call between Ltmp984 and Ltmp995
	.uleb128 Ltmp1092-Lfunc_begin9          ;     jumps to Ltmp1092
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp996-Lfunc_begin9           ; >> Call Site 64 <<
	.uleb128 Ltmp1005-Ltmp996               ;   Call between Ltmp996 and Ltmp1005
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1006-Lfunc_begin9          ; >> Call Site 65 <<
	.uleb128 Ltmp1009-Ltmp1006              ;   Call between Ltmp1006 and Ltmp1009
	.uleb128 Ltmp1092-Lfunc_begin9          ;     jumps to Ltmp1092
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1010-Lfunc_begin9          ; >> Call Site 66 <<
	.uleb128 Ltmp1011-Ltmp1010              ;   Call between Ltmp1010 and Ltmp1011
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1012-Lfunc_begin9          ; >> Call Site 67 <<
	.uleb128 Ltmp1025-Ltmp1012              ;   Call between Ltmp1012 and Ltmp1025
	.uleb128 Ltmp1092-Lfunc_begin9          ;     jumps to Ltmp1092
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1026-Lfunc_begin9          ; >> Call Site 68 <<
	.uleb128 Ltmp1027-Ltmp1026              ;   Call between Ltmp1026 and Ltmp1027
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1028-Lfunc_begin9          ; >> Call Site 69 <<
	.uleb128 Ltmp1031-Ltmp1028              ;   Call between Ltmp1028 and Ltmp1031
	.uleb128 Ltmp1092-Lfunc_begin9          ;     jumps to Ltmp1092
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1032-Lfunc_begin9          ; >> Call Site 70 <<
	.uleb128 Ltmp1033-Ltmp1032              ;   Call between Ltmp1032 and Ltmp1033
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1034-Lfunc_begin9          ; >> Call Site 71 <<
	.uleb128 Ltmp1061-Ltmp1034              ;   Call between Ltmp1034 and Ltmp1061
	.uleb128 Ltmp1092-Lfunc_begin9          ;     jumps to Ltmp1092
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1062-Lfunc_begin9          ; >> Call Site 72 <<
	.uleb128 Ltmp1085-Ltmp1062              ;   Call between Ltmp1062 and Ltmp1085
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1086-Lfunc_begin9          ; >> Call Site 73 <<
	.uleb128 Ltmp1091-Ltmp1086              ;   Call between Ltmp1086 and Ltmp1091
	.uleb128 Ltmp1092-Lfunc_begin9          ;     jumps to Ltmp1092
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1106-Lfunc_begin9          ; >> Call Site 74 <<
	.uleb128 Ltmp1113-Ltmp1106              ;   Call between Ltmp1106 and Ltmp1113
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1113-Lfunc_begin9          ; >> Call Site 75 <<
	.uleb128 Ltmp1093-Ltmp1113              ;   Call between Ltmp1113 and Ltmp1093
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1093-Lfunc_begin9          ; >> Call Site 76 <<
	.uleb128 Ltmp1098-Ltmp1093              ;   Call between Ltmp1093 and Ltmp1098
	.uleb128 Ltmp1099-Lfunc_begin9          ;     jumps to Ltmp1099
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1100-Lfunc_begin9          ; >> Call Site 77 <<
	.uleb128 Ltmp1105-Ltmp1100              ;   Call between Ltmp1100 and Ltmp1105
	.uleb128 Ltmp1114-Lfunc_begin9          ;     jumps to Ltmp1114
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1105-Lfunc_begin9          ; >> Call Site 78 <<
	.uleb128 Lfunc_end9-Ltmp1105            ;   Call between Ltmp1105 and Lfunc_end9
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
Ltmp2302:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2302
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
Lloh1051:
	adrp	x9, _gButtonWindowSBpid@PAGE
Lloh1052:
	adrp	x10, _g_inj_sbpid@GOTPAGE
Lloh1053:
	ldr	x10, [x10, _g_inj_sbpid@GOTPAGEOFF]
Lloh1054:
	ldr	x9, [x9, _gButtonWindowSBpid@PAGEOFF]
Lloh1055:
	ldr	x10, [x10]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	ccmp	x9, x10, #4, ne
	b.eq	LBB10_6
; %bb.1:
	stp	x9, x10, [sp]
Lloh1056:
	adrp	x0, l__unnamed_cfstring_.1107@PAGE
Lloh1057:
	add	x0, x0, l__unnamed_cfstring_.1107@PAGEOFF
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
Lloh1058:
	adrp	x19, _gLock@PAGE
Lloh1059:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1060:
	adrp	x8, _gShared@PAGE
Lloh1061:
	add	x8, x8, _gShared@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #160]
	str	q0, [x8, #192]
	str	xzr, [x8, #208]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh1062:
	adrp	x8, _gPassThrough@PAGE
Lloh1063:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh1064:
	adrp	x0, _gMachine@PAGE
Lloh1065:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh1066:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh1067:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh1068:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Lloh1069:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
	bl	_tsp_remote_reset_state
	bl	_tsp_button_retire
	ldr	x8, [x20, _gButtonWin@PAGEOFF]
LBB10_6:
	cbz	x8, LBB10_13
; %bb.7:
Lloh1070:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1071:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1072:
	ldr	w8, [x8]
Lloh1073:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1074:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1075:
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
Lloh1076:
	adrp	x19, _gLock@PAGE
Lloh1077:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1078:
	adrp	x8, _gShared@PAGE
Lloh1079:
	add	x8, x8, _gShared@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #160]
	str	q0, [x8, #192]
	str	xzr, [x8, #208]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh1080:
	adrp	x8, _gPassThrough@PAGE
Lloh1081:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh1082:
	adrp	x0, _gMachine@PAGE
Lloh1083:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh1084:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh1085:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh1086:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	bl	_tsp_remote_reset_state
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2303
	brk	#0xc471
Ltmp2303:
	b	_tsp_button_retire
LBB10_13:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdrGotLdr	Lloh1052, Lloh1053, Lloh1055
	.loh AdrpLdr	Lloh1051, Lloh1054
	.loh AdrpAdd	Lloh1056, Lloh1057
	.loh AdrpAdrp	Lloh1068, Lloh1069
	.loh AdrpAdrp	Lloh1067, Lloh1068
	.loh AdrpAdrp	Lloh1066, Lloh1067
	.loh AdrpAdd	Lloh1064, Lloh1065
	.loh AdrpAdd	Lloh1062, Lloh1063
	.loh AdrpAdd	Lloh1060, Lloh1061
	.loh AdrpAdd	Lloh1058, Lloh1059
	.loh AdrpLdrGotLdr	Lloh1073, Lloh1074, Lloh1075
	.loh AdrpLdrGotLdr	Lloh1070, Lloh1071, Lloh1072
	.loh AdrpAdrp	Lloh1085, Lloh1086
	.loh AdrpAdrp	Lloh1084, Lloh1085
	.loh AdrpAdd	Lloh1082, Lloh1083
	.loh AdrpAdd	Lloh1080, Lloh1081
	.loh AdrpAdd	Lloh1078, Lloh1079
	.loh AdrpAdd	Lloh1076, Lloh1077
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
Lloh1087:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1088:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1089:
	ldr	w8, [x8]
Lloh1090:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1091:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1092:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB11_59
; %bb.1:
Lloh1093:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1108@PAGE
Lloh1094:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1108@PAGEOFF]
Lloh1095:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1110@PAGE
Lloh1096:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1110@PAGEOFF]
Ltmp1115:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1116:
; %bb.2:
	mov	x19, x0
Lloh1097:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1112@PAGE
Lloh1098:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1112@PAGEOFF]
Ltmp1117:
	bl	_objc_msgSend
Ltmp1118:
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
Lloh1099:
	adrp	x8, _gNatW@PAGE
Lloh1100:
	ldr	d8, [x8, _gNatW@PAGEOFF]
Lloh1101:
	adrp	x8, _gNatH@PAGE
Lloh1102:
	ldr	d9, [x8, _gNatH@PAGEOFF]
	b	LBB11_7
LBB11_6:
Lloh1103:
	adrp	x8, lCPI11_0@PAGE
Lloh1104:
	ldr	d8, [x8, lCPI11_0@PAGEOFF]
Lloh1105:
	adrp	x8, lCPI11_1@PAGE
Lloh1106:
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
Lloh1107:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1108:
	ldr	w19, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB11_58
LBB11_10:
	str	d0, [x8, _gLastGeomPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1109:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.1115@PAGE
Lloh1110:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.1115@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.1113@PAGE
	tbnz	w9, #0, LBB11_14
; %bb.11:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1113@PAGEOFF]
Ltmp1120:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1121:
; %bb.12:
	mov	x20, x0
Lloh1111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1117@PAGE
Lloh1112:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1117@PAGEOFF]
Ltmp1122:
	bl	_objc_msgSend
Ltmp1123:
; %bb.13:
	mov	x0, x20
	bl	_objc_release
LBB11_14:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1113@PAGEOFF]
Ltmp1125:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1126:
; %bb.15:
	mov	x20, x0
Lloh1113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1119@PAGE
Lloh1114:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1119@PAGEOFF]
Ltmp1127:
	bl	_objc_msgSend
Ltmp1128:
; %bb.16:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
LBB11_17:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.1120@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.1120@PAGEOFF]
Lloh1115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1122@PAGE
Lloh1116:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.1122@PAGEOFF]
Ltmp1130:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1131:
; %bb.18:
	mov	x22, x0
Lloh1117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1124@PAGE
Lloh1118:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1124@PAGEOFF]
Ltmp1132:
	bl	_objc_msgSend
Ltmp1133:
; %bb.19:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
LBB11_20:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.1120@PAGEOFF]
Ltmp1135:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1136:
; %bb.21:
	mov	x22, x0
	cbz	x0, LBB11_26
; %bb.22:
Lloh1119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGE
Lloh1120:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGEOFF]
Ltmp1137:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1138:
; %bb.23:
	tbz	w0, #0, LBB11_26
; %bb.24:
Ltmp1139:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1140:
; %bb.25:
	mov	x21, x0
	b	LBB11_27
LBB11_26:
	mov	w21, #0                         ; =0x0
LBB11_27:
	mov	x0, x22
	bl	_objc_release
LBB11_28:
Ltmp1142:
Lloh1121:
	adrp	x0, l__unnamed_cfstring_.1129@PAGE
Lloh1122:
	add	x0, x0, l__unnamed_cfstring_.1129@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1143:
; %bb.29:
	cbz	x0, LBB11_44
; %bb.30:
Ltmp1145:
	bl	_objc_alloc_init
Ltmp1146:
; %bb.31:
	mov	x23, x0
	cbz	x0, LBB11_36
; %bb.32:
Lloh1123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGE
Lloh1124:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGEOFF]
Ltmp1147:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1148:
; %bb.33:
	tbz	w0, #0, LBB11_36
; %bb.34:
Ltmp1149:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1150:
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
Ltmp1124:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.39:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_14
LBB11_40:
Ltmp1144:
	b	LBB11_42
LBB11_41:
Ltmp1151:
LBB11_42:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.43:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB11_44:
	mov	w22, #0                         ; =0x0
LBB11_45:
Ltmp1152:
	bl	_tsp_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1153:
; %bb.46:
	mov	x24, x0
	cbz	x0, LBB11_49
; %bb.47:
Lloh1125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1131@PAGE
Lloh1126:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1131@PAGEOFF]
Ltmp1154:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1155:
; %bb.48:
	mov	x23, x0
	b	LBB11_50
LBB11_49:
	mov	w23, #0                         ; =0x0
LBB11_50:
	mov	x0, x24
	bl	_objc_release
LBB11_51:
Lloh1127:
	adrp	x8, _gRotRawDevice@PAGE
	str	w19, [x8, _gRotRawDevice@PAGEOFF]
Lloh1128:
	adrp	x8, _gRotRawUI@PAGE
	adrp	x9, _gRotRawScene@PAGE
	str	w20, [x8, _gRotRawUI@PAGEOFF]
	str	w23, [x9, _gRotRawScene@PAGEOFF]
Lloh1129:
	adrp	x8, _gRotRawActive@PAGE
	str	w21, [x8, _gRotRawActive@PAGEOFF]
	adrp	x10, _gRotRawFBS@PAGE
	sub	w9, w21, #1
Lloh1130:
	adrp	x8, l__unnamed_cfstring_.700@PAGE
Lloh1131:
	add	x8, x8, l__unnamed_cfstring_.700@PAGEOFF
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
Lloh1132:
	adrp	x8, l__unnamed_cfstring_.691@PAGE
Lloh1133:
	add	x8, x8, l__unnamed_cfstring_.691@PAGEOFF
	cmp	w9, #4
	b.lo	LBB11_55
; %bb.53:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w22, #1
Lloh1134:
	adrp	x8, l__unnamed_cfstring_.703@PAGE
Lloh1135:
	add	x8, x8, l__unnamed_cfstring_.703@PAGEOFF
	cmp	w9, #4
	b.lo	LBB11_55
; %bb.54:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh1136:
	adrp	x8, l__unnamed_cfstring_.697@PAGE
Lloh1137:
	add	x8, x8, l__unnamed_cfstring_.697@PAGEOFF
	cmp	w9, #4
	b.hs	LBB11_60
LBB11_55:
Lloh1138:
	adrp	x10, l_switch.table.tsp_refresh_geometry.1374@PAGE
Lloh1139:
	add	x10, x10, l_switch.table.tsp_refresh_geometry.1374@PAGEOFF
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
Lloh1140:
	adrp	x8, _gNatW@PAGE
	str	d8, [x8, _gNatW@PAGEOFF]
Lloh1141:
	adrp	x8, _gNatH@PAGE
	str	d9, [x8, _gNatH@PAGEOFF]
Lloh1142:
	adrp	x8, _gRotation@PAGE
	str	w19, [x8, _gRotation@PAGEOFF]
Lloh1143:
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
Lloh1144:
	adrp	x8, l__unnamed_cfstring_.1134@PAGE
Lloh1145:
	add	x8, x8, l__unnamed_cfstring_.1134@PAGEOFF
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w19, #31, LBB11_57
LBB11_62:
	mov	w19, #0                         ; =0x0
Lloh1146:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh1147:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
	b	LBB11_56
LBB11_63:
Ltmp1156:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.64:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB11_51
LBB11_65:
Ltmp1141:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.66:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB11_28
LBB11_67:
Ltmp1134:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.68:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB11_20
LBB11_69:
Ltmp1129:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB11_17
LBB11_71:
Ltmp1119:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.72:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_4
LBB11_73:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1090, Lloh1091, Lloh1092
	.loh AdrpLdrGotLdr	Lloh1087, Lloh1088, Lloh1089
	.loh AdrpLdr	Lloh1095, Lloh1096
	.loh AdrpAdrp	Lloh1093, Lloh1095
	.loh AdrpLdr	Lloh1093, Lloh1094
	.loh AdrpLdr	Lloh1097, Lloh1098
	.loh AdrpLdr	Lloh1101, Lloh1102
	.loh AdrpAdrp	Lloh1099, Lloh1101
	.loh AdrpLdr	Lloh1099, Lloh1100
	.loh AdrpLdr	Lloh1105, Lloh1106
	.loh AdrpAdrp	Lloh1103, Lloh1105
	.loh AdrpLdr	Lloh1103, Lloh1104
	.loh AdrpLdr	Lloh1107, Lloh1108
	.loh AdrpLdr	Lloh1109, Lloh1110
	.loh AdrpLdr	Lloh1111, Lloh1112
	.loh AdrpLdr	Lloh1113, Lloh1114
	.loh AdrpLdr	Lloh1115, Lloh1116
	.loh AdrpLdr	Lloh1117, Lloh1118
	.loh AdrpLdr	Lloh1119, Lloh1120
	.loh AdrpAdd	Lloh1121, Lloh1122
	.loh AdrpLdr	Lloh1123, Lloh1124
	.loh AdrpLdr	Lloh1125, Lloh1126
	.loh AdrpAdd	Lloh1130, Lloh1131
	.loh AdrpAdrp	Lloh1129, Lloh1130
	.loh AdrpAdrp	Lloh1128, Lloh1129
	.loh AdrpAdrp	Lloh1127, Lloh1128
	.loh AdrpAdd	Lloh1132, Lloh1133
	.loh AdrpAdd	Lloh1134, Lloh1135
	.loh AdrpAdd	Lloh1136, Lloh1137
	.loh AdrpAdd	Lloh1138, Lloh1139
	.loh AdrpAdrp	Lloh1142, Lloh1143
	.loh AdrpAdrp	Lloh1141, Lloh1142
	.loh AdrpAdrp	Lloh1140, Lloh1141
	.loh AdrpAdd	Lloh1144, Lloh1145
	.loh AdrpAdd	Lloh1146, Lloh1147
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
	.uleb128 Ltmp1115-Lfunc_begin10         ; >> Call Site 1 <<
	.uleb128 Ltmp1118-Ltmp1115              ;   Call between Ltmp1115 and Ltmp1118
	.uleb128 Ltmp1119-Lfunc_begin10         ;     jumps to Ltmp1119
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1118-Lfunc_begin10         ; >> Call Site 2 <<
	.uleb128 Ltmp1120-Ltmp1118              ;   Call between Ltmp1118 and Ltmp1120
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1120-Lfunc_begin10         ; >> Call Site 3 <<
	.uleb128 Ltmp1123-Ltmp1120              ;   Call between Ltmp1120 and Ltmp1123
	.uleb128 Ltmp1124-Lfunc_begin10         ;     jumps to Ltmp1124
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1123-Lfunc_begin10         ; >> Call Site 4 <<
	.uleb128 Ltmp1125-Ltmp1123              ;   Call between Ltmp1123 and Ltmp1125
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1125-Lfunc_begin10         ; >> Call Site 5 <<
	.uleb128 Ltmp1128-Ltmp1125              ;   Call between Ltmp1125 and Ltmp1128
	.uleb128 Ltmp1129-Lfunc_begin10         ;     jumps to Ltmp1129
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1128-Lfunc_begin10         ; >> Call Site 6 <<
	.uleb128 Ltmp1130-Ltmp1128              ;   Call between Ltmp1128 and Ltmp1130
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1130-Lfunc_begin10         ; >> Call Site 7 <<
	.uleb128 Ltmp1133-Ltmp1130              ;   Call between Ltmp1130 and Ltmp1133
	.uleb128 Ltmp1134-Lfunc_begin10         ;     jumps to Ltmp1134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1133-Lfunc_begin10         ; >> Call Site 8 <<
	.uleb128 Ltmp1135-Ltmp1133              ;   Call between Ltmp1133 and Ltmp1135
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1135-Lfunc_begin10         ; >> Call Site 9 <<
	.uleb128 Ltmp1140-Ltmp1135              ;   Call between Ltmp1135 and Ltmp1140
	.uleb128 Ltmp1141-Lfunc_begin10         ;     jumps to Ltmp1141
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1140-Lfunc_begin10         ; >> Call Site 10 <<
	.uleb128 Ltmp1142-Ltmp1140              ;   Call between Ltmp1140 and Ltmp1142
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1142-Lfunc_begin10         ; >> Call Site 11 <<
	.uleb128 Ltmp1143-Ltmp1142              ;   Call between Ltmp1142 and Ltmp1143
	.uleb128 Ltmp1144-Lfunc_begin10         ;     jumps to Ltmp1144
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1145-Lfunc_begin10         ; >> Call Site 12 <<
	.uleb128 Ltmp1150-Ltmp1145              ;   Call between Ltmp1145 and Ltmp1150
	.uleb128 Ltmp1151-Lfunc_begin10         ;     jumps to Ltmp1151
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1150-Lfunc_begin10         ; >> Call Site 13 <<
	.uleb128 Ltmp1152-Ltmp1150              ;   Call between Ltmp1150 and Ltmp1152
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1152-Lfunc_begin10         ; >> Call Site 14 <<
	.uleb128 Ltmp1155-Ltmp1152              ;   Call between Ltmp1152 and Ltmp1155
	.uleb128 Ltmp1156-Lfunc_begin10         ;     jumps to Ltmp1156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1155-Lfunc_begin10         ; >> Call Site 15 <<
	.uleb128 Lfunc_end10-Ltmp1155           ;   Call between Ltmp1155 and Lfunc_end10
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
Ltmp2304:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2304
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
Lloh1148:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1149:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1150:
	ldr	w8, [x8]
Lloh1151:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1152:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1153:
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
Lloh1154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1112@PAGE
Lloh1155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1112@PAGEOFF]
Ltmp1157:
	bl	_objc_msgSend
Ltmp1158:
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
Ltmp1159:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_ti_window_mode
Ltmp1160:
; %bb.6:
	adrp	x8, _gWindowMode@PAGE
	str	w0, [x8, _gWindowMode@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x22, _gWindowModeKnown@PAGEOFF]
Lloh1156:
	adrp	x8, l_.str.1161@PAGE
Lloh1157:
	add	x8, x8, l_.str.1161@PAGEOFF
Lloh1158:
	adrp	x9, l_.str.1160@PAGE
Lloh1159:
	add	x9, x9, l_.str.1160@PAGEOFF
	cmp	w0, #1
	csel	x8, x9, x8, eq
	ldr	d0, [x23, _gNatW@PAGEOFF]
	ldr	d1, [x24, _gNatH@PAGEOFF]
Ltmp1161:
	stp	d0, d1, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh1160:
	adrp	x0, l__unnamed_cfstring_.1159@PAGE
Lloh1161:
	add	x0, x0, l__unnamed_cfstring_.1159@PAGEOFF
	bl	_rl_log
Ltmp1162:
LBB12_7:
	stp	xzr, xzr, [sp, #64]
	adrp	x22, _gRotation@PAGE
	ldr	w0, [x22, _gRotation@PAGEOFF]
	adrp	x24, _gNatW@PAGE
	ldr	d0, [x24, _gNatW@PAGEOFF]
	adrp	x23, _gNatH@PAGE
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp1164:
	add	x1, sp, #72
	add	x2, sp, #64
	bl	_ti_logical_size
Ltmp1165:
; %bb.8:
Lloh1162:
	adrp	x8, _gCfg@PAGE
Lloh1163:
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
Ltmp1169:
	add	x1, sp, #56
	add	x2, sp, #48
	bl	_ti_natural_to_logical
Ltmp1170:
; %bb.10:
	ldp	d1, d0, [sp, #48]
	ldp	d3, d2, [sp, #64]
Ltmp1171:
	add	x0, sp, #56
	add	x1, sp, #48
	mov.16b	v4, v8
	bl	_tsp_clamp_button_center
Ltmp1172:
	b	LBB12_12
LBB12_11:
	ldp	d1, d0, [sp, #64]
Ltmp1167:
	add	x0, sp, #56
	add	x1, sp, #48
	mov.16b	v2, v8
	bl	_tsp_default_button_center
Ltmp1168:
LBB12_12:
	ldr	w0, [x22, _gRotation@PAGEOFF]
	ldr	d0, [x24, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #48]
Ltmp1173:
Lloh1164:
	adrp	x1, _gButtonNatX@PAGE
Lloh1165:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh1166:
	adrp	x2, _gButtonNatY@PAGE
Lloh1167:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1174:
; %bb.13:
	ldp	d1, d0, [sp, #48]
Lloh1168:
	adrp	x8, _gButtonUx@PAGE
	str	d0, [x8, _gButtonUx@PAGEOFF]
Lloh1169:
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
Lloh1170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1163@PAGE
Lloh1171:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.1163@PAGEOFF]
Ltmp1176:
	mov	x1, x19
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v8
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp1177:
; %bb.14:
	ldr	x0, [x20, _gButtonView@PAGEOFF]
Ltmp1178:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x19
	mov.16b	v2, v8
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp1179:
; %bb.15:
	fmov	d0, #-12.00000000
	fadd	d2, d8, d0
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Ltmp1180:
	fmov	d0, #6.00000000
	fmov	d1, #6.00000000
	mov	x1, x19
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp1181:
; %bb.16:
	adrp	x21, _gCfg@PAGE+80
	ldr	w0, [x21, _gCfg@PAGEOFF+80]
Ltmp1182:
	mov.16b	v0, v8
	bl	_tsp_corner_radius
Ltmp1183:
; %bb.17:
	mov.16b	v11, v0
	ldr	x0, [x20, _gButtonView@PAGEOFF]
Lloh1172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1165@PAGE
Lloh1173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1165@PAGEOFF]
Ltmp1184:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1185:
; %bb.18:
	mov	x19, x0
Lloh1174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1167@PAGE
Lloh1175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1167@PAGEOFF]
Ltmp1186:
	mov.16b	v0, v11
	bl	_objc_msgSend
Ltmp1187:
; %bb.19:
	mov	x0, x19
	bl	_objc_release
Ltmp1188:
Lloh1176:
	adrp	x0, _gLock@PAGE
Lloh1177:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1189:
; %bb.20:
	ldr	d0, [x24, _gNatW@PAGEOFF]
Lloh1178:
	adrp	x8, _gShared@PAGE+64
Lloh1179:
	add	x8, x8, _gShared@PAGEOFF+64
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
Lloh1180:
	adrp	x9, _gCfg@PAGE+64
Lloh1181:
	ldr	d0, [x9, _gCfg@PAGEOFF+64]
	stp	d0, d8, [x8, #128]
Ltmp1190:
Lloh1182:
	adrp	x0, _gLock@PAGE
Lloh1183:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1191:
; %bb.21:
	ldr	w8, [x21, _gCfg@PAGEOFF+80]
Lloh1184:
	adrp	x9, _gTSShapeAtomic@PAGE
Lloh1185:
	add	x9, x9, _gTSShapeAtomic@PAGEOFF
	stlr	w8, [x9]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d0, x8
	fmul	d0, d8, d0
	fcvtas	x8, d0
Lloh1186:
	adrp	x9, _gTSSizeMilliPt@PAGE
Lloh1187:
	add	x9, x9, _gTSSizeMilliPt@PAGEOFF
	stlr	w8, [x9]
Ltmp1192:
	bl	_tsp_apply_button_style
Ltmp1193:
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
Ltmp1166:
	b	LBB12_27
LBB12_24:
Ltmp1163:
	b	LBB12_27
LBB12_25:
Ltmp1175:
	b	LBB12_27
LBB12_26:
Ltmp1194:
LBB12_27:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB12_32
; %bb.28:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1188:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1189:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1191:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1195:
	str	x19, [sp]
Lloh1192:
	adrp	x2, l__unnamed_cfstring_.1170@PAGE
Lloh1193:
	add	x2, x2, l__unnamed_cfstring_.1170@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1196:
; %bb.29:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1197:
	str	x19, [sp]
Lloh1194:
	adrp	x0, l__unnamed_cfstring_.1173@PAGE
Lloh1195:
	add	x0, x0, l__unnamed_cfstring_.1173@PAGEOFF
	bl	_rl_log
Ltmp1198:
; %bb.30:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB12_22
LBB12_31:
Ltmp1199:
	mov	x19, x0
	bl	_objc_end_catch
LBB12_32:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1151, Lloh1152, Lloh1153
	.loh AdrpLdrGotLdr	Lloh1148, Lloh1149, Lloh1150
	.loh AdrpLdr	Lloh1154, Lloh1155
	.loh AdrpAdd	Lloh1160, Lloh1161
	.loh AdrpAdd	Lloh1158, Lloh1159
	.loh AdrpAdd	Lloh1156, Lloh1157
	.loh AdrpLdr	Lloh1162, Lloh1163
	.loh AdrpAdd	Lloh1166, Lloh1167
	.loh AdrpAdd	Lloh1164, Lloh1165
	.loh AdrpLdr	Lloh1170, Lloh1171
	.loh AdrpAdrp	Lloh1168, Lloh1169
	.loh AdrpLdr	Lloh1172, Lloh1173
	.loh AdrpLdr	Lloh1174, Lloh1175
	.loh AdrpAdd	Lloh1176, Lloh1177
	.loh AdrpAdd	Lloh1182, Lloh1183
	.loh AdrpLdr	Lloh1180, Lloh1181
	.loh AdrpAdd	Lloh1178, Lloh1179
	.loh AdrpAdd	Lloh1186, Lloh1187
	.loh AdrpAdd	Lloh1184, Lloh1185
	.loh AdrpAdd	Lloh1192, Lloh1193
	.loh AdrpLdr	Lloh1190, Lloh1191
	.loh AdrpAdrp	Lloh1188, Lloh1190
	.loh AdrpLdr	Lloh1188, Lloh1189
	.loh AdrpAdd	Lloh1194, Lloh1195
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
	.uleb128 Ltmp1157-Lfunc_begin11         ; >> Call Site 1 <<
	.uleb128 Ltmp1162-Ltmp1157              ;   Call between Ltmp1157 and Ltmp1162
	.uleb128 Ltmp1163-Lfunc_begin11         ;     jumps to Ltmp1163
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1164-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1165-Ltmp1164              ;   Call between Ltmp1164 and Ltmp1165
	.uleb128 Ltmp1166-Lfunc_begin11         ;     jumps to Ltmp1166
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1169-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1174-Ltmp1169              ;   Call between Ltmp1169 and Ltmp1174
	.uleb128 Ltmp1175-Lfunc_begin11         ;     jumps to Ltmp1175
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1176-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Ltmp1187-Ltmp1176              ;   Call between Ltmp1176 and Ltmp1187
	.uleb128 Ltmp1194-Lfunc_begin11         ;     jumps to Ltmp1194
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1187-Lfunc_begin11         ; >> Call Site 5 <<
	.uleb128 Ltmp1188-Ltmp1187              ;   Call between Ltmp1187 and Ltmp1188
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1188-Lfunc_begin11         ; >> Call Site 6 <<
	.uleb128 Ltmp1193-Ltmp1188              ;   Call between Ltmp1188 and Ltmp1193
	.uleb128 Ltmp1194-Lfunc_begin11         ;     jumps to Ltmp1194
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1193-Lfunc_begin11         ; >> Call Site 7 <<
	.uleb128 Ltmp1195-Ltmp1193              ;   Call between Ltmp1193 and Ltmp1195
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1195-Lfunc_begin11         ; >> Call Site 8 <<
	.uleb128 Ltmp1196-Ltmp1195              ;   Call between Ltmp1195 and Ltmp1196
	.uleb128 Ltmp1199-Lfunc_begin11         ;     jumps to Ltmp1199
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1196-Lfunc_begin11         ; >> Call Site 9 <<
	.uleb128 Ltmp1197-Ltmp1196              ;   Call between Ltmp1196 and Ltmp1197
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1197-Lfunc_begin11         ; >> Call Site 10 <<
	.uleb128 Ltmp1198-Ltmp1197              ;   Call between Ltmp1197 and Ltmp1198
	.uleb128 Ltmp1199-Lfunc_begin11         ;     jumps to Ltmp1199
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1198-Lfunc_begin11         ; >> Call Site 11 <<
	.uleb128 Lfunc_end11-Ltmp1198           ;   Call between Ltmp1198 and Lfunc_end11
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
Ltmp2305:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2305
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
Lloh1196:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1197:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1198:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
Lloh1199:
	adrp	x8, l__unnamed_cfstring_.1176@PAGE
Lloh1200:
	add	x8, x8, l__unnamed_cfstring_.1176@PAGEOFF
	str	x8, [sp, #8]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [x21]
Lloh1201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1203:
	adrp	x8, l__unnamed_cfstring_.415@PAGE
Lloh1204:
	add	x8, x8, l__unnamed_cfstring_.415@PAGEOFF
	str	x0, [sp, #48]
	str	x8, [sp, #16]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #8]
Lloh1205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1206:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #56]
Lloh1207:
	adrp	x8, l__unnamed_cfstring_.420@PAGE
Lloh1208:
	add	x8, x8, l__unnamed_cfstring_.420@PAGEOFF
	str	x8, [sp, #24]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #16]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
Lloh1209:
	adrp	x8, l__unnamed_cfstring_.1179@PAGE
Lloh1210:
	add	x8, x8, l__unnamed_cfstring_.1179@PAGEOFF
	str	x8, [sp, #32]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #24]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #72]
Lloh1211:
	adrp	x8, l__unnamed_cfstring_.1182@PAGE
Lloh1212:
	add	x8, x8, l__unnamed_cfstring_.1182@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #32]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
Lloh1213:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1214:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Lloh1215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh1216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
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
Lloh1217:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1218:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1219:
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
	tbz	x16, #62, Ltmp2306
	brk	#0xc471
Ltmp2306:
	b	_objc_autoreleaseReturnValue
LBB13_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1217, Lloh1218, Lloh1219
	.loh AdrpLdr	Lloh1215, Lloh1216
	.loh AdrpAdrp	Lloh1213, Lloh1215
	.loh AdrpLdr	Lloh1213, Lloh1214
	.loh AdrpAdd	Lloh1211, Lloh1212
	.loh AdrpAdd	Lloh1209, Lloh1210
	.loh AdrpAdd	Lloh1207, Lloh1208
	.loh AdrpLdr	Lloh1205, Lloh1206
	.loh AdrpAdd	Lloh1203, Lloh1204
	.loh AdrpLdr	Lloh1201, Lloh1202
	.loh AdrpAdd	Lloh1199, Lloh1200
	.loh AdrpLdrGotLdr	Lloh1196, Lloh1197, Lloh1198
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
Lloh1220:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1221:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1222:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB14_3
; %bb.1:
Lloh1223:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1224:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1225:
	ldr	w8, [x8]
Lloh1226:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1227:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1228:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB14_5
; %bb.2:
Lloh1229:
	adrp	x0, l__unnamed_cfstring_.715@PAGE
Lloh1230:
	add	x0, x0, l__unnamed_cfstring_.715@PAGEOFF
	b	LBB14_4
LBB14_3:
Lloh1231:
	adrp	x0, l__unnamed_cfstring_.709@PAGE
Lloh1232:
	add	x0, x0, l__unnamed_cfstring_.709@PAGEOFF
LBB14_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	LBB14_317
LBB14_5:
Lloh1233:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1234:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp1200:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1201:
; %bb.6:
Ltmp1202:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp1203:
; %bb.7:
	tbnz	w0, #0, LBB14_9
; %bb.8:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh1235:
	adrp	x8, ___NSDictionary0__struct@GOTPAGE
Lloh1236:
	ldr	x8, [x8, ___NSDictionary0__struct@GOTPAGEOFF]
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
LBB14_9:
Ltmp1204:
Lloh1237:
	adrp	x0, l__unnamed_cfstring_.451@PAGE
Lloh1238:
	add	x0, x0, l__unnamed_cfstring_.451@PAGEOFF
	bl	_tsp_abort_session
Ltmp1205:
; %bb.10:
	bl	_tsp_reset_measurements
Ltmp1206:
	bl	_tsp_refresh_geometry
Ltmp1207:
; %bb.11:
Lloh1239:
	adrp	x9, _gCfg@PAGE
Lloh1240:
	add	x9, x9, _gCfg@PAGEOFF
	ldp	q0, q1, [x9, #32]
	stp	q0, q1, [sp, #320]
	ldr	q0, [x9, #64]
	str	q0, [sp, #352]
	ldr	x8, [x9, #80]
	str	x8, [sp, #368]
	ldp	q0, q1, [x9]
	stp	q0, q1, [sp, #288]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.716@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.716@PAGEOFF]
Lloh1241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.718@PAGE
Lloh1242:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.718@PAGEOFF]
Ltmp1209:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp1210:
; %bb.12:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.716@PAGEOFF]
Ltmp1212:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp1213:
; %bb.13:
	str	xzr, [sp, #280]
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	str	w8, [sp, #24]                   ; 4-byte Folded Spill
Lloh1243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.720@PAGE
Lloh1244:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.720@PAGEOFF]
Ltmp1215:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp1216:
; %bb.14:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x19, [sp, #136]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh1245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.722@PAGE
Lloh1246:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.722@PAGEOFF]
Ltmp1217:
	add	x2, sp, #208
	sub	x3, x29, #224
	mov	x0, x19
	str	x1, [sp, #80]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1218:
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
Lloh1247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1248:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh1249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.724@PAGE
Lloh1250:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.724@PAGEOFF]
Lloh1251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1252:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Lloh1253:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.744@PAGE
Lloh1254:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.744@PAGEOFF]
Lloh1255:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1256:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	stp	x9, x8, [sp, #64]               ; 16-byte Folded Spill
Lloh1257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.734@PAGE
Lloh1258:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.734@PAGEOFF]
Lloh1259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.736@PAGE
Lloh1260:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.736@PAGEOFF]
	stp	x9, x8, [sp, #104]              ; 16-byte Folded Spill
Lloh1261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh1262:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
LBB14_18:                               ;   Parent Loop BB14_17 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB14_20
; %bb.19:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1220:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1221:
LBB14_20:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x8, [sp, #216]
	add	x8, x8, x27, lsl #3
	ldr	x22, [x8]
Ltmp1223:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x25
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1224:
; %bb.21:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1225:
	mov	x20, x0
	mov	x0, x22
	mov	x1, x24
Lloh1263:
	adrp	x2, l__unnamed_cfstring_.345@PAGE
Lloh1264:
	add	x2, x2, l__unnamed_cfstring_.345@PAGEOFF
	bl	_objc_msgSend
Ltmp1226:
; %bb.22:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_27
; %bb.23:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1227:
	mov	x0, x22
	mov	x1, x24
Lloh1265:
	adrp	x2, l__unnamed_cfstring_.727@PAGE
Lloh1266:
	add	x2, x2, l__unnamed_cfstring_.727@PAGEOFF
	bl	_objc_msgSend
Ltmp1228:
; %bb.24:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_27
; %bb.25:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1229:
	mov	x0, x22
	mov	x1, x24
Lloh1267:
	adrp	x2, l__unnamed_cfstring_.730@PAGE
Lloh1268:
	add	x2, x2, l__unnamed_cfstring_.730@PAGEOFF
	bl	_objc_msgSend
Ltmp1230:
; %bb.26:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_30
LBB14_27:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1360:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1361:
; %bb.28:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.29:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #288]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #132]                  ; 4-byte Folded Spill
	b	LBB14_141
LBB14_30:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1231:
	mov	x0, x22
	mov	x1, x24
Lloh1269:
	adrp	x2, l__unnamed_cfstring_.255@PAGE
Lloh1270:
	add	x2, x2, l__unnamed_cfstring_.255@PAGEOFF
	bl	_objc_msgSend
Ltmp1232:
; %bb.31:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_52
; %bb.32:                               ;   in Loop: Header=BB14_18 Depth=2
Lloh1271:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1272:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1330:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1331:
; %bb.33:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1332:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1333:
; %bb.34:                               ;   in Loop: Header=BB14_18 Depth=2
	mov	x21, x0
	mov	x0, x20
	tbz	w21, #0, LBB14_37
; %bb.35:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1334:
	mov	x0, x20
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp1335:
; %bb.36:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
LBB14_37:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1336:
	bl	_tsp_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1337:
; %bb.38:                               ;   in Loop: Header=BB14_18 Depth=2
	mov	x28, x0
	tbz	w21, #0, LBB14_40
; %bb.39:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1339:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1340:
LBB14_40:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	cbz	x28, LBB14_50
; %bb.41:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1341:
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp1342:
; %bb.42:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1343:
	mov	x0, x28
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1344:
; %bb.43:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1345:
	bl	_tsp_shape_from_string
Ltmp1346:
; %bb.44:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	tbnz	w0, #31, LBB14_50
; %bb.45:                               ;   in Loop: Header=BB14_18 Depth=2
	str	w0, [sp, #368]
Lloh1273:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1274:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1347:
	bl	_tsp_shape_name
Ltmp1348:
; %bb.46:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1349:
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1350:
; %bb.47:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1351:
	mov	x21, x0
Lloh1275:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1276:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x22
	mov	x2, x21
	bl	_prefs_set
Ltmp1352:
; %bb.48:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1353:
	mov	x0, x21
	bl	_objc_release
Ltmp1354:
; %bb.49:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
LBB14_50:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1355:
	mov	x0, x1
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1356:
; %bb.51:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1358:
	mov	x0, x28
	bl	_objc_release
Ltmp1359:
	b	LBB14_141
LBB14_52:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1233:
	mov	x0, x22
	mov	x1, x24
Lloh1277:
	adrp	x2, l__unnamed_cfstring_.258@PAGE
Lloh1278:
	add	x2, x2, l__unnamed_cfstring_.258@PAGEOFF
	bl	_objc_msgSend
Ltmp1234:
; %bb.53:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_57
; %bb.54:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1328:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1329:
; %bb.55:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.56:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #296]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #60]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_57:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1235:
	mov	x0, x22
	mov	x1, x24
Lloh1279:
	adrp	x2, l__unnamed_cfstring_.348@PAGE
Lloh1280:
	add	x2, x2, l__unnamed_cfstring_.348@PAGEOFF
	bl	_objc_msgSend
Ltmp1236:
; %bb.58:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_62
; %bb.59:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1326:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1327:
; %bb.60:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.61:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #304]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #56]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_62:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1237:
	mov	x0, x22
	mov	x1, x24
Lloh1281:
	adrp	x2, l__unnamed_cfstring_.351@PAGE
Lloh1282:
	add	x2, x2, l__unnamed_cfstring_.351@PAGEOFF
	bl	_objc_msgSend
Ltmp1238:
; %bb.63:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_67
; %bb.64:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1324:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1325:
; %bb.65:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.66:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #312]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #52]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_67:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1239:
	mov	x0, x22
	mov	x1, x24
Lloh1283:
	adrp	x2, l__unnamed_cfstring_.354@PAGE
Lloh1284:
	add	x2, x2, l__unnamed_cfstring_.354@PAGEOFF
	bl	_objc_msgSend
Ltmp1240:
; %bb.68:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_72
; %bb.69:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1322:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1323:
; %bb.70:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.71:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #320]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #48]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_72:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1241:
	mov	x0, x22
	mov	x1, x24
Lloh1285:
	adrp	x2, l__unnamed_cfstring_.357@PAGE
Lloh1286:
	add	x2, x2, l__unnamed_cfstring_.357@PAGEOFF
	bl	_objc_msgSend
Ltmp1242:
; %bb.73:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_76
; %bb.74:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1243:
	mov	x0, x22
	mov	x1, x24
Lloh1287:
	adrp	x2, l__unnamed_cfstring_.360@PAGE
Lloh1288:
	add	x2, x2, l__unnamed_cfstring_.360@PAGEOFF
	bl	_objc_msgSend
Ltmp1244:
; %bb.75:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_79
LBB14_76:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1320:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1321:
; %bb.77:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.78:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #328]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #44]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_79:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1245:
	mov	x0, x22
	mov	x1, x24
Lloh1289:
	adrp	x2, l__unnamed_cfstring_.369@PAGE
Lloh1290:
	add	x2, x2, l__unnamed_cfstring_.369@PAGEOFF
	bl	_objc_msgSend
Ltmp1246:
; %bb.80:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_84
; %bb.81:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1318:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1319:
; %bb.82:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.83:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #336]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #40]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_84:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1247:
	mov	x0, x22
	mov	x1, x24
Lloh1291:
	adrp	x2, l__unnamed_cfstring_.372@PAGE
Lloh1292:
	add	x2, x2, l__unnamed_cfstring_.372@PAGEOFF
	bl	_objc_msgSend
Ltmp1248:
; %bb.85:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_89
; %bb.86:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1316:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1317:
; %bb.87:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.88:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #344]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #36]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_89:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1249:
	mov	x0, x22
	mov	x1, x24
Lloh1293:
	adrp	x2, l__unnamed_cfstring_.375@PAGE
Lloh1294:
	add	x2, x2, l__unnamed_cfstring_.375@PAGEOFF
	bl	_objc_msgSend
Ltmp1250:
; %bb.90:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_94
; %bb.91:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1314:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1315:
; %bb.92:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.93:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #352]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #32]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_94:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1251:
	mov	x0, x22
	mov	x1, x24
Lloh1295:
	adrp	x2, l__unnamed_cfstring_.378@PAGE
Lloh1296:
	add	x2, x2, l__unnamed_cfstring_.378@PAGEOFF
	bl	_objc_msgSend
Ltmp1252:
; %bb.95:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_100
; %bb.96:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1253:
	mov	x0, x22
	mov	x1, x24
Lloh1297:
	adrp	x2, l__unnamed_cfstring_.739@PAGE
Lloh1298:
	add	x2, x2, l__unnamed_cfstring_.739@PAGEOFF
	bl	_objc_msgSend
Ltmp1254:
; %bb.97:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_100
; %bb.98:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1255:
	mov	x0, x22
	mov	x1, x24
Lloh1299:
	adrp	x2, l__unnamed_cfstring_.742@PAGE
Lloh1300:
	add	x2, x2, l__unnamed_cfstring_.742@PAGEOFF
	bl	_objc_msgSend
Ltmp1256:
; %bb.99:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_103
LBB14_100:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1312:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1313:
; %bb.101:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.102:                              ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #360]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #28]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_103:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1257:
	mov	x0, x22
	mov	x1, x24
Lloh1301:
	adrp	x2, l__unnamed_cfstring_.58@PAGE
Lloh1302:
	add	x2, x2, l__unnamed_cfstring_.58@PAGEOFF
	bl	_objc_msgSend
Ltmp1258:
; %bb.104:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_111
; %bb.105:                              ;   in Loop: Header=BB14_18 Depth=2
Lloh1303:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1304:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1273:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1274:
; %bb.106:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1275:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1276:
; %bb.107:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_125
; %bb.108:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1308:
	mov	x0, x20
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	str	w0, [sp, #24]                   ; 4-byte Folded Spill
Ltmp1309:
; %bb.109:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1310:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1311:
; %bb.110:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #20]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_111:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1259:
	mov	x0, x22
	mov	x1, x24
Lloh1305:
	adrp	x2, l__unnamed_cfstring_.219@PAGE
Lloh1306:
	add	x2, x2, l__unnamed_cfstring_.219@PAGEOFF
	bl	_objc_msgSend
Ltmp1260:
; %bb.112:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.113:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1261:
	mov	x0, x22
	mov	x1, x24
Lloh1307:
	adrp	x2, l__unnamed_cfstring_.222@PAGE
Lloh1308:
	add	x2, x2, l__unnamed_cfstring_.222@PAGEOFF
	bl	_objc_msgSend
Ltmp1262:
; %bb.114:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.115:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1263:
	mov	x0, x22
	mov	x1, x24
Lloh1309:
	adrp	x2, l__unnamed_cfstring_.771@PAGE
Lloh1310:
	add	x2, x2, l__unnamed_cfstring_.771@PAGEOFF
	bl	_objc_msgSend
Ltmp1264:
; %bb.116:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.117:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1265:
	mov	x0, x22
	mov	x1, x24
Lloh1311:
	adrp	x2, l__unnamed_cfstring_.774@PAGE
Lloh1312:
	add	x2, x2, l__unnamed_cfstring_.774@PAGEOFF
	bl	_objc_msgSend
Ltmp1266:
; %bb.118:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.119:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1267:
	mov	x0, x22
	mov	x1, x24
Lloh1313:
	adrp	x2, l__unnamed_cfstring_.777@PAGE
Lloh1314:
	add	x2, x2, l__unnamed_cfstring_.777@PAGEOFF
	bl	_objc_msgSend
Ltmp1268:
; %bb.120:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.121:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1269:
	mov	x0, x22
	mov	x1, x24
Lloh1315:
	adrp	x2, l__unnamed_cfstring_.780@PAGE
Lloh1316:
	add	x2, x2, l__unnamed_cfstring_.780@PAGEOFF
	bl	_objc_msgSend
Ltmp1270:
; %bb.122:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.123:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1271:
	mov	x0, x22
	mov	x1, x24
Lloh1317:
	adrp	x2, l__unnamed_cfstring_.783@PAGE
Lloh1318:
	add	x2, x2, l__unnamed_cfstring_.783@PAGEOFF
	bl	_objc_msgSend
Ltmp1272:
; %bb.124:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_140
	b	LBB14_141
LBB14_125:                              ;   in Loop: Header=BB14_18 Depth=2
Lloh1319:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1320:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1277:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1278:
; %bb.126:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1279:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1280:
; %bb.127:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_140
; %bb.128:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1281:
	mov	x0, x20
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1282:
; %bb.129:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1283:
	mov	x21, x0
	mov	x1, x24
Lloh1321:
	adrp	x2, l__unnamed_cfstring_.747@PAGE
Lloh1322:
	add	x2, x2, l__unnamed_cfstring_.747@PAGEOFF
	bl	_objc_msgSend
Ltmp1284:
; %bb.130:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.131:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1285:
	mov	x0, x21
	mov	x1, x24
Lloh1323:
	adrp	x2, l__unnamed_cfstring_.750@PAGE
Lloh1324:
	add	x2, x2, l__unnamed_cfstring_.750@PAGEOFF
	bl	_objc_msgSend
Ltmp1286:
; %bb.132:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.133:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1287:
	mov	x0, x21
	mov	x1, x24
Lloh1325:
	adrp	x2, l__unnamed_cfstring_.753@PAGE
Lloh1326:
	add	x2, x2, l__unnamed_cfstring_.753@PAGEOFF
	bl	_objc_msgSend
Ltmp1288:
; %bb.134:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.135:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1289:
	mov	x0, x21
	mov	x1, x24
Lloh1327:
	adrp	x2, l__unnamed_cfstring_.756@PAGE
Lloh1328:
	add	x2, x2, l__unnamed_cfstring_.756@PAGEOFF
	bl	_objc_msgSend
Ltmp1290:
; %bb.136:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_143
LBB14_137:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1303:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1304:
; %bb.138:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	stp	w8, w8, [sp, #20]               ; 8-byte Folded Spill
LBB14_139:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1306:
	mov	x0, x21
	bl	_objc_release
Ltmp1307:
	b	LBB14_141
LBB14_140:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1362:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1363:
LBB14_141:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1365:
	mov	x0, x20
	bl	_objc_release
Ltmp1366:
; %bb.142:                              ;   in Loop: Header=BB14_18 Depth=2
	add	x27, x27, #1
	cmp	x26, x27
	b.ne	LBB14_18
	b	LBB14_154
LBB14_143:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1291:
	mov	x0, x21
	mov	x1, x24
Lloh1329:
	adrp	x2, l__unnamed_cfstring_.759@PAGE
Lloh1330:
	add	x2, x2, l__unnamed_cfstring_.759@PAGEOFF
	bl	_objc_msgSend
Ltmp1292:
; %bb.144:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.145:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1293:
	mov	x0, x21
	mov	x1, x24
Lloh1331:
	adrp	x2, l__unnamed_cfstring_.762@PAGE
Lloh1332:
	add	x2, x2, l__unnamed_cfstring_.762@PAGEOFF
	bl	_objc_msgSend
Ltmp1294:
; %bb.146:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.147:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1295:
	mov	x0, x21
	mov	x1, x24
Lloh1333:
	adrp	x2, l__unnamed_cfstring_.765@PAGE
Lloh1334:
	add	x2, x2, l__unnamed_cfstring_.765@PAGEOFF
	bl	_objc_msgSend
Ltmp1296:
; %bb.148:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.149:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1297:
	mov	x0, x21
	mov	x1, x24
Lloh1335:
	adrp	x2, l__unnamed_cfstring_.768@PAGE
Lloh1336:
	add	x2, x2, l__unnamed_cfstring_.768@PAGEOFF
	bl	_objc_msgSend
Ltmp1298:
; %bb.150:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_153
LBB14_151:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1301:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1302:
; %bb.152:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	stp	w8, wzr, [sp, #20]              ; 8-byte Folded Spill
	b	LBB14_139
LBB14_153:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1299:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1300:
	b	LBB14_139
LBB14_154:                              ;   in Loop: Header=BB14_17 Depth=1
Ltmp1367:
	add	x2, sp, #208
	sub	x3, x29, #224
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1368:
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
Ltmp1370:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1371:
; %bb.158:
Ltmp1372:
	add	x0, sp, #288
	bl	_tsp_config_clamp
Ltmp1373:
; %bb.159:
	ldr	w8, [sp, #132]                  ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_164
; %bb.160:
Lloh1337:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1338:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #288]
Lloh1339:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1340:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1374:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1375:
; %bb.161:
Ltmp1376:
	mov	x20, x0
Lloh1341:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1342:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1343:
	adrp	x1, l__unnamed_cfstring_.345@PAGE
Lloh1344:
	add	x1, x1, l__unnamed_cfstring_.345@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1377:
; %bb.162:
Ltmp1378:
	mov	x0, x20
	bl	_objc_release
Ltmp1379:
; %bb.163:
Lloh1345:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1346:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1380:
Lloh1347:
	adrp	x2, l__unnamed_cfstring_.345@PAGE
Lloh1348:
	add	x2, x2, l__unnamed_cfstring_.345@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1381:
LBB14_164:
	ldr	w8, [sp, #60]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_169
; %bb.165:
Lloh1349:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1350:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #296]
Lloh1351:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1352:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1382:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1383:
; %bb.166:
Ltmp1384:
	mov	x20, x0
Lloh1353:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1354:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1355:
	adrp	x1, l__unnamed_cfstring_.258@PAGE
Lloh1356:
	add	x1, x1, l__unnamed_cfstring_.258@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1385:
; %bb.167:
Ltmp1386:
	mov	x0, x20
	bl	_objc_release
Ltmp1387:
; %bb.168:
Lloh1357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1358:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1388:
Lloh1359:
	adrp	x2, l__unnamed_cfstring_.258@PAGE
Lloh1360:
	add	x2, x2, l__unnamed_cfstring_.258@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1389:
LBB14_169:
	ldr	w8, [sp, #56]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_174
; %bb.170:
Lloh1361:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1362:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #304]
Lloh1363:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1364:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1390:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1391:
; %bb.171:
Ltmp1392:
	mov	x20, x0
Lloh1365:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1366:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1367:
	adrp	x1, l__unnamed_cfstring_.348@PAGE
Lloh1368:
	add	x1, x1, l__unnamed_cfstring_.348@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1393:
; %bb.172:
Ltmp1394:
	mov	x0, x20
	bl	_objc_release
Ltmp1395:
; %bb.173:
Lloh1369:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1370:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1396:
Lloh1371:
	adrp	x2, l__unnamed_cfstring_.348@PAGE
Lloh1372:
	add	x2, x2, l__unnamed_cfstring_.348@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1397:
LBB14_174:
	ldr	w8, [sp, #52]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_179
; %bb.175:
Lloh1373:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1374:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #312]
Lloh1375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1376:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1398:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1399:
; %bb.176:
Ltmp1400:
	mov	x20, x0
Lloh1377:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1378:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1379:
	adrp	x1, l__unnamed_cfstring_.351@PAGE
Lloh1380:
	add	x1, x1, l__unnamed_cfstring_.351@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1401:
; %bb.177:
Ltmp1402:
	mov	x0, x20
	bl	_objc_release
Ltmp1403:
; %bb.178:
Lloh1381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1404:
Lloh1383:
	adrp	x2, l__unnamed_cfstring_.351@PAGE
Lloh1384:
	add	x2, x2, l__unnamed_cfstring_.351@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1405:
LBB14_179:
	ldr	w8, [sp, #48]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_184
; %bb.180:
Lloh1385:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1386:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #320]
Lloh1387:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1388:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1406:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1407:
; %bb.181:
Ltmp1408:
	mov	x20, x0
Lloh1389:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1390:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1391:
	adrp	x1, l__unnamed_cfstring_.354@PAGE
Lloh1392:
	add	x1, x1, l__unnamed_cfstring_.354@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1409:
; %bb.182:
Ltmp1410:
	mov	x0, x20
	bl	_objc_release
Ltmp1411:
; %bb.183:
Lloh1393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1394:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1412:
Lloh1395:
	adrp	x2, l__unnamed_cfstring_.354@PAGE
Lloh1396:
	add	x2, x2, l__unnamed_cfstring_.354@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1413:
LBB14_184:
	ldr	w8, [sp, #44]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_189
; %bb.185:
Lloh1397:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1398:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #328]
Lloh1399:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1400:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1414:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1415:
; %bb.186:
Ltmp1416:
	mov	x20, x0
Lloh1401:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1402:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1403:
	adrp	x1, l__unnamed_cfstring_.357@PAGE
Lloh1404:
	add	x1, x1, l__unnamed_cfstring_.357@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1417:
; %bb.187:
Ltmp1418:
	mov	x0, x20
	bl	_objc_release
Ltmp1419:
; %bb.188:
Lloh1405:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1406:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1420:
Lloh1407:
	adrp	x2, l__unnamed_cfstring_.357@PAGE
Lloh1408:
	add	x2, x2, l__unnamed_cfstring_.357@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1421:
LBB14_189:
	ldr	w8, [sp, #40]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_194
; %bb.190:
Lloh1409:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1410:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #336]
Lloh1411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1412:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1422:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1423:
; %bb.191:
Ltmp1424:
	mov	x20, x0
Lloh1413:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1414:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1415:
	adrp	x1, l__unnamed_cfstring_.369@PAGE
Lloh1416:
	add	x1, x1, l__unnamed_cfstring_.369@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1425:
; %bb.192:
Ltmp1426:
	mov	x0, x20
	bl	_objc_release
Ltmp1427:
; %bb.193:
Lloh1417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1418:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1428:
Lloh1419:
	adrp	x2, l__unnamed_cfstring_.369@PAGE
Lloh1420:
	add	x2, x2, l__unnamed_cfstring_.369@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1429:
LBB14_194:
	ldr	w8, [sp, #36]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_199
; %bb.195:
Lloh1421:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1422:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #344]
Lloh1423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1424:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1430:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1431:
; %bb.196:
Ltmp1432:
	mov	x20, x0
Lloh1425:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1426:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1427:
	adrp	x1, l__unnamed_cfstring_.372@PAGE
Lloh1428:
	add	x1, x1, l__unnamed_cfstring_.372@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1433:
; %bb.197:
Ltmp1434:
	mov	x0, x20
	bl	_objc_release
Ltmp1435:
; %bb.198:
Lloh1429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1436:
Lloh1431:
	adrp	x2, l__unnamed_cfstring_.372@PAGE
Lloh1432:
	add	x2, x2, l__unnamed_cfstring_.372@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1437:
LBB14_199:
	ldr	w8, [sp, #32]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_204
; %bb.200:
Lloh1433:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1434:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #352]
Lloh1435:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1436:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1438:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1439:
; %bb.201:
Ltmp1440:
	mov	x20, x0
Lloh1437:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1438:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1439:
	adrp	x1, l__unnamed_cfstring_.375@PAGE
Lloh1440:
	add	x1, x1, l__unnamed_cfstring_.375@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1441:
; %bb.202:
Ltmp1442:
	mov	x0, x20
	bl	_objc_release
Ltmp1443:
; %bb.203:
Lloh1441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1444:
Lloh1443:
	adrp	x2, l__unnamed_cfstring_.375@PAGE
Lloh1444:
	add	x2, x2, l__unnamed_cfstring_.375@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1445:
LBB14_204:
	ldr	w8, [sp, #28]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_209
; %bb.205:
Lloh1445:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1446:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #360]
Lloh1447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1448:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1446:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1447:
; %bb.206:
Ltmp1448:
	mov	x20, x0
Lloh1449:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1450:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1451:
	adrp	x1, l__unnamed_cfstring_.378@PAGE
Lloh1452:
	add	x1, x1, l__unnamed_cfstring_.378@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1449:
; %bb.207:
Ltmp1450:
	mov	x0, x20
	bl	_objc_release
Ltmp1451:
; %bb.208:
Lloh1453:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1454:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1452:
Lloh1455:
	adrp	x2, l__unnamed_cfstring_.378@PAGE
Lloh1456:
	add	x2, x2, l__unnamed_cfstring_.378@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1453:
LBB14_209:
	ldp	q0, q1, [sp, #320]
Lloh1457:
	adrp	x9, _gCfg@PAGE
Lloh1458:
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
Lloh1459:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1460:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1461:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1462:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp1454:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1455:
; %bb.211:
Ltmp1456:
	mov	x20, x0
Lloh1463:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1464:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1465:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1466:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1457:
; %bb.212:
Ltmp1459:
	mov	x0, x20
	bl	_objc_release
Ltmp1460:
LBB14_213:
	stp	xzr, xzr, [sp, #192]
	adrp	x19, _gRotation@PAGE
	ldr	w0, [x19, _gRotation@PAGEOFF]
	adrp	x28, _gNatW@PAGE
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1467:
	adrp	x8, _gNatH@PAGE
Lloh1468:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp1461:
	add	x1, sp, #200
	add	x2, sp, #192
	bl	_ti_logical_size
Ltmp1462:
; %bb.214:
Lloh1469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1470:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1464:
Lloh1471:
	adrp	x2, l__unnamed_cfstring_.774@PAGE
Lloh1472:
	add	x2, x2, l__unnamed_cfstring_.774@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1465:
; %bb.215:
	mov	x23, x0
Lloh1473:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1474:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1466:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1467:
; %bb.216:
Ltmp1468:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp1469:
; %bb.217:
	tbz	w0, #0, LBB14_221
; %bb.218:
Ltmp1470:
Lloh1475:
	adrp	x2, l__unnamed_cfstring_.774@PAGE
Lloh1476:
	add	x2, x2, l__unnamed_cfstring_.774@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1471:
; %bb.219:
	mov	x21, x0
Lloh1477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1478:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1472:
	bl	_objc_msgSend
Ltmp1473:
; %bb.220:
Ltmp1475:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1476:
	b	LBB14_222
LBB14_221:
	mov	w22, #0                         ; =0x0
LBB14_222:
Ltmp1477:
	mov	x0, x23
	bl	_objc_release
Ltmp1478:
; %bb.223:
Ltmp1479:
Lloh1479:
	adrp	x2, l__unnamed_cfstring_.771@PAGE
Lloh1480:
	add	x2, x2, l__unnamed_cfstring_.771@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1480:
; %bb.224:
	mov	x23, x0
Lloh1481:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1482:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1481:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1482:
; %bb.225:
Ltmp1483:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp1484:
; %bb.226:
	tbz	w0, #0, LBB14_230
; %bb.227:
Ltmp1485:
Lloh1483:
	adrp	x2, l__unnamed_cfstring_.771@PAGE
Lloh1484:
	add	x2, x2, l__unnamed_cfstring_.771@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1486:
; %bb.228:
	mov	x21, x0
Lloh1485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1486:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1487:
	bl	_objc_msgSend
Ltmp1488:
; %bb.229:
Ltmp1490:
	mov	x25, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1491:
	b	LBB14_231
LBB14_230:
	mov	w25, #0                         ; =0x0
LBB14_231:
Ltmp1492:
	mov	x0, x23
	bl	_objc_release
Ltmp1493:
; %bb.232:
Ltmp1494:
Lloh1487:
	adrp	x2, l__unnamed_cfstring_.219@PAGE
Lloh1488:
	add	x2, x2, l__unnamed_cfstring_.219@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1495:
; %bb.233:
Ltmp1497:
	mov	x26, x0
	bl	_objc_release
Ltmp1498:
; %bb.234:
Ltmp1499:
Lloh1489:
	adrp	x2, l__unnamed_cfstring_.222@PAGE
Lloh1490:
	add	x2, x2, l__unnamed_cfstring_.222@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1500:
; %bb.235:
	mov	x27, x0
	cmp	x26, #0
	cset	w21, ne
Ltmp1502:
	bl	_objc_release
Ltmp1503:
; %bb.236:
	stp	xzr, xzr, [sp, #176]
	cbz	w21, LBB14_248
; %bb.237:
Ltmp1504:
Lloh1491:
	adrp	x2, l__unnamed_cfstring_.219@PAGE
Lloh1492:
	add	x2, x2, l__unnamed_cfstring_.219@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1505:
; %bb.238:
Ltmp1506:
	mov	x21, x0
	add	x1, sp, #184
	bl	_tsp_obj_double
Ltmp1507:
; %bb.239:
Ltmp1509:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1510:
; %bb.240:
	cbz	x27, LBB14_249
LBB14_241:
Ltmp1511:
Lloh1493:
	adrp	x2, l__unnamed_cfstring_.222@PAGE
Lloh1494:
	add	x2, x2, l__unnamed_cfstring_.222@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1512:
; %bb.242:
Ltmp1513:
	mov	x21, x0
	add	x1, sp, #176
	bl	_tsp_obj_double
Ltmp1514:
; %bb.243:
Ltmp1515:
	mov	x24, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1516:
; %bb.244:
	cbz	w22, LBB14_250
LBB14_245:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Ltmp1579:
Lloh1495:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1496:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1497:
	adrp	x1, l__unnamed_cfstring_.219@PAGE
Lloh1498:
	add	x1, x1, l__unnamed_cfstring_.219@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1580:
; %bb.246:
Ltmp1581:
Lloh1499:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1500:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1501:
	adrp	x1, l__unnamed_cfstring_.222@PAGE
Lloh1502:
	add	x1, x1, l__unnamed_cfstring_.222@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1582:
; %bb.247:
Lloh1503:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1504:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1583:
Lloh1505:
	adrp	x2, l__unnamed_cfstring_.774@PAGE
Lloh1506:
	add	x2, x2, l__unnamed_cfstring_.774@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1584:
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
Ltmp1536:
Lloh1507:
	adrp	x2, l__unnamed_cfstring_.777@PAGE
Lloh1508:
	add	x2, x2, l__unnamed_cfstring_.777@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1537:
; %bb.253:
	mov	x22, x0
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1538:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1539:
; %bb.254:
Ltmp1540:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp1541:
; %bb.255:
	mov	x25, x0
	tbz	w0, #0, LBB14_269
; %bb.256:
Ltmp1542:
Lloh1509:
	adrp	x2, l__unnamed_cfstring_.777@PAGE
Lloh1510:
	add	x2, x2, l__unnamed_cfstring_.777@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1543:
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
Lloh1511:
	adrp	x8, _gCfg@PAGE
Lloh1512:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp1517:
	add	x0, sp, #168
	add	x1, sp, #160
	bl	_tsp_clamp_button_center
Ltmp1518:
; %bb.260:
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1513:
	adrp	x8, _gNatH@PAGE
Lloh1514:
	ldr	d1, [x8, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #160]
Ltmp1519:
Lloh1515:
	adrp	x1, _gButtonNatX@PAGE
Lloh1516:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh1517:
	adrp	x2, _gButtonNatY@PAGE
Lloh1518:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1520:
; %bb.261:
	ldp	d0, d1, [sp, #160]
Lloh1519:
	adrp	x8, _gButtonUx@PAGE
	str	d1, [x8, _gButtonUx@PAGEOFF]
Lloh1520:
	adrp	x8, _gButtonUy@PAGE
	str	d0, [x8, _gButtonUy@PAGEOFF]
Lloh1521:
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1522:
	adrp	x8, _gButtonNatX@PAGE
Lloh1523:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh1524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1525:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1521:
	str	d0, [sp]
Lloh1526:
	adrp	x2, l__unnamed_cfstring_.786@PAGE
Lloh1527:
	add	x2, x2, l__unnamed_cfstring_.786@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1522:
; %bb.262:
Ltmp1523:
	mov	x21, x0
Lloh1528:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1529:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1530:
	adrp	x1, l__unnamed_cfstring_.219@PAGE
Lloh1531:
	add	x1, x1, l__unnamed_cfstring_.219@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1524:
; %bb.263:
Ltmp1525:
	mov	x0, x21
	bl	_objc_release
Ltmp1526:
; %bb.264:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1532:
	adrp	x8, _gButtonNatY@PAGE
Lloh1533:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp1527:
	str	d0, [sp]
Lloh1534:
	adrp	x2, l__unnamed_cfstring_.786@PAGE
Lloh1535:
	add	x2, x2, l__unnamed_cfstring_.786@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1528:
; %bb.265:
Ltmp1529:
	mov	x20, x0
Lloh1536:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1537:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1538:
	adrp	x1, l__unnamed_cfstring_.222@PAGE
Lloh1539:
	add	x1, x1, l__unnamed_cfstring_.222@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1530:
; %bb.266:
Ltmp1531:
	mov	x0, x20
	bl	_objc_release
Ltmp1532:
; %bb.267:
Lloh1540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1533:
Lloh1542:
	adrp	x2, l__unnamed_cfstring_.771@PAGE
Lloh1543:
	add	x2, x2, l__unnamed_cfstring_.771@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1534:
	b	LBB14_292
LBB14_268:
	mov	w22, #0                         ; =0x0
	b	LBB14_293
LBB14_269:
	mov	x26, #0                         ; =0x0
LBB14_270:
Ltmp1544:
	mov	x0, x26
	bl	_tsp_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1545:
; %bb.271:
	mov	x21, x0
Lloh1544:
	adrp	x8, l__unnamed_cfstring_.571@PAGE
Lloh1545:
	add	x8, x8, l__unnamed_cfstring_.571@PAGEOFF
	cmp	x0, #0
	csel	x20, x8, x0, eq
	mov	x0, x20
	bl	_objc_retain
Ltmp1547:
	mov	x0, x21
	bl	_objc_release
Ltmp1548:
; %bb.272:
	tbz	w25, #0, LBB14_274
; %bb.273:
Ltmp1549:
	mov	x0, x26
	bl	_objc_release
Ltmp1550:
LBB14_274:
Ltmp1551:
	mov	x0, x22
	bl	_objc_release
Ltmp1552:
; %bb.275:
	adrp	x21, _gButtonUx@PAGE
	ldr	d1, [x21, _gButtonUx@PAGEOFF]
	adrp	x22, _gButtonUy@PAGE
	ldr	d0, [x22, _gButtonUy@PAGEOFF]
	stp	d0, d1, [sp, #160]
Lloh1546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.724@PAGE
Lloh1547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.724@PAGEOFF]
Ltmp1553:
Lloh1548:
	adrp	x2, l__unnamed_cfstring_.285@PAGE
Lloh1549:
	add	x2, x2, l__unnamed_cfstring_.285@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1554:
; %bb.276:
	cbz	w0, LBB14_278
; %bb.277:
Lloh1550:
	adrp	x8, _gButtonNatX@PAGE
Lloh1551:
	add	x8, x8, _gButtonNatX@PAGEOFF
	cmp	w23, #0
	add	x9, sp, #184
	csel	x8, x9, x8, ne
	ldr	d2, [x8]
Lloh1552:
	adrp	x8, _gButtonNatY@PAGE
Lloh1553:
	add	x8, x8, _gButtonNatY@PAGEOFF
	cmp	w24, #0
	add	x9, sp, #176
	csel	x8, x9, x8, ne
	ldr	d3, [x8]
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1554:
	adrp	x8, _gNatH@PAGE
Lloh1555:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp1555:
	add	x1, sp, #168
	add	x2, sp, #160
	bl	_ti_natural_to_logical
Ltmp1556:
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
Lloh1556:
	adrp	x8, _gCfg@PAGE
Lloh1557:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp1558:
	add	x0, sp, #168
	add	x1, sp, #160
	bl	_tsp_clamp_button_center
Ltmp1559:
; %bb.283:
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1558:
	adrp	x8, _gNatH@PAGE
Lloh1559:
	ldr	d1, [x8, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #160]
Ltmp1560:
Lloh1560:
	adrp	x1, _gButtonNatX@PAGE
Lloh1561:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh1562:
	adrp	x2, _gButtonNatY@PAGE
Lloh1563:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1561:
; %bb.284:
	ldp	d0, d1, [sp, #160]
	str	d1, [x21, _gButtonUx@PAGEOFF]
	str	d0, [x22, _gButtonUy@PAGEOFF]
Lloh1564:
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1565:
	adrp	x8, _gButtonNatX@PAGE
Lloh1566:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh1567:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1568:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1562:
	str	d0, [sp]
Lloh1569:
	adrp	x2, l__unnamed_cfstring_.786@PAGE
Lloh1570:
	add	x2, x2, l__unnamed_cfstring_.786@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1563:
; %bb.285:
Ltmp1564:
	mov	x21, x0
Lloh1571:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1572:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1573:
	adrp	x1, l__unnamed_cfstring_.219@PAGE
Lloh1574:
	add	x1, x1, l__unnamed_cfstring_.219@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1565:
; %bb.286:
Ltmp1566:
	mov	x0, x21
	bl	_objc_release
Ltmp1567:
; %bb.287:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1575:
	adrp	x8, _gButtonNatY@PAGE
Lloh1576:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp1568:
	str	d0, [sp]
Lloh1577:
	adrp	x2, l__unnamed_cfstring_.786@PAGE
Lloh1578:
	add	x2, x2, l__unnamed_cfstring_.786@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1569:
; %bb.288:
Ltmp1570:
	mov	x21, x0
Lloh1579:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1580:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1581:
	adrp	x1, l__unnamed_cfstring_.222@PAGE
Lloh1582:
	add	x1, x1, l__unnamed_cfstring_.222@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1571:
; %bb.289:
Ltmp1572:
	mov	x0, x21
	bl	_objc_release
Ltmp1573:
; %bb.290:
Lloh1583:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh1584:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
Ltmp1574:
Lloh1585:
	adrp	x2, l__unnamed_cfstring_.789@PAGE
Lloh1586:
	add	x2, x2, l__unnamed_cfstring_.789@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1575:
; %bb.291:
Ltmp1577:
	mov	x0, x20
	bl	_objc_release
Ltmp1578:
LBB14_292:
	mov	w22, #1                         ; =0x1
LBB14_293:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB14_301
; %bb.294:
Ltmp1587:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1588:
; %bb.295:
	tbnz	w0, #0, LBB14_302
; %bb.296:
Ltmp1589:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1590:
; %bb.297:
	mov	x21, x0
Lloh1587:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh1588:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp1591:
	bl	_objc_msgSend
Ltmp1592:
; %bb.298:
Ltmp1593:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1594:
; %bb.299:
Lloh1589:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1590:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1595:
Lloh1591:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh1592:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1593:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1594:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1596:
; %bb.300:
Lloh1595:
	adrp	x8, _gLastError@PAGE
Lloh1596:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1597:
	adrp	x9, l__unnamed_cfstring_.794@PAGE
Lloh1598:
	add	x9, x9, l__unnamed_cfstring_.794@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1597:
Lloh1599:
	adrp	x3, l__unnamed_cfstring_.645@PAGE
Lloh1600:
	add	x3, x3, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1598:
	b	LBB14_314
LBB14_301:
Ltmp1585:
	mov	w0, #0                          ; =0x0
	bl	_tsp_button_show
Ltmp1586:
LBB14_302:
Lloh1601:
	adrp	x8, _gButtonWin@PAGE
Lloh1602:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB14_304
; %bb.303:
Ltmp1600:
	bl	_tsp_layout_button
Ltmp1601:
LBB14_304:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh1603:
	adrp	x9, l__unnamed_cfstring_.451@PAGE
Lloh1604:
	add	x9, x9, l__unnamed_cfstring_.451@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
Ltmp1603:
	bl	_objc_release
Ltmp1604:
; %bb.305:
Ltmp1605:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1606:
; %bb.306:
	mov	x21, x0
Lloh1605:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh1606:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp1607:
	bl	_objc_msgSend
Ltmp1608:
; %bb.307:
Ltmp1609:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1610:
; %bb.308:
Lloh1607:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1608:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1611:
Lloh1609:
	adrp	x2, l__unnamed_cfstring_.451@PAGE
Lloh1610:
	add	x2, x2, l__unnamed_cfstring_.451@PAGEOFF
Lloh1611:
	adrp	x3, l__unnamed_cfstring_.783@PAGE
Lloh1612:
	add	x3, x3, l__unnamed_cfstring_.783@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1612:
; %bb.309:
Ltmp1613:
Lloh1613:
	adrp	x3, l__unnamed_cfstring_.797@PAGE
Lloh1614:
	add	x3, x3, l__unnamed_cfstring_.797@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1614:
; %bb.310:
Ltmp1615:
Lloh1615:
	adrp	x3, l__unnamed_cfstring_.800@PAGE
Lloh1616:
	add	x3, x3, l__unnamed_cfstring_.800@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	ldr	x2, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1616:
; %bb.311:
Lloh1617:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1618:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1619:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1620:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1617:
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1618:
; %bb.312:
Ltmp1619:
	mov	x21, x0
Lloh1621:
	adrp	x3, l__unnamed_cfstring_.803@PAGE
Lloh1622:
	add	x3, x3, l__unnamed_cfstring_.803@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1620:
; %bb.313:
Ltmp1635:
	mov	x0, x21
	bl	_objc_release
Ltmp1636:
LBB14_314:
Ltmp1637:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1638:
; %bb.315:
Ltmp1639:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1640:
; %bb.316:
Ltmp1641:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1642:
LBB14_317:
Ltmp1643:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1644:
; %bb.318:
	ldur	x8, [x29, #-96]
Lloh1623:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1624:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1625:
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
	tbz	x16, #62, Ltmp2307
	brk	#0xc471
Ltmp2307:
	b	_objc_autoreleaseReturnValue
LBB14_320:
	bl	___stack_chk_fail
LBB14_321:
Ltmp1305:
	b	LBB14_345
LBB14_322:
Ltmp1557:
	b	LBB14_345
LBB14_323:
Ltmp1535:
	b	LBB14_345
LBB14_324:
Ltmp1599:
	b	LBB14_345
LBB14_325:
Ltmp1501:
	b	LBB14_345
LBB14_326:
Ltmp1496:
	b	LBB14_345
LBB14_327:
Ltmp1463:
	b	LBB14_345
LBB14_328:
Ltmp1219:
	b	LBB14_345
LBB14_329:
Ltmp1214:
	b	LBB14_345
LBB14_330:
Ltmp1211:
	b	LBB14_345
LBB14_331:
Ltmp1546:
	b	LBB14_345
LBB14_332:
Ltmp1508:
	b	LBB14_345
LBB14_333:
Ltmp1576:
	b	LBB14_345
LBB14_334:
Ltmp1489:
	b	LBB14_345
LBB14_335:
Ltmp1474:
	b	LBB14_345
LBB14_336:
Ltmp1208:
	mov	x20, x0
	cbnz	w1, LBB14_346
	b	LBB14_356
LBB14_337:
Ltmp1602:
	b	LBB14_345
LBB14_338:
Ltmp1621:
	b	LBB14_345
LBB14_339:
Ltmp1458:
	b	LBB14_345
LBB14_340:
Ltmp1369:
	b	LBB14_345
LBB14_341:
Ltmp1357:
	b	LBB14_345
LBB14_342:
Ltmp1338:
	b	LBB14_345
LBB14_343:
Ltmp1222:
	b	LBB14_345
LBB14_344:
Ltmp1364:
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
Lloh1626:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1627:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1629:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1622:
	str	x21, [sp]
Lloh1630:
	adrp	x2, l__unnamed_cfstring_.806@PAGE
Lloh1631:
	add	x2, x2, l__unnamed_cfstring_.806@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1623:
; %bb.348:
	mov	x22, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x22, [x8, _gLastError@PAGEOFF]
Ltmp1624:
	bl	_objc_release
Ltmp1625:
; %bb.349:
Ltmp1626:
	str	x21, [sp]
Lloh1632:
	adrp	x0, l__unnamed_cfstring_.809@PAGE
Lloh1633:
	add	x0, x0, l__unnamed_cfstring_.809@PAGEOFF
	bl	_rl_log
Ltmp1627:
; %bb.350:
Ltmp1628:
	mov	x0, x22
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1629:
; %bb.351:
Ltmp1631:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1632:
; %bb.352:
Ltmp1633:
	mov	x0, x21
	bl	_objc_release
Ltmp1634:
; %bb.353:
	bl	_objc_end_catch
	b	LBB14_317
LBB14_354:
Ltmp1630:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB14_356
LBB14_355:
Ltmp1645:
	mov	x20, x0
LBB14_356:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1220, Lloh1221, Lloh1222
	.loh AdrpLdrGotLdr	Lloh1226, Lloh1227, Lloh1228
	.loh AdrpLdrGotLdr	Lloh1223, Lloh1224, Lloh1225
	.loh AdrpAdd	Lloh1229, Lloh1230
	.loh AdrpAdd	Lloh1231, Lloh1232
	.loh AdrpLdr	Lloh1233, Lloh1234
	.loh AdrpLdrGot	Lloh1235, Lloh1236
	.loh AdrpAdd	Lloh1237, Lloh1238
	.loh AdrpLdr	Lloh1241, Lloh1242
	.loh AdrpAdd	Lloh1239, Lloh1240
	.loh AdrpLdr	Lloh1243, Lloh1244
	.loh AdrpLdr	Lloh1245, Lloh1246
	.loh AdrpLdr	Lloh1261, Lloh1262
	.loh AdrpLdr	Lloh1259, Lloh1260
	.loh AdrpAdrp	Lloh1257, Lloh1259
	.loh AdrpLdr	Lloh1257, Lloh1258
	.loh AdrpLdr	Lloh1255, Lloh1256
	.loh AdrpAdrp	Lloh1253, Lloh1255
	.loh AdrpLdr	Lloh1253, Lloh1254
	.loh AdrpAdrp	Lloh1251, Lloh1253
	.loh AdrpLdr	Lloh1251, Lloh1252
	.loh AdrpAdrp	Lloh1249, Lloh1251
	.loh AdrpLdr	Lloh1249, Lloh1250
	.loh AdrpAdrp	Lloh1247, Lloh1249
	.loh AdrpLdr	Lloh1247, Lloh1248
	.loh AdrpAdd	Lloh1263, Lloh1264
	.loh AdrpAdd	Lloh1265, Lloh1266
	.loh AdrpAdd	Lloh1267, Lloh1268
	.loh AdrpAdd	Lloh1269, Lloh1270
	.loh AdrpLdr	Lloh1271, Lloh1272
	.loh AdrpLdr	Lloh1273, Lloh1274
	.loh AdrpAdd	Lloh1275, Lloh1276
	.loh AdrpAdd	Lloh1277, Lloh1278
	.loh AdrpAdd	Lloh1279, Lloh1280
	.loh AdrpAdd	Lloh1281, Lloh1282
	.loh AdrpAdd	Lloh1283, Lloh1284
	.loh AdrpAdd	Lloh1285, Lloh1286
	.loh AdrpAdd	Lloh1287, Lloh1288
	.loh AdrpAdd	Lloh1289, Lloh1290
	.loh AdrpAdd	Lloh1291, Lloh1292
	.loh AdrpAdd	Lloh1293, Lloh1294
	.loh AdrpAdd	Lloh1295, Lloh1296
	.loh AdrpAdd	Lloh1297, Lloh1298
	.loh AdrpAdd	Lloh1299, Lloh1300
	.loh AdrpAdd	Lloh1301, Lloh1302
	.loh AdrpLdr	Lloh1303, Lloh1304
	.loh AdrpAdd	Lloh1305, Lloh1306
	.loh AdrpAdd	Lloh1307, Lloh1308
	.loh AdrpAdd	Lloh1309, Lloh1310
	.loh AdrpAdd	Lloh1311, Lloh1312
	.loh AdrpAdd	Lloh1313, Lloh1314
	.loh AdrpAdd	Lloh1315, Lloh1316
	.loh AdrpAdd	Lloh1317, Lloh1318
	.loh AdrpLdr	Lloh1319, Lloh1320
	.loh AdrpAdd	Lloh1321, Lloh1322
	.loh AdrpAdd	Lloh1323, Lloh1324
	.loh AdrpAdd	Lloh1325, Lloh1326
	.loh AdrpAdd	Lloh1327, Lloh1328
	.loh AdrpAdd	Lloh1329, Lloh1330
	.loh AdrpAdd	Lloh1331, Lloh1332
	.loh AdrpAdd	Lloh1333, Lloh1334
	.loh AdrpAdd	Lloh1335, Lloh1336
	.loh AdrpLdr	Lloh1339, Lloh1340
	.loh AdrpAdrp	Lloh1337, Lloh1339
	.loh AdrpLdr	Lloh1337, Lloh1338
	.loh AdrpAdd	Lloh1343, Lloh1344
	.loh AdrpAdd	Lloh1341, Lloh1342
	.loh AdrpAdd	Lloh1347, Lloh1348
	.loh AdrpLdr	Lloh1345, Lloh1346
	.loh AdrpLdr	Lloh1351, Lloh1352
	.loh AdrpAdrp	Lloh1349, Lloh1351
	.loh AdrpLdr	Lloh1349, Lloh1350
	.loh AdrpAdd	Lloh1355, Lloh1356
	.loh AdrpAdd	Lloh1353, Lloh1354
	.loh AdrpAdd	Lloh1359, Lloh1360
	.loh AdrpLdr	Lloh1357, Lloh1358
	.loh AdrpLdr	Lloh1363, Lloh1364
	.loh AdrpAdrp	Lloh1361, Lloh1363
	.loh AdrpLdr	Lloh1361, Lloh1362
	.loh AdrpAdd	Lloh1367, Lloh1368
	.loh AdrpAdd	Lloh1365, Lloh1366
	.loh AdrpAdd	Lloh1371, Lloh1372
	.loh AdrpLdr	Lloh1369, Lloh1370
	.loh AdrpLdr	Lloh1375, Lloh1376
	.loh AdrpAdrp	Lloh1373, Lloh1375
	.loh AdrpLdr	Lloh1373, Lloh1374
	.loh AdrpAdd	Lloh1379, Lloh1380
	.loh AdrpAdd	Lloh1377, Lloh1378
	.loh AdrpAdd	Lloh1383, Lloh1384
	.loh AdrpLdr	Lloh1381, Lloh1382
	.loh AdrpLdr	Lloh1387, Lloh1388
	.loh AdrpAdrp	Lloh1385, Lloh1387
	.loh AdrpLdr	Lloh1385, Lloh1386
	.loh AdrpAdd	Lloh1391, Lloh1392
	.loh AdrpAdd	Lloh1389, Lloh1390
	.loh AdrpAdd	Lloh1395, Lloh1396
	.loh AdrpLdr	Lloh1393, Lloh1394
	.loh AdrpLdr	Lloh1399, Lloh1400
	.loh AdrpAdrp	Lloh1397, Lloh1399
	.loh AdrpLdr	Lloh1397, Lloh1398
	.loh AdrpAdd	Lloh1403, Lloh1404
	.loh AdrpAdd	Lloh1401, Lloh1402
	.loh AdrpAdd	Lloh1407, Lloh1408
	.loh AdrpLdr	Lloh1405, Lloh1406
	.loh AdrpLdr	Lloh1411, Lloh1412
	.loh AdrpAdrp	Lloh1409, Lloh1411
	.loh AdrpLdr	Lloh1409, Lloh1410
	.loh AdrpAdd	Lloh1415, Lloh1416
	.loh AdrpAdd	Lloh1413, Lloh1414
	.loh AdrpAdd	Lloh1419, Lloh1420
	.loh AdrpLdr	Lloh1417, Lloh1418
	.loh AdrpLdr	Lloh1423, Lloh1424
	.loh AdrpAdrp	Lloh1421, Lloh1423
	.loh AdrpLdr	Lloh1421, Lloh1422
	.loh AdrpAdd	Lloh1427, Lloh1428
	.loh AdrpAdd	Lloh1425, Lloh1426
	.loh AdrpAdd	Lloh1431, Lloh1432
	.loh AdrpLdr	Lloh1429, Lloh1430
	.loh AdrpLdr	Lloh1435, Lloh1436
	.loh AdrpAdrp	Lloh1433, Lloh1435
	.loh AdrpLdr	Lloh1433, Lloh1434
	.loh AdrpAdd	Lloh1439, Lloh1440
	.loh AdrpAdd	Lloh1437, Lloh1438
	.loh AdrpAdd	Lloh1443, Lloh1444
	.loh AdrpLdr	Lloh1441, Lloh1442
	.loh AdrpLdr	Lloh1447, Lloh1448
	.loh AdrpAdrp	Lloh1445, Lloh1447
	.loh AdrpLdr	Lloh1445, Lloh1446
	.loh AdrpAdd	Lloh1451, Lloh1452
	.loh AdrpAdd	Lloh1449, Lloh1450
	.loh AdrpAdd	Lloh1455, Lloh1456
	.loh AdrpLdr	Lloh1453, Lloh1454
	.loh AdrpAdd	Lloh1457, Lloh1458
	.loh AdrpLdr	Lloh1461, Lloh1462
	.loh AdrpAdrp	Lloh1459, Lloh1461
	.loh AdrpLdr	Lloh1459, Lloh1460
	.loh AdrpAdd	Lloh1465, Lloh1466
	.loh AdrpAdd	Lloh1463, Lloh1464
	.loh AdrpLdr	Lloh1467, Lloh1468
	.loh AdrpAdd	Lloh1471, Lloh1472
	.loh AdrpLdr	Lloh1469, Lloh1470
	.loh AdrpLdr	Lloh1473, Lloh1474
	.loh AdrpAdd	Lloh1475, Lloh1476
	.loh AdrpLdr	Lloh1477, Lloh1478
	.loh AdrpAdd	Lloh1479, Lloh1480
	.loh AdrpLdr	Lloh1481, Lloh1482
	.loh AdrpAdd	Lloh1483, Lloh1484
	.loh AdrpLdr	Lloh1485, Lloh1486
	.loh AdrpAdd	Lloh1487, Lloh1488
	.loh AdrpAdd	Lloh1489, Lloh1490
	.loh AdrpAdd	Lloh1491, Lloh1492
	.loh AdrpAdd	Lloh1493, Lloh1494
	.loh AdrpAdd	Lloh1497, Lloh1498
	.loh AdrpAdd	Lloh1495, Lloh1496
	.loh AdrpAdd	Lloh1501, Lloh1502
	.loh AdrpAdd	Lloh1499, Lloh1500
	.loh AdrpAdd	Lloh1505, Lloh1506
	.loh AdrpLdr	Lloh1503, Lloh1504
	.loh AdrpAdd	Lloh1507, Lloh1508
	.loh AdrpAdd	Lloh1509, Lloh1510
	.loh AdrpLdr	Lloh1511, Lloh1512
	.loh AdrpAdd	Lloh1517, Lloh1518
	.loh AdrpAdd	Lloh1515, Lloh1516
	.loh AdrpLdr	Lloh1513, Lloh1514
	.loh AdrpAdd	Lloh1526, Lloh1527
	.loh AdrpLdr	Lloh1524, Lloh1525
	.loh AdrpAdrp	Lloh1522, Lloh1524
	.loh AdrpLdr	Lloh1522, Lloh1523
	.loh AdrpAdrp	Lloh1521, Lloh1522
	.loh AdrpAdrp	Lloh1520, Lloh1521
	.loh AdrpAdrp	Lloh1519, Lloh1520
	.loh AdrpAdd	Lloh1530, Lloh1531
	.loh AdrpAdd	Lloh1528, Lloh1529
	.loh AdrpAdd	Lloh1534, Lloh1535
	.loh AdrpLdr	Lloh1532, Lloh1533
	.loh AdrpAdd	Lloh1538, Lloh1539
	.loh AdrpAdd	Lloh1536, Lloh1537
	.loh AdrpAdd	Lloh1542, Lloh1543
	.loh AdrpLdr	Lloh1540, Lloh1541
	.loh AdrpAdd	Lloh1544, Lloh1545
	.loh AdrpAdd	Lloh1548, Lloh1549
	.loh AdrpLdr	Lloh1546, Lloh1547
	.loh AdrpLdr	Lloh1554, Lloh1555
	.loh AdrpAdd	Lloh1552, Lloh1553
	.loh AdrpAdd	Lloh1550, Lloh1551
	.loh AdrpLdr	Lloh1556, Lloh1557
	.loh AdrpAdd	Lloh1562, Lloh1563
	.loh AdrpAdd	Lloh1560, Lloh1561
	.loh AdrpLdr	Lloh1558, Lloh1559
	.loh AdrpAdd	Lloh1569, Lloh1570
	.loh AdrpLdr	Lloh1567, Lloh1568
	.loh AdrpAdrp	Lloh1565, Lloh1567
	.loh AdrpLdr	Lloh1565, Lloh1566
	.loh AdrpAdrp	Lloh1564, Lloh1565
	.loh AdrpAdd	Lloh1573, Lloh1574
	.loh AdrpAdd	Lloh1571, Lloh1572
	.loh AdrpAdd	Lloh1577, Lloh1578
	.loh AdrpLdr	Lloh1575, Lloh1576
	.loh AdrpAdd	Lloh1581, Lloh1582
	.loh AdrpAdd	Lloh1579, Lloh1580
	.loh AdrpAdd	Lloh1585, Lloh1586
	.loh AdrpLdr	Lloh1583, Lloh1584
	.loh AdrpLdr	Lloh1587, Lloh1588
	.loh AdrpAdd	Lloh1593, Lloh1594
	.loh AdrpLdrGot	Lloh1591, Lloh1592
	.loh AdrpLdr	Lloh1589, Lloh1590
	.loh AdrpAdd	Lloh1599, Lloh1600
	.loh AdrpAdd	Lloh1597, Lloh1598
	.loh AdrpLdr	Lloh1595, Lloh1596
	.loh AdrpLdr	Lloh1601, Lloh1602
	.loh AdrpAdd	Lloh1603, Lloh1604
	.loh AdrpLdr	Lloh1605, Lloh1606
	.loh AdrpAdd	Lloh1611, Lloh1612
	.loh AdrpAdd	Lloh1609, Lloh1610
	.loh AdrpLdr	Lloh1607, Lloh1608
	.loh AdrpAdd	Lloh1613, Lloh1614
	.loh AdrpAdd	Lloh1615, Lloh1616
	.loh AdrpLdr	Lloh1619, Lloh1620
	.loh AdrpAdrp	Lloh1617, Lloh1619
	.loh AdrpLdr	Lloh1617, Lloh1618
	.loh AdrpAdd	Lloh1621, Lloh1622
	.loh AdrpLdrGotLdr	Lloh1623, Lloh1624, Lloh1625
	.loh AdrpAdd	Lloh1630, Lloh1631
	.loh AdrpLdr	Lloh1628, Lloh1629
	.loh AdrpAdrp	Lloh1626, Lloh1628
	.loh AdrpLdr	Lloh1626, Lloh1627
	.loh AdrpAdd	Lloh1632, Lloh1633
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
	.uleb128 Ltmp1200-Lfunc_begin12         ;   Call between Lfunc_begin12 and Ltmp1200
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1200-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1203-Ltmp1200              ;   Call between Ltmp1200 and Ltmp1203
	.uleb128 Ltmp1208-Lfunc_begin12         ;     jumps to Ltmp1208
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1203-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1204-Ltmp1203              ;   Call between Ltmp1203 and Ltmp1204
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1204-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1207-Ltmp1204              ;   Call between Ltmp1204 and Ltmp1207
	.uleb128 Ltmp1208-Lfunc_begin12         ;     jumps to Ltmp1208
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1209-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1210-Ltmp1209              ;   Call between Ltmp1209 and Ltmp1210
	.uleb128 Ltmp1211-Lfunc_begin12         ;     jumps to Ltmp1211
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1212-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1213-Ltmp1212              ;   Call between Ltmp1212 and Ltmp1213
	.uleb128 Ltmp1214-Lfunc_begin12         ;     jumps to Ltmp1214
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1215-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1216-Ltmp1215              ;   Call between Ltmp1215 and Ltmp1216
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1216-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1217-Ltmp1216              ;   Call between Ltmp1216 and Ltmp1217
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1217-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1218-Ltmp1217              ;   Call between Ltmp1217 and Ltmp1218
	.uleb128 Ltmp1219-Lfunc_begin12         ;     jumps to Ltmp1219
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1220-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1221-Ltmp1220              ;   Call between Ltmp1220 and Ltmp1221
	.uleb128 Ltmp1222-Lfunc_begin12         ;     jumps to Ltmp1222
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1223-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Ltmp1232-Ltmp1223              ;   Call between Ltmp1223 and Ltmp1232
	.uleb128 Ltmp1364-Lfunc_begin12         ;     jumps to Ltmp1364
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1330-Lfunc_begin12         ; >> Call Site 12 <<
	.uleb128 Ltmp1337-Ltmp1330              ;   Call between Ltmp1330 and Ltmp1337
	.uleb128 Ltmp1338-Lfunc_begin12         ;     jumps to Ltmp1338
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1339-Lfunc_begin12         ; >> Call Site 13 <<
	.uleb128 Ltmp1342-Ltmp1339              ;   Call between Ltmp1339 and Ltmp1342
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1343-Lfunc_begin12         ; >> Call Site 14 <<
	.uleb128 Ltmp1352-Ltmp1343              ;   Call between Ltmp1343 and Ltmp1352
	.uleb128 Ltmp1357-Lfunc_begin12         ;     jumps to Ltmp1357
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1353-Lfunc_begin12         ; >> Call Site 15 <<
	.uleb128 Ltmp1354-Ltmp1353              ;   Call between Ltmp1353 and Ltmp1354
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1355-Lfunc_begin12         ; >> Call Site 16 <<
	.uleb128 Ltmp1356-Ltmp1355              ;   Call between Ltmp1355 and Ltmp1356
	.uleb128 Ltmp1357-Lfunc_begin12         ;     jumps to Ltmp1357
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1358-Lfunc_begin12         ; >> Call Site 17 <<
	.uleb128 Ltmp1359-Ltmp1358              ;   Call between Ltmp1358 and Ltmp1359
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1233-Lfunc_begin12         ; >> Call Site 18 <<
	.uleb128 Ltmp1280-Ltmp1233              ;   Call between Ltmp1233 and Ltmp1280
	.uleb128 Ltmp1364-Lfunc_begin12         ;     jumps to Ltmp1364
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1281-Lfunc_begin12         ; >> Call Site 19 <<
	.uleb128 Ltmp1304-Ltmp1281              ;   Call between Ltmp1281 and Ltmp1304
	.uleb128 Ltmp1305-Lfunc_begin12         ;     jumps to Ltmp1305
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1306-Lfunc_begin12         ; >> Call Site 20 <<
	.uleb128 Ltmp1307-Ltmp1306              ;   Call between Ltmp1306 and Ltmp1307
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1362-Lfunc_begin12         ; >> Call Site 21 <<
	.uleb128 Ltmp1363-Ltmp1362              ;   Call between Ltmp1362 and Ltmp1363
	.uleb128 Ltmp1364-Lfunc_begin12         ;     jumps to Ltmp1364
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1365-Lfunc_begin12         ; >> Call Site 22 <<
	.uleb128 Ltmp1366-Ltmp1365              ;   Call between Ltmp1365 and Ltmp1366
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1291-Lfunc_begin12         ; >> Call Site 23 <<
	.uleb128 Ltmp1300-Ltmp1291              ;   Call between Ltmp1291 and Ltmp1300
	.uleb128 Ltmp1305-Lfunc_begin12         ;     jumps to Ltmp1305
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1367-Lfunc_begin12         ; >> Call Site 24 <<
	.uleb128 Ltmp1368-Ltmp1367              ;   Call between Ltmp1367 and Ltmp1368
	.uleb128 Ltmp1369-Lfunc_begin12         ;     jumps to Ltmp1369
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1370-Lfunc_begin12         ; >> Call Site 25 <<
	.uleb128 Ltmp1371-Ltmp1370              ;   Call between Ltmp1370 and Ltmp1371
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1372-Lfunc_begin12         ; >> Call Site 26 <<
	.uleb128 Ltmp1377-Ltmp1372              ;   Call between Ltmp1372 and Ltmp1377
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1378-Lfunc_begin12         ; >> Call Site 27 <<
	.uleb128 Ltmp1379-Ltmp1378              ;   Call between Ltmp1378 and Ltmp1379
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1380-Lfunc_begin12         ; >> Call Site 28 <<
	.uleb128 Ltmp1385-Ltmp1380              ;   Call between Ltmp1380 and Ltmp1385
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1386-Lfunc_begin12         ; >> Call Site 29 <<
	.uleb128 Ltmp1387-Ltmp1386              ;   Call between Ltmp1386 and Ltmp1387
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1388-Lfunc_begin12         ; >> Call Site 30 <<
	.uleb128 Ltmp1393-Ltmp1388              ;   Call between Ltmp1388 and Ltmp1393
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1394-Lfunc_begin12         ; >> Call Site 31 <<
	.uleb128 Ltmp1395-Ltmp1394              ;   Call between Ltmp1394 and Ltmp1395
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1396-Lfunc_begin12         ; >> Call Site 32 <<
	.uleb128 Ltmp1401-Ltmp1396              ;   Call between Ltmp1396 and Ltmp1401
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1402-Lfunc_begin12         ; >> Call Site 33 <<
	.uleb128 Ltmp1403-Ltmp1402              ;   Call between Ltmp1402 and Ltmp1403
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1404-Lfunc_begin12         ; >> Call Site 34 <<
	.uleb128 Ltmp1409-Ltmp1404              ;   Call between Ltmp1404 and Ltmp1409
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1410-Lfunc_begin12         ; >> Call Site 35 <<
	.uleb128 Ltmp1411-Ltmp1410              ;   Call between Ltmp1410 and Ltmp1411
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1412-Lfunc_begin12         ; >> Call Site 36 <<
	.uleb128 Ltmp1417-Ltmp1412              ;   Call between Ltmp1412 and Ltmp1417
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1418-Lfunc_begin12         ; >> Call Site 37 <<
	.uleb128 Ltmp1419-Ltmp1418              ;   Call between Ltmp1418 and Ltmp1419
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1420-Lfunc_begin12         ; >> Call Site 38 <<
	.uleb128 Ltmp1425-Ltmp1420              ;   Call between Ltmp1420 and Ltmp1425
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1426-Lfunc_begin12         ; >> Call Site 39 <<
	.uleb128 Ltmp1427-Ltmp1426              ;   Call between Ltmp1426 and Ltmp1427
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1428-Lfunc_begin12         ; >> Call Site 40 <<
	.uleb128 Ltmp1433-Ltmp1428              ;   Call between Ltmp1428 and Ltmp1433
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1434-Lfunc_begin12         ; >> Call Site 41 <<
	.uleb128 Ltmp1435-Ltmp1434              ;   Call between Ltmp1434 and Ltmp1435
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1436-Lfunc_begin12         ; >> Call Site 42 <<
	.uleb128 Ltmp1441-Ltmp1436              ;   Call between Ltmp1436 and Ltmp1441
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1442-Lfunc_begin12         ; >> Call Site 43 <<
	.uleb128 Ltmp1443-Ltmp1442              ;   Call between Ltmp1442 and Ltmp1443
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1444-Lfunc_begin12         ; >> Call Site 44 <<
	.uleb128 Ltmp1449-Ltmp1444              ;   Call between Ltmp1444 and Ltmp1449
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1450-Lfunc_begin12         ; >> Call Site 45 <<
	.uleb128 Ltmp1451-Ltmp1450              ;   Call between Ltmp1450 and Ltmp1451
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1452-Lfunc_begin12         ; >> Call Site 46 <<
	.uleb128 Ltmp1457-Ltmp1452              ;   Call between Ltmp1452 and Ltmp1457
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1459-Lfunc_begin12         ; >> Call Site 47 <<
	.uleb128 Ltmp1460-Ltmp1459              ;   Call between Ltmp1459 and Ltmp1460
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1461-Lfunc_begin12         ; >> Call Site 48 <<
	.uleb128 Ltmp1462-Ltmp1461              ;   Call between Ltmp1461 and Ltmp1462
	.uleb128 Ltmp1463-Lfunc_begin12         ;     jumps to Ltmp1463
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1464-Lfunc_begin12         ; >> Call Site 49 <<
	.uleb128 Ltmp1473-Ltmp1464              ;   Call between Ltmp1464 and Ltmp1473
	.uleb128 Ltmp1474-Lfunc_begin12         ;     jumps to Ltmp1474
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1475-Lfunc_begin12         ; >> Call Site 50 <<
	.uleb128 Ltmp1478-Ltmp1475              ;   Call between Ltmp1475 and Ltmp1478
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1479-Lfunc_begin12         ; >> Call Site 51 <<
	.uleb128 Ltmp1488-Ltmp1479              ;   Call between Ltmp1479 and Ltmp1488
	.uleb128 Ltmp1489-Lfunc_begin12         ;     jumps to Ltmp1489
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1490-Lfunc_begin12         ; >> Call Site 52 <<
	.uleb128 Ltmp1493-Ltmp1490              ;   Call between Ltmp1490 and Ltmp1493
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1494-Lfunc_begin12         ; >> Call Site 53 <<
	.uleb128 Ltmp1495-Ltmp1494              ;   Call between Ltmp1494 and Ltmp1495
	.uleb128 Ltmp1496-Lfunc_begin12         ;     jumps to Ltmp1496
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1497-Lfunc_begin12         ; >> Call Site 54 <<
	.uleb128 Ltmp1498-Ltmp1497              ;   Call between Ltmp1497 and Ltmp1498
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1499-Lfunc_begin12         ; >> Call Site 55 <<
	.uleb128 Ltmp1500-Ltmp1499              ;   Call between Ltmp1499 and Ltmp1500
	.uleb128 Ltmp1501-Lfunc_begin12         ;     jumps to Ltmp1501
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1502-Lfunc_begin12         ; >> Call Site 56 <<
	.uleb128 Ltmp1503-Ltmp1502              ;   Call between Ltmp1502 and Ltmp1503
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1504-Lfunc_begin12         ; >> Call Site 57 <<
	.uleb128 Ltmp1507-Ltmp1504              ;   Call between Ltmp1504 and Ltmp1507
	.uleb128 Ltmp1508-Lfunc_begin12         ;     jumps to Ltmp1508
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1509-Lfunc_begin12         ; >> Call Site 58 <<
	.uleb128 Ltmp1510-Ltmp1509              ;   Call between Ltmp1509 and Ltmp1510
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1511-Lfunc_begin12         ; >> Call Site 59 <<
	.uleb128 Ltmp1514-Ltmp1511              ;   Call between Ltmp1511 and Ltmp1514
	.uleb128 Ltmp1602-Lfunc_begin12         ;     jumps to Ltmp1602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1515-Lfunc_begin12         ; >> Call Site 60 <<
	.uleb128 Ltmp1516-Ltmp1515              ;   Call between Ltmp1515 and Ltmp1516
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1579-Lfunc_begin12         ; >> Call Site 61 <<
	.uleb128 Ltmp1584-Ltmp1579              ;   Call between Ltmp1579 and Ltmp1584
	.uleb128 Ltmp1602-Lfunc_begin12         ;     jumps to Ltmp1602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1536-Lfunc_begin12         ; >> Call Site 62 <<
	.uleb128 Ltmp1543-Ltmp1536              ;   Call between Ltmp1536 and Ltmp1543
	.uleb128 Ltmp1546-Lfunc_begin12         ;     jumps to Ltmp1546
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1517-Lfunc_begin12         ; >> Call Site 63 <<
	.uleb128 Ltmp1524-Ltmp1517              ;   Call between Ltmp1517 and Ltmp1524
	.uleb128 Ltmp1535-Lfunc_begin12         ;     jumps to Ltmp1535
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1525-Lfunc_begin12         ; >> Call Site 64 <<
	.uleb128 Ltmp1526-Ltmp1525              ;   Call between Ltmp1525 and Ltmp1526
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1527-Lfunc_begin12         ; >> Call Site 65 <<
	.uleb128 Ltmp1530-Ltmp1527              ;   Call between Ltmp1527 and Ltmp1530
	.uleb128 Ltmp1535-Lfunc_begin12         ;     jumps to Ltmp1535
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1531-Lfunc_begin12         ; >> Call Site 66 <<
	.uleb128 Ltmp1532-Ltmp1531              ;   Call between Ltmp1531 and Ltmp1532
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1533-Lfunc_begin12         ; >> Call Site 67 <<
	.uleb128 Ltmp1534-Ltmp1533              ;   Call between Ltmp1533 and Ltmp1534
	.uleb128 Ltmp1535-Lfunc_begin12         ;     jumps to Ltmp1535
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1544-Lfunc_begin12         ; >> Call Site 68 <<
	.uleb128 Ltmp1545-Ltmp1544              ;   Call between Ltmp1544 and Ltmp1545
	.uleb128 Ltmp1546-Lfunc_begin12         ;     jumps to Ltmp1546
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1545-Lfunc_begin12         ; >> Call Site 69 <<
	.uleb128 Ltmp1547-Ltmp1545              ;   Call between Ltmp1545 and Ltmp1547
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1547-Lfunc_begin12         ; >> Call Site 70 <<
	.uleb128 Ltmp1552-Ltmp1547              ;   Call between Ltmp1547 and Ltmp1552
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1553-Lfunc_begin12         ; >> Call Site 71 <<
	.uleb128 Ltmp1554-Ltmp1553              ;   Call between Ltmp1553 and Ltmp1554
	.uleb128 Ltmp1576-Lfunc_begin12         ;     jumps to Ltmp1576
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1555-Lfunc_begin12         ; >> Call Site 72 <<
	.uleb128 Ltmp1556-Ltmp1555              ;   Call between Ltmp1555 and Ltmp1556
	.uleb128 Ltmp1557-Lfunc_begin12         ;     jumps to Ltmp1557
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1558-Lfunc_begin12         ; >> Call Site 73 <<
	.uleb128 Ltmp1565-Ltmp1558              ;   Call between Ltmp1558 and Ltmp1565
	.uleb128 Ltmp1576-Lfunc_begin12         ;     jumps to Ltmp1576
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1566-Lfunc_begin12         ; >> Call Site 74 <<
	.uleb128 Ltmp1567-Ltmp1566              ;   Call between Ltmp1566 and Ltmp1567
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1568-Lfunc_begin12         ; >> Call Site 75 <<
	.uleb128 Ltmp1571-Ltmp1568              ;   Call between Ltmp1568 and Ltmp1571
	.uleb128 Ltmp1576-Lfunc_begin12         ;     jumps to Ltmp1576
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1572-Lfunc_begin12         ; >> Call Site 76 <<
	.uleb128 Ltmp1573-Ltmp1572              ;   Call between Ltmp1572 and Ltmp1573
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1574-Lfunc_begin12         ; >> Call Site 77 <<
	.uleb128 Ltmp1575-Ltmp1574              ;   Call between Ltmp1574 and Ltmp1575
	.uleb128 Ltmp1576-Lfunc_begin12         ;     jumps to Ltmp1576
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1577-Lfunc_begin12         ; >> Call Site 78 <<
	.uleb128 Ltmp1578-Ltmp1577              ;   Call between Ltmp1577 and Ltmp1578
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1587-Lfunc_begin12         ; >> Call Site 79 <<
	.uleb128 Ltmp1588-Ltmp1587              ;   Call between Ltmp1587 and Ltmp1588
	.uleb128 Ltmp1602-Lfunc_begin12         ;     jumps to Ltmp1602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1589-Lfunc_begin12         ; >> Call Site 80 <<
	.uleb128 Ltmp1592-Ltmp1589              ;   Call between Ltmp1589 and Ltmp1592
	.uleb128 Ltmp1599-Lfunc_begin12         ;     jumps to Ltmp1599
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1593-Lfunc_begin12         ; >> Call Site 81 <<
	.uleb128 Ltmp1594-Ltmp1593              ;   Call between Ltmp1593 and Ltmp1594
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1595-Lfunc_begin12         ; >> Call Site 82 <<
	.uleb128 Ltmp1598-Ltmp1595              ;   Call between Ltmp1595 and Ltmp1598
	.uleb128 Ltmp1599-Lfunc_begin12         ;     jumps to Ltmp1599
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1585-Lfunc_begin12         ; >> Call Site 83 <<
	.uleb128 Ltmp1601-Ltmp1585              ;   Call between Ltmp1585 and Ltmp1601
	.uleb128 Ltmp1602-Lfunc_begin12         ;     jumps to Ltmp1602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1603-Lfunc_begin12         ; >> Call Site 84 <<
	.uleb128 Ltmp1604-Ltmp1603              ;   Call between Ltmp1603 and Ltmp1604
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1605-Lfunc_begin12         ; >> Call Site 85 <<
	.uleb128 Ltmp1608-Ltmp1605              ;   Call between Ltmp1605 and Ltmp1608
	.uleb128 Ltmp1621-Lfunc_begin12         ;     jumps to Ltmp1621
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1609-Lfunc_begin12         ; >> Call Site 86 <<
	.uleb128 Ltmp1610-Ltmp1609              ;   Call between Ltmp1609 and Ltmp1610
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1611-Lfunc_begin12         ; >> Call Site 87 <<
	.uleb128 Ltmp1620-Ltmp1611              ;   Call between Ltmp1611 and Ltmp1620
	.uleb128 Ltmp1621-Lfunc_begin12         ;     jumps to Ltmp1621
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1635-Lfunc_begin12         ; >> Call Site 88 <<
	.uleb128 Ltmp1644-Ltmp1635              ;   Call between Ltmp1635 and Ltmp1644
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1644-Lfunc_begin12         ; >> Call Site 89 <<
	.uleb128 Ltmp1622-Ltmp1644              ;   Call between Ltmp1644 and Ltmp1622
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1622-Lfunc_begin12         ; >> Call Site 90 <<
	.uleb128 Ltmp1623-Ltmp1622              ;   Call between Ltmp1622 and Ltmp1623
	.uleb128 Ltmp1630-Lfunc_begin12         ;     jumps to Ltmp1630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1623-Lfunc_begin12         ; >> Call Site 91 <<
	.uleb128 Ltmp1624-Ltmp1623              ;   Call between Ltmp1623 and Ltmp1624
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1624-Lfunc_begin12         ; >> Call Site 92 <<
	.uleb128 Ltmp1625-Ltmp1624              ;   Call between Ltmp1624 and Ltmp1625
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1626-Lfunc_begin12         ; >> Call Site 93 <<
	.uleb128 Ltmp1629-Ltmp1626              ;   Call between Ltmp1626 and Ltmp1629
	.uleb128 Ltmp1630-Lfunc_begin12         ;     jumps to Ltmp1630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1631-Lfunc_begin12         ; >> Call Site 94 <<
	.uleb128 Ltmp1634-Ltmp1631              ;   Call between Ltmp1631 and Ltmp1634
	.uleb128 Ltmp1645-Lfunc_begin12         ;     jumps to Ltmp1645
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1634-Lfunc_begin12         ; >> Call Site 95 <<
	.uleb128 Lfunc_end12-Ltmp1634           ;   Call between Ltmp1634 and Lfunc_end12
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
Ltmp2308:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2308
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
Lloh1634:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1635:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1636:
	ldr	x8, [x8]
Lloh1637:
	adrp	x9, l__unnamed_cfstring_.34@PAGE
Lloh1638:
	add	x9, x9, l__unnamed_cfstring_.34@PAGEOFF
Lloh1639:
	adrp	x10, ___kCFBooleanFalse@GOTPAGE
Lloh1640:
	ldr	x10, [x10, ___kCFBooleanFalse@GOTPAGEOFF]
	stur	x8, [x29, #-40]
Lloh1641:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh1642:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh1643:
	adrp	x11, l__unnamed_cfstring_@PAGE
Lloh1644:
	add	x11, x11, l__unnamed_cfstring_@PAGEOFF
	stp	x9, x8, [sp, #8]
	stp	x10, x11, [sp, #56]
Lloh1645:
	adrp	x8, l__unnamed_cfstring_.50@PAGE
Lloh1646:
	add	x8, x8, l__unnamed_cfstring_.50@PAGEOFF
	str	x8, [sp, #24]
Lloh1647:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1648:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1649:
	adrp	x8, _gInstalled@PAGE
	ldrb	w21, [x8, _gInstalled@PAGEOFF]
Lloh1650:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1651:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	bl	_objc_retain
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1652:
	adrp	x8, l__unnamed_cfstring_.645@PAGE
Lloh1653:
	add	x8, x8, l__unnamed_cfstring_.645@PAGEOFF
	cmp	x19, #0
	csel	x9, x8, x19, eq
	stp	x0, x9, [sp, #72]
Lloh1654:
	adrp	x10, l__unnamed_cfstring_.642@PAGE
Lloh1655:
	add	x10, x10, l__unnamed_cfstring_.642@PAGEOFF
	stp	x8, x10, [sp, #32]
Lloh1656:
	adrp	x8, l__unnamed_cfstring_.72@PAGE
Lloh1657:
	add	x8, x8, l__unnamed_cfstring_.72@PAGEOFF
	str	x8, [sp, #48]
Lloh1658:
	adrp	x8, l__unnamed_cfstring_.69@PAGE
Lloh1659:
	add	x8, x8, l__unnamed_cfstring_.69@PAGEOFF
	stp	x9, x8, [sp, #88]
Lloh1660:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1661:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Lloh1662:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh1663:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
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
Lloh1664:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1665:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1666:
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
	tbz	x16, #62, Ltmp2309
	brk	#0xc471
Ltmp2309:
	b	_objc_autoreleaseReturnValue
LBB15_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1664, Lloh1665, Lloh1666
	.loh AdrpLdr	Lloh1662, Lloh1663
	.loh AdrpAdrp	Lloh1660, Lloh1662
	.loh AdrpLdr	Lloh1660, Lloh1661
	.loh AdrpAdd	Lloh1658, Lloh1659
	.loh AdrpAdd	Lloh1656, Lloh1657
	.loh AdrpAdd	Lloh1654, Lloh1655
	.loh AdrpAdd	Lloh1652, Lloh1653
	.loh AdrpLdr	Lloh1650, Lloh1651
	.loh AdrpAdrp	Lloh1649, Lloh1650
	.loh AdrpAdrp	Lloh1647, Lloh1649
	.loh AdrpLdr	Lloh1647, Lloh1648
	.loh AdrpAdd	Lloh1645, Lloh1646
	.loh AdrpAdd	Lloh1643, Lloh1644
	.loh AdrpAdd	Lloh1641, Lloh1642
	.loh AdrpLdrGot	Lloh1639, Lloh1640
	.loh AdrpAdd	Lloh1637, Lloh1638
	.loh AdrpLdrGotLdr	Lloh1634, Lloh1635, Lloh1636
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
	b.ne	LBB16_17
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
Lloh1667:
	adrp	x0, _gMachine@PAGE
Lloh1668:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cmp	w0, #0
	cset	w8, ne
	ldrb	w9, [x20, _gPendingDown@PAGEOFF]
	orr	w21, w8, w9
LBB16_4:
Lloh1669:
	adrp	x0, _gLock@PAGE
Lloh1670:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	tbnz	w21, #0, LBB16_9
; %bb.5:
Lloh1671:
	adrp	x8, _gShared@PAGE
Lloh1672:
	ldr	w8, [x8, _gShared@PAGEOFF]
	cbnz	w8, LBB16_9
; %bb.6:
Lloh1673:
	adrp	x8, _gShared@PAGE+4
Lloh1674:
	add	x8, x8, _gShared@PAGEOFF+4
	ldp	w22, w21, [x8]
Lloh1675:
	adrp	x0, _gLock@PAGE
Lloh1676:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	cbnz	w22, LBB16_10
; %bb.7:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	tbz	w8, #0, LBB16_18
LBB16_8:
Lloh1677:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh1678:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh1679:
	adrp	x8, l__unnamed_cfstring_.1185@PAGE
Lloh1680:
	add	x8, x8, l__unnamed_cfstring_.1185@PAGEOFF
	cmp	x0, #0
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
	b	LBB16_17
LBB16_9:
Lloh1681:
	adrp	x0, _gLock@PAGE
Lloh1682:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
LBB16_10:
Lloh1683:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh1684:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh1685:
	adrp	x0, l__unnamed_cfstring_.1188@PAGE
Lloh1686:
	add	x0, x0, l__unnamed_cfstring_.1188@PAGEOFF
	bl	_rl_log
Lloh1687:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh1688:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh1689:
	adrp	x8, l__unnamed_cfstring_.1191@PAGE
Lloh1690:
	add	x8, x8, l__unnamed_cfstring_.1191@PAGEOFF
	cmp	x0, #0
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_end_session
	ldrb	w8, [x20, _gPendingDown@PAGEOFF]
	tbnz	w8, #0, LBB16_12
; %bb.11:
Lloh1691:
	adrp	x0, _gMachine@PAGE
Lloh1692:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	cbz	w0, LBB16_16
LBB16_12:
Lloh1693:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1694:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1695:
	ldr	w8, [x8]
	cbz	w8, LBB16_15
; %bb.13:
Lloh1696:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1697:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1698:
	ldr	w8, [x8]
	cbz	w8, LBB16_15
; %bb.14:
Lloh1699:
	adrp	x0, l__unnamed_cfstring_.1191@PAGE
Lloh1700:
	add	x0, x0, l__unnamed_cfstring_.1191@PAGEOFF
	bl	_tsp_release_pending
	b	LBB16_16
LBB16_15:
	strb	wzr, [x20, _gPendingDown@PAGEOFF]
LBB16_16:
	adrp	x8, _gMachine@PAGE
	str	wzr, [x8, _gMachine@PAGEOFF]
LBB16_17:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2310
	brk	#0xc471
Ltmp2310:
	b	_objc_release
LBB16_18:
Lloh1701:
	adrp	x8, _gPassThrough@PAGE
Lloh1702:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB16_8
; %bb.19:
	adrp	x8, _gWindowInteractionDisabled@PAGE
	ldrb	w8, [x8, _gWindowInteractionDisabled@PAGEOFF]
	tbnz	w8, #0, LBB16_8
; %bb.20:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	ldrb	w8, [x8, _gPassThroughWindowHidden@PAGEOFF]
	tbnz	w8, #0, LBB16_8
; %bb.21:
	cbnz	w21, LBB16_8
	b	LBB16_17
	.loh AdrpAdd	Lloh1667, Lloh1668
	.loh AdrpAdd	Lloh1669, Lloh1670
	.loh AdrpLdr	Lloh1671, Lloh1672
	.loh AdrpAdd	Lloh1675, Lloh1676
	.loh AdrpAdd	Lloh1673, Lloh1674
	.loh AdrpAdd	Lloh1679, Lloh1680
	.loh AdrpLdr	Lloh1677, Lloh1678
	.loh AdrpAdd	Lloh1681, Lloh1682
	.loh AdrpAdd	Lloh1689, Lloh1690
	.loh AdrpLdr	Lloh1687, Lloh1688
	.loh AdrpAdd	Lloh1685, Lloh1686
	.loh AdrpAdd	Lloh1683, Lloh1684
	.loh AdrpAdd	Lloh1691, Lloh1692
	.loh AdrpLdrGotLdr	Lloh1693, Lloh1694, Lloh1695
	.loh AdrpLdrGotLdr	Lloh1696, Lloh1697, Lloh1698
	.loh AdrpAdd	Lloh1699, Lloh1700
	.loh AdrpAdd	Lloh1701, Lloh1702
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_reset_measurements
_tsp_reset_measurements:                ; @tsp_reset_measurements
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh1703:
	adrp	x8, _gIntervalSampleCount@PAGE
	str	wzr, [x8, _gIntervalSampleCount@PAGEOFF]
Lloh1704:
	adrp	x8, _gHoldSampleCount@PAGE
	str	wzr, [x8, _gHoldSampleCount@PAGEOFF]
Lloh1705:
	adrp	x8, _gPointSampleCount@PAGE
	str	wzr, [x8, _gPointSampleCount@PAGEOFF]
Lloh1706:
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
Lloh1707:
	adrp	x8, _gPointSeq@PAGE
	str	xzr, [x8, _gPointSeq@PAGEOFF]
Lloh1708:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdrp	Lloh1707, Lloh1708
	.loh AdrpAdrp	Lloh1705, Lloh1706
	.loh AdrpAdrp	Lloh1704, Lloh1705
	.loh AdrpAdrp	Lloh1703, Lloh1704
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
Lloh1709:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1710:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB18_4
; %bb.1:
Lloh1711:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1193@PAGE
Lloh1712:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1193@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	b.gt	LBB18_11
; %bb.2:
	str	d0, [x20]
LBB18_3:
	mov	w20, #1                         ; =0x1
	b	LBB18_12
LBB18_4:
Lloh1713:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1714:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB18_11
; %bb.5:
Lloh1715:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1194@PAGE
Lloh1716:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1194@PAGEOFF]
Lloh1717:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1196@PAGE
Lloh1718:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1196@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh1719:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1198@PAGE
Lloh1720:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1198@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh1721:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh1722:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	cbz	x0, LBB18_10
; %bb.6:
	str	xzr, [sp, #8]
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh1723:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.736@PAGE
Lloh1724:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.736@PAGEOFF]
	bl	_objc_msgSend
	add	x1, sp, #8
	bl	_strtod
	ldr	x8, [sp, #8]
	cbz	x8, LBB18_10
; %bb.7:
	ldrb	w9, [x8]
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	mov	x10, #9218868437227405311       ; =0x7fefffffffffffff
	cmp	x8, x10
	cset	w8, gt
	cbnz	w9, LBB18_10
; %bb.8:
	tbnz	w8, #0, LBB18_10
; %bb.9:
	str	d0, [x20]
	mov	x0, x21
	bl	_objc_release
	b	LBB18_3
LBB18_10:
	mov	x0, x21
	bl	_objc_release
LBB18_11:
	mov	w20, #0                         ; =0x0
LBB18_12:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
	.loh AdrpLdr	Lloh1709, Lloh1710
	.loh AdrpLdr	Lloh1711, Lloh1712
	.loh AdrpLdr	Lloh1713, Lloh1714
	.loh AdrpLdr	Lloh1721, Lloh1722
	.loh AdrpLdr	Lloh1719, Lloh1720
	.loh AdrpLdr	Lloh1717, Lloh1718
	.loh AdrpAdrp	Lloh1715, Lloh1717
	.loh AdrpLdr	Lloh1715, Lloh1716
	.loh AdrpLdr	Lloh1723, Lloh1724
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
Lloh1725:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1726:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB19_3
; %bb.1:
Lloh1727:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1194@PAGE
Lloh1728:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1194@PAGEOFF]
Lloh1729:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1196@PAGE
Lloh1730:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1196@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1731:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1198@PAGE
Lloh1732:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1198@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh1733:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh1734:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB19_4
; %bb.2:
Lloh1735:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.744@PAGE
Lloh1736:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.744@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB19_5
LBB19_3:
	mov	x21, #0                         ; =0x0
	b	LBB19_6
LBB19_4:
	mov	x21, #0                         ; =0x0
LBB19_5:
	mov	x0, x20
	bl	_objc_release
LBB19_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2311
	brk	#0xc471
Ltmp2311:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh1725, Lloh1726
	.loh AdrpLdr	Lloh1733, Lloh1734
	.loh AdrpLdr	Lloh1731, Lloh1732
	.loh AdrpLdr	Lloh1729, Lloh1730
	.loh AdrpAdrp	Lloh1727, Lloh1729
	.loh AdrpLdr	Lloh1727, Lloh1728
	.loh AdrpLdr	Lloh1735, Lloh1736
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_button_show
lCPI20_0:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI20_1:
	.quad	0x3fe0a3d70a3d70a4              ; double 0.52000000000000002
lCPI20_2:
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
	cbz	w0, LBB20_54
; %bb.1:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	tbz	w8, #0, LBB20_65
; %bb.2:
	adrp	x22, _gButtonView@PAGE
	ldr	x8, [x22, _gButtonView@PAGEOFF]
Lloh1737:
	adrp	x9, _gButtonLabel@PAGE
Lloh1738:
	ldr	x9, [x9, _gButtonLabel@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	ccmp	x9, #0, #4, ne
	b.ne	LBB20_72
; %bb.3:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh1739:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh1740:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh1741:
	ldr	w9, [x9]
Lloh1742:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh1743:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh1744:
	ldr	w10, [x10]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	b.eq	LBB20_86
; %bb.4:
Ltmp1652:
	bl	_tsp_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1653:
; %bb.5:
	mov	x23, x0
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.1205@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.1209@PAGE
	cbz	x0, LBB20_9
; %bb.6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1205@PAGEOFF]
Ltmp1655:
	bl	_objc_alloc
Ltmp1656:
; %bb.7:
Lloh1745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1207@PAGE
Lloh1746:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1207@PAGEOFF]
Ltmp1657:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1658:
; %bb.8:
	mov	x20, x0
	cbnz	x0, LBB20_14
LBB20_9:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1205@PAGEOFF]
Ltmp1660:
	bl	_objc_alloc
Ltmp1661:
; %bb.10:
	mov	x20, x0
Lloh1747:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1108@PAGE
Lloh1748:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1108@PAGEOFF]
Lloh1749:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1110@PAGE
Lloh1750:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1110@PAGEOFF]
Ltmp1662:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1663:
; %bb.11:
	mov	x21, x0
Lloh1751:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1112@PAGE
Lloh1752:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1112@PAGEOFF]
Ltmp1664:
	bl	_objc_msgSend
Ltmp1665:
; %bb.12:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.1209@PAGEOFF]
Ltmp1666:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1667:
; %bb.13:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB20_85
LBB20_14:
	str	x23, [sp, #40]                  ; 8-byte Folded Spill
Lloh1753:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGE
Lloh1754:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGEOFF]
Lloh1755:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1214@PAGE
Lloh1756:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.1214@PAGEOFF]
Ltmp1669:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1670:
; %bb.15:
	mov	x21, x0
Lloh1757:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGE
Lloh1758:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGEOFF]
Ltmp1671:
	mov	x0, x20
	mov	x1, x26
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1672:
; %bb.16:
	mov	x0, x21
	bl	_objc_release
Lloh1759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1216@PAGE
Lloh1760:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.1216@PAGEOFF]
Ltmp1673:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1674:
; %bb.17:
Lloh1761:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1762:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1763:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d8, d0, d1
Lloh1764:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1218@PAGE
Lloh1765:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1218@PAGEOFF]
Ltmp1675:
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp1676:
; %bb.18:
Lloh1766:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.981@PAGE
Lloh1767:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.981@PAGEOFF]
Ltmp1677:
	mov	x0, x20
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1678:
; %bb.19:
Lloh1768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.983@PAGE
Lloh1769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.983@PAGEOFF]
Ltmp1679:
	mov	x0, x20
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1680:
; %bb.20:
Lloh1770:
	adrp	x8, _gCfg@PAGE
Lloh1771:
	ldr	d9, [x8, _gCfg@PAGEOFF]
Lloh1772:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1219@PAGE
Lloh1773:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1219@PAGEOFF]
Ltmp1682:
	bl	_objc_alloc
Ltmp1683:
; %bb.21:
	ldr	x24, [x24, _OBJC_SELECTOR_REFERENCES_.1209@PAGEOFF]
Ltmp1684:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x24
	mov.16b	v2, v9
	mov.16b	v3, v9
	bl	_objc_msgSend
Ltmp1685:
; %bb.22:
	mov	x21, x0
	cbz	x0, LBB20_69
; %bb.23:
Lloh1774:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGE
Lloh1775:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGEOFF]
Lloh1776:
	adrp	x8, _gCfg@PAGE+8
Lloh1777:
	ldr	d3, [x8, _gCfg@PAGEOFF+8]
Lloh1778:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1081@PAGE
Lloh1779:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1081@PAGEOFF]
Ltmp1686:
Lloh1780:
	adrp	x8, lCPI20_0@PAGE
Lloh1781:
	ldr	d0, [x8, lCPI20_0@PAGEOFF]
Lloh1782:
	adrp	x8, lCPI20_1@PAGE
Lloh1783:
	ldr	d1, [x8, lCPI20_1@PAGEOFF]
	fmov	d2, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1687:
; %bb.24:
Ltmp1688:
	mov	x28, x0
	mov	x0, x21
	mov	x1, x26
	mov	x2, x28
	bl	_objc_msgSend
Ltmp1689:
; %bb.25:
	mov	x0, x28
	bl	_objc_release
Ltmp1690:
	mov	x0, x21
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1691:
; %bb.26:
Ltmp1692:
	mov	x0, x21
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1693:
; %bb.27:
Lloh1784:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1224@PAGE
Lloh1785:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1224@PAGEOFF]
Ltmp1694:
	mov	x0, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1695:
; %bb.28:
Lloh1786:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1165@PAGE
Lloh1787:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.1165@PAGEOFF]
Ltmp1696:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1697:
; %bb.29:
	mov	x28, x0
Lloh1788:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1226@PAGE
Lloh1789:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1226@PAGEOFF]
Ltmp1698:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1699:
; %bb.30:
	mov	x0, x28
	bl	_objc_release
	adrp	x28, _gCfg@PAGE+80
	ldr	w0, [x28, _gCfg@PAGEOFF+80]
Ltmp1700:
	mov.16b	v0, v9
	bl	_tsp_corner_radius
Ltmp1701:
; %bb.31:
Ltmp1702:
	mov.16b	v10, v0
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1703:
; %bb.32:
	mov	x27, x0
Lloh1790:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1167@PAGE
Lloh1791:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1167@PAGEOFF]
Ltmp1704:
	mov.16b	v0, v10
	bl	_objc_msgSend
Ltmp1705:
; %bb.33:
	mov	x0, x27
	bl	_objc_release
Lloh1792:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1227@PAGE
Lloh1793:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1227@PAGEOFF]
Ltmp1707:
	bl	_objc_alloc
Ltmp1708:
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
; %bb.34:
	fmov	d0, #-12.00000000
	fadd	d2, d9, d0
Ltmp1709:
	fmov	d0, #6.00000000
	fmov	d1, #6.00000000
	mov	x1, x24
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp1710:
; %bb.35:
	mov	x24, x0
Lloh1794:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGE
Lloh1795:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGEOFF]
Ltmp1711:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1712:
; %bb.36:
Ltmp1713:
	mov	x25, x0
	mov	x0, x24
	mov	x1, x26
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1714:
; %bb.37:
	mov	x0, x25
	bl	_objc_release
Lloh1796:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGE
Lloh1797:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGEOFF]
Ltmp1715:
Lloh1798:
	adrp	x2, l__unnamed_cfstring_.1066@PAGE
Lloh1799:
	add	x2, x2, l__unnamed_cfstring_.1066@PAGEOFF
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1716:
; %bb.38:
Lloh1800:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGE
Lloh1801:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGEOFF]
Lloh1802:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1229@PAGE
Lloh1803:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1229@PAGEOFF]
Ltmp1717:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1718:
; %bb.39:
	mov	x25, x0
Lloh1804:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1231@PAGE
Lloh1805:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1231@PAGEOFF]
Ltmp1719:
	mov	x0, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1720:
; %bb.40:
	mov	x0, x25
	bl	_objc_release
Lloh1806:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1086@PAGE
Lloh1807:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1086@PAGEOFF]
Lloh1808:
	adrp	x8, lCPI20_2@PAGE
Lloh1809:
	ldr	d0, [x8, lCPI20_2@PAGEOFF]
	fmul	d0, d9, d0
	fmov	d1, #26.00000000
	fminnm	d0, d0, d1
	fmov	d1, #11.00000000
	fmaxnm	d0, d0, d1
Lloh1810:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1088@PAGE
Lloh1811:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1088@PAGEOFF]
Ltmp1721:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1722:
; %bb.41:
	mov	x25, x0
Lloh1812:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1090@PAGE
Lloh1813:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1090@PAGEOFF]
Ltmp1723:
	mov	x0, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1724:
; %bb.42:
	mov	x0, x25
	bl	_objc_release
Lloh1814:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1233@PAGE
Lloh1815:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1233@PAGEOFF]
Ltmp1725:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1726:
; %bb.43:
Lloh1816:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1235@PAGE
Lloh1817:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1235@PAGEOFF]
Ltmp1727:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1728:
; %bb.44:
Lloh1818:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1237@PAGE
Lloh1819:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1237@PAGEOFF]
Ltmp1729:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1730:
; %bb.45:
Lloh1820:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1239@PAGE
Lloh1821:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1239@PAGEOFF]
Ltmp1731:
	fmov	d0, #0.50000000
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1732:
; %bb.46:
Ltmp1733:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1734:
; %bb.47:
Lloh1822:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1241@PAGE
Lloh1823:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1241@PAGEOFF]
Ltmp1735:
	mov	x0, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp1736:
; %bb.48:
Lloh1824:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1243@PAGE
Lloh1825:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.1243@PAGEOFF]
Ltmp1737:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1738:
; %bb.49:
Ltmp1739:
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1740:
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
Lloh1826:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh1827:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh1828:
	ldr	x8, [x8]
	adrp	x9, _gButtonWindowSBpid@PAGE
	str	x8, [x9, _gButtonWindowSBpid@PAGEOFF]
Lloh1829:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh1830:
	adrp	x8, _gWindowMode@PAGE
	str	wzr, [x8, _gWindowMode@PAGEOFF]
Lloh1831:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
	bl	_tsp_remote_reset_state
Ltmp1741:
	bl	_tsp_remote_capture
Ltmp1742:
; %bb.51:
Ltmp1743:
	mov	x0, x20
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
Ltmp1744:
LBB20_52:
	ldr	w0, [x28, _gCfg@PAGEOFF+80]
Ltmp1746:
	bl	_tsp_shape_name
Ltmp1747:
; %bb.53:
Ltmp1748:
	str	x0, [sp, #16]
	stp	d8, d9, [sp]
Lloh1832:
	adrp	x0, l__unnamed_cfstring_.1246@PAGE
Lloh1833:
	add	x0, x0, l__unnamed_cfstring_.1246@PAGEOFF
	bl	_rl_log
Ltmp1749:
	b	LBB20_71
LBB20_54:
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
Lloh1834:
	adrp	x8, _gButtonView@PAGE
Lloh1835:
	ldr	x8, [x8, _gButtonView@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
Lloh1836:
	adrp	x20, _gPassThrough@PAGE
Lloh1837:
	add	x20, x20, _gPassThrough@PAGEOFF
	b.eq	LBB20_61
; %bb.55:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	tbnz	w8, #0, LBB20_59
; %bb.56:
	adrp	x8, _gWindowInteractionDisabled@PAGE
	ldrb	w8, [x8, _gWindowInteractionDisabled@PAGEOFF]
	tbnz	w8, #0, LBB20_59
; %bb.57:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	ldrb	w8, [x8, _gPassThroughWindowHidden@PAGEOFF]
	tbnz	w8, #0, LBB20_59
; %bb.58:
	ldar	w8, [x20]
	cbz	w8, LBB20_60
LBB20_59:
Lloh1838:
	adrp	x1, l__unnamed_cfstring_.1204@PAGE
Lloh1839:
	add	x1, x1, l__unnamed_cfstring_.1204@PAGEOFF
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
LBB20_60:
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
LBB20_61:
	cbz	x0, LBB20_63
; %bb.62:
Lloh1840:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.983@PAGE
Lloh1841:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.983@PAGEOFF]
Ltmp1646:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1647:
LBB20_63:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
	bl	_tsp_idle_timer_stop
	stlr	wzr, [x20]
LBB20_64:
	mov	w0, #1                          ; =0x1
	b	LBB20_87
LBB20_65:
	cbz	x0, LBB20_68
; %bb.66:
Lloh1842:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.983@PAGE
Lloh1843:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.983@PAGEOFF]
Ltmp1649:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1650:
LBB20_67:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
LBB20_68:
	bl	_tsp_idle_timer_stop
	b	LBB20_86
LBB20_69:
Ltmp1751:
	mov	x0, x20
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1752:
LBB20_70:
	adrp	x8, _gLastError@PAGE
	ldr	x24, [x8, _gLastError@PAGEOFF]
Lloh1844:
	adrp	x9, l__unnamed_cfstring_.1222@PAGE
Lloh1845:
	add	x9, x9, l__unnamed_cfstring_.1222@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
LBB20_71:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	cbz	x21, LBB20_86
LBB20_72:
	bl	_tsp_refresh_geometry
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w8, [x8, _gHaveGeometry@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB20_86
; %bb.73:
	bl	_tsp_layout_button
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
Lloh1846:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.983@PAGE
Lloh1847:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.983@PAGEOFF]
Ltmp1761:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1762:
; %bb.74:
	adrp	x8, _gButtonShown@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gButtonShown@PAGEOFF]
Ltmp1763:
	bl	_tsp_apply_button_style
Ltmp1764:
; %bb.75:
Ltmp1765:
	bl	_tsp_idle_timer_start
Ltmp1766:
	b	LBB20_64
LBB20_76:
Ltmp1753:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB20_100
; %bb.77:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB20_70
LBB20_78:
Ltmp1745:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB20_100
; %bb.79:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB20_52
LBB20_80:
Ltmp1654:
	b	LBB20_99
LBB20_81:
Ltmp1659:
	mov	x20, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB20_100
; %bb.82:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x20
	b	LBB20_9
LBB20_83:
Ltmp1668:
	mov	x19, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB20_100
; %bb.84:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x19
LBB20_85:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh1848:
	adrp	x9, l__unnamed_cfstring_.1212@PAGE
Lloh1849:
	add	x9, x9, l__unnamed_cfstring_.1212@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
LBB20_86:
	mov	w0, #0                          ; =0x0
LBB20_87:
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
LBB20_88:
Ltmp1651:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB20_107
; %bb.89:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB20_67
LBB20_90:
Ltmp1767:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB20_107
; %bb.91:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1850:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1851:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1852:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1853:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1768:
	str	x19, [sp]
Lloh1854:
	adrp	x2, l__unnamed_cfstring_.1201@PAGE
Lloh1855:
	add	x2, x2, l__unnamed_cfstring_.1201@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1769:
; %bb.92:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
	b	LBB20_104
LBB20_93:
Ltmp1770:
	b	LBB20_106
LBB20_94:
Ltmp1681:
	b	LBB20_99
LBB20_95:
Ltmp1648:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB20_107
; %bb.96:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB20_63
LBB20_97:
Ltmp1706:
	b	LBB20_99
LBB20_98:
Ltmp1750:
LBB20_99:
	mov	x23, x0
LBB20_100:
	cmp	w1, #1
	b.ne	LBB20_107
; %bb.101:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1856:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1857:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1858:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1859:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1754:
	str	x19, [sp]
Lloh1860:
	adrp	x2, l__unnamed_cfstring_.1249@PAGE
Lloh1861:
	add	x2, x2, l__unnamed_cfstring_.1249@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1755:
; %bb.102:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1756:
	str	x19, [sp]
Lloh1862:
	adrp	x0, l__unnamed_cfstring_.1252@PAGE
Lloh1863:
	add	x0, x0, l__unnamed_cfstring_.1252@PAGEOFF
	bl	_rl_log
Ltmp1757:
; %bb.103:
Ltmp1758:
	bl	_tsp_button_retire
Ltmp1759:
LBB20_104:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB20_86
LBB20_105:
Ltmp1760:
LBB20_106:
	mov	x23, x0
	bl	_objc_end_catch
LBB20_107:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1737, Lloh1738
	.loh AdrpLdrGotLdr	Lloh1742, Lloh1743, Lloh1744
	.loh AdrpLdrGotLdr	Lloh1739, Lloh1740, Lloh1741
	.loh AdrpLdr	Lloh1745, Lloh1746
	.loh AdrpLdr	Lloh1749, Lloh1750
	.loh AdrpAdrp	Lloh1747, Lloh1749
	.loh AdrpLdr	Lloh1747, Lloh1748
	.loh AdrpLdr	Lloh1751, Lloh1752
	.loh AdrpLdr	Lloh1755, Lloh1756
	.loh AdrpAdrp	Lloh1753, Lloh1755
	.loh AdrpLdr	Lloh1753, Lloh1754
	.loh AdrpLdr	Lloh1757, Lloh1758
	.loh AdrpLdr	Lloh1759, Lloh1760
	.loh AdrpLdr	Lloh1764, Lloh1765
	.loh AdrpLdrGotLdr	Lloh1761, Lloh1762, Lloh1763
	.loh AdrpLdr	Lloh1766, Lloh1767
	.loh AdrpLdr	Lloh1768, Lloh1769
	.loh AdrpLdr	Lloh1772, Lloh1773
	.loh AdrpAdrp	Lloh1770, Lloh1772
	.loh AdrpLdr	Lloh1770, Lloh1771
	.loh AdrpLdr	Lloh1782, Lloh1783
	.loh AdrpAdrp	Lloh1780, Lloh1782
	.loh AdrpLdr	Lloh1780, Lloh1781
	.loh AdrpAdrp	Lloh1778, Lloh1780
	.loh AdrpLdr	Lloh1778, Lloh1779
	.loh AdrpAdrp	Lloh1776, Lloh1778
	.loh AdrpLdr	Lloh1776, Lloh1777
	.loh AdrpAdrp	Lloh1774, Lloh1776
	.loh AdrpLdr	Lloh1774, Lloh1775
	.loh AdrpLdr	Lloh1784, Lloh1785
	.loh AdrpLdr	Lloh1786, Lloh1787
	.loh AdrpLdr	Lloh1788, Lloh1789
	.loh AdrpLdr	Lloh1790, Lloh1791
	.loh AdrpLdr	Lloh1792, Lloh1793
	.loh AdrpLdr	Lloh1794, Lloh1795
	.loh AdrpAdd	Lloh1798, Lloh1799
	.loh AdrpLdr	Lloh1796, Lloh1797
	.loh AdrpLdr	Lloh1802, Lloh1803
	.loh AdrpAdrp	Lloh1800, Lloh1802
	.loh AdrpLdr	Lloh1800, Lloh1801
	.loh AdrpLdr	Lloh1804, Lloh1805
	.loh AdrpLdr	Lloh1810, Lloh1811
	.loh AdrpAdrp	Lloh1808, Lloh1810
	.loh AdrpLdr	Lloh1808, Lloh1809
	.loh AdrpAdrp	Lloh1806, Lloh1808
	.loh AdrpLdr	Lloh1806, Lloh1807
	.loh AdrpLdr	Lloh1812, Lloh1813
	.loh AdrpLdr	Lloh1814, Lloh1815
	.loh AdrpLdr	Lloh1816, Lloh1817
	.loh AdrpLdr	Lloh1818, Lloh1819
	.loh AdrpLdr	Lloh1820, Lloh1821
	.loh AdrpLdr	Lloh1822, Lloh1823
	.loh AdrpLdr	Lloh1824, Lloh1825
	.loh AdrpAdrp	Lloh1830, Lloh1831
	.loh AdrpAdrp	Lloh1829, Lloh1830
	.loh AdrpLdrGotLdr	Lloh1826, Lloh1827, Lloh1828
	.loh AdrpAdd	Lloh1832, Lloh1833
	.loh AdrpAdd	Lloh1836, Lloh1837
	.loh AdrpLdr	Lloh1834, Lloh1835
	.loh AdrpAdd	Lloh1838, Lloh1839
	.loh AdrpLdr	Lloh1840, Lloh1841
	.loh AdrpLdr	Lloh1842, Lloh1843
	.loh AdrpAdd	Lloh1844, Lloh1845
	.loh AdrpLdr	Lloh1846, Lloh1847
	.loh AdrpAdd	Lloh1848, Lloh1849
	.loh AdrpAdd	Lloh1854, Lloh1855
	.loh AdrpLdr	Lloh1852, Lloh1853
	.loh AdrpAdrp	Lloh1850, Lloh1852
	.loh AdrpLdr	Lloh1850, Lloh1851
	.loh AdrpAdd	Lloh1860, Lloh1861
	.loh AdrpLdr	Lloh1858, Lloh1859
	.loh AdrpAdrp	Lloh1856, Lloh1858
	.loh AdrpLdr	Lloh1856, Lloh1857
	.loh AdrpAdd	Lloh1862, Lloh1863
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
	.uleb128 Ltmp1652-Lfunc_begin13         ; >> Call Site 1 <<
	.uleb128 Ltmp1653-Ltmp1652              ;   Call between Ltmp1652 and Ltmp1653
	.uleb128 Ltmp1654-Lfunc_begin13         ;     jumps to Ltmp1654
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1655-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1658-Ltmp1655              ;   Call between Ltmp1655 and Ltmp1658
	.uleb128 Ltmp1659-Lfunc_begin13         ;     jumps to Ltmp1659
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1660-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1667-Ltmp1660              ;   Call between Ltmp1660 and Ltmp1667
	.uleb128 Ltmp1668-Lfunc_begin13         ;     jumps to Ltmp1668
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1667-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1669-Ltmp1667              ;   Call between Ltmp1667 and Ltmp1669
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1669-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1672-Ltmp1669              ;   Call between Ltmp1669 and Ltmp1672
	.uleb128 Ltmp1681-Lfunc_begin13         ;     jumps to Ltmp1681
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1672-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Ltmp1673-Ltmp1672              ;   Call between Ltmp1672 and Ltmp1673
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1673-Lfunc_begin13         ; >> Call Site 7 <<
	.uleb128 Ltmp1680-Ltmp1673              ;   Call between Ltmp1673 and Ltmp1680
	.uleb128 Ltmp1681-Lfunc_begin13         ;     jumps to Ltmp1681
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1682-Lfunc_begin13         ; >> Call Site 8 <<
	.uleb128 Ltmp1689-Ltmp1682              ;   Call between Ltmp1682 and Ltmp1689
	.uleb128 Ltmp1706-Lfunc_begin13         ;     jumps to Ltmp1706
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1689-Lfunc_begin13         ; >> Call Site 9 <<
	.uleb128 Ltmp1690-Ltmp1689              ;   Call between Ltmp1689 and Ltmp1690
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1690-Lfunc_begin13         ; >> Call Site 10 <<
	.uleb128 Ltmp1699-Ltmp1690              ;   Call between Ltmp1690 and Ltmp1699
	.uleb128 Ltmp1706-Lfunc_begin13         ;     jumps to Ltmp1706
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1699-Lfunc_begin13         ; >> Call Site 11 <<
	.uleb128 Ltmp1700-Ltmp1699              ;   Call between Ltmp1699 and Ltmp1700
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1700-Lfunc_begin13         ; >> Call Site 12 <<
	.uleb128 Ltmp1705-Ltmp1700              ;   Call between Ltmp1700 and Ltmp1705
	.uleb128 Ltmp1706-Lfunc_begin13         ;     jumps to Ltmp1706
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1705-Lfunc_begin13         ; >> Call Site 13 <<
	.uleb128 Ltmp1707-Ltmp1705              ;   Call between Ltmp1705 and Ltmp1707
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1707-Lfunc_begin13         ; >> Call Site 14 <<
	.uleb128 Ltmp1714-Ltmp1707              ;   Call between Ltmp1707 and Ltmp1714
	.uleb128 Ltmp1750-Lfunc_begin13         ;     jumps to Ltmp1750
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1714-Lfunc_begin13         ; >> Call Site 15 <<
	.uleb128 Ltmp1715-Ltmp1714              ;   Call between Ltmp1714 and Ltmp1715
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1715-Lfunc_begin13         ; >> Call Site 16 <<
	.uleb128 Ltmp1720-Ltmp1715              ;   Call between Ltmp1715 and Ltmp1720
	.uleb128 Ltmp1750-Lfunc_begin13         ;     jumps to Ltmp1750
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1720-Lfunc_begin13         ; >> Call Site 17 <<
	.uleb128 Ltmp1721-Ltmp1720              ;   Call between Ltmp1720 and Ltmp1721
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1721-Lfunc_begin13         ; >> Call Site 18 <<
	.uleb128 Ltmp1724-Ltmp1721              ;   Call between Ltmp1721 and Ltmp1724
	.uleb128 Ltmp1750-Lfunc_begin13         ;     jumps to Ltmp1750
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1724-Lfunc_begin13         ; >> Call Site 19 <<
	.uleb128 Ltmp1725-Ltmp1724              ;   Call between Ltmp1724 and Ltmp1725
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1725-Lfunc_begin13         ; >> Call Site 20 <<
	.uleb128 Ltmp1740-Ltmp1725              ;   Call between Ltmp1725 and Ltmp1740
	.uleb128 Ltmp1750-Lfunc_begin13         ;     jumps to Ltmp1750
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1740-Lfunc_begin13         ; >> Call Site 21 <<
	.uleb128 Ltmp1741-Ltmp1740              ;   Call between Ltmp1740 and Ltmp1741
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1741-Lfunc_begin13         ; >> Call Site 22 <<
	.uleb128 Ltmp1742-Ltmp1741              ;   Call between Ltmp1741 and Ltmp1742
	.uleb128 Ltmp1750-Lfunc_begin13         ;     jumps to Ltmp1750
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1743-Lfunc_begin13         ; >> Call Site 23 <<
	.uleb128 Ltmp1744-Ltmp1743              ;   Call between Ltmp1743 and Ltmp1744
	.uleb128 Ltmp1745-Lfunc_begin13         ;     jumps to Ltmp1745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1746-Lfunc_begin13         ; >> Call Site 24 <<
	.uleb128 Ltmp1749-Ltmp1746              ;   Call between Ltmp1746 and Ltmp1749
	.uleb128 Ltmp1750-Lfunc_begin13         ;     jumps to Ltmp1750
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1749-Lfunc_begin13         ; >> Call Site 25 <<
	.uleb128 Ltmp1646-Ltmp1749              ;   Call between Ltmp1749 and Ltmp1646
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1646-Lfunc_begin13         ; >> Call Site 26 <<
	.uleb128 Ltmp1647-Ltmp1646              ;   Call between Ltmp1646 and Ltmp1647
	.uleb128 Ltmp1648-Lfunc_begin13         ;     jumps to Ltmp1648
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1649-Lfunc_begin13         ; >> Call Site 27 <<
	.uleb128 Ltmp1650-Ltmp1649              ;   Call between Ltmp1649 and Ltmp1650
	.uleb128 Ltmp1651-Lfunc_begin13         ;     jumps to Ltmp1651
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1751-Lfunc_begin13         ; >> Call Site 28 <<
	.uleb128 Ltmp1752-Ltmp1751              ;   Call between Ltmp1751 and Ltmp1752
	.uleb128 Ltmp1753-Lfunc_begin13         ;     jumps to Ltmp1753
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1752-Lfunc_begin13         ; >> Call Site 29 <<
	.uleb128 Ltmp1761-Ltmp1752              ;   Call between Ltmp1752 and Ltmp1761
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1761-Lfunc_begin13         ; >> Call Site 30 <<
	.uleb128 Ltmp1766-Ltmp1761              ;   Call between Ltmp1761 and Ltmp1766
	.uleb128 Ltmp1767-Lfunc_begin13         ;     jumps to Ltmp1767
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1766-Lfunc_begin13         ; >> Call Site 31 <<
	.uleb128 Ltmp1768-Ltmp1766              ;   Call between Ltmp1766 and Ltmp1768
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1768-Lfunc_begin13         ; >> Call Site 32 <<
	.uleb128 Ltmp1769-Ltmp1768              ;   Call between Ltmp1768 and Ltmp1769
	.uleb128 Ltmp1770-Lfunc_begin13         ;     jumps to Ltmp1770
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1769-Lfunc_begin13         ; >> Call Site 33 <<
	.uleb128 Ltmp1754-Ltmp1769              ;   Call between Ltmp1769 and Ltmp1754
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1754-Lfunc_begin13         ; >> Call Site 34 <<
	.uleb128 Ltmp1755-Ltmp1754              ;   Call between Ltmp1754 and Ltmp1755
	.uleb128 Ltmp1760-Lfunc_begin13         ;     jumps to Ltmp1760
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1755-Lfunc_begin13         ; >> Call Site 35 <<
	.uleb128 Ltmp1756-Ltmp1755              ;   Call between Ltmp1755 and Ltmp1756
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1756-Lfunc_begin13         ; >> Call Site 36 <<
	.uleb128 Ltmp1759-Ltmp1756              ;   Call between Ltmp1756 and Ltmp1759
	.uleb128 Ltmp1760-Lfunc_begin13         ;     jumps to Ltmp1760
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1759-Lfunc_begin13         ; >> Call Site 37 <<
	.uleb128 Lfunc_end13-Ltmp1759           ;   Call between Ltmp1759 and Lfunc_end13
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
Ltmp2312:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2312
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
	tbz	w8, #0, LBB21_3
; %bb.1:
Lloh1864:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1865:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1866:
	ldr	w8, [x8]
Lloh1867:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1868:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1869:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB21_6
; %bb.2:
Lloh1870:
	adrp	x0, l__unnamed_cfstring_.715@PAGE
Lloh1871:
	add	x0, x0, l__unnamed_cfstring_.715@PAGEOFF
	b	LBB21_4
LBB21_3:
Lloh1872:
	adrp	x0, l__unnamed_cfstring_.709@PAGE
Lloh1873:
	add	x0, x0, l__unnamed_cfstring_.709@PAGEOFF
LBB21_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
LBB21_5:
	mov	x0, x21
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2313
	brk	#0xc471
Ltmp2313:
	b	_objc_autoreleaseReturnValue
LBB21_6:
	mov	x21, x0
Lloh1874:
	adrp	x8, l__unnamed_cfstring_.815@PAGE
Lloh1875:
	add	x8, x8, l__unnamed_cfstring_.815@PAGEOFF
Lloh1876:
	adrp	x9, l__unnamed_cfstring_.812@PAGE
Lloh1877:
	add	x9, x9, l__unnamed_cfstring_.812@PAGEOFF
	cmp	w0, #0
	csel	x19, x9, x8, ne
Ltmp1771:
	mov	x0, x19
	bl	_tsp_abort_session
Ltmp1772:
; %bb.7:
	bl	_tsp_reset_measurements
	adrp	x22, _gEnabledPref@PAGE
	strb	w21, [x22, _gEnabledPref@PAGEOFF]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1878:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1879:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp1773:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1774:
; %bb.8:
Ltmp1775:
	mov	x20, x0
Lloh1880:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1881:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1882:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1883:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1776:
; %bb.9:
	mov	x0, x20
	bl	_objc_release
Ltmp1777:
	bl	_tsp_refresh_geometry
Ltmp1778:
; %bb.10:
	ldrb	w0, [x22, _gEnabledPref@PAGEOFF]
Ltmp1780:
	bl	_tsp_button_show
Ltmp1781:
; %bb.11:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
	str	x19, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh1884:
	adrp	x8, l_.str.820@PAGE
Lloh1885:
	add	x8, x8, l_.str.820@PAGEOFF
Lloh1886:
	adrp	x9, l_.str.819@PAGE
Lloh1887:
	add	x9, x9, l_.str.819@PAGEOFF
	cmp	w21, #0
	csel	x8, x9, x8, ne
	ldrb	w9, [x22, _gEnabledPref@PAGEOFF]
	adrp	x10, _gButtonShown@PAGE
	ldrb	w10, [x10, _gButtonShown@PAGEOFF]
Ltmp1782:
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh1888:
	adrp	x0, l__unnamed_cfstring_.818@PAGE
Lloh1889:
	add	x0, x0, l__unnamed_cfstring_.818@PAGEOFF
	bl	_rl_log
Ltmp1783:
; %bb.12:
Ltmp1785:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1786:
; %bb.13:
	mov	x22, x0
Lloh1890:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh1891:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp1787:
	bl	_objc_msgSend
Ltmp1788:
; %bb.14:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1892:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1893:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1789:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1790:
; %bb.15:
	mov	x23, x0
Lloh1894:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1895:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1791:
Lloh1896:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1897:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1792:
; %bb.16:
	mov	x0, x23
	bl	_objc_release
Ltmp1793:
Lloh1898:
	adrp	x3, l__unnamed_cfstring_.783@PAGE
Lloh1899:
	add	x3, x3, l__unnamed_cfstring_.783@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1794:
; %bb.17:
	tbnz	w20, #0, LBB21_5
; %bb.18:
Lloh1900:
	adrp	x8, _gLastError@PAGE
Lloh1901:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1902:
	adrp	x9, l__unnamed_cfstring_.823@PAGE
Lloh1903:
	add	x9, x9, l__unnamed_cfstring_.823@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1795:
Lloh1904:
	adrp	x3, l__unnamed_cfstring_.645@PAGE
Lloh1905:
	add	x3, x3, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1796:
	b	LBB21_5
LBB21_19:
Ltmp1784:
	b	LBB21_22
LBB21_20:
Ltmp1779:
	b	LBB21_22
LBB21_21:
Ltmp1797:
LBB21_22:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB21_27
; %bb.23:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1906:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1907:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1908:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1909:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1798:
	str	x19, [sp]
Lloh1910:
	adrp	x2, l__unnamed_cfstring_.826@PAGE
Lloh1911:
	add	x2, x2, l__unnamed_cfstring_.826@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1799:
; %bb.24:
	mov	x20, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x20, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1800:
	mov	x0, x20
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1801:
; %bb.25:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB21_5
LBB21_26:
Ltmp1802:
	mov	x19, x0
	bl	_objc_end_catch
LBB21_27:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1867, Lloh1868, Lloh1869
	.loh AdrpLdrGotLdr	Lloh1864, Lloh1865, Lloh1866
	.loh AdrpAdd	Lloh1870, Lloh1871
	.loh AdrpAdd	Lloh1872, Lloh1873
	.loh AdrpAdd	Lloh1876, Lloh1877
	.loh AdrpAdd	Lloh1874, Lloh1875
	.loh AdrpLdr	Lloh1878, Lloh1879
	.loh AdrpAdd	Lloh1882, Lloh1883
	.loh AdrpAdd	Lloh1880, Lloh1881
	.loh AdrpAdd	Lloh1888, Lloh1889
	.loh AdrpAdd	Lloh1886, Lloh1887
	.loh AdrpAdd	Lloh1884, Lloh1885
	.loh AdrpLdr	Lloh1890, Lloh1891
	.loh AdrpLdr	Lloh1892, Lloh1893
	.loh AdrpAdd	Lloh1896, Lloh1897
	.loh AdrpLdr	Lloh1894, Lloh1895
	.loh AdrpAdd	Lloh1898, Lloh1899
	.loh AdrpAdd	Lloh1904, Lloh1905
	.loh AdrpAdd	Lloh1902, Lloh1903
	.loh AdrpLdr	Lloh1900, Lloh1901
	.loh AdrpAdd	Lloh1910, Lloh1911
	.loh AdrpLdr	Lloh1908, Lloh1909
	.loh AdrpAdrp	Lloh1906, Lloh1908
	.loh AdrpLdr	Lloh1906, Lloh1907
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
	.uleb128 Ltmp1771-Lfunc_begin14         ;   Call between Lfunc_begin14 and Ltmp1771
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1771-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1776-Ltmp1771              ;   Call between Ltmp1771 and Ltmp1776
	.uleb128 Ltmp1779-Lfunc_begin14         ;     jumps to Ltmp1779
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1776-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1777-Ltmp1776              ;   Call between Ltmp1776 and Ltmp1777
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1777-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1778-Ltmp1777              ;   Call between Ltmp1777 and Ltmp1778
	.uleb128 Ltmp1779-Lfunc_begin14         ;     jumps to Ltmp1779
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1780-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1781-Ltmp1780              ;   Call between Ltmp1780 and Ltmp1781
	.uleb128 Ltmp1784-Lfunc_begin14         ;     jumps to Ltmp1784
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1781-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Ltmp1782-Ltmp1781              ;   Call between Ltmp1781 and Ltmp1782
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1782-Lfunc_begin14         ; >> Call Site 7 <<
	.uleb128 Ltmp1783-Ltmp1782              ;   Call between Ltmp1782 and Ltmp1783
	.uleb128 Ltmp1784-Lfunc_begin14         ;     jumps to Ltmp1784
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1785-Lfunc_begin14         ; >> Call Site 8 <<
	.uleb128 Ltmp1788-Ltmp1785              ;   Call between Ltmp1785 and Ltmp1788
	.uleb128 Ltmp1797-Lfunc_begin14         ;     jumps to Ltmp1797
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1788-Lfunc_begin14         ; >> Call Site 9 <<
	.uleb128 Ltmp1789-Ltmp1788              ;   Call between Ltmp1788 and Ltmp1789
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1789-Lfunc_begin14         ; >> Call Site 10 <<
	.uleb128 Ltmp1792-Ltmp1789              ;   Call between Ltmp1789 and Ltmp1792
	.uleb128 Ltmp1797-Lfunc_begin14         ;     jumps to Ltmp1797
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1792-Lfunc_begin14         ; >> Call Site 11 <<
	.uleb128 Ltmp1793-Ltmp1792              ;   Call between Ltmp1792 and Ltmp1793
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1793-Lfunc_begin14         ; >> Call Site 12 <<
	.uleb128 Ltmp1796-Ltmp1793              ;   Call between Ltmp1793 and Ltmp1796
	.uleb128 Ltmp1797-Lfunc_begin14         ;     jumps to Ltmp1797
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1796-Lfunc_begin14         ; >> Call Site 13 <<
	.uleb128 Ltmp1798-Ltmp1796              ;   Call between Ltmp1796 and Ltmp1798
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1798-Lfunc_begin14         ; >> Call Site 14 <<
	.uleb128 Ltmp1799-Ltmp1798              ;   Call between Ltmp1798 and Ltmp1799
	.uleb128 Ltmp1802-Lfunc_begin14         ;     jumps to Ltmp1802
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1799-Lfunc_begin14         ; >> Call Site 15 <<
	.uleb128 Ltmp1800-Ltmp1799              ;   Call between Ltmp1799 and Ltmp1800
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1800-Lfunc_begin14         ; >> Call Site 16 <<
	.uleb128 Ltmp1801-Ltmp1800              ;   Call between Ltmp1800 and Ltmp1801
	.uleb128 Ltmp1802-Lfunc_begin14         ;     jumps to Ltmp1802
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1801-Lfunc_begin14         ; >> Call Site 17 <<
	.uleb128 Lfunc_end14-Ltmp1801           ;   Call between Ltmp1801 and Lfunc_end14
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
Ltmp2314:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2314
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
	tbz	w8, #0, LBB22_3
; %bb.1:
Lloh1912:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1913:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1914:
	ldr	w8, [x8]
Lloh1915:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1916:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1917:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB22_5
; %bb.2:
Lloh1918:
	adrp	x0, l__unnamed_cfstring_.715@PAGE
Lloh1919:
	add	x0, x0, l__unnamed_cfstring_.715@PAGEOFF
	b	LBB22_4
LBB22_3:
Lloh1920:
	adrp	x0, l__unnamed_cfstring_.709@PAGE
Lloh1921:
	add	x0, x0, l__unnamed_cfstring_.709@PAGEOFF
LBB22_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	LBB22_18
LBB22_5:
Ltmp1803:
Lloh1922:
	adrp	x19, l__unnamed_cfstring_.829@PAGE
Lloh1923:
	add	x19, x19, l__unnamed_cfstring_.829@PAGEOFF
	mov	x0, x19
	bl	_tsp_abort_session
Ltmp1804:
; %bb.6:
	bl	_tsp_reset_measurements
Ltmp1805:
	bl	_tsp_refresh_geometry
Ltmp1806:
; %bb.7:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Ltmp1807:
Lloh1924:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1925:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1926:
	adrp	x1, l__unnamed_cfstring_.219@PAGE
Lloh1927:
	add	x1, x1, l__unnamed_cfstring_.219@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1808:
; %bb.8:
Ltmp1809:
Lloh1928:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1929:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1930:
	adrp	x1, l__unnamed_cfstring_.222@PAGE
Lloh1931:
	add	x1, x1, l__unnamed_cfstring_.222@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1810:
; %bb.9:
Lloh1932:
	adrp	x8, _gButtonWin@PAGE
Lloh1933:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB22_11
; %bb.10:
Ltmp1811:
	bl	_tsp_layout_button
Ltmp1812:
	b	LBB22_13
LBB22_11:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB22_13
; %bb.12:
Ltmp1813:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1814:
LBB22_13:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
	str	x19, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh1934:
	adrp	x8, _gButtonUx@PAGE
Lloh1935:
	ldr	d0, [x8, _gButtonUx@PAGEOFF]
Lloh1936:
	adrp	x8, _gButtonUy@PAGE
Lloh1937:
	ldr	d1, [x8, _gButtonUy@PAGEOFF]
Ltmp1815:
	stp	d0, d1, [sp]
Lloh1938:
	adrp	x0, l__unnamed_cfstring_.832@PAGE
Lloh1939:
	add	x0, x0, l__unnamed_cfstring_.832@PAGEOFF
	bl	_rl_log
Ltmp1816:
; %bb.14:
Ltmp1818:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1819:
; %bb.15:
	mov	x20, x0
Lloh1940:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh1941:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp1820:
	bl	_objc_msgSend
Ltmp1821:
; %bb.16:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh1942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1943:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1822:
Lloh1944:
	adrp	x2, l__unnamed_cfstring_.829@PAGE
Lloh1945:
	add	x2, x2, l__unnamed_cfstring_.829@PAGEOFF
Lloh1946:
	adrp	x3, l__unnamed_cfstring_.783@PAGE
Lloh1947:
	add	x3, x3, l__unnamed_cfstring_.783@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1823:
; %bb.17:
Ltmp1824:
Lloh1948:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1949:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1950:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1951:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1825:
LBB22_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2315
	brk	#0xc471
Ltmp2315:
	b	_objc_autoreleaseReturnValue
LBB22_19:
Ltmp1826:
	b	LBB22_21
LBB22_20:
Ltmp1817:
LBB22_21:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB22_26
; %bb.22:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1952:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1953:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1954:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1955:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1827:
	str	x20, [sp]
Lloh1956:
	adrp	x2, l__unnamed_cfstring_.835@PAGE
Lloh1957:
	add	x2, x2, l__unnamed_cfstring_.835@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1828:
; %bb.23:
	mov	x21, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x21, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1829:
	mov	x0, x21
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1830:
; %bb.24:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB22_18
LBB22_25:
Ltmp1831:
	mov	x19, x0
	bl	_objc_end_catch
LBB22_26:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1915, Lloh1916, Lloh1917
	.loh AdrpLdrGotLdr	Lloh1912, Lloh1913, Lloh1914
	.loh AdrpAdd	Lloh1918, Lloh1919
	.loh AdrpAdd	Lloh1920, Lloh1921
	.loh AdrpAdd	Lloh1922, Lloh1923
	.loh AdrpAdd	Lloh1926, Lloh1927
	.loh AdrpAdd	Lloh1924, Lloh1925
	.loh AdrpAdd	Lloh1930, Lloh1931
	.loh AdrpAdd	Lloh1928, Lloh1929
	.loh AdrpLdr	Lloh1932, Lloh1933
	.loh AdrpAdd	Lloh1938, Lloh1939
	.loh AdrpLdr	Lloh1936, Lloh1937
	.loh AdrpAdrp	Lloh1934, Lloh1936
	.loh AdrpLdr	Lloh1934, Lloh1935
	.loh AdrpLdr	Lloh1940, Lloh1941
	.loh AdrpAdd	Lloh1946, Lloh1947
	.loh AdrpAdd	Lloh1944, Lloh1945
	.loh AdrpLdr	Lloh1942, Lloh1943
	.loh AdrpAdd	Lloh1950, Lloh1951
	.loh AdrpLdrGot	Lloh1948, Lloh1949
	.loh AdrpAdd	Lloh1956, Lloh1957
	.loh AdrpLdr	Lloh1954, Lloh1955
	.loh AdrpAdrp	Lloh1952, Lloh1954
	.loh AdrpLdr	Lloh1952, Lloh1953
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
	.uleb128 Ltmp1803-Lfunc_begin15         ;   Call between Lfunc_begin15 and Ltmp1803
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1803-Lfunc_begin15         ; >> Call Site 2 <<
	.uleb128 Ltmp1814-Ltmp1803              ;   Call between Ltmp1803 and Ltmp1814
	.uleb128 Ltmp1817-Lfunc_begin15         ;     jumps to Ltmp1817
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1814-Lfunc_begin15         ; >> Call Site 3 <<
	.uleb128 Ltmp1815-Ltmp1814              ;   Call between Ltmp1814 and Ltmp1815
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1815-Lfunc_begin15         ; >> Call Site 4 <<
	.uleb128 Ltmp1816-Ltmp1815              ;   Call between Ltmp1815 and Ltmp1816
	.uleb128 Ltmp1817-Lfunc_begin15         ;     jumps to Ltmp1817
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1818-Lfunc_begin15         ; >> Call Site 5 <<
	.uleb128 Ltmp1821-Ltmp1818              ;   Call between Ltmp1818 and Ltmp1821
	.uleb128 Ltmp1826-Lfunc_begin15         ;     jumps to Ltmp1826
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1821-Lfunc_begin15         ; >> Call Site 6 <<
	.uleb128 Ltmp1822-Ltmp1821              ;   Call between Ltmp1821 and Ltmp1822
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1822-Lfunc_begin15         ; >> Call Site 7 <<
	.uleb128 Ltmp1825-Ltmp1822              ;   Call between Ltmp1822 and Ltmp1825
	.uleb128 Ltmp1826-Lfunc_begin15         ;     jumps to Ltmp1826
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1825-Lfunc_begin15         ; >> Call Site 8 <<
	.uleb128 Ltmp1827-Ltmp1825              ;   Call between Ltmp1825 and Ltmp1827
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1827-Lfunc_begin15         ; >> Call Site 9 <<
	.uleb128 Ltmp1828-Ltmp1827              ;   Call between Ltmp1827 and Ltmp1828
	.uleb128 Ltmp1831-Lfunc_begin15         ;     jumps to Ltmp1831
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1828-Lfunc_begin15         ; >> Call Site 10 <<
	.uleb128 Ltmp1829-Ltmp1828              ;   Call between Ltmp1828 and Ltmp1829
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1829-Lfunc_begin15         ; >> Call Site 11 <<
	.uleb128 Ltmp1830-Ltmp1829              ;   Call between Ltmp1829 and Ltmp1830
	.uleb128 Ltmp1831-Lfunc_begin15         ;     jumps to Ltmp1831
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1830-Lfunc_begin15         ; >> Call Site 12 <<
	.uleb128 Lfunc_end15-Ltmp1830           ;   Call between Ltmp1830 and Lfunc_end15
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
Ltmp2316:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2316
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tapspam_simulate
lCPI23_0:
	.quad	0x4097700000000000              ; double 1500
lCPI23_1:
	.quad	0x40c3880000000000              ; double 1.0E+4
lCPI23_2:
	.quad	0x408f400000000000              ; double 1000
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
	tbz	w8, #0, LBB23_3
; %bb.1:
Lloh1958:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1959:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1960:
	ldr	w8, [x8]
Lloh1961:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1962:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1963:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB23_7
; %bb.2:
Lloh1964:
	adrp	x0, l__unnamed_cfstring_.715@PAGE
Lloh1965:
	add	x0, x0, l__unnamed_cfstring_.715@PAGEOFF
	b	LBB23_4
LBB23_3:
Lloh1966:
	adrp	x0, l__unnamed_cfstring_.709@PAGE
Lloh1967:
	add	x0, x0, l__unnamed_cfstring_.709@PAGEOFF
LBB23_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB23_5:
	mov	x19, x0
LBB23_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2317
	brk	#0xc471
Ltmp2317:
	b	_objc_autoreleaseReturnValue
LBB23_7:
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
Lloh1968:
	adrp	x8, lCPI23_0@PAGE
Lloh1969:
	ldr	d1, [x8, lCPI23_0@PAGEOFF]
	fcsel	d0, d1, d0, ne
Lloh1970:
	adrp	x8, lCPI23_1@PAGE
Lloh1971:
	ldr	d1, [x8, lCPI23_1@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d2, x8
	fcmp	d0, d2
	fcsel	d8, d2, d1, mi
Ltmp1832:
Lloh1972:
	adrp	x0, l__unnamed_cfstring_.838@PAGE
Lloh1973:
	add	x0, x0, l__unnamed_cfstring_.838@PAGEOFF
	bl	_tsp_abort_session
Ltmp1833:
; %bb.8:
Ltmp1834:
	bl	_tsp_refresh_geometry
Ltmp1835:
; %bb.9:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w9, [x8, _gEnabledPref@PAGEOFF]
	tbnz	w9, #0, LBB23_11
; %bb.10:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gEnabledPref@PAGEOFF]
Ltmp1836:
Lloh1974:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1975:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1976:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1977:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
Lloh1978:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1979:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
	bl	_prefs_set
Ltmp1837:
LBB23_11:
Lloh1980:
	adrp	x8, _gButtonWin@PAGE
Lloh1981:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB23_13
; %bb.12:
Ltmp1838:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1839:
	b	LBB23_15
LBB23_13:
Ltmp1840:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1841:
; %bb.14:
	tbz	w0, #0, LBB23_34
LBB23_15:
Ltmp1844:
	bl	_tsp_layout_button
Ltmp1845:
; %bb.16:
Ltmp1847:
	bl	_CACurrentMediaTime
Ltmp1848:
; %bb.17:
Ltmp1850:
	mov.16b	v9, v0
Lloh1982:
	adrp	x0, _gLock@PAGE
Lloh1983:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1851:
; %bb.18:
Ltmp1852:
Lloh1984:
	adrp	x0, _gShared@PAGE
Lloh1985:
	add	x0, x0, _gShared@PAGEOFF
	bl	_tsp_gate_begin_simulated
Ltmp1853:
; %bb.19:
	cbz	w0, LBB23_32
; %bb.20:
Lloh1986:
	adrp	x8, _gShared@PAGE+56
Lloh1987:
	add	x8, x8, _gShared@PAGEOFF+56
	ldr	w9, [x8, #152]
	add	w19, w9, #1
	str	w19, [x8, #152]
	str	xzr, [x8]
	adrp	x20, _gButtonUx@PAGE
	ldr	d0, [x20, _gButtonUx@PAGEOFF]
	adrp	x21, _gButtonUy@PAGE
	ldr	d1, [x21, _gButtonUy@PAGEOFF]
	stp	d0, d1, [x8, #88]
	stp	d0, d1, [x8, #104]
	stp	xzr, xzr, [x8, #120]
Ltmp1854:
Lloh1988:
	adrp	x0, _gLock@PAGE
Lloh1989:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1855:
; %bb.21:
Lloh1990:
	adrp	x8, _gPassThrough@PAGE
Lloh1991:
	add	x8, x8, _gPassThrough@PAGEOFF
	mov	w9, #1                          ; =0x1
	stlr	w9, [x8]
Lloh1992:
	adrp	x8, lCPI23_2@PAGE
Lloh1993:
	ldr	d0, [x8, lCPI23_2@PAGEOFF]
	fdiv	d0, d8, d0
	fadd	d0, d0, d9
	adrp	x23, _gSimulatedUntil@PAGE
	str	d0, [x23, _gSimulatedUntil@PAGEOFF]
	ldr	d0, [x20, _gButtonUx@PAGEOFF]
	ldr	d1, [x21, _gButtonUy@PAGEOFF]
Ltmp1856:
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	mov.16b	v2, v8
	bl	_tsp_begin_session
Ltmp1857:
; %bb.22:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh1994:
	adrp	x9, l__unnamed_cfstring_.844@PAGE
Lloh1995:
	add	x9, x9, l__unnamed_cfstring_.844@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
	ldr	d0, [x20, _gButtonUx@PAGEOFF]
	ldr	d1, [x21, _gButtonUy@PAGEOFF]
Lloh1996:
	adrp	x8, _gCfg@PAGE
Lloh1997:
	ldr	d2, [x8, _gCfg@PAGEOFF]
Ltmp1858:
	stp	d1, d2, [sp, #16]
	stp	d8, d0, [sp]
Lloh1998:
	adrp	x0, l__unnamed_cfstring_.847@PAGE
Lloh1999:
	add	x0, x0, l__unnamed_cfstring_.847@PAGEOFF
	bl	_rl_log
Ltmp1859:
; %bb.23:
Ltmp1860:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1861:
; %bb.24:
	mov	x20, x0
Lloh2000:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh2001:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp1862:
	bl	_objc_msgSend
Ltmp1863:
; %bb.25:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh2002:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh2003:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1864:
Lloh2004:
	adrp	x2, l__unnamed_cfstring_.844@PAGE
Lloh2005:
	add	x2, x2, l__unnamed_cfstring_.844@PAGEOFF
Lloh2006:
	adrp	x3, l__unnamed_cfstring_.783@PAGE
Lloh2007:
	add	x3, x3, l__unnamed_cfstring_.783@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1865:
; %bb.26:
Ltmp1866:
Lloh2008:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh2009:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh2010:
	adrp	x3, l__unnamed_cfstring_.850@PAGE
Lloh2011:
	add	x3, x3, l__unnamed_cfstring_.850@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1867:
; %bb.27:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2012:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh2013:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1868:
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1869:
; %bb.28:
Ltmp1870:
	mov	x22, x0
Lloh2014:
	adrp	x3, l__unnamed_cfstring_.739@PAGE
Lloh2015:
	add	x3, x3, l__unnamed_cfstring_.739@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1871:
; %bb.29:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x23, _gSimulatedUntil@PAGEOFF]
Ltmp1872:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1873:
; %bb.30:
Ltmp1874:
	mov	x21, x0
Lloh2016:
	adrp	x3, l__unnamed_cfstring_.853@PAGE
Lloh2017:
	add	x3, x3, l__unnamed_cfstring_.853@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1875:
; %bb.31:
	mov	x0, x21
	bl	_objc_release
Ltmp1876:
Lloh2018:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh2019:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh2020:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh2021:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1877:
	b	LBB23_6
LBB23_32:
Ltmp1879:
Lloh2022:
	adrp	x0, _gLock@PAGE
Lloh2023:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1880:
; %bb.33:
Ltmp1881:
Lloh2024:
	adrp	x0, l__unnamed_cfstring_.841@PAGE
Lloh2025:
	add	x0, x0, l__unnamed_cfstring_.841@PAGEOFF
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1882:
	b	LBB23_5
LBB23_34:
Lloh2026:
	adrp	x8, _gLastError@PAGE
Lloh2027:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh2028:
	adrp	x9, l__unnamed_cfstring_.823@PAGE
Lloh2029:
	add	x9, x9, l__unnamed_cfstring_.823@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp1842:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1843:
	b	LBB23_5
LBB23_35:
Ltmp1849:
	b	LBB23_39
LBB23_36:
Ltmp1883:
	b	LBB23_39
LBB23_37:
Ltmp1846:
	b	LBB23_39
LBB23_38:
Ltmp1878:
LBB23_39:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB23_44
; %bb.40:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2030:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2031:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2032:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2033:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1884:
	str	x20, [sp]
Lloh2034:
	adrp	x2, l__unnamed_cfstring_.856@PAGE
Lloh2035:
	add	x2, x2, l__unnamed_cfstring_.856@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1885:
; %bb.41:
	mov	x21, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x21, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1886:
	mov	x0, x21
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1887:
; %bb.42:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB23_6
LBB23_43:
Ltmp1888:
	mov	x19, x0
	bl	_objc_end_catch
LBB23_44:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1961, Lloh1962, Lloh1963
	.loh AdrpLdrGotLdr	Lloh1958, Lloh1959, Lloh1960
	.loh AdrpAdd	Lloh1964, Lloh1965
	.loh AdrpAdd	Lloh1966, Lloh1967
	.loh AdrpAdd	Lloh1972, Lloh1973
	.loh AdrpLdr	Lloh1970, Lloh1971
	.loh AdrpAdrp	Lloh1968, Lloh1970
	.loh AdrpLdr	Lloh1968, Lloh1969
	.loh AdrpLdrGot	Lloh1978, Lloh1979
	.loh AdrpAdd	Lloh1976, Lloh1977
	.loh AdrpAdd	Lloh1974, Lloh1975
	.loh AdrpLdr	Lloh1980, Lloh1981
	.loh AdrpAdd	Lloh1982, Lloh1983
	.loh AdrpAdd	Lloh1984, Lloh1985
	.loh AdrpAdd	Lloh1988, Lloh1989
	.loh AdrpAdd	Lloh1986, Lloh1987
	.loh AdrpLdr	Lloh1992, Lloh1993
	.loh AdrpAdd	Lloh1990, Lloh1991
	.loh AdrpAdd	Lloh1998, Lloh1999
	.loh AdrpLdr	Lloh1996, Lloh1997
	.loh AdrpAdd	Lloh1994, Lloh1995
	.loh AdrpLdr	Lloh2000, Lloh2001
	.loh AdrpAdd	Lloh2006, Lloh2007
	.loh AdrpAdd	Lloh2004, Lloh2005
	.loh AdrpLdr	Lloh2002, Lloh2003
	.loh AdrpAdd	Lloh2010, Lloh2011
	.loh AdrpLdrGot	Lloh2008, Lloh2009
	.loh AdrpLdr	Lloh2012, Lloh2013
	.loh AdrpAdd	Lloh2014, Lloh2015
	.loh AdrpAdd	Lloh2016, Lloh2017
	.loh AdrpAdd	Lloh2020, Lloh2021
	.loh AdrpLdrGot	Lloh2018, Lloh2019
	.loh AdrpAdd	Lloh2022, Lloh2023
	.loh AdrpAdd	Lloh2024, Lloh2025
	.loh AdrpAdd	Lloh2028, Lloh2029
	.loh AdrpLdr	Lloh2026, Lloh2027
	.loh AdrpAdd	Lloh2034, Lloh2035
	.loh AdrpLdr	Lloh2032, Lloh2033
	.loh AdrpAdrp	Lloh2030, Lloh2032
	.loh AdrpLdr	Lloh2030, Lloh2031
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table23:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp1832-Lfunc_begin16         ;   Call between Lfunc_begin16 and Ltmp1832
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1832-Lfunc_begin16         ; >> Call Site 2 <<
	.uleb128 Ltmp1845-Ltmp1832              ;   Call between Ltmp1832 and Ltmp1845
	.uleb128 Ltmp1846-Lfunc_begin16         ;     jumps to Ltmp1846
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1847-Lfunc_begin16         ; >> Call Site 3 <<
	.uleb128 Ltmp1848-Ltmp1847              ;   Call between Ltmp1847 and Ltmp1848
	.uleb128 Ltmp1849-Lfunc_begin16         ;     jumps to Ltmp1849
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1850-Lfunc_begin16         ; >> Call Site 4 <<
	.uleb128 Ltmp1857-Ltmp1850              ;   Call between Ltmp1850 and Ltmp1857
	.uleb128 Ltmp1883-Lfunc_begin16         ;     jumps to Ltmp1883
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1857-Lfunc_begin16         ; >> Call Site 5 <<
	.uleb128 Ltmp1858-Ltmp1857              ;   Call between Ltmp1857 and Ltmp1858
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1858-Lfunc_begin16         ; >> Call Site 6 <<
	.uleb128 Ltmp1859-Ltmp1858              ;   Call between Ltmp1858 and Ltmp1859
	.uleb128 Ltmp1883-Lfunc_begin16         ;     jumps to Ltmp1883
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1860-Lfunc_begin16         ; >> Call Site 7 <<
	.uleb128 Ltmp1863-Ltmp1860              ;   Call between Ltmp1860 and Ltmp1863
	.uleb128 Ltmp1878-Lfunc_begin16         ;     jumps to Ltmp1878
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1863-Lfunc_begin16         ; >> Call Site 8 <<
	.uleb128 Ltmp1864-Ltmp1863              ;   Call between Ltmp1863 and Ltmp1864
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1864-Lfunc_begin16         ; >> Call Site 9 <<
	.uleb128 Ltmp1871-Ltmp1864              ;   Call between Ltmp1864 and Ltmp1871
	.uleb128 Ltmp1878-Lfunc_begin16         ;     jumps to Ltmp1878
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1871-Lfunc_begin16         ; >> Call Site 10 <<
	.uleb128 Ltmp1872-Ltmp1871              ;   Call between Ltmp1871 and Ltmp1872
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1872-Lfunc_begin16         ; >> Call Site 11 <<
	.uleb128 Ltmp1875-Ltmp1872              ;   Call between Ltmp1872 and Ltmp1875
	.uleb128 Ltmp1878-Lfunc_begin16         ;     jumps to Ltmp1878
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1875-Lfunc_begin16         ; >> Call Site 12 <<
	.uleb128 Ltmp1876-Ltmp1875              ;   Call between Ltmp1875 and Ltmp1876
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1876-Lfunc_begin16         ; >> Call Site 13 <<
	.uleb128 Ltmp1877-Ltmp1876              ;   Call between Ltmp1876 and Ltmp1877
	.uleb128 Ltmp1878-Lfunc_begin16         ;     jumps to Ltmp1878
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1879-Lfunc_begin16         ; >> Call Site 14 <<
	.uleb128 Ltmp1882-Ltmp1879              ;   Call between Ltmp1879 and Ltmp1882
	.uleb128 Ltmp1883-Lfunc_begin16         ;     jumps to Ltmp1883
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1842-Lfunc_begin16         ; >> Call Site 15 <<
	.uleb128 Ltmp1843-Ltmp1842              ;   Call between Ltmp1842 and Ltmp1843
	.uleb128 Ltmp1846-Lfunc_begin16         ;     jumps to Ltmp1846
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1843-Lfunc_begin16         ; >> Call Site 16 <<
	.uleb128 Ltmp1884-Ltmp1843              ;   Call between Ltmp1843 and Ltmp1884
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1884-Lfunc_begin16         ; >> Call Site 17 <<
	.uleb128 Ltmp1885-Ltmp1884              ;   Call between Ltmp1884 and Ltmp1885
	.uleb128 Ltmp1888-Lfunc_begin16         ;     jumps to Ltmp1888
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1885-Lfunc_begin16         ; >> Call Site 18 <<
	.uleb128 Ltmp1886-Ltmp1885              ;   Call between Ltmp1885 and Ltmp1886
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1886-Lfunc_begin16         ; >> Call Site 19 <<
	.uleb128 Ltmp1887-Ltmp1886              ;   Call between Ltmp1886 and Ltmp1887
	.uleb128 Ltmp1888-Lfunc_begin16         ;     jumps to Ltmp1888
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1887-Lfunc_begin16         ; >> Call Site 20 <<
	.uleb128 Lfunc_end16-Ltmp1887           ;   Call between Ltmp1887 and Lfunc_end16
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
Ltmp2318:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2318
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_begin_session
lCPI24_0:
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
	b.ne	LBB24_3
; %bb.1:
Lloh2036:
	adrp	x25, _g_rl_ready@GOTPAGE
Lloh2037:
	ldr	x25, [x25, _g_rl_ready@GOTPAGEOFF]
	ldr	w8, [x25]
Lloh2038:
	adrp	x24, _g_inj_ready@GOTPAGE
Lloh2039:
	ldr	x24, [x24, _g_inj_ready@GOTPAGEOFF]
	ldr	w9, [x24]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB24_4
; %bb.2:
Lloh2040:
	adrp	x8, _gPassThrough@PAGE
Lloh2041:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
LBB24_3:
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
LBB24_4:
	mov.16b	v10, v2
	mov	x20, x1
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x19, x0
Lloh2042:
	adrp	x0, _gLock@PAGE
Lloh2043:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2044:
	adrp	x21, _gShared@PAGE
Lloh2045:
	add	x21, x21, _gShared@PAGEOFF
	ldr	w8, [x21, #208]
	ldr	w9, [x21]
	cmp	w8, w19
	ccmp	w9, #0, #4, eq
	b.ne	LBB24_6
; %bb.5:
Lloh2046:
	adrp	x0, _gLock@PAGE
Lloh2047:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB24_21
LBB24_6:
Lloh2048:
	adrp	x8, _gShared@PAGE+4
Lloh2049:
	ldr	w8, [x8, _gShared@PAGEOFF+4]
	cmp	w8, #0
	cset	w8, eq
	eor	w22, w20, w8
Lloh2050:
	adrp	x0, _gLock@PAGE
Lloh2051:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	tbz	w22, #0, LBB24_21
; %bb.7:
	adrp	x21, _gPendingDown@PAGE
	ldrb	w8, [x21, _gPendingDown@PAGEOFF]
	tbnz	w8, #0, LBB24_9
; %bb.8:
Lloh2052:
	adrp	x0, _gMachine@PAGE
Lloh2053:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	cbz	w0, LBB24_10
LBB24_9:
Lloh2054:
	adrp	x0, l__unnamed_cfstring_.1258@PAGE
Lloh2055:
	add	x0, x0, l__unnamed_cfstring_.1258@PAGEOFF
	bl	_tsp_release_pending
LBB24_10:
	bl	_tsp_drop_stale_button
	adrp	x22, _gButtonWin@PAGE
	ldr	x8, [x22, _gButtonWin@PAGEOFF]
	cbnz	x8, LBB24_13
; %bb.11:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	tbz	w8, #0, LBB24_13
; %bb.12:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
	tbz	w0, #0, LBB24_32
LBB24_13:
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w8, [x8, _gHaveGeometry@PAGEOFF]
	tbnz	w8, #0, LBB24_15
; %bb.14:
	bl	_tsp_refresh_geometry
LBB24_15:
	ldr	x8, [x22, _gButtonWin@PAGEOFF]
	cbz	x8, LBB24_17
; %bb.16:
	bl	_tsp_layout_button
LBB24_17:
Lloh2056:
	adrp	x22, _gMachine@PAGE
Lloh2057:
	add	x22, x22, _gMachine@PAGEOFF
	bl	_CACurrentMediaTime
	mov.16b	v11, v0
	adrp	x8, _gSimulated@PAGE
	strb	w20, [x8, _gSimulated@PAGEOFF]
	movi.2d	v0, #0000000000000000
	cbz	w20, LBB24_19
; %bb.18:
Lloh2058:
	adrp	x8, lCPI24_0@PAGE
Lloh2059:
	ldr	d0, [x8, lCPI24_0@PAGEOFF]
	fdiv	d0, d10, d0
	fadd	d0, d0, d11
LBB24_19:
Lloh2060:
	adrp	x8, _gSimulatedUntil@PAGE
	str	d0, [x8, _gSimulatedUntil@PAGEOFF]
Lloh2061:
	adrp	x8, _gSessionActive@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSessionActive@PAGEOFF]
Lloh2062:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
Lloh2063:
	adrp	x8, _gConsecutiveFailures@PAGE
	str	wzr, [x8, _gConsecutiveFailures@PAGEOFF]
	strb	wzr, [x21, _gPendingDown@PAGEOFF]
Lloh2064:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh2065:
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x22, #120]
	adrp	x9, _gSessionStartDowns@PAGE
	str	x8, [x9, _gSessionStartDowns@PAGEOFF]
	bl	_tsp_reset_measurements
	adrp	x26, _gButtonUx@PAGE
	ldr	d0, [x26, _gButtonUx@PAGEOFF]
	adrp	x27, _gButtonUy@PAGE
	ldr	d1, [x27, _gButtonUy@PAGEOFF]
	cmp	w20, #0
	fcsel	d8, d1, d8, ne
	fcsel	d9, d0, d9, ne
Lloh2066:
	adrp	x21, _gCfg@PAGE
Lloh2067:
	add	x21, x21, _gCfg@PAGEOFF
	mov	x0, x22
	mov.16b	v0, v11
	mov.16b	v1, v9
	mov.16b	v2, v8
	mov	x1, x21
	bl	_tsp_machine_begin
Lloh2068:
	adrp	x8, _gSessions@PAGE
	ldr	x9, [x8, _gSessions@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gSessions@PAGEOFF]
Lloh2069:
	adrp	x8, _gLastStartAt@PAGE
	str	d11, [x8, _gLastStartAt@PAGEOFF]
Lloh2070:
	adrp	x8, _gLastStopReason@PAGE
	ldr	x0, [x8, _gLastStopReason@PAGEOFF]
	str	xzr, [x8, _gLastStopReason@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh2071:
	adrp	x9, l__unnamed_cfstring_.1264@PAGE
Lloh2072:
	add	x9, x9, l__unnamed_cfstring_.1264@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh2073:
	adrp	x0, _gLock@PAGE
Lloh2074:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gShared@PAGE+60
	str	wzr, [x8, _gShared@PAGEOFF+60]
	cbz	w20, LBB24_25
; %bb.20:
	ldr	d0, [x26, _gButtonUx@PAGEOFF]
Lloh2075:
	adrp	x8, _gShared@PAGE+144
Lloh2076:
	add	x8, x8, _gShared@PAGEOFF+144
	ldr	d1, [x27, _gButtonUy@PAGEOFF]
	stp	d0, d1, [x8]
	stp	d0, d1, [x8, #16]
	stp	xzr, xzr, [x8, #32]
Lloh2077:
	adrp	x22, l__unnamed_cfstring_.844@PAGE
Lloh2078:
	add	x22, x22, l__unnamed_cfstring_.844@PAGEOFF
	b	LBB24_26
LBB24_21:
Lloh2079:
	adrp	x0, _gLock@PAGE
Lloh2080:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2081:
	adrp	x8, _gShared@PAGE+208
Lloh2082:
	ldr	w8, [x8, _gShared@PAGEOFF+208]
	cmp	w8, w19
	b.ne	LBB24_23
; %bb.22:
	mov	x0, x21
	bl	_tsp_gate_force_end
	str	xzr, [x21, #56]
LBB24_23:
Lloh2083:
	adrp	x0, _gLock@PAGE
Lloh2084:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh2085:
	adrp	x1, l__unnamed_cfstring_.1255@PAGE
Lloh2086:
	add	x1, x1, l__unnamed_cfstring_.1255@PAGEOFF
LBB24_24:
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #192]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #176]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #160]            ; 16-byte Folded Reload
	add	sp, sp, #288
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2319
	brk	#0xc471
Ltmp2319:
	b	_tsp_sync_pass_through
LBB24_25:
Lloh2087:
	adrp	x22, l__unnamed_cfstring_.1267@PAGE
Lloh2088:
	add	x22, x22, l__unnamed_cfstring_.1267@PAGEOFF
LBB24_26:
Lloh2089:
	adrp	x0, _gLock@PAGE
Lloh2090:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	mov	w0, #1                          ; =0x1
	mov	x1, x22
	bl	_tsp_sync_pass_through
	bl	_tsp_apply_button_style
	adrp	x28, _gFastTimer@PAGE
	ldr	x8, [x28, _gFastTimer@PAGEOFF]
	cbnz	x8, LBB24_35
; %bb.27:
	ldrb	w8, [x23, _gInstalled@PAGEOFF]
	cbz	w8, LBB24_35
; %bb.28:
	ldr	w8, [x25]
	cbz	w8, LBB24_35
; %bb.29:
	ldr	w8, [x24]
	cbz	w8, LBB24_35
; %bb.30:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh2091:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh2092:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	bl	_dispatch_source_create
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x22, LBB24_33
; %bb.31:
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
Lloh2093:
	adrp	x0, ___block_literal_global.1275@PAGE
Lloh2094:
	add	x0, x0, ___block_literal_global.1275@PAGEOFF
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
	b	LBB24_34
LBB24_32:
Lloh2095:
	adrp	x1, l__unnamed_cfstring_.1261@PAGE
Lloh2096:
	add	x1, x1, l__unnamed_cfstring_.1261@PAGEOFF
	b	LBB24_24
LBB24_33:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh2097:
	adrp	x9, l__unnamed_cfstring_.1273@PAGE
Lloh2098:
	add	x9, x9, l__unnamed_cfstring_.1273@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB24_34:
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB24_35:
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
Lloh2099:
	adrp	x0, l__unnamed_cfstring_.1270@PAGE
Lloh2100:
	add	x0, x0, l__unnamed_cfstring_.1270@PAGEOFF
	stp	x19, x20, [sp]
	bl	_rl_log
	b	LBB24_3
	.loh AdrpLdrGot	Lloh2038, Lloh2039
	.loh AdrpLdrGot	Lloh2036, Lloh2037
	.loh AdrpAdd	Lloh2040, Lloh2041
	.loh AdrpAdd	Lloh2044, Lloh2045
	.loh AdrpAdd	Lloh2042, Lloh2043
	.loh AdrpAdd	Lloh2046, Lloh2047
	.loh AdrpAdd	Lloh2050, Lloh2051
	.loh AdrpLdr	Lloh2048, Lloh2049
	.loh AdrpAdd	Lloh2052, Lloh2053
	.loh AdrpAdd	Lloh2054, Lloh2055
	.loh AdrpAdd	Lloh2056, Lloh2057
	.loh AdrpLdr	Lloh2058, Lloh2059
	.loh AdrpAdd	Lloh2073, Lloh2074
	.loh AdrpAdd	Lloh2071, Lloh2072
	.loh AdrpAdrp	Lloh2069, Lloh2070
	.loh AdrpAdrp	Lloh2068, Lloh2069
	.loh AdrpAdd	Lloh2066, Lloh2067
	.loh AdrpAdrp	Lloh2064, Lloh2065
	.loh AdrpAdrp	Lloh2063, Lloh2064
	.loh AdrpAdrp	Lloh2062, Lloh2063
	.loh AdrpAdrp	Lloh2061, Lloh2062
	.loh AdrpAdrp	Lloh2060, Lloh2061
	.loh AdrpAdd	Lloh2077, Lloh2078
	.loh AdrpAdd	Lloh2075, Lloh2076
	.loh AdrpLdr	Lloh2081, Lloh2082
	.loh AdrpAdd	Lloh2079, Lloh2080
	.loh AdrpAdd	Lloh2085, Lloh2086
	.loh AdrpAdd	Lloh2083, Lloh2084
	.loh AdrpAdd	Lloh2087, Lloh2088
	.loh AdrpAdd	Lloh2089, Lloh2090
	.loh AdrpLdrGot	Lloh2091, Lloh2092
	.loh AdrpAdd	Lloh2093, Lloh2094
	.loh AdrpAdd	Lloh2095, Lloh2096
	.loh AdrpAdd	Lloh2097, Lloh2098
	.loh AdrpAdd	Lloh2099, Lloh2100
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
	tbz	w8, #0, LBB25_3
; %bb.1:
Lloh2101:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2102:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2103:
	ldr	w8, [x8]
Lloh2104:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2105:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2106:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB25_5
; %bb.2:
Lloh2107:
	adrp	x0, l__unnamed_cfstring_.715@PAGE
Lloh2108:
	add	x0, x0, l__unnamed_cfstring_.715@PAGEOFF
	b	LBB25_4
LBB25_3:
Lloh2109:
	adrp	x0, l__unnamed_cfstring_.709@PAGE
Lloh2110:
	add	x0, x0, l__unnamed_cfstring_.709@PAGEOFF
LBB25_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	LBB25_30
LBB25_5:
	adrp	x8, _gSessionActive@PAGE
	ldrb	w8, [x8, _gSessionActive@PAGEOFF]
	mov	w20, #1                         ; =0x1
	tbnz	w8, #0, LBB25_10
; %bb.6:
	adrp	x8, _gSimulated@PAGE
	ldrb	w8, [x8, _gSimulated@PAGEOFF]
	tbnz	w8, #0, LBB25_10
; %bb.7:
	adrp	x8, _gPendingDown@PAGE
	ldrb	w8, [x8, _gPendingDown@PAGEOFF]
	tbnz	w8, #0, LBB25_10
; %bb.8:
Ltmp1889:
Lloh2111:
	adrp	x0, _gMachine@PAGE
Lloh2112:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
Ltmp1890:
; %bb.9:
	cmp	w0, #0
	cset	w20, ne
LBB25_10:
Ltmp1891:
Lloh2113:
	adrp	x0, l__unnamed_cfstring_.859@PAGE
Lloh2114:
	add	x0, x0, l__unnamed_cfstring_.859@PAGEOFF
	bl	_tsp_abort_session
Ltmp1892:
; %bb.11:
Ltmp1894:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1895:
; %bb.12:
	mov	x19, x0
Lloh2115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2116:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1897:
Lloh2117:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2118:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1898:
; %bb.13:
	mov	x22, x0
Lloh2119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2120:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1899:
	bl	_objc_msgSend
Ltmp1900:
; %bb.14:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh2121:
	adrp	x9, l__unnamed_cfstring_.862@PAGE
Lloh2122:
	add	x9, x9, l__unnamed_cfstring_.862@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Ltmp1901:
Lloh2123:
	adrp	x2, l__unnamed_cfstring_.868@PAGE
Lloh2124:
	add	x2, x2, l__unnamed_cfstring_.868@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1902:
; %bb.15:
	mov	x22, x0
Lloh2125:
	adrp	x8, l__unnamed_nsconstantintegernumber_.417@PAGE
Lloh2126:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.417@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp1903:
	stp	x23, x8, [sp, #8]
	str	x20, [sp]
Lloh2127:
	adrp	x0, l__unnamed_cfstring_.865@PAGE
Lloh2128:
	add	x0, x0, l__unnamed_cfstring_.865@PAGEOFF
	bl	_rl_log
Ltmp1904:
; %bb.16:
	mov	x0, x22
	bl	_objc_release
Ltmp1906:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1907:
; %bb.17:
	mov	x24, x0
Lloh2129:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh2130:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp1908:
	bl	_objc_msgSend
Ltmp1909:
; %bb.18:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Lloh2131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh2132:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1910:
Lloh2133:
	adrp	x2, l__unnamed_cfstring_.862@PAGE
Lloh2134:
	add	x2, x2, l__unnamed_cfstring_.862@PAGEOFF
Lloh2135:
	adrp	x3, l__unnamed_cfstring_.783@PAGE
Lloh2136:
	add	x3, x3, l__unnamed_cfstring_.783@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1911:
; %bb.19:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh2138:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1912:
	mov	x1, x25
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1913:
; %bb.20:
Ltmp1914:
	mov	x26, x0
Lloh2139:
	adrp	x3, l__unnamed_cfstring_.871@PAGE
Lloh2140:
	add	x3, x3, l__unnamed_cfstring_.871@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1915:
; %bb.21:
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1916:
	mov	x1, x25
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1917:
; %bb.22:
Ltmp1918:
	mov	x26, x0
Lloh2141:
	adrp	x3, l__unnamed_cfstring_.874@PAGE
Lloh2142:
	add	x3, x3, l__unnamed_cfstring_.874@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1919:
; %bb.23:
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	orn	w8, w23, w20
Ltmp1920:
	and	w2, w8, #0x1
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1921:
; %bb.24:
Ltmp1922:
	mov	x20, x0
Lloh2143:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh2144:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1923:
; %bb.25:
	mov	x0, x20
	bl	_objc_release
	tbnz	w23, #0, LBB25_29
; %bb.26:
Ltmp1924:
Lloh2145:
	adrp	x2, l__unnamed_cfstring_.645@PAGE
Lloh2146:
	add	x2, x2, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1925:
; %bb.27:
	mov	x20, x0
Lloh2147:
	adrp	x8, l__unnamed_cfstring_.877@PAGE
Lloh2148:
	add	x8, x8, l__unnamed_cfstring_.877@PAGEOFF
	cmp	x0, #0
	csel	x2, x8, x0, eq
Ltmp1926:
Lloh2149:
	adrp	x3, l__unnamed_cfstring_.645@PAGE
Lloh2150:
	add	x3, x3, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1927:
; %bb.28:
	mov	x0, x20
	bl	_objc_release
LBB25_29:
	mov	x0, x19
	bl	_objc_release
LBB25_30:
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
	tbz	x16, #62, Ltmp2320
	brk	#0xc471
Ltmp2320:
	b	_objc_autoreleaseReturnValue
LBB25_31:
Ltmp1896:
	b	LBB25_35
LBB25_32:
Ltmp1893:
	b	LBB25_35
LBB25_33:
Ltmp1905:
	b	LBB25_35
LBB25_34:
Ltmp1928:
LBB25_35:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB25_40
; %bb.36:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2151:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2152:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2154:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1929:
	str	x19, [sp]
Lloh2155:
	adrp	x2, l__unnamed_cfstring_.880@PAGE
Lloh2156:
	add	x2, x2, l__unnamed_cfstring_.880@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1930:
; %bb.37:
	mov	x20, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x20, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1931:
	mov	x0, x20
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1932:
; %bb.38:
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB25_30
LBB25_39:
Ltmp1933:
	mov	x19, x0
	bl	_objc_end_catch
LBB25_40:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2104, Lloh2105, Lloh2106
	.loh AdrpLdrGotLdr	Lloh2101, Lloh2102, Lloh2103
	.loh AdrpAdd	Lloh2107, Lloh2108
	.loh AdrpAdd	Lloh2109, Lloh2110
	.loh AdrpAdd	Lloh2111, Lloh2112
	.loh AdrpAdd	Lloh2113, Lloh2114
	.loh AdrpAdd	Lloh2117, Lloh2118
	.loh AdrpLdr	Lloh2115, Lloh2116
	.loh AdrpLdr	Lloh2119, Lloh2120
	.loh AdrpAdd	Lloh2123, Lloh2124
	.loh AdrpAdd	Lloh2121, Lloh2122
	.loh AdrpAdd	Lloh2127, Lloh2128
	.loh AdrpAdd	Lloh2125, Lloh2126
	.loh AdrpLdr	Lloh2129, Lloh2130
	.loh AdrpAdd	Lloh2135, Lloh2136
	.loh AdrpAdd	Lloh2133, Lloh2134
	.loh AdrpLdr	Lloh2131, Lloh2132
	.loh AdrpLdr	Lloh2137, Lloh2138
	.loh AdrpAdd	Lloh2139, Lloh2140
	.loh AdrpAdd	Lloh2141, Lloh2142
	.loh AdrpAdd	Lloh2143, Lloh2144
	.loh AdrpAdd	Lloh2145, Lloh2146
	.loh AdrpAdd	Lloh2149, Lloh2150
	.loh AdrpAdd	Lloh2147, Lloh2148
	.loh AdrpAdd	Lloh2155, Lloh2156
	.loh AdrpLdr	Lloh2153, Lloh2154
	.loh AdrpAdrp	Lloh2151, Lloh2153
	.loh AdrpLdr	Lloh2151, Lloh2152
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
	.uleb128 Lfunc_begin17-Lfunc_begin17    ; >> Call Site 1 <<
	.uleb128 Ltmp1889-Lfunc_begin17         ;   Call between Lfunc_begin17 and Ltmp1889
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1889-Lfunc_begin17         ; >> Call Site 2 <<
	.uleb128 Ltmp1892-Ltmp1889              ;   Call between Ltmp1889 and Ltmp1892
	.uleb128 Ltmp1893-Lfunc_begin17         ;     jumps to Ltmp1893
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1894-Lfunc_begin17         ; >> Call Site 3 <<
	.uleb128 Ltmp1895-Ltmp1894              ;   Call between Ltmp1894 and Ltmp1895
	.uleb128 Ltmp1896-Lfunc_begin17         ;     jumps to Ltmp1896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1897-Lfunc_begin17         ; >> Call Site 4 <<
	.uleb128 Ltmp1900-Ltmp1897              ;   Call between Ltmp1897 and Ltmp1900
	.uleb128 Ltmp1905-Lfunc_begin17         ;     jumps to Ltmp1905
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1900-Lfunc_begin17         ; >> Call Site 5 <<
	.uleb128 Ltmp1901-Ltmp1900              ;   Call between Ltmp1900 and Ltmp1901
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1901-Lfunc_begin17         ; >> Call Site 6 <<
	.uleb128 Ltmp1904-Ltmp1901              ;   Call between Ltmp1901 and Ltmp1904
	.uleb128 Ltmp1905-Lfunc_begin17         ;     jumps to Ltmp1905
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1904-Lfunc_begin17         ; >> Call Site 7 <<
	.uleb128 Ltmp1906-Ltmp1904              ;   Call between Ltmp1904 and Ltmp1906
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1906-Lfunc_begin17         ; >> Call Site 8 <<
	.uleb128 Ltmp1909-Ltmp1906              ;   Call between Ltmp1906 and Ltmp1909
	.uleb128 Ltmp1928-Lfunc_begin17         ;     jumps to Ltmp1928
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1909-Lfunc_begin17         ; >> Call Site 9 <<
	.uleb128 Ltmp1910-Ltmp1909              ;   Call between Ltmp1909 and Ltmp1910
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1910-Lfunc_begin17         ; >> Call Site 10 <<
	.uleb128 Ltmp1915-Ltmp1910              ;   Call between Ltmp1910 and Ltmp1915
	.uleb128 Ltmp1928-Lfunc_begin17         ;     jumps to Ltmp1928
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1915-Lfunc_begin17         ; >> Call Site 11 <<
	.uleb128 Ltmp1916-Ltmp1915              ;   Call between Ltmp1915 and Ltmp1916
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1916-Lfunc_begin17         ; >> Call Site 12 <<
	.uleb128 Ltmp1919-Ltmp1916              ;   Call between Ltmp1916 and Ltmp1919
	.uleb128 Ltmp1928-Lfunc_begin17         ;     jumps to Ltmp1928
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1919-Lfunc_begin17         ; >> Call Site 13 <<
	.uleb128 Ltmp1920-Ltmp1919              ;   Call between Ltmp1919 and Ltmp1920
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1920-Lfunc_begin17         ; >> Call Site 14 <<
	.uleb128 Ltmp1923-Ltmp1920              ;   Call between Ltmp1920 and Ltmp1923
	.uleb128 Ltmp1928-Lfunc_begin17         ;     jumps to Ltmp1928
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1923-Lfunc_begin17         ; >> Call Site 15 <<
	.uleb128 Ltmp1924-Ltmp1923              ;   Call between Ltmp1923 and Ltmp1924
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1924-Lfunc_begin17         ; >> Call Site 16 <<
	.uleb128 Ltmp1927-Ltmp1924              ;   Call between Ltmp1924 and Ltmp1927
	.uleb128 Ltmp1928-Lfunc_begin17         ;     jumps to Ltmp1928
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1927-Lfunc_begin17         ; >> Call Site 17 <<
	.uleb128 Ltmp1929-Ltmp1927              ;   Call between Ltmp1927 and Ltmp1929
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1929-Lfunc_begin17         ; >> Call Site 18 <<
	.uleb128 Ltmp1930-Ltmp1929              ;   Call between Ltmp1929 and Ltmp1930
	.uleb128 Ltmp1933-Lfunc_begin17         ;     jumps to Ltmp1933
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1930-Lfunc_begin17         ; >> Call Site 19 <<
	.uleb128 Ltmp1931-Ltmp1930              ;   Call between Ltmp1930 and Ltmp1931
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1931-Lfunc_begin17         ; >> Call Site 20 <<
	.uleb128 Ltmp1932-Ltmp1931              ;   Call between Ltmp1931 and Ltmp1932
	.uleb128 Ltmp1933-Lfunc_begin17         ;     jumps to Ltmp1933
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1932-Lfunc_begin17         ; >> Call Site 21 <<
	.uleb128 Lfunc_end17-Ltmp1932           ;   Call between Ltmp1932 and Lfunc_end17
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
Ltmp2321:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2321
Lttbase17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tapspam_ctor
lCPI26_0:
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
Lloh2157:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh2158:
	adrp	x8, _gButtonWin@PAGE
Lloh2159:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
Lloh2160:
	adrp	x9, _gButtonView@PAGE
Lloh2161:
	ldr	x9, [x9, _gButtonView@PAGEOFF]
Lloh2162:
	adrp	x10, _gButtonLabel@PAGE
Lloh2163:
	ldr	x10, [x10, _gButtonLabel@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #0, eq
	ccmp	x10, #0, #0, eq
	adrp	x21, _gLastError@PAGE
	b.eq	LBB26_2
; %bb.1:
Ltmp1934:
	bl	_tsp_button_retire
Ltmp1935:
LBB26_2:
	adrp	x19, _gFastTimer@PAGE
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	cbz	x0, LBB26_4
; %bb.3:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	str	xzr, [x19, _gFastTimer@PAGEOFF]
	bl	_objc_release
LBB26_4:
	adrp	x19, _gIdleTimer@PAGE
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	cbz	x0, LBB26_6
; %bb.5:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	str	xzr, [x19, _gIdleTimer@PAGEOFF]
	bl	_objc_release
LBB26_6:
Lloh2164:
	adrp	x8, _gEnabledPref@PAGE
	strb	wzr, [x8, _gEnabledPref@PAGEOFF]
Lloh2165:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
Lloh2166:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Lloh2167:
	adrp	x8, _gNatW@PAGE
	mov	x9, #35184372088832             ; =0x200000000000
	movk	x9, #16505, lsl #48
	str	x9, [x8, _gNatW@PAGEOFF]
Lloh2168:
	adrp	x8, _gNatH@PAGE
	mov	x9, #87960930222080             ; =0x500000000000
	movk	x9, #16523, lsl #48
	str	x9, [x8, _gNatH@PAGEOFF]
Lloh2169:
	adrp	x8, _gRotation@PAGE
	str	wzr, [x8, _gRotation@PAGEOFF]
Lloh2170:
	adrp	x8, _gHaveGeometry@PAGE
	strb	wzr, [x8, _gHaveGeometry@PAGEOFF]
Lloh2171:
	adrp	x8, _gLastGeomPoll@PAGE
	str	xzr, [x8, _gLastGeomPoll@PAGEOFF]
Lloh2172:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh2173:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh2174:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh2175:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh2176:
	adrp	x9, l__unnamed_cfstring_.12@PAGE
Lloh2177:
	add	x9, x9, l__unnamed_cfstring_.12@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh2178:
	adrp	x8, _gRotRawFBS@PAGE
	str	wzr, [x8, _gRotRawFBS@PAGEOFF]
Lloh2179:
	adrp	x8, _gRotRawActive@PAGE
	str	wzr, [x8, _gRotRawActive@PAGEOFF]
Lloh2180:
	adrp	x8, _gRotRawScene@PAGE
	str	wzr, [x8, _gRotRawScene@PAGEOFF]
Lloh2181:
	adrp	x8, _gRotRawUI@PAGE
	str	wzr, [x8, _gRotRawUI@PAGEOFF]
Lloh2182:
	adrp	x8, _gRotRawDevice@PAGE
	str	wzr, [x8, _gRotRawDevice@PAGEOFF]
Lloh2183:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh2184:
	adrp	x8, _gWindowMode@PAGE
	str	wzr, [x8, _gWindowMode@PAGEOFF]
Lloh2185:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2186:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2187:
	adrp	x8, _gSimulatedUntil@PAGE
	str	xzr, [x8, _gSimulatedUntil@PAGEOFF]
Lloh2188:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
Lloh2189:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Lloh2190:
	adrp	x8, _gPendingDownAt@PAGE
	str	xzr, [x8, _gPendingDownAt@PAGEOFF]
Lloh2191:
	adrp	x8, _gPendingUy@PAGE
	str	xzr, [x8, _gPendingUy@PAGEOFF]
Lloh2192:
	adrp	x8, _gPendingUx@PAGE
	str	xzr, [x8, _gPendingUx@PAGEOFF]
Lloh2193:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh2194:
	adrp	x8, _gConsecutiveFailures@PAGE
	str	wzr, [x8, _gConsecutiveFailures@PAGEOFF]
Lloh2195:
	adrp	x8, _gSessionStartDowns@PAGE
	str	xzr, [x8, _gSessionStartDowns@PAGEOFF]
Lloh2196:
	adrp	x8, _gResidualReleases@PAGE
	str	xzr, [x8, _gResidualReleases@PAGEOFF]
Lloh2197:
	adrp	x8, _gUpFails@PAGE
	str	xzr, [x8, _gUpFails@PAGEOFF]
Lloh2198:
	adrp	x8, _gCancels@PAGE
	str	xzr, [x8, _gCancels@PAGEOFF]
Lloh2199:
	adrp	x8, _gShortPresses@PAGE
	str	xzr, [x8, _gShortPresses@PAGEOFF]
Lloh2200:
	adrp	x8, _gDrags@PAGE
	str	xzr, [x8, _gDrags@PAGEOFF]
Lloh2201:
	adrp	x8, _gLongPressStarts@PAGE
	str	xzr, [x8, _gLongPressStarts@PAGEOFF]
Lloh2202:
	adrp	x8, _gSessions@PAGE
	str	xzr, [x8, _gSessions@PAGEOFF]
Lloh2203:
	adrp	x8, _gFailures@PAGE
	str	xzr, [x8, _gFailures@PAGEOFF]
Lloh2204:
	adrp	x8, _gTaps@PAGE
	str	xzr, [x8, _gTaps@PAGEOFF]
Lloh2205:
	adrp	x8, _gUps@PAGE
	str	xzr, [x8, _gUps@PAGEOFF]
Lloh2206:
	adrp	x8, _gDowns@PAGE
	str	xzr, [x8, _gDowns@PAGEOFF]
Lloh2207:
	adrp	x8, _gIntervalSampleCount@PAGE
	str	wzr, [x8, _gIntervalSampleCount@PAGEOFF]
Lloh2208:
	adrp	x8, _gHoldSampleCount@PAGE
	str	wzr, [x8, _gHoldSampleCount@PAGEOFF]
Lloh2209:
	adrp	x8, _gPointSampleCount@PAGE
	str	wzr, [x8, _gPointSampleCount@PAGEOFF]
Lloh2210:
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
Lloh2211:
	adrp	x8, _gLastStartAt@PAGE
	str	xzr, [x8, _gLastStartAt@PAGEOFF]
Lloh2212:
	adrp	x8, _gLastStopAt@PAGE
	str	xzr, [x8, _gLastStopAt@PAGEOFF]
Lloh2213:
	adrp	x8, _gInitCleanup@PAGE
	ldr	x0, [x8, _gInitCleanup@PAGEOFF]
	str	xzr, [x8, _gInitCleanup@PAGEOFF]
	bl	_objc_release
Lloh2214:
	adrp	x8, _gButtonNatY@PAGE
	str	xzr, [x8, _gButtonNatY@PAGEOFF]
Lloh2215:
	adrp	x8, _gButtonNatX@PAGE
	str	xzr, [x8, _gButtonNatX@PAGEOFF]
Lloh2216:
	adrp	x8, _gButtonUy@PAGE
	str	xzr, [x8, _gButtonUy@PAGEOFF]
Lloh2217:
	adrp	x8, _gButtonUx@PAGE
	str	xzr, [x8, _gButtonUx@PAGEOFF]
Ltmp1936:
Lloh2218:
	adrp	x0, _gCfg@PAGE
Lloh2219:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_config_defaults
Ltmp1937:
; %bb.7:
Ltmp1938:
Lloh2220:
	adrp	x0, _gMachine@PAGE
Lloh2221:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_reset
Ltmp1939:
; %bb.8:
	bl	_tsp_remote_reset_state
Lloh2222:
	adrp	x8, _gPassThrough@PAGE
Lloh2223:
	add	x8, x8, _gPassThrough@PAGEOFF
Lloh2224:
	adrp	x9, _gTSShapeAtomic@PAGE
Lloh2225:
	add	x9, x9, _gTSShapeAtomic@PAGEOFF
	stlr	wzr, [x8]
	stlr	wzr, [x9]
Lloh2226:
	adrp	x8, lCPI26_0@PAGE
Lloh2227:
	ldr	d0, [x8, lCPI26_0@PAGEOFF]
	fcvtas	x8, d0
Lloh2228:
	adrp	x9, _gTSSizeMilliPt@PAGE
Lloh2229:
	add	x9, x9, _gTSSizeMilliPt@PAGEOFF
	stlr	w8, [x9]
Lloh2230:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2231:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	stlr	wzr, [x8]
Ltmp1940:
Lloh2232:
	adrp	x0, _gLock@PAGE
Lloh2233:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1941:
; %bb.9:
Lloh2234:
	adrp	x8, _gShared@PAGE
Lloh2235:
	add	x8, x8, _gShared@PAGEOFF
	str	xzr, [x8, #208]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #176]
	stp	q0, q0, [x8, #144]
	stp	q0, q0, [x8, #112]
	stp	q0, q0, [x8, #80]
	stp	q0, q0, [x8, #48]
	stp	q0, q0, [x8, #16]
	str	q0, [x8]
Ltmp1942:
Lloh2236:
	adrp	x0, _gLock@PAGE
Lloh2237:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1943:
; %bb.10:
Lloh2238:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh2239:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh2240:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d0, d0, d1
Lloh2241:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2242:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2243:
	ldr	w8, [x8]
Ltmp1944:
	mov	x9, #4634766966517661696        ; =0x4052000000000000
	stp	x9, x8, [sp, #8]
	str	d0, [sp]
Lloh2244:
	adrp	x0, l__unnamed_cfstring_.883@PAGE
Lloh2245:
	add	x0, x0, l__unnamed_cfstring_.883@PAGEOFF
	bl	_rl_log
Ltmp1945:
; %bb.11:
Ltmp1946:
Lloh2246:
	adrp	x0, l_.str.884@PAGE
Lloh2247:
	add	x0, x0, l_.str.884@PAGEOFF
Lloh2248:
	adrp	x1, ___block_literal_global@PAGE
Lloh2249:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp1947:
; %bb.12:
Ltmp1948:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1949:
; %bb.13:
Ltmp1950:
	mov	x19, x0
Lloh2250:
	adrp	x0, ___block_literal_global.887@PAGE
Lloh2251:
	add	x0, x0, ___block_literal_global.887@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1951:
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
	tbz	x16, #62, Ltmp2322
	brk	#0xc471
Ltmp2322:
	b	_objc_release
LBB26_15:
Ltmp1952:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB26_20
; %bb.16:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2252:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2253:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2255:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1953:
	str	x19, [sp]
Lloh2256:
	adrp	x2, l__unnamed_cfstring_.913@PAGE
Lloh2257:
	add	x2, x2, l__unnamed_cfstring_.913@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1954:
; %bb.17:
	ldr	x8, [x21, _gLastError@PAGEOFF]
	str	x0, [x21, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1955:
	str	x19, [sp]
Lloh2258:
	adrp	x0, l__unnamed_cfstring_.916@PAGE
Lloh2259:
	add	x0, x0, l__unnamed_cfstring_.916@PAGEOFF
	bl	_rl_log
Ltmp1956:
; %bb.18:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2323
	brk	#0xc471
Ltmp2323:
	b	_objc_end_catch
LBB26_19:
Ltmp1957:
	mov	x19, x0
	bl	_objc_end_catch
LBB26_20:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2162, Lloh2163
	.loh AdrpLdr	Lloh2160, Lloh2161
	.loh AdrpLdr	Lloh2158, Lloh2159
	.loh AdrpAdrp	Lloh2157, Lloh2158
	.loh AdrpAdd	Lloh2218, Lloh2219
	.loh AdrpAdrp	Lloh2216, Lloh2217
	.loh AdrpAdrp	Lloh2215, Lloh2216
	.loh AdrpAdrp	Lloh2214, Lloh2215
	.loh AdrpAdrp	Lloh2212, Lloh2213
	.loh AdrpAdrp	Lloh2211, Lloh2212
	.loh AdrpAdrp	Lloh2209, Lloh2210
	.loh AdrpAdrp	Lloh2208, Lloh2209
	.loh AdrpAdrp	Lloh2207, Lloh2208
	.loh AdrpAdrp	Lloh2206, Lloh2207
	.loh AdrpAdrp	Lloh2205, Lloh2206
	.loh AdrpAdrp	Lloh2204, Lloh2205
	.loh AdrpAdrp	Lloh2203, Lloh2204
	.loh AdrpAdrp	Lloh2202, Lloh2203
	.loh AdrpAdrp	Lloh2201, Lloh2202
	.loh AdrpAdrp	Lloh2200, Lloh2201
	.loh AdrpAdrp	Lloh2199, Lloh2200
	.loh AdrpAdrp	Lloh2198, Lloh2199
	.loh AdrpAdrp	Lloh2197, Lloh2198
	.loh AdrpAdrp	Lloh2196, Lloh2197
	.loh AdrpAdrp	Lloh2195, Lloh2196
	.loh AdrpAdrp	Lloh2194, Lloh2195
	.loh AdrpAdrp	Lloh2193, Lloh2194
	.loh AdrpAdrp	Lloh2192, Lloh2193
	.loh AdrpAdrp	Lloh2191, Lloh2192
	.loh AdrpAdrp	Lloh2190, Lloh2191
	.loh AdrpAdrp	Lloh2189, Lloh2190
	.loh AdrpAdrp	Lloh2188, Lloh2189
	.loh AdrpAdrp	Lloh2187, Lloh2188
	.loh AdrpAdrp	Lloh2186, Lloh2187
	.loh AdrpAdrp	Lloh2185, Lloh2186
	.loh AdrpAdrp	Lloh2184, Lloh2185
	.loh AdrpAdrp	Lloh2183, Lloh2184
	.loh AdrpAdrp	Lloh2182, Lloh2183
	.loh AdrpAdrp	Lloh2181, Lloh2182
	.loh AdrpAdrp	Lloh2180, Lloh2181
	.loh AdrpAdrp	Lloh2179, Lloh2180
	.loh AdrpAdrp	Lloh2178, Lloh2179
	.loh AdrpAdd	Lloh2176, Lloh2177
	.loh AdrpAdrp	Lloh2174, Lloh2175
	.loh AdrpAdrp	Lloh2173, Lloh2174
	.loh AdrpAdrp	Lloh2172, Lloh2173
	.loh AdrpAdrp	Lloh2171, Lloh2172
	.loh AdrpAdrp	Lloh2170, Lloh2171
	.loh AdrpAdrp	Lloh2169, Lloh2170
	.loh AdrpAdrp	Lloh2168, Lloh2169
	.loh AdrpAdrp	Lloh2167, Lloh2168
	.loh AdrpAdrp	Lloh2166, Lloh2167
	.loh AdrpAdrp	Lloh2165, Lloh2166
	.loh AdrpAdrp	Lloh2164, Lloh2165
	.loh AdrpAdd	Lloh2220, Lloh2221
	.loh AdrpAdd	Lloh2232, Lloh2233
	.loh AdrpAdd	Lloh2230, Lloh2231
	.loh AdrpAdd	Lloh2228, Lloh2229
	.loh AdrpLdr	Lloh2226, Lloh2227
	.loh AdrpAdd	Lloh2224, Lloh2225
	.loh AdrpAdd	Lloh2222, Lloh2223
	.loh AdrpAdd	Lloh2236, Lloh2237
	.loh AdrpAdd	Lloh2234, Lloh2235
	.loh AdrpAdd	Lloh2244, Lloh2245
	.loh AdrpLdrGotLdr	Lloh2241, Lloh2242, Lloh2243
	.loh AdrpLdrGotLdr	Lloh2238, Lloh2239, Lloh2240
	.loh AdrpAdd	Lloh2248, Lloh2249
	.loh AdrpAdd	Lloh2246, Lloh2247
	.loh AdrpAdd	Lloh2250, Lloh2251
	.loh AdrpAdd	Lloh2256, Lloh2257
	.loh AdrpLdr	Lloh2254, Lloh2255
	.loh AdrpAdrp	Lloh2252, Lloh2254
	.loh AdrpLdr	Lloh2252, Lloh2253
	.loh AdrpAdd	Lloh2258, Lloh2259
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
	.uleb128 Ltmp1934-Lfunc_begin18         ; >> Call Site 1 <<
	.uleb128 Ltmp1935-Ltmp1934              ;   Call between Ltmp1934 and Ltmp1935
	.uleb128 Ltmp1952-Lfunc_begin18         ;     jumps to Ltmp1952
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1935-Lfunc_begin18         ; >> Call Site 2 <<
	.uleb128 Ltmp1936-Ltmp1935              ;   Call between Ltmp1935 and Ltmp1936
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1936-Lfunc_begin18         ; >> Call Site 3 <<
	.uleb128 Ltmp1951-Ltmp1936              ;   Call between Ltmp1936 and Ltmp1951
	.uleb128 Ltmp1952-Lfunc_begin18         ;     jumps to Ltmp1952
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1951-Lfunc_begin18         ; >> Call Site 4 <<
	.uleb128 Ltmp1953-Ltmp1951              ;   Call between Ltmp1951 and Ltmp1953
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1953-Lfunc_begin18         ; >> Call Site 5 <<
	.uleb128 Ltmp1954-Ltmp1953              ;   Call between Ltmp1953 and Ltmp1954
	.uleb128 Ltmp1957-Lfunc_begin18         ;     jumps to Ltmp1957
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1954-Lfunc_begin18         ; >> Call Site 6 <<
	.uleb128 Ltmp1955-Ltmp1954              ;   Call between Ltmp1954 and Ltmp1955
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1955-Lfunc_begin18         ; >> Call Site 7 <<
	.uleb128 Ltmp1956-Ltmp1955              ;   Call between Ltmp1955 and Ltmp1956
	.uleb128 Ltmp1957-Lfunc_begin18         ;     jumps to Ltmp1957
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1956-Lfunc_begin18         ; >> Call Site 8 <<
	.uleb128 Lfunc_end18-Ltmp1956           ;   Call between Ltmp1956 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2324:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2324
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
	b.ne	LBB28_2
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
Lloh2260:
	adrp	x0, l_.str.884@PAGE
Lloh2261:
	add	x0, x0, l_.str.884@PAGEOFF
Lloh2262:
	adrp	x1, ___block_literal_global.1354@PAGE
Lloh2263:
	add	x1, x1, ___block_literal_global.1354@PAGEOFF
	bl	_rl_pref_changed
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2264:
	adrp	x0, ___block_literal_global.1356@PAGE
Lloh2265:
	add	x0, x0, ___block_literal_global.1356@PAGEOFF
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
	tbz	x16, #62, Ltmp2325
	brk	#0xc471
Ltmp2325:
	b	_objc_release
LBB28_2:
	ret
	.loh AdrpAdd	Lloh2264, Lloh2265
	.loh AdrpAdd	Lloh2262, Lloh2263
	.loh AdrpAdd	Lloh2260, Lloh2261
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
	b.ne	LBB29_6
; %bb.1:
Lloh2266:
	adrp	x25, _g_rl_ready@GOTPAGE
Lloh2267:
	ldr	x25, [x25, _g_rl_ready@GOTPAGEOFF]
	ldr	w8, [x25]
Lloh2268:
	adrp	x26, _g_inj_ready@GOTPAGE
Lloh2269:
	ldr	x26, [x26, _g_inj_ready@GOTPAGEOFF]
	ldr	w9, [x26]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB29_7
; %bb.2:
Ltmp1958:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1959:
; %bb.3:
	cbz	x0, LBB29_7
; %bb.4:
Lloh2270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh2271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp1961:
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp1962:
; %bb.5:
	mov	x20, x0
	mov	w21, #1                         ; =0x1
	b	LBB29_9
LBB29_6:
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
LBB29_7:
Lloh2272:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh2273:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
Lloh2274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh2275:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp1963:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1964:
; %bb.8:
	mov	x20, x0
	str	xzr, [sp, #104]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
LBB29_9:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2276:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh2277:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1965:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1966:
; %bb.10:
	mov	x23, x0
Lloh2278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh2279:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1967:
Lloh2280:
	adrp	x3, l__unnamed_cfstring_.660@PAGE
Lloh2281:
	add	x3, x3, l__unnamed_cfstring_.660@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1968:
; %bb.11:
	mov	x0, x23
	bl	_objc_release
	ldr	x24, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2282:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.888@PAGE
Lloh2283:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.888@PAGEOFF]
Lloh2284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.890@PAGE
Lloh2285:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.890@PAGEOFF]
Ltmp1969:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1970:
; %bb.12:
	mov	x23, x0
Lloh2286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.892@PAGE
Lloh2287:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.892@PAGEOFF]
Ltmp1971:
	bl	_objc_msgSend
Ltmp1972:
; %bb.13:
Lloh2288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh2289:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1973:
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1974:
; %bb.14:
Ltmp1975:
	mov	x24, x0
Lloh2290:
	adrp	x3, l__unnamed_cfstring_.895@PAGE
Lloh2291:
	add	x3, x3, l__unnamed_cfstring_.895@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1976:
; %bb.15:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	tbnz	w21, #0, LBB29_17
; %bb.16:
Ltmp1977:
Lloh2292:
	adrp	x2, l__unnamed_cfstring_.898@PAGE
Lloh2293:
	add	x2, x2, l__unnamed_cfstring_.898@PAGEOFF
Lloh2294:
	adrp	x3, l__unnamed_cfstring_.645@PAGE
Lloh2295:
	add	x3, x3, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1978:
LBB29_17:
Lloh2296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh2297:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
Ltmp1979:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1980:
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
	b.eq	LBB29_23
; %bb.19:
Ltmp1982:
	bl	_tsp_refresh_geometry
Ltmp1983:
; %bb.20:
Ltmp1984:
	bl	_tsp_prefs_load
Ltmp1985:
; %bb.21:
	ldrb	w8, [x19, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB29_23
; %bb.22:
Ltmp1986:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1987:
LBB29_23:
	ldrb	w27, [x19, _gEnabledPref@PAGEOFF]
Lloh2298:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w28, [x8, _gButtonShown@PAGEOFF]
Lloh2299:
	adrp	x8, _gCfg@PAGE
Lloh2300:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	d8, [x8]
	ldr	w0, [x8, #80]
Ltmp1988:
	bl	_tsp_shape_name
Ltmp1989:
; %bb.24:
	mov	x23, x0
Lloh2301:
	adrp	x8, _gCfg@PAGE+24
Lloh2302:
	add	x8, x8, _gCfg@PAGEOFF+24
	ldp	d9, d10, [x8]
	ldr	d11, [x8, #16]
Lloh2303:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2304:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1990:
Lloh2305:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2306:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1991:
; %bb.25:
	mov	x22, x0
Lloh2307:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh2308:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
	cmp	x0, #0
	csel	x19, x8, x0, eq
Ltmp1992:
Lloh2309:
	adrp	x2, l__unnamed_cfstring_.904@PAGE
Lloh2310:
	add	x2, x2, l__unnamed_cfstring_.904@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1993:
; %bb.26:
Ltmp1994:
	mov	x24, x0
Lloh2311:
	adrp	x2, l__unnamed_cfstring_.868@PAGE
Lloh2312:
	add	x2, x2, l__unnamed_cfstring_.868@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1995:
; %bb.27:
	mov	x25, x0
Lloh2313:
	adrp	x8, l__unnamed_nsconstantintegernumber_.417@PAGE
Lloh2314:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.417@PAGEOFF
	cmp	x24, #0
	csel	x9, x8, x24, eq
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp1996:
	stp	x9, x8, [sp, #80]
	stp	x21, x19, [sp, #64]
	stp	d10, d11, [sp, #48]
	str	d9, [sp, #40]
	str	x23, [sp, #32]
	str	d8, [sp, #24]
	stp	x28, x26, [sp, #8]
Lloh2315:
	adrp	x0, l__unnamed_cfstring_.901@PAGE
Lloh2316:
	add	x0, x0, l__unnamed_cfstring_.901@PAGEOFF
	str	x27, [sp]
	bl	_rl_log
Ltmp1997:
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
	tbz	x16, #62, Ltmp2326
	brk	#0xc471
Ltmp2326:
	b	_objc_release
LBB29_29:
Ltmp1960:
	b	LBB29_32
LBB29_30:
Ltmp1998:
	b	LBB29_32
LBB29_31:
Ltmp1981:
LBB29_32:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB29_37
; %bb.33:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2317:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2318:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2319:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2320:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1999:
	str	x19, [sp]
Lloh2321:
	adrp	x2, l__unnamed_cfstring_.907@PAGE
Lloh2322:
	add	x2, x2, l__unnamed_cfstring_.907@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2000:
; %bb.34:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2001:
	str	x19, [sp]
Lloh2323:
	adrp	x0, l__unnamed_cfstring_.910@PAGE
Lloh2324:
	add	x0, x0, l__unnamed_cfstring_.910@PAGEOFF
	bl	_rl_log
Ltmp2002:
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
	tbz	x16, #62, Ltmp2327
	brk	#0xc471
Ltmp2327:
	b	_objc_end_catch
LBB29_36:
Ltmp2003:
	mov	x19, x0
	bl	_objc_end_catch
LBB29_37:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh2268, Lloh2269
	.loh AdrpLdrGot	Lloh2266, Lloh2267
	.loh AdrpLdr	Lloh2270, Lloh2271
	.loh AdrpLdr	Lloh2274, Lloh2275
	.loh AdrpAdrp	Lloh2272, Lloh2274
	.loh AdrpLdr	Lloh2272, Lloh2273
	.loh AdrpLdr	Lloh2276, Lloh2277
	.loh AdrpAdd	Lloh2280, Lloh2281
	.loh AdrpLdr	Lloh2278, Lloh2279
	.loh AdrpLdr	Lloh2284, Lloh2285
	.loh AdrpAdrp	Lloh2282, Lloh2284
	.loh AdrpLdr	Lloh2282, Lloh2283
	.loh AdrpLdr	Lloh2286, Lloh2287
	.loh AdrpLdr	Lloh2288, Lloh2289
	.loh AdrpAdd	Lloh2290, Lloh2291
	.loh AdrpAdd	Lloh2294, Lloh2295
	.loh AdrpAdd	Lloh2292, Lloh2293
	.loh AdrpLdr	Lloh2296, Lloh2297
	.loh AdrpAdd	Lloh2299, Lloh2300
	.loh AdrpAdrp	Lloh2298, Lloh2299
	.loh AdrpAdd	Lloh2305, Lloh2306
	.loh AdrpLdr	Lloh2303, Lloh2304
	.loh AdrpAdd	Lloh2301, Lloh2302
	.loh AdrpAdd	Lloh2309, Lloh2310
	.loh AdrpLdrGot	Lloh2307, Lloh2308
	.loh AdrpAdd	Lloh2311, Lloh2312
	.loh AdrpAdd	Lloh2315, Lloh2316
	.loh AdrpAdd	Lloh2313, Lloh2314
	.loh AdrpAdd	Lloh2321, Lloh2322
	.loh AdrpLdr	Lloh2319, Lloh2320
	.loh AdrpAdrp	Lloh2317, Lloh2319
	.loh AdrpLdr	Lloh2317, Lloh2318
	.loh AdrpAdd	Lloh2323, Lloh2324
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table29:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase19-Lttbaseref19
Lttbaseref19:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Ltmp1958-Lfunc_begin19         ; >> Call Site 1 <<
	.uleb128 Ltmp1959-Ltmp1958              ;   Call between Ltmp1958 and Ltmp1959
	.uleb128 Ltmp1960-Lfunc_begin19         ;     jumps to Ltmp1960
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1961-Lfunc_begin19         ; >> Call Site 2 <<
	.uleb128 Ltmp1968-Ltmp1961              ;   Call between Ltmp1961 and Ltmp1968
	.uleb128 Ltmp1981-Lfunc_begin19         ;     jumps to Ltmp1981
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1968-Lfunc_begin19         ; >> Call Site 3 <<
	.uleb128 Ltmp1969-Ltmp1968              ;   Call between Ltmp1968 and Ltmp1969
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1969-Lfunc_begin19         ; >> Call Site 4 <<
	.uleb128 Ltmp1976-Ltmp1969              ;   Call between Ltmp1969 and Ltmp1976
	.uleb128 Ltmp1981-Lfunc_begin19         ;     jumps to Ltmp1981
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1976-Lfunc_begin19         ; >> Call Site 5 <<
	.uleb128 Ltmp1977-Ltmp1976              ;   Call between Ltmp1976 and Ltmp1977
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1977-Lfunc_begin19         ; >> Call Site 6 <<
	.uleb128 Ltmp1980-Ltmp1977              ;   Call between Ltmp1977 and Ltmp1980
	.uleb128 Ltmp1981-Lfunc_begin19         ;     jumps to Ltmp1981
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1980-Lfunc_begin19         ; >> Call Site 7 <<
	.uleb128 Ltmp1982-Ltmp1980              ;   Call between Ltmp1980 and Ltmp1982
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1982-Lfunc_begin19         ; >> Call Site 8 <<
	.uleb128 Ltmp1997-Ltmp1982              ;   Call between Ltmp1982 and Ltmp1997
	.uleb128 Ltmp1998-Lfunc_begin19         ;     jumps to Ltmp1998
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1997-Lfunc_begin19         ; >> Call Site 9 <<
	.uleb128 Ltmp1999-Ltmp1997              ;   Call between Ltmp1997 and Ltmp1999
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1999-Lfunc_begin19         ; >> Call Site 10 <<
	.uleb128 Ltmp2000-Ltmp1999              ;   Call between Ltmp1999 and Ltmp2000
	.uleb128 Ltmp2003-Lfunc_begin19         ;     jumps to Ltmp2003
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2000-Lfunc_begin19         ; >> Call Site 11 <<
	.uleb128 Ltmp2001-Ltmp2000              ;   Call between Ltmp2000 and Ltmp2001
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2001-Lfunc_begin19         ; >> Call Site 12 <<
	.uleb128 Ltmp2002-Ltmp2001              ;   Call between Ltmp2001 and Ltmp2002
	.uleb128 Ltmp2003-Lfunc_begin19         ;     jumps to Ltmp2003
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2002-Lfunc_begin19         ; >> Call Site 13 <<
	.uleb128 Lfunc_end19-Ltmp2002           ;   Call between Ltmp2002 and Lfunc_end19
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
Ltmp2328:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2328
Lttbase19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_prefs_load
lCPI30_0:
	.quad	0x3fe4cccccccccccd              ; double 0.65000000000000002
lCPI30_1:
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
Lloh2325:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2326:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2327:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh2328:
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
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	tbz	w0, #0, LBB30_2
; %bb.1:
Lloh2329:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2330:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB30_15
LBB30_2:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB30_14
; %bb.3:
Lloh2331:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.744@PAGE
Lloh2332:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.744@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2333:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.724@PAGE
Lloh2334:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.724@PAGEOFF]
Lloh2335:
	adrp	x2, l__unnamed_cfstring_.747@PAGE
Lloh2336:
	add	x2, x2, l__unnamed_cfstring_.747@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB30_7
; %bb.4:
Lloh2337:
	adrp	x2, l__unnamed_cfstring_.750@PAGE
Lloh2338:
	add	x2, x2, l__unnamed_cfstring_.750@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB30_7
; %bb.5:
Lloh2339:
	adrp	x2, l__unnamed_cfstring_.753@PAGE
Lloh2340:
	add	x2, x2, l__unnamed_cfstring_.753@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB30_7
; %bb.6:
Lloh2341:
	adrp	x2, l__unnamed_cfstring_.756@PAGE
Lloh2342:
	add	x2, x2, l__unnamed_cfstring_.756@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbz	w0, #0, LBB30_9
LBB30_7:
	mov	w21, #1                         ; =0x1
LBB30_8:
	mov	x0, x20
	bl	_objc_release
	b	LBB30_15
LBB30_9:
Lloh2343:
	adrp	x2, l__unnamed_cfstring_.759@PAGE
Lloh2344:
	add	x2, x2, l__unnamed_cfstring_.759@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB30_12
; %bb.10:
Lloh2345:
	adrp	x2, l__unnamed_cfstring_.762@PAGE
Lloh2346:
	add	x2, x2, l__unnamed_cfstring_.762@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB30_12
; %bb.11:
Lloh2347:
	adrp	x2, l__unnamed_cfstring_.765@PAGE
Lloh2348:
	add	x2, x2, l__unnamed_cfstring_.765@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cbz	w0, LBB30_13
LBB30_12:
	mov	w21, #0                         ; =0x0
	b	LBB30_8
LBB30_13:
Lloh2349:
	adrp	x2, l__unnamed_cfstring_.768@PAGE
Lloh2350:
	add	x2, x2, l__unnamed_cfstring_.768@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB30_14:
	mov	w21, #0                         ; =0x0
LBB30_15:
	mov	x0, x19
	bl	_objc_release
	adrp	x8, _gEnabledPref@PAGE
	strb	w21, [x8, _gEnabledPref@PAGEOFF]
Lloh2351:
	adrp	x0, l__unnamed_cfstring_.345@PAGE
Lloh2352:
	add	x0, x0, l__unnamed_cfstring_.345@PAGEOFF
	mov	x8, #4634766966517661696        ; =0x4052000000000000
	fmov	d0, x8
	bl	_tsp_pref_number
	str	d0, [sp, #24]
Lloh2353:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2354:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2355:
	adrp	x1, l__unnamed_cfstring_.255@PAGE
Lloh2356:
	add	x1, x1, l__unnamed_cfstring_.255@PAGEOFF
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB30_18
; %bb.16:
Lloh2357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh2358:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB30_18
; %bb.17:
	mov	x0, x19
	bl	_objc_retain
	mov	x20, x19
	b	LBB30_21
LBB30_18:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB30_20
; %bb.19:
Lloh2359:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.734@PAGE
Lloh2360:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.734@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	LBB30_21
LBB30_20:
Lloh2361:
	adrp	x20, l__unnamed_cfstring_.439@PAGE
Lloh2362:
	add	x20, x20, l__unnamed_cfstring_.439@PAGEOFF
LBB30_21:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_tsp_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x19, LBB30_24
; %bb.22:
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh2363:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.736@PAGE
Lloh2364:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.736@PAGEOFF]
	bl	_objc_msgSend
	bl	_tsp_shape_from_string
	tbnz	w0, #31, LBB30_24
; %bb.23:
	str	w0, [sp, #104]
LBB30_24:
Lloh2365:
	adrp	x0, l__unnamed_cfstring_.258@PAGE
Lloh2366:
	add	x0, x0, l__unnamed_cfstring_.258@PAGEOFF
Lloh2367:
	adrp	x8, lCPI30_0@PAGE
Lloh2368:
	ldr	d0, [x8, lCPI30_0@PAGEOFF]
	bl	_tsp_pref_number
	str	d0, [sp, #32]
Lloh2369:
	adrp	x0, l__unnamed_cfstring_.348@PAGE
Lloh2370:
	add	x0, x0, l__unnamed_cfstring_.348@PAGEOFF
Lloh2371:
	adrp	x8, lCPI30_1@PAGE
Lloh2372:
	ldr	d0, [x8, lCPI30_1@PAGEOFF]
	bl	_tsp_pref_number
	str	d0, [sp, #40]
Lloh2373:
	adrp	x0, l__unnamed_cfstring_.351@PAGE
Lloh2374:
	add	x0, x0, l__unnamed_cfstring_.351@PAGEOFF
	fmov	d0, #15.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #48]
Lloh2375:
	adrp	x0, l__unnamed_cfstring_.354@PAGE
Lloh2376:
	add	x0, x0, l__unnamed_cfstring_.354@PAGEOFF
	fmov	d0, #25.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #56]
Lloh2377:
	adrp	x0, l__unnamed_cfstring_.357@PAGE
Lloh2378:
	add	x0, x0, l__unnamed_cfstring_.357@PAGEOFF
	fmov	d0, #20.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #64]
Lloh2379:
	adrp	x0, l__unnamed_cfstring_.369@PAGE
Lloh2380:
	add	x0, x0, l__unnamed_cfstring_.369@PAGEOFF
	fmov	d0, #15.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #72]
Lloh2381:
	adrp	x0, l__unnamed_cfstring_.372@PAGE
Lloh2382:
	add	x0, x0, l__unnamed_cfstring_.372@PAGEOFF
	fmov	d0, #1.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #80]
Lloh2383:
	adrp	x0, l__unnamed_cfstring_.375@PAGE
Lloh2384:
	add	x0, x0, l__unnamed_cfstring_.375@PAGEOFF
	fmov	d0, #12.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #88]
Lloh2385:
	adrp	x0, l__unnamed_cfstring_.378@PAGE
Lloh2386:
	add	x0, x0, l__unnamed_cfstring_.378@PAGEOFF
	movi.2d	v0, #0000000000000000
	bl	_tsp_pref_number
	str	d0, [sp, #96]
	add	x0, sp, #24
	bl	_tsp_config_clamp
Lloh2387:
	adrp	x8, _gCfg@PAGE
Lloh2388:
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
Lloh2389:
	adrp	x20, l__unnamed_cfstring_@PAGE
Lloh2390:
	add	x20, x20, l__unnamed_cfstring_@PAGEOFF
Lloh2391:
	adrp	x1, l__unnamed_cfstring_.219@PAGE
Lloh2392:
	add	x1, x1, l__unnamed_cfstring_.219@PAGEOFF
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
Lloh2393:
	adrp	x1, l__unnamed_cfstring_.222@PAGE
Lloh2394:
	add	x1, x1, l__unnamed_cfstring_.222@PAGEOFF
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
	cbz	w22, LBB30_30
; %bb.25:
	cbz	w20, LBB30_30
; %bb.26:
	ldr	d0, [sp, #16]
	fmov	x8, d0
	and	x9, x8, #0x7fffffffffffffff
	mov	x8, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x9, x8
	b.gt	LBB30_28
; %bb.27:
	ldr	d1, [sp, #8]
	fmov	x9, d1
	and	x9, x9, #0x7fffffffffffffff
	cmp	x9, x8
	b.le	LBB30_29
LBB30_28:
	mov	w8, #0                          ; =0x0
	b	LBB30_30
LBB30_29:
Lloh2395:
	adrp	x8, _gCfg@PAGE
Lloh2396:
	ldr	d2, [x8, _gCfg@PAGEOFF]
	fmov	d3, #0.50000000
	fmul	d2, d2, d3
	fcmp	d0, d2
	fcsel	d0, d2, d0, mi
	fcmp	d1, d2
	fcsel	d1, d2, d1, mi
Lloh2397:
	adrp	x8, _gNatW@PAGE
Lloh2398:
	ldr	d3, [x8, _gNatW@PAGEOFF]
	fsub	d3, d3, d2
	fcmp	d0, d3
	fcsel	d0, d3, d0, gt
Lloh2399:
	adrp	x8, _gNatH@PAGE
Lloh2400:
	ldr	d3, [x8, _gNatH@PAGEOFF]
	fsub	d2, d3, d2
	fcmp	d1, d2
	fcsel	d1, d2, d1, gt
Lloh2401:
	adrp	x8, _gButtonNatX@PAGE
	str	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh2402:
	adrp	x8, _gButtonNatY@PAGE
	str	d1, [x8, _gButtonNatY@PAGEOFF]
	mov	w8, #1                          ; =0x1
LBB30_30:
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
	.loh AdrpAdd	Lloh2327, Lloh2328
	.loh AdrpAdd	Lloh2325, Lloh2326
	.loh AdrpLdr	Lloh2329, Lloh2330
	.loh AdrpAdd	Lloh2335, Lloh2336
	.loh AdrpLdr	Lloh2333, Lloh2334
	.loh AdrpLdr	Lloh2331, Lloh2332
	.loh AdrpAdd	Lloh2337, Lloh2338
	.loh AdrpAdd	Lloh2339, Lloh2340
	.loh AdrpAdd	Lloh2341, Lloh2342
	.loh AdrpAdd	Lloh2343, Lloh2344
	.loh AdrpAdd	Lloh2345, Lloh2346
	.loh AdrpAdd	Lloh2347, Lloh2348
	.loh AdrpAdd	Lloh2349, Lloh2350
	.loh AdrpAdd	Lloh2355, Lloh2356
	.loh AdrpAdd	Lloh2353, Lloh2354
	.loh AdrpAdd	Lloh2351, Lloh2352
	.loh AdrpLdr	Lloh2357, Lloh2358
	.loh AdrpLdr	Lloh2359, Lloh2360
	.loh AdrpAdd	Lloh2361, Lloh2362
	.loh AdrpLdr	Lloh2363, Lloh2364
	.loh AdrpAdd	Lloh2393, Lloh2394
	.loh AdrpAdd	Lloh2391, Lloh2392
	.loh AdrpAdd	Lloh2389, Lloh2390
	.loh AdrpAdd	Lloh2387, Lloh2388
	.loh AdrpAdd	Lloh2385, Lloh2386
	.loh AdrpAdd	Lloh2383, Lloh2384
	.loh AdrpAdd	Lloh2381, Lloh2382
	.loh AdrpAdd	Lloh2379, Lloh2380
	.loh AdrpAdd	Lloh2377, Lloh2378
	.loh AdrpAdd	Lloh2375, Lloh2376
	.loh AdrpAdd	Lloh2373, Lloh2374
	.loh AdrpLdr	Lloh2371, Lloh2372
	.loh AdrpAdd	Lloh2369, Lloh2370
	.loh AdrpLdr	Lloh2367, Lloh2368
	.loh AdrpAdd	Lloh2365, Lloh2366
	.loh AdrpAdrp	Lloh2401, Lloh2402
	.loh AdrpAdrp	Lloh2399, Lloh2401
	.loh AdrpLdr	Lloh2399, Lloh2400
	.loh AdrpAdrp	Lloh2397, Lloh2399
	.loh AdrpLdr	Lloh2397, Lloh2398
	.loh AdrpAdrp	Lloh2395, Lloh2397
	.loh AdrpLdr	Lloh2395, Lloh2396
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
Ltmp2004:
	movi.2d	v2, #0000000000000000
	mov	x0, x8
	mov	w1, #0                          ; =0x0
	bl	_tsp_begin_session
Ltmp2005:
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB31_2:
Ltmp2006:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB31_6
; %bb.3:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2403:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2404:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2405:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2406:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2007:
	str	x19, [sp]
Lloh2407:
	adrp	x2, l__unnamed_cfstring_.919@PAGE
Lloh2408:
	add	x2, x2, l__unnamed_cfstring_.919@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2008:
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
	tbz	x16, #62, Ltmp2329
	brk	#0xc471
Ltmp2329:
	b	_objc_end_catch
LBB31_5:
Ltmp2009:
	mov	x19, x0
	bl	_objc_end_catch
LBB31_6:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2407, Lloh2408
	.loh AdrpLdr	Lloh2405, Lloh2406
	.loh AdrpAdrp	Lloh2403, Lloh2405
	.loh AdrpLdr	Lloh2403, Lloh2404
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table31:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase20-Lttbaseref20
Lttbaseref20:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Ltmp2004-Lfunc_begin20         ; >> Call Site 1 <<
	.uleb128 Ltmp2005-Ltmp2004              ;   Call between Ltmp2004 and Ltmp2005
	.uleb128 Ltmp2006-Lfunc_begin20         ;     jumps to Ltmp2006
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp2005-Lfunc_begin20         ; >> Call Site 2 <<
	.uleb128 Ltmp2007-Ltmp2005              ;   Call between Ltmp2005 and Ltmp2007
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2007-Lfunc_begin20         ; >> Call Site 3 <<
	.uleb128 Ltmp2008-Ltmp2007              ;   Call between Ltmp2007 and Ltmp2008
	.uleb128 Ltmp2009-Lfunc_begin20         ;     jumps to Ltmp2009
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2008-Lfunc_begin20         ; >> Call Site 4 <<
	.uleb128 Lfunc_end20-Ltmp2008           ;   Call between Ltmp2008 and Lfunc_end20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end20:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2330:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2330
Lttbase20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_schedule_drag_layout
_tsp_schedule_drag_layout:              ; @tsp_schedule_drag_layout
	.cfi_startproc
; %bb.0:
Lloh2409:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2410:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	mov	w9, #1                          ; =0x1
	swpal	w9, w8, [x8]
	cbz	w8, LBB32_2
; %bb.1:
	ret
LBB32_2:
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
Lloh2411:
	adrp	x0, ___block_literal_global.941@PAGE
Lloh2412:
	add	x0, x0, ___block_literal_global.941@PAGEOFF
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
	tbz	x16, #62, Ltmp2331
	brk	#0xc471
Ltmp2331:
	b	_objc_release
	.loh AdrpAdd	Lloh2409, Lloh2410
	.loh AdrpAdd	Lloh2411, Lloh2412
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
Ltmp2010:
	mov	x0, x8
	bl	_tsp_end_session
Ltmp2011:
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB33_2:
Ltmp2012:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB33_6
; %bb.3:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2413:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2414:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2416:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2013:
	str	x19, [sp]
Lloh2417:
	adrp	x2, l__unnamed_cfstring_.932@PAGE
Lloh2418:
	add	x2, x2, l__unnamed_cfstring_.932@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2014:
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
	tbz	x16, #62, Ltmp2332
	brk	#0xc471
Ltmp2332:
	b	_objc_end_catch
LBB33_5:
Ltmp2015:
	mov	x19, x0
	bl	_objc_end_catch
LBB33_6:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2417, Lloh2418
	.loh AdrpLdr	Lloh2415, Lloh2416
	.loh AdrpAdrp	Lloh2413, Lloh2415
	.loh AdrpLdr	Lloh2413, Lloh2414
Lfunc_end21:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception21:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase21-Lttbaseref21
Lttbaseref21:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end21-Lcst_begin21
Lcst_begin21:
	.uleb128 Ltmp2010-Lfunc_begin21         ; >> Call Site 1 <<
	.uleb128 Ltmp2011-Ltmp2010              ;   Call between Ltmp2010 and Ltmp2011
	.uleb128 Ltmp2012-Lfunc_begin21         ;     jumps to Ltmp2012
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp2011-Lfunc_begin21         ; >> Call Site 2 <<
	.uleb128 Ltmp2013-Ltmp2011              ;   Call between Ltmp2011 and Ltmp2013
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2013-Lfunc_begin21         ; >> Call Site 3 <<
	.uleb128 Ltmp2014-Ltmp2013              ;   Call between Ltmp2013 and Ltmp2014
	.uleb128 Ltmp2015-Lfunc_begin21         ;     jumps to Ltmp2015
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2014-Lfunc_begin21         ; >> Call Site 4 <<
	.uleb128 Lfunc_end21-Ltmp2014           ;   Call between Ltmp2014 and Lfunc_end21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end21:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2333:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2333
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
	b.ne	LBB34_28
; %bb.1:
Lloh2419:
	adrp	x0, _gLock@PAGE
Lloh2420:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	cbz	w20, LBB34_4
; %bb.2:
Lloh2421:
	adrp	x8, _gShared@PAGE+208
Lloh2422:
	ldr	w8, [x8, _gShared@PAGEOFF+208]
	cmp	w8, w20
	b.eq	LBB34_4
; %bb.3:
Lloh2423:
	adrp	x0, _gLock@PAGE
Lloh2424:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB34_28
LBB34_4:
Lloh2425:
	adrp	x21, _gShared@PAGE
Lloh2426:
	add	x21, x21, _gShared@PAGEOFF
	ldp	w24, w28, [x21, #56]
	ldr	w27, [x21, #4]
	mov	x0, x21
	bl	_tsp_gate_force_end
	str	xzr, [x21, #56]
	ldr	w8, [x21, #208]
	add	w8, w8, #1
	str	w8, [x21, #208]
Lloh2427:
	adrp	x0, _gLock@PAGE
Lloh2428:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	bl	_tsp_fast_timer_stop
Lloh2429:
	adrp	x22, _gMachine@PAGE
Lloh2430:
	add	x22, x22, _gMachine@PAGEOFF
	mov	x0, x22
	bl	_tsp_machine_spamming
	mov	x21, x0
	ldr	w25, [x22]
	mov	x0, x22
	bl	_tsp_machine_end
	cmp	w0, #0
	cset	w23, ne
	adrp	x8, _gPendingDown@PAGE
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.946@PAGE
	cbnz	w0, LBB34_6
; %bb.5:
	ldrb	w9, [x8, _gPendingDown@PAGEOFF]
	cbz	w9, LBB34_9
LBB34_6:
Lloh2431:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh2432:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh2433:
	ldr	w9, [x9]
Lloh2434:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh2435:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh2436:
	ldr	w10, [x10]
	cmp	w9, #0
	ccmp	w10, #0, #4, ne
	b.ne	LBB34_8
; %bb.7:
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
	b	LBB34_9
LBB34_8:
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
Lloh2437:
	adrp	x8, l__unnamed_cfstring_.949@PAGE
Lloh2438:
	add	x8, x8, l__unnamed_cfstring_.949@PAGEOFF
	csel	x0, x8, x19, eq
	bl	_tsp_release_pending
LBB34_9:
	mov	w8, #0                          ; =0x0
	cbnz	w28, LBB34_13
; %bb.10:
	cbnz	w21, LBB34_13
; %bb.11:
	cmp	w25, #4
	b.eq	LBB34_13
; %bb.12:
Lloh2439:
	adrp	x8, _gMachine@PAGE+120
Lloh2440:
	ldr	x8, [x8, _gMachine@PAGEOFF+120]
Lloh2441:
	adrp	x9, _gSessionStartDowns@PAGE
Lloh2442:
	ldr	x9, [x9, _gSessionStartDowns@PAGEOFF]
	cmp	x8, x9
	cset	w8, le
LBB34_13:
	cbz	w24, LBB34_19
; %bb.14:
Lloh2443:
	adrp	x8, _gDrags@PAGE
	ldr	x9, [x8, _gDrags@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDrags@PAGEOFF]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2444:
	adrp	x8, _gButtonNatX@PAGE
Lloh2445:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh2446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2447:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2016:
	str	d0, [sp]
Lloh2448:
	adrp	x2, l__unnamed_cfstring_.786@PAGE
Lloh2449:
	add	x2, x2, l__unnamed_cfstring_.786@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2017:
; %bb.15:
Ltmp2018:
	mov	x22, x0
Lloh2450:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2451:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2452:
	adrp	x1, l__unnamed_cfstring_.219@PAGE
Lloh2453:
	add	x1, x1, l__unnamed_cfstring_.219@PAGEOFF
	mov	x2, x22
	bl	_prefs_set
Ltmp2019:
; %bb.16:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2454:
	adrp	x8, _gButtonNatY@PAGE
Lloh2455:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp2020:
	str	d0, [sp]
Lloh2456:
	adrp	x2, l__unnamed_cfstring_.786@PAGE
Lloh2457:
	add	x2, x2, l__unnamed_cfstring_.786@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2021:
; %bb.17:
Ltmp2022:
	mov	x21, x0
Lloh2458:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2459:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2460:
	adrp	x1, l__unnamed_cfstring_.222@PAGE
Lloh2461:
	add	x1, x1, l__unnamed_cfstring_.222@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp2023:
; %bb.18:
	mov	x0, x21
	bl	_objc_release
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	bl	_tsp_reset_measurements
	b	LBB34_22
LBB34_19:
	cmp	w20, #0
	eor	w8, w8, #0x1
	csinc	w8, w8, wzr, ne
	tbnz	w8, #0, LBB34_22
; %bb.20:
	cbnz	w27, LBB34_22
; %bb.21:
	adrp	x8, _gShortPresses@PAGE
	ldr	x9, [x8, _gShortPresses@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gShortPresses@PAGEOFF]
LBB34_22:
	ldr	x21, [x26, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #0
Lloh2462:
	adrp	x8, l__unnamed_cfstring_.949@PAGE
Lloh2463:
	add	x8, x8, l__unnamed_cfstring_.949@PAGEOFF
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
Lloh2464:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2465:
	adrp	x8, _gSimulatedUntil@PAGE
	str	xzr, [x8, _gSimulatedUntil@PAGEOFF]
Lloh2466:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2467:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
	bl	_CACurrentMediaTime
	adrp	x8, _gLastStopAt@PAGE
	str	d0, [x8, _gLastStopAt@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh2468:
	adrp	x21, l__unnamed_cfstring_.139@PAGE
Lloh2469:
	add	x21, x21, l__unnamed_cfstring_.139@PAGEOFF
	cbz	x0, LBB34_24
; %bb.23:
Lloh2470:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh2471:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	b	LBB34_25
LBB34_24:
	mov	x0, x21
LBB34_25:
	cmp	w24, #0
	cset	w22, ne
	adrp	x9, _gLastStopReason@PAGE
	ldr	x8, [x9, _gLastStopReason@PAGEOFF]
	str	x0, [x9, _gLastStopReason@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh2472:
	adrp	x9, l__unnamed_cfstring_.952@PAGE
Lloh2473:
	add	x9, x9, l__unnamed_cfstring_.952@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
	bl	_tsp_apply_button_style
	cmp	x19, #0
	csel	x8, x21, x19, eq
Lloh2474:
	adrp	x9, _gTaps@PAGE
Lloh2475:
	ldr	x9, [x9, _gTaps@PAGEOFF]
Lloh2476:
	adrp	x10, _gDowns@PAGE
Lloh2477:
	ldr	x10, [x10, _gDowns@PAGEOFF]
Lloh2478:
	adrp	x11, _gUps@PAGE
Lloh2479:
	ldr	x11, [x11, _gUps@PAGEOFF]
Lloh2480:
	adrp	x12, _gCancels@PAGE
Lloh2481:
	ldr	x12, [x12, _gCancels@PAGEOFF]
	stp	x23, x22, [sp, #48]
	stp	x11, x12, [sp, #32]
	stp	x9, x10, [sp, #16]
Lloh2482:
	adrp	x0, l__unnamed_cfstring_.955@PAGE
Lloh2483:
	add	x0, x0, l__unnamed_cfstring_.955@PAGEOFF
	stp	x20, x8, [sp]
	bl	_rl_log
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB34_28
; %bb.26:
Lloh2484:
	adrp	x8, _gIdleTimer@PAGE
Lloh2485:
	ldr	x8, [x8, _gIdleTimer@PAGEOFF]
	cbnz	x8, LBB34_28
; %bb.27:
	bl	_tsp_idle_timer_start
LBB34_28:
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
	tbz	x16, #62, Ltmp2334
	brk	#0xc471
Ltmp2334:
	b	_objc_release
LBB34_29:
Ltmp2024:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB34_22
	.loh AdrpAdd	Lloh2419, Lloh2420
	.loh AdrpLdr	Lloh2421, Lloh2422
	.loh AdrpAdd	Lloh2423, Lloh2424
	.loh AdrpAdd	Lloh2429, Lloh2430
	.loh AdrpAdd	Lloh2427, Lloh2428
	.loh AdrpAdd	Lloh2425, Lloh2426
	.loh AdrpLdrGotLdr	Lloh2434, Lloh2435, Lloh2436
	.loh AdrpLdrGotLdr	Lloh2431, Lloh2432, Lloh2433
	.loh AdrpAdd	Lloh2437, Lloh2438
	.loh AdrpLdr	Lloh2441, Lloh2442
	.loh AdrpLdr	Lloh2439, Lloh2440
	.loh AdrpAdd	Lloh2448, Lloh2449
	.loh AdrpLdr	Lloh2446, Lloh2447
	.loh AdrpAdrp	Lloh2444, Lloh2446
	.loh AdrpLdr	Lloh2444, Lloh2445
	.loh AdrpAdrp	Lloh2443, Lloh2444
	.loh AdrpAdd	Lloh2452, Lloh2453
	.loh AdrpAdd	Lloh2450, Lloh2451
	.loh AdrpAdd	Lloh2456, Lloh2457
	.loh AdrpLdr	Lloh2454, Lloh2455
	.loh AdrpAdd	Lloh2460, Lloh2461
	.loh AdrpAdd	Lloh2458, Lloh2459
	.loh AdrpAdd	Lloh2468, Lloh2469
	.loh AdrpAdrp	Lloh2466, Lloh2467
	.loh AdrpAdrp	Lloh2465, Lloh2466
	.loh AdrpAdrp	Lloh2464, Lloh2465
	.loh AdrpAdd	Lloh2462, Lloh2463
	.loh AdrpLdr	Lloh2470, Lloh2471
	.loh AdrpAdd	Lloh2482, Lloh2483
	.loh AdrpLdr	Lloh2480, Lloh2481
	.loh AdrpLdr	Lloh2478, Lloh2479
	.loh AdrpLdr	Lloh2476, Lloh2477
	.loh AdrpLdr	Lloh2474, Lloh2475
	.loh AdrpAdd	Lloh2472, Lloh2473
	.loh AdrpLdr	Lloh2484, Lloh2485
Lfunc_end22:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table34:
Lexception22:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase22-Lttbaseref22
Lttbaseref22:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end22-Lcst_begin22
Lcst_begin22:
	.uleb128 Lfunc_begin22-Lfunc_begin22    ; >> Call Site 1 <<
	.uleb128 Ltmp2016-Lfunc_begin22         ;   Call between Lfunc_begin22 and Ltmp2016
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2016-Lfunc_begin22         ; >> Call Site 2 <<
	.uleb128 Ltmp2019-Ltmp2016              ;   Call between Ltmp2016 and Ltmp2019
	.uleb128 Ltmp2024-Lfunc_begin22         ;     jumps to Ltmp2024
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp2019-Lfunc_begin22         ; >> Call Site 3 <<
	.uleb128 Ltmp2020-Ltmp2019              ;   Call between Ltmp2019 and Ltmp2020
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2020-Lfunc_begin22         ; >> Call Site 4 <<
	.uleb128 Ltmp2023-Ltmp2020              ;   Call between Ltmp2020 and Ltmp2023
	.uleb128 Ltmp2024-Lfunc_begin22         ;     jumps to Ltmp2024
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp2023-Lfunc_begin22         ; >> Call Site 5 <<
	.uleb128 Lfunc_end22-Ltmp2023           ;   Call between Ltmp2023 and Lfunc_end22
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end22:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2335:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2335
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
Lloh2486:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2487:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	swpal	wzr, w8, [x8]
	cbz	w8, LBB37_10
; %bb.1:
Lloh2488:
	adrp	x19, _gLock@PAGE
Lloh2489:
	add	x19, x19, _gLock@PAGEOFF
Lloh2490:
	adrp	x26, _gShared@PAGE+128
Lloh2491:
	add	x26, x26, _gShared@PAGEOFF+128
	adrp	x27, _gRotation@PAGE
	adrp	x28, _gNatW@PAGE
	adrp	x23, _gNatH@PAGE
	adrp	x24, _gButtonUy@PAGE
Lloh2492:
	adrp	x20, _gButtonNatX@PAGE
Lloh2493:
	add	x20, x20, _gButtonNatX@PAGEOFF
	adrp	x22, _gHasSavedPos@PAGE
	mov	w25, #1                         ; =0x1
Lloh2494:
	adrp	x21, _gButtonNatY@PAGE
Lloh2495:
	add	x21, x21, _gButtonNatY@PAGEOFF
LBB37_2:                                ; =>This Inner Loop Header: Depth=1
Lloh2496:
	adrp	x8, _gButtonWin@PAGE
Lloh2497:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
Lloh2498:
	adrp	x9, _gButtonView@PAGE
Lloh2499:
	ldr	x9, [x9, _gButtonView@PAGEOFF]
	adrp	x10, _gHaveGeometry@PAGE
	ldrb	w10, [x10, _gHaveGeometry@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	w10, #0, #4, ne
	b.eq	LBB37_10
; %bb.3:                                ;   in Loop: Header=BB37_2 Depth=1
	stp	xzr, xzr, [sp, #32]
Ltmp2025:
	mov	x0, x19
	bl	_pthread_mutex_lock
Ltmp2026:
; %bb.4:                                ;   in Loop: Header=BB37_2 Depth=1
	ldp	d0, d1, [x26]
	stp	d1, d0, [sp, #32]
Ltmp2027:
	mov	x0, x19
	bl	_pthread_mutex_unlock
Ltmp2028:
; %bb.5:                                ;   in Loop: Header=BB37_2 Depth=1
	stp	xzr, xzr, [sp, #16]
	ldr	w0, [x27, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp2030:
	add	x1, sp, #24
	add	x2, sp, #16
	bl	_ti_logical_size
Ltmp2031:
; %bb.6:                                ;   in Loop: Header=BB37_2 Depth=1
	ldp	d1, d0, [sp, #32]
	ldp	d3, d2, [sp, #16]
Lloh2500:
	adrp	x8, _gCfg@PAGE
Lloh2501:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp2032:
	add	x0, sp, #40
	add	x1, sp, #32
	bl	_tsp_clamp_button_center
Ltmp2033:
; %bb.7:                                ;   in Loop: Header=BB37_2 Depth=1
	ldp	d3, d2, [sp, #32]
	adrp	x8, _gButtonUx@PAGE
	str	d2, [x8, _gButtonUx@PAGEOFF]
	str	d3, [x24, _gButtonUy@PAGEOFF]
	ldr	w0, [x27, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp2034:
	mov	x1, x20
	mov	x2, x21
	bl	_ti_logical_to_natural
Ltmp2035:
; %bb.8:                                ;   in Loop: Header=BB37_2 Depth=1
	strb	w25, [x22, _gHasSavedPos@PAGEOFF]
Ltmp2036:
	bl	_tsp_layout_button
Ltmp2037:
; %bb.9:                                ;   in Loop: Header=BB37_2 Depth=1
Lloh2502:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2503:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	swpal	wzr, w8, [x8]
	cbnz	w8, LBB37_2
LBB37_10:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB37_11:
Ltmp2029:
	b	LBB37_13
LBB37_12:
Ltmp2038:
LBB37_13:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB37_17
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2504:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2505:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2507:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2039:
	str	x19, [sp]
Lloh2508:
	adrp	x2, l__unnamed_cfstring_.944@PAGE
Lloh2509:
	add	x2, x2, l__unnamed_cfstring_.944@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2040:
; %bb.15:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB37_10
LBB37_16:
Ltmp2041:
	mov	x19, x0
	bl	_objc_end_catch
LBB37_17:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2486, Lloh2487
	.loh AdrpAdd	Lloh2494, Lloh2495
	.loh AdrpAdd	Lloh2492, Lloh2493
	.loh AdrpAdd	Lloh2490, Lloh2491
	.loh AdrpAdd	Lloh2488, Lloh2489
	.loh AdrpLdr	Lloh2498, Lloh2499
	.loh AdrpLdr	Lloh2496, Lloh2497
	.loh AdrpLdr	Lloh2500, Lloh2501
	.loh AdrpAdd	Lloh2502, Lloh2503
	.loh AdrpAdd	Lloh2508, Lloh2509
	.loh AdrpLdr	Lloh2506, Lloh2507
	.loh AdrpAdrp	Lloh2504, Lloh2506
	.loh AdrpLdr	Lloh2504, Lloh2505
Lfunc_end23:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table37:
Lexception23:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase23-Lttbaseref23
Lttbaseref23:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end23-Lcst_begin23
Lcst_begin23:
	.uleb128 Ltmp2025-Lfunc_begin23         ; >> Call Site 1 <<
	.uleb128 Ltmp2028-Ltmp2025              ;   Call between Ltmp2025 and Ltmp2028
	.uleb128 Ltmp2029-Lfunc_begin23         ;     jumps to Ltmp2029
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2030-Lfunc_begin23         ; >> Call Site 2 <<
	.uleb128 Ltmp2037-Ltmp2030              ;   Call between Ltmp2030 and Ltmp2037
	.uleb128 Ltmp2038-Lfunc_begin23         ;     jumps to Ltmp2038
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2037-Lfunc_begin23         ; >> Call Site 3 <<
	.uleb128 Ltmp2039-Ltmp2037              ;   Call between Ltmp2037 and Ltmp2039
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2039-Lfunc_begin23         ; >> Call Site 4 <<
	.uleb128 Ltmp2040-Ltmp2039              ;   Call between Ltmp2039 and Ltmp2040
	.uleb128 Ltmp2041-Lfunc_begin23         ;     jumps to Ltmp2041
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2040-Lfunc_begin23         ; >> Call Site 5 <<
	.uleb128 Lfunc_end23-Ltmp2040           ;   Call between Ltmp2040 and Lfunc_end23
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
Ltmp2336:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2336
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
	cbz	x0, LBB38_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFastTimer@PAGEOFF]
	str	xzr, [x19, _gFastTimer@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2337
	brk	#0xc471
Ltmp2337:
	b	_objc_release
LBB38_2:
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
Lloh2510:
	adrp	x0, _gMachine@PAGE
Lloh2511:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	adrp	x8, _gPendingDown@PAGE
	ldrb	w27, [x8, _gPendingDown@PAGEOFF]
	tbnz	w27, #0, LBB39_2
; %bb.1:
	cbz	w0, LBB39_28
LBB39_2:
Lloh2512:
	adrp	x9, _gPendingUx@PAGE
Lloh2513:
	ldr	d8, [x9, _gPendingUx@PAGEOFF]
Lloh2514:
	adrp	x9, _gPendingUy@PAGE
Lloh2515:
	ldr	d9, [x9, _gPendingUy@PAGEOFF]
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Ltmp2042:
Lloh2516:
	adrp	x0, l__unnamed_cfstring_.862@PAGE
Lloh2517:
	add	x0, x0, l__unnamed_cfstring_.862@PAGEOFF
Lloh2518:
	adrp	x2, l__unnamed_cfstring_.571@PAGE
Lloh2519:
	add	x2, x2, l__unnamed_cfstring_.571@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2043:
; %bb.3:
	mov	x20, x0
Lloh2520:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2521:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp2044:
Lloh2522:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2523:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2045:
; %bb.4:
	mov	x21, x0
Lloh2524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2525:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp2046:
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2047:
; %bb.5:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB39_7
; %bb.6:
	mov	x21, #0                         ; =0x0
	mov	w23, #1                         ; =0x1
	b	LBB39_25
LBB39_7:
Ltmp2048:
Lloh2526:
	adrp	x2, l__unnamed_cfstring_.645@PAGE
Lloh2527:
	add	x2, x2, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2049:
; %bb.8:
	mov	x22, x0
Lloh2528:
	adrp	x8, l__unnamed_cfstring_.958@PAGE
Lloh2529:
	add	x8, x8, l__unnamed_cfstring_.958@PAGEOFF
	cmp	x0, #0
	csel	x21, x8, x0, eq
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x22
	bl	_objc_release
Ltmp2051:
Lloh2530:
	adrp	x0, l__unnamed_cfstring_.961@PAGE
Lloh2531:
	add	x0, x0, l__unnamed_cfstring_.961@PAGEOFF
Lloh2532:
	adrp	x2, l__unnamed_cfstring_.571@PAGE
Lloh2533:
	add	x2, x2, l__unnamed_cfstring_.571@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2052:
; %bb.9:
Ltmp2053:
	mov	x22, x0
Lloh2534:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2535:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2054:
; %bb.10:
Ltmp2055:
	mov	x24, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2056:
; %bb.11:
	mov	x26, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w26, #0, LBB39_13
; %bb.12:
	mov	w23, #1                         ; =0x1
	b	LBB39_24
LBB39_13:
Ltmp2057:
Lloh2536:
	adrp	x2, l__unnamed_cfstring_.645@PAGE
Lloh2537:
	add	x2, x2, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2058:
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
Ltmp2060:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2061:
; %bb.15:
Ltmp2062:
	mov	x22, x0
Lloh2538:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2539:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2063:
; %bb.16:
Ltmp2064:
	mov	x21, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2065:
; %bb.17:
	mov	x25, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w25, LBB39_19
; %bb.18:
	adrp	x8, _gResidualReleases@PAGE
	ldr	x9, [x8, _gResidualReleases@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gResidualReleases@PAGEOFF]
	mov	w23, #1                         ; =0x1
	b	LBB39_23
LBB39_19:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Ltmp2067:
Lloh2540:
	adrp	x2, l__unnamed_cfstring_.645@PAGE
Lloh2541:
	add	x2, x2, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2068:
; %bb.20:
	mov	x23, x0
Lloh2542:
	adrp	x8, l__unnamed_cfstring_.964@PAGE
Lloh2543:
	add	x8, x8, l__unnamed_cfstring_.964@PAGEOFF
	cmp	x0, #0
	csel	x21, x8, x0, eq
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x23
	bl	_objc_release
Lloh2544:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2545:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2546:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2547:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x23, x8, x19, eq
Lloh2548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2549:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2069:
	stp	x24, x21, [sp, #8]
	str	x23, [sp]
Lloh2550:
	adrp	x2, l__unnamed_cfstring_.967@PAGE
Lloh2551:
	add	x2, x2, l__unnamed_cfstring_.967@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2070:
; %bb.21:
	adrp	x25, _gLastError@PAGE
	ldr	x8, [x25, _gLastError@PAGEOFF]
	str	x0, [x25, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x25, _gLastError@PAGEOFF]
Ltmp2071:
	stp	x23, x8, [sp]
Lloh2552:
	adrp	x0, l__unnamed_cfstring_.970@PAGE
Lloh2553:
	add	x0, x0, l__unnamed_cfstring_.970@PAGEOFF
	bl	_rl_log
Ltmp2072:
; %bb.22:
	mov	x0, x21
	bl	_objc_release
	mov	w23, #0                         ; =0x0
LBB39_23:
	mov	x21, x24
LBB39_24:
	mov	x0, x22
	bl	_objc_release
LBB39_25:
	mov	x0, x20
	bl	_objc_release
	and	w8, w27, w23
	cmp	w8, #1
	b.ne	LBB39_27
; %bb.26:
Lloh2554:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh2555:
	adrp	x8, _gCancels@PAGE
	ldr	x9, [x8, _gCancels@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gCancels@PAGEOFF]
Lloh2556:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2557:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh2558:
	adrp	x0, l__unnamed_cfstring_.979@PAGE
Lloh2559:
	add	x0, x0, l__unnamed_cfstring_.979@PAGEOFF
	bl	_rl_log
LBB39_27:
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
	mov	x0, x21
	bl	_objc_release
LBB39_28:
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
	tbz	x16, #62, Ltmp2338
	brk	#0xc471
Ltmp2338:
	b	_objc_release
LBB39_29:
Ltmp2073:
	b	LBB39_31
LBB39_30:
Ltmp2066:
LBB39_31:
	mov	x20, x0
	mov	x21, x24
	b	LBB39_34
LBB39_32:
Ltmp2059:
	mov	x20, x0
	b	LBB39_34
LBB39_33:
Ltmp2050:
	mov	x20, x0
	mov	x21, #0                         ; =0x0
LBB39_34:
	cmp	w1, #1
	b.ne	LBB39_39
; %bb.35:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2560:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh2561:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2562:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2563:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2564:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Lloh2565:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2566:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2074:
	stp	x8, x20, [sp]
Lloh2567:
	adrp	x2, l__unnamed_cfstring_.973@PAGE
Lloh2568:
	add	x2, x2, l__unnamed_cfstring_.973@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2075:
; %bb.36:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2076:
	str	x20, [sp]
Lloh2569:
	adrp	x0, l__unnamed_cfstring_.976@PAGE
Lloh2570:
	add	x0, x0, l__unnamed_cfstring_.976@PAGEOFF
	bl	_rl_log
Ltmp2077:
; %bb.37:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB39_27
LBB39_38:
Ltmp2078:
	mov	x20, x0
	bl	_objc_end_catch
LBB39_39:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2510, Lloh2511
	.loh AdrpAdd	Lloh2518, Lloh2519
	.loh AdrpAdd	Lloh2516, Lloh2517
	.loh AdrpLdr	Lloh2514, Lloh2515
	.loh AdrpAdrp	Lloh2512, Lloh2514
	.loh AdrpLdr	Lloh2512, Lloh2513
	.loh AdrpAdd	Lloh2522, Lloh2523
	.loh AdrpLdr	Lloh2520, Lloh2521
	.loh AdrpLdr	Lloh2524, Lloh2525
	.loh AdrpAdd	Lloh2526, Lloh2527
	.loh AdrpAdd	Lloh2532, Lloh2533
	.loh AdrpAdd	Lloh2530, Lloh2531
	.loh AdrpAdd	Lloh2528, Lloh2529
	.loh AdrpAdd	Lloh2534, Lloh2535
	.loh AdrpAdd	Lloh2536, Lloh2537
	.loh AdrpAdd	Lloh2538, Lloh2539
	.loh AdrpAdd	Lloh2540, Lloh2541
	.loh AdrpAdd	Lloh2550, Lloh2551
	.loh AdrpLdr	Lloh2548, Lloh2549
	.loh AdrpAdd	Lloh2546, Lloh2547
	.loh AdrpAdrp	Lloh2544, Lloh2546
	.loh AdrpLdr	Lloh2544, Lloh2545
	.loh AdrpAdd	Lloh2542, Lloh2543
	.loh AdrpAdd	Lloh2552, Lloh2553
	.loh AdrpAdd	Lloh2558, Lloh2559
	.loh AdrpAdd	Lloh2556, Lloh2557
	.loh AdrpAdrp	Lloh2555, Lloh2556
	.loh AdrpAdrp	Lloh2554, Lloh2555
	.loh AdrpAdd	Lloh2567, Lloh2568
	.loh AdrpLdr	Lloh2565, Lloh2566
	.loh AdrpAdd	Lloh2563, Lloh2564
	.loh AdrpAdrp	Lloh2561, Lloh2563
	.loh AdrpLdr	Lloh2561, Lloh2562
	.loh AdrpAdrp	Lloh2560, Lloh2561
	.loh AdrpAdd	Lloh2569, Lloh2570
Lfunc_end24:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table39:
Lexception24:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase24-Lttbaseref24
Lttbaseref24:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end24-Lcst_begin24
Lcst_begin24:
	.uleb128 Lfunc_begin24-Lfunc_begin24    ; >> Call Site 1 <<
	.uleb128 Ltmp2042-Lfunc_begin24         ;   Call between Lfunc_begin24 and Ltmp2042
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2042-Lfunc_begin24         ; >> Call Site 2 <<
	.uleb128 Ltmp2047-Ltmp2042              ;   Call between Ltmp2042 and Ltmp2047
	.uleb128 Ltmp2050-Lfunc_begin24         ;     jumps to Ltmp2050
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2047-Lfunc_begin24         ; >> Call Site 3 <<
	.uleb128 Ltmp2048-Ltmp2047              ;   Call between Ltmp2047 and Ltmp2048
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2048-Lfunc_begin24         ; >> Call Site 4 <<
	.uleb128 Ltmp2049-Ltmp2048              ;   Call between Ltmp2048 and Ltmp2049
	.uleb128 Ltmp2050-Lfunc_begin24         ;     jumps to Ltmp2050
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2049-Lfunc_begin24         ; >> Call Site 5 <<
	.uleb128 Ltmp2051-Ltmp2049              ;   Call between Ltmp2049 and Ltmp2051
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2051-Lfunc_begin24         ; >> Call Site 6 <<
	.uleb128 Ltmp2056-Ltmp2051              ;   Call between Ltmp2051 and Ltmp2056
	.uleb128 Ltmp2059-Lfunc_begin24         ;     jumps to Ltmp2059
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2056-Lfunc_begin24         ; >> Call Site 7 <<
	.uleb128 Ltmp2057-Ltmp2056              ;   Call between Ltmp2056 and Ltmp2057
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2057-Lfunc_begin24         ; >> Call Site 8 <<
	.uleb128 Ltmp2058-Ltmp2057              ;   Call between Ltmp2057 and Ltmp2058
	.uleb128 Ltmp2059-Lfunc_begin24         ;     jumps to Ltmp2059
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2058-Lfunc_begin24         ; >> Call Site 9 <<
	.uleb128 Ltmp2060-Ltmp2058              ;   Call between Ltmp2058 and Ltmp2060
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2060-Lfunc_begin24         ; >> Call Site 10 <<
	.uleb128 Ltmp2065-Ltmp2060              ;   Call between Ltmp2060 and Ltmp2065
	.uleb128 Ltmp2066-Lfunc_begin24         ;     jumps to Ltmp2066
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2065-Lfunc_begin24         ; >> Call Site 11 <<
	.uleb128 Ltmp2067-Ltmp2065              ;   Call between Ltmp2065 and Ltmp2067
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2067-Lfunc_begin24         ; >> Call Site 12 <<
	.uleb128 Ltmp2068-Ltmp2067              ;   Call between Ltmp2067 and Ltmp2068
	.uleb128 Ltmp2073-Lfunc_begin24         ;     jumps to Ltmp2073
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2068-Lfunc_begin24         ; >> Call Site 13 <<
	.uleb128 Ltmp2069-Ltmp2068              ;   Call between Ltmp2068 and Ltmp2069
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2069-Lfunc_begin24         ; >> Call Site 14 <<
	.uleb128 Ltmp2070-Ltmp2069              ;   Call between Ltmp2069 and Ltmp2070
	.uleb128 Ltmp2073-Lfunc_begin24         ;     jumps to Ltmp2073
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2070-Lfunc_begin24         ; >> Call Site 15 <<
	.uleb128 Ltmp2071-Ltmp2070              ;   Call between Ltmp2070 and Ltmp2071
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2071-Lfunc_begin24         ; >> Call Site 16 <<
	.uleb128 Ltmp2072-Ltmp2071              ;   Call between Ltmp2071 and Ltmp2072
	.uleb128 Ltmp2073-Lfunc_begin24         ;     jumps to Ltmp2073
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2072-Lfunc_begin24         ; >> Call Site 17 <<
	.uleb128 Ltmp2074-Ltmp2072              ;   Call between Ltmp2072 and Ltmp2074
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2074-Lfunc_begin24         ; >> Call Site 18 <<
	.uleb128 Ltmp2075-Ltmp2074              ;   Call between Ltmp2074 and Ltmp2075
	.uleb128 Ltmp2078-Lfunc_begin24         ;     jumps to Ltmp2078
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2075-Lfunc_begin24         ; >> Call Site 19 <<
	.uleb128 Ltmp2076-Ltmp2075              ;   Call between Ltmp2075 and Ltmp2076
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2076-Lfunc_begin24         ; >> Call Site 20 <<
	.uleb128 Ltmp2077-Ltmp2076              ;   Call between Ltmp2076 and Ltmp2077
	.uleb128 Ltmp2078-Lfunc_begin24         ;     jumps to Ltmp2078
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2077-Lfunc_begin24         ; >> Call Site 21 <<
	.uleb128 Lfunc_end24-Ltmp2077           ;   Call between Ltmp2077 and Lfunc_end24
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
Ltmp2339:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2339
Lttbase24:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_sync_pass_through
_tsp_sync_pass_through:                 ; @tsp_sync_pass_through
Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception25
; %bb.0:
	pacibsp
	sub	sp, sp, #112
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
	mov	x19, x1
	mov	x20, x0
	mov	x0, x1
	bl	_objc_retain
Lloh2571:
	adrp	x0, _gLock@PAGE
Lloh2572:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	cbz	w20, LBB40_7
; %bb.1:
Lloh2573:
	adrp	x8, _gShared@PAGE+4
Lloh2574:
	add	x8, x8, _gShared@PAGEOFF+4
	mov	w21, #1                         ; =0x1
	str	w21, [x8, #4]
	adrp	x9, _gSimulated@PAGE
	ldrb	w9, [x9, _gSimulated@PAGEOFF]
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w8, ne
	orr	w8, w9, w8
	and	w20, w8, #0x1
Lloh2575:
	adrp	x0, _gLock@PAGE
Lloh2576:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh2577:
	adrp	x8, _gPassThrough@PAGE
Lloh2578:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	w21, [x8]
	adrp	x21, _gButtonWin@PAGE
	ldr	x0, [x21, _gButtonWin@PAGEOFF]
	cbz	x0, LBB40_6
; %bb.2:
Lloh2579:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.981@PAGE
Lloh2580:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.981@PAGEOFF]
Ltmp2086:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2087:
LBB40_3:
	adrp	x8, _gWindowInteractionDisabled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gWindowInteractionDisabled@PAGEOFF]
	cbz	w20, LBB40_6
; %bb.4:
	ldr	x0, [x21, _gButtonWin@PAGEOFF]
Lloh2581:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.983@PAGE
Lloh2582:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.983@PAGEOFF]
Ltmp2089:
	mov	w21, #1                         ; =0x1
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2090:
LBB40_5:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	strb	w21, [x8, _gPassThroughWindowHidden@PAGEOFF]
LBB40_6:
	mov	w0, #1                          ; =0x1
	bl	_tsp_remote_set_passthrough
                                        ; kill: def $w0 killed $w0 def $x0
Lloh2583:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2584:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x9, x8, x19, eq
	adrp	x10, _gPassThroughWindowHidden@PAGE
	ldrb	w10, [x10, _gPassThroughWindowHidden@PAGEOFF]
	adrp	x11, _gWindowInteractionDisabled@PAGE
	ldrb	w11, [x11, _gWindowInteractionDisabled@PAGEOFF]
	adrp	x12, _gRemoteClassOk@PAGE
	ldrb	w12, [x12, _gRemoteClassOk@PAGEOFF]
	adrp	x13, _gRemotePassThroughOn@PAGE
	ldrb	w13, [x13, _gRemotePassThroughOn@PAGEOFF]
Lloh2585:
	adrp	x14, _gRemotePassThroughError@PAGE
Lloh2586:
	ldr	x14, [x14, _gRemotePassThroughError@PAGEOFF]
	cmp	x14, #0
	csel	x8, x8, x14, eq
	stp	x0, x8, [sp, #48]
	stp	x12, x13, [sp, #32]
	stp	x10, x11, [sp, #16]
Lloh2587:
	adrp	x0, l__unnamed_cfstring_.986@PAGE
Lloh2588:
	add	x0, x0, l__unnamed_cfstring_.986@PAGEOFF
	stp	x9, x20, [sp]
	b	LBB40_27
LBB40_7:
Lloh2589:
	adrp	x8, _gShared@PAGE
Lloh2590:
	add	x8, x8, _gShared@PAGEOFF
	ldp	w9, w8, [x8]
	orr	w8, w9, w8
	cbnz	w8, LBB40_9
; %bb.8:
	adrp	x8, _gShared@PAGE+8
	str	wzr, [x8, _gShared@PAGEOFF+8]
LBB40_9:
Lloh2591:
	adrp	x0, _gLock@PAGE
Lloh2592:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh2593:
	adrp	x8, _gPassThrough@PAGE
Lloh2594:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
	adrp	x8, _gRemoteHitSaved@PAGE
	ldrb	w8, [x8, _gRemoteHitSaved@PAGEOFF]
	tbnz	w8, #0, LBB40_11
; %bb.10:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	cbz	w8, LBB40_12
LBB40_11:
	mov	w0, #0                          ; =0x0
	bl	_tsp_remote_set_passthrough
LBB40_12:
	adrp	x21, _gButtonWin@PAGE
	ldr	x0, [x21, _gButtonWin@PAGEOFF]
	adrp	x20, _gEnabledPref@PAGE
	cbz	x0, LBB40_20
; %bb.13:
	adrp	x22, _gWindowInteractionDisabled@PAGE
	ldrb	w8, [x22, _gWindowInteractionDisabled@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB40_16
; %bb.14:
Lloh2595:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.981@PAGE
Lloh2596:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.981@PAGEOFF]
Ltmp2079:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2080:
; %bb.15:
	strb	wzr, [x22, _gWindowInteractionDisabled@PAGEOFF]
LBB40_16:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	ldrb	w9, [x8, _gPassThroughWindowHidden@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB40_23
; %bb.17:
	strb	wzr, [x8, _gPassThroughWindowHidden@PAGEOFF]
	ldrb	w8, [x20, _gEnabledPref@PAGEOFF]
	ldr	x0, [x21, _gButtonWin@PAGEOFF]
Lloh2597:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.983@PAGE
Lloh2598:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.983@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB40_21
; %bb.18:
Ltmp2083:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2084:
; %bb.19:
	adrp	x8, _gButtonShown@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gButtonShown@PAGEOFF]
	b	LBB40_23
LBB40_20:
Lloh2599:
	adrp	x8, _gWindowInteractionDisabled@PAGE
	strb	wzr, [x8, _gWindowInteractionDisabled@PAGEOFF]
Lloh2600:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	strb	wzr, [x8, _gPassThroughWindowHidden@PAGEOFF]
	b	LBB40_23
LBB40_21:
Ltmp2081:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2082:
; %bb.22:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
LBB40_23:
	ldr	x8, [x21, _gButtonWin@PAGEOFF]
	cbz	x8, LBB40_26
; %bb.24:
	ldrb	w8, [x20, _gEnabledPref@PAGEOFF]
	tbz	w8, #0, LBB40_26
; %bb.25:
	bl	_tsp_apply_button_style
LBB40_26:
Lloh2601:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2602:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh2603:
	adrp	x0, l__unnamed_cfstring_.989@PAGE
Lloh2604:
	add	x0, x0, l__unnamed_cfstring_.989@PAGEOFF
LBB40_27:
	bl	_rl_log
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2340
	brk	#0xc471
Ltmp2340:
	b	_objc_release
LBB40_28:
Ltmp2091:
	cmp	w1, #1
	b.ne	LBB40_34
; %bb.29:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB40_5
LBB40_30:
Ltmp2085:
	cmp	w1, #1
	b.ne	LBB40_34
; %bb.31:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB40_23
LBB40_32:
Ltmp2088:
	cmp	w1, #1
	b.ne	LBB40_34
; %bb.33:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB40_3
LBB40_34:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2571, Lloh2572
	.loh AdrpAdd	Lloh2577, Lloh2578
	.loh AdrpAdd	Lloh2575, Lloh2576
	.loh AdrpAdd	Lloh2573, Lloh2574
	.loh AdrpLdr	Lloh2579, Lloh2580
	.loh AdrpLdr	Lloh2581, Lloh2582
	.loh AdrpAdd	Lloh2587, Lloh2588
	.loh AdrpLdr	Lloh2585, Lloh2586
	.loh AdrpAdd	Lloh2583, Lloh2584
	.loh AdrpAdd	Lloh2589, Lloh2590
	.loh AdrpAdd	Lloh2593, Lloh2594
	.loh AdrpAdd	Lloh2591, Lloh2592
	.loh AdrpLdr	Lloh2595, Lloh2596
	.loh AdrpLdr	Lloh2597, Lloh2598
	.loh AdrpAdrp	Lloh2599, Lloh2600
	.loh AdrpAdd	Lloh2603, Lloh2604
	.loh AdrpAdd	Lloh2601, Lloh2602
Lfunc_end25:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table40:
Lexception25:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase25-Lttbaseref25
Lttbaseref25:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end25-Lcst_begin25
Lcst_begin25:
	.uleb128 Lfunc_begin25-Lfunc_begin25    ; >> Call Site 1 <<
	.uleb128 Ltmp2086-Lfunc_begin25         ;   Call between Lfunc_begin25 and Ltmp2086
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2086-Lfunc_begin25         ; >> Call Site 2 <<
	.uleb128 Ltmp2087-Ltmp2086              ;   Call between Ltmp2086 and Ltmp2087
	.uleb128 Ltmp2088-Lfunc_begin25         ;     jumps to Ltmp2088
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2089-Lfunc_begin25         ; >> Call Site 3 <<
	.uleb128 Ltmp2090-Ltmp2089              ;   Call between Ltmp2089 and Ltmp2090
	.uleb128 Ltmp2091-Lfunc_begin25         ;     jumps to Ltmp2091
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2090-Lfunc_begin25         ; >> Call Site 4 <<
	.uleb128 Ltmp2079-Ltmp2090              ;   Call between Ltmp2090 and Ltmp2079
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2079-Lfunc_begin25         ; >> Call Site 5 <<
	.uleb128 Ltmp2082-Ltmp2079              ;   Call between Ltmp2079 and Ltmp2082
	.uleb128 Ltmp2085-Lfunc_begin25         ;     jumps to Ltmp2085
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp2082-Lfunc_begin25         ; >> Call Site 6 <<
	.uleb128 Lfunc_end25-Ltmp2082           ;   Call between Ltmp2082 and Lfunc_end25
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2341:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2341
Lttbase25:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_apply_button_style
lCPI41_0:
	.quad	0x3fc3333333333333              ; double 0.14999999999999999
lCPI41_1:
	.quad	0x3fe28f5c28f5c28f              ; double 0.57999999999999996
lCPI41_2:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI41_3:
	.quad	0x3fdccccccccccccd              ; double 0.45000000000000001
lCPI41_4:
	.quad	0x3fe8f5c28f5c28f6              ; double 0.78000000000000003
lCPI41_5:
	.quad	0x3fc70a3d70a3d70a              ; double 0.17999999999999999
lCPI41_6:
	.quad	0x3fc47ae147ae147b              ; double 0.16
lCPI41_7:
	.quad	0x3fcc28f5c28f5c29              ; double 0.22
lCPI41_8:
	.quad	0x3fe0a3d70a3d70a4              ; double 0.52000000000000002
lCPI41_9:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI41_10:
	.quad	0x3fe3d70a3d70a3d7              ; double 0.62
lCPI41_11:
	.quad	0x3fc851eb851eb852              ; double 0.19
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_apply_button_style:                ; @tsp_apply_button_style
Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception26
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
	b.ne	LBB41_2
; %bb.1:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #112            ; 16-byte Folded Reload
	retab
LBB41_2:
Lloh2605:
	adrp	x19, _gLock@PAGE
Lloh2606:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2607:
	adrp	x8, _gShared@PAGE
Lloh2608:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w20, [x8]
	ldp	w24, w23, [x8, #56]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh2609:
	adrp	x8, _gCfg@PAGE+8
Lloh2610:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	fmov	d11, #1.00000000
	fcmp	d0, d11
	fcsel	d1, d11, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
Lloh2611:
	adrp	x8, lCPI41_0@PAGE
Lloh2612:
	ldr	d13, [x8, lCPI41_0@PAGEOFF]
	fccmp	d0, d13, #8, le
	fcsel	d12, d13, d1, mi
Lloh2613:
	adrp	x8, _gSpamFault@PAGE
	ldrb	w8, [x8, _gSpamFault@PAGEOFF]
	tbz	w8, #0, LBB41_4
; %bb.3:
Lloh2614:
	adrp	x19, l__unnamed_cfstring_.1069@PAGE
Lloh2615:
	add	x19, x19, l__unnamed_cfstring_.1069@PAGEOFF
Lloh2616:
	adrp	x8, lCPI41_1@PAGE
Lloh2617:
	ldr	d8, [x8, lCPI41_1@PAGEOFF]
Lloh2618:
	adrp	x8, lCPI41_2@PAGE
Lloh2619:
	ldr	d9, [x8, lCPI41_2@PAGEOFF]
	mov.16b	v10, v9
	b	LBB41_10
LBB41_4:
	cbz	w24, LBB41_6
; %bb.5:
Lloh2620:
	adrp	x19, l__unnamed_cfstring_.1072@PAGE
Lloh2621:
	add	x19, x19, l__unnamed_cfstring_.1072@PAGEOFF
Lloh2622:
	adrp	x8, lCPI41_3@PAGE
Lloh2623:
	ldr	d8, [x8, lCPI41_3@PAGEOFF]
Lloh2624:
	adrp	x8, lCPI41_4@PAGE
Lloh2625:
	ldr	d10, [x8, lCPI41_4@PAGEOFF]
Lloh2626:
	adrp	x8, lCPI41_5@PAGE
Lloh2627:
	ldr	d9, [x8, lCPI41_5@PAGEOFF]
	b	LBB41_10
LBB41_6:
	fmov	d9, #1.00000000
Lloh2628:
	adrp	x8, lCPI41_6@PAGE
Lloh2629:
	ldr	d8, [x8, lCPI41_6@PAGEOFF]
Lloh2630:
	adrp	x8, lCPI41_7@PAGE
Lloh2631:
	ldr	d10, [x8, lCPI41_7@PAGEOFF]
	cbnz	w23, LBB41_9
; %bb.7:
Ltmp2092:
Lloh2632:
	adrp	x0, _gMachine@PAGE
Lloh2633:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
Ltmp2093:
; %bb.8:
	cbz	w0, LBB41_16
LBB41_9:
Lloh2634:
	adrp	x19, l__unnamed_cfstring_.1075@PAGE
Lloh2635:
	add	x19, x19, l__unnamed_cfstring_.1075@PAGEOFF
LBB41_10:
	fadd	d0, d12, d13
	fminnm	d0, d0, d11
	cmp	w20, #0
	fcsel	d3, d12, d0, eq
Lloh2636:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGE
Lloh2637:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1079@PAGEOFF]
Lloh2638:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1081@PAGE
Lloh2639:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1081@PAGEOFF]
Ltmp2094:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2095:
; %bb.11:
	mov	x20, x0
	ldr	x0, [x22, _gButtonView@PAGEOFF]
Lloh2640:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGE
Lloh2641:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGEOFF]
Ltmp2096:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp2097:
; %bb.12:
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Lloh2642:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGE
Lloh2643:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGEOFF]
Ltmp2098:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp2099:
; %bb.13:
Lloh2644:
	adrp	x8, _gCfg@PAGE
Lloh2645:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Lloh2646:
	adrp	x8, lCPI41_11@PAGE
Lloh2647:
	ldr	d1, [x8, lCPI41_11@PAGEOFF]
	fmul	d0, d0, d1
	fmov	d1, #26.00000000
	fminnm	d0, d0, d1
	fmov	d1, #11.00000000
	fmaxnm	d0, d0, d1
Lloh2648:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1086@PAGE
Lloh2649:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1086@PAGEOFF]
Lloh2650:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1088@PAGE
Lloh2651:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1088@PAGEOFF]
Ltmp2101:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2102:
; %bb.14:
	mov	x19, x0
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Lloh2652:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1090@PAGE
Lloh2653:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1090@PAGEOFF]
Ltmp2103:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp2104:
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
	tbz	x16, #62, Ltmp2342
	brk	#0xc471
Ltmp2342:
	b	_objc_release
LBB41_16:
	adrp	x8, lCPI41_9@PAGE
	cbz	w20, LBB41_18
; %bb.17:
Lloh2654:
	adrp	x19, l__unnamed_cfstring_.1078@PAGE
Lloh2655:
	add	x19, x19, l__unnamed_cfstring_.1078@PAGEOFF
	ldr	d8, [x8, lCPI41_9@PAGEOFF]
Lloh2656:
	adrp	x8, lCPI41_10@PAGE
Lloh2657:
	ldr	d10, [x8, lCPI41_10@PAGEOFF]
	b	LBB41_10
LBB41_18:
	fmov	d8, #1.00000000
Lloh2658:
	adrp	x19, l__unnamed_cfstring_.1066@PAGE
Lloh2659:
	add	x19, x19, l__unnamed_cfstring_.1066@PAGEOFF
Lloh2660:
	adrp	x9, lCPI41_8@PAGE
Lloh2661:
	ldr	d10, [x9, lCPI41_8@PAGEOFF]
	ldr	d9, [x8, lCPI41_9@PAGEOFF]
	b	LBB41_10
LBB41_19:
Ltmp2105:
	cmp	w1, #1
	b.ne	LBB41_21
	b	LBB41_22
LBB41_20:
Ltmp2100:
LBB41_21:
	cmp	w1, #1
	b.ne	LBB41_23
LBB41_22:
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
	tbz	x16, #62, Ltmp2343
	brk	#0xc471
Ltmp2343:
	b	_objc_end_catch
LBB41_23:
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh2611, Lloh2613
	.loh AdrpLdr	Lloh2611, Lloh2612
	.loh AdrpLdr	Lloh2609, Lloh2610
	.loh AdrpAdd	Lloh2607, Lloh2608
	.loh AdrpAdd	Lloh2605, Lloh2606
	.loh AdrpLdr	Lloh2618, Lloh2619
	.loh AdrpAdrp	Lloh2616, Lloh2618
	.loh AdrpLdr	Lloh2616, Lloh2617
	.loh AdrpAdd	Lloh2614, Lloh2615
	.loh AdrpLdr	Lloh2626, Lloh2627
	.loh AdrpAdrp	Lloh2624, Lloh2626
	.loh AdrpLdr	Lloh2624, Lloh2625
	.loh AdrpAdrp	Lloh2622, Lloh2624
	.loh AdrpLdr	Lloh2622, Lloh2623
	.loh AdrpAdd	Lloh2620, Lloh2621
	.loh AdrpLdr	Lloh2630, Lloh2631
	.loh AdrpAdrp	Lloh2628, Lloh2630
	.loh AdrpLdr	Lloh2628, Lloh2629
	.loh AdrpAdd	Lloh2632, Lloh2633
	.loh AdrpAdd	Lloh2634, Lloh2635
	.loh AdrpLdr	Lloh2638, Lloh2639
	.loh AdrpAdrp	Lloh2636, Lloh2638
	.loh AdrpLdr	Lloh2636, Lloh2637
	.loh AdrpLdr	Lloh2640, Lloh2641
	.loh AdrpLdr	Lloh2642, Lloh2643
	.loh AdrpLdr	Lloh2650, Lloh2651
	.loh AdrpAdrp	Lloh2648, Lloh2650
	.loh AdrpLdr	Lloh2648, Lloh2649
	.loh AdrpAdrp	Lloh2646, Lloh2648
	.loh AdrpLdr	Lloh2646, Lloh2647
	.loh AdrpAdrp	Lloh2644, Lloh2646
	.loh AdrpLdr	Lloh2644, Lloh2645
	.loh AdrpLdr	Lloh2652, Lloh2653
	.loh AdrpLdr	Lloh2656, Lloh2657
	.loh AdrpAdd	Lloh2654, Lloh2655
	.loh AdrpLdr	Lloh2660, Lloh2661
	.loh AdrpAdd	Lloh2658, Lloh2659
Lfunc_end26:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table41:
Lexception26:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase26-Lttbaseref26
Lttbaseref26:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end26-Lcst_begin26
Lcst_begin26:
	.uleb128 Lfunc_begin26-Lfunc_begin26    ; >> Call Site 1 <<
	.uleb128 Ltmp2092-Lfunc_begin26         ;   Call between Lfunc_begin26 and Ltmp2092
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2092-Lfunc_begin26         ; >> Call Site 2 <<
	.uleb128 Ltmp2097-Ltmp2092              ;   Call between Ltmp2092 and Ltmp2097
	.uleb128 Ltmp2100-Lfunc_begin26         ;     jumps to Ltmp2100
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2097-Lfunc_begin26         ; >> Call Site 3 <<
	.uleb128 Ltmp2098-Ltmp2097              ;   Call between Ltmp2097 and Ltmp2098
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2098-Lfunc_begin26         ; >> Call Site 4 <<
	.uleb128 Ltmp2099-Ltmp2098              ;   Call between Ltmp2098 and Ltmp2099
	.uleb128 Ltmp2100-Lfunc_begin26         ;     jumps to Ltmp2100
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2101-Lfunc_begin26         ; >> Call Site 5 <<
	.uleb128 Ltmp2104-Ltmp2101              ;   Call between Ltmp2101 and Ltmp2104
	.uleb128 Ltmp2105-Lfunc_begin26         ;     jumps to Ltmp2105
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2104-Lfunc_begin26         ; >> Call Site 6 <<
	.uleb128 Lfunc_end26-Ltmp2104           ;   Call between Ltmp2104 and Lfunc_end26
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
Ltmp2344:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2344
Lttbase26:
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
Lloh2662:
	adrp	x10, _g_rl_ready@GOTPAGE
Lloh2663:
	ldr	x10, [x10, _g_rl_ready@GOTPAGEOFF]
Lloh2664:
	adrp	x11, _g_inj_ready@GOTPAGE
Lloh2665:
	ldr	x11, [x11, _g_inj_ready@GOTPAGEOFF]
Lloh2666:
	ldr	w10, [x10]
Lloh2667:
	ldr	w11, [x11]
	cmp	x8, #0
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	ccmp	w11, #0, #4, ne
	b.ne	LBB42_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB42_2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2668:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh2669:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x19, LBB42_4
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
Lloh2670:
	adrp	x0, ___block_literal_global.1095@PAGE
Lloh2671:
	add	x0, x0, ___block_literal_global.1095@PAGEOFF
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
	b	LBB42_5
LBB42_4:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh2672:
	adrp	x9, l__unnamed_cfstring_.1093@PAGE
Lloh2673:
	add	x9, x9, l__unnamed_cfstring_.1093@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB42_5:
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2345
	brk	#0xc471
Ltmp2345:
	b	_objc_release
	.loh AdrpLdrGotLdr	Lloh2664, Lloh2665, Lloh2667
	.loh AdrpLdrGotLdr	Lloh2662, Lloh2663, Lloh2666
	.loh AdrpLdrGot	Lloh2668, Lloh2669
	.loh AdrpAdd	Lloh2670, Lloh2671
	.loh AdrpAdd	Lloh2672, Lloh2673
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_remote_set_passthrough
_tsp_remote_set_passthrough:            ; @tsp_remote_set_passthrough
Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception27
; %bb.0:
	pacibsp
	sub	sp, sp, #160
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
	adrp	x8, _gRemoteHitSaved@PAGE
	ldrb	w8, [x8, _gRemoteHitSaved@PAGEOFF]
	adrp	x19, _gRemoteClassOk@PAGE
	tbz	w0, #0, LBB43_18
; %bb.1:
	tbnz	w8, #0, LBB43_3
; %bb.2:
	bl	_tsp_remote_capture
LBB43_3:
	ldrb	w8, [x19, _gRemoteClassOk@PAGEOFF]
	tbz	w8, #0, LBB43_30
; %bb.4:
	bl	_tsp_remote_is_usable
	tbz	w0, #0, LBB43_32
; %bb.5:
Ltmp2129:
Lloh2674:
	adrp	x0, l_.str.990@PAGE
Lloh2675:
	add	x0, x0, l_.str.990@PAGEOFF
	bl	_rl_sel
Ltmp2130:
; %bb.6:
Ltmp2132:
	mov	x20, x0
Lloh2676:
	adrp	x0, l_.str.991@PAGE
Lloh2677:
	add	x0, x0, l_.str.991@PAGEOFF
	bl	_rl_sel
Ltmp2133:
; %bb.7:
Ltmp2135:
	mov	x19, x0
Lloh2678:
	adrp	x0, l_.str.992@PAGE
Lloh2679:
	add	x0, x0, l_.str.992@PAGEOFF
	bl	_rl_cstr
Ltmp2136:
; %bb.8:
Ltmp2138:
	mov	x22, x0
Lloh2680:
	adrp	x0, l_.str.993@PAGE
Lloh2681:
	add	x0, x0, l_.str.993@PAGEOFF
	bl	_rl_cstr
Ltmp2139:
; %bb.9:
	mov	x21, x0
	adrp	x25, _gRemoteWinClass@PAGE
	ldr	x8, [x25, _gRemoteWinClass@PAGEOFF]
	adrp	x24, _gRemoteZeroImp@PAGE
	cbz	x8, LBB43_35
; %bb.10:
	ldr	x9, [x24, _gRemoteZeroImp@PAGEOFF]
Ltmp2141:
	stp	x9, x22, [sp, #16]
	stp	x8, x20, [sp]
Lloh2682:
	adrp	x0, l_.str.994@PAGE
Lloh2683:
	add	x0, x0, l_.str.994@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2142:
; %bb.11:
	mov	x23, x0
	ldr	x8, [x25, _gRemoteWinClass@PAGEOFF]
	ldr	x9, [x24, _gRemoteZeroImp@PAGEOFF]
Ltmp2144:
	stp	x9, x21, [sp, #16]
	stp	x8, x19, [sp]
Lloh2684:
	adrp	x0, l_.str.994@PAGE
Lloh2685:
	add	x0, x0, l_.str.994@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2145:
; %bb.12:
	adrp	x8, _gRemoteWinHitOrig@PAGE
	ldr	x9, [x8, _gRemoteWinHitOrig@PAGEOFF]
	cbnz	x9, LBB43_14
; %bb.13:
	str	x23, [x8, _gRemoteWinHitOrig@PAGEOFF]
LBB43_14:
	adrp	x8, _gRemoteWinInsideOrig@PAGE
	ldr	x9, [x8, _gRemoteWinInsideOrig@PAGEOFF]
	cbnz	x9, LBB43_16
; %bb.15:
	str	x0, [x8, _gRemoteWinInsideOrig@PAGEOFF]
LBB43_16:
	cmp	x23, #0
	ccmp	x0, #0, #4, ne
	cset	w23, ne
Lloh2686:
	adrp	x8, _gRemoteViewClass@PAGE
Lloh2687:
	ldr	x8, [x8, _gRemoteViewClass@PAGEOFF]
	cbnz	x8, LBB43_36
; %bb.17:
Lloh2688:
	adrp	x8, _gRemotePassThroughOn@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2689:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	cbz	w23, LBB43_43
	b	LBB43_60
LBB43_18:
	adrp	x24, _gRemotePassThroughOn@PAGE
	ldrb	w9, [x24, _gRemotePassThroughOn@PAGEOFF]
	and	w8, w8, w9
	cmp	w8, #1
	b.ne	LBB43_29
; %bb.19:
	ldrb	w8, [x19, _gRemoteClassOk@PAGEOFF]
	tbz	w8, #0, LBB43_29
; %bb.20:
	bl	_tsp_remote_is_usable
	tbz	w0, #0, LBB43_34
; %bb.21:
Ltmp2106:
Lloh2690:
	adrp	x0, l_.str.990@PAGE
Lloh2691:
	add	x0, x0, l_.str.990@PAGEOFF
	bl	_rl_sel
Ltmp2107:
; %bb.22:
Ltmp2109:
	mov	x21, x0
Lloh2692:
	adrp	x0, l_.str.991@PAGE
Lloh2693:
	add	x0, x0, l_.str.991@PAGEOFF
	bl	_rl_sel
Ltmp2110:
; %bb.23:
Ltmp2112:
	mov	x20, x0
Lloh2694:
	adrp	x0, l_.str.992@PAGE
Lloh2695:
	add	x0, x0, l_.str.992@PAGEOFF
	bl	_rl_cstr
Ltmp2113:
; %bb.24:
Ltmp2115:
	mov	x23, x0
Lloh2696:
	adrp	x0, l_.str.993@PAGE
Lloh2697:
	add	x0, x0, l_.str.993@PAGEOFF
	bl	_rl_cstr
Ltmp2116:
; %bb.25:
	mov	x22, x0
	adrp	x25, _gRemoteWinClass@PAGE
	ldr	x8, [x25, _gRemoteWinClass@PAGEOFF]
	cbz	x8, LBB43_46
; %bb.26:
Lloh2698:
	adrp	x9, _gRemoteWinHitOrig@PAGE
Lloh2699:
	ldr	x9, [x9, _gRemoteWinHitOrig@PAGEOFF]
	cbz	x9, LBB43_47
; %bb.27:
Ltmp2117:
	stp	x9, x23, [sp, #16]
	stp	x8, x21, [sp]
Lloh2700:
	adrp	x0, l_.str.994@PAGE
Lloh2701:
	add	x0, x0, l_.str.994@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2118:
; %bb.28:
	cmp	x0, #0
	cset	w19, ne
	b	LBB43_48
LBB43_29:
	strb	wzr, [x24, _gRemotePassThroughOn@PAGEOFF]
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	mov	w19, #1                         ; =0x1
	b	LBB43_75
LBB43_30:
Lloh2702:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	wzr, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2703:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	adrp	x20, _gRemotePassThroughError@PAGE
	ldr	x0, [x20, _gRemotePassThroughError@PAGEOFF]
Lloh2704:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh2705:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	bl	_objc_msgSend
	mov	w19, #0                         ; =0x0
	cbnz	x0, LBB43_75
; %bb.31:
	ldr	x0, [x20, _gRemotePassThroughError@PAGEOFF]
Lloh2706:
	adrp	x8, l__unnamed_cfstring_.1006@PAGE
Lloh2707:
	add	x8, x8, l__unnamed_cfstring_.1006@PAGEOFF
	str	x8, [x20, _gRemotePassThroughError@PAGEOFF]
	b	LBB43_33
LBB43_32:
Lloh2708:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	wzr, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2709:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
Lloh2710:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x0, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2711:
	adrp	x9, l__unnamed_cfstring_.1009@PAGE
Lloh2712:
	add	x9, x9, l__unnamed_cfstring_.1009@PAGEOFF
	str	x9, [x8, _gRemotePassThroughError@PAGEOFF]
LBB43_33:
	bl	_objc_release
	mov	w19, #0                         ; =0x0
	b	LBB43_75
LBB43_34:
	mov	w19, #0                         ; =0x0
	strb	wzr, [x24, _gRemotePassThroughOn@PAGEOFF]
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	b	LBB43_75
LBB43_35:
Lloh2713:
	adrp	x8, _gRemoteViewClass@PAGE
Lloh2714:
	ldr	x8, [x8, _gRemoteViewClass@PAGEOFF]
	mov	w23, #1                         ; =0x1
	cbz	x8, LBB43_59
LBB43_36:
	ldr	x9, [x24, _gRemoteZeroImp@PAGEOFF]
Ltmp2147:
	stp	x9, x22, [sp, #16]
	stp	x8, x20, [sp]
Lloh2715:
	adrp	x0, l_.str.994@PAGE
Lloh2716:
	add	x0, x0, l_.str.994@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2148:
; %bb.37:
	mov	x20, x0
Lloh2717:
	adrp	x8, _gRemoteViewClass@PAGE
Lloh2718:
	ldr	x8, [x8, _gRemoteViewClass@PAGEOFF]
	ldr	x9, [x24, _gRemoteZeroImp@PAGEOFF]
Ltmp2150:
	stp	x9, x21, [sp, #16]
	stp	x8, x19, [sp]
Lloh2719:
	adrp	x0, l_.str.994@PAGE
Lloh2720:
	add	x0, x0, l_.str.994@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2151:
; %bb.38:
	adrp	x8, _gRemoteViewHitOrig@PAGE
	ldr	x9, [x8, _gRemoteViewHitOrig@PAGEOFF]
	cbnz	x9, LBB43_40
; %bb.39:
	str	x20, [x8, _gRemoteViewHitOrig@PAGEOFF]
LBB43_40:
	adrp	x8, _gRemoteViewInsideOrig@PAGE
	ldr	x9, [x8, _gRemoteViewInsideOrig@PAGEOFF]
	cbnz	x9, LBB43_42
; %bb.41:
	str	x0, [x8, _gRemoteViewInsideOrig@PAGEOFF]
LBB43_42:
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	cset	w8, ne
	and	w8, w8, w23
Lloh2721:
	adrp	x9, _gRemotePassThroughOn@PAGE
	mov	w10, #1                         ; =0x1
	strb	w10, [x9, _gRemotePassThroughOn@PAGEOFF]
Lloh2722:
	adrp	x9, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x9, _gRemotePassThroughVerified@PAGEOFF]
	tbnz	w8, #0, LBB43_60
LBB43_43:
	adrp	x19, _gRemotePassThroughError@PAGE
	ldr	x0, [x19, _gRemotePassThroughError@PAGEOFF]
Lloh2723:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh2724:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	bl	_objc_msgSend
	cbnz	x0, LBB43_45
; %bb.44:
	ldr	x0, [x19, _gRemotePassThroughError@PAGEOFF]
Lloh2725:
	adrp	x8, l__unnamed_cfstring_.1018@PAGE
Lloh2726:
	add	x8, x8, l__unnamed_cfstring_.1018@PAGEOFF
	str	x8, [x19, _gRemotePassThroughError@PAGEOFF]
	bl	_objc_release
LBB43_45:
	mov	w8, #0                          ; =0x0
	b	LBB43_74
LBB43_46:
	mov	w19, #1                         ; =0x1
	b	LBB43_51
LBB43_47:
	mov	w19, #1                         ; =0x1
LBB43_48:
Lloh2727:
	adrp	x8, _gRemoteWinInsideOrig@PAGE
Lloh2728:
	ldr	x8, [x8, _gRemoteWinInsideOrig@PAGEOFF]
	cbz	x8, LBB43_51
; %bb.49:
	ldr	x9, [x25, _gRemoteWinClass@PAGEOFF]
Ltmp2119:
	stp	x8, x22, [sp, #16]
	stp	x9, x20, [sp]
Lloh2729:
	adrp	x0, l_.str.994@PAGE
Lloh2730:
	add	x0, x0, l_.str.994@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2120:
; %bb.50:
	cmp	x0, #0
	cset	w8, ne
	and	w19, w8, w19
LBB43_51:
	adrp	x25, _gRemoteViewClass@PAGE
	ldr	x8, [x25, _gRemoteViewClass@PAGEOFF]
	cbz	x8, LBB43_58
; %bb.52:
Lloh2731:
	adrp	x9, _gRemoteViewHitOrig@PAGE
Lloh2732:
	ldr	x9, [x9, _gRemoteViewHitOrig@PAGEOFF]
	cbz	x9, LBB43_55
; %bb.53:
Ltmp2121:
	stp	x9, x23, [sp, #16]
	stp	x8, x21, [sp]
Lloh2733:
	adrp	x0, l_.str.994@PAGE
Lloh2734:
	add	x0, x0, l_.str.994@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2122:
; %bb.54:
	cmp	x0, #0
	cset	w8, ne
	and	w19, w8, w19
LBB43_55:
Lloh2735:
	adrp	x8, _gRemoteViewInsideOrig@PAGE
Lloh2736:
	ldr	x8, [x8, _gRemoteViewInsideOrig@PAGEOFF]
	cbz	x8, LBB43_58
; %bb.56:
	ldr	x9, [x25, _gRemoteViewClass@PAGEOFF]
Ltmp2123:
	stp	x8, x22, [sp, #16]
	stp	x9, x20, [sp]
Lloh2737:
	adrp	x0, l_.str.994@PAGE
Lloh2738:
	add	x0, x0, l_.str.994@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2124:
; %bb.57:
	cmp	x0, #0
	cset	w8, ne
	and	w19, w8, w19
LBB43_58:
	strb	wzr, [x24, _gRemotePassThroughOn@PAGEOFF]
Lloh2739:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
Lloh2740:
	adrp	x8, _gRemoteWinClassName@PAGE
Lloh2741:
	ldr	x8, [x8, _gRemoteWinClassName@PAGEOFF]
Lloh2742:
	adrp	x9, l__unnamed_cfstring_.1003@PAGE
Lloh2743:
	add	x9, x9, l__unnamed_cfstring_.1003@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Lloh2744:
	adrp	x10, _gRemoteViewClassName@PAGE
Lloh2745:
	ldr	x10, [x10, _gRemoteViewClassName@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	stp	x8, x9, [sp, #8]
	str	x19, [sp]
Lloh2746:
	adrp	x0, l__unnamed_cfstring_.1000@PAGE
Lloh2747:
	add	x0, x0, l__unnamed_cfstring_.1000@PAGEOFF
	bl	_rl_log
	b	LBB43_75
LBB43_59:
Lloh2748:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	w23, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2749:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
LBB43_60:
Lloh2750:
	adrp	x8, _gRemoteWinRemote@PAGE
Lloh2751:
	ldr	x0, [x8, _gRemoteWinRemote@PAGEOFF]
	cbz	x0, LBB43_68
; %bb.61:
	bl	_rl_plain_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB43_69
; %bb.62:
Lloh2752:
	adrp	x8, _gCfg@PAGE
Lloh2753:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	d1, #0.50000000
	fmul	d1, d0, d1
	fmov	d2, #1.00000000
	fcmp	d0, d2
	mov	x8, #4630263366890291200        ; =0x4042000000000000
	fmov	d0, x8
	fcsel	d0, d1, d0, gt
Lloh2754:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2755:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp2156:
	mov	x0, x19
	mov.16b	v1, v0
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2157:
; %bb.63:
	mov	x20, x0
	cbz	x0, LBB43_76
; %bb.64:
Lloh2756:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2757:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp2158:
	mov	x0, x20
	bl	_objc_opt_class
Ltmp2159:
; %bb.65:
Ltmp2160:
	bl	_rl_NSStringFromClass
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2161:
; %bb.66:
	mov	x21, x0
Lloh2758:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2759:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2162:
	str	x0, [sp]
Lloh2760:
	adrp	x2, l__unnamed_cfstring_.1060@PAGE
Lloh2761:
	add	x2, x2, l__unnamed_cfstring_.1060@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2163:
; %bb.67:
	adrp	x9, _gRemotePassThroughError@PAGE
	ldr	x8, [x9, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x9, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	b	LBB43_70
LBB43_68:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x19, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2762:
	adrp	x9, l__unnamed_cfstring_.1054@PAGE
Lloh2763:
	add	x9, x9, l__unnamed_cfstring_.1054@PAGEOFF
	str	x9, [x8, _gRemotePassThroughError@PAGEOFF]
	b	LBB43_71
LBB43_69:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x0, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2764:
	adrp	x9, l__unnamed_cfstring_.1057@PAGE
Lloh2765:
	add	x9, x9, l__unnamed_cfstring_.1057@PAGEOFF
	str	x9, [x8, _gRemotePassThroughError@PAGEOFF]
LBB43_70:
	bl	_objc_release
LBB43_71:
	mov	x0, x19
	bl	_objc_release
Lloh2766:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	adrp	x19, _gRemotePassThroughError@PAGE
	ldr	x0, [x19, _gRemotePassThroughError@PAGEOFF]
Lloh2767:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.946@PAGE
Lloh2768:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.946@PAGEOFF]
	bl	_objc_msgSend
	cbnz	x0, LBB43_73
; %bb.72:
	ldr	x0, [x19, _gRemotePassThroughError@PAGEOFF]
Lloh2769:
	adrp	x8, l__unnamed_cfstring_.1015@PAGE
Lloh2770:
	add	x8, x8, l__unnamed_cfstring_.1015@PAGEOFF
	str	x8, [x19, _gRemotePassThroughError@PAGEOFF]
	bl	_objc_release
LBB43_73:
	mov	w8, #1                          ; =0x1
LBB43_74:
	adrp	x19, _gRemotePassThroughVerified@PAGE
	ldrb	w9, [x19, _gRemotePassThroughVerified@PAGEOFF]
Lloh2771:
	adrp	x10, _gRemoteWinClassName@PAGE
Lloh2772:
	ldr	x10, [x10, _gRemoteWinClassName@PAGEOFF]
Lloh2773:
	adrp	x11, l__unnamed_cfstring_.1003@PAGE
Lloh2774:
	add	x11, x11, l__unnamed_cfstring_.1003@PAGEOFF
	cmp	x10, #0
	csel	x10, x11, x10, eq
Lloh2775:
	adrp	x12, _gRemoteViewClassName@PAGE
Lloh2776:
	ldr	x12, [x12, _gRemoteViewClassName@PAGEOFF]
	cmp	x12, #0
	csel	x11, x11, x12, eq
Lloh2777:
	adrp	x12, _gRemoteWinHitOrig@PAGE
Lloh2778:
	ldr	x12, [x12, _gRemoteWinHitOrig@PAGEOFF]
Lloh2779:
	adrp	x13, _gRemoteWinInsideOrig@PAGE
Lloh2780:
	ldr	x13, [x13, _gRemoteWinInsideOrig@PAGEOFF]
Lloh2781:
	adrp	x14, _gRemoteViewHitOrig@PAGE
Lloh2782:
	ldr	x14, [x14, _gRemoteViewHitOrig@PAGEOFF]
Lloh2783:
	adrp	x15, _gRemoteViewInsideOrig@PAGE
Lloh2784:
	ldr	x15, [x15, _gRemoteViewInsideOrig@PAGEOFF]
Lloh2785:
	adrp	x16, _gRemotePassThroughError@PAGE
Lloh2786:
	ldr	x16, [x16, _gRemotePassThroughError@PAGEOFF]
Lloh2787:
	adrp	x17, l__unnamed_cfstring_.139@PAGE
Lloh2788:
	add	x17, x17, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x16, #0
	csel	x16, x17, x16, eq
	stp	x15, x16, [sp, #56]
	stp	x13, x14, [sp, #40]
	stp	x11, x12, [sp, #24]
	stp	x8, x10, [sp, #8]
Lloh2789:
	adrp	x0, l__unnamed_cfstring_.1021@PAGE
Lloh2790:
	add	x0, x0, l__unnamed_cfstring_.1021@PAGEOFF
	str	x9, [sp]
	bl	_rl_log
	ldrb	w19, [x19, _gRemotePassThroughVerified@PAGEOFF]
LBB43_75:
	mov	x0, x19
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB43_76:
	mov	x0, x19
	bl	_objc_release
	adrp	x9, _gRemotePassThroughVerified@PAGE
	mov	w8, #1                          ; =0x1
	strb	w8, [x9, _gRemotePassThroughVerified@PAGEOFF]
	b	LBB43_74
LBB43_77:
Ltmp2152:
	b	LBB43_92
LBB43_78:
Ltmp2149:
	b	LBB43_92
LBB43_79:
Ltmp2146:
	b	LBB43_92
LBB43_80:
Ltmp2143:
	b	LBB43_92
LBB43_81:
Ltmp2164:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB43_102
; %bb.82:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2791:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2792:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2793:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2794:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2165:
	str	x20, [sp]
Lloh2795:
	adrp	x2, l__unnamed_cfstring_.1063@PAGE
Lloh2796:
	add	x2, x2, l__unnamed_cfstring_.1063@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2166:
; %bb.83:
	adrp	x9, _gRemotePassThroughError@PAGE
	ldr	x8, [x9, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x9, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB43_71
LBB43_84:
Ltmp2167:
	b	LBB43_101
LBB43_85:
Ltmp2140:
	b	LBB43_92
LBB43_86:
Ltmp2114:
	b	LBB43_97
LBB43_87:
Ltmp2137:
	b	LBB43_92
LBB43_88:
Ltmp2111:
	b	LBB43_97
LBB43_89:
Ltmp2134:
	b	LBB43_92
LBB43_90:
Ltmp2108:
	b	LBB43_97
LBB43_91:
Ltmp2131:
LBB43_92:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB43_102
; %bb.93:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2797:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2798:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2800:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2153:
	str	x19, [sp]
Lloh2801:
	adrp	x2, l__unnamed_cfstring_.1012@PAGE
Lloh2802:
	add	x2, x2, l__unnamed_cfstring_.1012@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2154:
; %bb.94:
	adrp	x9, _gRemotePassThroughError@PAGE
	ldr	x8, [x9, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x9, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
Lloh2803:
	adrp	x8, _gRemotePassThroughOn@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2804:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	b	LBB43_43
LBB43_95:
Ltmp2155:
	b	LBB43_101
LBB43_96:
Ltmp2125:
LBB43_97:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB43_102
; %bb.98:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2805:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2806:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2807:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2808:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2126:
	str	x19, [sp]
Lloh2809:
	adrp	x2, l__unnamed_cfstring_.997@PAGE
Lloh2810:
	add	x2, x2, l__unnamed_cfstring_.997@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2127:
; %bb.99:
	adrp	x9, _gRemotePassThroughError@PAGE
	ldr	x8, [x9, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x9, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB43_58
LBB43_100:
Ltmp2128:
LBB43_101:
	mov	x20, x0
	bl	_objc_end_catch
LBB43_102:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2674, Lloh2675
	.loh AdrpAdd	Lloh2676, Lloh2677
	.loh AdrpAdd	Lloh2678, Lloh2679
	.loh AdrpAdd	Lloh2680, Lloh2681
	.loh AdrpAdd	Lloh2682, Lloh2683
	.loh AdrpAdd	Lloh2684, Lloh2685
	.loh AdrpLdr	Lloh2686, Lloh2687
	.loh AdrpAdrp	Lloh2688, Lloh2689
	.loh AdrpAdd	Lloh2690, Lloh2691
	.loh AdrpAdd	Lloh2692, Lloh2693
	.loh AdrpAdd	Lloh2694, Lloh2695
	.loh AdrpAdd	Lloh2696, Lloh2697
	.loh AdrpLdr	Lloh2698, Lloh2699
	.loh AdrpAdd	Lloh2700, Lloh2701
	.loh AdrpLdr	Lloh2704, Lloh2705
	.loh AdrpAdrp	Lloh2703, Lloh2704
	.loh AdrpAdrp	Lloh2702, Lloh2703
	.loh AdrpAdd	Lloh2706, Lloh2707
	.loh AdrpAdd	Lloh2711, Lloh2712
	.loh AdrpAdrp	Lloh2709, Lloh2710
	.loh AdrpAdrp	Lloh2708, Lloh2709
	.loh AdrpLdr	Lloh2713, Lloh2714
	.loh AdrpAdd	Lloh2715, Lloh2716
	.loh AdrpAdd	Lloh2719, Lloh2720
	.loh AdrpLdr	Lloh2717, Lloh2718
	.loh AdrpAdrp	Lloh2721, Lloh2722
	.loh AdrpLdr	Lloh2723, Lloh2724
	.loh AdrpAdd	Lloh2725, Lloh2726
	.loh AdrpLdr	Lloh2727, Lloh2728
	.loh AdrpAdd	Lloh2729, Lloh2730
	.loh AdrpLdr	Lloh2731, Lloh2732
	.loh AdrpAdd	Lloh2733, Lloh2734
	.loh AdrpLdr	Lloh2735, Lloh2736
	.loh AdrpAdd	Lloh2737, Lloh2738
	.loh AdrpAdd	Lloh2746, Lloh2747
	.loh AdrpLdr	Lloh2744, Lloh2745
	.loh AdrpAdd	Lloh2742, Lloh2743
	.loh AdrpLdr	Lloh2740, Lloh2741
	.loh AdrpAdrp	Lloh2739, Lloh2740
	.loh AdrpAdrp	Lloh2748, Lloh2749
	.loh AdrpLdr	Lloh2750, Lloh2751
	.loh AdrpLdr	Lloh2754, Lloh2755
	.loh AdrpLdr	Lloh2752, Lloh2753
	.loh AdrpLdr	Lloh2756, Lloh2757
	.loh AdrpAdd	Lloh2760, Lloh2761
	.loh AdrpLdr	Lloh2758, Lloh2759
	.loh AdrpAdd	Lloh2762, Lloh2763
	.loh AdrpAdd	Lloh2764, Lloh2765
	.loh AdrpLdr	Lloh2767, Lloh2768
	.loh AdrpAdrp	Lloh2766, Lloh2767
	.loh AdrpAdd	Lloh2769, Lloh2770
	.loh AdrpAdd	Lloh2789, Lloh2790
	.loh AdrpAdd	Lloh2787, Lloh2788
	.loh AdrpLdr	Lloh2785, Lloh2786
	.loh AdrpLdr	Lloh2783, Lloh2784
	.loh AdrpLdr	Lloh2781, Lloh2782
	.loh AdrpLdr	Lloh2779, Lloh2780
	.loh AdrpLdr	Lloh2777, Lloh2778
	.loh AdrpLdr	Lloh2775, Lloh2776
	.loh AdrpAdd	Lloh2773, Lloh2774
	.loh AdrpLdr	Lloh2771, Lloh2772
	.loh AdrpAdd	Lloh2795, Lloh2796
	.loh AdrpLdr	Lloh2793, Lloh2794
	.loh AdrpAdrp	Lloh2791, Lloh2793
	.loh AdrpLdr	Lloh2791, Lloh2792
	.loh AdrpAdd	Lloh2801, Lloh2802
	.loh AdrpLdr	Lloh2799, Lloh2800
	.loh AdrpAdrp	Lloh2797, Lloh2799
	.loh AdrpLdr	Lloh2797, Lloh2798
	.loh AdrpAdrp	Lloh2803, Lloh2804
	.loh AdrpAdd	Lloh2809, Lloh2810
	.loh AdrpLdr	Lloh2807, Lloh2808
	.loh AdrpAdrp	Lloh2805, Lloh2807
	.loh AdrpLdr	Lloh2805, Lloh2806
Lfunc_end27:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table43:
Lexception27:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase27-Lttbaseref27
Lttbaseref27:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end27-Lcst_begin27
Lcst_begin27:
	.uleb128 Lfunc_begin27-Lfunc_begin27    ; >> Call Site 1 <<
	.uleb128 Ltmp2129-Lfunc_begin27         ;   Call between Lfunc_begin27 and Ltmp2129
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2129-Lfunc_begin27         ; >> Call Site 2 <<
	.uleb128 Ltmp2130-Ltmp2129              ;   Call between Ltmp2129 and Ltmp2130
	.uleb128 Ltmp2131-Lfunc_begin27         ;     jumps to Ltmp2131
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2132-Lfunc_begin27         ; >> Call Site 3 <<
	.uleb128 Ltmp2133-Ltmp2132              ;   Call between Ltmp2132 and Ltmp2133
	.uleb128 Ltmp2134-Lfunc_begin27         ;     jumps to Ltmp2134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2135-Lfunc_begin27         ; >> Call Site 4 <<
	.uleb128 Ltmp2136-Ltmp2135              ;   Call between Ltmp2135 and Ltmp2136
	.uleb128 Ltmp2137-Lfunc_begin27         ;     jumps to Ltmp2137
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2138-Lfunc_begin27         ; >> Call Site 5 <<
	.uleb128 Ltmp2139-Ltmp2138              ;   Call between Ltmp2138 and Ltmp2139
	.uleb128 Ltmp2140-Lfunc_begin27         ;     jumps to Ltmp2140
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2141-Lfunc_begin27         ; >> Call Site 6 <<
	.uleb128 Ltmp2142-Ltmp2141              ;   Call between Ltmp2141 and Ltmp2142
	.uleb128 Ltmp2143-Lfunc_begin27         ;     jumps to Ltmp2143
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2144-Lfunc_begin27         ; >> Call Site 7 <<
	.uleb128 Ltmp2145-Ltmp2144              ;   Call between Ltmp2144 and Ltmp2145
	.uleb128 Ltmp2146-Lfunc_begin27         ;     jumps to Ltmp2146
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2106-Lfunc_begin27         ; >> Call Site 8 <<
	.uleb128 Ltmp2107-Ltmp2106              ;   Call between Ltmp2106 and Ltmp2107
	.uleb128 Ltmp2108-Lfunc_begin27         ;     jumps to Ltmp2108
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2109-Lfunc_begin27         ; >> Call Site 9 <<
	.uleb128 Ltmp2110-Ltmp2109              ;   Call between Ltmp2109 and Ltmp2110
	.uleb128 Ltmp2111-Lfunc_begin27         ;     jumps to Ltmp2111
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2112-Lfunc_begin27         ; >> Call Site 10 <<
	.uleb128 Ltmp2113-Ltmp2112              ;   Call between Ltmp2112 and Ltmp2113
	.uleb128 Ltmp2114-Lfunc_begin27         ;     jumps to Ltmp2114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2115-Lfunc_begin27         ; >> Call Site 11 <<
	.uleb128 Ltmp2118-Ltmp2115              ;   Call between Ltmp2115 and Ltmp2118
	.uleb128 Ltmp2125-Lfunc_begin27         ;     jumps to Ltmp2125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2118-Lfunc_begin27         ; >> Call Site 12 <<
	.uleb128 Ltmp2147-Ltmp2118              ;   Call between Ltmp2118 and Ltmp2147
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2147-Lfunc_begin27         ; >> Call Site 13 <<
	.uleb128 Ltmp2148-Ltmp2147              ;   Call between Ltmp2147 and Ltmp2148
	.uleb128 Ltmp2149-Lfunc_begin27         ;     jumps to Ltmp2149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2150-Lfunc_begin27         ; >> Call Site 14 <<
	.uleb128 Ltmp2151-Ltmp2150              ;   Call between Ltmp2150 and Ltmp2151
	.uleb128 Ltmp2152-Lfunc_begin27         ;     jumps to Ltmp2152
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2151-Lfunc_begin27         ; >> Call Site 15 <<
	.uleb128 Ltmp2119-Ltmp2151              ;   Call between Ltmp2151 and Ltmp2119
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2119-Lfunc_begin27         ; >> Call Site 16 <<
	.uleb128 Ltmp2124-Ltmp2119              ;   Call between Ltmp2119 and Ltmp2124
	.uleb128 Ltmp2125-Lfunc_begin27         ;     jumps to Ltmp2125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2124-Lfunc_begin27         ; >> Call Site 17 <<
	.uleb128 Ltmp2156-Ltmp2124              ;   Call between Ltmp2124 and Ltmp2156
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2156-Lfunc_begin27         ; >> Call Site 18 <<
	.uleb128 Ltmp2163-Ltmp2156              ;   Call between Ltmp2156 and Ltmp2163
	.uleb128 Ltmp2164-Lfunc_begin27         ;     jumps to Ltmp2164
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2163-Lfunc_begin27         ; >> Call Site 19 <<
	.uleb128 Ltmp2165-Ltmp2163              ;   Call between Ltmp2163 and Ltmp2165
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2165-Lfunc_begin27         ; >> Call Site 20 <<
	.uleb128 Ltmp2166-Ltmp2165              ;   Call between Ltmp2165 and Ltmp2166
	.uleb128 Ltmp2167-Lfunc_begin27         ;     jumps to Ltmp2167
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2166-Lfunc_begin27         ; >> Call Site 21 <<
	.uleb128 Ltmp2153-Ltmp2166              ;   Call between Ltmp2166 and Ltmp2153
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2153-Lfunc_begin27         ; >> Call Site 22 <<
	.uleb128 Ltmp2154-Ltmp2153              ;   Call between Ltmp2153 and Ltmp2154
	.uleb128 Ltmp2155-Lfunc_begin27         ;     jumps to Ltmp2155
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2154-Lfunc_begin27         ; >> Call Site 23 <<
	.uleb128 Ltmp2126-Ltmp2154              ;   Call between Ltmp2154 and Ltmp2126
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2126-Lfunc_begin27         ; >> Call Site 24 <<
	.uleb128 Ltmp2127-Ltmp2126              ;   Call between Ltmp2126 and Ltmp2127
	.uleb128 Ltmp2128-Lfunc_begin27         ;     jumps to Ltmp2128
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2127-Lfunc_begin27         ; >> Call Site 25 <<
	.uleb128 Lfunc_end27-Ltmp2127           ;   Call between Ltmp2127 and Lfunc_end27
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
Ltmp2346:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2346
Lttbase27:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_remote_is_usable
_tsp_remote_is_usable:                  ; @tsp_remote_is_usable
	.cfi_startproc
; %bb.0:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh2811:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh2812:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh2813:
	ldr	w9, [x9]
Lloh2814:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh2815:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh2816:
	ldr	w10, [x10]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	b.eq	LBB44_2
; %bb.1:
Lloh2817:
	adrp	x8, _gButtonWin@PAGE
Lloh2818:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
Lloh2819:
	adrp	x9, _gButtonView@PAGE
Lloh2820:
	ldr	x9, [x9, _gButtonView@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB44_3
LBB44_2:
	mov	w0, #0                          ; =0x0
	ret
LBB44_3:
Lloh2821:
	adrp	x8, _gButtonWindowSBpid@PAGE
Lloh2822:
	ldr	x8, [x8, _gButtonWindowSBpid@PAGEOFF]
	cmp	x8, #0
Lloh2823:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh2824:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh2825:
	ldr	x9, [x9]
	ccmp	x9, #0, #4, ne
	ccmp	x8, x9, #4, ne
	cset	w0, eq
	ret
	.loh AdrpLdrGotLdr	Lloh2814, Lloh2815, Lloh2816
	.loh AdrpLdrGotLdr	Lloh2811, Lloh2812, Lloh2813
	.loh AdrpLdr	Lloh2819, Lloh2820
	.loh AdrpLdr	Lloh2817, Lloh2818
	.loh AdrpLdrGotLdr	Lloh2823, Lloh2824, Lloh2825
	.loh AdrpLdr	Lloh2821, Lloh2822
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_remote_capture
_tsp_remote_capture:                    ; @tsp_remote_capture
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #224
	stp	x28, x27, [sp, #128]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #144]            ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	adrp	x24, _gRemoteHitSaved@PAGE
	ldrb	w8, [x24, _gRemoteHitSaved@PAGEOFF]
	tbz	w8, #0, LBB45_2
; %bb.1:
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #144]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
LBB45_2:
	bl	_tsp_remote_is_usable
	tbz	w0, #0, LBB45_7
; %bb.3:
	adrp	x25, _gButtonWin@PAGE
	ldr	x0, [x25, _gButtonWin@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh2826:
	adrp	x8, _gButtonView@PAGE
Lloh2827:
	ldr	x0, [x8, _gButtonView@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x19, _OBJC_SELECTOR_REFERENCES_.935@PAGE
	cbz	x21, LBB45_8
; %bb.4:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.935@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x28, x0
	cbz	x22, LBB45_9
LBB45_5:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.935@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x20, x0
	cbz	x28, LBB45_10
LBB45_6:
	str	x28, [sp]
Lloh2828:
	adrp	x0, l_.str.1025@PAGE
Lloh2829:
	add	x0, x0, l_.str.1025@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	mov	x27, x0
	b	LBB45_11
LBB45_7:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x25, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2830:
	adrp	x9, l__unnamed_cfstring_.1024@PAGE
Lloh2831:
	add	x9, x9, l__unnamed_cfstring_.1024@PAGEOFF
	str	x9, [x8, _gRemotePassThroughError@PAGEOFF]
	b	LBB45_48
LBB45_8:
	mov	x28, #0                         ; =0x0
	cbnz	x22, LBB45_5
LBB45_9:
	mov	x20, #0                         ; =0x0
	cbnz	x28, LBB45_6
LBB45_10:
	mov	x27, #0                         ; =0x0
LBB45_11:
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	cbz	x20, LBB45_13
; %bb.12:
	str	x20, [sp]
Lloh2832:
	adrp	x0, l_.str.1025@PAGE
Lloh2833:
	add	x0, x0, l_.str.1025@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	mov	x26, x0
	b	LBB45_14
LBB45_13:
	mov	x26, #0                         ; =0x0
LBB45_14:
Lloh2834:
	adrp	x0, l_.str.1026@PAGE
Lloh2835:
	add	x0, x0, l_.str.1026@PAGEOFF
	bl	_rl_fn
	mov	x20, x0
	mov	x0, x27
	bl	_tsp_remote_class_name
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x26
	bl	_tsp_remote_class_name
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	stur	x0, [x29, #-88]                 ; 8-byte Folded Spill
	cbz	x27, LBB45_17
; %bb.15:
	str	x27, [sp]
Lloh2836:
	adrp	x0, l_.str.1027@PAGE
Lloh2837:
	add	x0, x0, l_.str.1027@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	bl	_tsp_remote_class_name
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x26, LBB45_18
LBB45_16:
	str	x26, [sp]
Lloh2838:
	adrp	x0, l_.str.1027@PAGE
Lloh2839:
	add	x0, x0, l_.str.1027@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	bl	_tsp_remote_class_name
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB45_19
LBB45_17:
Lloh2840:
	adrp	x19, l__unnamed_cfstring_.139@PAGE
Lloh2841:
	add	x19, x19, l__unnamed_cfstring_.139@PAGEOFF
	cbnz	x26, LBB45_16
LBB45_18:
Lloh2842:
	adrp	x23, l__unnamed_cfstring_.139@PAGE
Lloh2843:
	add	x23, x23, l__unnamed_cfstring_.139@PAGEOFF
LBB45_19:
Lloh2844:
	adrp	x8, _gRemoteWinClass@PAGE
	str	x27, [x8, _gRemoteWinClass@PAGEOFF]
Lloh2845:
	adrp	x8, _gRemoteViewClass@PAGE
	str	x26, [x8, _gRemoteViewClass@PAGEOFF]
Lloh2846:
	adrp	x8, _gRemoteWinRemote@PAGE
	str	x28, [x8, _gRemoteWinRemote@PAGEOFF]
Lloh2847:
	adrp	x8, _gRemoteZeroImp@PAGE
	str	x20, [sp, #96]                  ; 8-byte Folded Spill
	str	x20, [x8, _gRemoteZeroImp@PAGEOFF]
Lloh2848:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh2849:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x9, _gRemoteWinClassName@PAGE
	ldr	x8, [x9, _gRemoteWinClassName@PAGEOFF]
	str	x0, [x9, _gRemoteWinClassName@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldur	x22, [x29, #-88]                ; 8-byte Folded Reload
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x9, _gRemoteViewClassName@PAGE
	ldr	x8, [x9, _gRemoteViewClassName@PAGEOFF]
	str	x0, [x9, _gRemoteViewClassName@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x9, _gRemoteWinSuperName@PAGE
	ldr	x8, [x9, _gRemoteWinSuperName@PAGEOFF]
	str	x0, [x9, _gRemoteWinSuperName@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	stur	x23, [x29, #-96]                ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x9, _gRemoteViewSuperName@PAGE
	ldr	x8, [x9, _gRemoteViewSuperName@PAGEOFF]
	str	x0, [x9, _gRemoteViewSuperName@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh2850:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.736@PAGE
Lloh2851:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.736@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x23, x0
	mov	x0, x22
	bl	_objc_retainAutorelease
	mov	x1, x20
	bl	_objc_msgSend
	mov	x1, x0
	mov	x0, x23
	bl	_tsp_remote_class_matches
	cmp	w0, #0
	cset	w8, ne
	adrp	x20, _gRemoteClassOk@PAGE
	strb	w8, [x20, _gRemoteClassOk@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x24, _gRemoteHitSaved@PAGEOFF]
Lloh2852:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	wzr, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2853:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
Lloh2854:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x0, [x8, _gRemotePassThroughError@PAGEOFF]
	str	xzr, [x8, _gRemotePassThroughError@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x25, _gButtonWin@PAGEOFF]
	cbz	x0, LBB45_21
; %bb.20:
	bl	_rl_object_getClassName
	mov	x28, x0
	b	LBB45_22
LBB45_21:
Lloh2855:
	adrp	x28, l_.str.1028@PAGE
Lloh2856:
	add	x28, x28, l_.str.1028@PAGEOFF
LBB45_22:
Lloh2857:
	adrp	x8, _gButtonView@PAGE
Lloh2858:
	ldr	x0, [x8, _gButtonView@PAGEOFF]
	str	x19, [sp, #104]                 ; 8-byte Folded Spill
	cbz	x0, LBB45_24
; %bb.23:
	bl	_rl_object_getClassName
	mov	x23, x0
	b	LBB45_25
LBB45_24:
Lloh2859:
	adrp	x23, l_.str.1028@PAGE
Lloh2860:
	add	x23, x23, l_.str.1028@PAGEOFF
LBB45_25:
	mov	x22, x21
	ldrb	w24, [x20, _gRemoteClassOk@PAGEOFF]
Lloh2861:
	adrp	x25, l__unnamed_cfstring_.1034@PAGE
Lloh2862:
	add	x25, x25, l__unnamed_cfstring_.1034@PAGEOFF
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	adrp	x19, _OBJC_SELECTOR_REFERENCES_.201@PAGE
	cbz	x28, LBB45_38
; %bb.26:
	mov	x21, x8
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x23, LBB45_39
LBB45_27:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stp	x20, x0, [sp, #56]
	str	x24, [sp, #48]
	ldur	x8, [x29, #-96]                 ; 8-byte Folded Reload
	stp	x26, x8, [sp, #32]
	ldur	x24, [x29, #-88]                ; 8-byte Folded Reload
	ldr	x19, [sp, #104]                 ; 8-byte Folded Reload
	stp	x19, x24, [sp, #16]
Lloh2863:
	adrp	x0, l__unnamed_cfstring_.1031@PAGE
Lloh2864:
	add	x0, x0, l__unnamed_cfstring_.1031@PAGEOFF
	stp	x22, x27, [sp]
	bl	_rl_log
	mov	x0, x23
	bl	_objc_release
	cbz	x28, LBB45_29
LBB45_28:
	mov	x0, x20
	bl	_objc_release
LBB45_29:
	adrp	x8, _gRemoteClassOk@PAGE
	ldrb	w8, [x8, _gRemoteClassOk@PAGEOFF]
	ldr	x10, [sp, #96]                  ; 8-byte Folded Reload
	cbz	x27, LBB45_37
; %bb.30:
	cbz	x10, LBB45_37
; %bb.31:
	tbz	w8, #0, LBB45_37
; %bb.32:
Lloh2865:
	adrp	x0, l_.str.990@PAGE
Lloh2866:
	add	x0, x0, l_.str.990@PAGEOFF
	bl	_rl_sel
	mov	x23, x0
Lloh2867:
	adrp	x0, l_.str.991@PAGE
Lloh2868:
	add	x0, x0, l_.str.991@PAGEOFF
	bl	_rl_sel
	mov	x20, x0
	stp	x27, x23, [sp]
Lloh2869:
	adrp	x28, l_.str.1041@PAGE
Lloh2870:
	add	x28, x28, l_.str.1041@PAGEOFF
	mov	x0, x28
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	mov	x25, x0
	stp	x27, x20, [sp]
	mov	x0, x28
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	mov	x28, x0
	cbz	x26, LBB45_40
; %bb.33:
	stp	x26, x23, [sp]
Lloh2871:
	adrp	x24, l_.str.1041@PAGE
Lloh2872:
	add	x24, x24, l_.str.1041@PAGEOFF
	mov	x0, x24
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	mov	x23, x0
	stp	x26, x20, [sp]
	mov	x0, x24
	ldur	x24, [x29, #-88]                ; 8-byte Folded Reload
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	cbz	x25, LBB45_45
; %bb.34:
	cbz	x28, LBB45_45
; %bb.35:
	cbz	x23, LBB45_45
; %bb.36:
	mov	x20, x0
	cbnz	x0, LBB45_43
	b	LBB45_45
LBB45_37:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2873:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2874:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	stp	x24, x10, [sp, #16]
	stp	x8, x22, [sp]
Lloh2875:
	adrp	x2, l__unnamed_cfstring_.1037@PAGE
Lloh2876:
	add	x2, x2, l__unnamed_cfstring_.1037@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x20, _gRemotePassThroughError@PAGE
	ldr	x8, [x20, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x20, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x20, _gRemotePassThroughError@PAGEOFF]
	str	x8, [sp]
Lloh2877:
	adrp	x0, l__unnamed_cfstring_.1040@PAGE
Lloh2878:
	add	x0, x0, l__unnamed_cfstring_.1040@PAGEOFF
	bl	_rl_log
	b	LBB45_46
LBB45_38:
	mov	x21, x8
	mov	x20, x25
	cbnz	x23, LBB45_27
LBB45_39:
	stp	x20, x25, [sp, #56]
	str	x24, [sp, #48]
	ldur	x8, [x29, #-96]                 ; 8-byte Folded Reload
	stp	x26, x8, [sp, #32]
	ldur	x24, [x29, #-88]                ; 8-byte Folded Reload
	ldr	x19, [sp, #104]                 ; 8-byte Folded Reload
	stp	x19, x24, [sp, #16]
Lloh2879:
	adrp	x0, l__unnamed_cfstring_.1031@PAGE
Lloh2880:
	add	x0, x0, l__unnamed_cfstring_.1031@PAGEOFF
	stp	x22, x27, [sp]
	bl	_rl_log
	cbnz	x28, LBB45_28
	b	LBB45_29
LBB45_40:
	cbz	x25, LBB45_45
; %bb.41:
	cbz	x28, LBB45_45
; %bb.42:
	mov	x23, #0                         ; =0x0
	mov	x20, #0                         ; =0x0
LBB45_43:
	str	x25, [sp]
Lloh2881:
	adrp	x24, l_.str.1045@PAGE
Lloh2882:
	add	x24, x24, l_.str.1045@PAGEOFF
	mov	x0, x24
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	adrp	x19, _gRemoteWinHitOrig@PAGE
	str	x0, [x19, _gRemoteWinHitOrig@PAGEOFF]
	str	x28, [sp]
	mov	x0, x24
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	adrp	x24, _gRemoteWinInsideOrig@PAGE
	str	x0, [x24, _gRemoteWinInsideOrig@PAGEOFF]
	cbz	x23, LBB45_49
; %bb.44:
	str	x23, [sp]
Lloh2883:
	adrp	x0, l_.str.1045@PAGE
Lloh2884:
	add	x0, x0, l_.str.1045@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	b	LBB45_50
LBB45_45:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2885:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2886:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	stp	x22, x24, [sp]
Lloh2887:
	adrp	x2, l__unnamed_cfstring_.1044@PAGE
Lloh2888:
	add	x2, x2, l__unnamed_cfstring_.1044@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x20, _gRemotePassThroughError@PAGE
	ldr	x8, [x20, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x20, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x20, _gRemotePassThroughError@PAGEOFF]
	str	x8, [sp]
Lloh2889:
	adrp	x0, l__unnamed_cfstring_.1040@PAGE
Lloh2890:
	add	x0, x0, l__unnamed_cfstring_.1040@PAGEOFF
	bl	_rl_log
	adrp	x8, _gRemoteClassOk@PAGE
	strb	wzr, [x8, _gRemoteClassOk@PAGEOFF]
LBB45_46:
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
LBB45_47:
	ldur	x0, [x29, #-96]                 ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
LBB45_48:
	mov	x0, x25
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #144]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #224
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2347
	brk	#0xc471
Ltmp2347:
	b	_objc_release
LBB45_49:
	mov	x0, #0                          ; =0x0
LBB45_50:
	adrp	x23, _gRemoteViewHitOrig@PAGE
	str	x0, [x23, _gRemoteViewHitOrig@PAGEOFF]
	cbz	x20, LBB45_52
; %bb.51:
	str	x20, [sp]
Lloh2891:
	adrp	x0, l_.str.1045@PAGE
Lloh2892:
	add	x0, x0, l_.str.1045@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	b	LBB45_53
LBB45_52:
	mov	x0, #0                          ; =0x0
LBB45_53:
	adrp	x20, _gRemoteViewInsideOrig@PAGE
	str	x0, [x20, _gRemoteViewInsideOrig@PAGEOFF]
Lloh2893:
	adrp	x0, l_.str.1047@PAGE
Lloh2894:
	add	x0, x0, l_.str.1047@PAGEOFF
	bl	_rl_cstr
	stp	x27, x0, [sp]
Lloh2895:
	adrp	x0, l_.str.1046@PAGE
Lloh2896:
	add	x0, x0, l_.str.1046@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	cmp	x0, #0
	cset	w8, ne
	adrp	x25, _gRemoteWinHasIgnoresHitTestIvar@PAGE
	strb	w8, [x25, _gRemoteWinHasIgnoresHitTestIvar@PAGEOFF]
	cbz	x26, LBB45_55
; %bb.54:
Lloh2897:
	adrp	x0, l_.str.1047@PAGE
Lloh2898:
	add	x0, x0, l_.str.1047@PAGEOFF
	bl	_rl_cstr
	stp	x26, x0, [sp]
Lloh2899:
	adrp	x0, l_.str.1046@PAGE
Lloh2900:
	add	x0, x0, l_.str.1046@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	cmp	x0, #0
	cset	w9, ne
	ldrb	w8, [x25, _gRemoteWinHasIgnoresHitTestIvar@PAGEOFF]
	b	LBB45_56
LBB45_55:
	mov	w9, #0                          ; =0x0
LBB45_56:
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	adrp	x10, _gRemoteViewHasIgnoresHitTestIvar@PAGE
	strb	w9, [x10, _gRemoteViewHasIgnoresHitTestIvar@PAGEOFF]
	ldr	x10, [x19, _gRemoteWinHitOrig@PAGEOFF]
	ldr	x11, [x24, _gRemoteWinInsideOrig@PAGEOFF]
	ldr	x12, [x23, _gRemoteViewHitOrig@PAGEOFF]
	ldr	x13, [x20, _gRemoteViewInsideOrig@PAGEOFF]
	ldr	x14, [sp, #96]                  ; 8-byte Folded Reload
	stp	x9, x14, [sp, #56]
	stp	x13, x8, [sp, #40]
	stp	x11, x12, [sp, #24]
	str	x10, [sp, #16]
Lloh2901:
	adrp	x0, l__unnamed_cfstring_.1050@PAGE
Lloh2902:
	add	x0, x0, l__unnamed_cfstring_.1050@PAGEOFF
	ldur	x24, [x29, #-88]                ; 8-byte Folded Reload
	stp	x22, x24, [sp]
	bl	_rl_log
	ldr	x19, [sp, #104]                 ; 8-byte Folded Reload
	b	LBB45_47
	.loh AdrpLdr	Lloh2826, Lloh2827
	.loh AdrpAdd	Lloh2828, Lloh2829
	.loh AdrpAdd	Lloh2830, Lloh2831
	.loh AdrpAdd	Lloh2832, Lloh2833
	.loh AdrpAdd	Lloh2834, Lloh2835
	.loh AdrpAdd	Lloh2836, Lloh2837
	.loh AdrpAdd	Lloh2838, Lloh2839
	.loh AdrpAdd	Lloh2840, Lloh2841
	.loh AdrpAdd	Lloh2842, Lloh2843
	.loh AdrpAdrp	Lloh2853, Lloh2854
	.loh AdrpAdrp	Lloh2852, Lloh2853
	.loh AdrpLdr	Lloh2850, Lloh2851
	.loh AdrpLdr	Lloh2848, Lloh2849
	.loh AdrpAdrp	Lloh2847, Lloh2848
	.loh AdrpAdrp	Lloh2846, Lloh2847
	.loh AdrpAdrp	Lloh2845, Lloh2846
	.loh AdrpAdrp	Lloh2844, Lloh2845
	.loh AdrpAdd	Lloh2855, Lloh2856
	.loh AdrpLdr	Lloh2857, Lloh2858
	.loh AdrpAdd	Lloh2859, Lloh2860
	.loh AdrpAdd	Lloh2861, Lloh2862
	.loh AdrpAdd	Lloh2863, Lloh2864
	.loh AdrpAdd	Lloh2869, Lloh2870
	.loh AdrpAdd	Lloh2867, Lloh2868
	.loh AdrpAdd	Lloh2865, Lloh2866
	.loh AdrpAdd	Lloh2871, Lloh2872
	.loh AdrpAdd	Lloh2877, Lloh2878
	.loh AdrpAdd	Lloh2875, Lloh2876
	.loh AdrpLdr	Lloh2873, Lloh2874
	.loh AdrpAdd	Lloh2879, Lloh2880
	.loh AdrpAdd	Lloh2881, Lloh2882
	.loh AdrpAdd	Lloh2883, Lloh2884
	.loh AdrpAdd	Lloh2889, Lloh2890
	.loh AdrpAdd	Lloh2887, Lloh2888
	.loh AdrpLdr	Lloh2885, Lloh2886
	.loh AdrpAdd	Lloh2891, Lloh2892
	.loh AdrpAdd	Lloh2895, Lloh2896
	.loh AdrpAdd	Lloh2893, Lloh2894
	.loh AdrpAdd	Lloh2899, Lloh2900
	.loh AdrpAdd	Lloh2897, Lloh2898
	.loh AdrpAdd	Lloh2901, Lloh2902
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_remote_class_name
_tsp_remote_class_name:                 ; @tsp_remote_class_name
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
	cbz	x0, LBB46_9
; %bb.1:
Ltmp2168:
	str	x0, [sp]
Lloh2903:
	adrp	x0, l_.str.1051@PAGE
Lloh2904:
	add	x0, x0, l_.str.1051@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp2169:
; %bb.2:
Lloh2905:
	adrp	x19, l__unnamed_cfstring_.139@PAGE
Lloh2906:
	add	x19, x19, l__unnamed_cfstring_.139@PAGEOFF
	cbz	x0, LBB46_10
; %bb.3:
Ltmp2171:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2172:
; %bb.4:
	mov	x20, x0
	cmp	x0, #0
	csel	x19, x19, x0, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_release
	b	LBB46_10
LBB46_5:
Ltmp2173:
	b	LBB46_7
LBB46_6:
Ltmp2170:
LBB46_7:
	cmp	w1, #1
	b.ne	LBB46_11
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB46_9:
Lloh2907:
	adrp	x19, l__unnamed_cfstring_.139@PAGE
Lloh2908:
	add	x19, x19, l__unnamed_cfstring_.139@PAGEOFF
LBB46_10:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2348
	brk	#0xc471
Ltmp2348:
	b	_objc_autoreleaseReturnValue
LBB46_11:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2903, Lloh2904
	.loh AdrpAdd	Lloh2905, Lloh2906
	.loh AdrpAdd	Lloh2907, Lloh2908
Lfunc_end28:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table46:
Lexception28:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase28-Lttbaseref28
Lttbaseref28:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end28-Lcst_begin28
Lcst_begin28:
	.uleb128 Ltmp2168-Lfunc_begin28         ; >> Call Site 1 <<
	.uleb128 Ltmp2169-Ltmp2168              ;   Call between Ltmp2168 and Ltmp2169
	.uleb128 Ltmp2170-Lfunc_begin28         ;     jumps to Ltmp2170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2171-Lfunc_begin28         ; >> Call Site 2 <<
	.uleb128 Ltmp2172-Ltmp2171              ;   Call between Ltmp2171 and Ltmp2172
	.uleb128 Ltmp2173-Lfunc_begin28         ;     jumps to Ltmp2173
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2172-Lfunc_begin28         ; >> Call Site 3 <<
	.uleb128 Lfunc_end28-Ltmp2172           ;   Call between Ltmp2172 and Lfunc_end28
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
Ltmp2349:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2349
Lttbase28:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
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
	b.ne	LBB47_23
; %bb.1:
Lloh2909:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2910:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2911:
	ldr	w8, [x8]
Lloh2912:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2913:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2914:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB47_3
; %bb.2:
	bl	_tsp_idle_timer_stop
	bl	_tsp_fast_timer_stop
Lloh2915:
	adrp	x19, _gLock@PAGE
Lloh2916:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2917:
	adrp	x8, _gShared@PAGE
Lloh2918:
	add	x8, x8, _gShared@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #160]
	str	q0, [x8, #192]
	str	xzr, [x8, #208]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh2919:
	adrp	x8, _gPassThrough@PAGE
Lloh2920:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh2921:
	adrp	x0, _gMachine@PAGE
Lloh2922:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh2923:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2924:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2925:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2350
	brk	#0xc471
Ltmp2350:
	b	_tsp_button_retire
LBB47_3:
	bl	_tsp_drop_stale_button
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	tbz	w8, #0, LBB47_10
; %bb.4:
	adrp	x19, _gButtonWin@PAGE
	ldr	x8, [x19, _gButtonWin@PAGEOFF]
	cbnz	x8, LBB47_6
; %bb.5:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
	cbz	w0, LBB47_23
LBB47_6:
	adrp	x20, _gSessionActive@PAGE
	ldrb	w8, [x20, _gSessionActive@PAGEOFF]
	tbnz	w8, #0, LBB47_20
; %bb.7:
Lloh2926:
	adrp	x0, _gMachine@PAGE
Lloh2927:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cbnz	w0, LBB47_19
; %bb.8:
Lloh2928:
	adrp	x0, _gLock@PAGE
Lloh2929:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2930:
	adrp	x8, _gShared@PAGE
Lloh2931:
	add	x8, x8, _gShared@PAGEOFF
	ldp	w9, w8, [x8]
	orr	w8, w9, w8
	cbz	w8, LBB47_11
; %bb.9:
Lloh2932:
	adrp	x0, _gLock@PAGE
Lloh2933:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB47_17
LBB47_10:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2351
	brk	#0xc471
Ltmp2351:
	b	_tsp_idle_timer_stop
LBB47_11:
Lloh2934:
	adrp	x8, _gShared@PAGE+60
Lloh2935:
	ldr	w21, [x8, _gShared@PAGEOFF+60]
Lloh2936:
	adrp	x0, _gLock@PAGE
Lloh2937:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	cbnz	w21, LBB47_17
; %bb.12:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	tbnz	w8, #0, LBB47_16
; %bb.13:
	adrp	x8, _gWindowInteractionDisabled@PAGE
	ldrb	w8, [x8, _gWindowInteractionDisabled@PAGEOFF]
	tbnz	w8, #0, LBB47_16
; %bb.14:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	ldrb	w8, [x8, _gPassThroughWindowHidden@PAGEOFF]
	tbnz	w8, #0, LBB47_16
; %bb.15:
Lloh2938:
	adrp	x8, _gPassThrough@PAGE
Lloh2939:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbz	w8, LBB47_17
LBB47_16:
Lloh2940:
	adrp	x1, l__unnamed_cfstring_.1098@PAGE
Lloh2941:
	add	x1, x1, l__unnamed_cfstring_.1098@PAGEOFF
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
LBB47_17:
	bl	_tsp_refresh_geometry
	ldr	x8, [x19, _gButtonWin@PAGEOFF]
	cbz	x8, LBB47_19
; %bb.18:
	bl	_tsp_layout_button
LBB47_19:
	ldrb	w8, [x20, _gSessionActive@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB47_23
LBB47_20:
Lloh2942:
	adrp	x20, _gLock@PAGE
Lloh2943:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh2944:
	adrp	x8, _gShared@PAGE
Lloh2945:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w19, [x8, #208]
	ldp	w21, w22, [x8]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	cbz	w22, LBB47_22
; %bb.21:
	bl	_CACurrentMediaTime
Lloh2946:
	adrp	x8, _gSimulatedUntil@PAGE
Lloh2947:
	ldr	d1, [x8, _gSimulatedUntil@PAGEOFF]
	fcmp	d0, d1
	b.ge	LBB47_24
LBB47_22:
	cbz	w21, LBB47_25
LBB47_23:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB47_24:
Lloh2948:
	adrp	x1, l__unnamed_cfstring_.1101@PAGE
Lloh2949:
	add	x1, x1, l__unnamed_cfstring_.1101@PAGEOFF
	b	LBB47_26
LBB47_25:
Lloh2950:
	adrp	x1, l__unnamed_cfstring_.1104@PAGE
Lloh2951:
	add	x1, x1, l__unnamed_cfstring_.1104@PAGEOFF
LBB47_26:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2352
	brk	#0xc471
Ltmp2352:
	b	_tsp_end_session
	.loh AdrpLdrGotLdr	Lloh2912, Lloh2913, Lloh2914
	.loh AdrpLdrGotLdr	Lloh2909, Lloh2910, Lloh2911
	.loh AdrpAdrp	Lloh2924, Lloh2925
	.loh AdrpAdrp	Lloh2923, Lloh2924
	.loh AdrpAdd	Lloh2921, Lloh2922
	.loh AdrpAdd	Lloh2919, Lloh2920
	.loh AdrpAdd	Lloh2917, Lloh2918
	.loh AdrpAdd	Lloh2915, Lloh2916
	.loh AdrpAdd	Lloh2926, Lloh2927
	.loh AdrpAdd	Lloh2930, Lloh2931
	.loh AdrpAdd	Lloh2928, Lloh2929
	.loh AdrpAdd	Lloh2932, Lloh2933
	.loh AdrpAdd	Lloh2936, Lloh2937
	.loh AdrpLdr	Lloh2934, Lloh2935
	.loh AdrpAdd	Lloh2938, Lloh2939
	.loh AdrpAdd	Lloh2940, Lloh2941
	.loh AdrpAdd	Lloh2944, Lloh2945
	.loh AdrpAdd	Lloh2942, Lloh2943
	.loh AdrpLdr	Lloh2946, Lloh2947
	.loh AdrpAdd	Lloh2948, Lloh2949
	.loh AdrpAdd	Lloh2950, Lloh2951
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
	cbz	x0, LBB48_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	str	xzr, [x19, _gIdleTimer@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2353
	brk	#0xc471
Ltmp2353:
	b	_objc_release
LBB48_2:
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
	adrp	x8, _gRemoteHitSaved@PAGE
	ldrb	w8, [x8, _gRemoteHitSaved@PAGEOFF]
	tbnz	w8, #0, LBB49_2
; %bb.1:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	cbz	w8, LBB49_4
LBB49_2:
	bl	_tsp_remote_is_usable
	cbz	w0, LBB49_4
; %bb.3:
	mov	w0, #0                          ; =0x0
	bl	_tsp_remote_set_passthrough
LBB49_4:
	bl	_tsp_remote_reset_state
Lloh2952:
	adrp	x19, _gLock@PAGE
Lloh2953:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2954:
	adrp	x20, _gShared@PAGE
Lloh2955:
	add	x20, x20, _gShared@PAGEOFF
	mov	x0, x20
	bl	_tsp_gate_force_end
	str	wzr, [x20, #120]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	adrp	x19, _gButtonWin@PAGE
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	cbz	x0, LBB49_6
; %bb.5:
	bl	_tsp_retire_object
LBB49_6:
	adrp	x20, _gButtonView@PAGE
	ldr	x0, [x20, _gButtonView@PAGEOFF]
	cbz	x0, LBB49_8
; %bb.7:
	bl	_tsp_retire_object
LBB49_8:
	adrp	x21, _gButtonLabel@PAGE
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
	cbz	x0, LBB49_10
; %bb.9:
	bl	_tsp_retire_object
LBB49_10:
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	str	xzr, [x19, _gButtonWin@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x20, _gButtonView@PAGEOFF]
	str	xzr, [x20, _gButtonView@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
	str	xzr, [x21, _gButtonLabel@PAGEOFF]
	bl	_objc_release
Lloh2956:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
Lloh2957:
	adrp	x8, _gButtonWindowSBpid@PAGE
	str	xzr, [x8, _gButtonWindowSBpid@PAGEOFF]
Lloh2958:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh2959:
	adrp	x8, _gPassThrough@PAGE
Lloh2960:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh2954, Lloh2955
	.loh AdrpAdd	Lloh2952, Lloh2953
	.loh AdrpAdd	Lloh2959, Lloh2960
	.loh AdrpAdrp	Lloh2958, Lloh2959
	.loh AdrpAdrp	Lloh2957, Lloh2958
	.loh AdrpAdrp	Lloh2956, Lloh2957
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_remote_reset_state
_tsp_remote_reset_state:                ; @tsp_remote_reset_state
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh2961:
	adrp	x8, _gRemoteWinClass@PAGE
	str	xzr, [x8, _gRemoteWinClass@PAGEOFF]
Lloh2962:
	adrp	x8, _gRemoteViewClass@PAGE
	str	xzr, [x8, _gRemoteViewClass@PAGEOFF]
Lloh2963:
	adrp	x8, _gRemoteWinRemote@PAGE
	str	xzr, [x8, _gRemoteWinRemote@PAGEOFF]
Lloh2964:
	adrp	x8, _gRemoteWinHitOrig@PAGE
	str	xzr, [x8, _gRemoteWinHitOrig@PAGEOFF]
Lloh2965:
	adrp	x8, _gRemoteWinInsideOrig@PAGE
	str	xzr, [x8, _gRemoteWinInsideOrig@PAGEOFF]
Lloh2966:
	adrp	x8, _gRemoteViewHitOrig@PAGE
	str	xzr, [x8, _gRemoteViewHitOrig@PAGEOFF]
Lloh2967:
	adrp	x8, _gRemoteViewInsideOrig@PAGE
	str	xzr, [x8, _gRemoteViewInsideOrig@PAGEOFF]
Lloh2968:
	adrp	x8, _gRemoteZeroImp@PAGE
	str	xzr, [x8, _gRemoteZeroImp@PAGEOFF]
Lloh2969:
	adrp	x8, _gRemoteHitSaved@PAGE
	strb	wzr, [x8, _gRemoteHitSaved@PAGEOFF]
Lloh2970:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	wzr, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2971:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
Lloh2972:
	adrp	x8, _gRemoteClassOk@PAGE
	strb	wzr, [x8, _gRemoteClassOk@PAGEOFF]
Lloh2973:
	adrp	x8, _gRemoteWinClassName@PAGE
	ldr	x0, [x8, _gRemoteWinClassName@PAGEOFF]
	str	xzr, [x8, _gRemoteWinClassName@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRemoteViewClassName@PAGE
	ldr	x0, [x8, _gRemoteViewClassName@PAGEOFF]
	str	xzr, [x8, _gRemoteViewClassName@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRemoteWinSuperName@PAGE
	ldr	x0, [x8, _gRemoteWinSuperName@PAGEOFF]
	str	xzr, [x8, _gRemoteWinSuperName@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gRemoteViewSuperName@PAGE
	ldr	x0, [x8, _gRemoteViewSuperName@PAGEOFF]
	str	xzr, [x8, _gRemoteViewSuperName@PAGEOFF]
	bl	_objc_release
Lloh2974:
	adrp	x8, _gRemoteWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x8, _gRemoteWinHasIgnoresHitTestIvar@PAGEOFF]
Lloh2975:
	adrp	x8, _gRemoteViewHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x8, _gRemoteViewHasIgnoresHitTestIvar@PAGEOFF]
Lloh2976:
	adrp	x8, _gWindowInteractionDisabled@PAGE
	strb	wzr, [x8, _gWindowInteractionDisabled@PAGEOFF]
Lloh2977:
	adrp	x8, _gPassThroughWindowHidden@PAGE
	strb	wzr, [x8, _gPassThroughWindowHidden@PAGEOFF]
Lloh2978:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x0, [x8, _gRemotePassThroughError@PAGEOFF]
	str	xzr, [x8, _gRemotePassThroughError@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2354
	brk	#0xc471
Ltmp2354:
	b	_objc_release
	.loh AdrpAdrp	Lloh2977, Lloh2978
	.loh AdrpAdrp	Lloh2976, Lloh2977
	.loh AdrpAdrp	Lloh2975, Lloh2976
	.loh AdrpAdrp	Lloh2974, Lloh2975
	.loh AdrpAdrp	Lloh2972, Lloh2973
	.loh AdrpAdrp	Lloh2971, Lloh2972
	.loh AdrpAdrp	Lloh2970, Lloh2971
	.loh AdrpAdrp	Lloh2969, Lloh2970
	.loh AdrpAdrp	Lloh2968, Lloh2969
	.loh AdrpAdrp	Lloh2967, Lloh2968
	.loh AdrpAdrp	Lloh2966, Lloh2967
	.loh AdrpAdrp	Lloh2965, Lloh2966
	.loh AdrpAdrp	Lloh2964, Lloh2965
	.loh AdrpAdrp	Lloh2963, Lloh2964
	.loh AdrpAdrp	Lloh2962, Lloh2963
	.loh AdrpAdrp	Lloh2961, Lloh2962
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
	cbnz	x0, LBB51_2
; %bb.1:
Lloh2979:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.716@PAGE
Lloh2980:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.716@PAGEOFF]
Lloh2981:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.718@PAGE
Lloh2982:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.718@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, _gRetiredProxies@PAGEOFF]
	str	x0, [x20, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
LBB51_2:
Lloh2983:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh2984:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2355
	brk	#0xc471
Ltmp2355:
	b	_objc_release
	.loh AdrpLdr	Lloh2981, Lloh2982
	.loh AdrpAdrp	Lloh2979, Lloh2981
	.loh AdrpLdr	Lloh2979, Lloh2980
	.loh AdrpLdr	Lloh2983, Lloh2984
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_active_scene
_tsp_active_scene:                      ; @tsp_active_scene
Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception29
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
Lloh2985:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2986:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2987:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2988:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1120@PAGE
Lloh2989:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1120@PAGEOFF]
Lloh2990:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1122@PAGE
Lloh2991:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1122@PAGEOFF]
Ltmp2174:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2175:
; %bb.1:
Ltmp2176:
	mov	x19, x0
Lloh2992:
	adrp	x0, l__unnamed_cfstring_.1137@PAGE
Lloh2993:
	add	x0, x0, l__unnamed_cfstring_.1137@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp2177:
; %bb.2:
Ltmp2178:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp2179:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.722@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB52_26
; %bb.4:
Ltmp2181:
Lloh2994:
	adrp	x0, l__unnamed_cfstring_.1137@PAGE
Lloh2995:
	add	x0, x0, l__unnamed_cfstring_.1137@PAGEOFF
	bl	_NSSelectorFromString
Ltmp2182:
; %bb.5:
	mov	x2, x0
Lloh2996:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1139@PAGE
Lloh2997:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1139@PAGEOFF]
Ltmp2183:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2184:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.722@PAGEOFF]
Ltmp2186:
Lloh2998:
	adrp	x0, l__unnamed_nsarray_.1148@PAGE
Lloh2999:
	add	x0, x0, l__unnamed_nsarray_.1148@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2187:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB52_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh3000:
	adrp	x25, l__unnamed_nsarray_.1148@PAGE
Lloh3001:
	add	x25, x25, l__unnamed_nsarray_.1148@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.1149@PAGE
LBB52_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB52_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB52_10:                               ;   Parent Loop BB52_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB52_12
; %bb.11:                               ;   in Loop: Header=BB52_10 Depth=2
Ltmp2189:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp2190:
LBB52_12:                               ;   in Loop: Header=BB52_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp2192:
	bl	_NSSelectorFromString
Ltmp2193:
; %bb.13:                               ;   in Loop: Header=BB52_10 Depth=2
	cbz	x28, LBB52_21
; %bb.14:                               ;   in Loop: Header=BB52_10 Depth=2
Ltmp2194:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp2195:
; %bb.15:                               ;   in Loop: Header=BB52_10 Depth=2
	tbz	w0, #0, LBB52_21
; %bb.16:                               ;   in Loop: Header=BB52_10 Depth=2
Ltmp2197:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2198:
; %bb.17:                               ;   in Loop: Header=BB52_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.1149@PAGEOFF]
Ltmp2199:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2200:
; %bb.18:                               ;   in Loop: Header=BB52_10 Depth=2
Ltmp2201:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp2202:
; %bb.19:                               ;   in Loop: Header=BB52_10 Depth=2
	tbnz	w0, #0, LBB52_50
; %bb.20:                               ;   in Loop: Header=BB52_10 Depth=2
Ltmp2204:
	mov	x0, x21
	bl	_objc_release
Ltmp2205:
LBB52_21:                               ;   in Loop: Header=BB52_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB52_10
; %bb.22:                               ;   in Loop: Header=BB52_9 Depth=1
Ltmp2206:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2207:
; %bb.23:                               ;   in Loop: Header=BB52_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB52_9
LBB52_24:
Ltmp2209:
	mov	x0, x28
	bl	_objc_release
Ltmp2210:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB52_26:
Ltmp2211:
Lloh3002:
	adrp	x0, l__unnamed_cfstring_.1152@PAGE
Lloh3003:
	add	x0, x0, l__unnamed_cfstring_.1152@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp2212:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh3004:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1154@PAGE
Lloh3005:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1154@PAGEOFF]
Ltmp2214:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2215:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.722@PAGEOFF]
Ltmp2216:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2217:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB52_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.1149@PAGE
LBB52_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB52_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh3006:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1156@PAGE
Lloh3007:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.1156@PAGEOFF]
LBB52_32:                               ;   Parent Loop BB52_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB52_34
; %bb.33:                               ;   in Loop: Header=BB52_32 Depth=2
Ltmp2219:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp2220:
LBB52_34:                               ;   in Loop: Header=BB52_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.1149@PAGEOFF]
Ltmp2221:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2222:
; %bb.35:                               ;   in Loop: Header=BB52_32 Depth=2
Ltmp2223:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp2224:
; %bb.36:                               ;   in Loop: Header=BB52_32 Depth=2
	tbz	w0, #0, LBB52_45
; %bb.37:                               ;   in Loop: Header=BB52_32 Depth=2
	cbz	x22, LBB52_40
; %bb.38:                               ;   in Loop: Header=BB52_32 Depth=2
Ltmp2226:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp2227:
; %bb.39:                               ;   in Loop: Header=BB52_32 Depth=2
	mov	x27, x0
	b	LBB52_41
LBB52_40:                               ;   in Loop: Header=BB52_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB52_41:                               ;   in Loop: Header=BB52_32 Depth=2
Ltmp2228:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2229:
; %bb.42:                               ;   in Loop: Header=BB52_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB52_45
; %bb.43:                               ;   in Loop: Header=BB52_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp2231:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2232:
; %bb.44:                               ;   in Loop: Header=BB52_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB52_45:                               ;   in Loop: Header=BB52_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB52_32
; %bb.46:                               ;   in Loop: Header=BB52_31 Depth=1
Ltmp2233:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2234:
; %bb.47:                               ;   in Loop: Header=BB52_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB52_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB52_50
LBB52_49:
	mov	x21, #0                         ; =0x0
LBB52_50:
Ltmp2236:
	mov	x0, x28
	bl	_objc_release
Ltmp2237:
; %bb.51:
Ltmp2238:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2239:
LBB52_52:
	ldur	x8, [x29, #-96]
Lloh3008:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh3009:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh3010:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB52_54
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
	tbz	x16, #62, Ltmp2356
	brk	#0xc471
Ltmp2356:
	b	_objc_autoreleaseReturnValue
LBB52_54:
	bl	___stack_chk_fail
LBB52_55:
Ltmp2188:
	b	LBB52_69
LBB52_56:
Ltmp2213:
	b	LBB52_69
LBB52_57:
Ltmp2208:
	b	LBB52_69
LBB52_58:
Ltmp2185:
	b	LBB52_69
LBB52_59:
Ltmp2218:
	b	LBB52_69
LBB52_60:
Ltmp2180:
	b	LBB52_69
LBB52_61:
Ltmp2235:
	b	LBB52_69
LBB52_62:
Ltmp2191:
	b	LBB52_69
LBB52_63:
Ltmp2203:
	b	LBB52_69
LBB52_64:
Ltmp2196:
	b	LBB52_69
LBB52_65:
Ltmp2240:
LBB52_66:
	bl	__Unwind_Resume
LBB52_67:
Ltmp2230:
	b	LBB52_69
LBB52_68:
Ltmp2225:
LBB52_69:
	cmp	w1, #1
	b.ne	LBB52_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB52_52
	.loh AdrpLdr	Lloh2990, Lloh2991
	.loh AdrpAdrp	Lloh2988, Lloh2990
	.loh AdrpLdr	Lloh2988, Lloh2989
	.loh AdrpLdrGotLdr	Lloh2985, Lloh2986, Lloh2987
	.loh AdrpAdd	Lloh2992, Lloh2993
	.loh AdrpAdd	Lloh2994, Lloh2995
	.loh AdrpLdr	Lloh2996, Lloh2997
	.loh AdrpAdd	Lloh2998, Lloh2999
	.loh AdrpAdd	Lloh3000, Lloh3001
	.loh AdrpAdd	Lloh3002, Lloh3003
	.loh AdrpLdr	Lloh3004, Lloh3005
	.loh AdrpLdr	Lloh3006, Lloh3007
	.loh AdrpLdrGotLdr	Lloh3008, Lloh3009, Lloh3010
Lfunc_end29:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table52:
Lexception29:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase29-Lttbaseref29
Lttbaseref29:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end29-Lcst_begin29
Lcst_begin29:
	.uleb128 Ltmp2174-Lfunc_begin29         ; >> Call Site 1 <<
	.uleb128 Ltmp2179-Ltmp2174              ;   Call between Ltmp2174 and Ltmp2179
	.uleb128 Ltmp2180-Lfunc_begin29         ;     jumps to Ltmp2180
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2181-Lfunc_begin29         ; >> Call Site 2 <<
	.uleb128 Ltmp2184-Ltmp2181              ;   Call between Ltmp2181 and Ltmp2184
	.uleb128 Ltmp2185-Lfunc_begin29         ;     jumps to Ltmp2185
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2186-Lfunc_begin29         ; >> Call Site 3 <<
	.uleb128 Ltmp2187-Ltmp2186              ;   Call between Ltmp2186 and Ltmp2187
	.uleb128 Ltmp2188-Lfunc_begin29         ;     jumps to Ltmp2188
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2189-Lfunc_begin29         ; >> Call Site 4 <<
	.uleb128 Ltmp2190-Ltmp2189              ;   Call between Ltmp2189 and Ltmp2190
	.uleb128 Ltmp2191-Lfunc_begin29         ;     jumps to Ltmp2191
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2192-Lfunc_begin29         ; >> Call Site 5 <<
	.uleb128 Ltmp2195-Ltmp2192              ;   Call between Ltmp2192 and Ltmp2195
	.uleb128 Ltmp2196-Lfunc_begin29         ;     jumps to Ltmp2196
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2197-Lfunc_begin29         ; >> Call Site 6 <<
	.uleb128 Ltmp2202-Ltmp2197              ;   Call between Ltmp2197 and Ltmp2202
	.uleb128 Ltmp2203-Lfunc_begin29         ;     jumps to Ltmp2203
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2204-Lfunc_begin29         ; >> Call Site 7 <<
	.uleb128 Ltmp2205-Ltmp2204              ;   Call between Ltmp2204 and Ltmp2205
	.uleb128 Ltmp2240-Lfunc_begin29         ;     jumps to Ltmp2240
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2206-Lfunc_begin29         ; >> Call Site 8 <<
	.uleb128 Ltmp2207-Ltmp2206              ;   Call between Ltmp2206 and Ltmp2207
	.uleb128 Ltmp2208-Lfunc_begin29         ;     jumps to Ltmp2208
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2209-Lfunc_begin29         ; >> Call Site 9 <<
	.uleb128 Ltmp2210-Ltmp2209              ;   Call between Ltmp2209 and Ltmp2210
	.uleb128 Ltmp2240-Lfunc_begin29         ;     jumps to Ltmp2240
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2211-Lfunc_begin29         ; >> Call Site 10 <<
	.uleb128 Ltmp2212-Ltmp2211              ;   Call between Ltmp2211 and Ltmp2212
	.uleb128 Ltmp2213-Lfunc_begin29         ;     jumps to Ltmp2213
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2214-Lfunc_begin29         ; >> Call Site 11 <<
	.uleb128 Ltmp2217-Ltmp2214              ;   Call between Ltmp2214 and Ltmp2217
	.uleb128 Ltmp2218-Lfunc_begin29         ;     jumps to Ltmp2218
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2219-Lfunc_begin29         ; >> Call Site 12 <<
	.uleb128 Ltmp2224-Ltmp2219              ;   Call between Ltmp2219 and Ltmp2224
	.uleb128 Ltmp2225-Lfunc_begin29         ;     jumps to Ltmp2225
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2226-Lfunc_begin29         ; >> Call Site 13 <<
	.uleb128 Ltmp2229-Ltmp2226              ;   Call between Ltmp2226 and Ltmp2229
	.uleb128 Ltmp2230-Lfunc_begin29         ;     jumps to Ltmp2230
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2229-Lfunc_begin29         ; >> Call Site 14 <<
	.uleb128 Ltmp2231-Ltmp2229              ;   Call between Ltmp2229 and Ltmp2231
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2231-Lfunc_begin29         ; >> Call Site 15 <<
	.uleb128 Ltmp2232-Ltmp2231              ;   Call between Ltmp2231 and Ltmp2232
	.uleb128 Ltmp2240-Lfunc_begin29         ;     jumps to Ltmp2240
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2233-Lfunc_begin29         ; >> Call Site 16 <<
	.uleb128 Ltmp2234-Ltmp2233              ;   Call between Ltmp2233 and Ltmp2234
	.uleb128 Ltmp2235-Lfunc_begin29         ;     jumps to Ltmp2235
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2236-Lfunc_begin29         ; >> Call Site 17 <<
	.uleb128 Ltmp2239-Ltmp2236              ;   Call between Ltmp2236 and Ltmp2239
	.uleb128 Ltmp2240-Lfunc_begin29         ;     jumps to Ltmp2240
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2239-Lfunc_begin29         ; >> Call Site 18 <<
	.uleb128 Lfunc_end29-Ltmp2239           ;   Call between Ltmp2239 and Lfunc_end29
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
Ltmp2357:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2357
Lttbase29:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __tsp_fast_timer_start_block_invoke
lCPI53_0:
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
	b.ne	LBB53_27
; %bb.1:
Lloh3011:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh3012:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh3013:
	ldr	w8, [x8]
Lloh3014:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh3015:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh3016:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB53_3
; %bb.2:
	bl	_tsp_fast_timer_stop
Lloh3017:
	adrp	x19, _gLock@PAGE
Lloh3018:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh3019:
	adrp	x8, _gShared@PAGE
Lloh3020:
	add	x8, x8, _gShared@PAGEOFF
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8]
	stp	q0, q0, [x8, #32]
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #160]
	str	q0, [x8, #192]
	str	xzr, [x8, #208]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh3021:
	adrp	x8, _gPassThrough@PAGE
Lloh3022:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh3023:
	adrp	x0, _gMachine@PAGE
Lloh3024:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh3025:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh3026:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh3027:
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
	tbz	x16, #62, Ltmp2358
	brk	#0xc471
Ltmp2358:
	b	_tsp_button_retire
LBB53_3:
	bl	_tsp_drop_stale_button
	adrp	x8, _gSessionActive@PAGE
	ldrb	w8, [x8, _gSessionActive@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB53_8
; %bb.4:
Lloh3028:
	adrp	x0, _gMachine@PAGE
Lloh3029:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cbz	w0, LBB53_8
; %bb.5:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh3030:
	adrp	x20, _gLock@PAGE
Lloh3031:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh3032:
	adrp	x8, _gShared@PAGE
Lloh3033:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w19, [x8, #208]
	ldr	w21, [x8, #56]
	ldp	w22, w23, [x8]
	ldp	d9, d10, [x8, #160]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	cbz	w23, LBB53_9
; %bb.6:
Lloh3034:
	adrp	x8, _gSimulatedUntil@PAGE
Lloh3035:
	ldr	d0, [x8, _gSimulatedUntil@PAGEOFF]
	fcmp	d8, d0
	b.lt	LBB53_9
; %bb.7:
Lloh3036:
	adrp	x1, l__unnamed_cfstring_.1101@PAGE
Lloh3037:
	add	x1, x1, l__unnamed_cfstring_.1101@PAGEOFF
	b	LBB53_22
LBB53_8:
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
	tbz	x16, #62, Ltmp2359
	brk	#0xc471
Ltmp2359:
	b	_tsp_fast_timer_stop
LBB53_9:
	cbz	w22, LBB53_21
; %bb.10:
	adrp	x22, _gMachine@PAGE
	ldr	w8, [x22, _gMachine@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB53_13
; %bb.11:
	cbz	w21, LBB53_13
; %bb.12:
Lloh3038:
	adrp	x8, _gCfg@PAGE+64
Lloh3039:
	ldr	d3, [x8, _gCfg@PAGEOFF+64]
Lloh3040:
	adrp	x19, _gMachine@PAGE
Lloh3041:
	add	x19, x19, _gMachine@PAGEOFF
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_tsp_machine_move
	mov	x0, x19
	bl	_tsp_machine_spamming
	cbz	w0, LBB53_23
LBB53_13:
Lloh3042:
	adrp	x19, _gMachine@PAGE
Lloh3043:
	add	x19, x19, _gMachine@PAGEOFF
	mov	x0, x19
	bl	_tsp_machine_spamming
	mov	x21, x0
	str	wzr, [sp, #60]
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
Lloh3044:
	adrp	x8, lCPI53_0@PAGE
Lloh3045:
	ldr	d11, [x8, lCPI53_0@PAGEOFF]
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
Lloh3046:
	adrp	x20, _gCfg@PAGE
Lloh3047:
	add	x20, x20, _gCfg@PAGEOFF
	add	x2, sp, #60
	mov	x0, x19
	mov.16b	v0, v8
	mov	x1, x20
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_tsp_machine_tick
	mov	x19, x0
	cbnz	w21, LBB53_16
; %bb.14:
Lloh3048:
	adrp	x0, _gMachine@PAGE
Lloh3049:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
	cbz	w0, LBB53_16
; %bb.15:
Lloh3050:
	adrp	x8, _gLongPressStarts@PAGE
	ldr	x9, [x8, _gLongPressStarts@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gLongPressStarts@PAGEOFF]
Lloh3051:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh3052:
	adrp	x9, l__unnamed_cfstring_.1281@PAGE
Lloh3053:
	add	x9, x9, l__unnamed_cfstring_.1281@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh3054:
	adrp	x8, _gButtonUx@PAGE
Lloh3055:
	ldr	d10, [x8, _gButtonUx@PAGEOFF]
Lloh3056:
	adrp	x8, _gButtonUy@PAGE
Lloh3057:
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
Lloh3058:
	adrp	x0, l__unnamed_cfstring_.1284@PAGE
Lloh3059:
	add	x0, x0, l__unnamed_cfstring_.1284@PAGEOFF
	str	d10, [sp]
	bl	_rl_log
LBB53_16:
	cbz	w19, LBB53_27
; %bb.17:
	ldr	w8, [sp, #60]
	cmp	w8, #3
	b.eq	LBB53_26
; %bb.18:
	cmp	w8, #2
	b.eq	LBB53_24
; %bb.19:
	cmp	w8, #1
	b.ne	LBB53_27
; %bb.20:
	mov.16b	v0, v8
	bl	_tsp_do_tap_down
	b	LBB53_27
LBB53_21:
Lloh3060:
	adrp	x1, l__unnamed_cfstring_.1278@PAGE
Lloh3061:
	add	x1, x1, l__unnamed_cfstring_.1278@PAGEOFF
LBB53_22:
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
	tbz	x16, #62, Ltmp2360
	brk	#0xc471
Ltmp2360:
	b	_tsp_end_session
LBB53_23:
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
	tbz	x16, #62, Ltmp2361
	brk	#0xc471
Ltmp2361:
	b	_tsp_apply_button_style
LBB53_24:
	mov.16b	v0, v8
	bl	_tsp_do_tap_up
	ldr	w8, [x22, _gMachine@PAGEOFF]
	cmp	w8, #4
	b.ne	LBB53_27
; %bb.25:
	adrp	x8, _gSpamFault@PAGE
	ldrb	w8, [x8, _gSpamFault@PAGEOFF]
	tbnz	w8, #0, LBB53_27
LBB53_26:
Lloh3062:
	adrp	x0, l__unnamed_cfstring_.1287@PAGE
Lloh3063:
	add	x0, x0, l__unnamed_cfstring_.1287@PAGEOFF
	bl	_tsp_finish_spam
LBB53_27:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
	.loh AdrpLdrGotLdr	Lloh3014, Lloh3015, Lloh3016
	.loh AdrpLdrGotLdr	Lloh3011, Lloh3012, Lloh3013
	.loh AdrpAdrp	Lloh3026, Lloh3027
	.loh AdrpAdrp	Lloh3025, Lloh3026
	.loh AdrpAdd	Lloh3023, Lloh3024
	.loh AdrpAdd	Lloh3021, Lloh3022
	.loh AdrpAdd	Lloh3019, Lloh3020
	.loh AdrpAdd	Lloh3017, Lloh3018
	.loh AdrpAdd	Lloh3028, Lloh3029
	.loh AdrpAdd	Lloh3032, Lloh3033
	.loh AdrpAdd	Lloh3030, Lloh3031
	.loh AdrpLdr	Lloh3034, Lloh3035
	.loh AdrpAdd	Lloh3036, Lloh3037
	.loh AdrpAdd	Lloh3040, Lloh3041
	.loh AdrpLdr	Lloh3038, Lloh3039
	.loh AdrpAdd	Lloh3046, Lloh3047
	.loh AdrpLdr	Lloh3044, Lloh3045
	.loh AdrpAdd	Lloh3042, Lloh3043
	.loh AdrpAdd	Lloh3048, Lloh3049
	.loh AdrpAdd	Lloh3058, Lloh3059
	.loh AdrpLdr	Lloh3056, Lloh3057
	.loh AdrpAdrp	Lloh3054, Lloh3056
	.loh AdrpLdr	Lloh3054, Lloh3055
	.loh AdrpAdd	Lloh3052, Lloh3053
	.loh AdrpAdrp	Lloh3050, Lloh3051
	.loh AdrpAdd	Lloh3060, Lloh3061
	.loh AdrpAdd	Lloh3062, Lloh3063
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_do_tap_down
lCPI54_0:
	.quad	0x412e848000000000              ; double 1.0E+6
lCPI54_1:
	.quad	0x408f400000000000              ; double 1000
lCPI54_2:
	.quad	0x40ed4c0000000000              ; double 6.0E+4
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_do_tap_down:                       ; @tsp_do_tap_down
	.cfi_startproc
; %bb.0:
Lloh3064:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh3065:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh3066:
	ldr	w8, [x8]
Lloh3067:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh3068:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh3069:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB54_29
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
Lloh3070:
	adrp	x27, _gCfg@PAGE
Lloh3071:
	add	x27, x27, _gCfg@PAGEOFF
	ldr	w19, [x27, #80]
Lloh3072:
	adrp	x8, _gButtonUx@PAGE
Lloh3073:
	ldr	d9, [x8, _gButtonUx@PAGEOFF]
Lloh3074:
	adrp	x8, _gButtonUy@PAGE
Lloh3075:
	ldr	d10, [x8, _gButtonUy@PAGEOFF]
	ldr	d11, [x27]
	ldp	d13, d12, [sp, #152]
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
Lloh3076:
	adrp	x8, lCPI54_0@PAGE
Lloh3077:
	ldr	d15, [x8, lCPI54_0@PAGEOFF]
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
	cbz	w0, LBB54_8
; %bb.2:
	ldp	d1, d0, [sp, #136]
Lloh3078:
	adrp	x0, l__unnamed_cfstring_.609@PAGE
Lloh3079:
	add	x0, x0, l__unnamed_cfstring_.609@PAGEOFF
Lloh3080:
	adrp	x2, l__unnamed_cfstring_.571@PAGE
Lloh3081:
	add	x2, x2, l__unnamed_cfstring_.571@PAGEOFF
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh3082:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh3083:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh3084:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh3085:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh3086:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh3087:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB54_10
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
	b.le	LBB54_13
; %bb.4:
	fsub	d0, d8, d0
Lloh3088:
	adrp	x8, lCPI54_1@PAGE
Lloh3089:
	ldr	d1, [x8, lCPI54_1@PAGEOFF]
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
	b.eq	LBB54_13
; %bb.5:
Lloh3090:
	adrp	x8, lCPI54_2@PAGE
Lloh3091:
	ldr	d0, [x8, lCPI54_2@PAGEOFF]
	fcmp	d9, d0
	b.pl	LBB54_13
; %bb.6:
	adrp	x9, _gIntervalSampleCount@PAGE
	ldrsw	x8, [x9, _gIntervalSampleCount@PAGEOFF]
	cmp	w8, #63
	b.gt	LBB54_12
; %bb.7:
	add	w10, w8, #1
	str	w10, [x9, _gIntervalSampleCount@PAGEOFF]
Lloh3092:
	adrp	x9, _gIntervalSamples@PAGE
Lloh3093:
	add	x9, x9, _gIntervalSamples@PAGEOFF
	str	d9, [x9, x8, lsl #3]
	b	LBB54_13
LBB54_8:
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
Lloh3094:
	adrp	x9, l__unnamed_cfstring_.1290@PAGE
Lloh3095:
	add	x9, x9, l__unnamed_cfstring_.1290@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh3096:
	adrp	x0, _gMachine@PAGE
Lloh3097:
	add	x0, x0, _gMachine@PAGEOFF
	mov.16b	v0, v8
	bl	_tsp_machine_down_failed
	ldr	w8, [x19, _gConsecutiveFailures@PAGEOFF]
	cmp	w8, #5
	b.lt	LBB54_28
; %bb.9:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh3098:
	adrp	x0, l__unnamed_cfstring_.1293@PAGE
Lloh3099:
	add	x0, x0, l__unnamed_cfstring_.1293@PAGEOFF
	bl	_tsp_finish_spam
	b	LBB54_28
LBB54_10:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
	adrp	x22, _gConsecutiveFailures@PAGE
	ldr	w8, [x22, _gConsecutiveFailures@PAGEOFF]
	add	w8, w8, #1
	str	w8, [x22, _gConsecutiveFailures@PAGEOFF]
Lloh3100:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3101:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh3102:
	adrp	x2, l__unnamed_cfstring_.645@PAGE
Lloh3103:
	add	x2, x2, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh3104:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh3105:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Lloh3106:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh3107:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	str	x8, [sp]
Lloh3108:
	adrp	x2, l__unnamed_cfstring_.1296@PAGE
Lloh3109:
	add	x2, x2, l__unnamed_cfstring_.1296@PAGEOFF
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
Lloh3110:
	adrp	x0, _gMachine@PAGE
Lloh3111:
	add	x0, x0, _gMachine@PAGEOFF
	mov.16b	v0, v8
	bl	_tsp_machine_down_failed
	ldr	x8, [x21, _gLastError@PAGEOFF]
	ldr	w9, [x22, _gConsecutiveFailures@PAGEOFF]
	stp	x9, x8, [sp]
Lloh3112:
	adrp	x0, l__unnamed_cfstring_.1299@PAGE
Lloh3113:
	add	x0, x0, l__unnamed_cfstring_.1299@PAGEOFF
	bl	_rl_log
	ldr	w8, [x22, _gConsecutiveFailures@PAGEOFF]
	cmp	w8, #5
	b.lt	LBB54_27
; %bb.11:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh3114:
	adrp	x0, l__unnamed_cfstring_.1302@PAGE
Lloh3115:
	add	x0, x0, l__unnamed_cfstring_.1302@PAGEOFF
	bl	_tsp_finish_spam
	b	LBB54_27
LBB54_12:
Lloh3116:
	adrp	x20, _gIntervalSamples@PAGE
Lloh3117:
	add	x20, x20, _gIntervalSamples@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d9, [x20, #504]
LBB54_13:
	str	d8, [x21, _gLastDownAt@PAGEOFF]
Lloh3118:
	adrp	x8, _gPendingDown@PAGE
	mov	w21, #1                         ; =0x1
	strb	w21, [x8, _gPendingDown@PAGEOFF]
	ldp	d0, d1, [sp, #136]
Lloh3119:
	adrp	x8, _gPendingUx@PAGE
	str	d1, [x8, _gPendingUx@PAGEOFF]
Lloh3120:
	adrp	x8, _gPendingUy@PAGE
	str	d0, [x8, _gPendingUy@PAGEOFF]
Lloh3121:
	adrp	x8, _gPendingDownAt@PAGE
	str	d8, [x8, _gPendingDownAt@PAGEOFF]
Lloh3122:
	adrp	x20, _gLock@PAGE
Lloh3123:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
	adrp	x8, _gShared@PAGE+60
	str	w21, [x8, _gShared@PAGEOFF+60]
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
	ldp	d10, d9, [sp, #136]
	fmov	x8, d9
	fmov	x9, d10
	and	x10, x8, #0x7fffffffffffffff
	and	x8, x9, #0x7fffffffffffffff
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
	cset	w8, gt
	cmp	x10, x9
	b.gt	LBB54_18
; %bb.14:
	tbnz	w8, #0, LBB54_18
; %bb.15:
	adrp	x8, _gPointSampleCount@PAGE
	ldrsw	x9, [x8, _gPointSampleCount@PAGEOFF]
	cmp	w9, #63
	b.gt	LBB54_17
; %bb.16:
Lloh3124:
	adrp	x10, _gPointXs@PAGE
Lloh3125:
	add	x10, x10, _gPointXs@PAGEOFF
	str	d9, [x10, x9, lsl #3]
Lloh3126:
	adrp	x10, _gPointYs@PAGE
Lloh3127:
	add	x10, x10, _gPointYs@PAGEOFF
	str	d10, [x10, x9, lsl #3]
	add	w9, w9, #1
	str	w9, [x8, _gPointSampleCount@PAGEOFF]
	b	LBB54_18
LBB54_17:
Lloh3128:
	adrp	x20, _gPointXs@PAGE
Lloh3129:
	add	x20, x20, _gPointXs@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
Lloh3130:
	adrp	x21, _gPointYs@PAGE
Lloh3131:
	add	x21, x21, _gPointYs@PAGEOFF
	add	x1, x21, #8
	mov	x0, x21
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d9, [x20, #504]
	str	d10, [x21, #504]
LBB54_18:
Lloh3132:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh3133:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh3134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh3135:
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
Lloh3136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh3137:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh3138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1318@PAGE
Lloh3139:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1318@PAGEOFF]
Lloh3140:
	adrp	x8, l__unnamed_cfstring_.1316@PAGE
Lloh3141:
	add	x8, x8, l__unnamed_cfstring_.1316@PAGEOFF
	stp	x8, xzr, [sp, #96]
Lloh3142:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.1313@PAGE
Lloh3143:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.1313@PAGEOFF
Lloh3144:
	adrp	x9, l__unnamed_cfstring_.1311@PAGE
Lloh3145:
	add	x9, x9, l__unnamed_cfstring_.1311@PAGEOFF
	stp	x9, x8, [sp, #80]
Lloh3146:
	adrp	x8, l__unnamed_cfstring_.895@PAGE
Lloh3147:
	add	x8, x8, l__unnamed_cfstring_.895@PAGEOFF
Lloh3148:
	adrp	x9, l__unnamed_cfstring_.1308@PAGE
Lloh3149:
	add	x9, x9, l__unnamed_cfstring_.1308@PAGEOFF
	stp	x8, x0, [sp, #64]
	stp	x9, x25, [sp, #48]
Lloh3150:
	adrp	x8, l__unnamed_cfstring_.1305@PAGE
Lloh3151:
	add	x8, x8, l__unnamed_cfstring_.1305@PAGEOFF
	stp	x8, x24, [sp, #32]
Lloh3152:
	adrp	x8, l__unnamed_cfstring_.615@PAGE
Lloh3153:
	add	x8, x8, l__unnamed_cfstring_.615@PAGEOFF
Lloh3154:
	adrp	x9, l__unnamed_cfstring_.612@PAGE
Lloh3155:
	add	x9, x9, l__unnamed_cfstring_.612@PAGEOFF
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
	cbnz	x0, LBB54_20
; %bb.19:
Lloh3156:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.716@PAGE
Lloh3157:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.716@PAGEOFF]
Lloh3158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.718@PAGE
Lloh3159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.718@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, _gLastPoints@PAGEOFF]
	str	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
LBB54_20:
Lloh3160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.732@PAGE
Lloh3161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.732@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
Lloh3162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1320@PAGE
Lloh3163:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.1320@PAGEOFF]
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #13
	adrp	x24, _gButtonUx@PAGE
	adrp	x25, _gButtonUy@PAGE
	b.lt	LBB54_23
; %bb.21:
Lloh3164:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1322@PAGE
Lloh3165:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1322@PAGEOFF]
LBB54_22:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #12
	b.gt	LBB54_22
LBB54_23:
	adrp	x8, _gLastRecord@PAGE
	ldr	x21, [x8, _gLastRecord@PAGEOFF]
	str	x20, [x8, _gLastRecord@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
Lloh3166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh3167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gLastPoint@PAGE
	ldr	x8, [x9, _gLastPoint@PAGEOFF]
	str	x0, [x9, _gLastPoint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh3168:
	adrp	x8, _gDowns@PAGE
Lloh3169:
	ldr	x20, [x8, _gDowns@PAGEOFF]
	cmp	x20, #11
	b.lt	LBB54_25
; %bb.24:
	mov	x8, #-8608480567731124088       ; =0x8888888888888888
	movk	x8, #34953
	umulh	x8, x20, x8
	lsr	x8, x8, #3
	sub	x8, x8, x8, lsl #4
	add	x8, x20, x8
	cbnz	x8, LBB54_26
LBB54_25:
	ldp	d9, d8, [sp, #136]
	ldp	d11, d10, [sp, #120]
	ldr	d12, [x24, _gButtonUx@PAGEOFF]
	ldr	d13, [x25, _gButtonUy@PAGEOFF]
	ldr	d14, [x27]
	ldr	w0, [x27, #80]
	bl	_tsp_shape_name
Lloh3170:
	adrp	x8, _gMachine@PAGE+104
Lloh3171:
	ldr	d0, [x8, _gMachine@PAGEOFF+104]
	str	d0, [sp, #72]
	str	x0, [sp, #64]
	stp	d13, d14, [sp, #48]
	stp	d11, d12, [sp, #32]
	stp	d9, d10, [sp, #16]
	str	d8, [sp, #8]
Lloh3172:
	adrp	x0, l__unnamed_cfstring_.1325@PAGE
Lloh3173:
	add	x0, x0, l__unnamed_cfstring_.1325@PAGEOFF
	str	x20, [sp]
	bl	_rl_log
LBB54_26:
	bl	_tsp_apply_button_style
LBB54_27:
	mov	x0, x19
	bl	_objc_release
LBB54_28:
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
LBB54_29:
	ret
	.loh AdrpLdrGotLdr	Lloh3067, Lloh3068, Lloh3069
	.loh AdrpLdrGotLdr	Lloh3064, Lloh3065, Lloh3066
	.loh AdrpLdr	Lloh3076, Lloh3077
	.loh AdrpLdr	Lloh3074, Lloh3075
	.loh AdrpAdrp	Lloh3072, Lloh3074
	.loh AdrpLdr	Lloh3072, Lloh3073
	.loh AdrpAdd	Lloh3070, Lloh3071
	.loh AdrpLdr	Lloh3086, Lloh3087
	.loh AdrpAdd	Lloh3084, Lloh3085
	.loh AdrpLdr	Lloh3082, Lloh3083
	.loh AdrpAdd	Lloh3080, Lloh3081
	.loh AdrpAdd	Lloh3078, Lloh3079
	.loh AdrpLdr	Lloh3088, Lloh3089
	.loh AdrpLdr	Lloh3090, Lloh3091
	.loh AdrpAdd	Lloh3092, Lloh3093
	.loh AdrpAdd	Lloh3096, Lloh3097
	.loh AdrpAdd	Lloh3094, Lloh3095
	.loh AdrpAdd	Lloh3098, Lloh3099
	.loh AdrpAdd	Lloh3112, Lloh3113
	.loh AdrpAdd	Lloh3110, Lloh3111
	.loh AdrpAdd	Lloh3108, Lloh3109
	.loh AdrpLdr	Lloh3106, Lloh3107
	.loh AdrpAdd	Lloh3104, Lloh3105
	.loh AdrpAdd	Lloh3102, Lloh3103
	.loh AdrpLdr	Lloh3100, Lloh3101
	.loh AdrpAdd	Lloh3114, Lloh3115
	.loh AdrpAdd	Lloh3116, Lloh3117
	.loh AdrpAdd	Lloh3122, Lloh3123
	.loh AdrpAdrp	Lloh3120, Lloh3121
	.loh AdrpAdrp	Lloh3119, Lloh3120
	.loh AdrpAdrp	Lloh3118, Lloh3119
	.loh AdrpAdd	Lloh3126, Lloh3127
	.loh AdrpAdd	Lloh3124, Lloh3125
	.loh AdrpAdd	Lloh3130, Lloh3131
	.loh AdrpAdd	Lloh3128, Lloh3129
	.loh AdrpAdd	Lloh3154, Lloh3155
	.loh AdrpAdd	Lloh3152, Lloh3153
	.loh AdrpAdd	Lloh3150, Lloh3151
	.loh AdrpAdd	Lloh3148, Lloh3149
	.loh AdrpAdd	Lloh3146, Lloh3147
	.loh AdrpAdd	Lloh3144, Lloh3145
	.loh AdrpAdd	Lloh3142, Lloh3143
	.loh AdrpAdd	Lloh3140, Lloh3141
	.loh AdrpAdrp	Lloh3138, Lloh3140
	.loh AdrpLdr	Lloh3138, Lloh3139
	.loh AdrpLdr	Lloh3136, Lloh3137
	.loh AdrpLdr	Lloh3134, Lloh3135
	.loh AdrpAdrp	Lloh3132, Lloh3134
	.loh AdrpLdr	Lloh3132, Lloh3133
	.loh AdrpLdr	Lloh3158, Lloh3159
	.loh AdrpAdrp	Lloh3156, Lloh3158
	.loh AdrpLdr	Lloh3156, Lloh3157
	.loh AdrpLdr	Lloh3162, Lloh3163
	.loh AdrpLdr	Lloh3160, Lloh3161
	.loh AdrpLdr	Lloh3164, Lloh3165
	.loh AdrpLdr	Lloh3168, Lloh3169
	.loh AdrpLdr	Lloh3166, Lloh3167
	.loh AdrpAdd	Lloh3172, Lloh3173
	.loh AdrpLdr	Lloh3170, Lloh3171
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_do_tap_up
lCPI55_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_do_tap_up:                         ; @tsp_do_tap_up
Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception30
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
	tbz	w8, #0, LBB55_4
; %bb.1:
Lloh3174:
	adrp	x8, _gPendingUx@PAGE
Lloh3175:
	ldr	d8, [x8, _gPendingUx@PAGEOFF]
Lloh3176:
	adrp	x8, _gPendingUy@PAGE
Lloh3177:
	ldr	d9, [x8, _gPendingUy@PAGEOFF]
Lloh3178:
	adrp	x8, _gPendingDownAt@PAGE
Lloh3179:
	ldr	d1, [x8, _gPendingDownAt@PAGEOFF]
	fsub	d0, d0, d1
Lloh3180:
	adrp	x8, lCPI55_0@PAGE
Lloh3181:
	ldr	d1, [x8, lCPI55_0@PAGEOFF]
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
Lloh3182:
	adrp	x0, l__unnamed_cfstring_.961@PAGE
Lloh3183:
	add	x0, x0, l__unnamed_cfstring_.961@PAGEOFF
Lloh3184:
	adrp	x2, l__unnamed_cfstring_.571@PAGE
Lloh3185:
	add	x2, x2, l__unnamed_cfstring_.571@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh3186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh3187:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh3188:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh3189:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh3190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh3191:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	cbz	w21, LBB55_5
; %bb.2:
Lloh3192:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh3193:
	adrp	x8, _gTaps@PAGE
	ldr	x9, [x8, _gTaps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gTaps@PAGEOFF]
	adrp	x9, _gHoldSampleCount@PAGE
	ldrsw	x8, [x9, _gHoldSampleCount@PAGEOFF]
	cmp	w8, #63
	b.gt	LBB55_15
; %bb.3:
	add	w10, w8, #1
	str	w10, [x9, _gHoldSampleCount@PAGEOFF]
Lloh3194:
	adrp	x9, _gHoldSamples@PAGE
Lloh3195:
	add	x9, x9, _gHoldSamples@PAGEOFF
	str	d10, [x9, x8, lsl #3]
	b	LBB55_16
LBB55_4:
Lloh3196:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh3197:
	adrp	x8, _gLastError@PAGE
	ldr	x19, [x8, _gLastError@PAGEOFF]
Lloh3198:
	adrp	x9, l__unnamed_cfstring_.1328@PAGE
Lloh3199:
	add	x9, x9, l__unnamed_cfstring_.1328@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	b	LBB55_25
LBB55_5:
Lloh3200:
	adrp	x2, l__unnamed_cfstring_.645@PAGE
Lloh3201:
	add	x2, x2, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh3202:
	adrp	x8, l__unnamed_cfstring_.1331@PAGE
Lloh3203:
	add	x8, x8, l__unnamed_cfstring_.1331@PAGEOFF
	cmp	x0, #0
	csel	x20, x8, x0, eq
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
Lloh3204:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh3205:
	adrp	x8, _gUpFails@PAGE
	ldr	x9, [x8, _gUpFails@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUpFails@PAGEOFF]
Lloh3206:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3207:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh3208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh3209:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	str	x20, [sp]
Lloh3210:
	adrp	x2, l__unnamed_cfstring_.1334@PAGE
Lloh3211:
	add	x2, x2, l__unnamed_cfstring_.1334@PAGEOFF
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
Lloh3212:
	adrp	x0, l__unnamed_cfstring_.1337@PAGE
Lloh3213:
	add	x0, x0, l__unnamed_cfstring_.1337@PAGEOFF
	bl	_rl_log
Ltmp2241:
Lloh3214:
	adrp	x0, l__unnamed_cfstring_.862@PAGE
Lloh3215:
	add	x0, x0, l__unnamed_cfstring_.862@PAGEOFF
Lloh3216:
	adrp	x2, l__unnamed_cfstring_.571@PAGE
Lloh3217:
	add	x2, x2, l__unnamed_cfstring_.571@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2242:
; %bb.6:
Ltmp2243:
	mov	x24, x0
Lloh3218:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh3219:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2244:
; %bb.7:
Ltmp2245:
	mov	x25, x0
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2246:
; %bb.8:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	tbnz	w26, #0, LBB55_14
; %bb.9:
Ltmp2248:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2249:
; %bb.10:
Ltmp2250:
	mov	x25, x0
Lloh3220:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh3221:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2251:
; %bb.11:
Ltmp2252:
	mov	x26, x0
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2253:
; %bb.12:
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
	cbz	w23, LBB55_20
; %bb.13:
	adrp	x8, _gResidualReleases@PAGE
	ldr	x9, [x8, _gResidualReleases@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gResidualReleases@PAGEOFF]
	mov	x0, x25
	bl	_objc_release
LBB55_14:
	mov	x0, x24
	bl	_objc_release
Lloh3222:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh3223:
	adrp	x8, _gCancels@PAGE
	ldr	x9, [x8, _gCancels@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gCancels@PAGEOFF]
	b	LBB55_23
LBB55_15:
Lloh3224:
	adrp	x20, _gHoldSamples@PAGE
Lloh3225:
	add	x20, x20, _gHoldSamples@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d10, [x20, #504]
LBB55_16:
	adrp	x21, _gLastRecord@PAGE
	ldr	x8, [x21, _gLastRecord@PAGEOFF]
	cbz	x8, LBB55_18
; %bb.17:
Lloh3226:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh3227:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh3228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh3229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, _gLastRecord@PAGEOFF]
Lloh3230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh3231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Lloh3232:
	adrp	x3, l__unnamed_cfstring_.1316@PAGE
Lloh3233:
	add	x3, x3, l__unnamed_cfstring_.1316@PAGEOFF
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _gLastRecord@PAGEOFF]
Lloh3234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh3235:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
	bl	_objc_msgSend
	adrp	x9, _gLastPoint@PAGE
	ldr	x8, [x9, _gLastPoint@PAGEOFF]
	str	x0, [x9, _gLastPoint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x20, [x21, _gLastRecord@PAGEOFF]
	b	LBB55_19
LBB55_18:
	mov	x20, #0                         ; =0x0
LBB55_19:
	strb	wzr, [x27, _gPendingDown@PAGEOFF]
	str	xzr, [x21, _gLastRecord@PAGEOFF]
	b	LBB55_24
LBB55_20:
Lloh3236:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3237:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp2254:
Lloh3238:
	adrp	x2, l__unnamed_cfstring_.645@PAGE
Lloh3239:
	add	x2, x2, l__unnamed_cfstring_.645@PAGEOFF
	mov	x0, x25
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2255:
; %bb.21:
	mov	x22, x0
Lloh3240:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh3241:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp2256:
	stp	x20, x8, [sp]
Lloh3242:
	adrp	x2, l__unnamed_cfstring_.1340@PAGE
Lloh3243:
	add	x2, x2, l__unnamed_cfstring_.1340@PAGEOFF
	mov	x0, x23
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2257:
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
LBB55_23:
	strb	wzr, [x27, _gPendingDown@PAGEOFF]
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
Lloh3244:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh3245:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh3246:
	adrp	x0, l__unnamed_cfstring_.1346@PAGE
Lloh3247:
	add	x0, x0, l__unnamed_cfstring_.1346@PAGEOFF
	bl	_tsp_finish_spam
LBB55_24:
	mov	x0, x20
	bl	_objc_release
LBB55_25:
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
	tbz	x16, #62, Ltmp2362
	brk	#0xc471
Ltmp2362:
	b	_objc_release
LBB55_26:
Ltmp2258:
	b	LBB55_28
LBB55_27:
Ltmp2247:
LBB55_28:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB55_32
; %bb.29:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x22, x0
	bl	_objc_retain
Lloh3248:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3249:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp2259:
	stp	x20, x22, [sp]
Lloh3250:
	adrp	x2, l__unnamed_cfstring_.1343@PAGE
Lloh3251:
	add	x2, x2, l__unnamed_cfstring_.1343@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2260:
; %bb.30:
	ldr	x8, [x28, _gLastError@PAGEOFF]
	str	x0, [x28, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB55_23
LBB55_31:
Ltmp2261:
	mov	x22, x0
	bl	_objc_end_catch
LBB55_32:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh3190, Lloh3191
	.loh AdrpAdd	Lloh3188, Lloh3189
	.loh AdrpLdr	Lloh3186, Lloh3187
	.loh AdrpAdd	Lloh3184, Lloh3185
	.loh AdrpAdd	Lloh3182, Lloh3183
	.loh AdrpLdr	Lloh3180, Lloh3181
	.loh AdrpAdrp	Lloh3178, Lloh3180
	.loh AdrpLdr	Lloh3178, Lloh3179
	.loh AdrpAdrp	Lloh3176, Lloh3178
	.loh AdrpLdr	Lloh3176, Lloh3177
	.loh AdrpAdrp	Lloh3174, Lloh3176
	.loh AdrpLdr	Lloh3174, Lloh3175
	.loh AdrpAdrp	Lloh3192, Lloh3193
	.loh AdrpAdd	Lloh3194, Lloh3195
	.loh AdrpAdd	Lloh3198, Lloh3199
	.loh AdrpAdrp	Lloh3196, Lloh3197
	.loh AdrpAdd	Lloh3216, Lloh3217
	.loh AdrpAdd	Lloh3214, Lloh3215
	.loh AdrpAdd	Lloh3212, Lloh3213
	.loh AdrpAdd	Lloh3210, Lloh3211
	.loh AdrpLdr	Lloh3208, Lloh3209
	.loh AdrpAdrp	Lloh3206, Lloh3208
	.loh AdrpLdr	Lloh3206, Lloh3207
	.loh AdrpAdrp	Lloh3205, Lloh3206
	.loh AdrpAdrp	Lloh3204, Lloh3205
	.loh AdrpAdd	Lloh3202, Lloh3203
	.loh AdrpAdd	Lloh3200, Lloh3201
	.loh AdrpAdd	Lloh3218, Lloh3219
	.loh AdrpAdd	Lloh3220, Lloh3221
	.loh AdrpAdrp	Lloh3222, Lloh3223
	.loh AdrpAdd	Lloh3224, Lloh3225
	.loh AdrpLdr	Lloh3234, Lloh3235
	.loh AdrpAdd	Lloh3232, Lloh3233
	.loh AdrpLdr	Lloh3230, Lloh3231
	.loh AdrpLdr	Lloh3228, Lloh3229
	.loh AdrpAdrp	Lloh3226, Lloh3228
	.loh AdrpLdr	Lloh3226, Lloh3227
	.loh AdrpAdd	Lloh3238, Lloh3239
	.loh AdrpLdr	Lloh3236, Lloh3237
	.loh AdrpAdd	Lloh3242, Lloh3243
	.loh AdrpAdd	Lloh3240, Lloh3241
	.loh AdrpAdd	Lloh3246, Lloh3247
	.loh AdrpAdrp	Lloh3244, Lloh3245
	.loh AdrpAdd	Lloh3250, Lloh3251
	.loh AdrpLdr	Lloh3248, Lloh3249
Lfunc_end30:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table55:
Lexception30:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase30-Lttbaseref30
Lttbaseref30:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end30-Lcst_begin30
Lcst_begin30:
	.uleb128 Lfunc_begin30-Lfunc_begin30    ; >> Call Site 1 <<
	.uleb128 Ltmp2241-Lfunc_begin30         ;   Call between Lfunc_begin30 and Ltmp2241
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2241-Lfunc_begin30         ; >> Call Site 2 <<
	.uleb128 Ltmp2246-Ltmp2241              ;   Call between Ltmp2241 and Ltmp2246
	.uleb128 Ltmp2247-Lfunc_begin30         ;     jumps to Ltmp2247
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2246-Lfunc_begin30         ; >> Call Site 3 <<
	.uleb128 Ltmp2248-Ltmp2246              ;   Call between Ltmp2246 and Ltmp2248
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2248-Lfunc_begin30         ; >> Call Site 4 <<
	.uleb128 Ltmp2253-Ltmp2248              ;   Call between Ltmp2248 and Ltmp2253
	.uleb128 Ltmp2258-Lfunc_begin30         ;     jumps to Ltmp2258
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2253-Lfunc_begin30         ; >> Call Site 5 <<
	.uleb128 Ltmp2254-Ltmp2253              ;   Call between Ltmp2253 and Ltmp2254
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2254-Lfunc_begin30         ; >> Call Site 6 <<
	.uleb128 Ltmp2257-Ltmp2254              ;   Call between Ltmp2254 and Ltmp2257
	.uleb128 Ltmp2258-Lfunc_begin30         ;     jumps to Ltmp2258
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2257-Lfunc_begin30         ; >> Call Site 7 <<
	.uleb128 Ltmp2259-Ltmp2257              ;   Call between Ltmp2257 and Ltmp2259
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2259-Lfunc_begin30         ; >> Call Site 8 <<
	.uleb128 Ltmp2260-Ltmp2259              ;   Call between Ltmp2259 and Ltmp2260
	.uleb128 Ltmp2261-Lfunc_begin30         ;     jumps to Ltmp2261
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2260-Lfunc_begin30         ; >> Call Site 9 <<
	.uleb128 Lfunc_end30-Ltmp2260           ;   Call between Ltmp2260 and Lfunc_end30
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
Ltmp2363:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2363
Lttbase30:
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
Lloh3252:
	adrp	x0, _gLock@PAGE
Lloh3253:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh3254:
	adrp	x8, _gShared@PAGE
Lloh3255:
	add	x8, x8, _gShared@PAGEOFF
	str	wzr, [x8, #60]
	ldr	w8, [x8]
	cbz	w8, LBB56_2
; %bb.1:
Lloh3256:
	adrp	x0, _gLock@PAGE
Lloh3257:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	bl	_tsp_fast_timer_stop
	b	LBB56_3
LBB56_2:
	adrp	x8, _gShared@PAGE+8
	str	wzr, [x8, _gShared@PAGEOFF+8]
Lloh3258:
	adrp	x0, _gLock@PAGE
Lloh3259:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	bl	_tsp_fast_timer_stop
Lloh3260:
	adrp	x8, l__unnamed_cfstring_.1349@PAGE
Lloh3261:
	add	x8, x8, l__unnamed_cfstring_.1349@PAGEOFF
	cmp	x19, #0
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
LBB56_3:
	bl	_tsp_apply_button_style
Lloh3262:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh3263:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Lloh3264:
	adrp	x9, _gTaps@PAGE
Lloh3265:
	ldr	x9, [x9, _gTaps@PAGEOFF]
Lloh3266:
	adrp	x10, _gDowns@PAGE
Lloh3267:
	ldr	x10, [x10, _gDowns@PAGEOFF]
Lloh3268:
	adrp	x11, _gUps@PAGE
Lloh3269:
	ldr	x11, [x11, _gUps@PAGEOFF]
	adrp	x12, _gSpamFault@PAGE
	ldrb	w12, [x12, _gSpamFault@PAGEOFF]
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh3270:
	adrp	x0, l__unnamed_cfstring_.1352@PAGE
Lloh3271:
	add	x0, x0, l__unnamed_cfstring_.1352@PAGEOFF
	bl	_rl_log
	adrp	x8, _gSimulated@PAGE
	ldrb	w8, [x8, _gSimulated@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB56_5
; %bb.4:
Lloh3272:
	adrp	x20, _gLock@PAGE
Lloh3273:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh3274:
	adrp	x8, _gShared@PAGE+208
Lloh3275:
	ldr	w21, [x8, _gShared@PAGEOFF+208]
	mov	x0, x20
	bl	_pthread_mutex_unlock
Lloh3276:
	adrp	x8, l__unnamed_cfstring_.1101@PAGE
Lloh3277:
	add	x8, x8, l__unnamed_cfstring_.1101@PAGEOFF
	cmp	x19, #0
	csel	x1, x8, x19, eq
	mov	x0, x21
	bl	_tsp_end_session
LBB56_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2364
	brk	#0xc471
Ltmp2364:
	b	_objc_release
	.loh AdrpAdd	Lloh3254, Lloh3255
	.loh AdrpAdd	Lloh3252, Lloh3253
	.loh AdrpAdd	Lloh3256, Lloh3257
	.loh AdrpAdd	Lloh3260, Lloh3261
	.loh AdrpAdd	Lloh3258, Lloh3259
	.loh AdrpAdd	Lloh3270, Lloh3271
	.loh AdrpLdr	Lloh3268, Lloh3269
	.loh AdrpLdr	Lloh3266, Lloh3267
	.loh AdrpLdr	Lloh3264, Lloh3265
	.loh AdrpAdd	Lloh3262, Lloh3263
	.loh AdrpAdd	Lloh3276, Lloh3277
	.loh AdrpLdr	Lloh3274, Lloh3275
	.loh AdrpAdd	Lloh3272, Lloh3273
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
Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception31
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
	b.ne	LBB58_13
; %bb.1:
Lloh3278:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh3279:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh3280:
	ldr	w8, [x8]
Lloh3281:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh3282:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh3283:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB58_13
; %bb.2:
Ltmp2262:
Lloh3284:
	adrp	x0, l__unnamed_cfstring_.1365@PAGE
Lloh3285:
	add	x0, x0, l__unnamed_cfstring_.1365@PAGEOFF
	bl	_tsp_abort_session
Ltmp2263:
; %bb.3:
	bl	_tsp_reset_measurements
Ltmp2264:
	bl	_tsp_drop_stale_button
Ltmp2265:
; %bb.4:
Ltmp2266:
	bl	_tsp_refresh_geometry
Ltmp2267:
; %bb.5:
Ltmp2268:
	bl	_tsp_prefs_load
Ltmp2269:
; %bb.6:
	adrp	x19, _gEnabledPref@PAGE
	ldrb	w8, [x19, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB58_10
; %bb.7:
Ltmp2272:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp2273:
; %bb.8:
	tbnz	w0, #0, LBB58_11
; %bb.9:
Lloh3286:
	adrp	x8, _gLastError@PAGE
Lloh3287:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh3288:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh3289:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Ltmp2274:
	str	x8, [sp]
Lloh3290:
	adrp	x0, l__unnamed_cfstring_.1368@PAGE
Lloh3291:
	add	x0, x0, l__unnamed_cfstring_.1368@PAGEOFF
	bl	_rl_log
Ltmp2275:
	b	LBB58_11
LBB58_10:
Ltmp2270:
	mov	w0, #0                          ; =0x0
	bl	_tsp_button_show
Ltmp2271:
LBB58_11:
	ldrb	w19, [x19, _gEnabledPref@PAGEOFF]
Lloh3292:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w20, [x8, _gButtonShown@PAGEOFF]
Lloh3293:
	adrp	x8, _gCfg@PAGE
Lloh3294:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	d8, [x8]
	ldr	w0, [x8, #80]
Ltmp2276:
	bl	_tsp_shape_name
Ltmp2277:
; %bb.12:
Lloh3295:
	adrp	x8, _gCfg@PAGE+8
Lloh3296:
	add	x8, x8, _gCfg@PAGEOFF+8
	ldp	q0, q1, [x8]
	ldp	q2, q3, [x8, #32]
	ldr	d4, [x8, #64]
	adrp	x8, _gHasSavedPos@PAGE
	ldrb	w8, [x8, _gHasSavedPos@PAGEOFF]
Ltmp2278:
	str	x8, [sp, #104]
	str	d4, [sp, #96]
	stp	q2, q3, [sp, #64]
	stp	q0, q1, [sp, #32]
	str	x0, [sp, #24]
	str	d8, [sp, #16]
Lloh3297:
	adrp	x0, l__unnamed_cfstring_.1371@PAGE
Lloh3298:
	add	x0, x0, l__unnamed_cfstring_.1371@PAGEOFF
	stp	x19, x20, [sp]
	bl	_rl_log
Ltmp2279:
LBB58_13:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB58_14:
Ltmp2280:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB58_19
; %bb.15:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh3299:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3300:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh3301:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh3302:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2281:
	str	x19, [sp]
Lloh3303:
	adrp	x2, l__unnamed_cfstring_.1359@PAGE
Lloh3304:
	add	x2, x2, l__unnamed_cfstring_.1359@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2282:
; %bb.16:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2283:
	str	x19, [sp]
Lloh3305:
	adrp	x0, l__unnamed_cfstring_.1362@PAGE
Lloh3306:
	add	x0, x0, l__unnamed_cfstring_.1362@PAGEOFF
	bl	_rl_log
Ltmp2284:
; %bb.17:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	add	sp, sp, #160
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2365
	brk	#0xc471
Ltmp2365:
	b	_objc_end_catch
LBB58_18:
Ltmp2285:
	mov	x19, x0
	bl	_objc_end_catch
LBB58_19:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh3281, Lloh3282, Lloh3283
	.loh AdrpLdrGotLdr	Lloh3278, Lloh3279, Lloh3280
	.loh AdrpAdd	Lloh3284, Lloh3285
	.loh AdrpAdd	Lloh3290, Lloh3291
	.loh AdrpAdd	Lloh3288, Lloh3289
	.loh AdrpLdr	Lloh3286, Lloh3287
	.loh AdrpAdd	Lloh3293, Lloh3294
	.loh AdrpAdrp	Lloh3292, Lloh3293
	.loh AdrpAdd	Lloh3297, Lloh3298
	.loh AdrpAdd	Lloh3295, Lloh3296
	.loh AdrpAdd	Lloh3303, Lloh3304
	.loh AdrpLdr	Lloh3301, Lloh3302
	.loh AdrpAdrp	Lloh3299, Lloh3301
	.loh AdrpLdr	Lloh3299, Lloh3300
	.loh AdrpAdd	Lloh3305, Lloh3306
Lfunc_end31:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table58:
Lexception31:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase31-Lttbaseref31
Lttbaseref31:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end31-Lcst_begin31
Lcst_begin31:
	.uleb128 Ltmp2262-Lfunc_begin31         ; >> Call Site 1 <<
	.uleb128 Ltmp2279-Ltmp2262              ;   Call between Ltmp2262 and Ltmp2279
	.uleb128 Ltmp2280-Lfunc_begin31         ;     jumps to Ltmp2280
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp2279-Lfunc_begin31         ; >> Call Site 2 <<
	.uleb128 Ltmp2281-Ltmp2279              ;   Call between Ltmp2279 and Ltmp2281
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2281-Lfunc_begin31         ; >> Call Site 3 <<
	.uleb128 Ltmp2282-Ltmp2281              ;   Call between Ltmp2281 and Ltmp2282
	.uleb128 Ltmp2285-Lfunc_begin31         ;     jumps to Ltmp2285
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2282-Lfunc_begin31         ; >> Call Site 4 <<
	.uleb128 Ltmp2283-Ltmp2282              ;   Call between Ltmp2282 and Ltmp2283
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2283-Lfunc_begin31         ; >> Call Site 5 <<
	.uleb128 Ltmp2284-Ltmp2283              ;   Call between Ltmp2283 and Ltmp2284
	.uleb128 Ltmp2285-Lfunc_begin31         ;     jumps to Ltmp2285
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2284-Lfunc_begin31         ; >> Call Site 6 <<
	.uleb128 Lfunc_end31-Ltmp2284           ;   Call between Ltmp2284 and Lfunc_end31
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end31:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2366:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2366
Lttbase31:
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
Lloh3307:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh3308:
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
	.loh AdrpAdd	Lloh3307, Lloh3308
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

.zerofill __DATA,__bss,_gShared,216,3   ; @gShared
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
.zerofill __DATA,__bss,_gPassThroughWindowHidden,1,0 ; @gPassThroughWindowHidden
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

	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"owning"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"gateHolding"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.95:                              ; @.str.95
	.asciz	"gateSimulated"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.96
l__unnamed_cfstring_.96:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.95
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.98:                              ; @.str.98
	.asciz	"gatePassThrough"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.99
l__unnamed_cfstring_.99:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.98
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.101:                             ; @.str.101
	.asciz	"activeTouchId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.102
l__unnamed_cfstring_.102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.101
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"numberWithUnsignedLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__TEXT,__cstring,cstring_literals
l_.str.106:                             ; @.str.106
	.asciz	"acceptedBegins"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.107
l__unnamed_cfstring_.107:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.106
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"numberWithLongLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"acceptedEnds"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"ignoredNewTouches"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"rejectedOtherTouches"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.120:                             ; @.str.120
	.asciz	"localAtomic"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.121
l__unnamed_cfstring_.121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.120
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gPassThrough,4,2 ; @gPassThrough
	.section	__TEXT,__cstring,cstring_literals
l_.str.123:                             ; @.str.123
	.asciz	"remoteForced"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.124
l__unnamed_cfstring_.124:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.123
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_gRemotePassThroughOn,1,0 ; @gRemotePassThroughOn
	.section	__TEXT,__cstring,cstring_literals
l_.str.126:                             ; @.str.126
	.asciz	"remoteVerified"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.127
l__unnamed_cfstring_.127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.126
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gRemotePassThroughVerified,1,0 ; @gRemotePassThroughVerified
	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"remoteWinClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gRemoteWinClass,8,3 ; @gRemoteWinClass
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.131"
_OBJC_CLASSLIST_REFERENCES_$_.131:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.133:                             ; @.str.133
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.134
l__unnamed_cfstring_.134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.133
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.135:              ; @OBJC_METH_VAR_NAME_.135
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.136
_OBJC_SELECTOR_REFERENCES_.136:
	.quad	l_OBJC_METH_VAR_NAME_.135

	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.139
l__unnamed_cfstring_.139:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.138
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.141:                             ; @.str.141
	.asciz	"remoteViewClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gRemoteViewClass,8,3 ; @gRemoteViewClass
	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"remoteWinHitOrig"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gRemoteWinHitOrig,8,3 ; @gRemoteWinHitOrig
	.section	__TEXT,__cstring,cstring_literals
l_.str.147:                             ; @.str.147
	.asciz	"remoteWinInsideOrig"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.148
l__unnamed_cfstring_.148:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.147
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gRemoteWinInsideOrig,8,3 ; @gRemoteWinInsideOrig
	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"remoteViewHitOrig"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	17                              ; 0x11

.zerofill __DATA,__bss,_gRemoteViewHitOrig,8,3 ; @gRemoteViewHitOrig
	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"remoteViewInsideOrig"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gRemoteViewInsideOrig,8,3 ; @gRemoteViewInsideOrig
	.section	__TEXT,__cstring,cstring_literals
l_.str.156:                             ; @.str.156
	.asciz	"remoteZeroImp"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.157
l__unnamed_cfstring_.157:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.156
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gRemoteZeroImp,8,3 ; @gRemoteZeroImp
	.section	__TEXT,__cstring,cstring_literals
l_.str.159:                             ; @.str.159
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.160
l__unnamed_cfstring_.160:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.159
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.162:                             ; @.str.162
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.163
l__unnamed_cfstring_.163:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.162
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRemoteWinHasIgnoresHitTestIvar,1,0 ; @gRemoteWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.165:                             ; @.str.165
	.asciz	"view"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.166
l__unnamed_cfstring_.166:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.165
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gRemoteViewHasIgnoresHitTestIvar,1,0 ; @gRemoteViewHasIgnoresHitTestIvar
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.167"
_OBJC_CLASSLIST_REFERENCES_$_.167:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.168:              ; @OBJC_METH_VAR_NAME_.168
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.169
_OBJC_SELECTOR_REFERENCES_.169:
	.quad	l_OBJC_METH_VAR_NAME_.168

	.section	__TEXT,__cstring,cstring_literals
l_.str.171:                             ; @.str.171
	.asciz	"remoteClassOk"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.172
l__unnamed_cfstring_.172:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.171
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gRemoteClassOk,1,0 ; @gRemoteClassOk
	.section	__TEXT,__cstring,cstring_literals
l_.str.174:                             ; @.str.174
	.asciz	"remoteWinClassName"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.175
l__unnamed_cfstring_.175:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.174
	.quad	18                              ; 0x12

.zerofill __DATA,__bss,_gRemoteWinClassName,8,3 ; @gRemoteWinClassName
	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"remoteViewClassName"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.178
l__unnamed_cfstring_.178:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.177
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gRemoteViewClassName,8,3 ; @gRemoteViewClassName
	.section	__TEXT,__cstring,cstring_literals
l_.str.180:                             ; @.str.180
	.asciz	"remoteWinSuperName"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.181
l__unnamed_cfstring_.181:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.180
	.quad	18                              ; 0x12

.zerofill __DATA,__bss,_gRemoteWinSuperName,8,3 ; @gRemoteWinSuperName
	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"remoteViewSuperName"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.184
l__unnamed_cfstring_.184:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.183
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gRemoteViewSuperName,8,3 ; @gRemoteViewSuperName
	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"windowNonInteractive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.187
l__unnamed_cfstring_.187:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.186
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gWindowInteractionDisabled,1,0 ; @gWindowInteractionDisabled
	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"windowHiddenForPassThrough"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.190
l__unnamed_cfstring_.190:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.189
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"effective"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"remoteError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gRemotePassThroughError,8,3 ; @gRemotePassThroughError
	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"passThroughDetail"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.200:              ; @OBJC_METH_VAR_NAME_.200
	.asciz	"stringWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.201
_OBJC_SELECTOR_REFERENCES_.201:
	.quad	l_OBJC_METH_VAR_NAME_.200

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"state"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.203
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.206:                             ; @.str.206
	.asciz	"stateCode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.207
l__unnamed_cfstring_.207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.206
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.209:                             ; @.str.209
	.asciz	"sessionActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.210
l__unnamed_cfstring_.210:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.209
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gFastTimer,8,3  ; @gFastTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str.212:                             ; @.str.212
	.asciz	"timerRunning"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.213
l__unnamed_cfstring_.213:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.212
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_gIdleTimer,8,3  ; @gIdleTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"timerIntervalMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.218:                             ; @.str.218
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.219
l__unnamed_cfstring_.219:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.218
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gButtonUx,8,3   ; @gButtonUx
	.section	__TEXT,__cstring,cstring_literals
l_.str.221:                             ; @.str.221
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.222
l__unnamed_cfstring_.222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.221
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gButtonUy,8,3   ; @gButtonUy
	.section	__TEXT,__cstring,cstring_literals
l_.str.224:                             ; @.str.224
	.asciz	"buttonCenterUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.225
l__unnamed_cfstring_.225:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.224
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gButtonNatX,8,3 ; @gButtonNatX
.zerofill __DATA,__bss,_gButtonNatY,8,3 ; @gButtonNatY
	.section	__TEXT,__cstring,cstring_literals
l_.str.227:                             ; @.str.227
	.asciz	"buttonCenterNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.228
l__unnamed_cfstring_.228:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.227
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.230:                             ; @.str.230
	.asciz	"centerUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.231
l__unnamed_cfstring_.231:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.230
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.233:                             ; @.str.233
	.asciz	"centerNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.234
l__unnamed_cfstring_.234:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.233
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.236:                             ; @.str.236
	.asciz	"frameUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.237
l__unnamed_cfstring_.237:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.236
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.242:                             ; @.str.242
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.243
l__unnamed_cfstring_.243:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.242
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.245:                             ; @.str.245
	.asciz	"frameNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.248:                             ; @.str.248
	.asciz	"defaultCenterUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.249
l__unnamed_cfstring_.249:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.248
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.251:                             ; @.str.251
	.asciz	"sizePt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.252
l__unnamed_cfstring_.252:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.251
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.254:                             ; @.str.254
	.asciz	"shape"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.255
l__unnamed_cfstring_.255:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.254
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.257:                             ; @.str.257
	.asciz	"opacity"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.258
l__unnamed_cfstring_.258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.257
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"cornerRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"windowClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.264
l__unnamed_cfstring_.264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.263
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"TapSpamButtonWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.269:                             ; @.str.269
	.asciz	"viewClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.270
l__unnamed_cfstring_.270:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.269
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.272:                             ; @.str.272
	.asciz	"TapSpamButtonView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.273
l__unnamed_cfstring_.273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.272
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"windowLevel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.276
l__unnamed_cfstring_.276:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.275
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"windowMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"rotated"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.284:                             ; @.str.284
	.asciz	"natural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.285
l__unnamed_cfstring_.285:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.284
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"windowFrame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"windowFrameValid"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.293:                             ; @.str.293
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.294
l__unnamed_cfstring_.294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.293
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.296:                             ; @.str.296
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.297
l__unnamed_cfstring_.297:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.296
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.299:                             ; @.str.299
	.asciz	"windowHidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.300
l__unnamed_cfstring_.300:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.299
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.302:                             ; @.str.302
	.asciz	"exists"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.303
l__unnamed_cfstring_.303:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.302
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"button"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.308:                             ; @.str.308
	.asciz	"radius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.311:                             ; @.str.311
	.asciz	"innerRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.312
l__unnamed_cfstring_.312:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.311
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.314:                             ; @.str.314
	.asciz	"halfExtent"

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
	.asciz	"innerPadPt"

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
	.asciz	"description"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.321
l__unnamed_cfstring_.321:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.320
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.323:                             ; @.str.323
	.asciz	"uniform random point inside the circle (r = (size/2 - pad) * sqrt(u), angle = 2*pi*v)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.324
l__unnamed_cfstring_.324:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.323
	.quad	85                              ; 0x55

	.section	__TEXT,__cstring,cstring_literals
l_.str.326:                             ; @.str.326
	.asciz	"random point inside the rounded-rect shape (1.5 pt inside)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.327
l__unnamed_cfstring_.327:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.326
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.329:                             ; @.str.329
	.asciz	"random point inside the square (1.5 pt inside)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.330
l__unnamed_cfstring_.330:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.329
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.332:                             ; @.str.332
	.asciz	"spamRange"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.333
l__unnamed_cfstring_.333:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.332
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
	.asciz	"xNat"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.336
l__unnamed_cfstring_.336:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.335
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.338:                             ; @.str.338
	.asciz	"yNat"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.339
l__unnamed_cfstring_.339:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.338
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.341:                             ; @.str.341
	.asciz	"hasSavedPos"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.342
l__unnamed_cfstring_.342:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.341
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gHasSavedPos,1,0 ; @gHasSavedPos
	.section	__TEXT,__cstring,cstring_literals
l_.str.344:                             ; @.str.344
	.asciz	"buttonSizePt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.345
l__unnamed_cfstring_.345:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.344
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.347:                             ; @.str.347
	.asciz	"longPressDelayMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.348
l__unnamed_cfstring_.348:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.347
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.350:                             ; @.str.350
	.asciz	"baseRateHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.351
l__unnamed_cfstring_.351:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.350
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.353:                             ; @.str.353
	.asciz	"maxRateHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.354
l__unnamed_cfstring_.354:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.353
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.356:                             ; @.str.356
	.asciz	"rateTolerance"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.357
l__unnamed_cfstring_.357:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.356
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.359:                             ; @.str.359
	.asciz	"rateTolerancePct"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.360
l__unnamed_cfstring_.360:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.359
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.362:                             ; @.str.362
	.asciz	"rateLowerHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.363
l__unnamed_cfstring_.363:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.362
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.365:                             ; @.str.365
	.asciz	"rateUpperHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.366
l__unnamed_cfstring_.366:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.365
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.368:                             ; @.str.368
	.asciz	"tapHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.369
l__unnamed_cfstring_.369:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.368
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.371:                             ; @.str.371
	.asciz	"jitterMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.372
l__unnamed_cfstring_.372:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.371
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.374:                             ; @.str.374
	.asciz	"dragThresholdPt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.375
l__unnamed_cfstring_.375:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.374
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.377:                             ; @.str.377
	.asciz	"maxHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.378
l__unnamed_cfstring_.378:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.377
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.380:                             ; @.str.380
	.asciz	"effectiveMaxHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.381
l__unnamed_cfstring_.381:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.380
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.383:                             ; @.str.383
	.asciz	"rateChoicesHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.384
l__unnamed_cfstring_.384:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.383
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.385:                             ; @.str.385
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	5                               ; 0x5

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.387
l__unnamed_nsconstantintegernumber_.387:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	8                               ; 0x8

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.389
l__unnamed_nsconstantintegernumber_.389:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	10                              ; 0xa

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.391
l__unnamed_nsconstantintegernumber_.391:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	12                              ; 0xc

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.393
l__unnamed_nsconstantintegernumber_.393:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	15                              ; 0xf

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.395
l__unnamed_nsconstantintegernumber_.395:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	20                              ; 0x14

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.397
l__unnamed_nsconstantintegernumber_.397:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	25                              ; 0x19

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.399
l__unnamed_nsconstantintegernumber_.399:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	30                              ; 0x1e

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_nsconstantintegernumber_
	.quad	l__unnamed_nsconstantintegernumber_.387
	.quad	l__unnamed_nsconstantintegernumber_.389
	.quad	l__unnamed_nsconstantintegernumber_.391
	.quad	l__unnamed_nsconstantintegernumber_.393
	.quad	l__unnamed_nsconstantintegernumber_.395
	.quad	l__unnamed_nsconstantintegernumber_.397
	.quad	l__unnamed_nsconstantintegernumber_.399

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	8                               ; 0x8
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.401:                             ; @.str.401
	.asciz	"maxRateChoicesHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.402
l__unnamed_cfstring_.402:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.401
	.quad	16                              ; 0x10

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.404
l__unnamed_nsconstantintegernumber_.404:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	35                              ; 0x23

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.406
l__unnamed_nsconstantintegernumber_.406:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	40                              ; 0x28

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.408
__unnamed_array_storage.408:
	.quad	l__unnamed_nsconstantintegernumber_
	.quad	l__unnamed_nsconstantintegernumber_.387
	.quad	l__unnamed_nsconstantintegernumber_.389
	.quad	l__unnamed_nsconstantintegernumber_.391
	.quad	l__unnamed_nsconstantintegernumber_.393
	.quad	l__unnamed_nsconstantintegernumber_.395
	.quad	l__unnamed_nsconstantintegernumber_.397
	.quad	l__unnamed_nsconstantintegernumber_.399
	.quad	l__unnamed_nsconstantintegernumber_.404
	.quad	l__unnamed_nsconstantintegernumber_.406

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.409
l__unnamed_nsarray_.409:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	10                              ; 0xa
	.quad	__unnamed_array_storage.408

	.section	__TEXT,__cstring,cstring_literals
l_.str.411:                             ; @.str.411
	.asciz	"toleranceRangePct"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.412
l__unnamed_cfstring_.412:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.411
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"min"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	3                               ; 0x3

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.417
l__unnamed_nsconstantintegernumber_.417:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.419:                             ; @.str.419
	.asciz	"max"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.420
l__unnamed_cfstring_.420:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.419
	.quad	3                               ; 0x3

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.422
l__unnamed_nsconstantintegernumber_.422:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.385
	.quad	50                              ; 0x32

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.423
__unnamed_array_storage.423:
	.quad	l__unnamed_cfstring_.420
	.quad	l__unnamed_cfstring_.415

	.p2align	3, 0x0                          ; @_unnamed_array_storage.424
__unnamed_array_storage.424:
	.quad	l__unnamed_nsconstantintegernumber_.422
	.quad	l__unnamed_nsconstantintegernumber_.417

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_
l__unnamed_nsdictionary_:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.423
	.quad	__unnamed_array_storage.424

	.section	__TEXT,__cstring,cstring_literals
l_.str.426:                             ; @.str.426
	.asciz	"sizeRangePt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.427
l__unnamed_cfstring_.427:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.426
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4046000000000000              ; double 44

	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.429
l__unnamed_nsconstantdoublenumber_.429:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x406e000000000000              ; double 240

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.431
__unnamed_array_storage.431:
	.quad	l__unnamed_cfstring_.420
	.quad	l__unnamed_cfstring_.415

	.p2align	3, 0x0                          ; @_unnamed_array_storage.432
__unnamed_array_storage.432:
	.quad	l__unnamed_nsconstantdoublenumber_.429
	.quad	l__unnamed_nsconstantdoublenumber_

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.433
l__unnamed_nsdictionary_.433:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.431
	.quad	__unnamed_array_storage.432

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"shapes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.438:                             ; @.str.438
	.asciz	"circle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.439
l__unnamed_cfstring_.439:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.438
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.441:                             ; @.str.441
	.asciz	"rounded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.442
l__unnamed_cfstring_.442:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.441
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.444:                             ; @.str.444
	.asciz	"square"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.445
l__unnamed_cfstring_.445:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.444
	.quad	6                               ; 0x6

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.447
__unnamed_array_storage.447:
	.quad	l__unnamed_cfstring_.439
	.quad	l__unnamed_cfstring_.442
	.quad	l__unnamed_cfstring_.445

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.448
l__unnamed_nsarray_.448:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.447

	.section	__TEXT,__cstring,cstring_literals
l_.str.450:                             ; @.str.450
	.asciz	"config"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.451
l__unnamed_cfstring_.451:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.450
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.453:                             ; @.str.453
	.asciz	"downs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.454
l__unnamed_cfstring_.454:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.453
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.456:                             ; @.str.456
	.asciz	"ups"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.457
l__unnamed_cfstring_.457:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.456
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.459:                             ; @.str.459
	.asciz	"taps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.460
l__unnamed_cfstring_.460:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.459
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.462:                             ; @.str.462
	.asciz	"failures"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.463
l__unnamed_cfstring_.463:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.462
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.465:                             ; @.str.465
	.asciz	"sessions"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.466
l__unnamed_cfstring_.466:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.465
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.468:                             ; @.str.468
	.asciz	"longPressStarts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.469
l__unnamed_cfstring_.469:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.468
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.471:                             ; @.str.471
	.asciz	"drags"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.472
l__unnamed_cfstring_.472:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.471
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.474:                             ; @.str.474
	.asciz	"shortPresses"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.475
l__unnamed_cfstring_.475:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.474
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.477:                             ; @.str.477
	.asciz	"cancels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.478
l__unnamed_cfstring_.478:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.477
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.480:                             ; @.str.480
	.asciz	"upFails"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.481
l__unnamed_cfstring_.481:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.480
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.483:                             ; @.str.483
	.asciz	"residualReleases"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.484
l__unnamed_cfstring_.484:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.483
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.486:                             ; @.str.486
	.asciz	"counts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.487
l__unnamed_cfstring_.487:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.486
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.489:                             ; @.str.489
	.asciz	"rateSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.490
l__unnamed_cfstring_.490:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.489
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.492:                             ; @.str.492
	.asciz	"rateAvgHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.493
l__unnamed_cfstring_.493:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.492
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.495:                             ; @.str.495
	.asciz	"rateMinHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.496
l__unnamed_cfstring_.496:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.495
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.498:                             ; @.str.498
	.asciz	"rateMaxHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.499
l__unnamed_cfstring_.499:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.498
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.501:                             ; @.str.501
	.asciz	"rateStdHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.502
l__unnamed_cfstring_.502:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.501
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.504:                             ; @.str.504
	.asciz	"intervalSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.505
l__unnamed_cfstring_.505:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.504
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.507:                             ; @.str.507
	.asciz	"intervalAvgMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.508
l__unnamed_cfstring_.508:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.507
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.510:                             ; @.str.510
	.asciz	"intervalMinMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.511
l__unnamed_cfstring_.511:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.510
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.513:                             ; @.str.513
	.asciz	"intervalMaxMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.514
l__unnamed_cfstring_.514:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.513
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.516:                             ; @.str.516
	.asciz	"intervalStdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.517
l__unnamed_cfstring_.517:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.516
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.519:                             ; @.str.519
	.asciz	"lastIntervalMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.520
l__unnamed_cfstring_.520:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.519
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.522:                             ; @.str.522
	.asciz	"holdSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.523
l__unnamed_cfstring_.523:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.522
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.525:                             ; @.str.525
	.asciz	"holdAvgMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.526
l__unnamed_cfstring_.526:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.525
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.528:                             ; @.str.528
	.asciz	"holdMinMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.529
l__unnamed_cfstring_.529:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.528
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.531:                             ; @.str.531
	.asciz	"holdMaxMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.532
l__unnamed_cfstring_.532:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.531
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.534:                             ; @.str.534
	.asciz	"holdStdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.535
l__unnamed_cfstring_.535:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.534
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.537:                             ; @.str.537
	.asciz	"lastHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.538
l__unnamed_cfstring_.538:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.537
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.540:                             ; @.str.540
	.asciz	"pointSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.541
l__unnamed_cfstring_.541:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.540
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.543:                             ; @.str.543
	.asciz	"pointStdX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.544
l__unnamed_cfstring_.544:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.543
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.546:                             ; @.str.546
	.asciz	"pointStdY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.547
l__unnamed_cfstring_.547:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.546
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.549:                             ; @.str.549
	.asciz	"pointMinX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.550
l__unnamed_cfstring_.550:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.549
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.552:                             ; @.str.552
	.asciz	"pointMaxX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.553
l__unnamed_cfstring_.553:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.552
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.555:                             ; @.str.555
	.asciz	"pointMinY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.556
l__unnamed_cfstring_.556:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.555
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.558:                             ; @.str.558
	.asciz	"pointMaxY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.559
l__unnamed_cfstring_.559:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.558
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.561:                             ; @.str.561
	.asciz	"pointMeanX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.562
l__unnamed_cfstring_.562:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.561
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.564:                             ; @.str.564
	.asciz	"pointMeanY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.565
l__unnamed_cfstring_.565:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.564
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.567:                             ; @.str.567
	.asciz	"pointSpace"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.568
l__unnamed_cfstring_.568:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.567
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.570:                             ; @.str.570
	.asciz	"upright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.571
l__unnamed_cfstring_.571:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.570
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.573:                             ; @.str.573
	.asciz	"pointSampleCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.574
l__unnamed_cfstring_.574:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.573
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.576:                             ; @.str.576
	.asciz	"measurementScope"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.577
l__unnamed_cfstring_.577:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.576
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"current_session"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.580
l__unnamed_cfstring_.580:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.579
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.582:                             ; @.str.582
	.asciz	"pointStdXSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.583
l__unnamed_cfstring_.583:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.582
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.585:                             ; @.str.585
	.asciz	"pointStdYSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.586
l__unnamed_cfstring_.586:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.585
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.588:                             ; @.str.588
	.asciz	"rateSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.589
l__unnamed_cfstring_.589:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.588
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.591:                             ; @.str.591
	.asciz	"intervalSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.592
l__unnamed_cfstring_.592:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.591
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.594:                             ; @.str.594
	.asciz	"holdSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.595
l__unnamed_cfstring_.595:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.594
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.597:                             ; @.str.597
	.asciz	"measured"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.598
l__unnamed_cfstring_.598:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.597
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gLastPoints,8,3 ; @gLastPoints
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.599:              ; @OBJC_METH_VAR_NAME_.599
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.600
_OBJC_SELECTOR_REFERENCES_.600:
	.quad	l_OBJC_METH_VAR_NAME_.599

	.section	__TEXT,__cstring,cstring_literals
l_.str.602:                             ; @.str.602
	.asciz	"lastPoints"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.603
l__unnamed_cfstring_.603:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.602
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gLastPoint,8,3  ; @gLastPoint
	.section	__TEXT,__cstring,cstring_literals
l_.str.605:                             ; @.str.605
	.asciz	"lastPoint"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.606
l__unnamed_cfstring_.606:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.605
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.608:                             ; @.str.608
	.asciz	"down"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.609
l__unnamed_cfstring_.609:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.608
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.611:                             ; @.str.611
	.asciz	"uprightX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.612
l__unnamed_cfstring_.612:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.611
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gPendingUx,8,3  ; @gPendingUx
	.section	__TEXT,__cstring,cstring_literals
l_.str.614:                             ; @.str.614
	.asciz	"uprightY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.615
l__unnamed_cfstring_.615:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.614
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gPendingUy,8,3  ; @gPendingUy
	.section	__TEXT,__cstring,cstring_literals
l_.str.617:                             ; @.str.617
	.asciz	"pending"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.618
l__unnamed_cfstring_.618:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.617
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.620:                             ; @.str.620
	.asciz	"tapspamPendingDown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.621
l__unnamed_cfstring_.621:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.620
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.623:                             ; @.str.623
	.asciz	"downUpDelta"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.624
l__unnamed_cfstring_.624:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.623
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.626:                             ; @.str.626
	.asciz	"touchInjectDownFingerCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.627
l__unnamed_cfstring_.627:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.626
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.629:                             ; @.str.629
	.asciz	"touchInjectResidualDown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.630
l__unnamed_cfstring_.630:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.629
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.632:                             ; @.str.632
	.asciz	"touchInjectDownFingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.633
l__unnamed_cfstring_.633:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.632
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.635:                             ; @.str.635
	.asciz	"residual"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.636
l__unnamed_cfstring_.636:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.635
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.638:                             ; @.str.638
	.asciz	"residualFingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.639
l__unnamed_cfstring_.639:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.638
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.641:                             ; @.str.641
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.642
l__unnamed_cfstring_.642:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.641
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.644:                             ; @.str.644
	.asciz	"error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.645
l__unnamed_cfstring_.645:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.644
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gLastAction,8,3 ; @gLastAction
	.section	__TEXT,__cstring,cstring_literals
l_.str.647:                             ; @.str.647
	.asciz	"lastAction"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.648
l__unnamed_cfstring_.648:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.647
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gLastStopReason,8,3 ; @gLastStopReason
	.section	__TEXT,__cstring,cstring_literals
l_.str.650:                             ; @.str.650
	.asciz	"lastStopReason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.651
l__unnamed_cfstring_.651:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.650
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gLastStartAt,8,3 ; @gLastStartAt
	.section	__TEXT,__cstring,cstring_literals
l_.str.653:                             ; @.str.653
	.asciz	"lastStartAt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.654
l__unnamed_cfstring_.654:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.653
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastStopAt,8,3 ; @gLastStopAt
	.section	__TEXT,__cstring,cstring_literals
l_.str.656:                             ; @.str.656
	.asciz	"lastStopAt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.657
l__unnamed_cfstring_.657:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.656
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gInitCleanup,8,3 ; @gInitCleanup
	.section	__TEXT,__cstring,cstring_literals
l_.str.659:                             ; @.str.659
	.asciz	"done"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.660
l__unnamed_cfstring_.660:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.659
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.662
__unnamed_array_storage.662:
	.quad	l__unnamed_cfstring_.660

	.p2align	3, 0x0                          ; @_unnamed_array_storage.663
__unnamed_array_storage.663:
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.664
l__unnamed_nsdictionary_.664:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	1                               ; 0x1
	.quad	__unnamed_array_storage.662
	.quad	__unnamed_array_storage.663

	.section	__TEXT,__cstring,cstring_literals
l_.str.666:                             ; @.str.666
	.asciz	"initCleanup"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.667
l__unnamed_cfstring_.667:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.666
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.669:                             ; @.str.669
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.670
l__unnamed_cfstring_.670:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.669
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.672:                             ; @.str.672
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.673
l__unnamed_cfstring_.673:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.672
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.675:                             ; @.str.675
	.asciz	"naturalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.676
l__unnamed_cfstring_.676:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.675
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.678:                             ; @.str.678
	.asciz	"naturalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.679
l__unnamed_cfstring_.679:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.678
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.681:                             ; @.str.681
	.asciz	"uprightWidth"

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
	.asciz	"uprightHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.685
l__unnamed_cfstring_.685:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.684
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.687:                             ; @.str.687
	.asciz	"geometryKnown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.688
l__unnamed_cfstring_.688:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.687
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gHaveGeometry,1,0 ; @gHaveGeometry
	.section	__TEXT,__cstring,cstring_literals
l_.str.690:                             ; @.str.690
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.691
l__unnamed_cfstring_.691:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.690
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRotRawDevice,4,2 ; @gRotRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.693:                             ; @.str.693
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.694
l__unnamed_cfstring_.694:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.693
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gRotRawUI,4,2   ; @gRotRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.696:                             ; @.str.696
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.697
l__unnamed_cfstring_.697:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.696
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gRotRawScene,4,2 ; @gRotRawScene
	.section	__TEXT,__cstring,cstring_literals
l_.str.699:                             ; @.str.699
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.700
l__unnamed_cfstring_.700:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.699
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRotRawActive,4,2 ; @gRotRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.702:                             ; @.str.702
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.703
l__unnamed_cfstring_.703:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.702
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gRotRawFBS,4,2  ; @gRotRawFBS
	.section	__TEXT,__cstring,cstring_literals
l_.str.705:                             ; @.str.705
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.706
l__unnamed_cfstring_.706:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.705
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.708:                             ; @.str.708
	.asciz	"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.709
l__unnamed_cfstring_.709:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.708
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.711:                             ; @.str.711
	.asciz	"tapspam_status exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.712
l__unnamed_cfstring_.712:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.711
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.714:                             ; @.str.714
	.asciz	"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.715
l__unnamed_cfstring_.715:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.714
	.quad	81                              ; 0x51

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.716"
_OBJC_CLASSLIST_REFERENCES_$_.716:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.717:              ; @OBJC_METH_VAR_NAME_.717
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.718
_OBJC_SELECTOR_REFERENCES_.718:
	.quad	l_OBJC_METH_VAR_NAME_.717

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.719:              ; @OBJC_METH_VAR_NAME_.719
	.asciz	"allKeys"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.720
_OBJC_SELECTOR_REFERENCES_.720:
	.quad	l_OBJC_METH_VAR_NAME_.719

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.721:              ; @OBJC_METH_VAR_NAME_.721
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.722
_OBJC_SELECTOR_REFERENCES_.722:
	.quad	l_OBJC_METH_VAR_NAME_.721

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.723:              ; @OBJC_METH_VAR_NAME_.723
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.724
_OBJC_SELECTOR_REFERENCES_.724:
	.quad	l_OBJC_METH_VAR_NAME_.723

	.section	__TEXT,__cstring,cstring_literals
l_.str.726:                             ; @.str.726
	.asciz	"buttonSize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.727
l__unnamed_cfstring_.727:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.726
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.729:                             ; @.str.729
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.730
l__unnamed_cfstring_.730:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.729
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.731:              ; @OBJC_METH_VAR_NAME_.731
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.732
_OBJC_SELECTOR_REFERENCES_.732:
	.quad	l_OBJC_METH_VAR_NAME_.731

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.733:              ; @OBJC_METH_VAR_NAME_.733
	.asciz	"stringValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.734
_OBJC_SELECTOR_REFERENCES_.734:
	.quad	l_OBJC_METH_VAR_NAME_.733

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.735:              ; @OBJC_METH_VAR_NAME_.735
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.736
_OBJC_SELECTOR_REFERENCES_.736:
	.quad	l_OBJC_METH_VAR_NAME_.735

	.section	__TEXT,__cstring,cstring_literals
l_.str.738:                             ; @.str.738
	.asciz	"durationMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.739
l__unnamed_cfstring_.739:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.738
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.741:                             ; @.str.741
	.asciz	"duration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.742
l__unnamed_cfstring_.742:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.741
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.743:              ; @OBJC_METH_VAR_NAME_.743
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.744
_OBJC_SELECTOR_REFERENCES_.744:
	.quad	l_OBJC_METH_VAR_NAME_.743

	.section	__TEXT,__cstring,cstring_literals
l_.str.746:                             ; @.str.746
	.asciz	"1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.747
l__unnamed_cfstring_.747:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.746
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.749:                             ; @.str.749
	.asciz	"true"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.750
l__unnamed_cfstring_.750:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.749
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.752:                             ; @.str.752
	.asciz	"yes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.753
l__unnamed_cfstring_.753:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.752
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.755:                             ; @.str.755
	.asciz	"on"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.756
l__unnamed_cfstring_.756:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.755
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.758:                             ; @.str.758
	.asciz	"0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.759
l__unnamed_cfstring_.759:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.758
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.761:                             ; @.str.761
	.asciz	"false"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.762
l__unnamed_cfstring_.762:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.761
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.764:                             ; @.str.764
	.asciz	"no"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.765
l__unnamed_cfstring_.765:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.764
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.767:                             ; @.str.767
	.asciz	"off"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.768
l__unnamed_cfstring_.768:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.767
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.770:                             ; @.str.770
	.asciz	"center"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.771
l__unnamed_cfstring_.771:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.770
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.773:                             ; @.str.773
	.asciz	"resetPosition"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.774
l__unnamed_cfstring_.774:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.773
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.776:                             ; @.str.776
	.asciz	"space"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.777
l__unnamed_cfstring_.777:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.776
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.779:                             ; @.str.779
	.asciz	"all"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.780
l__unnamed_cfstring_.780:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.779
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.782:                             ; @.str.782
	.asciz	"action"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.783
l__unnamed_cfstring_.783:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.782
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.785:                             ; @.str.785
	.asciz	"%.1f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.786
l__unnamed_cfstring_.786:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.785
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.788:                             ; @.str.788
	.asciz	"position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.789
l__unnamed_cfstring_.789:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.788
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.790:              ; @OBJC_METH_VAR_NAME_.790
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.791
_OBJC_SELECTOR_REFERENCES_.791:
	.quad	l_OBJC_METH_VAR_NAME_.790

	.section	__TEXT,__cstring,cstring_literals
l_.str.793:                             ; @.str.793
	.asciz	"button show failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.794
l__unnamed_cfstring_.794:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.793
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.796:                             ; @.str.796
	.asciz	"applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.797
l__unnamed_cfstring_.797:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.796
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.799:                             ; @.str.799
	.asciz	"ignored"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.800
l__unnamed_cfstring_.800:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.799
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.802:                             ; @.str.802
	.asciz	"positionChanged"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.803
l__unnamed_cfstring_.803:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.802
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.805:                             ; @.str.805
	.asciz	"tapspam_config exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.806
l__unnamed_cfstring_.806:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.805
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.808:                             ; @.str.808
	.asciz	"[tapspam] config exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.809
l__unnamed_cfstring_.809:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.808
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.811:                             ; @.str.811
	.asciz	"enable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.812
l__unnamed_cfstring_.812:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.811
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.814:                             ; @.str.814
	.asciz	"disable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.815
l__unnamed_cfstring_.815:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.814
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.817:                             ; @.str.817
	.asciz	"[tapspam] %s: enabled=%d shown=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.818
l__unnamed_cfstring_.818:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.817
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.819:                             ; @.str.819
	.asciz	"enable"

l_.str.820:                             ; @.str.820
	.asciz	"disable"

l_.str.822:                             ; @.str.822
	.asciz	"button could not be shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.823
l__unnamed_cfstring_.823:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.822
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.825:                             ; @.str.825
	.asciz	"tapspam_set_enabled exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.826
l__unnamed_cfstring_.826:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.825
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.828:                             ; @.str.828
	.asciz	"reset_position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.829
l__unnamed_cfstring_.829:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.828
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.831:                             ; @.str.831
	.asciz	"[tapspam] position reset to default (%.1f, %.1f) upright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.832
l__unnamed_cfstring_.832:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.831
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.834:                             ; @.str.834
	.asciz	"tapspam_reset_position exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.835
l__unnamed_cfstring_.835:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.834
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.837:                             ; @.str.837
	.asciz	"simulate_restart"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.838
l__unnamed_cfstring_.838:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.837
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.840:                             ; @.str.840
	.asciz	"simulate: button is busy (another hold/session is active)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.841
l__unnamed_cfstring_.841:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.840
	.quad	57                              ; 0x39

.zerofill __DATA,__bss,_gSimulatedUntil,8,3 ; @gSimulatedUntil
	.section	__TEXT,__cstring,cstring_literals
l_.str.843:                             ; @.str.843
	.asciz	"simulate"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.844
l__unnamed_cfstring_.844:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.843
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.846:                             ; @.str.846
	.asciz	"[tapspam] simulate started: duration=%.0fms button=(%.1f,%.1f) size=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.847
l__unnamed_cfstring_.847:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.846
	.quad	72                              ; 0x48

	.section	__TEXT,__cstring,cstring_literals
l_.str.849:                             ; @.str.849
	.asciz	"started"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.850
l__unnamed_cfstring_.850:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.849
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.852:                             ; @.str.852
	.asciz	"simulatedUntil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.853
l__unnamed_cfstring_.853:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.852
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.855:                             ; @.str.855
	.asciz	"tapspam_simulate exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.856
l__unnamed_cfstring_.856:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.855
	.quad	30                              ; 0x1e

.zerofill __DATA,__bss,_gSimulated,1,0  ; @gSimulated
	.section	__TEXT,__cstring,cstring_literals
l_.str.858:                             ; @.str.858
	.asciz	"mcp_cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.859
l__unnamed_cfstring_.859:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.858
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.861:                             ; @.str.861
	.asciz	"cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.862
l__unnamed_cfstring_.862:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.861
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.864:                             ; @.str.864
	.asciz	"[tapspam] cancel: active=%d touchinjectCancelAllOk=%d errors=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.865
l__unnamed_cfstring_.865:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.864
	.quad	63                              ; 0x3f

	.section	__TEXT,__cstring,cstring_literals
l_.str.867:                             ; @.str.867
	.asciz	"errors"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.868
l__unnamed_cfstring_.868:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.867
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.870:                             ; @.str.870
	.asciz	"aborted"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.871
l__unnamed_cfstring_.871:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.870
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.873:                             ; @.str.873
	.asciz	"cancelAllOk"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.874
l__unnamed_cfstring_.874:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.873
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.876:                             ; @.str.876
	.asciz	"touchinject_cancel_all failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.877
l__unnamed_cfstring_.877:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.876
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.879:                             ; @.str.879
	.asciz	"tapspam_cancel exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.880
l__unnamed_cfstring_.880:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.879
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.882:                             ; @.str.882
	.asciz	"[tapspam] TapSpam tweak loaded (tweak=TapSpam prefix=[tapspam] level=%.0f size=%.0f shape=circle g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.883
l__unnamed_cfstring_.883:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.882
	.quad	111                             ; 0x6f

	.section	__TEXT,__cstring,cstring_literals
l_.str.884:                             ; @.str.884
	.asciz	"TapSpam"

l_.str.885:                             ; @.str.885
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.885
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tapspam_ctor_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.p2align	3, 0x0                          ; @__block_literal_global.887
___block_literal_global.887:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tapspam_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.888"
_OBJC_CLASSLIST_REFERENCES_$_.888:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.889:              ; @OBJC_METH_VAR_NAME_.889
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.890
_OBJC_SELECTOR_REFERENCES_.890:
	.quad	l_OBJC_METH_VAR_NAME_.889

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.891:              ; @OBJC_METH_VAR_NAME_.891
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.892
_OBJC_SELECTOR_REFERENCES_.892:
	.quad	l_OBJC_METH_VAR_NAME_.891

	.section	__TEXT,__cstring,cstring_literals
l_.str.894:                             ; @.str.894
	.asciz	"at"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.895
l__unnamed_cfstring_.895:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.894
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.897:                             ; @.str.897
	.asciz	"skipped: bridge not ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.898
l__unnamed_cfstring_.898:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.897
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.900:                             ; @.str.900
	.asciz	"[tapspam] ready: enabled=%d shown=%d injected=%d size=%.0f shape=%s base=%.1f max=%.1f tol=%.0f initCleanup done=%d ok=%@ sent=%@ errors=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.901
l__unnamed_cfstring_.901:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.900
	.quad	139                             ; 0x8b

	.section	__TEXT,__cstring,cstring_literals
l_.str.903:                             ; @.str.903
	.asciz	"sent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.904
l__unnamed_cfstring_.904:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.903
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.906:                             ; @.str.906
	.asciz	"init: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.907
l__unnamed_cfstring_.907:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.906
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.909:                             ; @.str.909
	.asciz	"[tapspam] initial apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.910
l__unnamed_cfstring_.910:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.909
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.912:                             ; @.str.912
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.913
l__unnamed_cfstring_.913:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.912
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.915:                             ; @.str.915
	.asciz	"[tapspam] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.916
l__unnamed_cfstring_.916:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.915
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gButtonView,8,3 ; @gButtonView
.zerofill __DATA,__bss,_gButtonLabel,8,3 ; @gButtonLabel
.zerofill __DATA,__bss,_gRetiredProxies,8,3 ; @gRetiredProxies
.zerofill __DATA,__bss,_gLastRecord,8,3 ; @gLastRecord
	.section	__TEXT,__cstring,cstring_literals
l_.str.918:                             ; @.str.918
	.asciz	"begin: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.919
l__unnamed_cfstring_.919:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.918
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.920:                 ; @OBJC_CLASS_NAME_.920
	.space	1

	.private_extern	"___block_descriptor_52_e5_v8?0l" ; @"__block_descriptor_52_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_52_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_52_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_52_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	52                              ; 0x34
	.quad	l_.str.885
	.quad	l_OBJC_CLASS_NAME_.920

	.section	__TEXT,__cstring,cstring_literals
l_.str.922:                             ; @.str.922
	.asciz	"touch_cancelled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.923
l__unnamed_cfstring_.923:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.922
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.925:                             ; @.str.925
	.asciz	"drag_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.926
l__unnamed_cfstring_.926:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.925
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.928:                             ; @.str.928
	.asciz	"touch_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.929
l__unnamed_cfstring_.929:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.928
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.931:                             ; @.str.931
	.asciz	"end: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.932
l__unnamed_cfstring_.932:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.931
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
	.quad	l_.str.885
	.quad	256                             ; 0x100

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.933"
_OBJC_CLASSLIST_REFERENCES_$_.933:
	.quad	_OBJC_CLASS_$_NSSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.934:              ; @OBJC_METH_VAR_NAME_.934
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.935
_OBJC_SELECTOR_REFERENCES_.935:
	.quad	l_OBJC_METH_VAR_NAME_.934

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.936:              ; @OBJC_METH_VAR_NAME_.936
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.937
_OBJC_SELECTOR_REFERENCES_.937:
	.quad	l_OBJC_METH_VAR_NAME_.936

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.938:              ; @OBJC_METH_VAR_NAME_.938
	.asciz	"preciseLocationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.939
_OBJC_SELECTOR_REFERENCES_.939:
	.quad	l_OBJC_METH_VAR_NAME_.938

.zerofill __DATA,__bss,_gDragLayoutPending,4,2 ; @gDragLayoutPending
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.941
___block_literal_global.941:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_schedule_drag_layout_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.943:                             ; @.str.943
	.asciz	"drag layout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.944
l__unnamed_cfstring_.944:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.943
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.945:              ; @OBJC_METH_VAR_NAME_.945
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.946
_OBJC_SELECTOR_REFERENCES_.946:
	.quad	l_OBJC_METH_VAR_NAME_.945

	.section	__TEXT,__cstring,cstring_literals
l_.str.948:                             ; @.str.948
	.asciz	"session_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.949
l__unnamed_cfstring_.949:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.948
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastDownAt,8,3 ; @gLastDownAt
.zerofill __DATA,__bss,_gSessionStartDowns,8,3 ; @gSessionStartDowns
.zerofill __DATA,__bss,_gSpamFault,1,0  ; @gSpamFault
	.section	__TEXT,__cstring,cstring_literals
l_.str.951:                             ; @.str.951
	.asciz	"end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.952
l__unnamed_cfstring_.952:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.951
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.954:                             ; @.str.954
	.asciz	"[tapspam] session end: gen=%d reason=%@ taps=%lld downs=%lld ups=%lld cancels=%lld pending=%d drag=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.955
l__unnamed_cfstring_.955:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.954
	.quad	101                             ; 0x65

	.section	__TEXT,__cstring,cstring_literals
l_.str.957:                             ; @.str.957
	.asciz	"cancel failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.958
l__unnamed_cfstring_.958:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.957
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.960:                             ; @.str.960
	.asciz	"up"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.961
l__unnamed_cfstring_.961:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.960
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.963:                             ; @.str.963
	.asciz	"cancel_all failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.964
l__unnamed_cfstring_.964:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.963
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.966:                             ; @.str.966
	.asciz	"pending release FAILED (%@): cancel/up: %@; cancel_all: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.967
l__unnamed_cfstring_.967:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.966
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.969:                             ; @.str.969
	.asciz	"[tapspam] pending release FAILED (%@): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.970
l__unnamed_cfstring_.970:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.969
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.972:                             ; @.str.972
	.asciz	"pending release exception (%@): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.973
l__unnamed_cfstring_.973:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.972
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.975:                             ; @.str.975
	.asciz	"[tapspam] pending release exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.976
l__unnamed_cfstring_.976:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.975
	.quad	39                              ; 0x27

	.section	__TEXT,__cstring,cstring_literals
l_.str.978:                             ; @.str.978
	.asciz	"[tapspam] pending release ok (%@) at (%.1f, %.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.979
l__unnamed_cfstring_.979:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.978
	.quad	49                              ; 0x31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.980:              ; @OBJC_METH_VAR_NAME_.980
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.981
_OBJC_SELECTOR_REFERENCES_.981:
	.quad	l_OBJC_METH_VAR_NAME_.980

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.982:              ; @OBJC_METH_VAR_NAME_.982
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.983
_OBJC_SELECTOR_REFERENCES_.983:
	.quad	l_OBJC_METH_VAR_NAME_.982

	.section	__TEXT,__cstring,cstring_literals
l_.str.985:                             ; @.str.985
	.asciz	"[tapspam] pass-through ON (%@): simulated=%d windowHidden=%d windowNonInteractive=%d remoteClassOk=%d remoteForced=%d remoteVerified=%d remoteError=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.986
l__unnamed_cfstring_.986:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.985
	.quad	150                             ; 0x96

.zerofill __DATA,__bss,_gRemoteHitSaved,1,0 ; @gRemoteHitSaved
	.section	__TEXT,__cstring,cstring_literals
l_.str.988:                             ; @.str.988
	.asciz	"[tapspam] pass-through OFF (%@): windowHidden=0 windowNonInteractive=0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.989
l__unnamed_cfstring_.989:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.988
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.990:                             ; @.str.990
	.asciz	"hitTest:withEvent:"

l_.str.991:                             ; @.str.991
	.asciz	"pointInside:withEvent:"

l_.str.992:                             ; @.str.992
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.993:                             ; @.str.993
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.994:                             ; @.str.994
	.asciz	"class_replaceMethod"

l_.str.996:                             ; @.str.996
	.asciz	"restore exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.997
l__unnamed_cfstring_.997:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.996
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.999:                             ; @.str.999
	.asciz	"[tapspam] remote pass-through OFF restored=%d winClass=%@ viewClass=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1000
l__unnamed_cfstring_.1000:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.999
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.1002:                            ; @.str.1002
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1003
l__unnamed_cfstring_.1003:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1002
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.1005:                            ; @.str.1005
	.asciz	"remote pass-through: class guard refused"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1006
l__unnamed_cfstring_.1006:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1005
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.1008:                            ; @.str.1008
	.asciz	"remote pass-through: window/bridge not usable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1009
l__unnamed_cfstring_.1009:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1008
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1011:                            ; @.str.1011
	.asciz	"force exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1012
l__unnamed_cfstring_.1012:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1011
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.1014:                            ; @.str.1014
	.asciz	"remote hit-test probe was not nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1015
l__unnamed_cfstring_.1015:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1014
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1017:                            ; @.str.1017
	.asciz	"class_replaceMethod failed while forcing hitTest/pointInside"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1018
l__unnamed_cfstring_.1018:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1017
	.quad	60                              ; 0x3c

	.section	__TEXT,__cstring,cstring_literals
l_.str.1020:                            ; @.str.1020
	.asciz	"[tapspam] remote pass-through ON verified=%d applied=%d winClass=%@ viewClass=%@ origWinHit=0x%llx origWinInside=0x%llx origViewHit=0x%llx origViewInside=0x%llx err=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1021
l__unnamed_cfstring_.1021:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1020
	.quad	167                             ; 0xa7

.zerofill __DATA,__bss,_gButtonWindowSBpid,8,3 ; @gButtonWindowSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.1023:                            ; @.str.1023
	.asciz	"remote hit-test capture: window/bridge not ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1024
l__unnamed_cfstring_.1024:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1023
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.1025:                            ; @.str.1025
	.asciz	"object_getClass"

l_.str.1026:                            ; @.str.1026
	.asciz	"sched_yield"

l_.str.1027:                            ; @.str.1027
	.asciz	"class_getSuperclass"

.zerofill __DATA,__bss,_gRemoteWinRemote,8,3 ; @gRemoteWinRemote
l_.str.1028:                            ; @.str.1028
	.asciz	"nil"

l_.str.1030:                            ; @.str.1030
	.asciz	"[tapspam] remote class check: winClass=%@ (0x%llx, super=%@) viewClass=%@ (0x%llx, super=%@) classOk=%d localWindow=%@ localView=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1031
l__unnamed_cfstring_.1031:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1030
	.quad	131                             ; 0x83

	.section	__TEXT,__cstring,cstring_literals
l_.str.1033:                            ; @.str.1033
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1034
l__unnamed_cfstring_.1034:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1033
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.1036:                            ; @.str.1036
	.asciz	"remote hit-test disabled: classOk=%d win=%@ view=%@ zeroIMP=0x%llx (refusing to replace a shared class)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1037
l__unnamed_cfstring_.1037:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1036
	.quad	103                             ; 0x67

	.section	__TEXT,__cstring,cstring_literals
l_.str.1039:                            ; @.str.1039
	.asciz	"[tapspam] %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1040
l__unnamed_cfstring_.1040:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1039
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.1041:                            ; @.str.1041
	.asciz	"class_getInstanceMethod"

l_.str.1043:                            ; @.str.1043
	.asciz	"remote hitTest capture failed: win=%@ view=%@ has no hitTest/pointInside method"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1044
l__unnamed_cfstring_.1044:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1043
	.quad	79                              ; 0x4f

	.section	__TEXT,__cstring,cstring_literals
l_.str.1045:                            ; @.str.1045
	.asciz	"method_getImplementation"

l_.str.1046:                            ; @.str.1046
	.asciz	"class_getInstanceVariable"

l_.str.1047:                            ; @.str.1047
	.asciz	"_ignoresHitTest"

l_.str.1049:                            ; @.str.1049
	.asciz	"[tapspam] remote hit-test ready: winClass=%@ viewClass=%@ origWinHit=0x%llx origWinInside=0x%llx origViewHit=0x%llx origViewInside=0x%llx ignoresHitTestIvar=%d/%d zeroIMP=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1050
l__unnamed_cfstring_.1050:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1049
	.quad	177                             ; 0xb1

	.section	__TEXT,__cstring,cstring_literals
l_.str.1051:                            ; @.str.1051
	.asciz	"class_getName"

l_.str.1053:                            ; @.str.1053
	.asciz	"probe: no remote window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1054
l__unnamed_cfstring_.1054:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1053
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.1056:                            ; @.str.1056
	.asciz	"probe: rl_plain_proxy returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1057
l__unnamed_cfstring_.1057:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1056
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.1059:                            ; @.str.1059
	.asciz	"probe: remote hitTest still returned %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1060
l__unnamed_cfstring_.1060:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1059
	.quad	39                              ; 0x27

	.section	__TEXT,__cstring,cstring_literals
l_.str.1062:                            ; @.str.1062
	.asciz	"probe exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1063
l__unnamed_cfstring_.1063:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1062
	.quad	19                              ; 0x13

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1065
l_.str.1065:
	.short	36899                           ; 0x9023
	.short	25171                           ; 0x6253
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1066
l__unnamed_cfstring_.1066:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1065
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1068
l_.str.1068:
	.short	20572                           ; 0x505c
	.short	27490                           ; 0x6b62
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1069
l__unnamed_cfstring_.1069:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1068
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1071
l_.str.1071:
	.short	31227                           ; 0x79fb
	.short	21205                           ; 0x52d5
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1072
l__unnamed_cfstring_.1072:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1071
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1074
l_.str.1074:
	.short	36899                           ; 0x9023
	.short	25171                           ; 0x6253
	.short	20013                           ; 0x4e2d
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1075
l__unnamed_cfstring_.1075:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1074
	.quad	3                               ; 0x3

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1077
l_.str.1077:
	.short	24453                           ; 0x5f85
	.short	27231                           ; 0x6a5f
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1078
l__unnamed_cfstring_.1078:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1077
	.quad	2                               ; 0x2

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1079"
_OBJC_CLASSLIST_REFERENCES_$_.1079:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1080:             ; @OBJC_METH_VAR_NAME_.1080
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1081
_OBJC_SELECTOR_REFERENCES_.1081:
	.quad	l_OBJC_METH_VAR_NAME_.1080

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1082:             ; @OBJC_METH_VAR_NAME_.1082
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1083
_OBJC_SELECTOR_REFERENCES_.1083:
	.quad	l_OBJC_METH_VAR_NAME_.1082

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1084:             ; @OBJC_METH_VAR_NAME_.1084
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1085
_OBJC_SELECTOR_REFERENCES_.1085:
	.quad	l_OBJC_METH_VAR_NAME_.1084

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1086"
_OBJC_CLASSLIST_REFERENCES_$_.1086:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1087:             ; @OBJC_METH_VAR_NAME_.1087
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1088
_OBJC_SELECTOR_REFERENCES_.1088:
	.quad	l_OBJC_METH_VAR_NAME_.1087

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1089:             ; @OBJC_METH_VAR_NAME_.1089
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1090
_OBJC_SELECTOR_REFERENCES_.1090:
	.quad	l_OBJC_METH_VAR_NAME_.1089

	.section	__TEXT,__cstring,cstring_literals
l_.str.1092:                            ; @.str.1092
	.asciz	"TapSpam idle timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1093
l__unnamed_cfstring_.1093:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1092
	.quad	39                              ; 0x27

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1095
___block_literal_global.1095:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_idle_timer_start_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1097:                            ; @.str.1097
	.asciz	"idle_watchdog"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1098
l__unnamed_cfstring_.1098:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1097
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.1100:                            ; @.str.1100
	.asciz	"simulated_done"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1101
l__unnamed_cfstring_.1101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1100
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.1103:                            ; @.str.1103
	.asciz	"watchdog"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1104
l__unnamed_cfstring_.1104:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1103
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gWindowModeKnown,1,0 ; @gWindowModeKnown
	.section	__TEXT,__cstring,cstring_literals
l_.str.1106:                            ; @.str.1106
	.asciz	"[tapspam] SpringBoard changed (pid %llu -> %llu): dropping stale button references and stopping"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1107
l__unnamed_cfstring_.1107:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1106
	.quad	95                              ; 0x5f

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1108"
_OBJC_CLASSLIST_REFERENCES_$_.1108:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1109:             ; @OBJC_METH_VAR_NAME_.1109
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1110
_OBJC_SELECTOR_REFERENCES_.1110:
	.quad	l_OBJC_METH_VAR_NAME_.1109

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1111:             ; @OBJC_METH_VAR_NAME_.1111
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1112
_OBJC_SELECTOR_REFERENCES_.1112:
	.quad	l_OBJC_METH_VAR_NAME_.1111

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastGeomPoll,8,3 ; @gLastGeomPoll
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1113"
_OBJC_CLASSLIST_REFERENCES_$_.1113:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1114:             ; @OBJC_METH_VAR_NAME_.1114
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1115
_OBJC_SELECTOR_REFERENCES_.1115:
	.quad	l_OBJC_METH_VAR_NAME_.1114

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1116:             ; @OBJC_METH_VAR_NAME_.1116
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1117
_OBJC_SELECTOR_REFERENCES_.1117:
	.quad	l_OBJC_METH_VAR_NAME_.1116

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1118:             ; @OBJC_METH_VAR_NAME_.1118
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1119
_OBJC_SELECTOR_REFERENCES_.1119:
	.quad	l_OBJC_METH_VAR_NAME_.1118

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1120"
_OBJC_CLASSLIST_REFERENCES_$_.1120:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1121:             ; @OBJC_METH_VAR_NAME_.1121
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1122
_OBJC_SELECTOR_REFERENCES_.1122:
	.quad	l_OBJC_METH_VAR_NAME_.1121

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1123:             ; @OBJC_METH_VAR_NAME_.1123
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1124
_OBJC_SELECTOR_REFERENCES_.1124:
	.quad	l_OBJC_METH_VAR_NAME_.1123

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1125:             ; @OBJC_METH_VAR_NAME_.1125
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1126
_OBJC_SELECTOR_REFERENCES_.1126:
	.quad	l_OBJC_METH_VAR_NAME_.1125

	.section	__TEXT,__cstring,cstring_literals
l_.str.1128:                            ; @.str.1128
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1129
l__unnamed_cfstring_.1129:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1128
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1130:             ; @OBJC_METH_VAR_NAME_.1130
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1131
_OBJC_SELECTOR_REFERENCES_.1131:
	.quad	l_OBJC_METH_VAR_NAME_.1130

	.section	__TEXT,__cstring,cstring_literals
l_.str.1133:                            ; @.str.1133
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1134
l__unnamed_cfstring_.1134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1133
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.1136:                            ; @.str.1136
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1137
l__unnamed_cfstring_.1137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1136
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1138:             ; @OBJC_METH_VAR_NAME_.1138
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1139
_OBJC_SELECTOR_REFERENCES_.1139:
	.quad	l_OBJC_METH_VAR_NAME_.1138

	.section	__TEXT,__cstring,cstring_literals
l_.str.1141:                            ; @.str.1141
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1142
l__unnamed_cfstring_.1142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1141
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.1144:                            ; @.str.1144
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1145
l__unnamed_cfstring_.1145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1144
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.1147
__unnamed_array_storage.1147:
	.quad	l__unnamed_cfstring_.1142
	.quad	l__unnamed_cfstring_.1145

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.1148
l__unnamed_nsarray_.1148:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.1147

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1149"
_OBJC_CLASSLIST_REFERENCES_$_.1149:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.1151:                            ; @.str.1151
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1152
l__unnamed_cfstring_.1152:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1151
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1153:             ; @OBJC_METH_VAR_NAME_.1153
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1154
_OBJC_SELECTOR_REFERENCES_.1154:
	.quad	l_OBJC_METH_VAR_NAME_.1153

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1155:             ; @OBJC_METH_VAR_NAME_.1155
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1156
_OBJC_SELECTOR_REFERENCES_.1156:
	.quad	l_OBJC_METH_VAR_NAME_.1155

.zerofill __DATA,__bss,_gWindowMode,4,2 ; @gWindowMode
	.section	__TEXT,__cstring,cstring_literals
l_.str.1158:                            ; @.str.1158
	.asciz	"[tapspam] button window coordinate space: %s bounds=%.0fx%.0f (natural=%.0fx%.0f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1159
l__unnamed_cfstring_.1159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1158
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.1160:                            ; @.str.1160
	.asciz	"rotated"

l_.str.1161:                            ; @.str.1161
	.asciz	"natural"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1162:             ; @OBJC_METH_VAR_NAME_.1162
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1163
_OBJC_SELECTOR_REFERENCES_.1163:
	.quad	l_OBJC_METH_VAR_NAME_.1162

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1164:             ; @OBJC_METH_VAR_NAME_.1164
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1165
_OBJC_SELECTOR_REFERENCES_.1165:
	.quad	l_OBJC_METH_VAR_NAME_.1164

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1166:             ; @OBJC_METH_VAR_NAME_.1166
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1167
_OBJC_SELECTOR_REFERENCES_.1167:
	.quad	l_OBJC_METH_VAR_NAME_.1166

	.section	__TEXT,__cstring,cstring_literals
l_.str.1169:                            ; @.str.1169
	.asciz	"button layout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1170
l__unnamed_cfstring_.1170:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1169
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.1172:                            ; @.str.1172
	.asciz	"[tapspam] button layout error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1173
l__unnamed_cfstring_.1173:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1172
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1175:                            ; @.str.1175
	.asciz	"count"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1176
l__unnamed_cfstring_.1176:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1175
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1178:                            ; @.str.1178
	.asciz	"mean"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1179
l__unnamed_cfstring_.1179:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1178
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.1181:                            ; @.str.1181
	.asciz	"stddev"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1182
l__unnamed_cfstring_.1182:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1181
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1184:                            ; @.str.1184
	.asciz	"abort_idle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1185
l__unnamed_cfstring_.1185:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1184
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.1187:                            ; @.str.1187
	.asciz	"[tapspam] aborting active session: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1188
l__unnamed_cfstring_.1188:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1187
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.1190:                            ; @.str.1190
	.asciz	"abort"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1191
l__unnamed_cfstring_.1191:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1190
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gPointSeq,8,3   ; @gPointSeq
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1192:             ; @OBJC_METH_VAR_NAME_.1192
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1193
_OBJC_SELECTOR_REFERENCES_.1193:
	.quad	l_OBJC_METH_VAR_NAME_.1192

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1194"
_OBJC_CLASSLIST_REFERENCES_$_.1194:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1195:             ; @OBJC_METH_VAR_NAME_.1195
	.asciz	"whitespaceAndNewlineCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1196
_OBJC_SELECTOR_REFERENCES_.1196:
	.quad	l_OBJC_METH_VAR_NAME_.1195

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1197:             ; @OBJC_METH_VAR_NAME_.1197
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1198
_OBJC_SELECTOR_REFERENCES_.1198:
	.quad	l_OBJC_METH_VAR_NAME_.1197

	.section	__TEXT,__cstring,cstring_literals
l_.str.1200:                            ; @.str.1200
	.asciz	"button show: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1201
l__unnamed_cfstring_.1201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1200
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.1203:                            ; @.str.1203
	.asciz	"hide"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1204
l__unnamed_cfstring_.1204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1203
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1205"
_OBJC_CLASSLIST_REFERENCES_$_.1205:
	.quad	_OBJC_CLASS_$_TapSpamButtonWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1206:             ; @OBJC_METH_VAR_NAME_.1206
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1207
_OBJC_SELECTOR_REFERENCES_.1207:
	.quad	l_OBJC_METH_VAR_NAME_.1206

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1208:             ; @OBJC_METH_VAR_NAME_.1208
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1209
_OBJC_SELECTOR_REFERENCES_.1209:
	.quad	l_OBJC_METH_VAR_NAME_.1208

	.section	__TEXT,__cstring,cstring_literals
l_.str.1211:                            ; @.str.1211
	.asciz	"TapSpamButtonWindow could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1212
l__unnamed_cfstring_.1212:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1211
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1213:             ; @OBJC_METH_VAR_NAME_.1213
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1214
_OBJC_SELECTOR_REFERENCES_.1214:
	.quad	l_OBJC_METH_VAR_NAME_.1213

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1215:             ; @OBJC_METH_VAR_NAME_.1215
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1216
_OBJC_SELECTOR_REFERENCES_.1216:
	.quad	l_OBJC_METH_VAR_NAME_.1215

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1217:             ; @OBJC_METH_VAR_NAME_.1217
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1218
_OBJC_SELECTOR_REFERENCES_.1218:
	.quad	l_OBJC_METH_VAR_NAME_.1217

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1219"
_OBJC_CLASSLIST_REFERENCES_$_.1219:
	.quad	_OBJC_CLASS_$_TapSpamButtonView

	.section	__TEXT,__cstring,cstring_literals
l_.str.1221:                            ; @.str.1221
	.asciz	"TapSpamButtonView could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1222
l__unnamed_cfstring_.1222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1221
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1223:             ; @OBJC_METH_VAR_NAME_.1223
	.asciz	"setMultipleTouchEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1224
_OBJC_SELECTOR_REFERENCES_.1224:
	.quad	l_OBJC_METH_VAR_NAME_.1223

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1225:             ; @OBJC_METH_VAR_NAME_.1225
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1226
_OBJC_SELECTOR_REFERENCES_.1226:
	.quad	l_OBJC_METH_VAR_NAME_.1225

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1227"
_OBJC_CLASSLIST_REFERENCES_$_.1227:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1228:             ; @OBJC_METH_VAR_NAME_.1228
	.asciz	"whiteColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1229
_OBJC_SELECTOR_REFERENCES_.1229:
	.quad	l_OBJC_METH_VAR_NAME_.1228

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1230:             ; @OBJC_METH_VAR_NAME_.1230
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1231
_OBJC_SELECTOR_REFERENCES_.1231:
	.quad	l_OBJC_METH_VAR_NAME_.1230

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1232:             ; @OBJC_METH_VAR_NAME_.1232
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1233
_OBJC_SELECTOR_REFERENCES_.1233:
	.quad	l_OBJC_METH_VAR_NAME_.1232

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1234:             ; @OBJC_METH_VAR_NAME_.1234
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1235
_OBJC_SELECTOR_REFERENCES_.1235:
	.quad	l_OBJC_METH_VAR_NAME_.1234

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1236:             ; @OBJC_METH_VAR_NAME_.1236
	.asciz	"setAdjustsFontSizeToFitWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1237
_OBJC_SELECTOR_REFERENCES_.1237:
	.quad	l_OBJC_METH_VAR_NAME_.1236

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1238:             ; @OBJC_METH_VAR_NAME_.1238
	.asciz	"setMinimumScaleFactor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1239
_OBJC_SELECTOR_REFERENCES_.1239:
	.quad	l_OBJC_METH_VAR_NAME_.1238

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1240:             ; @OBJC_METH_VAR_NAME_.1240
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1241
_OBJC_SELECTOR_REFERENCES_.1241:
	.quad	l_OBJC_METH_VAR_NAME_.1240

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1242:             ; @OBJC_METH_VAR_NAME_.1242
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1243
_OBJC_SELECTOR_REFERENCES_.1243:
	.quad	l_OBJC_METH_VAR_NAME_.1242

	.section	__TEXT,__cstring,cstring_literals
l_.str.1245:                            ; @.str.1245
	.asciz	"[tapspam] button created: class=TapSpamButtonWindow level=%.0f size=%.0f shape=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1246
l__unnamed_cfstring_.1246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1245
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.1248:                            ; @.str.1248
	.asciz	"button create: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1249
l__unnamed_cfstring_.1249:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1248
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.1251:                            ; @.str.1251
	.asciz	"[tapspam] button create failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1252
l__unnamed_cfstring_.1252:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1251
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.1254:                            ; @.str.1254
	.asciz	"begin_invalid"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1255
l__unnamed_cfstring_.1255:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1254
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.1257:                            ; @.str.1257
	.asciz	"stale_before_begin"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1258
l__unnamed_cfstring_.1258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1257
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1260:                            ; @.str.1260
	.asciz	"begin_no_window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1261
l__unnamed_cfstring_.1261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1260
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gConsecutiveFailures,4,2 ; @gConsecutiveFailures
	.section	__TEXT,__cstring,cstring_literals
l_.str.1263:                            ; @.str.1263
	.asciz	"begin"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1264
l__unnamed_cfstring_.1264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1263
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1266:                            ; @.str.1266
	.asciz	"hold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1267
l__unnamed_cfstring_.1267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1266
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.1269:                            ; @.str.1269
	.asciz	"[tapspam] session begin: gen=%d simulated=%d point=(%.1f,%.1f) delay=%.0fms base=%.1fHz max=%.1fHz tol=%.0f%% hold=%.0fms size=%.0f shape=%s button=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1270
l__unnamed_cfstring_.1270:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1269
	.quad	159                             ; 0x9f

	.section	__TEXT,__cstring,cstring_literals
l_.str.1272:                            ; @.str.1272
	.asciz	"TapSpam spam timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1273
l__unnamed_cfstring_.1273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1272
	.quad	39                              ; 0x27

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1275
___block_literal_global.1275:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_fast_timer_start_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1277:                            ; @.str.1277
	.asciz	"watchdog_no_finger"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1278
l__unnamed_cfstring_.1278:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1277
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1280:                            ; @.str.1280
	.asciz	"spam_start"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1281
l__unnamed_cfstring_.1281:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1280
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.1283:                            ; @.str.1283
	.asciz	"[tapspam] long press reached: spam start button=(%.1f,%.1f) size=%.0f shape=%s range=[target %.1f..%.1f Hz, max %.1f Hz]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1284
l__unnamed_cfstring_.1284:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1283
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.1286:                            ; @.str.1286
	.asciz	"max_hold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1287
l__unnamed_cfstring_.1287:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1286
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1289:                            ; @.str.1289
	.asciz	"tsp_pick_tap_point failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1290
l__unnamed_cfstring_.1290:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1289
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.1292:                            ; @.str.1292
	.asciz	"pick_failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1293
l__unnamed_cfstring_.1293:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1292
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.1295:                            ; @.str.1295
	.asciz	"tap down failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1296
l__unnamed_cfstring_.1296:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1295
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.1298:                            ; @.str.1298
	.asciz	"[tapspam] tap down failed #%d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1299
l__unnamed_cfstring_.1299:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1298
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1301:                            ; @.str.1301
	.asciz	"down_failures"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1302
l__unnamed_cfstring_.1302:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1301
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gPendingDownAt,8,3 ; @gPendingDownAt
	.section	__TEXT,__cstring,cstring_literals
l_.str.1304:                            ; @.str.1304
	.asciz	"naturalX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1305
l__unnamed_cfstring_.1305:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1304
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1307:                            ; @.str.1307
	.asciz	"naturalY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1308
l__unnamed_cfstring_.1308:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1307
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1310:                            ; @.str.1310
	.asciz	"index"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1311
l__unnamed_cfstring_.1311:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1310
	.quad	5                               ; 0x5

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.1313
l__unnamed_nsconstantdoublenumber_.1313:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x0000000000000000              ; double 0

	.section	__TEXT,__cstring,cstring_literals
l_.str.1315:                            ; @.str.1315
	.asciz	"holdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1316
l__unnamed_cfstring_.1316:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1315
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1317:             ; @OBJC_METH_VAR_NAME_.1317
	.asciz	"dictionaryWithObjectsAndKeys:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1318
_OBJC_SELECTOR_REFERENCES_.1318:
	.quad	l_OBJC_METH_VAR_NAME_.1317

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1319:             ; @OBJC_METH_VAR_NAME_.1319
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1320
_OBJC_SELECTOR_REFERENCES_.1320:
	.quad	l_OBJC_METH_VAR_NAME_.1319

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1321:             ; @OBJC_METH_VAR_NAME_.1321
	.asciz	"removeObjectAtIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1322
_OBJC_SELECTOR_REFERENCES_.1322:
	.quad	l_OBJC_METH_VAR_NAME_.1321

	.section	__TEXT,__cstring,cstring_literals
l_.str.1324:                            ; @.str.1324
	.asciz	"[tapspam] tap #%lld down upright=(%.1f,%.1f) natural=(%.1f,%.1f) buttonUpright=(%.1f,%.1f) size=%.0f shape=%s interval=%.1fms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1325
l__unnamed_cfstring_.1325:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1324
	.quad	125                             ; 0x7d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1327:                            ; @.str.1327
	.asciz	"tap up without a pending down"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1328
l__unnamed_cfstring_.1328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1327
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1330:                            ; @.str.1330
	.asciz	"up failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1331
l__unnamed_cfstring_.1331:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1330
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1333:                            ; @.str.1333
	.asciz	"tap up failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1334
l__unnamed_cfstring_.1334:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1333
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.1336:                            ; @.str.1336
	.asciz	"[tapspam] tap up failed: %@ -> emergency cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1337
l__unnamed_cfstring_.1337:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1336
	.quad	47                              ; 0x2f

	.section	__TEXT,__cstring,cstring_literals
l_.str.1339:                            ; @.str.1339
	.asciz	"tap up failed (%@) and cancel_all failed (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1340
l__unnamed_cfstring_.1340:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1339
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1342:                            ; @.str.1342
	.asciz	"tap up failed (%@) and cancel exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1343
l__unnamed_cfstring_.1343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1342
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.1345:                            ; @.str.1345
	.asciz	"up_failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1346
l__unnamed_cfstring_.1346:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1345
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1348:                            ; @.str.1348
	.asciz	"finish_spam"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1349
l__unnamed_cfstring_.1349:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1348
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.1351:                            ; @.str.1351
	.asciz	"[tapspam] spam stopped: reason=%@ taps=%lld downs=%lld ups=%lld fault=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1352
l__unnamed_cfstring_.1352:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1351
	.quad	72                              ; 0x48

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1354
___block_literal_global.1354:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_pref_changed_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.p2align	3, 0x0                          ; @__block_literal_global.1356
___block_literal_global.1356:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_pref_changed_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1358:                            ; @.str.1358
	.asciz	"pref apply: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1359
l__unnamed_cfstring_.1359:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1358
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.1361:                            ; @.str.1361
	.asciz	"[tapspam] pref apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1362
l__unnamed_cfstring_.1362:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1361
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.1364:                            ; @.str.1364
	.asciz	"pref_changed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1365
l__unnamed_cfstring_.1365:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1364
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.1367:                            ; @.str.1367
	.asciz	"[tapspam] enabled but button show failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1368
l__unnamed_cfstring_.1368:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1367
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.1370:                            ; @.str.1370
	.asciz	"[tapspam] prefs applied: enabled=%d shown=%d size=%.0f shape=%s opacity=%.2f delay=%.0f base=%.1f max=%.1f tol=%.0f hold=%.1f jitter=%.1f drag=%.0f maxHold=%.0f savedPos=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1371
l__unnamed_cfstring_.1371:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1370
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
	.p2align	2, 0x0                          ; @switch.table.tsp_refresh_geometry.1374
l_switch.table.tsp_refresh_geometry.1374:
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

	.section	__DATA,__auth_ptr
	.p2align	3, 0x0
l___chkstk_darwin$auth_ptr$ia$0$addr:
	.quad	___chkstk_darwin@AUTH(ia,0,addr)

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
