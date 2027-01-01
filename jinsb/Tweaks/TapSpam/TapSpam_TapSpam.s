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
	tbz	x16, #62, Ltmp2257
	brk	#0xc471
Ltmp2257:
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
Ltmp2258:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2258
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.903@PAGE
Lloh10:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.903@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.692@PAGE
Lloh14:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.905@PAGE
LBB1_13:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_14 Depth 2
	mov	x21, #0                         ; =0x0
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.905@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.905@PAGE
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.907@PAGE
Lloh22:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.907@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.909@PAGE
Lloh24:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.909@PAGEOFF]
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
	adrp	x8, l__unnamed_cfstring_.896@PAGE
Lloh60:
	add	x8, x8, l__unnamed_cfstring_.896@PAGEOFF
Lloh61:
	adrp	x9, l__unnamed_cfstring_.899@PAGE
Lloh62:
	add	x9, x9, l__unnamed_cfstring_.899@PAGEOFF
	cmp	w22, #0
	csel	x8, x9, x8, eq
Lloh63:
	adrp	x9, l__unnamed_cfstring_.893@PAGE
Lloh64:
	add	x9, x9, l__unnamed_cfstring_.893@PAGEOFF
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
Ltmp2259:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2259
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
	tbz	x16, #62, Ltmp2260
	brk	#0xc471
Ltmp2260:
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
Ltmp2261:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2261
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
	tbz	x16, #62, Ltmp2262
	brk	#0xc471
Ltmp2262:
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
Ltmp2263:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2263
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
	tbz	x16, #62, Ltmp2264
	brk	#0xc471
Ltmp2264:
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
Ltmp2265:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2265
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
Ltmp2266:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2266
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
	tbz	x16, #62, Ltmp2267
	brk	#0xc471
Ltmp2267:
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
Ltmp2268:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2268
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
Ltmp2269:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2269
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
	tbz	x16, #62, Ltmp2270
	brk	#0xc471
Ltmp2270:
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
Ltmp2271:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2271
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
	sub	sp, sp, #4032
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
Lloh114:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh115:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh116:
	ldr	x8, [x8]
	stur	x8, [x29, #-168]
Ltmp149:
	bl	_tsp_drop_stale_button
Ltmp150:
; %bb.1:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh117:
	adrp	x25, _g_rl_ready@GOTPAGE
Lloh118:
	ldr	x25, [x25, _g_rl_ready@GOTPAGEOFF]
	ldr	w9, [x25]
Lloh119:
	adrp	x26, _g_inj_ready@GOTPAGE
Lloh120:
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
Lloh121:
	adrp	x0, _gMachine@PAGE
Lloh122:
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
Lloh123:
	adrp	x8, _gButtonWin@PAGE
Lloh124:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB9_8
; %bb.7:
Ltmp155:
	bl	_tsp_layout_button
Ltmp156:
LBB9_8:
	str	xzr, [sp, #736]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #704]
	str	q0, [sp, #688]
Ltmp158:
Lloh125:
	adrp	x0, _gLock@PAGE
Lloh126:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp159:
; %bb.9:
Lloh127:
	adrp	x8, _gShared@PAGE
Lloh128:
	add	x8, x8, _gShared@PAGEOFF
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #688]
	ldr	q0, [x8, #32]
	str	q0, [sp, #720]
	ldr	x9, [x8, #48]
	str	x9, [sp, #736]
	ldp	w22, w23, [x8, #56]
	ldr	w24, [sp, #688]
	ldr	w21, [sp, #692]
	ldr	w20, [x8, #84]
	ldr	w19, [x8, #120]
	ldp	d13, d12, [x8, #88]
	ldp	d11, d10, [x8, #104]
Ltmp160:
Lloh129:
	adrp	x0, _gLock@PAGE
Lloh130:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp161:
; %bb.10:
Ltmp163:
	str	w24, [sp, #384]                 ; 4-byte Folded Spill
	str	w22, [sp, #376]                 ; 4-byte Folded Spill
	str	w21, [sp, #360]                 ; 4-byte Folded Spill
	str	w20, [sp, #144]                 ; 4-byte Folded Spill
	str	w19, [sp, #136]                 ; 4-byte Folded Spill
Lloh131:
	adrp	x0, _gMachine@PAGE
Lloh132:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
Ltmp164:
; %bb.11:
	orr	w8, w23, w0
	cmp	w8, #0
	cset	w1, ne
Ltmp165:
	add	x0, sp, #688
	bl	_tsp_gate_should_pass_through
Ltmp166:
; %bb.12:
	cmp	w0, #0
	cset	w24, ne
Lloh133:
	adrp	x8, _gTSShapeAtomic@PAGE
Lloh134:
	add	x8, x8, _gTSShapeAtomic@PAGEOFF
	ldar	wzr, [x8]
	str	xzr, [sp, #680]
	str	xzr, [sp, #672]
Lloh135:
	adrp	x8, _gRotation@PAGE
Lloh136:
	ldr	w0, [x8, _gRotation@PAGEOFF]
Lloh137:
	adrp	x8, _gNatW@PAGE
Lloh138:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Lloh139:
	adrp	x8, _gNatH@PAGE
Lloh140:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp168:
	add	x1, sp, #680
	add	x2, sp, #672
	bl	_ti_logical_size
Ltmp169:
; %bb.13:
	str	xzr, [sp, #664]
	str	xzr, [sp, #656]
	ldr	d0, [sp, #680]
	ldr	d1, [sp, #672]
Lloh141:
	adrp	x8, _gCfg@PAGE
Lloh142:
	ldr	d2, [x8, _gCfg@PAGEOFF]
Ltmp171:
	add	x0, sp, #664
	add	x1, sp, #656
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
Lloh143:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh144:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp177:
Lloh145:
	adrp	x2, l__unnamed_cfstring_.15@PAGE
Lloh146:
	add	x2, x2, l__unnamed_cfstring_.15@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp178:
; %bb.17:
	mov	x20, x0
Lloh147:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh148:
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
	str	x21, [sp, #344]                 ; 8-byte Folded Spill
	tbz	w0, #0, LBB9_23
; %bb.20:
Ltmp183:
Lloh149:
	adrp	x2, l__unnamed_cfstring_.15@PAGE
Lloh150:
	add	x2, x2, l__unnamed_cfstring_.15@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp184:
	b	LBB9_24
LBB9_21:
	mov	x21, x23
	mov	x23, x24
	mov	x24, x26
	mov	x26, x25
LBB9_22:
	str	xzr, [sp, #344]                 ; 8-byte Folded Spill
	mov	x22, #0                         ; =0x0
	str	wzr, [sp, #140]                 ; 4-byte Folded Spill
Lloh151:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh152:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #352]                  ; 8-byte Folded Spill
	b	LBB9_44
LBB9_23:
Lloh153:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh154:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #352]                  ; 8-byte Folded Spill
LBB9_24:
Ltmp186:
	mov	x0, x20
	bl	_objc_release
Ltmp187:
; %bb.25:
Ltmp188:
Lloh155:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh156:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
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
Lloh157:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh158:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp195:
; %bb.30:
	mov	x21, x0
Lloh159:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh160:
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
Lloh161:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh162:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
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
Lloh163:
	adrp	x2, l__unnamed_cfstring_.26@PAGE
Lloh164:
	add	x2, x2, l__unnamed_cfstring_.26@PAGEOFF
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp210:
; %bb.39:
	mov	x19, x0
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh166:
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
Lloh167:
	adrp	x8, _gDowns@PAGE
Lloh168:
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
Lloh169:
	adrp	x12, lCPI9_0@PAGE
Lloh170:
	ldr	d0, [x12, lCPI9_0@PAGEOFF]
	add	x12, sp, #3496
Lloh171:
	adrp	x13, _gIntervalSamples@PAGE
Lloh172:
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
	add	x0, sp, #3496
	add	x2, sp, #616
	bl	_tsp_summarize
Ltmp219:
; %bb.51:
	ldr	w1, [x28, _gIntervalSampleCount@PAGEOFF]
Ltmp220:
Lloh173:
	adrp	x19, _gIntervalSamples@PAGE
Lloh174:
	add	x19, x19, _gIntervalSamples@PAGEOFF
	add	x2, sp, #576
	mov	x0, x19
	bl	_tsp_summarize
Ltmp221:
; %bb.52:
	adrp	x22, _gHoldSampleCount@PAGE
	ldr	w1, [x22, _gHoldSampleCount@PAGEOFF]
Ltmp222:
Lloh175:
	adrp	x20, _gHoldSamples@PAGE
Lloh176:
	add	x20, x20, _gHoldSamples@PAGEOFF
	add	x2, sp, #536
	mov	x0, x20
	bl	_tsp_summarize
Ltmp223:
; %bb.53:
	adrp	x25, _gPointSampleCount@PAGE
	ldr	w1, [x25, _gPointSampleCount@PAGEOFF]
Ltmp224:
Lloh177:
	adrp	x0, _gPointXs@PAGE
Lloh178:
	add	x0, x0, _gPointXs@PAGEOFF
	add	x2, sp, #496
	bl	_tsp_summarize
Ltmp225:
; %bb.54:
	ldr	w1, [x25, _gPointSampleCount@PAGEOFF]
Ltmp226:
Lloh179:
	adrp	x0, _gPointYs@PAGE
Lloh180:
	add	x0, x0, _gPointYs@PAGEOFF
	add	x2, sp, #456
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
Lloh181:
	adrp	x8, _gTaps@PAGE
Lloh182:
	ldr	x9, [x8, _gTaps@PAGEOFF]
Lloh183:
	adrp	x8, _gDowns@PAGE
Lloh184:
	ldr	x8, [x8, _gDowns@PAGEOFF]
	str	x8, [sp, #128]                  ; 8-byte Folded Spill
	ldr	x8, [x27, _gUps@PAGEOFF]
	stp	x9, x8, [sp, #112]              ; 16-byte Folded Spill
Lloh185:
	adrp	x8, _gFailures@PAGE
Lloh186:
	ldr	x9, [x8, _gFailures@PAGEOFF]
Lloh187:
	adrp	x8, _gSessions@PAGE
Lloh188:
	ldr	x8, [x8, _gSessions@PAGEOFF]
	stp	x8, x9, [sp, #96]               ; 16-byte Folded Spill
Lloh189:
	adrp	x8, _gLongPressStarts@PAGE
Lloh190:
	ldr	x9, [x8, _gLongPressStarts@PAGEOFF]
Lloh191:
	adrp	x8, _gDrags@PAGE
Lloh192:
	ldr	x8, [x8, _gDrags@PAGEOFF]
	stp	x8, x9, [sp, #80]               ; 16-byte Folded Spill
Lloh193:
	adrp	x8, _gShortPresses@PAGE
Lloh194:
	ldr	x9, [x8, _gShortPresses@PAGEOFF]
Lloh195:
	adrp	x8, _gCancels@PAGE
Lloh196:
	ldr	x8, [x8, _gCancels@PAGEOFF]
	stp	x8, x9, [sp, #64]               ; 16-byte Folded Spill
Lloh197:
	adrp	x8, _gUpFails@PAGE
Lloh198:
	ldr	x9, [x8, _gUpFails@PAGEOFF]
Lloh199:
	adrp	x8, _gResidualReleases@PAGE
Lloh200:
	ldr	x8, [x8, _gResidualReleases@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh201:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh202:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh204:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp229:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]                  ; 8-byte Folded Spill
Ltmp230:
; %bb.60:
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp231:
Lloh207:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh208:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh209:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh210:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	ldr	x0, [sp, #408]                  ; 8-byte Folded Reload
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp232:
; %bb.61:
Ltmp233:
Lloh211:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh212:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh213:
	adrp	x3, l__unnamed_cfstring_.39@PAGE
Lloh214:
	add	x3, x3, l__unnamed_cfstring_.39@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp234:
; %bb.62:
Ltmp235:
Lloh215:
	adrp	x2, l__unnamed_cfstring_.42@PAGE
Lloh216:
	add	x2, x2, l__unnamed_cfstring_.42@PAGEOFF
Lloh217:
	adrp	x3, l__unnamed_cfstring_.45@PAGE
Lloh218:
	add	x3, x3, l__unnamed_cfstring_.45@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp236:
; %bb.63:
Lloh219:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh220:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh221:
	adrp	x8, _gInstalled@PAGE
	ldrb	w2, [x8, _gInstalled@PAGEOFF]
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh223:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp237:
	str	x1, [sp, #368]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp238:
; %bb.64:
Ltmp239:
	mov	x19, x0
Lloh224:
	adrp	x3, l__unnamed_cfstring_.50@PAGE
Lloh225:
	add	x3, x3, l__unnamed_cfstring_.50@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp240:
; %bb.65:
Ltmp241:
	mov	x0, x19
	bl	_objc_release
Ltmp242:
; %bb.66:
Lloh226:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh227:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w8, [x26]
	cmp	w8, #0
	ldr	w8, [x24]
	ccmp	w8, #0, #4, ne
	cset	w2, ne
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp243:
	str	x1, [sp, #392]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.67:
Ltmp245:
	mov	x19, x0
Lloh230:
	adrp	x3, l__unnamed_cfstring_.55@PAGE
Lloh231:
	add	x3, x3, l__unnamed_cfstring_.55@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp246:
; %bb.68:
Ltmp247:
	mov	x0, x19
	bl	_objc_release
Ltmp248:
; %bb.69:
Lloh232:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh233:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh234:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w2, [x8, _gEnabledPref@PAGEOFF]
Ltmp249:
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp250:
; %bb.70:
Ltmp251:
	mov	x19, x0
Lloh235:
	adrp	x3, l__unnamed_cfstring_.58@PAGE
Lloh236:
	add	x3, x3, l__unnamed_cfstring_.58@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp252:
; %bb.71:
Ltmp253:
	mov	x0, x19
	bl	_objc_release
Ltmp254:
; %bb.72:
Lloh237:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh238:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh239:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w8, [x8, _gButtonShown@PAGEOFF]
Lloh240:
	adrp	x9, _gButtonWin@PAGE
Lloh241:
	ldr	x9, [x9, _gButtonWin@PAGEOFF]
	cmp	x9, #0
	csel	w2, wzr, w8, eq
Ltmp255:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp256:
; %bb.73:
Ltmp257:
	mov	x19, x0
Lloh242:
	adrp	x3, l__unnamed_cfstring_.61@PAGE
Lloh243:
	add	x3, x3, l__unnamed_cfstring_.61@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp258:
; %bb.74:
Ltmp259:
	mov	x0, x19
	bl	_objc_release
Ltmp260:
; %bb.75:
Lloh244:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh245:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh246:
	adrp	x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh247:
	ldr	x0, [x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh248:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d14, d0, d1
Lloh249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh250:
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
Lloh251:
	adrp	x3, l__unnamed_cfstring_.66@PAGE
Lloh252:
	add	x3, x3, l__unnamed_cfstring_.66@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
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
Lloh253:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh254:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
Lloh255:
	adrp	x3, l__unnamed_cfstring_.72@PAGE
Lloh256:
	add	x3, x3, l__unnamed_cfstring_.72@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp268:
; %bb.79:
	ldr	w8, [sp, #384]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Lloh257:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh258:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp269:
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp270:
; %bb.80:
Ltmp271:
	mov	x19, x0
Lloh259:
	adrp	x3, l__unnamed_cfstring_.75@PAGE
Lloh260:
	add	x3, x3, l__unnamed_cfstring_.75@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp272:
; %bb.81:
	ldr	w8, [sp, #376]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w20, ne
Ltmp273:
	mov	x0, x19
	bl	_objc_release
Ltmp274:
; %bb.82:
Lloh261:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh262:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp275:
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp276:
; %bb.83:
Ltmp277:
	mov	x19, x0
Lloh263:
	adrp	x3, l__unnamed_cfstring_.78@PAGE
Lloh264:
	add	x3, x3, l__unnamed_cfstring_.78@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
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
Lloh265:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh266:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	tbz	w20, #0, LBB9_87
; %bb.86:
	mov	w2, #1                          ; =0x1
	b	LBB9_89
LBB9_87:
Ltmp281:
Lloh267:
	adrp	x0, _gMachine@PAGE
Lloh268:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
Ltmp282:
; %bb.88:
	cmp	w0, #0
	cset	w2, ne
LBB9_89:
Ltmp283:
	mov	x0, x19
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp284:
; %bb.90:
Ltmp285:
	mov	x19, x0
Lloh269:
	adrp	x3, l__unnamed_cfstring_.81@PAGE
Lloh270:
	add	x3, x3, l__unnamed_cfstring_.81@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp286:
; %bb.91:
	ldr	w8, [sp, #360]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w20, ne
Ltmp287:
	mov	x0, x19
	bl	_objc_release
Ltmp288:
; %bb.92:
Lloh271:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh272:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp289:
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp290:
; %bb.93:
Ltmp291:
	mov	x19, x0
Lloh273:
	adrp	x3, l__unnamed_cfstring_.84@PAGE
Lloh274:
	add	x3, x3, l__unnamed_cfstring_.84@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp292:
; %bb.94:
Ltmp293:
	mov	x0, x19
	bl	_objc_release
Ltmp294:
; %bb.95:
Lloh275:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh276:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp295:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp296:
; %bb.96:
Ltmp297:
	mov	x19, x0
Lloh277:
	adrp	x3, l__unnamed_cfstring_.87@PAGE
Lloh278:
	add	x3, x3, l__unnamed_cfstring_.87@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp298:
; %bb.97:
Ltmp299:
	mov	x0, x19
	bl	_objc_release
Ltmp300:
; %bb.98:
Lloh279:
	adrp	x8, l__unnamed_cfstring_.90@PAGE
Lloh280:
	add	x8, x8, l__unnamed_cfstring_.90@PAGEOFF
	str	x8, [sp, #3144]
Lloh281:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh282:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp301:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp302:
; %bb.99:
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	str	x8, [sp, #3320]
Lloh283:
	adrp	x8, l__unnamed_cfstring_.93@PAGE
Lloh284:
	add	x8, x8, l__unnamed_cfstring_.93@PAGEOFF
	str	x8, [sp, #3152]
Lloh285:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh286:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #688]
Ltmp303:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp304:
; %bb.100:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #3328]
Lloh287:
	adrp	x8, l__unnamed_cfstring_.96@PAGE
Lloh288:
	add	x8, x8, l__unnamed_cfstring_.96@PAGEOFF
	str	x8, [sp, #3160]
Lloh289:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh290:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #692]
Ltmp305:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp306:
; %bb.101:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #3336]
Lloh291:
	adrp	x8, l__unnamed_cfstring_.99@PAGE
Lloh292:
	add	x8, x8, l__unnamed_cfstring_.99@PAGEOFF
	str	x8, [sp, #3168]
Lloh293:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh294:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #696]
Ltmp307:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp308:
; %bb.102:
Lloh295:
	adrp	x8, l__unnamed_cfstring_.102@PAGE
Lloh296:
	add	x8, x8, l__unnamed_cfstring_.102@PAGEOFF
	ldr	x9, [sp, #320]                  ; 8-byte Folded Reload
	str	x9, [sp, #3344]
	str	x8, [sp, #3176]
Lloh297:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh298:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #704]
Lloh299:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh300:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
Ltmp309:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp310:
; %bb.103:
Lloh301:
	adrp	x8, l__unnamed_cfstring_.107@PAGE
Lloh302:
	add	x8, x8, l__unnamed_cfstring_.107@PAGEOFF
	ldr	x9, [sp, #312]                  ; 8-byte Folded Reload
	str	x9, [sp, #3352]
	str	x8, [sp, #3184]
Lloh303:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh304:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #712]
Lloh305:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh306:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
Ltmp311:
	str	x1, [sp, #384]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp312:
; %bb.104:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #3360]
Lloh307:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh308:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #3192]
Lloh309:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh310:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #736]
Ltmp313:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp314:
; %bb.105:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #3368]
Lloh311:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh312:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #3200]
Lloh313:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh314:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #720]
Ltmp315:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp316:
; %bb.106:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #3376]
Lloh315:
	adrp	x8, l__unnamed_cfstring_.118@PAGE
Lloh316:
	add	x8, x8, l__unnamed_cfstring_.118@PAGEOFF
	str	x8, [sp, #3208]
Lloh317:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh318:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #728]
Ltmp317:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp318:
; %bb.107:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #3384]
Lloh319:
	adrp	x8, l__unnamed_cfstring_.121@PAGE
Lloh320:
	add	x8, x8, l__unnamed_cfstring_.121@PAGEOFF
	str	x8, [sp, #3216]
Lloh321:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh322:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh323:
	adrp	x8, _gPassThrough@PAGE
Lloh324:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Ltmp319:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp320:
; %bb.108:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #3392]
Lloh325:
	adrp	x8, l__unnamed_cfstring_.124@PAGE
Lloh326:
	add	x8, x8, l__unnamed_cfstring_.124@PAGEOFF
	str	x8, [sp, #3224]
Lloh327:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh328:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh329:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w2, [x8, _gRemotePassThroughOn@PAGEOFF]
Ltmp321:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp322:
; %bb.109:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #3400]
Lloh330:
	adrp	x8, l__unnamed_cfstring_.127@PAGE
Lloh331:
	add	x8, x8, l__unnamed_cfstring_.127@PAGEOFF
	str	x8, [sp, #3232]
Lloh332:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh333:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh334:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	ldrb	w2, [x8, _gRemotePassThroughVerified@PAGEOFF]
Ltmp323:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp324:
; %bb.110:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #3408]
Lloh335:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh336:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	str	x8, [sp, #3240]
Lloh337:
	adrp	x8, _gRemoteWinClass@PAGE
Lloh338:
	ldr	x9, [x8, _gRemoteWinClass@PAGEOFF]
	str	x9, [sp, #232]                  ; 8-byte Folded Spill
	cbz	x9, LBB9_112
; %bb.111:
Lloh339:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh340:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh341:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh342:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp325:
	str	x9, [sp]
Lloh343:
	adrp	x2, l__unnamed_cfstring_.134@PAGE
Lloh344:
	add	x2, x2, l__unnamed_cfstring_.134@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp326:
	b	LBB9_113
LBB9_112:
Lloh345:
	adrp	x0, l__unnamed_cfstring_.139@PAGE
Lloh346:
	add	x0, x0, l__unnamed_cfstring_.139@PAGEOFF
LBB9_113:
Lloh347:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh348:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
	str	x0, [sp, #3416]
	str	x8, [sp, #3248]
Lloh349:
	adrp	x8, _gRemoteViewClass@PAGE
Lloh350:
	ldr	x26, [x8, _gRemoteViewClass@PAGEOFF]
Lloh351:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh352:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cbz	x26, LBB9_115
; %bb.114:
Lloh353:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh354:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh355:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh356:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp327:
	str	x26, [sp]
Lloh357:
	adrp	x2, l__unnamed_cfstring_.134@PAGE
Lloh358:
	add	x2, x2, l__unnamed_cfstring_.134@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp328:
	b	LBB9_116
LBB9_115:
	mov	x0, x8
LBB9_116:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	str	x0, [sp, #3424]
Lloh359:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh360:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #3256]
Lloh361:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh362:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh363:
	adrp	x8, _gRemoteWinHitOrig@PAGE
Lloh364:
	ldr	x2, [x8, _gRemoteWinHitOrig@PAGEOFF]
Ltmp329:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp330:
; %bb.117:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	str	x8, [sp, #3432]
Lloh365:
	adrp	x8, l__unnamed_cfstring_.148@PAGE
Lloh366:
	add	x8, x8, l__unnamed_cfstring_.148@PAGEOFF
	str	x8, [sp, #3264]
Lloh367:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh368:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh369:
	adrp	x8, _gRemoteWinInsideOrig@PAGE
Lloh370:
	ldr	x2, [x8, _gRemoteWinInsideOrig@PAGEOFF]
Ltmp331:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp332:
; %bb.118:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #3440]
Lloh371:
	adrp	x8, l__unnamed_cfstring_.151@PAGE
Lloh372:
	add	x8, x8, l__unnamed_cfstring_.151@PAGEOFF
	str	x8, [sp, #3272]
Lloh373:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh374:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh375:
	adrp	x8, _gRemoteViewHitOrig@PAGE
Lloh376:
	ldr	x2, [x8, _gRemoteViewHitOrig@PAGEOFF]
Ltmp333:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp334:
; %bb.119:
	mov	x24, x0
	str	x0, [sp, #3448]
Lloh377:
	adrp	x8, l__unnamed_cfstring_.154@PAGE
Lloh378:
	add	x8, x8, l__unnamed_cfstring_.154@PAGEOFF
	str	x8, [sp, #3280]
Lloh379:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh380:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh381:
	adrp	x8, _gRemoteViewInsideOrig@PAGE
Lloh382:
	ldr	x2, [x8, _gRemoteViewInsideOrig@PAGEOFF]
Ltmp335:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp336:
; %bb.120:
	mov	x20, x0
	str	x0, [sp, #3456]
Lloh383:
	adrp	x8, l__unnamed_cfstring_.157@PAGE
Lloh384:
	add	x8, x8, l__unnamed_cfstring_.157@PAGEOFF
	str	x8, [sp, #3288]
Lloh385:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh386:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh387:
	adrp	x8, _gRemoteZeroImp@PAGE
Lloh388:
	ldr	x2, [x8, _gRemoteZeroImp@PAGEOFF]
Ltmp337:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp338:
; %bb.121:
	mov	x28, x0
	str	x0, [sp, #3464]
Lloh389:
	adrp	x8, l__unnamed_cfstring_.160@PAGE
Lloh390:
	add	x8, x8, l__unnamed_cfstring_.160@PAGEOFF
	str	x8, [sp, #3296]
Lloh391:
	adrp	x8, l__unnamed_cfstring_.163@PAGE
Lloh392:
	add	x8, x8, l__unnamed_cfstring_.163@PAGEOFF
	str	x8, [sp, #3112]
Lloh393:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh394:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh395:
	adrp	x8, _gRemoteWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gRemoteWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp339:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.122:
	mov	x22, x0
	str	x0, [sp, #3128]
Lloh396:
	adrp	x8, l__unnamed_cfstring_.166@PAGE
Lloh397:
	add	x8, x8, l__unnamed_cfstring_.166@PAGEOFF
	str	x8, [sp, #3120]
Lloh398:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh399:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh400:
	adrp	x8, _gRemoteViewHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gRemoteViewHasIgnoresHitTestIvar@PAGEOFF]
Ltmp341:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp342:
; %bb.123:
	mov	x21, x0
	str	x0, [sp, #3136]
Lloh401:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh402:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Lloh403:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh404:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Ltmp343:
	add	x2, sp, #3128
	add	x3, sp, #3112
	str	x1, [sp, #376]                  ; 8-byte Folded Spill
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp344:
; %bb.124:
	mov	x19, x0
	str	x0, [sp, #3472]
Lloh405:
	adrp	x8, l__unnamed_cfstring_.172@PAGE
Lloh406:
	add	x8, x8, l__unnamed_cfstring_.172@PAGEOFF
	str	x8, [sp, #3304]
Lloh407:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh408:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh409:
	adrp	x8, _gSimHiddenFallback@PAGE
	ldrb	w2, [x8, _gSimHiddenFallback@PAGEOFF]
Ltmp345:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp346:
; %bb.125:
	mov	x25, x0
Lloh410:
	adrp	x8, l__unnamed_cfstring_.175@PAGE
Lloh411:
	add	x8, x8, l__unnamed_cfstring_.175@PAGEOFF
	str	x8, [sp, #3312]
Lloh412:
	adrp	x8, _gRemotePassThroughError@PAGE
Lloh413:
	ldr	x8, [x8, _gRemotePassThroughError@PAGEOFF]
	cmp	x8, #0
Lloh414:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh415:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x8, x9, x8, eq
	str	x0, [sp, #3480]
	str	x8, [sp, #3488]
Lloh416:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh417:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp347:
	add	x2, sp, #3320
	add	x3, sp, #3144
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #22                         ; =0x16
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp348:
; %bb.126:
Ltmp349:
	mov	x23, x0
Lloh418:
	adrp	x3, l__unnamed_cfstring_.178@PAGE
Lloh419:
	add	x3, x3, l__unnamed_cfstring_.178@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp350:
; %bb.127:
	cmp	x26, #0
	cset	w26, eq
Ltmp351:
	mov	x0, x23
	bl	_objc_release
Ltmp352:
; %bb.128:
Ltmp353:
	mov	x0, x25
	bl	_objc_release
Ltmp354:
; %bb.129:
Ltmp355:
	mov	x0, x19
	bl	_objc_release
Ltmp356:
; %bb.130:
Ltmp357:
	mov	x0, x21
	bl	_objc_release
Ltmp358:
; %bb.131:
Ltmp359:
	mov	x0, x22
	bl	_objc_release
Ltmp360:
; %bb.132:
Ltmp361:
	mov	x0, x28
	bl	_objc_release
Ltmp362:
; %bb.133:
Ltmp363:
	mov	x0, x20
	bl	_objc_release
Ltmp364:
; %bb.134:
Ltmp365:
	mov	x0, x24
	bl	_objc_release
Ltmp366:
; %bb.135:
Ltmp367:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp368:
; %bb.136:
Ltmp369:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp370:
; %bb.137:
	tbnz	w26, #0, LBB9_139
; %bb.138:
Ltmp371:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp372:
LBB9_139:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	cbz	x8, LBB9_141
; %bb.140:
Ltmp373:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp374:
LBB9_141:
Ltmp375:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp376:
; %bb.142:
Ltmp377:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp378:
; %bb.143:
Ltmp379:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp380:
; %bb.144:
Ltmp381:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp382:
; %bb.145:
Ltmp383:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp384:
; %bb.146:
Ltmp385:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp386:
; %bb.147:
Ltmp387:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp388:
; %bb.148:
Ltmp389:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp390:
; %bb.149:
Ltmp391:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp392:
; %bb.150:
Ltmp393:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp394:
; %bb.151:
Ltmp395:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp396:
; %bb.152:
Ltmp397:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp398:
; %bb.153:
Lloh420:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh421:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	adrp	x20, _gMachine@PAGE
	ldr	w0, [x20, _gMachine@PAGEOFF]
Ltmp399:
	bl	_tsp_state_name
Ltmp400:
; %bb.154:
	mov	x2, x0
Lloh422:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh423:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
Ltmp401:
	mov	x0, x19
	str	x1, [sp, #360]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp402:
; %bb.155:
Ltmp403:
	mov	x19, x0
Lloh424:
	adrp	x3, l__unnamed_cfstring_.183@PAGE
Lloh425:
	add	x3, x3, l__unnamed_cfstring_.183@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp404:
; %bb.156:
Ltmp405:
	mov	x0, x19
	bl	_objc_release
Ltmp406:
; %bb.157:
Lloh426:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh427:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [x20, _gMachine@PAGEOFF]
Ltmp407:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp408:
; %bb.158:
Ltmp409:
	mov	x19, x0
Lloh428:
	adrp	x3, l__unnamed_cfstring_.186@PAGE
Lloh429:
	add	x3, x3, l__unnamed_cfstring_.186@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp410:
; %bb.159:
Ltmp411:
	mov	x0, x19
	bl	_objc_release
Ltmp412:
; %bb.160:
Lloh430:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh431:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh432:
	adrp	x8, _gSessionActive@PAGE
	ldrb	w2, [x8, _gSessionActive@PAGEOFF]
Ltmp413:
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp414:
; %bb.161:
Ltmp415:
	mov	x19, x0
Lloh433:
	adrp	x3, l__unnamed_cfstring_.189@PAGE
Lloh434:
	add	x3, x3, l__unnamed_cfstring_.189@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp416:
; %bb.162:
Ltmp417:
	mov	x0, x19
	bl	_objc_release
Ltmp418:
; %bb.163:
Lloh435:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh436:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x20, _gFastTimer@PAGE
	ldr	x8, [x20, _gFastTimer@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp419:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp420:
; %bb.164:
Ltmp421:
	mov	x19, x0
Lloh437:
	adrp	x3, l__unnamed_cfstring_.192@PAGE
Lloh438:
	add	x3, x3, l__unnamed_cfstring_.192@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp422:
; %bb.165:
Ltmp423:
	mov	x0, x19
	bl	_objc_release
Ltmp424:
; %bb.166:
Lloh439:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh440:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x8, [x20, _gFastTimer@PAGEOFF]
Lloh441:
	adrp	x9, _gIdleTimer@PAGE
Lloh442:
	ldr	x9, [x9, _gIdleTimer@PAGEOFF]
	cmp	x9, #0
Lloh443:
	adrp	x9, lCPI9_1@PAGE
Lloh444:
	ldr	d0, [x9, lCPI9_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d0, d1, d0, eq
	cmp	x8, #0
	fmov	d1, #2.00000000
	fcsel	d0, d0, d1, eq
Ltmp425:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp426:
; %bb.167:
Ltmp427:
	mov	x19, x0
Lloh445:
	adrp	x3, l__unnamed_cfstring_.195@PAGE
Lloh446:
	add	x3, x3, l__unnamed_cfstring_.195@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp428:
; %bb.168:
Ltmp429:
	mov	x0, x19
	bl	_objc_release
Ltmp430:
; %bb.169:
Lloh447:
	adrp	x22, l__unnamed_cfstring_.198@PAGE
Lloh448:
	add	x22, x22, l__unnamed_cfstring_.198@PAGEOFF
	str	x22, [sp, #3080]
Lloh449:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh450:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x24, _gButtonUx@PAGE
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
Ltmp431:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp432:
; %bb.170:
	mov	x19, x0
	str	x0, [sp, #3096]
Lloh451:
	adrp	x23, l__unnamed_cfstring_.201@PAGE
Lloh452:
	add	x23, x23, l__unnamed_cfstring_.201@PAGEOFF
	str	x23, [sp, #3088]
Lloh453:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh454:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x25, _gButtonUy@PAGE
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
Ltmp433:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp434:
; %bb.171:
	mov	x20, x0
	str	x0, [sp, #3104]
Lloh455:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh456:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp435:
	add	x2, sp, #3096
	add	x3, sp, #3080
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp436:
; %bb.172:
Ltmp437:
	mov	x21, x0
Lloh457:
	adrp	x3, l__unnamed_cfstring_.204@PAGE
Lloh458:
	add	x3, x3, l__unnamed_cfstring_.204@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
Ltmp438:
; %bb.173:
Ltmp439:
	mov	x0, x21
	bl	_objc_release
Ltmp440:
; %bb.174:
Ltmp441:
	mov	x0, x20
	bl	_objc_release
Ltmp442:
; %bb.175:
Ltmp443:
	mov	x0, x19
	bl	_objc_release
Ltmp444:
; %bb.176:
	str	x22, [sp, #3048]
Lloh459:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh460:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh461:
	adrp	x8, _gButtonNatX@PAGE
Lloh462:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp445:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp446:
; %bb.177:
	mov	x19, x0
	str	x0, [sp, #3064]
	str	x23, [sp, #3056]
Lloh463:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh464:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh465:
	adrp	x8, _gButtonNatY@PAGE
Lloh466:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp447:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp448:
; %bb.178:
	mov	x20, x0
	str	x0, [sp, #3072]
Lloh467:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh468:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp449:
	add	x2, sp, #3064
	add	x3, sp, #3048
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp450:
; %bb.179:
Ltmp451:
	mov	x21, x0
Lloh469:
	adrp	x3, l__unnamed_cfstring_.207@PAGE
Lloh470:
	add	x3, x3, l__unnamed_cfstring_.207@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
Ltmp452:
; %bb.180:
Ltmp454:
	mov	x0, x21
	bl	_objc_release
Ltmp455:
; %bb.181:
Ltmp456:
	mov	x0, x20
	bl	_objc_release
Ltmp457:
; %bb.182:
Ltmp458:
	mov	x0, x19
	bl	_objc_release
Ltmp459:
; %bb.183:
Lloh471:
	adrp	x8, _gCfg@PAGE
Lloh472:
	ldr	d15, [x8, _gCfg@PAGEOFF]
Lloh473:
	adrp	x8, l__unnamed_cfstring_.210@PAGE
Lloh474:
	add	x8, x8, l__unnamed_cfstring_.210@PAGEOFF
	str	x8, [sp, #2760]
	str	x22, [sp, #2728]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
Ltmp460:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp461:
; %bb.184:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #2744]
	str	x23, [sp, #2736]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
Ltmp462:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp463:
; %bb.185:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #2752]
Lloh475:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh476:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp464:
	add	x2, sp, #2744
	add	x3, sp, #2728
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp465:
; %bb.186:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #2904]
Lloh477:
	adrp	x8, l__unnamed_cfstring_.213@PAGE
Lloh478:
	add	x8, x8, l__unnamed_cfstring_.213@PAGEOFF
	str	x8, [sp, #2768]
	str	x22, [sp, #2696]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh479:
	adrp	x8, _gButtonNatX@PAGE
Lloh480:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp466:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp467:
; %bb.187:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #2712]
	str	x23, [sp, #2704]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh481:
	adrp	x8, _gButtonNatY@PAGE
Lloh482:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp468:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp469:
; %bb.188:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #2720]
Lloh483:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh484:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp470:
	add	x2, sp, #2712
	add	x3, sp, #2696
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp471:
; %bb.189:
	fmov	d0, #0.50000000
	fmul	d15, d15, d0
Lloh485:
	adrp	x8, l__unnamed_cfstring_.216@PAGE
Lloh486:
	add	x8, x8, l__unnamed_cfstring_.216@PAGEOFF
	ldr	x9, [sp, #296]                  ; 8-byte Folded Reload
	str	x9, [sp, #2912]
	str	x8, [sp, #2776]
	str	x22, [sp, #2632]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x24, _gButtonUx@PAGEOFF]
	fsub	d0, d0, d15
Ltmp472:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp473:
; %bb.190:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #2664]
	str	x23, [sp, #2640]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x25, _gButtonUy@PAGEOFF]
	fsub	d0, d0, d15
Ltmp474:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp475:
; %bb.191:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #2672]
Lloh487:
	adrp	x8, l__unnamed_cfstring_.219@PAGE
Lloh488:
	add	x8, x8, l__unnamed_cfstring_.219@PAGEOFF
	str	x8, [sp, #2648]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh489:
	adrp	x8, _gCfg@PAGE
Lloh490:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp476:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp477:
; %bb.192:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #2680]
Lloh491:
	adrp	x8, l__unnamed_cfstring_.222@PAGE
Lloh492:
	add	x8, x8, l__unnamed_cfstring_.222@PAGEOFF
	str	x8, [sp, #2656]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh493:
	adrp	x8, _gCfg@PAGE
Lloh494:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp478:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp479:
; %bb.193:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #2688]
Lloh495:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh496:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp480:
	add	x2, sp, #2664
	add	x3, sp, #2632
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp481:
; %bb.194:
Lloh497:
	adrp	x8, l__unnamed_cfstring_.225@PAGE
Lloh498:
	add	x8, x8, l__unnamed_cfstring_.225@PAGEOFF
	ldr	x9, [sp, #256]                  ; 8-byte Folded Reload
	str	x9, [sp, #2920]
	str	x8, [sp, #2784]
	str	x22, [sp, #2568]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh499:
	adrp	x8, _gButtonNatX@PAGE
Lloh500:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
	fsub	d0, d0, d15
Ltmp482:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp483:
; %bb.195:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	str	x8, [sp, #2600]
	str	x23, [sp, #2576]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh501:
	adrp	x8, _gButtonNatY@PAGE
Lloh502:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
	fsub	d0, d0, d15
Ltmp484:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp485:
; %bb.196:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #2608]
Lloh503:
	adrp	x8, l__unnamed_cfstring_.219@PAGE
Lloh504:
	add	x8, x8, l__unnamed_cfstring_.219@PAGEOFF
	str	x8, [sp, #2584]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh505:
	adrp	x8, _gCfg@PAGE
Lloh506:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp486:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp487:
; %bb.197:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	str	x8, [sp, #2616]
Lloh507:
	adrp	x8, l__unnamed_cfstring_.222@PAGE
Lloh508:
	add	x8, x8, l__unnamed_cfstring_.222@PAGEOFF
	str	x8, [sp, #2592]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh509:
	adrp	x8, _gCfg@PAGE
Lloh510:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp488:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp489:
; %bb.198:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	str	x8, [sp, #2624]
Lloh511:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh512:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp490:
	add	x2, sp, #2600
	add	x3, sp, #2568
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp491:
; %bb.199:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp, #2928]
Lloh513:
	adrp	x8, l__unnamed_cfstring_.228@PAGE
Lloh514:
	add	x8, x8, l__unnamed_cfstring_.228@PAGEOFF
	str	x8, [sp, #2792]
	str	x22, [sp, #2536]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #664]
Ltmp492:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp493:
; %bb.200:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	str	x8, [sp, #2552]
	str	x23, [sp, #2544]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #656]
Ltmp494:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp495:
; %bb.201:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	str	x8, [sp, #2560]
Lloh515:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh516:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp496:
	add	x2, sp, #2552
	add	x3, sp, #2536
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp497:
; %bb.202:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	str	x8, [sp, #2936]
Lloh517:
	adrp	x8, l__unnamed_cfstring_.231@PAGE
Lloh518:
	add	x8, x8, l__unnamed_cfstring_.231@PAGEOFF
	str	x8, [sp, #2800]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh519:
	adrp	x8, _gCfg@PAGE
Lloh520:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp498:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp499:
; %bb.203:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	str	x8, [sp, #2944]
Lloh521:
	adrp	x8, l__unnamed_cfstring_.234@PAGE
Lloh522:
	add	x8, x8, l__unnamed_cfstring_.234@PAGEOFF
	str	x8, [sp, #2808]
Lloh523:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh524:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh525:
	adrp	x8, _gCfg@PAGE+80
Lloh526:
	ldr	w0, [x8, _gCfg@PAGEOFF+80]
Ltmp500:
	bl	_tsp_shape_name
Ltmp501:
; %bb.204:
Ltmp502:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp503:
; %bb.205:
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	str	x8, [sp, #2952]
Lloh527:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh528:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	str	x8, [sp, #2816]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh529:
	adrp	x8, _gCfg@PAGE+8
Lloh530:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
Ltmp504:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp505:
; %bb.206:
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	str	x8, [sp, #2960]
Lloh531:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh532:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #2824]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh533:
	adrp	x8, _gCfg@PAGE
Lloh534:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	w0, [x8, #80]
	ldr	d0, [x8]
Ltmp506:
	bl	_tsp_corner_radius
Ltmp507:
; %bb.207:
Ltmp508:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp509:
; %bb.208:
Lloh535:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh536:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
Lloh537:
	adrp	x9, l__unnamed_cfstring_.246@PAGE
Lloh538:
	add	x9, x9, l__unnamed_cfstring_.246@PAGEOFF
	ldr	x10, [sp, #160]                 ; 8-byte Folded Reload
	str	x10, [sp, #2968]
	str	x9, [sp, #2976]
Lloh539:
	adrp	x9, l__unnamed_cfstring_.249@PAGE
Lloh540:
	add	x9, x9, l__unnamed_cfstring_.249@PAGEOFF
Lloh541:
	adrp	x10, l__unnamed_cfstring_.252@PAGE
Lloh542:
	add	x10, x10, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #2832]
	str	x9, [sp, #2840]
	str	x10, [sp, #2984]
Lloh543:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh544:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
	str	x8, [sp, #2848]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp510:
	mov	x1, x27
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp511:
; %bb.209:
Lloh545:
	adrp	x8, l__unnamed_cfstring_.258@PAGE
Lloh546:
	add	x8, x8, l__unnamed_cfstring_.258@PAGEOFF
Lloh547:
	adrp	x9, l__unnamed_cfstring_.264@PAGE
Lloh548:
	add	x9, x9, l__unnamed_cfstring_.264@PAGEOFF
Lloh549:
	adrp	x10, l__unnamed_cfstring_.261@PAGE
Lloh550:
	add	x10, x10, l__unnamed_cfstring_.261@PAGEOFF
	ldr	w11, [sp, #144]                 ; 4-byte Folded Reload
	cmp	w11, #1
	csel	x9, x10, x9, eq
	ldr	x10, [sp, #152]                 ; 8-byte Folded Reload
	str	x10, [sp, #2992]
	str	x9, [sp, #3000]
Lloh551:
	adrp	x9, l__unnamed_cfstring_.267@PAGE
Lloh552:
	add	x9, x9, l__unnamed_cfstring_.267@PAGEOFF
	str	x8, [sp, #2856]
	str	x9, [sp, #2864]
	str	x22, [sp, #2472]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp512:
	mov	x1, x27
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp513:
; %bb.210:
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	str	x8, [sp, #2504]
	str	x23, [sp, #2480]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp514:
	mov	x1, x27
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp515:
; %bb.211:
	mov	x26, x0
	str	x0, [sp, #2512]
Lloh553:
	adrp	x8, l__unnamed_cfstring_.219@PAGE
Lloh554:
	add	x8, x8, l__unnamed_cfstring_.219@PAGEOFF
	str	x8, [sp, #2488]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp516:
	mov	x1, x27
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp517:
; %bb.212:
	mov	x24, x0
	str	x0, [sp, #2520]
Lloh555:
	adrp	x8, l__unnamed_cfstring_.222@PAGE
Lloh556:
	add	x8, x8, l__unnamed_cfstring_.222@PAGEOFF
	str	x8, [sp, #2496]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp518:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp519:
; %bb.213:
	mov	x19, x0
	str	x0, [sp, #2528]
Lloh557:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh558:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp520:
	add	x2, sp, #2504
	add	x3, sp, #2472
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp521:
; %bb.214:
	mov	x22, x0
	str	x0, [sp, #3008]
Lloh559:
	adrp	x8, l__unnamed_cfstring_.270@PAGE
Lloh560:
	add	x8, x8, l__unnamed_cfstring_.270@PAGEOFF
	str	x8, [sp, #2872]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w8, [sp, #136]                  ; 4-byte Folded Reload
	cmp	w8, #0
	cset	w2, ne
Ltmp522:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp523:
; %bb.215:
	mov	x21, x0
	str	x0, [sp, #3016]
Lloh561:
	adrp	x8, l__unnamed_cfstring_.273@PAGE
Lloh562:
	add	x8, x8, l__unnamed_cfstring_.273@PAGEOFF
	str	x8, [sp, #2880]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh563:
	adrp	x8, _gNatW@PAGE
Lloh564:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Ltmp524:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp525:
; %bb.216:
	mov	x28, x0
	str	x0, [sp, #3024]
Lloh565:
	adrp	x8, l__unnamed_cfstring_.276@PAGE
Lloh566:
	add	x8, x8, l__unnamed_cfstring_.276@PAGEOFF
	str	x8, [sp, #2888]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh567:
	adrp	x8, _gNatH@PAGE
Lloh568:
	ldr	d0, [x8, _gNatH@PAGEOFF]
Ltmp526:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp527:
; %bb.217:
	mov	x25, x0
Lloh569:
	adrp	x8, l__unnamed_cfstring_.279@PAGE
Lloh570:
	add	x8, x8, l__unnamed_cfstring_.279@PAGEOFF
	str	x0, [sp, #3032]
	str	x8, [sp, #2896]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh571:
	adrp	x8, _gButtonWin@PAGE
Lloh572:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
Ltmp528:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp529:
; %bb.218:
	mov	x23, x0
	str	x0, [sp, #3040]
Lloh573:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh574:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp530:
	add	x2, sp, #2904
	add	x3, sp, #2760
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #18                         ; =0x12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp531:
; %bb.219:
Ltmp532:
	mov	x20, x0
Lloh575:
	adrp	x3, l__unnamed_cfstring_.282@PAGE
Lloh576:
	add	x3, x3, l__unnamed_cfstring_.282@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp533:
; %bb.220:
Ltmp535:
	mov	x0, x20
	bl	_objc_release
Ltmp536:
; %bb.221:
Ltmp537:
	mov	x0, x23
	bl	_objc_release
Ltmp538:
; %bb.222:
Ltmp539:
	mov	x0, x25
	bl	_objc_release
Ltmp540:
; %bb.223:
Ltmp541:
	mov	x0, x28
	bl	_objc_release
Ltmp542:
; %bb.224:
Ltmp543:
	mov	x0, x21
	bl	_objc_release
Ltmp544:
; %bb.225:
Ltmp545:
	mov	x0, x22
	bl	_objc_release
Ltmp546:
; %bb.226:
Ltmp547:
	mov	x0, x19
	bl	_objc_release
Ltmp548:
; %bb.227:
Ltmp549:
	mov	x0, x24
	bl	_objc_release
Ltmp550:
; %bb.228:
Ltmp551:
	mov	x0, x26
	bl	_objc_release
Ltmp552:
; %bb.229:
Ltmp553:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp554:
; %bb.230:
Ltmp555:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp556:
; %bb.231:
Ltmp557:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp558:
; %bb.232:
Ltmp559:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp560:
; %bb.233:
Ltmp561:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp562:
; %bb.234:
Ltmp563:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp564:
; %bb.235:
Ltmp565:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp566:
; %bb.236:
Ltmp567:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp568:
; %bb.237:
Ltmp569:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp570:
; %bb.238:
Ltmp571:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp572:
; %bb.239:
Ltmp573:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp574:
; %bb.240:
Ltmp575:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp576:
; %bb.241:
Ltmp577:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp578:
; %bb.242:
Ltmp579:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp580:
; %bb.243:
Ltmp581:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp582:
; %bb.244:
Ltmp583:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp584:
; %bb.245:
Ltmp585:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp586:
; %bb.246:
Ltmp587:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp588:
; %bb.247:
Ltmp589:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp590:
; %bb.248:
Ltmp591:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp592:
; %bb.249:
Ltmp593:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp594:
; %bb.250:
Ltmp595:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp596:
; %bb.251:
Ltmp597:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp598:
; %bb.252:
Ltmp599:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp600:
; %bb.253:
Ltmp601:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp602:
; %bb.254:
Lloh577:
	adrp	x9, _gCfg@PAGE
Lloh578:
	add	x9, x9, _gCfg@PAGEOFF
	ldr	d10, [x9]
Lloh579:
	adrp	x8, l__unnamed_cfstring_.234@PAGE
Lloh580:
	add	x8, x8, l__unnamed_cfstring_.234@PAGEOFF
	str	x8, [sp, #2312]
Lloh581:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh582:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	w0, [x9, #80]
Ltmp603:
	bl	_tsp_shape_name
Ltmp604:
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
; %bb.255:
Ltmp605:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp606:
; %bb.256:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #2392]
Lloh583:
	adrp	x8, l__unnamed_cfstring_.231@PAGE
Lloh584:
	add	x8, x8, l__unnamed_cfstring_.231@PAGEOFF
	str	x8, [sp, #2320]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh585:
	adrp	x8, _gCfg@PAGE
Lloh586:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp607:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp608:
; %bb.257:
	mov	x20, x0
	str	x0, [sp, #2400]
Lloh587:
	adrp	x8, l__unnamed_cfstring_.219@PAGE
Lloh588:
	add	x8, x8, l__unnamed_cfstring_.219@PAGEOFF
	str	x8, [sp, #2328]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh589:
	adrp	x8, _gCfg@PAGE
Lloh590:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp609:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp610:
; %bb.258:
	mov	x23, x0
	str	x0, [sp, #2408]
Lloh591:
	adrp	x8, l__unnamed_cfstring_.222@PAGE
Lloh592:
	add	x8, x8, l__unnamed_cfstring_.222@PAGEOFF
	str	x8, [sp, #2336]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh593:
	adrp	x8, _gCfg@PAGE
Lloh594:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp611:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp612:
; %bb.259:
	mov	x24, x0
Lloh595:
	adrp	x8, l__unnamed_cfstring_.285@PAGE
Lloh596:
	add	x8, x8, l__unnamed_cfstring_.285@PAGEOFF
	str	x0, [sp, #2416]
	str	x8, [sp, #2344]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh597:
	adrp	x8, _gCfg@PAGE
Lloh598:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	d11, #0.50000000
	fmul	d0, d0, d11
Ltmp613:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp614:
; %bb.260:
	mov	x25, x0
Lloh599:
	adrp	x8, lCPI9_2@PAGE
Lloh600:
	ldr	d0, [x8, lCPI9_2@PAGEOFF]
	fmul	d0, d10, d0
	fmov	d1, #1.50000000
	fminnm	d10, d0, d1
Lloh601:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh602:
	add	x8, x8, l__unnamed_cfstring_.288@PAGEOFF
	str	x0, [sp, #2424]
	str	x8, [sp, #2352]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh603:
	adrp	x8, _gCfg@PAGE
Lloh604:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmul	d0, d0, d11
	fsub	d0, d0, d10
Ltmp615:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp616:
; %bb.261:
	mov	x22, x0
	str	x0, [sp, #2432]
Lloh605:
	adrp	x8, l__unnamed_cfstring_.291@PAGE
Lloh606:
	add	x8, x8, l__unnamed_cfstring_.291@PAGEOFF
	str	x8, [sp, #2360]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh607:
	adrp	x8, _gCfg@PAGE
Lloh608:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
	fsub	d0, d0, d10
Ltmp617:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp618:
; %bb.262:
	mov	x21, x0
	str	x0, [sp, #2440]
Lloh609:
	adrp	x8, l__unnamed_cfstring_.294@PAGE
Lloh610:
	add	x8, x8, l__unnamed_cfstring_.294@PAGEOFF
	str	x8, [sp, #2368]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp619:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp620:
; %bb.263:
	mov	x26, x0
	str	x0, [sp, #2448]
Lloh611:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh612:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #2376]
	ldr	x19, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh613:
	adrp	x8, _gCfg@PAGE
Lloh614:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	w0, [x8, #80]
	ldr	d0, [x8]
Ltmp621:
	bl	_tsp_corner_radius
Ltmp622:
; %bb.264:
Ltmp623:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp624:
; %bb.265:
	mov	x28, x0
Lloh615:
	adrp	x8, l__unnamed_cfstring_.297@PAGE
Lloh616:
	add	x8, x8, l__unnamed_cfstring_.297@PAGEOFF
	str	x8, [sp, #2384]
Lloh617:
	adrp	x8, l__unnamed_cfstring_.306@PAGE
Lloh618:
	add	x8, x8, l__unnamed_cfstring_.306@PAGEOFF
Lloh619:
	adrp	x9, _gCfg@PAGE+80
Lloh620:
	ldr	w9, [x9, _gCfg@PAGEOFF+80]
Lloh621:
	adrp	x10, l__unnamed_cfstring_.303@PAGE
Lloh622:
	add	x10, x10, l__unnamed_cfstring_.303@PAGEOFF
	cmp	w9, #1
Lloh623:
	adrp	x11, l__unnamed_cfstring_.300@PAGE
Lloh624:
	add	x11, x11, l__unnamed_cfstring_.300@PAGEOFF
	csel	x8, x10, x8, eq
	cmp	w9, #0
	csel	x8, x11, x8, eq
	str	x0, [sp, #2456]
	str	x8, [sp, #2464]
Lloh625:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh626:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp625:
	add	x2, sp, #2392
	add	x3, sp, #2312
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #10                         ; =0xa
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp626:
; %bb.266:
Ltmp627:
	mov	x19, x0
Lloh627:
	adrp	x3, l__unnamed_cfstring_.309@PAGE
Lloh628:
	add	x3, x3, l__unnamed_cfstring_.309@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp628:
; %bb.267:
Ltmp629:
	mov	x0, x19
	bl	_objc_release
Ltmp630:
; %bb.268:
Ltmp631:
	mov	x0, x28
	bl	_objc_release
Ltmp632:
; %bb.269:
Ltmp633:
	mov	x0, x26
	bl	_objc_release
Ltmp634:
; %bb.270:
Ltmp635:
	mov	x0, x21
	bl	_objc_release
Ltmp636:
; %bb.271:
Ltmp637:
	mov	x0, x22
	bl	_objc_release
Ltmp638:
; %bb.272:
Ltmp639:
	mov	x0, x25
	bl	_objc_release
Ltmp640:
; %bb.273:
Ltmp641:
	mov	x0, x24
	bl	_objc_release
Ltmp642:
; %bb.274:
Ltmp643:
	mov	x0, x23
	bl	_objc_release
Ltmp644:
; %bb.275:
Ltmp645:
	mov	x0, x20
	bl	_objc_release
Ltmp646:
; %bb.276:
Ltmp647:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp648:
; %bb.277:
Lloh629:
	adrp	x8, l__unnamed_cfstring_.58@PAGE
Lloh630:
	add	x8, x8, l__unnamed_cfstring_.58@PAGEOFF
	str	x8, [sp, #1928]
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w2, [x8, _gEnabledPref@PAGEOFF]
Ltmp649:
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp650:
; %bb.278:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #2120]
Lloh631:
	adrp	x8, l__unnamed_cfstring_.312@PAGE
Lloh632:
	add	x8, x8, l__unnamed_cfstring_.312@PAGEOFF
	str	x8, [sp, #1936]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh633:
	adrp	x8, _gButtonNatX@PAGE
Lloh634:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Ltmp651:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp652:
; %bb.279:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #2128]
Lloh635:
	adrp	x8, l__unnamed_cfstring_.315@PAGE
Lloh636:
	add	x8, x8, l__unnamed_cfstring_.315@PAGEOFF
	str	x8, [sp, #1944]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh637:
	adrp	x8, _gButtonNatY@PAGE
Lloh638:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp653:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp654:
; %bb.280:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #2136]
Lloh639:
	adrp	x8, l__unnamed_cfstring_.318@PAGE
Lloh640:
	add	x8, x8, l__unnamed_cfstring_.318@PAGEOFF
	str	x8, [sp, #1952]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x8, _gHasSavedPos@PAGE
	ldrb	w2, [x8, _gHasSavedPos@PAGEOFF]
Ltmp655:
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp656:
; %bb.281:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #2144]
Lloh641:
	adrp	x8, l__unnamed_cfstring_.321@PAGE
Lloh642:
	add	x8, x8, l__unnamed_cfstring_.321@PAGEOFF
	str	x8, [sp, #1960]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh643:
	adrp	x8, _gCfg@PAGE
Lloh644:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Ltmp657:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp658:
; %bb.282:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #2152]
Lloh645:
	adrp	x8, l__unnamed_cfstring_.234@PAGE
Lloh646:
	add	x8, x8, l__unnamed_cfstring_.234@PAGEOFF
	str	x8, [sp, #1968]
Lloh647:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh648:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh649:
	adrp	x8, _gCfg@PAGE+80
Lloh650:
	ldr	w0, [x8, _gCfg@PAGEOFF+80]
Ltmp659:
	bl	_tsp_shape_name
Ltmp660:
; %bb.283:
Ltmp661:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp662:
; %bb.284:
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	str	x8, [sp, #2160]
Lloh651:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh652:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	str	x8, [sp, #1976]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh653:
	adrp	x8, _gCfg@PAGE+8
Lloh654:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
Ltmp663:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp664:
; %bb.285:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #2168]
Lloh655:
	adrp	x8, l__unnamed_cfstring_.324@PAGE
Lloh656:
	add	x8, x8, l__unnamed_cfstring_.324@PAGEOFF
	str	x8, [sp, #1984]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh657:
	adrp	x8, _gCfg@PAGE+16
Lloh658:
	ldr	d0, [x8, _gCfg@PAGEOFF+16]
Ltmp665:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp666:
; %bb.286:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #2176]
Lloh659:
	adrp	x8, l__unnamed_cfstring_.327@PAGE
Lloh660:
	add	x8, x8, l__unnamed_cfstring_.327@PAGEOFF
	str	x8, [sp, #1992]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh661:
	adrp	x8, _gCfg@PAGE+24
Lloh662:
	ldr	d0, [x8, _gCfg@PAGEOFF+24]
Ltmp667:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp668:
; %bb.287:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #2184]
Lloh663:
	adrp	x8, l__unnamed_cfstring_.330@PAGE
Lloh664:
	add	x8, x8, l__unnamed_cfstring_.330@PAGEOFF
	str	x8, [sp, #2000]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh665:
	adrp	x8, _gCfg@PAGE+32
Lloh666:
	ldr	d0, [x8, _gCfg@PAGEOFF+32]
Ltmp669:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp670:
; %bb.288:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #2192]
Lloh667:
	adrp	x8, l__unnamed_cfstring_.333@PAGE
Lloh668:
	add	x8, x8, l__unnamed_cfstring_.333@PAGEOFF
	str	x8, [sp, #2008]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	adrp	x19, _gCfg@PAGE+40
	ldr	d0, [x19, _gCfg@PAGEOFF+40]
Ltmp671:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp672:
; %bb.289:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #2200]
Lloh669:
	adrp	x8, l__unnamed_cfstring_.336@PAGE
Lloh670:
	add	x8, x8, l__unnamed_cfstring_.336@PAGEOFF
	str	x8, [sp, #2016]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x19, _gCfg@PAGEOFF+40]
Ltmp673:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp674:
; %bb.290:
	mov	x23, x0
	str	x0, [sp, #2208]
Lloh671:
	adrp	x8, l__unnamed_cfstring_.339@PAGE
Lloh672:
	add	x8, x8, l__unnamed_cfstring_.339@PAGEOFF
	str	x8, [sp, #2024]
	ldr	x19, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp675:
Lloh673:
	adrp	x0, _gCfg@PAGE
Lloh674:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_rate_lower_hz
Ltmp676:
; %bb.291:
Ltmp677:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp678:
; %bb.292:
	mov	x19, x0
	str	x0, [sp, #2216]
Lloh675:
	adrp	x8, l__unnamed_cfstring_.342@PAGE
Lloh676:
	add	x8, x8, l__unnamed_cfstring_.342@PAGEOFF
	str	x8, [sp, #2032]
	ldr	x20, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp679:
Lloh677:
	adrp	x0, _gCfg@PAGE
Lloh678:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_rate_upper_hz
Ltmp680:
; %bb.293:
Ltmp681:
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp682:
; %bb.294:
	mov	x24, x0
	str	x0, [sp, #2224]
Lloh679:
	adrp	x8, l__unnamed_cfstring_.345@PAGE
Lloh680:
	add	x8, x8, l__unnamed_cfstring_.345@PAGEOFF
	str	x8, [sp, #2040]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh681:
	adrp	x8, _gCfg@PAGE+48
Lloh682:
	ldr	d0, [x8, _gCfg@PAGEOFF+48]
Ltmp683:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp684:
; %bb.295:
	mov	x20, x0
	str	x0, [sp, #2232]
Lloh683:
	adrp	x8, l__unnamed_cfstring_.348@PAGE
Lloh684:
	add	x8, x8, l__unnamed_cfstring_.348@PAGEOFF
	str	x8, [sp, #2048]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh685:
	adrp	x8, _gCfg@PAGE+56
Lloh686:
	ldr	d0, [x8, _gCfg@PAGEOFF+56]
Ltmp685:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp686:
; %bb.296:
	mov	x22, x0
	str	x0, [sp, #2240]
Lloh687:
	adrp	x8, l__unnamed_cfstring_.351@PAGE
Lloh688:
	add	x8, x8, l__unnamed_cfstring_.351@PAGEOFF
	str	x8, [sp, #2056]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh689:
	adrp	x8, _gCfg@PAGE+64
Lloh690:
	ldr	d0, [x8, _gCfg@PAGEOFF+64]
Ltmp687:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp688:
; %bb.297:
	mov	x21, x0
	str	x0, [sp, #2248]
Lloh691:
	adrp	x8, l__unnamed_cfstring_.354@PAGE
Lloh692:
	add	x8, x8, l__unnamed_cfstring_.354@PAGEOFF
	str	x8, [sp, #2064]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh693:
	adrp	x8, _gCfg@PAGE+72
Lloh694:
	ldr	d0, [x8, _gCfg@PAGEOFF+72]
Ltmp689:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp690:
; %bb.298:
	mov	x25, x0
	str	x0, [sp, #2256]
Lloh695:
	adrp	x8, l__unnamed_cfstring_.357@PAGE
Lloh696:
	add	x8, x8, l__unnamed_cfstring_.357@PAGEOFF
	str	x8, [sp, #2072]
	ldr	x26, [x26, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp691:
Lloh697:
	adrp	x0, _gCfg@PAGE
Lloh698:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_effective_max_hold_ms
Ltmp692:
; %bb.299:
Ltmp693:
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp694:
; %bb.300:
	mov	x26, x0
Lloh699:
	adrp	x8, l__unnamed_nsarray_@PAGE
Lloh700:
	add	x8, x8, l__unnamed_nsarray_@PAGEOFF
	str	x0, [sp, #2264]
	str	x8, [sp, #2272]
Lloh701:
	adrp	x8, l__unnamed_cfstring_.360@PAGE
Lloh702:
	add	x8, x8, l__unnamed_cfstring_.360@PAGEOFF
Lloh703:
	adrp	x9, l__unnamed_cfstring_.378@PAGE
Lloh704:
	add	x9, x9, l__unnamed_cfstring_.378@PAGEOFF
	str	x8, [sp, #2080]
	str	x9, [sp, #2088]
Lloh705:
	adrp	x8, l__unnamed_nsarray_.385@PAGE
Lloh706:
	add	x8, x8, l__unnamed_nsarray_.385@PAGEOFF
Lloh707:
	adrp	x9, l__unnamed_cfstring_.388@PAGE
Lloh708:
	add	x9, x9, l__unnamed_cfstring_.388@PAGEOFF
Lloh709:
	adrp	x10, l__unnamed_nsdictionary_@PAGE
Lloh710:
	add	x10, x10, l__unnamed_nsdictionary_@PAGEOFF
	str	x8, [sp, #2280]
	str	x10, [sp, #2288]
Lloh711:
	adrp	x8, l__unnamed_cfstring_.403@PAGE
Lloh712:
	add	x8, x8, l__unnamed_cfstring_.403@PAGEOFF
	str	x9, [sp, #2096]
	str	x8, [sp, #2104]
Lloh713:
	adrp	x8, l__unnamed_nsdictionary_.409@PAGE
Lloh714:
	add	x8, x8, l__unnamed_nsdictionary_.409@PAGEOFF
Lloh715:
	adrp	x9, l__unnamed_cfstring_.412@PAGE
Lloh716:
	add	x9, x9, l__unnamed_cfstring_.412@PAGEOFF
	str	x9, [sp, #2112]
Lloh717:
	adrp	x9, l__unnamed_nsarray_.424@PAGE
Lloh718:
	add	x9, x9, l__unnamed_nsarray_.424@PAGEOFF
	str	x8, [sp, #2296]
	str	x9, [sp, #2304]
Lloh719:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh720:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp695:
	add	x2, sp, #2120
	add	x3, sp, #1928
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #24                         ; =0x18
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp696:
; %bb.301:
Ltmp697:
	mov	x28, x0
Lloh721:
	adrp	x3, l__unnamed_cfstring_.427@PAGE
Lloh722:
	add	x3, x3, l__unnamed_cfstring_.427@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
Ltmp698:
; %bb.302:
Ltmp699:
	mov	x0, x28
	bl	_objc_release
Ltmp700:
; %bb.303:
Ltmp701:
	mov	x0, x26
	bl	_objc_release
Ltmp702:
; %bb.304:
Ltmp703:
	mov	x0, x25
	bl	_objc_release
Ltmp704:
; %bb.305:
Ltmp705:
	mov	x0, x21
	bl	_objc_release
Ltmp706:
; %bb.306:
Ltmp707:
	mov	x0, x22
	bl	_objc_release
Ltmp708:
; %bb.307:
Ltmp709:
	mov	x0, x20
	bl	_objc_release
Ltmp710:
; %bb.308:
Ltmp711:
	mov	x0, x24
	bl	_objc_release
Ltmp712:
; %bb.309:
Ltmp713:
	mov	x0, x19
	bl	_objc_release
Ltmp714:
; %bb.310:
Ltmp715:
	mov	x0, x23
	bl	_objc_release
Ltmp716:
; %bb.311:
Ltmp717:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp718:
; %bb.312:
Ltmp719:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp720:
; %bb.313:
Ltmp721:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp722:
; %bb.314:
Ltmp723:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp724:
; %bb.315:
Ltmp725:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp726:
; %bb.316:
Ltmp727:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp728:
; %bb.317:
Ltmp729:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp730:
; %bb.318:
Ltmp731:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp732:
; %bb.319:
Ltmp733:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp734:
; %bb.320:
Ltmp735:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp736:
; %bb.321:
Ltmp737:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp738:
; %bb.322:
Lloh723:
	adrp	x8, l__unnamed_cfstring_.430@PAGE
Lloh724:
	add	x8, x8, l__unnamed_cfstring_.430@PAGEOFF
	str	x8, [sp, #1688]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp739:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp740:
; %bb.323:
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	str	x8, [sp, #1808]
Lloh725:
	adrp	x8, l__unnamed_cfstring_.433@PAGE
Lloh726:
	add	x8, x8, l__unnamed_cfstring_.433@PAGEOFF
	str	x8, [sp, #1696]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp741:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp742:
; %bb.324:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #1816]
Lloh727:
	adrp	x8, l__unnamed_cfstring_.436@PAGE
Lloh728:
	add	x8, x8, l__unnamed_cfstring_.436@PAGEOFF
	str	x8, [sp, #1704]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp743:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp744:
; %bb.325:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #1824]
Lloh729:
	adrp	x8, l__unnamed_cfstring_.439@PAGE
Lloh730:
	add	x8, x8, l__unnamed_cfstring_.439@PAGEOFF
	str	x8, [sp, #1712]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp745:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp746:
; %bb.326:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #1832]
Lloh731:
	adrp	x8, l__unnamed_cfstring_.442@PAGE
Lloh732:
	add	x8, x8, l__unnamed_cfstring_.442@PAGEOFF
	str	x8, [sp, #1720]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp747:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp748:
; %bb.327:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #1840]
Lloh733:
	adrp	x8, l__unnamed_cfstring_.445@PAGE
Lloh734:
	add	x8, x8, l__unnamed_cfstring_.445@PAGEOFF
	str	x8, [sp, #1728]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp749:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp750:
; %bb.328:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #1848]
Lloh735:
	adrp	x8, l__unnamed_cfstring_.448@PAGE
Lloh736:
	add	x8, x8, l__unnamed_cfstring_.448@PAGEOFF
	str	x8, [sp, #1736]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp751:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp752:
; %bb.329:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #1856]
Lloh737:
	adrp	x8, l__unnamed_cfstring_.451@PAGE
Lloh738:
	add	x8, x8, l__unnamed_cfstring_.451@PAGEOFF
	str	x8, [sp, #1744]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp753:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp754:
; %bb.330:
	mov	x19, x0
	str	x0, [sp, #1864]
Lloh739:
	adrp	x8, l__unnamed_cfstring_.454@PAGE
Lloh740:
	add	x8, x8, l__unnamed_cfstring_.454@PAGEOFF
	str	x8, [sp, #1752]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp755:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp756:
; %bb.331:
	mov	x20, x0
	str	x0, [sp, #1872]
Lloh741:
	adrp	x8, l__unnamed_cfstring_.457@PAGE
Lloh742:
	add	x8, x8, l__unnamed_cfstring_.457@PAGEOFF
	str	x8, [sp, #1760]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp757:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp758:
; %bb.332:
	mov	x22, x0
	str	x0, [sp, #1880]
Lloh743:
	adrp	x8, l__unnamed_cfstring_.460@PAGE
Lloh744:
	add	x8, x8, l__unnamed_cfstring_.460@PAGEOFF
	str	x8, [sp, #1768]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp759:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp760:
; %bb.333:
	mov	x21, x0
	str	x0, [sp, #1888]
Lloh745:
	adrp	x8, l__unnamed_cfstring_.107@PAGE
Lloh746:
	add	x8, x8, l__unnamed_cfstring_.107@PAGEOFF
	str	x8, [sp, #1776]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #712]
Ltmp761:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp762:
; %bb.334:
	mov	x24, x0
	str	x0, [sp, #1896]
Lloh747:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh748:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #1784]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #736]
Ltmp763:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp764:
; %bb.335:
	mov	x25, x0
	str	x0, [sp, #1904]
Lloh749:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh750:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #1792]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #720]
Ltmp765:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp766:
; %bb.336:
	mov	x26, x0
	str	x0, [sp, #1912]
Lloh751:
	adrp	x8, l__unnamed_cfstring_.118@PAGE
Lloh752:
	add	x8, x8, l__unnamed_cfstring_.118@PAGEOFF
	str	x8, [sp, #1800]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	x2, [sp, #728]
Ltmp767:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp768:
; %bb.337:
	mov	x23, x0
	str	x0, [sp, #1920]
Lloh753:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh754:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp769:
	add	x2, sp, #1808
	add	x3, sp, #1688
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #15                         ; =0xf
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp770:
; %bb.338:
Ltmp771:
	mov	x28, x0
Lloh755:
	adrp	x3, l__unnamed_cfstring_.463@PAGE
Lloh756:
	add	x3, x3, l__unnamed_cfstring_.463@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
Ltmp772:
; %bb.339:
Ltmp773:
	mov	x0, x28
	bl	_objc_release
Ltmp774:
; %bb.340:
Ltmp775:
	mov	x0, x23
	bl	_objc_release
Ltmp776:
; %bb.341:
Ltmp777:
	mov	x0, x26
	bl	_objc_release
Ltmp778:
; %bb.342:
Ltmp779:
	mov	x0, x25
	bl	_objc_release
Ltmp780:
; %bb.343:
Ltmp781:
	mov	x0, x24
	bl	_objc_release
Ltmp782:
; %bb.344:
Ltmp783:
	mov	x0, x21
	bl	_objc_release
Ltmp784:
; %bb.345:
Ltmp785:
	mov	x0, x22
	bl	_objc_release
Ltmp786:
; %bb.346:
Ltmp787:
	mov	x0, x20
	bl	_objc_release
Ltmp788:
; %bb.347:
Ltmp789:
	mov	x0, x19
	bl	_objc_release
Ltmp790:
; %bb.348:
Ltmp791:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp792:
; %bb.349:
Ltmp793:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp794:
; %bb.350:
Ltmp795:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp796:
; %bb.351:
Ltmp797:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp798:
; %bb.352:
Ltmp799:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp800:
; %bb.353:
Ltmp801:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp802:
; %bb.354:
Ltmp803:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp804:
; %bb.355:
Lloh757:
	adrp	x8, l__unnamed_cfstring_.466@PAGE
Lloh758:
	add	x8, x8, l__unnamed_cfstring_.466@PAGEOFF
	str	x8, [sp, #1160]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #616]
Ltmp805:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp806:
; %bb.356:
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	str	x8, [sp, #1424]
Lloh759:
	adrp	x8, l__unnamed_cfstring_.469@PAGE
Lloh760:
	add	x8, x8, l__unnamed_cfstring_.469@PAGEOFF
	str	x8, [sp, #1168]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #640]
Ltmp807:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp808:
; %bb.357:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #1432]
Lloh761:
	adrp	x8, l__unnamed_cfstring_.472@PAGE
Lloh762:
	add	x8, x8, l__unnamed_cfstring_.472@PAGEOFF
	str	x8, [sp, #1176]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #624]
Ltmp809:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp810:
; %bb.358:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #1440]
Lloh763:
	adrp	x8, l__unnamed_cfstring_.475@PAGE
Lloh764:
	add	x8, x8, l__unnamed_cfstring_.475@PAGEOFF
	str	x8, [sp, #1184]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #632]
Ltmp811:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp812:
; %bb.359:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	str	x8, [sp, #1448]
Lloh765:
	adrp	x8, l__unnamed_cfstring_.478@PAGE
Lloh766:
	add	x8, x8, l__unnamed_cfstring_.478@PAGEOFF
	str	x8, [sp, #1192]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #648]
Ltmp813:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp814:
; %bb.360:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	str	x8, [sp, #1456]
Lloh767:
	adrp	x8, l__unnamed_cfstring_.481@PAGE
Lloh768:
	add	x8, x8, l__unnamed_cfstring_.481@PAGEOFF
	str	x8, [sp, #1200]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #576]
Ltmp815:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp816:
; %bb.361:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	str	x8, [sp, #1464]
Lloh769:
	adrp	x8, l__unnamed_cfstring_.484@PAGE
Lloh770:
	add	x8, x8, l__unnamed_cfstring_.484@PAGEOFF
	str	x8, [sp, #1208]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #600]
Ltmp817:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp818:
; %bb.362:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x8, [sp, #1472]
Lloh771:
	adrp	x8, l__unnamed_cfstring_.487@PAGE
Lloh772:
	add	x8, x8, l__unnamed_cfstring_.487@PAGEOFF
	str	x8, [sp, #1216]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #584]
Ltmp819:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp820:
; %bb.363:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	str	x8, [sp, #1480]
Lloh773:
	adrp	x8, l__unnamed_cfstring_.490@PAGE
Lloh774:
	add	x8, x8, l__unnamed_cfstring_.490@PAGEOFF
	str	x8, [sp, #1224]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #592]
Ltmp821:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp822:
; %bb.364:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #1488]
Lloh775:
	adrp	x8, l__unnamed_cfstring_.493@PAGE
Lloh776:
	add	x8, x8, l__unnamed_cfstring_.493@PAGEOFF
	str	x8, [sp, #1232]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #608]
Ltmp823:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp824:
; %bb.365:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #1496]
Lloh777:
	adrp	x8, l__unnamed_cfstring_.496@PAGE
Lloh778:
	add	x8, x8, l__unnamed_cfstring_.496@PAGEOFF
	str	x8, [sp, #1240]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp825:
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp826:
; %bb.366:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #1504]
Lloh779:
	adrp	x8, l__unnamed_cfstring_.499@PAGE
Lloh780:
	add	x8, x8, l__unnamed_cfstring_.499@PAGEOFF
	str	x8, [sp, #1248]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #536]
Ltmp827:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp828:
; %bb.367:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	str	x8, [sp, #1512]
Lloh781:
	adrp	x8, l__unnamed_cfstring_.502@PAGE
Lloh782:
	add	x8, x8, l__unnamed_cfstring_.502@PAGEOFF
	str	x8, [sp, #1256]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #560]
Ltmp829:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp830:
; %bb.368:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	str	x8, [sp, #1520]
Lloh783:
	adrp	x8, l__unnamed_cfstring_.505@PAGE
Lloh784:
	add	x8, x8, l__unnamed_cfstring_.505@PAGEOFF
	str	x8, [sp, #1264]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #544]
Ltmp831:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp832:
; %bb.369:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	str	x8, [sp, #1528]
Lloh785:
	adrp	x8, l__unnamed_cfstring_.508@PAGE
Lloh786:
	add	x8, x8, l__unnamed_cfstring_.508@PAGEOFF
	str	x8, [sp, #1272]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #552]
Ltmp833:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp834:
; %bb.370:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	str	x8, [sp, #1536]
Lloh787:
	adrp	x8, l__unnamed_cfstring_.511@PAGE
Lloh788:
	add	x8, x8, l__unnamed_cfstring_.511@PAGEOFF
	str	x8, [sp, #1280]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #568]
Ltmp835:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp836:
; %bb.371:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	str	x8, [sp, #1544]
Lloh789:
	adrp	x8, l__unnamed_cfstring_.514@PAGE
Lloh790:
	add	x8, x8, l__unnamed_cfstring_.514@PAGEOFF
	str	x8, [sp, #1288]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp837:
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp838:
; %bb.372:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	str	x8, [sp, #1552]
Lloh791:
	adrp	x8, l__unnamed_cfstring_.517@PAGE
Lloh792:
	add	x8, x8, l__unnamed_cfstring_.517@PAGEOFF
	str	x8, [sp, #1296]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [sp, #496]
Ltmp839:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp840:
; %bb.373:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	str	x8, [sp, #1560]
Lloh793:
	adrp	x8, l__unnamed_cfstring_.520@PAGE
Lloh794:
	add	x8, x8, l__unnamed_cfstring_.520@PAGEOFF
	str	x8, [sp, #1304]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #528]
Ltmp841:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp842:
; %bb.374:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	str	x8, [sp, #1568]
Lloh795:
	adrp	x8, l__unnamed_cfstring_.523@PAGE
Lloh796:
	add	x8, x8, l__unnamed_cfstring_.523@PAGEOFF
	str	x8, [sp, #1312]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #488]
Ltmp843:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp844:
; %bb.375:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	str	x8, [sp, #1576]
Lloh797:
	adrp	x8, l__unnamed_cfstring_.526@PAGE
Lloh798:
	add	x8, x8, l__unnamed_cfstring_.526@PAGEOFF
	str	x8, [sp, #1320]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #504]
Ltmp845:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp846:
; %bb.376:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	str	x8, [sp, #1584]
Lloh799:
	adrp	x8, l__unnamed_cfstring_.529@PAGE
Lloh800:
	add	x8, x8, l__unnamed_cfstring_.529@PAGEOFF
	str	x8, [sp, #1328]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #512]
Ltmp847:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp848:
; %bb.377:
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	str	x8, [sp, #1592]
Lloh801:
	adrp	x8, l__unnamed_cfstring_.532@PAGE
Lloh802:
	add	x8, x8, l__unnamed_cfstring_.532@PAGEOFF
	str	x8, [sp, #1336]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #464]
Ltmp849:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp850:
; %bb.378:
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	str	x8, [sp, #1600]
Lloh803:
	adrp	x8, l__unnamed_cfstring_.535@PAGE
Lloh804:
	add	x8, x8, l__unnamed_cfstring_.535@PAGEOFF
	str	x8, [sp, #1344]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #472]
Ltmp851:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp852:
; %bb.379:
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	str	x8, [sp, #1608]
Lloh805:
	adrp	x8, l__unnamed_cfstring_.538@PAGE
Lloh806:
	add	x8, x8, l__unnamed_cfstring_.538@PAGEOFF
	str	x8, [sp, #1352]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #520]
Ltmp853:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp854:
; %bb.380:
	mov	x24, x0
	str	x0, [sp, #1616]
Lloh807:
	adrp	x8, l__unnamed_cfstring_.541@PAGE
Lloh808:
	add	x8, x8, l__unnamed_cfstring_.541@PAGEOFF
	str	x8, [sp, #1360]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #480]
Ltmp855:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp856:
; %bb.381:
	mov	x28, x0
Lloh809:
	adrp	x8, l__unnamed_cfstring_.544@PAGE
Lloh810:
	add	x8, x8, l__unnamed_cfstring_.544@PAGEOFF
Lloh811:
	adrp	x9, l__unnamed_cfstring_.547@PAGE
Lloh812:
	add	x9, x9, l__unnamed_cfstring_.547@PAGEOFF
	str	x0, [sp, #1624]
	str	x9, [sp, #1632]
Lloh813:
	adrp	x9, l__unnamed_cfstring_.550@PAGE
Lloh814:
	add	x9, x9, l__unnamed_cfstring_.550@PAGEOFF
	str	x8, [sp, #1368]
	str	x9, [sp, #1376]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh815:
	adrp	x8, _gPointSampleCount@PAGE
Lloh816:
	ldr	w2, [x8, _gPointSampleCount@PAGEOFF]
Ltmp857:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp858:
; %bb.382:
	mov	x19, x0
	str	x0, [sp, #1640]
Lloh817:
	adrp	x8, l__unnamed_cfstring_.553@PAGE
Lloh818:
	add	x8, x8, l__unnamed_cfstring_.553@PAGEOFF
	str	x8, [sp, #1384]
	ldp	q0, q1, [sp, #496]
	stp	q0, q1, [sp, #416]
	ldr	x8, [sp, #528]
	str	x8, [sp, #448]
Ltmp859:
	add	x0, sp, #416
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp860:
; %bb.383:
	mov	x22, x0
	str	x0, [sp, #1648]
Lloh819:
	adrp	x8, l__unnamed_cfstring_.556@PAGE
Lloh820:
	add	x8, x8, l__unnamed_cfstring_.556@PAGEOFF
	str	x8, [sp, #1392]
	add	x8, sp, #201
	ldur	q0, [x8, #255]
	add	x8, sp, #217
	ldur	q1, [x8, #255]
	stp	q0, q1, [sp, #416]
	ldr	x8, [sp, #488]
	str	x8, [sp, #448]
Ltmp861:
	add	x0, sp, #416
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp862:
; %bb.384:
	mov	x21, x0
	add	x23, sp, #536
	str	x0, [sp, #1656]
Lloh821:
	adrp	x8, l__unnamed_cfstring_.559@PAGE
Lloh822:
	add	x8, x8, l__unnamed_cfstring_.559@PAGEOFF
	str	x8, [sp, #1400]
	ldp	q0, q1, [x23, #80]
	stp	q0, q1, [sp, #416]
	ldr	x8, [sp, #648]
	str	x8, [sp, #448]
Ltmp863:
	add	x0, sp, #416
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp864:
; %bb.385:
	mov	x20, x0
	str	x0, [sp, #1664]
Lloh823:
	adrp	x8, l__unnamed_cfstring_.562@PAGE
Lloh824:
	add	x8, x8, l__unnamed_cfstring_.562@PAGEOFF
	str	x8, [sp, #1408]
	ldp	q0, q1, [sp, #576]
	stp	q0, q1, [sp, #416]
	ldr	x8, [sp, #608]
	str	x8, [sp, #448]
Ltmp865:
	add	x0, sp, #416
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp866:
; %bb.386:
	mov	x25, x0
	str	x0, [sp, #1672]
Lloh825:
	adrp	x8, l__unnamed_cfstring_.565@PAGE
Lloh826:
	add	x8, x8, l__unnamed_cfstring_.565@PAGEOFF
	str	x8, [sp, #1416]
	add	x8, sp, #281
	ldur	q0, [x8, #255]
	ldr	q1, [x23, #16]
	stp	q0, q1, [sp, #416]
	ldr	x8, [sp, #568]
	str	x8, [sp, #448]
Ltmp867:
	add	x0, sp, #416
	bl	_tsp_summary_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp868:
; %bb.387:
	mov	x26, x0
	str	x0, [sp, #1680]
Lloh827:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh828:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp869:
	add	x2, sp, #1424
	add	x3, sp, #1160
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #33                         ; =0x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp870:
; %bb.388:
Ltmp871:
	mov	x23, x0
Lloh829:
	adrp	x3, l__unnamed_cfstring_.568@PAGE
Lloh830:
	add	x3, x3, l__unnamed_cfstring_.568@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp872:
; %bb.389:
Ltmp874:
	mov	x0, x23
	bl	_objc_release
Ltmp875:
; %bb.390:
Ltmp876:
	mov	x0, x26
	bl	_objc_release
Ltmp877:
; %bb.391:
Ltmp878:
	mov	x0, x25
	bl	_objc_release
Ltmp879:
; %bb.392:
Ltmp880:
	mov	x0, x20
	bl	_objc_release
Ltmp881:
; %bb.393:
Ltmp882:
	mov	x0, x21
	bl	_objc_release
Ltmp883:
; %bb.394:
Ltmp884:
	mov	x0, x22
	bl	_objc_release
Ltmp885:
; %bb.395:
Ltmp886:
	mov	x0, x19
	bl	_objc_release
Ltmp887:
; %bb.396:
Ltmp888:
	mov	x0, x28
	bl	_objc_release
Ltmp889:
; %bb.397:
Ltmp890:
	mov	x0, x24
	bl	_objc_release
Ltmp891:
; %bb.398:
Ltmp892:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp893:
; %bb.399:
Ltmp894:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp895:
; %bb.400:
Ltmp896:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp897:
; %bb.401:
Ltmp898:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp899:
; %bb.402:
Ltmp900:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp901:
; %bb.403:
Ltmp902:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp903:
; %bb.404:
Ltmp904:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp905:
; %bb.405:
Ltmp906:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp907:
; %bb.406:
Ltmp908:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp909:
; %bb.407:
Ltmp910:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp911:
; %bb.408:
Ltmp912:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp913:
; %bb.409:
Ltmp914:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp915:
; %bb.410:
Ltmp916:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp917:
; %bb.411:
Ltmp918:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp919:
; %bb.412:
Ltmp920:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp921:
; %bb.413:
Ltmp922:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp923:
; %bb.414:
Ltmp924:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp925:
; %bb.415:
Ltmp926:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp927:
; %bb.416:
Ltmp928:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp929:
; %bb.417:
Ltmp930:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp931:
; %bb.418:
Ltmp932:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp933:
; %bb.419:
Ltmp934:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp935:
; %bb.420:
Ltmp936:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp937:
; %bb.421:
Ltmp938:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp939:
; %bb.422:
Lloh831:
	adrp	x8, _gLastPoints@PAGE
Lloh832:
	ldr	x0, [x8, _gLastPoints@PAGEOFF]
	cbz	x0, LBB9_425
; %bb.423:
Lloh833:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh834:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
Ltmp940:
	bl	_objc_msgSend
Ltmp941:
; %bb.424:
	mov	x2, x0
	b	LBB9_426
LBB9_425:
Lloh835:
	adrp	x2, ___NSArray0__struct@GOTPAGE
Lloh836:
	ldr	x2, [x2, ___NSArray0__struct@GOTPAGEOFF]
LBB9_426:
Ltmp942:
Lloh837:
	adrp	x3, l__unnamed_cfstring_.573@PAGE
Lloh838:
	add	x3, x3, l__unnamed_cfstring_.573@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	str	x2, [sp, #360]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp943:
; %bb.427:
Lloh839:
	adrp	x8, _gLastPoint@PAGE
Lloh840:
	ldr	x8, [x8, _gLastPoint@PAGEOFF]
Lloh841:
	adrp	x9, ___NSDictionary0__struct@GOTPAGE
Lloh842:
	ldr	x9, [x9, ___NSDictionary0__struct@GOTPAGEOFF]
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp944:
Lloh843:
	adrp	x3, l__unnamed_cfstring_.576@PAGE
Lloh844:
	add	x3, x3, l__unnamed_cfstring_.576@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp945:
; %bb.428:
Lloh845:
	adrp	x8, l__unnamed_cfstring_.579@PAGE
Lloh846:
	add	x8, x8, l__unnamed_cfstring_.579@PAGEOFF
	str	x8, [sp, #1112]
Lloh847:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh848:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh849:
	adrp	x8, _gPendingDown@PAGE
	ldrb	w2, [x8, _gPendingDown@PAGEOFF]
Ltmp946:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp947:
; %bb.429:
	mov	x20, x0
	str	x0, [sp, #1136]
Lloh850:
	adrp	x8, l__unnamed_cfstring_.582@PAGE
Lloh851:
	add	x8, x8, l__unnamed_cfstring_.582@PAGEOFF
	str	x8, [sp, #1120]
Lloh852:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh853:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh854:
	adrp	x8, _gPendingUx@PAGE
Lloh855:
	ldr	d0, [x8, _gPendingUx@PAGEOFF]
Ltmp948:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp949:
; %bb.430:
	mov	x21, x0
	str	x0, [sp, #1144]
Lloh856:
	adrp	x8, l__unnamed_cfstring_.585@PAGE
Lloh857:
	add	x8, x8, l__unnamed_cfstring_.585@PAGEOFF
	str	x8, [sp, #1128]
Lloh858:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh859:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh860:
	adrp	x8, _gPendingUy@PAGE
Lloh861:
	ldr	d0, [x8, _gPendingUy@PAGEOFF]
Ltmp950:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp951:
; %bb.431:
	mov	x19, x0
	str	x0, [sp, #1152]
Lloh862:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh863:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp952:
	add	x2, sp, #1136
	add	x3, sp, #1112
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp953:
; %bb.432:
Ltmp954:
	mov	x22, x0
Lloh864:
	adrp	x3, l__unnamed_cfstring_.588@PAGE
Lloh865:
	add	x3, x3, l__unnamed_cfstring_.588@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
Ltmp955:
; %bb.433:
Ltmp956:
	mov	x0, x22
	bl	_objc_release
Ltmp957:
; %bb.434:
Ltmp958:
	mov	x0, x19
	bl	_objc_release
Ltmp959:
; %bb.435:
Ltmp960:
	mov	x0, x21
	bl	_objc_release
Ltmp961:
; %bb.436:
Ltmp962:
	mov	x0, x20
	bl	_objc_release
Ltmp963:
; %bb.437:
Lloh866:
	adrp	x8, l__unnamed_cfstring_.591@PAGE
Lloh867:
	add	x8, x8, l__unnamed_cfstring_.591@PAGEOFF
	str	x8, [sp, #1032]
Lloh868:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh869:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh870:
	adrp	x8, _gPendingDown@PAGE
	ldrb	w2, [x8, _gPendingDown@PAGEOFF]
Ltmp964:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp965:
; %bb.438:
	mov	x20, x0
	str	x0, [sp, #1072]
Lloh871:
	adrp	x8, l__unnamed_cfstring_.594@PAGE
Lloh872:
	add	x8, x8, l__unnamed_cfstring_.594@PAGEOFF
	str	x8, [sp, #1040]
Lloh873:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh874:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp966:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp967:
; %bb.439:
	mov	x21, x0
	str	x0, [sp, #1080]
Lloh875:
	adrp	x8, l__unnamed_cfstring_.597@PAGE
Lloh876:
	add	x8, x8, l__unnamed_cfstring_.597@PAGEOFF
	str	x8, [sp, #1048]
Lloh877:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh878:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp968:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp969:
; %bb.440:
	mov	x22, x0
	str	x0, [sp, #1088]
Lloh879:
	adrp	x8, l__unnamed_cfstring_.600@PAGE
Lloh880:
	add	x8, x8, l__unnamed_cfstring_.600@PAGEOFF
	str	x8, [sp, #1056]
Lloh881:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh882:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp970:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	ldr	w2, [sp, #140]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp971:
; %bb.441:
	mov	x19, x0
Lloh883:
	adrp	x8, l__unnamed_cfstring_.603@PAGE
Lloh884:
	add	x8, x8, l__unnamed_cfstring_.603@PAGEOFF
	str	x8, [sp, #1064]
	str	x0, [sp, #1096]
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [sp, #1104]
Lloh885:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh886:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp972:
	add	x2, sp, #1072
	add	x3, sp, #1032
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp973:
; %bb.442:
Ltmp974:
	mov	x23, x0
Lloh887:
	adrp	x3, l__unnamed_cfstring_.606@PAGE
Lloh888:
	add	x3, x3, l__unnamed_cfstring_.606@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp975:
; %bb.443:
Ltmp976:
	mov	x0, x23
	bl	_objc_release
Ltmp977:
; %bb.444:
Ltmp978:
	mov	x0, x19
	bl	_objc_release
Ltmp979:
; %bb.445:
Ltmp980:
	mov	x0, x22
	bl	_objc_release
Ltmp981:
; %bb.446:
Ltmp982:
	mov	x0, x21
	bl	_objc_release
Ltmp983:
; %bb.447:
Ltmp984:
	mov	x0, x20
	bl	_objc_release
Ltmp985:
; %bb.448:
	ldp	w9, w8, [sp, #20]               ; 8-byte Folded Reload
	orr	w8, w9, w8
	ldr	w9, [sp, #140]                  ; 4-byte Folded Reload
	orr	w8, w8, w9
	ldr	w9, [sp, #28]                   ; 4-byte Folded Reload
	orr	w8, w8, w9
Lloh889:
	adrp	x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh890:
	ldr	x0, [x9, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp986:
	and	w2, w8, #0x1
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp987:
; %bb.449:
Ltmp988:
	mov	x19, x0
Lloh891:
	adrp	x3, l__unnamed_cfstring_.26@PAGE
Lloh892:
	add	x3, x3, l__unnamed_cfstring_.26@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp989:
; %bb.450:
Ltmp990:
	mov	x0, x19
	bl	_objc_release
Ltmp991:
; %bb.451:
Ltmp992:
Lloh893:
	adrp	x3, l__unnamed_cfstring_.609@PAGE
Lloh894:
	add	x3, x3, l__unnamed_cfstring_.609@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	ldr	x2, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp993:
; %bb.452:
	adrp	x19, _gLastError@PAGE
	ldr	x8, [x19, _gLastError@PAGEOFF]
	cmp	x8, #0
Lloh895:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh896:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x2, x9, x8, eq
Ltmp994:
Lloh897:
	adrp	x3, l__unnamed_cfstring_.612@PAGE
Lloh898:
	add	x3, x3, l__unnamed_cfstring_.612@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp995:
; %bb.453:
	ldr	x8, [x19, _gLastError@PAGEOFF]
	cmp	x8, #0
Lloh899:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh900:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x2, x9, x8, eq
Ltmp996:
Lloh901:
	adrp	x3, l__unnamed_cfstring_.615@PAGE
Lloh902:
	add	x3, x3, l__unnamed_cfstring_.615@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp997:
; %bb.454:
Lloh903:
	adrp	x8, _gLastAction@PAGE
Lloh904:
	ldr	x8, [x8, _gLastAction@PAGEOFF]
	cmp	x8, #0
Lloh905:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh906:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x2, x9, x8, eq
Ltmp998:
Lloh907:
	adrp	x3, l__unnamed_cfstring_.618@PAGE
Lloh908:
	add	x3, x3, l__unnamed_cfstring_.618@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp999:
; %bb.455:
Lloh909:
	adrp	x8, _gLastStopReason@PAGE
Lloh910:
	ldr	x8, [x8, _gLastStopReason@PAGEOFF]
	cmp	x8, #0
Lloh911:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh912:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	csel	x2, x9, x8, eq
Ltmp1000:
Lloh913:
	adrp	x3, l__unnamed_cfstring_.621@PAGE
Lloh914:
	add	x3, x3, l__unnamed_cfstring_.621@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1001:
; %bb.456:
Lloh915:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh916:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh917:
	adrp	x8, _gLastStartAt@PAGE
Lloh918:
	ldr	d0, [x8, _gLastStartAt@PAGEOFF]
Ltmp1002:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1003:
; %bb.457:
Ltmp1004:
	mov	x19, x0
Lloh919:
	adrp	x3, l__unnamed_cfstring_.624@PAGE
Lloh920:
	add	x3, x3, l__unnamed_cfstring_.624@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1005:
; %bb.458:
Ltmp1006:
	mov	x0, x19
	bl	_objc_release
Ltmp1007:
; %bb.459:
Lloh921:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh922:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh923:
	adrp	x8, _gLastStopAt@PAGE
Lloh924:
	ldr	d0, [x8, _gLastStopAt@PAGEOFF]
Ltmp1008:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1009:
; %bb.460:
Ltmp1010:
	mov	x19, x0
Lloh925:
	adrp	x3, l__unnamed_cfstring_.627@PAGE
Lloh926:
	add	x3, x3, l__unnamed_cfstring_.627@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1011:
; %bb.461:
Ltmp1012:
	mov	x0, x19
	bl	_objc_release
Ltmp1013:
; %bb.462:
Lloh927:
	adrp	x8, _gInitCleanup@PAGE
Lloh928:
	ldr	x8, [x8, _gInitCleanup@PAGEOFF]
Lloh929:
	adrp	x9, l__unnamed_nsdictionary_.634@PAGE
Lloh930:
	add	x9, x9, l__unnamed_nsdictionary_.634@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1014:
Lloh931:
	adrp	x3, l__unnamed_cfstring_.637@PAGE
Lloh932:
	add	x3, x3, l__unnamed_cfstring_.637@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1015:
; %bb.463:
Lloh933:
	adrp	x8, l__unnamed_cfstring_.640@PAGE
Lloh934:
	add	x8, x8, l__unnamed_cfstring_.640@PAGEOFF
	str	x8, [sp, #840]
Lloh935:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh936:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh937:
	adrp	x8, _gRotation@PAGE
Lloh938:
	ldr	w2, [x8, _gRotation@PAGEOFF]
Ltmp1016:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp1017:
; %bb.464:
Lloh939:
	adrp	x8, l__unnamed_cfstring_.643@PAGE
Lloh940:
	add	x8, x8, l__unnamed_cfstring_.643@PAGEOFF
Lloh941:
	adrp	x9, _gRotationSource@PAGE
Lloh942:
	ldr	x9, [x9, _gRotationSource@PAGEOFF]
Lloh943:
	adrp	x10, l__unnamed_cfstring_.12@PAGE
Lloh944:
	add	x10, x10, l__unnamed_cfstring_.12@PAGEOFF
	cmp	x9, #0
	csel	x9, x10, x9, eq
	ldr	x10, [sp, #384]                 ; 8-byte Folded Reload
	str	x10, [sp, #936]
	str	x9, [sp, #944]
Lloh945:
	adrp	x9, l__unnamed_cfstring_.646@PAGE
Lloh946:
	add	x9, x9, l__unnamed_cfstring_.646@PAGEOFF
	str	x8, [sp, #848]
	str	x9, [sp, #856]
Lloh947:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh948:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh949:
	adrp	x8, _gNatW@PAGE
Lloh950:
	ldr	d0, [x8, _gNatW@PAGEOFF]
Ltmp1018:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp1019:
; %bb.465:
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	str	x8, [sp, #952]
Lloh951:
	adrp	x8, l__unnamed_cfstring_.649@PAGE
Lloh952:
	add	x8, x8, l__unnamed_cfstring_.649@PAGEOFF
	str	x8, [sp, #864]
Lloh953:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh954:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh955:
	adrp	x8, _gNatH@PAGE
Lloh956:
	ldr	d0, [x8, _gNatH@PAGEOFF]
Ltmp1020:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1021:
; %bb.466:
	mov	x24, x0
	str	x0, [sp, #960]
Lloh957:
	adrp	x8, l__unnamed_cfstring_.652@PAGE
Lloh958:
	add	x8, x8, l__unnamed_cfstring_.652@PAGEOFF
	str	x8, [sp, #872]
Lloh959:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh960:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #680]
Ltmp1022:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1023:
; %bb.467:
	mov	x25, x0
	str	x0, [sp, #968]
Lloh961:
	adrp	x8, l__unnamed_cfstring_.655@PAGE
Lloh962:
	add	x8, x8, l__unnamed_cfstring_.655@PAGEOFF
	str	x8, [sp, #880]
Lloh963:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh964:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #672]
Ltmp1024:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1025:
; %bb.468:
	mov	x26, x0
	str	x0, [sp, #976]
Lloh965:
	adrp	x8, l__unnamed_cfstring_.658@PAGE
Lloh966:
	add	x8, x8, l__unnamed_cfstring_.658@PAGEOFF
	str	x8, [sp, #888]
Lloh967:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh968:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh969:
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w2, [x8, _gHaveGeometry@PAGEOFF]
Ltmp1026:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1027:
; %bb.469:
	mov	x27, x0
	str	x0, [sp, #984]
Lloh970:
	adrp	x8, l__unnamed_cfstring_.661@PAGE
Lloh971:
	add	x8, x8, l__unnamed_cfstring_.661@PAGEOFF
	str	x8, [sp, #896]
Lloh972:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh973:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh974:
	adrp	x8, _gRotRawDevice@PAGE
Lloh975:
	ldr	w2, [x8, _gRotRawDevice@PAGEOFF]
Ltmp1028:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1029:
; %bb.470:
	mov	x22, x0
	str	x0, [sp, #992]
Lloh976:
	adrp	x8, l__unnamed_cfstring_.664@PAGE
Lloh977:
	add	x8, x8, l__unnamed_cfstring_.664@PAGEOFF
	str	x8, [sp, #904]
Lloh978:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh979:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh980:
	adrp	x8, _gRotRawUI@PAGE
Lloh981:
	ldr	w2, [x8, _gRotRawUI@PAGEOFF]
Ltmp1030:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1031:
; %bb.471:
	mov	x21, x0
	str	x0, [sp, #1000]
Lloh982:
	adrp	x8, l__unnamed_cfstring_.667@PAGE
Lloh983:
	add	x8, x8, l__unnamed_cfstring_.667@PAGEOFF
	str	x8, [sp, #912]
Lloh984:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh985:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh986:
	adrp	x8, _gRotRawScene@PAGE
Lloh987:
	ldr	w2, [x8, _gRotRawScene@PAGEOFF]
Ltmp1032:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1033:
; %bb.472:
	mov	x28, x0
	str	x0, [sp, #1008]
Lloh988:
	adrp	x8, l__unnamed_cfstring_.670@PAGE
Lloh989:
	add	x8, x8, l__unnamed_cfstring_.670@PAGEOFF
	str	x8, [sp, #920]
Lloh990:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh991:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh992:
	adrp	x8, _gRotRawActive@PAGE
Lloh993:
	ldr	w2, [x8, _gRotRawActive@PAGEOFF]
Ltmp1034:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1035:
; %bb.473:
	mov	x19, x0
	str	x0, [sp, #1016]
Lloh994:
	adrp	x8, l__unnamed_cfstring_.673@PAGE
Lloh995:
	add	x8, x8, l__unnamed_cfstring_.673@PAGEOFF
	str	x8, [sp, #928]
Lloh996:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh997:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh998:
	adrp	x8, _gRotRawFBS@PAGE
Lloh999:
	ldr	w2, [x8, _gRotRawFBS@PAGEOFF]
Ltmp1036:
	ldr	x1, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1037:
; %bb.474:
	mov	x20, x0
	str	x0, [sp, #1024]
Lloh1000:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1001:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp1038:
	add	x2, sp, #936
	add	x3, sp, #840
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1039:
; %bb.475:
Ltmp1040:
	mov	x23, x0
Lloh1002:
	adrp	x3, l__unnamed_cfstring_.676@PAGE
Lloh1003:
	add	x3, x3, l__unnamed_cfstring_.676@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1041:
; %bb.476:
Ltmp1042:
	mov	x0, x23
	bl	_objc_release
Ltmp1043:
; %bb.477:
Ltmp1044:
	mov	x0, x20
	bl	_objc_release
Ltmp1045:
; %bb.478:
Ltmp1046:
	mov	x0, x19
	bl	_objc_release
Ltmp1047:
; %bb.479:
Ltmp1048:
	mov	x0, x28
	bl	_objc_release
Ltmp1049:
; %bb.480:
Ltmp1050:
	mov	x0, x21
	bl	_objc_release
Ltmp1051:
; %bb.481:
Ltmp1052:
	mov	x0, x22
	bl	_objc_release
Ltmp1053:
; %bb.482:
Ltmp1054:
	mov	x0, x27
	bl	_objc_release
Ltmp1055:
; %bb.483:
Ltmp1056:
	mov	x0, x26
	bl	_objc_release
Ltmp1057:
; %bb.484:
Ltmp1058:
	mov	x0, x25
	bl	_objc_release
Ltmp1059:
; %bb.485:
Ltmp1060:
	mov	x0, x24
	bl	_objc_release
Ltmp1061:
; %bb.486:
Ltmp1062:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1063:
; %bb.487:
Ltmp1064:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1065:
; %bb.488:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbnz	w8, #0, LBB9_493
; %bb.489:
Ltmp1066:
Lloh1004:
	adrp	x2, l__unnamed_cfstring_.679@PAGE
Lloh1005:
	add	x2, x2, l__unnamed_cfstring_.679@PAGEOFF
Lloh1006:
	adrp	x3, l__unnamed_cfstring_.612@PAGE
Lloh1007:
	add	x3, x3, l__unnamed_cfstring_.612@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1067:
; %bb.490:
Lloh1008:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1009:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1068:
Lloh1010:
	adrp	x2, l__unnamed_cfstring_.612@PAGE
Lloh1011:
	add	x2, x2, l__unnamed_cfstring_.612@PAGEOFF
	ldr	x0, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1069:
; %bb.491:
Ltmp1070:
	mov	x19, x0
Lloh1012:
	adrp	x3, l__unnamed_cfstring_.615@PAGE
Lloh1013:
	add	x3, x3, l__unnamed_cfstring_.615@PAGEOFF
	ldp	x1, x0, [sp, #400]              ; 16-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1071:
; %bb.492:
Ltmp1086:
	mov	x0, x19
	bl	_objc_release
Ltmp1087:
LBB9_493:
Ltmp1088:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1089:
; %bb.494:
Ltmp1090:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1091:
; %bb.495:
Ltmp1092:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1093:
LBB9_496:
	ldur	x8, [x29, #-168]
Lloh1014:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1015:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1016:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB9_498
; %bb.497:
	ldr	x0, [sp, #408]                  ; 8-byte Folded Reload
	add	sp, sp, #4032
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
	tbz	x16, #62, Ltmp2272
	brk	#0xc471
Ltmp2272:
	b	_objc_autoreleaseReturnValue
LBB9_498:
	bl	___stack_chk_fail
LBB9_499:
Ltmp176:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB9_516
; %bb.500:
	mov	x21, x23
	mov	x23, x24
	mov	x24, x26
	mov	x26, x25
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB9_22
LBB9_501:
Ltmp173:
	b	LBB9_503
LBB9_502:
Ltmp170:
LBB9_503:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
	b	LBB9_516
LBB9_504:
Ltmp157:
	mov	x19, x0
	cbnz	w1, LBB9_516
	b	LBB9_526
LBB9_505:
Ltmp167:
	b	LBB9_515
LBB9_506:
Ltmp162:
	b	LBB9_515
LBB9_507:
Ltmp185:
	b	LBB9_515
LBB9_508:
Ltmp213:
	b	LBB9_515
LBB9_509:
Ltmp198:
	b	LBB9_515
LBB9_510:
Ltmp228:
	b	LBB9_515
LBB9_511:
Ltmp534:
	b	LBB9_515
LBB9_512:
Ltmp1072:
	b	LBB9_515
LBB9_513:
Ltmp453:
	b	LBB9_515
LBB9_514:
Ltmp873:
LBB9_515:
	mov	x19, x0
LBB9_516:
	cmp	w1, #1
	b.ne	LBB9_526
; %bb.517:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1017:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1018:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1019:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1020:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1073:
	str	x19, [sp]
Lloh1021:
	adrp	x2, l__unnamed_cfstring_.682@PAGE
Lloh1022:
	add	x2, x2, l__unnamed_cfstring_.682@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1074:
; %bb.518:
	mov	x20, x0
Lloh1023:
	adrp	x8, l__unnamed_cfstring_.34@PAGE
Lloh1024:
	add	x8, x8, l__unnamed_cfstring_.34@PAGEOFF
Lloh1025:
	adrp	x9, ___kCFBooleanFalse@GOTPAGE
Lloh1026:
	ldr	x9, [x9, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1027:
	adrp	x10, l__unnamed_cfstring_.39@PAGE
Lloh1028:
	add	x10, x10, l__unnamed_cfstring_.39@PAGEOFF
Lloh1029:
	adrp	x11, l__unnamed_cfstring_@PAGE
Lloh1030:
	add	x11, x11, l__unnamed_cfstring_@PAGEOFF
	str	x8, [sp, #744]
	str	x10, [sp, #752]
	str	x9, [sp, #792]
	str	x11, [sp, #800]
Lloh1031:
	adrp	x8, l__unnamed_cfstring_.50@PAGE
Lloh1032:
	add	x8, x8, l__unnamed_cfstring_.50@PAGEOFF
	str	x8, [sp, #760]
Lloh1033:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1034:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1035:
	adrp	x8, _gInstalled@PAGE
	ldrb	w2, [x8, _gInstalled@PAGEOFF]
Lloh1036:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1037:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp1075:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1076:
; %bb.519:
	mov	x21, x0
Lloh1038:
	adrp	x8, l__unnamed_cfstring_.615@PAGE
Lloh1039:
	add	x8, x8, l__unnamed_cfstring_.615@PAGEOFF
	str	x0, [sp, #808]
	str	x20, [sp, #816]
Lloh1040:
	adrp	x9, l__unnamed_cfstring_.612@PAGE
Lloh1041:
	add	x9, x9, l__unnamed_cfstring_.612@PAGEOFF
	str	x8, [sp, #768]
	str	x9, [sp, #776]
Lloh1042:
	adrp	x8, l__unnamed_cfstring_.72@PAGE
Lloh1043:
	add	x8, x8, l__unnamed_cfstring_.72@PAGEOFF
	str	x8, [sp, #784]
Lloh1044:
	adrp	x8, l__unnamed_cfstring_.69@PAGE
Lloh1045:
	add	x8, x8, l__unnamed_cfstring_.69@PAGEOFF
	str	x20, [sp, #824]
	str	x8, [sp, #832]
Lloh1046:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1047:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Lloh1048:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh1049:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Ltmp1077:
	add	x2, sp, #792
	add	x3, sp, #744
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]                  ; 8-byte Folded Spill
Ltmp1078:
; %bb.520:
Ltmp1080:
	mov	x0, x21
	bl	_objc_release
Ltmp1081:
; %bb.521:
Ltmp1082:
	mov	x0, x20
	bl	_objc_release
Ltmp1083:
; %bb.522:
Ltmp1084:
	mov	x0, x19
	bl	_objc_release
Ltmp1085:
; %bb.523:
	bl	_objc_end_catch
	b	LBB9_496
LBB9_524:
Ltmp1079:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB9_526
LBB9_525:
Ltmp1094:
	mov	x19, x0
LBB9_526:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh114, Lloh115, Lloh116
	.loh AdrpLdrGot	Lloh119, Lloh120
	.loh AdrpLdrGot	Lloh117, Lloh118
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpAdd	Lloh127, Lloh128
	.loh AdrpAdd	Lloh131, Lloh132
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpAdrp	Lloh137, Lloh139
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpAdrp	Lloh135, Lloh137
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpLdr	Lloh141, Lloh142
	.loh AdrpAdd	Lloh145, Lloh146
	.loh AdrpLdr	Lloh143, Lloh144
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpLdrGot	Lloh151, Lloh152
	.loh AdrpLdrGot	Lloh153, Lloh154
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpLdr	Lloh159, Lloh160
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdd	Lloh173, Lloh174
	.loh AdrpAdd	Lloh175, Lloh176
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpAdd	Lloh179, Lloh180
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpAdrp	Lloh201, Lloh203
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpAdrp	Lloh197, Lloh199
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpAdrp	Lloh193, Lloh195
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpAdrp	Lloh189, Lloh191
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpAdrp	Lloh185, Lloh187
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpAdrp	Lloh181, Lloh183
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpAdd	Lloh209, Lloh210
	.loh AdrpLdrGot	Lloh207, Lloh208
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpAdd	Lloh211, Lloh212
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpAdd	Lloh215, Lloh216
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpAdrp	Lloh221, Lloh222
	.loh AdrpAdrp	Lloh219, Lloh221
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpAdd	Lloh224, Lloh225
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpAdd	Lloh230, Lloh231
	.loh AdrpAdrp	Lloh232, Lloh234
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpAdd	Lloh235, Lloh236
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpAdrp	Lloh237, Lloh239
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpAdd	Lloh242, Lloh243
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdrGotLdr	Lloh244, Lloh245, Lloh248
	.loh AdrpAdd	Lloh251, Lloh252
	.loh AdrpAdd	Lloh255, Lloh256
	.loh AdrpAdd	Lloh253, Lloh254
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpAdd	Lloh259, Lloh260
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpAdd	Lloh263, Lloh264
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpAdd	Lloh267, Lloh268
	.loh AdrpAdd	Lloh269, Lloh270
	.loh AdrpLdr	Lloh271, Lloh272
	.loh AdrpAdd	Lloh273, Lloh274
	.loh AdrpLdr	Lloh275, Lloh276
	.loh AdrpAdd	Lloh277, Lloh278
	.loh AdrpLdr	Lloh281, Lloh282
	.loh AdrpAdd	Lloh279, Lloh280
	.loh AdrpLdr	Lloh285, Lloh286
	.loh AdrpAdd	Lloh283, Lloh284
	.loh AdrpLdr	Lloh289, Lloh290
	.loh AdrpAdd	Lloh287, Lloh288
	.loh AdrpLdr	Lloh293, Lloh294
	.loh AdrpAdd	Lloh291, Lloh292
	.loh AdrpLdr	Lloh299, Lloh300
	.loh AdrpAdrp	Lloh297, Lloh299
	.loh AdrpLdr	Lloh297, Lloh298
	.loh AdrpAdd	Lloh295, Lloh296
	.loh AdrpLdr	Lloh305, Lloh306
	.loh AdrpAdrp	Lloh303, Lloh305
	.loh AdrpLdr	Lloh303, Lloh304
	.loh AdrpAdd	Lloh301, Lloh302
	.loh AdrpLdr	Lloh309, Lloh310
	.loh AdrpAdd	Lloh307, Lloh308
	.loh AdrpLdr	Lloh313, Lloh314
	.loh AdrpAdd	Lloh311, Lloh312
	.loh AdrpLdr	Lloh317, Lloh318
	.loh AdrpAdd	Lloh315, Lloh316
	.loh AdrpAdd	Lloh323, Lloh324
	.loh AdrpAdrp	Lloh321, Lloh323
	.loh AdrpLdr	Lloh321, Lloh322
	.loh AdrpAdd	Lloh319, Lloh320
	.loh AdrpAdrp	Lloh327, Lloh329
	.loh AdrpLdr	Lloh327, Lloh328
	.loh AdrpAdd	Lloh325, Lloh326
	.loh AdrpAdrp	Lloh332, Lloh334
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpLdr	Lloh337, Lloh338
	.loh AdrpAdd	Lloh335, Lloh336
	.loh AdrpAdd	Lloh343, Lloh344
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpAdrp	Lloh339, Lloh341
	.loh AdrpLdr	Lloh339, Lloh340
	.loh AdrpAdd	Lloh345, Lloh346
	.loh AdrpAdd	Lloh351, Lloh352
	.loh AdrpAdrp	Lloh349, Lloh351
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpAdd	Lloh347, Lloh348
	.loh AdrpAdd	Lloh357, Lloh358
	.loh AdrpLdr	Lloh355, Lloh356
	.loh AdrpAdrp	Lloh353, Lloh355
	.loh AdrpLdr	Lloh353, Lloh354
	.loh AdrpLdr	Lloh363, Lloh364
	.loh AdrpAdrp	Lloh361, Lloh363
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpAdd	Lloh359, Lloh360
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpAdrp	Lloh367, Lloh369
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpAdd	Lloh365, Lloh366
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpAdrp	Lloh373, Lloh375
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpAdd	Lloh371, Lloh372
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpAdrp	Lloh379, Lloh381
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpAdd	Lloh377, Lloh378
	.loh AdrpLdr	Lloh387, Lloh388
	.loh AdrpAdrp	Lloh385, Lloh387
	.loh AdrpLdr	Lloh385, Lloh386
	.loh AdrpAdd	Lloh383, Lloh384
	.loh AdrpAdrp	Lloh393, Lloh395
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpAdd	Lloh391, Lloh392
	.loh AdrpAdd	Lloh389, Lloh390
	.loh AdrpAdrp	Lloh398, Lloh400
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpAdd	Lloh396, Lloh397
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpAdrp	Lloh401, Lloh403
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpAdrp	Lloh407, Lloh409
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpAdd	Lloh405, Lloh406
	.loh AdrpLdr	Lloh416, Lloh417
	.loh AdrpAdd	Lloh414, Lloh415
	.loh AdrpLdr	Lloh412, Lloh413
	.loh AdrpAdd	Lloh410, Lloh411
	.loh AdrpAdd	Lloh418, Lloh419
	.loh AdrpLdr	Lloh420, Lloh421
	.loh AdrpLdr	Lloh422, Lloh423
	.loh AdrpAdd	Lloh424, Lloh425
	.loh AdrpLdr	Lloh426, Lloh427
	.loh AdrpAdd	Lloh428, Lloh429
	.loh AdrpAdrp	Lloh430, Lloh432
	.loh AdrpLdr	Lloh430, Lloh431
	.loh AdrpAdd	Lloh433, Lloh434
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpAdd	Lloh437, Lloh438
	.loh AdrpLdr	Lloh443, Lloh444
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpLdr	Lloh439, Lloh440
	.loh AdrpAdd	Lloh445, Lloh446
	.loh AdrpLdr	Lloh449, Lloh450
	.loh AdrpAdd	Lloh447, Lloh448
	.loh AdrpLdr	Lloh453, Lloh454
	.loh AdrpAdd	Lloh451, Lloh452
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpAdd	Lloh457, Lloh458
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpAdrp	Lloh459, Lloh461
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdrp	Lloh463, Lloh465
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpAdd	Lloh469, Lloh470
	.loh AdrpAdd	Lloh473, Lloh474
	.loh AdrpAdrp	Lloh471, Lloh473
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpAdd	Lloh477, Lloh478
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpAdd	Lloh485, Lloh486
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdd	Lloh487, Lloh488
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpAdd	Lloh491, Lloh492
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpAdd	Lloh497, Lloh498
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpAdd	Lloh503, Lloh504
	.loh AdrpLdr	Lloh509, Lloh510
	.loh AdrpAdd	Lloh507, Lloh508
	.loh AdrpLdr	Lloh511, Lloh512
	.loh AdrpAdd	Lloh513, Lloh514
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpLdr	Lloh519, Lloh520
	.loh AdrpAdd	Lloh517, Lloh518
	.loh AdrpLdr	Lloh525, Lloh526
	.loh AdrpAdrp	Lloh523, Lloh525
	.loh AdrpLdr	Lloh523, Lloh524
	.loh AdrpAdd	Lloh521, Lloh522
	.loh AdrpLdr	Lloh529, Lloh530
	.loh AdrpAdd	Lloh527, Lloh528
	.loh AdrpAdd	Lloh533, Lloh534
	.loh AdrpAdd	Lloh531, Lloh532
	.loh AdrpAdd	Lloh543, Lloh544
	.loh AdrpAdd	Lloh541, Lloh542
	.loh AdrpAdd	Lloh539, Lloh540
	.loh AdrpAdd	Lloh537, Lloh538
	.loh AdrpAdd	Lloh535, Lloh536
	.loh AdrpAdd	Lloh551, Lloh552
	.loh AdrpAdd	Lloh549, Lloh550
	.loh AdrpAdd	Lloh547, Lloh548
	.loh AdrpAdd	Lloh545, Lloh546
	.loh AdrpAdd	Lloh553, Lloh554
	.loh AdrpAdd	Lloh555, Lloh556
	.loh AdrpLdr	Lloh557, Lloh558
	.loh AdrpAdd	Lloh559, Lloh560
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpAdd	Lloh565, Lloh566
	.loh AdrpLdr	Lloh571, Lloh572
	.loh AdrpAdd	Lloh569, Lloh570
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpLdr	Lloh581, Lloh582
	.loh AdrpAdd	Lloh579, Lloh580
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpAdd	Lloh583, Lloh584
	.loh AdrpLdr	Lloh589, Lloh590
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpLdr	Lloh593, Lloh594
	.loh AdrpAdd	Lloh591, Lloh592
	.loh AdrpLdr	Lloh597, Lloh598
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpLdr	Lloh603, Lloh604
	.loh AdrpAdd	Lloh601, Lloh602
	.loh AdrpAdrp	Lloh599, Lloh601
	.loh AdrpLdr	Lloh599, Lloh600
	.loh AdrpLdr	Lloh607, Lloh608
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpAdd	Lloh613, Lloh614
	.loh AdrpAdd	Lloh611, Lloh612
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpAdd	Lloh623, Lloh624
	.loh AdrpAdd	Lloh621, Lloh622
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdd	Lloh617, Lloh618
	.loh AdrpAdd	Lloh615, Lloh616
	.loh AdrpAdd	Lloh627, Lloh628
	.loh AdrpAdd	Lloh629, Lloh630
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpAdd	Lloh635, Lloh636
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpLdr	Lloh643, Lloh644
	.loh AdrpAdd	Lloh641, Lloh642
	.loh AdrpLdr	Lloh649, Lloh650
	.loh AdrpAdrp	Lloh647, Lloh649
	.loh AdrpLdr	Lloh647, Lloh648
	.loh AdrpAdd	Lloh645, Lloh646
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpAdd	Lloh651, Lloh652
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpAdd	Lloh655, Lloh656
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpAdd	Lloh659, Lloh660
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpAdd	Lloh663, Lloh664
	.loh AdrpAdd	Lloh667, Lloh668
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpAdd	Lloh673, Lloh674
	.loh AdrpAdd	Lloh671, Lloh672
	.loh AdrpAdd	Lloh677, Lloh678
	.loh AdrpAdd	Lloh675, Lloh676
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpAdd	Lloh679, Lloh680
	.loh AdrpLdr	Lloh685, Lloh686
	.loh AdrpAdd	Lloh683, Lloh684
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpAdd	Lloh687, Lloh688
	.loh AdrpLdr	Lloh693, Lloh694
	.loh AdrpAdd	Lloh691, Lloh692
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpAdd	Lloh695, Lloh696
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdd	Lloh717, Lloh718
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpAdd	Lloh707, Lloh708
	.loh AdrpAdd	Lloh705, Lloh706
	.loh AdrpAdd	Lloh703, Lloh704
	.loh AdrpAdd	Lloh701, Lloh702
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpAdd	Lloh721, Lloh722
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpAdd	Lloh725, Lloh726
	.loh AdrpAdd	Lloh727, Lloh728
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpAdd	Lloh731, Lloh732
	.loh AdrpAdd	Lloh733, Lloh734
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpAdd	Lloh739, Lloh740
	.loh AdrpAdd	Lloh741, Lloh742
	.loh AdrpAdd	Lloh743, Lloh744
	.loh AdrpAdd	Lloh745, Lloh746
	.loh AdrpAdd	Lloh747, Lloh748
	.loh AdrpAdd	Lloh749, Lloh750
	.loh AdrpAdd	Lloh751, Lloh752
	.loh AdrpLdr	Lloh753, Lloh754
	.loh AdrpAdd	Lloh755, Lloh756
	.loh AdrpAdd	Lloh757, Lloh758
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
	.loh AdrpAdd	Lloh791, Lloh792
	.loh AdrpAdd	Lloh793, Lloh794
	.loh AdrpAdd	Lloh795, Lloh796
	.loh AdrpAdd	Lloh797, Lloh798
	.loh AdrpAdd	Lloh799, Lloh800
	.loh AdrpAdd	Lloh801, Lloh802
	.loh AdrpAdd	Lloh803, Lloh804
	.loh AdrpAdd	Lloh805, Lloh806
	.loh AdrpAdd	Lloh807, Lloh808
	.loh AdrpLdr	Lloh815, Lloh816
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpAdd	Lloh811, Lloh812
	.loh AdrpAdd	Lloh809, Lloh810
	.loh AdrpAdd	Lloh817, Lloh818
	.loh AdrpAdd	Lloh819, Lloh820
	.loh AdrpAdd	Lloh821, Lloh822
	.loh AdrpAdd	Lloh823, Lloh824
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpLdr	Lloh827, Lloh828
	.loh AdrpAdd	Lloh829, Lloh830
	.loh AdrpLdr	Lloh831, Lloh832
	.loh AdrpLdr	Lloh833, Lloh834
	.loh AdrpLdrGot	Lloh835, Lloh836
	.loh AdrpAdd	Lloh837, Lloh838
	.loh AdrpAdd	Lloh843, Lloh844
	.loh AdrpLdrGot	Lloh841, Lloh842
	.loh AdrpLdr	Lloh839, Lloh840
	.loh AdrpAdrp	Lloh847, Lloh849
	.loh AdrpLdr	Lloh847, Lloh848
	.loh AdrpAdd	Lloh845, Lloh846
	.loh AdrpLdr	Lloh854, Lloh855
	.loh AdrpAdrp	Lloh852, Lloh854
	.loh AdrpLdr	Lloh852, Lloh853
	.loh AdrpAdd	Lloh850, Lloh851
	.loh AdrpLdr	Lloh860, Lloh861
	.loh AdrpAdrp	Lloh858, Lloh860
	.loh AdrpLdr	Lloh858, Lloh859
	.loh AdrpAdd	Lloh856, Lloh857
	.loh AdrpLdr	Lloh862, Lloh863
	.loh AdrpAdd	Lloh864, Lloh865
	.loh AdrpAdrp	Lloh868, Lloh870
	.loh AdrpLdr	Lloh868, Lloh869
	.loh AdrpAdd	Lloh866, Lloh867
	.loh AdrpLdr	Lloh873, Lloh874
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpLdr	Lloh877, Lloh878
	.loh AdrpAdd	Lloh875, Lloh876
	.loh AdrpLdr	Lloh881, Lloh882
	.loh AdrpAdd	Lloh879, Lloh880
	.loh AdrpLdr	Lloh885, Lloh886
	.loh AdrpAdd	Lloh883, Lloh884
	.loh AdrpAdd	Lloh887, Lloh888
	.loh AdrpLdr	Lloh889, Lloh890
	.loh AdrpAdd	Lloh891, Lloh892
	.loh AdrpAdd	Lloh893, Lloh894
	.loh AdrpAdd	Lloh897, Lloh898
	.loh AdrpAdd	Lloh895, Lloh896
	.loh AdrpAdd	Lloh901, Lloh902
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpAdd	Lloh907, Lloh908
	.loh AdrpAdd	Lloh905, Lloh906
	.loh AdrpLdr	Lloh903, Lloh904
	.loh AdrpAdd	Lloh913, Lloh914
	.loh AdrpAdd	Lloh911, Lloh912
	.loh AdrpLdr	Lloh909, Lloh910
	.loh AdrpLdr	Lloh917, Lloh918
	.loh AdrpAdrp	Lloh915, Lloh917
	.loh AdrpLdr	Lloh915, Lloh916
	.loh AdrpAdd	Lloh919, Lloh920
	.loh AdrpLdr	Lloh923, Lloh924
	.loh AdrpAdrp	Lloh921, Lloh923
	.loh AdrpLdr	Lloh921, Lloh922
	.loh AdrpAdd	Lloh925, Lloh926
	.loh AdrpAdd	Lloh931, Lloh932
	.loh AdrpAdd	Lloh929, Lloh930
	.loh AdrpLdr	Lloh927, Lloh928
	.loh AdrpLdr	Lloh937, Lloh938
	.loh AdrpAdrp	Lloh935, Lloh937
	.loh AdrpLdr	Lloh935, Lloh936
	.loh AdrpAdd	Lloh933, Lloh934
	.loh AdrpLdr	Lloh949, Lloh950
	.loh AdrpAdrp	Lloh947, Lloh949
	.loh AdrpLdr	Lloh947, Lloh948
	.loh AdrpAdd	Lloh945, Lloh946
	.loh AdrpAdd	Lloh943, Lloh944
	.loh AdrpLdr	Lloh941, Lloh942
	.loh AdrpAdd	Lloh939, Lloh940
	.loh AdrpLdr	Lloh955, Lloh956
	.loh AdrpAdrp	Lloh953, Lloh955
	.loh AdrpLdr	Lloh953, Lloh954
	.loh AdrpAdd	Lloh951, Lloh952
	.loh AdrpLdr	Lloh959, Lloh960
	.loh AdrpAdd	Lloh957, Lloh958
	.loh AdrpLdr	Lloh963, Lloh964
	.loh AdrpAdd	Lloh961, Lloh962
	.loh AdrpAdrp	Lloh967, Lloh969
	.loh AdrpLdr	Lloh967, Lloh968
	.loh AdrpAdd	Lloh965, Lloh966
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpAdrp	Lloh972, Lloh974
	.loh AdrpLdr	Lloh972, Lloh973
	.loh AdrpAdd	Lloh970, Lloh971
	.loh AdrpLdr	Lloh980, Lloh981
	.loh AdrpAdrp	Lloh978, Lloh980
	.loh AdrpLdr	Lloh978, Lloh979
	.loh AdrpAdd	Lloh976, Lloh977
	.loh AdrpLdr	Lloh986, Lloh987
	.loh AdrpAdrp	Lloh984, Lloh986
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpAdd	Lloh982, Lloh983
	.loh AdrpLdr	Lloh992, Lloh993
	.loh AdrpAdrp	Lloh990, Lloh992
	.loh AdrpLdr	Lloh990, Lloh991
	.loh AdrpAdd	Lloh988, Lloh989
	.loh AdrpLdr	Lloh998, Lloh999
	.loh AdrpAdrp	Lloh996, Lloh998
	.loh AdrpLdr	Lloh996, Lloh997
	.loh AdrpAdd	Lloh994, Lloh995
	.loh AdrpLdr	Lloh1000, Lloh1001
	.loh AdrpAdd	Lloh1002, Lloh1003
	.loh AdrpAdd	Lloh1006, Lloh1007
	.loh AdrpAdd	Lloh1004, Lloh1005
	.loh AdrpAdd	Lloh1010, Lloh1011
	.loh AdrpLdr	Lloh1008, Lloh1009
	.loh AdrpAdd	Lloh1012, Lloh1013
	.loh AdrpLdrGotLdr	Lloh1014, Lloh1015, Lloh1016
	.loh AdrpAdd	Lloh1021, Lloh1022
	.loh AdrpLdr	Lloh1019, Lloh1020
	.loh AdrpAdrp	Lloh1017, Lloh1019
	.loh AdrpLdr	Lloh1017, Lloh1018
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpAdrp	Lloh1035, Lloh1036
	.loh AdrpAdrp	Lloh1033, Lloh1035
	.loh AdrpLdr	Lloh1033, Lloh1034
	.loh AdrpAdd	Lloh1031, Lloh1032
	.loh AdrpAdd	Lloh1029, Lloh1030
	.loh AdrpAdd	Lloh1027, Lloh1028
	.loh AdrpLdrGot	Lloh1025, Lloh1026
	.loh AdrpAdd	Lloh1023, Lloh1024
	.loh AdrpLdr	Lloh1048, Lloh1049
	.loh AdrpAdrp	Lloh1046, Lloh1048
	.loh AdrpLdr	Lloh1046, Lloh1047
	.loh AdrpAdd	Lloh1044, Lloh1045
	.loh AdrpAdd	Lloh1042, Lloh1043
	.loh AdrpAdd	Lloh1040, Lloh1041
	.loh AdrpAdd	Lloh1038, Lloh1039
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
	.uleb128 Ltmp149-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp156-Ltmp149                ;   Call between Ltmp149 and Ltmp156
	.uleb128 Ltmp157-Lfunc_begin9           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp158-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp161-Ltmp158                ;   Call between Ltmp158 and Ltmp161
	.uleb128 Ltmp162-Lfunc_begin9           ;     jumps to Ltmp162
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp163-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp166-Ltmp163                ;   Call between Ltmp163 and Ltmp166
	.uleb128 Ltmp167-Lfunc_begin9           ;     jumps to Ltmp167
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp168-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp169-Ltmp168                ;   Call between Ltmp168 and Ltmp169
	.uleb128 Ltmp170-Lfunc_begin9           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp172-Ltmp171                ;   Call between Ltmp171 and Ltmp172
	.uleb128 Ltmp173-Lfunc_begin9           ;     jumps to Ltmp173
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp174-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp175-Ltmp174                ;   Call between Ltmp174 and Ltmp175
	.uleb128 Ltmp176-Lfunc_begin9           ;     jumps to Ltmp176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp177-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp184-Ltmp177                ;   Call between Ltmp177 and Ltmp184
	.uleb128 Ltmp185-Lfunc_begin9           ;     jumps to Ltmp185
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp186-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp187-Ltmp186                ;   Call between Ltmp186 and Ltmp187
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp188-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp197-Ltmp188                ;   Call between Ltmp188 and Ltmp197
	.uleb128 Ltmp198-Lfunc_begin9           ;     jumps to Ltmp198
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Ltmp202-Ltmp199                ;   Call between Ltmp199 and Ltmp202
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp203-Lfunc_begin9           ; >> Call Site 11 <<
	.uleb128 Ltmp212-Ltmp203                ;   Call between Ltmp203 and Ltmp212
	.uleb128 Ltmp213-Lfunc_begin9           ;     jumps to Ltmp213
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp214-Lfunc_begin9           ; >> Call Site 12 <<
	.uleb128 Ltmp217-Ltmp214                ;   Call between Ltmp214 and Ltmp217
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp218-Lfunc_begin9           ; >> Call Site 13 <<
	.uleb128 Ltmp227-Ltmp218                ;   Call between Ltmp218 and Ltmp227
	.uleb128 Ltmp228-Lfunc_begin9           ;     jumps to Ltmp228
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp229-Lfunc_begin9           ; >> Call Site 14 <<
	.uleb128 Ltmp240-Ltmp229                ;   Call between Ltmp229 and Ltmp240
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp241-Lfunc_begin9           ; >> Call Site 15 <<
	.uleb128 Ltmp242-Ltmp241                ;   Call between Ltmp241 and Ltmp242
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp243-Lfunc_begin9           ; >> Call Site 16 <<
	.uleb128 Ltmp246-Ltmp243                ;   Call between Ltmp243 and Ltmp246
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp247-Lfunc_begin9           ; >> Call Site 17 <<
	.uleb128 Ltmp248-Ltmp247                ;   Call between Ltmp247 and Ltmp248
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin9           ; >> Call Site 18 <<
	.uleb128 Ltmp252-Ltmp249                ;   Call between Ltmp249 and Ltmp252
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp253-Lfunc_begin9           ; >> Call Site 19 <<
	.uleb128 Ltmp254-Ltmp253                ;   Call between Ltmp253 and Ltmp254
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp255-Lfunc_begin9           ; >> Call Site 20 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp259-Lfunc_begin9           ; >> Call Site 21 <<
	.uleb128 Ltmp260-Ltmp259                ;   Call between Ltmp259 and Ltmp260
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin9           ; >> Call Site 22 <<
	.uleb128 Ltmp264-Ltmp261                ;   Call between Ltmp261 and Ltmp264
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp265-Lfunc_begin9           ; >> Call Site 23 <<
	.uleb128 Ltmp266-Ltmp265                ;   Call between Ltmp265 and Ltmp266
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp267-Lfunc_begin9           ; >> Call Site 24 <<
	.uleb128 Ltmp272-Ltmp267                ;   Call between Ltmp267 and Ltmp272
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp273-Lfunc_begin9           ; >> Call Site 25 <<
	.uleb128 Ltmp274-Ltmp273                ;   Call between Ltmp273 and Ltmp274
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp275-Lfunc_begin9           ; >> Call Site 26 <<
	.uleb128 Ltmp278-Ltmp275                ;   Call between Ltmp275 and Ltmp278
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp279-Lfunc_begin9           ; >> Call Site 27 <<
	.uleb128 Ltmp280-Ltmp279                ;   Call between Ltmp279 and Ltmp280
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp281-Lfunc_begin9           ; >> Call Site 28 <<
	.uleb128 Ltmp286-Ltmp281                ;   Call between Ltmp281 and Ltmp286
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp287-Lfunc_begin9           ; >> Call Site 29 <<
	.uleb128 Ltmp288-Ltmp287                ;   Call between Ltmp287 and Ltmp288
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin9           ; >> Call Site 30 <<
	.uleb128 Ltmp292-Ltmp289                ;   Call between Ltmp289 and Ltmp292
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp293-Lfunc_begin9           ; >> Call Site 31 <<
	.uleb128 Ltmp294-Ltmp293                ;   Call between Ltmp293 and Ltmp294
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp295-Lfunc_begin9           ; >> Call Site 32 <<
	.uleb128 Ltmp298-Ltmp295                ;   Call between Ltmp295 and Ltmp298
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp299-Lfunc_begin9           ; >> Call Site 33 <<
	.uleb128 Ltmp300-Ltmp299                ;   Call between Ltmp299 and Ltmp300
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp301-Lfunc_begin9           ; >> Call Site 34 <<
	.uleb128 Ltmp350-Ltmp301                ;   Call between Ltmp301 and Ltmp350
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp351-Lfunc_begin9           ; >> Call Site 35 <<
	.uleb128 Ltmp398-Ltmp351                ;   Call between Ltmp351 and Ltmp398
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp399-Lfunc_begin9           ; >> Call Site 36 <<
	.uleb128 Ltmp404-Ltmp399                ;   Call between Ltmp399 and Ltmp404
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp405-Lfunc_begin9           ; >> Call Site 37 <<
	.uleb128 Ltmp406-Ltmp405                ;   Call between Ltmp405 and Ltmp406
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp407-Lfunc_begin9           ; >> Call Site 38 <<
	.uleb128 Ltmp410-Ltmp407                ;   Call between Ltmp407 and Ltmp410
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp411-Lfunc_begin9           ; >> Call Site 39 <<
	.uleb128 Ltmp412-Ltmp411                ;   Call between Ltmp411 and Ltmp412
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp413-Lfunc_begin9           ; >> Call Site 40 <<
	.uleb128 Ltmp416-Ltmp413                ;   Call between Ltmp413 and Ltmp416
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp417-Lfunc_begin9           ; >> Call Site 41 <<
	.uleb128 Ltmp418-Ltmp417                ;   Call between Ltmp417 and Ltmp418
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp419-Lfunc_begin9           ; >> Call Site 42 <<
	.uleb128 Ltmp422-Ltmp419                ;   Call between Ltmp419 and Ltmp422
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp423-Lfunc_begin9           ; >> Call Site 43 <<
	.uleb128 Ltmp424-Ltmp423                ;   Call between Ltmp423 and Ltmp424
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp425-Lfunc_begin9           ; >> Call Site 44 <<
	.uleb128 Ltmp428-Ltmp425                ;   Call between Ltmp425 and Ltmp428
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp429-Lfunc_begin9           ; >> Call Site 45 <<
	.uleb128 Ltmp430-Ltmp429                ;   Call between Ltmp429 and Ltmp430
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp431-Lfunc_begin9           ; >> Call Site 46 <<
	.uleb128 Ltmp438-Ltmp431                ;   Call between Ltmp431 and Ltmp438
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp439-Lfunc_begin9           ; >> Call Site 47 <<
	.uleb128 Ltmp444-Ltmp439                ;   Call between Ltmp439 and Ltmp444
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp445-Lfunc_begin9           ; >> Call Site 48 <<
	.uleb128 Ltmp452-Ltmp445                ;   Call between Ltmp445 and Ltmp452
	.uleb128 Ltmp453-Lfunc_begin9           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp454-Lfunc_begin9           ; >> Call Site 49 <<
	.uleb128 Ltmp459-Ltmp454                ;   Call between Ltmp454 and Ltmp459
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp460-Lfunc_begin9           ; >> Call Site 50 <<
	.uleb128 Ltmp533-Ltmp460                ;   Call between Ltmp460 and Ltmp533
	.uleb128 Ltmp534-Lfunc_begin9           ;     jumps to Ltmp534
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp535-Lfunc_begin9           ; >> Call Site 51 <<
	.uleb128 Ltmp602-Ltmp535                ;   Call between Ltmp535 and Ltmp602
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp603-Lfunc_begin9           ; >> Call Site 52 <<
	.uleb128 Ltmp628-Ltmp603                ;   Call between Ltmp603 and Ltmp628
	.uleb128 Ltmp873-Lfunc_begin9           ;     jumps to Ltmp873
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp629-Lfunc_begin9           ; >> Call Site 53 <<
	.uleb128 Ltmp648-Ltmp629                ;   Call between Ltmp629 and Ltmp648
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp649-Lfunc_begin9           ; >> Call Site 54 <<
	.uleb128 Ltmp698-Ltmp649                ;   Call between Ltmp649 and Ltmp698
	.uleb128 Ltmp873-Lfunc_begin9           ;     jumps to Ltmp873
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp699-Lfunc_begin9           ; >> Call Site 55 <<
	.uleb128 Ltmp738-Ltmp699                ;   Call between Ltmp699 and Ltmp738
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp739-Lfunc_begin9           ; >> Call Site 56 <<
	.uleb128 Ltmp772-Ltmp739                ;   Call between Ltmp739 and Ltmp772
	.uleb128 Ltmp873-Lfunc_begin9           ;     jumps to Ltmp873
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp773-Lfunc_begin9           ; >> Call Site 57 <<
	.uleb128 Ltmp804-Ltmp773                ;   Call between Ltmp773 and Ltmp804
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp805-Lfunc_begin9           ; >> Call Site 58 <<
	.uleb128 Ltmp872-Ltmp805                ;   Call between Ltmp805 and Ltmp872
	.uleb128 Ltmp873-Lfunc_begin9           ;     jumps to Ltmp873
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp874-Lfunc_begin9           ; >> Call Site 59 <<
	.uleb128 Ltmp939-Ltmp874                ;   Call between Ltmp874 and Ltmp939
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp940-Lfunc_begin9           ; >> Call Site 60 <<
	.uleb128 Ltmp955-Ltmp940                ;   Call between Ltmp940 and Ltmp955
	.uleb128 Ltmp1072-Lfunc_begin9          ;     jumps to Ltmp1072
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp956-Lfunc_begin9           ; >> Call Site 61 <<
	.uleb128 Ltmp963-Ltmp956                ;   Call between Ltmp956 and Ltmp963
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp964-Lfunc_begin9           ; >> Call Site 62 <<
	.uleb128 Ltmp975-Ltmp964                ;   Call between Ltmp964 and Ltmp975
	.uleb128 Ltmp1072-Lfunc_begin9          ;     jumps to Ltmp1072
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp976-Lfunc_begin9           ; >> Call Site 63 <<
	.uleb128 Ltmp985-Ltmp976                ;   Call between Ltmp976 and Ltmp985
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp986-Lfunc_begin9           ; >> Call Site 64 <<
	.uleb128 Ltmp989-Ltmp986                ;   Call between Ltmp986 and Ltmp989
	.uleb128 Ltmp1072-Lfunc_begin9          ;     jumps to Ltmp1072
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp990-Lfunc_begin9           ; >> Call Site 65 <<
	.uleb128 Ltmp991-Ltmp990                ;   Call between Ltmp990 and Ltmp991
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp992-Lfunc_begin9           ; >> Call Site 66 <<
	.uleb128 Ltmp1005-Ltmp992               ;   Call between Ltmp992 and Ltmp1005
	.uleb128 Ltmp1072-Lfunc_begin9          ;     jumps to Ltmp1072
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1006-Lfunc_begin9          ; >> Call Site 67 <<
	.uleb128 Ltmp1007-Ltmp1006              ;   Call between Ltmp1006 and Ltmp1007
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1008-Lfunc_begin9          ; >> Call Site 68 <<
	.uleb128 Ltmp1011-Ltmp1008              ;   Call between Ltmp1008 and Ltmp1011
	.uleb128 Ltmp1072-Lfunc_begin9          ;     jumps to Ltmp1072
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1012-Lfunc_begin9          ; >> Call Site 69 <<
	.uleb128 Ltmp1013-Ltmp1012              ;   Call between Ltmp1012 and Ltmp1013
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1014-Lfunc_begin9          ; >> Call Site 70 <<
	.uleb128 Ltmp1041-Ltmp1014              ;   Call between Ltmp1014 and Ltmp1041
	.uleb128 Ltmp1072-Lfunc_begin9          ;     jumps to Ltmp1072
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1042-Lfunc_begin9          ; >> Call Site 71 <<
	.uleb128 Ltmp1065-Ltmp1042              ;   Call between Ltmp1042 and Ltmp1065
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1066-Lfunc_begin9          ; >> Call Site 72 <<
	.uleb128 Ltmp1071-Ltmp1066              ;   Call between Ltmp1066 and Ltmp1071
	.uleb128 Ltmp1072-Lfunc_begin9          ;     jumps to Ltmp1072
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1086-Lfunc_begin9          ; >> Call Site 73 <<
	.uleb128 Ltmp1093-Ltmp1086              ;   Call between Ltmp1086 and Ltmp1093
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1093-Lfunc_begin9          ; >> Call Site 74 <<
	.uleb128 Ltmp1073-Ltmp1093              ;   Call between Ltmp1093 and Ltmp1073
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1073-Lfunc_begin9          ; >> Call Site 75 <<
	.uleb128 Ltmp1078-Ltmp1073              ;   Call between Ltmp1073 and Ltmp1078
	.uleb128 Ltmp1079-Lfunc_begin9          ;     jumps to Ltmp1079
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1080-Lfunc_begin9          ; >> Call Site 76 <<
	.uleb128 Ltmp1085-Ltmp1080              ;   Call between Ltmp1080 and Ltmp1085
	.uleb128 Ltmp1094-Lfunc_begin9          ;     jumps to Ltmp1094
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1085-Lfunc_begin9          ; >> Call Site 77 <<
	.uleb128 Lfunc_end9-Ltmp1085            ;   Call between Ltmp1085 and Lfunc_end9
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
Ltmp2273:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2273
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
Lloh1050:
	adrp	x9, _gButtonWindowSBpid@PAGE
Lloh1051:
	adrp	x10, _g_inj_sbpid@GOTPAGE
Lloh1052:
	ldr	x10, [x10, _g_inj_sbpid@GOTPAGEOFF]
Lloh1053:
	ldr	x9, [x9, _gButtonWindowSBpid@PAGEOFF]
Lloh1054:
	ldr	x10, [x10]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	x10, #0, #4, ne
	ccmp	x9, x10, #4, ne
	b.eq	LBB10_6
; %bb.1:
	stp	x9, x10, [sp]
Lloh1055:
	adrp	x0, l__unnamed_cfstring_.1068@PAGE
Lloh1056:
	add	x0, x0, l__unnamed_cfstring_.1068@PAGEOFF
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
Lloh1057:
	adrp	x19, _gLock@PAGE
Lloh1058:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1059:
	adrp	x8, _gShared@PAGE
Lloh1060:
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
Lloh1061:
	adrp	x8, _gPassThrough@PAGE
Lloh1062:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh1063:
	adrp	x0, _gMachine@PAGE
Lloh1064:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh1065:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh1066:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh1067:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Lloh1068:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
	bl	_tsp_remote_reset_state
	bl	_tsp_button_retire
	ldr	x8, [x20, _gButtonWin@PAGEOFF]
LBB10_6:
	cbz	x8, LBB10_13
; %bb.7:
Lloh1069:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1070:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1071:
	ldr	w8, [x8]
Lloh1072:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1073:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1074:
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
Lloh1075:
	adrp	x19, _gLock@PAGE
Lloh1076:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1077:
	adrp	x8, _gShared@PAGE
Lloh1078:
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
Lloh1079:
	adrp	x8, _gPassThrough@PAGE
Lloh1080:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh1081:
	adrp	x0, _gMachine@PAGE
Lloh1082:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh1083:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh1084:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh1085:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	bl	_tsp_remote_reset_state
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2274
	brk	#0xc471
Ltmp2274:
	b	_tsp_button_retire
LBB10_13:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdrGotLdr	Lloh1051, Lloh1052, Lloh1054
	.loh AdrpLdr	Lloh1050, Lloh1053
	.loh AdrpAdd	Lloh1055, Lloh1056
	.loh AdrpAdrp	Lloh1067, Lloh1068
	.loh AdrpAdrp	Lloh1066, Lloh1067
	.loh AdrpAdrp	Lloh1065, Lloh1066
	.loh AdrpAdd	Lloh1063, Lloh1064
	.loh AdrpAdd	Lloh1061, Lloh1062
	.loh AdrpAdd	Lloh1059, Lloh1060
	.loh AdrpAdd	Lloh1057, Lloh1058
	.loh AdrpLdrGotLdr	Lloh1072, Lloh1073, Lloh1074
	.loh AdrpLdrGotLdr	Lloh1069, Lloh1070, Lloh1071
	.loh AdrpAdrp	Lloh1084, Lloh1085
	.loh AdrpAdrp	Lloh1083, Lloh1084
	.loh AdrpAdd	Lloh1081, Lloh1082
	.loh AdrpAdd	Lloh1079, Lloh1080
	.loh AdrpAdd	Lloh1077, Lloh1078
	.loh AdrpAdd	Lloh1075, Lloh1076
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
Lloh1086:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1087:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1088:
	ldr	w8, [x8]
Lloh1089:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1090:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1091:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB11_59
; %bb.1:
Lloh1092:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1069@PAGE
Lloh1093:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1069@PAGEOFF]
Lloh1094:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1071@PAGE
Lloh1095:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1071@PAGEOFF]
Ltmp1095:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1096:
; %bb.2:
	mov	x19, x0
Lloh1096:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1073@PAGE
Lloh1097:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1073@PAGEOFF]
Ltmp1097:
	bl	_objc_msgSend
Ltmp1098:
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
Lloh1098:
	adrp	x8, _gNatW@PAGE
Lloh1099:
	ldr	d8, [x8, _gNatW@PAGEOFF]
Lloh1100:
	adrp	x8, _gNatH@PAGE
Lloh1101:
	ldr	d9, [x8, _gNatH@PAGEOFF]
	b	LBB11_7
LBB11_6:
Lloh1102:
	adrp	x8, lCPI11_0@PAGE
Lloh1103:
	ldr	d8, [x8, lCPI11_0@PAGEOFF]
Lloh1104:
	adrp	x8, lCPI11_1@PAGE
Lloh1105:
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
Lloh1106:
	adrp	x8, _gDetectedRotation@PAGE
Lloh1107:
	ldr	w19, [x8, _gDetectedRotation@PAGEOFF]
	b	LBB11_58
LBB11_10:
	str	d0, [x8, _gLastGeomPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1108:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.1076@PAGE
Lloh1109:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.1076@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.1074@PAGE
	tbnz	w9, #0, LBB11_14
; %bb.11:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1074@PAGEOFF]
Ltmp1100:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1101:
; %bb.12:
	mov	x20, x0
Lloh1110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1078@PAGE
Lloh1111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1078@PAGEOFF]
Ltmp1102:
	bl	_objc_msgSend
Ltmp1103:
; %bb.13:
	mov	x0, x20
	bl	_objc_release
LBB11_14:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1074@PAGEOFF]
Ltmp1105:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1106:
; %bb.15:
	mov	x20, x0
Lloh1112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1080@PAGE
Lloh1113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1080@PAGEOFF]
Ltmp1107:
	bl	_objc_msgSend
Ltmp1108:
; %bb.16:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
LBB11_17:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.1081@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.1081@PAGEOFF]
Lloh1114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGE
Lloh1115:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGEOFF]
Ltmp1110:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1111:
; %bb.18:
	mov	x22, x0
Lloh1116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGE
Lloh1117:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGEOFF]
Ltmp1112:
	bl	_objc_msgSend
Ltmp1113:
; %bb.19:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
LBB11_20:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.1081@PAGEOFF]
Ltmp1115:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1116:
; %bb.21:
	mov	x22, x0
	cbz	x0, LBB11_26
; %bb.22:
Lloh1118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1087@PAGE
Lloh1119:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.1087@PAGEOFF]
Ltmp1117:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1118:
; %bb.23:
	tbz	w0, #0, LBB11_26
; %bb.24:
Ltmp1119:
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1120:
; %bb.25:
	mov	x21, x0
	b	LBB11_27
LBB11_26:
	mov	w21, #0                         ; =0x0
LBB11_27:
	mov	x0, x22
	bl	_objc_release
LBB11_28:
Ltmp1122:
Lloh1120:
	adrp	x0, l__unnamed_cfstring_.1090@PAGE
Lloh1121:
	add	x0, x0, l__unnamed_cfstring_.1090@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1123:
; %bb.29:
	cbz	x0, LBB11_44
; %bb.30:
Ltmp1125:
	bl	_objc_alloc_init
Ltmp1126:
; %bb.31:
	mov	x23, x0
	cbz	x0, LBB11_36
; %bb.32:
Lloh1122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1087@PAGE
Lloh1123:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1087@PAGEOFF]
Ltmp1127:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp1128:
; %bb.33:
	tbz	w0, #0, LBB11_36
; %bb.34:
Ltmp1129:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1130:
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
Ltmp1104:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.39:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_14
LBB11_40:
Ltmp1124:
	b	LBB11_42
LBB11_41:
Ltmp1131:
LBB11_42:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.43:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB11_44:
	mov	w22, #0                         ; =0x0
LBB11_45:
Ltmp1132:
	bl	_tsp_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1133:
; %bb.46:
	mov	x24, x0
	cbz	x0, LBB11_49
; %bb.47:
Lloh1124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1092@PAGE
Lloh1125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1092@PAGEOFF]
Ltmp1134:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1135:
; %bb.48:
	mov	x23, x0
	b	LBB11_50
LBB11_49:
	mov	w23, #0                         ; =0x0
LBB11_50:
	mov	x0, x24
	bl	_objc_release
LBB11_51:
Lloh1126:
	adrp	x8, _gRotRawDevice@PAGE
	str	w19, [x8, _gRotRawDevice@PAGEOFF]
Lloh1127:
	adrp	x8, _gRotRawUI@PAGE
	adrp	x9, _gRotRawScene@PAGE
	str	w20, [x8, _gRotRawUI@PAGEOFF]
	str	w23, [x9, _gRotRawScene@PAGEOFF]
Lloh1128:
	adrp	x8, _gRotRawActive@PAGE
	str	w21, [x8, _gRotRawActive@PAGEOFF]
	adrp	x10, _gRotRawFBS@PAGE
	sub	w9, w21, #1
Lloh1129:
	adrp	x8, l__unnamed_cfstring_.670@PAGE
Lloh1130:
	add	x8, x8, l__unnamed_cfstring_.670@PAGEOFF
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
Lloh1131:
	adrp	x8, l__unnamed_cfstring_.661@PAGE
Lloh1132:
	add	x8, x8, l__unnamed_cfstring_.661@PAGEOFF
	cmp	w9, #4
	b.lo	LBB11_55
; %bb.53:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w22, #1
Lloh1133:
	adrp	x8, l__unnamed_cfstring_.673@PAGE
Lloh1134:
	add	x8, x8, l__unnamed_cfstring_.673@PAGEOFF
	cmp	w9, #4
	b.lo	LBB11_55
; %bb.54:
	ldr	x0, [x21, _gRotationSource@PAGEOFF]
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	sub	w9, w23, #1
Lloh1135:
	adrp	x8, l__unnamed_cfstring_.667@PAGE
Lloh1136:
	add	x8, x8, l__unnamed_cfstring_.667@PAGEOFF
	cmp	w9, #4
	b.hs	LBB11_60
LBB11_55:
Lloh1137:
	adrp	x10, l_switch.table.tsp_refresh_geometry.1337@PAGE
Lloh1138:
	add	x10, x10, l_switch.table.tsp_refresh_geometry.1337@PAGEOFF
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
Lloh1139:
	adrp	x8, _gNatW@PAGE
	str	d8, [x8, _gNatW@PAGEOFF]
Lloh1140:
	adrp	x8, _gNatH@PAGE
	str	d9, [x8, _gNatH@PAGEOFF]
Lloh1141:
	adrp	x8, _gRotation@PAGE
	str	w19, [x8, _gRotation@PAGEOFF]
Lloh1142:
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
Lloh1143:
	adrp	x8, l__unnamed_cfstring_.1095@PAGE
Lloh1144:
	add	x8, x8, l__unnamed_cfstring_.1095@PAGEOFF
	str	x8, [x21, _gRotationSource@PAGEOFF]
	bl	_objc_release
	tbz	w19, #31, LBB11_57
LBB11_62:
	mov	w19, #0                         ; =0x0
Lloh1145:
	adrp	x8, l__unnamed_cfstring_.12@PAGE
Lloh1146:
	add	x8, x8, l__unnamed_cfstring_.12@PAGEOFF
	b	LBB11_56
LBB11_63:
Ltmp1136:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.64:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB11_51
LBB11_65:
Ltmp1121:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.66:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB11_28
LBB11_67:
Ltmp1114:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.68:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB11_20
LBB11_69:
Ltmp1109:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB11_17
LBB11_71:
Ltmp1099:
	cmp	w1, #1
	b.ne	LBB11_73
; %bb.72:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_4
LBB11_73:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1089, Lloh1090, Lloh1091
	.loh AdrpLdrGotLdr	Lloh1086, Lloh1087, Lloh1088
	.loh AdrpLdr	Lloh1094, Lloh1095
	.loh AdrpAdrp	Lloh1092, Lloh1094
	.loh AdrpLdr	Lloh1092, Lloh1093
	.loh AdrpLdr	Lloh1096, Lloh1097
	.loh AdrpLdr	Lloh1100, Lloh1101
	.loh AdrpAdrp	Lloh1098, Lloh1100
	.loh AdrpLdr	Lloh1098, Lloh1099
	.loh AdrpLdr	Lloh1104, Lloh1105
	.loh AdrpAdrp	Lloh1102, Lloh1104
	.loh AdrpLdr	Lloh1102, Lloh1103
	.loh AdrpLdr	Lloh1106, Lloh1107
	.loh AdrpLdr	Lloh1108, Lloh1109
	.loh AdrpLdr	Lloh1110, Lloh1111
	.loh AdrpLdr	Lloh1112, Lloh1113
	.loh AdrpLdr	Lloh1114, Lloh1115
	.loh AdrpLdr	Lloh1116, Lloh1117
	.loh AdrpLdr	Lloh1118, Lloh1119
	.loh AdrpAdd	Lloh1120, Lloh1121
	.loh AdrpLdr	Lloh1122, Lloh1123
	.loh AdrpLdr	Lloh1124, Lloh1125
	.loh AdrpAdd	Lloh1129, Lloh1130
	.loh AdrpAdrp	Lloh1128, Lloh1129
	.loh AdrpAdrp	Lloh1127, Lloh1128
	.loh AdrpAdrp	Lloh1126, Lloh1127
	.loh AdrpAdd	Lloh1131, Lloh1132
	.loh AdrpAdd	Lloh1133, Lloh1134
	.loh AdrpAdd	Lloh1135, Lloh1136
	.loh AdrpAdd	Lloh1137, Lloh1138
	.loh AdrpAdrp	Lloh1141, Lloh1142
	.loh AdrpAdrp	Lloh1140, Lloh1141
	.loh AdrpAdrp	Lloh1139, Lloh1140
	.loh AdrpAdd	Lloh1143, Lloh1144
	.loh AdrpAdd	Lloh1145, Lloh1146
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
	.uleb128 Ltmp1095-Lfunc_begin10         ; >> Call Site 1 <<
	.uleb128 Ltmp1098-Ltmp1095              ;   Call between Ltmp1095 and Ltmp1098
	.uleb128 Ltmp1099-Lfunc_begin10         ;     jumps to Ltmp1099
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1098-Lfunc_begin10         ; >> Call Site 2 <<
	.uleb128 Ltmp1100-Ltmp1098              ;   Call between Ltmp1098 and Ltmp1100
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1100-Lfunc_begin10         ; >> Call Site 3 <<
	.uleb128 Ltmp1103-Ltmp1100              ;   Call between Ltmp1100 and Ltmp1103
	.uleb128 Ltmp1104-Lfunc_begin10         ;     jumps to Ltmp1104
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1103-Lfunc_begin10         ; >> Call Site 4 <<
	.uleb128 Ltmp1105-Ltmp1103              ;   Call between Ltmp1103 and Ltmp1105
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1105-Lfunc_begin10         ; >> Call Site 5 <<
	.uleb128 Ltmp1108-Ltmp1105              ;   Call between Ltmp1105 and Ltmp1108
	.uleb128 Ltmp1109-Lfunc_begin10         ;     jumps to Ltmp1109
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1108-Lfunc_begin10         ; >> Call Site 6 <<
	.uleb128 Ltmp1110-Ltmp1108              ;   Call between Ltmp1108 and Ltmp1110
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1110-Lfunc_begin10         ; >> Call Site 7 <<
	.uleb128 Ltmp1113-Ltmp1110              ;   Call between Ltmp1110 and Ltmp1113
	.uleb128 Ltmp1114-Lfunc_begin10         ;     jumps to Ltmp1114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1113-Lfunc_begin10         ; >> Call Site 8 <<
	.uleb128 Ltmp1115-Ltmp1113              ;   Call between Ltmp1113 and Ltmp1115
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1115-Lfunc_begin10         ; >> Call Site 9 <<
	.uleb128 Ltmp1120-Ltmp1115              ;   Call between Ltmp1115 and Ltmp1120
	.uleb128 Ltmp1121-Lfunc_begin10         ;     jumps to Ltmp1121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1120-Lfunc_begin10         ; >> Call Site 10 <<
	.uleb128 Ltmp1122-Ltmp1120              ;   Call between Ltmp1120 and Ltmp1122
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1122-Lfunc_begin10         ; >> Call Site 11 <<
	.uleb128 Ltmp1123-Ltmp1122              ;   Call between Ltmp1122 and Ltmp1123
	.uleb128 Ltmp1124-Lfunc_begin10         ;     jumps to Ltmp1124
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1125-Lfunc_begin10         ; >> Call Site 12 <<
	.uleb128 Ltmp1130-Ltmp1125              ;   Call between Ltmp1125 and Ltmp1130
	.uleb128 Ltmp1131-Lfunc_begin10         ;     jumps to Ltmp1131
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1130-Lfunc_begin10         ; >> Call Site 13 <<
	.uleb128 Ltmp1132-Ltmp1130              ;   Call between Ltmp1130 and Ltmp1132
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1132-Lfunc_begin10         ; >> Call Site 14 <<
	.uleb128 Ltmp1135-Ltmp1132              ;   Call between Ltmp1132 and Ltmp1135
	.uleb128 Ltmp1136-Lfunc_begin10         ;     jumps to Ltmp1136
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1135-Lfunc_begin10         ; >> Call Site 15 <<
	.uleb128 Lfunc_end10-Ltmp1135           ;   Call between Ltmp1135 and Lfunc_end10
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
Ltmp2275:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2275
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
Lloh1147:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1148:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1149:
	ldr	w8, [x8]
Lloh1150:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1151:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1152:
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
Lloh1153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1073@PAGE
Lloh1154:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1073@PAGEOFF]
Ltmp1137:
	bl	_objc_msgSend
Ltmp1138:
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
Ltmp1139:
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_ti_window_mode
Ltmp1140:
; %bb.6:
	adrp	x8, _gWindowMode@PAGE
	str	w0, [x8, _gWindowMode@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x22, _gWindowModeKnown@PAGEOFF]
Lloh1155:
	adrp	x8, l_.str.1122@PAGE
Lloh1156:
	add	x8, x8, l_.str.1122@PAGEOFF
Lloh1157:
	adrp	x9, l_.str.1121@PAGE
Lloh1158:
	add	x9, x9, l_.str.1121@PAGEOFF
	cmp	w0, #1
	csel	x8, x9, x8, eq
	ldr	d0, [x23, _gNatW@PAGEOFF]
	ldr	d1, [x24, _gNatH@PAGEOFF]
Ltmp1141:
	stp	d0, d1, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh1159:
	adrp	x0, l__unnamed_cfstring_.1120@PAGE
Lloh1160:
	add	x0, x0, l__unnamed_cfstring_.1120@PAGEOFF
	bl	_rl_log
Ltmp1142:
LBB12_7:
	stp	xzr, xzr, [sp, #64]
	adrp	x22, _gRotation@PAGE
	ldr	w0, [x22, _gRotation@PAGEOFF]
	adrp	x24, _gNatW@PAGE
	ldr	d0, [x24, _gNatW@PAGEOFF]
	adrp	x23, _gNatH@PAGE
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp1144:
	add	x1, sp, #72
	add	x2, sp, #64
	bl	_ti_logical_size
Ltmp1145:
; %bb.8:
Lloh1161:
	adrp	x8, _gCfg@PAGE
Lloh1162:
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
Ltmp1149:
	add	x1, sp, #56
	add	x2, sp, #48
	bl	_ti_natural_to_logical
Ltmp1150:
; %bb.10:
	ldp	d1, d0, [sp, #48]
	ldp	d3, d2, [sp, #64]
Ltmp1151:
	add	x0, sp, #56
	add	x1, sp, #48
	mov.16b	v4, v8
	bl	_tsp_clamp_button_center
Ltmp1152:
	b	LBB12_12
LBB12_11:
	ldp	d1, d0, [sp, #64]
Ltmp1147:
	add	x0, sp, #56
	add	x1, sp, #48
	mov.16b	v2, v8
	bl	_tsp_default_button_center
Ltmp1148:
LBB12_12:
	ldr	w0, [x22, _gRotation@PAGEOFF]
	ldr	d0, [x24, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #48]
Ltmp1153:
Lloh1163:
	adrp	x1, _gButtonNatX@PAGE
Lloh1164:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh1165:
	adrp	x2, _gButtonNatY@PAGE
Lloh1166:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1154:
; %bb.13:
	ldp	d1, d0, [sp, #48]
Lloh1167:
	adrp	x8, _gButtonUx@PAGE
	str	d0, [x8, _gButtonUx@PAGEOFF]
Lloh1168:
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
Lloh1169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1124@PAGE
Lloh1170:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.1124@PAGEOFF]
Ltmp1156:
	mov	x1, x19
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v8
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp1157:
; %bb.14:
	ldr	x0, [x20, _gButtonView@PAGEOFF]
Ltmp1158:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x19
	mov.16b	v2, v8
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp1159:
; %bb.15:
	fmov	d0, #-12.00000000
	fadd	d2, d8, d0
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Ltmp1160:
	fmov	d0, #6.00000000
	fmov	d1, #6.00000000
	mov	x1, x19
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp1161:
; %bb.16:
	adrp	x21, _gCfg@PAGE+80
	ldr	w0, [x21, _gCfg@PAGEOFF+80]
Ltmp1162:
	mov.16b	v0, v8
	bl	_tsp_corner_radius
Ltmp1163:
; %bb.17:
	mov.16b	v11, v0
	ldr	x0, [x20, _gButtonView@PAGEOFF]
Lloh1171:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGE
Lloh1172:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGEOFF]
Ltmp1164:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1165:
; %bb.18:
	mov	x19, x0
Lloh1173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1128@PAGE
Lloh1174:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1128@PAGEOFF]
Ltmp1166:
	mov.16b	v0, v11
	bl	_objc_msgSend
Ltmp1167:
; %bb.19:
	mov	x0, x19
	bl	_objc_release
Ltmp1168:
Lloh1175:
	adrp	x0, _gLock@PAGE
Lloh1176:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1169:
; %bb.20:
	ldr	d0, [x24, _gNatW@PAGEOFF]
Lloh1177:
	adrp	x8, _gShared@PAGE+64
Lloh1178:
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
Lloh1179:
	adrp	x9, _gCfg@PAGE+64
Lloh1180:
	ldr	d0, [x9, _gCfg@PAGEOFF+64]
	stp	d0, d8, [x8, #128]
Ltmp1170:
Lloh1181:
	adrp	x0, _gLock@PAGE
Lloh1182:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1171:
; %bb.21:
	ldr	w8, [x21, _gCfg@PAGEOFF+80]
Lloh1183:
	adrp	x9, _gTSShapeAtomic@PAGE
Lloh1184:
	add	x9, x9, _gTSShapeAtomic@PAGEOFF
	stlr	w8, [x9]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d0, x8
	fmul	d0, d8, d0
	fcvtas	x8, d0
Lloh1185:
	adrp	x9, _gTSSizeMilliPt@PAGE
Lloh1186:
	add	x9, x9, _gTSSizeMilliPt@PAGEOFF
	stlr	w8, [x9]
Ltmp1172:
	bl	_tsp_apply_button_style
Ltmp1173:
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
Ltmp1146:
	b	LBB12_27
LBB12_24:
Ltmp1143:
	b	LBB12_27
LBB12_25:
Ltmp1155:
	b	LBB12_27
LBB12_26:
Ltmp1174:
LBB12_27:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB12_32
; %bb.28:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1187:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1188:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1190:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1175:
	str	x19, [sp]
Lloh1191:
	adrp	x2, l__unnamed_cfstring_.1131@PAGE
Lloh1192:
	add	x2, x2, l__unnamed_cfstring_.1131@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1176:
; %bb.29:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1177:
	str	x19, [sp]
Lloh1193:
	adrp	x0, l__unnamed_cfstring_.1134@PAGE
Lloh1194:
	add	x0, x0, l__unnamed_cfstring_.1134@PAGEOFF
	bl	_rl_log
Ltmp1178:
; %bb.30:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB12_22
LBB12_31:
Ltmp1179:
	mov	x19, x0
	bl	_objc_end_catch
LBB12_32:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1150, Lloh1151, Lloh1152
	.loh AdrpLdrGotLdr	Lloh1147, Lloh1148, Lloh1149
	.loh AdrpLdr	Lloh1153, Lloh1154
	.loh AdrpAdd	Lloh1159, Lloh1160
	.loh AdrpAdd	Lloh1157, Lloh1158
	.loh AdrpAdd	Lloh1155, Lloh1156
	.loh AdrpLdr	Lloh1161, Lloh1162
	.loh AdrpAdd	Lloh1165, Lloh1166
	.loh AdrpAdd	Lloh1163, Lloh1164
	.loh AdrpLdr	Lloh1169, Lloh1170
	.loh AdrpAdrp	Lloh1167, Lloh1168
	.loh AdrpLdr	Lloh1171, Lloh1172
	.loh AdrpLdr	Lloh1173, Lloh1174
	.loh AdrpAdd	Lloh1175, Lloh1176
	.loh AdrpAdd	Lloh1181, Lloh1182
	.loh AdrpLdr	Lloh1179, Lloh1180
	.loh AdrpAdd	Lloh1177, Lloh1178
	.loh AdrpAdd	Lloh1185, Lloh1186
	.loh AdrpAdd	Lloh1183, Lloh1184
	.loh AdrpAdd	Lloh1191, Lloh1192
	.loh AdrpLdr	Lloh1189, Lloh1190
	.loh AdrpAdrp	Lloh1187, Lloh1189
	.loh AdrpLdr	Lloh1187, Lloh1188
	.loh AdrpAdd	Lloh1193, Lloh1194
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
	.uleb128 Ltmp1137-Lfunc_begin11         ; >> Call Site 1 <<
	.uleb128 Ltmp1142-Ltmp1137              ;   Call between Ltmp1137 and Ltmp1142
	.uleb128 Ltmp1143-Lfunc_begin11         ;     jumps to Ltmp1143
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1144-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1145-Ltmp1144              ;   Call between Ltmp1144 and Ltmp1145
	.uleb128 Ltmp1146-Lfunc_begin11         ;     jumps to Ltmp1146
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1149-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1154-Ltmp1149              ;   Call between Ltmp1149 and Ltmp1154
	.uleb128 Ltmp1155-Lfunc_begin11         ;     jumps to Ltmp1155
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1156-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Ltmp1167-Ltmp1156              ;   Call between Ltmp1156 and Ltmp1167
	.uleb128 Ltmp1174-Lfunc_begin11         ;     jumps to Ltmp1174
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1167-Lfunc_begin11         ; >> Call Site 5 <<
	.uleb128 Ltmp1168-Ltmp1167              ;   Call between Ltmp1167 and Ltmp1168
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1168-Lfunc_begin11         ; >> Call Site 6 <<
	.uleb128 Ltmp1173-Ltmp1168              ;   Call between Ltmp1168 and Ltmp1173
	.uleb128 Ltmp1174-Lfunc_begin11         ;     jumps to Ltmp1174
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1173-Lfunc_begin11         ; >> Call Site 7 <<
	.uleb128 Ltmp1175-Ltmp1173              ;   Call between Ltmp1173 and Ltmp1175
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1175-Lfunc_begin11         ; >> Call Site 8 <<
	.uleb128 Ltmp1176-Ltmp1175              ;   Call between Ltmp1175 and Ltmp1176
	.uleb128 Ltmp1179-Lfunc_begin11         ;     jumps to Ltmp1179
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1176-Lfunc_begin11         ; >> Call Site 9 <<
	.uleb128 Ltmp1177-Ltmp1176              ;   Call between Ltmp1176 and Ltmp1177
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1177-Lfunc_begin11         ; >> Call Site 10 <<
	.uleb128 Ltmp1178-Ltmp1177              ;   Call between Ltmp1177 and Ltmp1178
	.uleb128 Ltmp1179-Lfunc_begin11         ;     jumps to Ltmp1179
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1178-Lfunc_begin11         ; >> Call Site 11 <<
	.uleb128 Lfunc_end11-Ltmp1178           ;   Call between Ltmp1178 and Lfunc_end11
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
Ltmp2276:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2276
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
Lloh1195:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1196:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1197:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
Lloh1198:
	adrp	x8, l__unnamed_cfstring_.1137@PAGE
Lloh1199:
	add	x8, x8, l__unnamed_cfstring_.1137@PAGEOFF
	str	x8, [sp, #8]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	w2, [x21]
Lloh1200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1202:
	adrp	x8, l__unnamed_cfstring_.391@PAGE
Lloh1203:
	add	x8, x8, l__unnamed_cfstring_.391@PAGEOFF
	str	x0, [sp, #48]
	str	x8, [sp, #16]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #8]
Lloh1204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1205:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #56]
Lloh1206:
	adrp	x8, l__unnamed_cfstring_.396@PAGE
Lloh1207:
	add	x8, x8, l__unnamed_cfstring_.396@PAGEOFF
	str	x8, [sp, #24]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #16]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #64]
Lloh1208:
	adrp	x8, l__unnamed_cfstring_.1140@PAGE
Lloh1209:
	add	x8, x8, l__unnamed_cfstring_.1140@PAGEOFF
	str	x8, [sp, #32]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #24]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #72]
Lloh1210:
	adrp	x8, l__unnamed_cfstring_.1143@PAGE
Lloh1211:
	add	x8, x8, l__unnamed_cfstring_.1143@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x21, #32]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #80]
Lloh1212:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1213:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Lloh1214:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh1215:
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
Lloh1216:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1217:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1218:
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
	tbz	x16, #62, Ltmp2277
	brk	#0xc471
Ltmp2277:
	b	_objc_autoreleaseReturnValue
LBB13_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1216, Lloh1217, Lloh1218
	.loh AdrpLdr	Lloh1214, Lloh1215
	.loh AdrpAdrp	Lloh1212, Lloh1214
	.loh AdrpLdr	Lloh1212, Lloh1213
	.loh AdrpAdd	Lloh1210, Lloh1211
	.loh AdrpAdd	Lloh1208, Lloh1209
	.loh AdrpAdd	Lloh1206, Lloh1207
	.loh AdrpLdr	Lloh1204, Lloh1205
	.loh AdrpAdd	Lloh1202, Lloh1203
	.loh AdrpLdr	Lloh1200, Lloh1201
	.loh AdrpAdd	Lloh1198, Lloh1199
	.loh AdrpLdrGotLdr	Lloh1195, Lloh1196, Lloh1197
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
Lloh1219:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1220:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1221:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	bl	_objc_retain
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
	tbz	w8, #0, LBB14_3
; %bb.1:
Lloh1222:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1223:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1224:
	ldr	w8, [x8]
Lloh1225:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1226:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1227:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB14_5
; %bb.2:
Lloh1228:
	adrp	x0, l__unnamed_cfstring_.685@PAGE
Lloh1229:
	add	x0, x0, l__unnamed_cfstring_.685@PAGEOFF
	b	LBB14_4
LBB14_3:
Lloh1230:
	adrp	x0, l__unnamed_cfstring_.679@PAGE
Lloh1231:
	add	x0, x0, l__unnamed_cfstring_.679@PAGEOFF
LBB14_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	LBB14_317
LBB14_5:
Lloh1232:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1233:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Ltmp1180:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1181:
; %bb.6:
Ltmp1182:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp1183:
; %bb.7:
	tbnz	w0, #0, LBB14_9
; %bb.8:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh1234:
	adrp	x8, ___NSDictionary0__struct@GOTPAGE
Lloh1235:
	ldr	x8, [x8, ___NSDictionary0__struct@GOTPAGEOFF]
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
LBB14_9:
Ltmp1184:
Lloh1236:
	adrp	x0, l__unnamed_cfstring_.427@PAGE
Lloh1237:
	add	x0, x0, l__unnamed_cfstring_.427@PAGEOFF
	bl	_tsp_abort_session
Ltmp1185:
; %bb.10:
Ltmp1186:
	bl	_tsp_refresh_geometry
Ltmp1187:
; %bb.11:
Lloh1238:
	adrp	x9, _gCfg@PAGE
Lloh1239:
	add	x9, x9, _gCfg@PAGEOFF
	ldp	q0, q1, [x9, #32]
	stp	q0, q1, [sp, #320]
	ldr	q0, [x9, #64]
	str	q0, [sp, #352]
	ldr	x8, [x9, #80]
	str	x8, [sp, #368]
	ldp	q0, q1, [x9]
	stp	q0, q1, [sp, #288]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh1240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.688@PAGE
Lloh1241:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.688@PAGEOFF]
Ltmp1189:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp1190:
; %bb.12:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Ltmp1192:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp1193:
; %bb.13:
	str	xzr, [sp, #280]
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	str	w8, [sp, #24]                   ; 4-byte Folded Spill
Lloh1242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh1243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
Ltmp1195:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp1196:
; %bb.14:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x19, [sp, #136]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh1244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.692@PAGE
Lloh1245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
Ltmp1197:
	add	x2, sp, #208
	sub	x3, x29, #224
	mov	x0, x19
	str	x1, [sp, #80]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1198:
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
Lloh1246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1247:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh1248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.694@PAGE
Lloh1249:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.694@PAGEOFF]
Lloh1250:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1251:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Lloh1252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.714@PAGE
Lloh1253:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.714@PAGEOFF]
Lloh1254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1255:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	stp	x9, x8, [sp, #64]               ; 16-byte Folded Spill
Lloh1256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.704@PAGE
Lloh1257:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.704@PAGEOFF]
Lloh1258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.706@PAGE
Lloh1259:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.706@PAGEOFF]
	stp	x9, x8, [sp, #104]              ; 16-byte Folded Spill
Lloh1260:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh1261:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
LBB14_18:                               ;   Parent Loop BB14_17 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB14_20
; %bb.19:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1200:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1201:
LBB14_20:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x8, [sp, #216]
	add	x8, x8, x27, lsl #3
	ldr	x22, [x8]
Ltmp1203:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x25
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1204:
; %bb.21:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1205:
	mov	x20, x0
	mov	x0, x22
	mov	x1, x24
Lloh1262:
	adrp	x2, l__unnamed_cfstring_.321@PAGE
Lloh1263:
	add	x2, x2, l__unnamed_cfstring_.321@PAGEOFF
	bl	_objc_msgSend
Ltmp1206:
; %bb.22:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_27
; %bb.23:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1207:
	mov	x0, x22
	mov	x1, x24
Lloh1264:
	adrp	x2, l__unnamed_cfstring_.697@PAGE
Lloh1265:
	add	x2, x2, l__unnamed_cfstring_.697@PAGEOFF
	bl	_objc_msgSend
Ltmp1208:
; %bb.24:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_27
; %bb.25:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1209:
	mov	x0, x22
	mov	x1, x24
Lloh1266:
	adrp	x2, l__unnamed_cfstring_.700@PAGE
Lloh1267:
	add	x2, x2, l__unnamed_cfstring_.700@PAGEOFF
	bl	_objc_msgSend
Ltmp1210:
; %bb.26:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_30
LBB14_27:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1340:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1341:
; %bb.28:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.29:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #288]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #132]                  ; 4-byte Folded Spill
	b	LBB14_141
LBB14_30:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1211:
	mov	x0, x22
	mov	x1, x24
Lloh1268:
	adrp	x2, l__unnamed_cfstring_.234@PAGE
Lloh1269:
	add	x2, x2, l__unnamed_cfstring_.234@PAGEOFF
	bl	_objc_msgSend
Ltmp1212:
; %bb.31:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_52
; %bb.32:                               ;   in Loop: Header=BB14_18 Depth=2
Lloh1270:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1271:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1310:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1311:
; %bb.33:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1312:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1313:
; %bb.34:                               ;   in Loop: Header=BB14_18 Depth=2
	mov	x21, x0
	mov	x0, x20
	tbz	w21, #0, LBB14_37
; %bb.35:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1314:
	mov	x0, x20
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp1315:
; %bb.36:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
LBB14_37:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1316:
	bl	_tsp_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1317:
; %bb.38:                               ;   in Loop: Header=BB14_18 Depth=2
	mov	x28, x0
	tbz	w21, #0, LBB14_40
; %bb.39:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1319:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1320:
LBB14_40:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	cbz	x28, LBB14_50
; %bb.41:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1321:
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp1322:
; %bb.42:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1323:
	mov	x0, x28
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1324:
; %bb.43:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1325:
	bl	_tsp_shape_from_string
Ltmp1326:
; %bb.44:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	tbnz	w0, #31, LBB14_50
; %bb.45:                               ;   in Loop: Header=BB14_18 Depth=2
	str	w0, [sp, #368]
Lloh1272:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1273:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1327:
	bl	_tsp_shape_name
Ltmp1328:
; %bb.46:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1329:
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1330:
; %bb.47:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1331:
	mov	x21, x0
Lloh1274:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1275:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x22
	mov	x2, x21
	bl	_prefs_set
Ltmp1332:
; %bb.48:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1333:
	mov	x0, x21
	bl	_objc_release
Ltmp1334:
; %bb.49:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
LBB14_50:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1335:
	mov	x0, x1
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1336:
; %bb.51:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1338:
	mov	x0, x28
	bl	_objc_release
Ltmp1339:
	b	LBB14_141
LBB14_52:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1213:
	mov	x0, x22
	mov	x1, x24
Lloh1276:
	adrp	x2, l__unnamed_cfstring_.237@PAGE
Lloh1277:
	add	x2, x2, l__unnamed_cfstring_.237@PAGEOFF
	bl	_objc_msgSend
Ltmp1214:
; %bb.53:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_57
; %bb.54:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1308:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1309:
; %bb.55:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.56:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #296]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #60]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_57:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1215:
	mov	x0, x22
	mov	x1, x24
Lloh1278:
	adrp	x2, l__unnamed_cfstring_.324@PAGE
Lloh1279:
	add	x2, x2, l__unnamed_cfstring_.324@PAGEOFF
	bl	_objc_msgSend
Ltmp1216:
; %bb.58:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_62
; %bb.59:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1306:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1307:
; %bb.60:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.61:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #304]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #56]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_62:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1217:
	mov	x0, x22
	mov	x1, x24
Lloh1280:
	adrp	x2, l__unnamed_cfstring_.327@PAGE
Lloh1281:
	add	x2, x2, l__unnamed_cfstring_.327@PAGEOFF
	bl	_objc_msgSend
Ltmp1218:
; %bb.63:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_67
; %bb.64:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1304:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1305:
; %bb.65:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.66:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #312]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #52]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_67:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1219:
	mov	x0, x22
	mov	x1, x24
Lloh1282:
	adrp	x2, l__unnamed_cfstring_.330@PAGE
Lloh1283:
	add	x2, x2, l__unnamed_cfstring_.330@PAGEOFF
	bl	_objc_msgSend
Ltmp1220:
; %bb.68:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_72
; %bb.69:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1302:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1303:
; %bb.70:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.71:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #320]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #48]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_72:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1221:
	mov	x0, x22
	mov	x1, x24
Lloh1284:
	adrp	x2, l__unnamed_cfstring_.333@PAGE
Lloh1285:
	add	x2, x2, l__unnamed_cfstring_.333@PAGEOFF
	bl	_objc_msgSend
Ltmp1222:
; %bb.73:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_76
; %bb.74:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1223:
	mov	x0, x22
	mov	x1, x24
Lloh1286:
	adrp	x2, l__unnamed_cfstring_.336@PAGE
Lloh1287:
	add	x2, x2, l__unnamed_cfstring_.336@PAGEOFF
	bl	_objc_msgSend
Ltmp1224:
; %bb.75:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_79
LBB14_76:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1300:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1301:
; %bb.77:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.78:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #328]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #44]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_79:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1225:
	mov	x0, x22
	mov	x1, x24
Lloh1288:
	adrp	x2, l__unnamed_cfstring_.345@PAGE
Lloh1289:
	add	x2, x2, l__unnamed_cfstring_.345@PAGEOFF
	bl	_objc_msgSend
Ltmp1226:
; %bb.80:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_84
; %bb.81:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1298:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1299:
; %bb.82:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.83:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #336]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #40]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_84:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1227:
	mov	x0, x22
	mov	x1, x24
Lloh1290:
	adrp	x2, l__unnamed_cfstring_.348@PAGE
Lloh1291:
	add	x2, x2, l__unnamed_cfstring_.348@PAGEOFF
	bl	_objc_msgSend
Ltmp1228:
; %bb.85:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_89
; %bb.86:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1296:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1297:
; %bb.87:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.88:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #344]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #36]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_89:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1229:
	mov	x0, x22
	mov	x1, x24
Lloh1292:
	adrp	x2, l__unnamed_cfstring_.351@PAGE
Lloh1293:
	add	x2, x2, l__unnamed_cfstring_.351@PAGEOFF
	bl	_objc_msgSend
Ltmp1230:
; %bb.90:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_94
; %bb.91:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1294:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1295:
; %bb.92:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.93:                               ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #352]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #32]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_94:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1231:
	mov	x0, x22
	mov	x1, x24
Lloh1294:
	adrp	x2, l__unnamed_cfstring_.354@PAGE
Lloh1295:
	add	x2, x2, l__unnamed_cfstring_.354@PAGEOFF
	bl	_objc_msgSend
Ltmp1232:
; %bb.95:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_100
; %bb.96:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1233:
	mov	x0, x22
	mov	x1, x24
Lloh1296:
	adrp	x2, l__unnamed_cfstring_.709@PAGE
Lloh1297:
	add	x2, x2, l__unnamed_cfstring_.709@PAGEOFF
	bl	_objc_msgSend
Ltmp1234:
; %bb.97:                               ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_100
; %bb.98:                               ;   in Loop: Header=BB14_18 Depth=2
Ltmp1235:
	mov	x0, x22
	mov	x1, x24
Lloh1298:
	adrp	x2, l__unnamed_cfstring_.712@PAGE
Lloh1299:
	add	x2, x2, l__unnamed_cfstring_.712@PAGEOFF
	bl	_objc_msgSend
Ltmp1236:
; %bb.99:                               ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_103
LBB14_100:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1292:
	add	x1, sp, #280
	mov	x0, x20
	bl	_tsp_obj_double
Ltmp1293:
; %bb.101:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_140
; %bb.102:                              ;   in Loop: Header=BB14_18 Depth=2
	ldr	d0, [sp, #280]
	str	d0, [sp, #360]
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #28]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_103:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1237:
	mov	x0, x22
	mov	x1, x24
Lloh1300:
	adrp	x2, l__unnamed_cfstring_.58@PAGE
Lloh1301:
	add	x2, x2, l__unnamed_cfstring_.58@PAGEOFF
	bl	_objc_msgSend
Ltmp1238:
; %bb.104:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_111
; %bb.105:                              ;   in Loop: Header=BB14_18 Depth=2
Lloh1302:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1303:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1253:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1254:
; %bb.106:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1255:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1256:
; %bb.107:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_125
; %bb.108:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1288:
	mov	x0, x20
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	str	w0, [sp, #24]                   ; 4-byte Folded Spill
Ltmp1289:
; %bb.109:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1290:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1291:
; %bb.110:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #20]                   ; 4-byte Folded Spill
	b	LBB14_141
LBB14_111:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1239:
	mov	x0, x22
	mov	x1, x24
Lloh1304:
	adrp	x2, l__unnamed_cfstring_.198@PAGE
Lloh1305:
	add	x2, x2, l__unnamed_cfstring_.198@PAGEOFF
	bl	_objc_msgSend
Ltmp1240:
; %bb.112:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.113:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1241:
	mov	x0, x22
	mov	x1, x24
Lloh1306:
	adrp	x2, l__unnamed_cfstring_.201@PAGE
Lloh1307:
	add	x2, x2, l__unnamed_cfstring_.201@PAGEOFF
	bl	_objc_msgSend
Ltmp1242:
; %bb.114:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.115:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1243:
	mov	x0, x22
	mov	x1, x24
Lloh1308:
	adrp	x2, l__unnamed_cfstring_.741@PAGE
Lloh1309:
	add	x2, x2, l__unnamed_cfstring_.741@PAGEOFF
	bl	_objc_msgSend
Ltmp1244:
; %bb.116:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.117:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1245:
	mov	x0, x22
	mov	x1, x24
Lloh1310:
	adrp	x2, l__unnamed_cfstring_.744@PAGE
Lloh1311:
	add	x2, x2, l__unnamed_cfstring_.744@PAGEOFF
	bl	_objc_msgSend
Ltmp1246:
; %bb.118:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.119:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1247:
	mov	x0, x22
	mov	x1, x24
Lloh1312:
	adrp	x2, l__unnamed_cfstring_.747@PAGE
Lloh1313:
	add	x2, x2, l__unnamed_cfstring_.747@PAGEOFF
	bl	_objc_msgSend
Ltmp1248:
; %bb.120:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.121:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1249:
	mov	x0, x22
	mov	x1, x24
Lloh1314:
	adrp	x2, l__unnamed_cfstring_.750@PAGE
Lloh1315:
	add	x2, x2, l__unnamed_cfstring_.750@PAGEOFF
	bl	_objc_msgSend
Ltmp1250:
; %bb.122:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_141
; %bb.123:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1251:
	mov	x0, x22
	mov	x1, x24
Lloh1316:
	adrp	x2, l__unnamed_cfstring_.753@PAGE
Lloh1317:
	add	x2, x2, l__unnamed_cfstring_.753@PAGEOFF
	bl	_objc_msgSend
Ltmp1252:
; %bb.124:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_140
	b	LBB14_141
LBB14_125:                              ;   in Loop: Header=BB14_18 Depth=2
Lloh1318:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1319:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1257:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1258:
; %bb.126:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1259:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp1260:
; %bb.127:                              ;   in Loop: Header=BB14_18 Depth=2
	tbz	w0, #0, LBB14_140
; %bb.128:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1261:
	mov	x0, x20
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1262:
; %bb.129:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1263:
	mov	x21, x0
	mov	x1, x24
Lloh1320:
	adrp	x2, l__unnamed_cfstring_.717@PAGE
Lloh1321:
	add	x2, x2, l__unnamed_cfstring_.717@PAGEOFF
	bl	_objc_msgSend
Ltmp1264:
; %bb.130:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.131:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1265:
	mov	x0, x21
	mov	x1, x24
Lloh1322:
	adrp	x2, l__unnamed_cfstring_.720@PAGE
Lloh1323:
	add	x2, x2, l__unnamed_cfstring_.720@PAGEOFF
	bl	_objc_msgSend
Ltmp1266:
; %bb.132:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.133:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1267:
	mov	x0, x21
	mov	x1, x24
Lloh1324:
	adrp	x2, l__unnamed_cfstring_.723@PAGE
Lloh1325:
	add	x2, x2, l__unnamed_cfstring_.723@PAGEOFF
	bl	_objc_msgSend
Ltmp1268:
; %bb.134:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_137
; %bb.135:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1269:
	mov	x0, x21
	mov	x1, x24
Lloh1326:
	adrp	x2, l__unnamed_cfstring_.726@PAGE
Lloh1327:
	add	x2, x2, l__unnamed_cfstring_.726@PAGEOFF
	bl	_objc_msgSend
Ltmp1270:
; %bb.136:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_143
LBB14_137:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1283:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1284:
; %bb.138:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	stp	w8, w8, [sp, #20]               ; 8-byte Folded Spill
LBB14_139:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1286:
	mov	x0, x21
	bl	_objc_release
Ltmp1287:
	b	LBB14_141
LBB14_140:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1342:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1343:
LBB14_141:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1345:
	mov	x0, x20
	bl	_objc_release
Ltmp1346:
; %bb.142:                              ;   in Loop: Header=BB14_18 Depth=2
	add	x27, x27, #1
	cmp	x26, x27
	b.ne	LBB14_18
	b	LBB14_154
LBB14_143:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1271:
	mov	x0, x21
	mov	x1, x24
Lloh1328:
	adrp	x2, l__unnamed_cfstring_.729@PAGE
Lloh1329:
	add	x2, x2, l__unnamed_cfstring_.729@PAGEOFF
	bl	_objc_msgSend
Ltmp1272:
; %bb.144:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.145:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1273:
	mov	x0, x21
	mov	x1, x24
Lloh1330:
	adrp	x2, l__unnamed_cfstring_.732@PAGE
Lloh1331:
	add	x2, x2, l__unnamed_cfstring_.732@PAGEOFF
	bl	_objc_msgSend
Ltmp1274:
; %bb.146:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.147:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1275:
	mov	x0, x21
	mov	x1, x24
Lloh1332:
	adrp	x2, l__unnamed_cfstring_.735@PAGE
Lloh1333:
	add	x2, x2, l__unnamed_cfstring_.735@PAGEOFF
	bl	_objc_msgSend
Ltmp1276:
; %bb.148:                              ;   in Loop: Header=BB14_18 Depth=2
	tbnz	w0, #0, LBB14_151
; %bb.149:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1277:
	mov	x0, x21
	mov	x1, x24
Lloh1334:
	adrp	x2, l__unnamed_cfstring_.738@PAGE
Lloh1335:
	add	x2, x2, l__unnamed_cfstring_.738@PAGEOFF
	bl	_objc_msgSend
Ltmp1278:
; %bb.150:                              ;   in Loop: Header=BB14_18 Depth=2
	cbz	w0, LBB14_153
LBB14_151:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1281:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1282:
; %bb.152:                              ;   in Loop: Header=BB14_18 Depth=2
	mov	w8, #1                          ; =0x1
	stp	w8, wzr, [sp, #20]              ; 8-byte Folded Spill
	b	LBB14_139
LBB14_153:                              ;   in Loop: Header=BB14_18 Depth=2
Ltmp1279:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1280:
	b	LBB14_139
LBB14_154:                              ;   in Loop: Header=BB14_17 Depth=1
Ltmp1347:
	add	x2, sp, #208
	sub	x3, x29, #224
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1348:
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
Ltmp1350:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1351:
; %bb.158:
Ltmp1352:
	add	x0, sp, #288
	bl	_tsp_config_clamp
Ltmp1353:
; %bb.159:
	ldr	w8, [sp, #132]                  ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_164
; %bb.160:
Lloh1336:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1337:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #288]
Lloh1338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1354:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1355:
; %bb.161:
Ltmp1356:
	mov	x20, x0
Lloh1340:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1341:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1342:
	adrp	x1, l__unnamed_cfstring_.321@PAGE
Lloh1343:
	add	x1, x1, l__unnamed_cfstring_.321@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1357:
; %bb.162:
Ltmp1358:
	mov	x0, x20
	bl	_objc_release
Ltmp1359:
; %bb.163:
Lloh1344:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1345:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1360:
Lloh1346:
	adrp	x2, l__unnamed_cfstring_.321@PAGE
Lloh1347:
	add	x2, x2, l__unnamed_cfstring_.321@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1361:
LBB14_164:
	ldr	w8, [sp, #60]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_169
; %bb.165:
Lloh1348:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1349:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #296]
Lloh1350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1362:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1363:
; %bb.166:
Ltmp1364:
	mov	x20, x0
Lloh1352:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1353:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1354:
	adrp	x1, l__unnamed_cfstring_.237@PAGE
Lloh1355:
	add	x1, x1, l__unnamed_cfstring_.237@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1365:
; %bb.167:
Ltmp1366:
	mov	x0, x20
	bl	_objc_release
Ltmp1367:
; %bb.168:
Lloh1356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1368:
Lloh1358:
	adrp	x2, l__unnamed_cfstring_.237@PAGE
Lloh1359:
	add	x2, x2, l__unnamed_cfstring_.237@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1369:
LBB14_169:
	ldr	w8, [sp, #56]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_174
; %bb.170:
Lloh1360:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1361:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #304]
Lloh1362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1370:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1371:
; %bb.171:
Ltmp1372:
	mov	x20, x0
Lloh1364:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1365:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1366:
	adrp	x1, l__unnamed_cfstring_.324@PAGE
Lloh1367:
	add	x1, x1, l__unnamed_cfstring_.324@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1373:
; %bb.172:
Ltmp1374:
	mov	x0, x20
	bl	_objc_release
Ltmp1375:
; %bb.173:
Lloh1368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1369:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1376:
Lloh1370:
	adrp	x2, l__unnamed_cfstring_.324@PAGE
Lloh1371:
	add	x2, x2, l__unnamed_cfstring_.324@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1377:
LBB14_174:
	ldr	w8, [sp, #52]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_179
; %bb.175:
Lloh1372:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1373:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #312]
Lloh1374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1375:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1378:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1379:
; %bb.176:
Ltmp1380:
	mov	x20, x0
Lloh1376:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1377:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1378:
	adrp	x1, l__unnamed_cfstring_.327@PAGE
Lloh1379:
	add	x1, x1, l__unnamed_cfstring_.327@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1381:
; %bb.177:
Ltmp1382:
	mov	x0, x20
	bl	_objc_release
Ltmp1383:
; %bb.178:
Lloh1380:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1381:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1384:
Lloh1382:
	adrp	x2, l__unnamed_cfstring_.327@PAGE
Lloh1383:
	add	x2, x2, l__unnamed_cfstring_.327@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1385:
LBB14_179:
	ldr	w8, [sp, #48]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_184
; %bb.180:
Lloh1384:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1385:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #320]
Lloh1386:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1387:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1386:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1387:
; %bb.181:
Ltmp1388:
	mov	x20, x0
Lloh1388:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1389:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1390:
	adrp	x1, l__unnamed_cfstring_.330@PAGE
Lloh1391:
	add	x1, x1, l__unnamed_cfstring_.330@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1389:
; %bb.182:
Ltmp1390:
	mov	x0, x20
	bl	_objc_release
Ltmp1391:
; %bb.183:
Lloh1392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1393:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1392:
Lloh1394:
	adrp	x2, l__unnamed_cfstring_.330@PAGE
Lloh1395:
	add	x2, x2, l__unnamed_cfstring_.330@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1393:
LBB14_184:
	ldr	w8, [sp, #44]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_189
; %bb.185:
Lloh1396:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1397:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #328]
Lloh1398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1394:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1395:
; %bb.186:
Ltmp1396:
	mov	x20, x0
Lloh1400:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1401:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1402:
	adrp	x1, l__unnamed_cfstring_.333@PAGE
Lloh1403:
	add	x1, x1, l__unnamed_cfstring_.333@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1397:
; %bb.187:
Ltmp1398:
	mov	x0, x20
	bl	_objc_release
Ltmp1399:
; %bb.188:
Lloh1404:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1405:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1400:
Lloh1406:
	adrp	x2, l__unnamed_cfstring_.333@PAGE
Lloh1407:
	add	x2, x2, l__unnamed_cfstring_.333@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1401:
LBB14_189:
	ldr	w8, [sp, #40]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_194
; %bb.190:
Lloh1408:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1409:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #336]
Lloh1410:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1411:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1402:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1403:
; %bb.191:
Ltmp1404:
	mov	x20, x0
Lloh1412:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1413:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1414:
	adrp	x1, l__unnamed_cfstring_.345@PAGE
Lloh1415:
	add	x1, x1, l__unnamed_cfstring_.345@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1405:
; %bb.192:
Ltmp1406:
	mov	x0, x20
	bl	_objc_release
Ltmp1407:
; %bb.193:
Lloh1416:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1417:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1408:
Lloh1418:
	adrp	x2, l__unnamed_cfstring_.345@PAGE
Lloh1419:
	add	x2, x2, l__unnamed_cfstring_.345@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1409:
LBB14_194:
	ldr	w8, [sp, #36]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_199
; %bb.195:
Lloh1420:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1421:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #344]
Lloh1422:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1423:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1410:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1411:
; %bb.196:
Ltmp1412:
	mov	x20, x0
Lloh1424:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1425:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1426:
	adrp	x1, l__unnamed_cfstring_.348@PAGE
Lloh1427:
	add	x1, x1, l__unnamed_cfstring_.348@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1413:
; %bb.197:
Ltmp1414:
	mov	x0, x20
	bl	_objc_release
Ltmp1415:
; %bb.198:
Lloh1428:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1429:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1416:
Lloh1430:
	adrp	x2, l__unnamed_cfstring_.348@PAGE
Lloh1431:
	add	x2, x2, l__unnamed_cfstring_.348@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1417:
LBB14_199:
	ldr	w8, [sp, #32]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_204
; %bb.200:
Lloh1432:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1433:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #352]
Lloh1434:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1435:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1418:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1419:
; %bb.201:
Ltmp1420:
	mov	x20, x0
Lloh1436:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1437:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1438:
	adrp	x1, l__unnamed_cfstring_.351@PAGE
Lloh1439:
	add	x1, x1, l__unnamed_cfstring_.351@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1421:
; %bb.202:
Ltmp1422:
	mov	x0, x20
	bl	_objc_release
Ltmp1423:
; %bb.203:
Lloh1440:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1441:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1424:
Lloh1442:
	adrp	x2, l__unnamed_cfstring_.351@PAGE
Lloh1443:
	add	x2, x2, l__unnamed_cfstring_.351@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1425:
LBB14_204:
	ldr	w8, [sp, #28]                   ; 4-byte Folded Reload
	tbz	w8, #0, LBB14_209
; %bb.205:
Lloh1444:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1445:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [sp, #360]
Lloh1446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh1447:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1426:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1427:
; %bb.206:
Ltmp1428:
	mov	x20, x0
Lloh1448:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1449:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1450:
	adrp	x1, l__unnamed_cfstring_.354@PAGE
Lloh1451:
	add	x1, x1, l__unnamed_cfstring_.354@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1429:
; %bb.207:
Ltmp1430:
	mov	x0, x20
	bl	_objc_release
Ltmp1431:
; %bb.208:
Lloh1452:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1453:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1432:
Lloh1454:
	adrp	x2, l__unnamed_cfstring_.354@PAGE
Lloh1455:
	add	x2, x2, l__unnamed_cfstring_.354@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1433:
LBB14_209:
	ldp	q0, q1, [sp, #320]
Lloh1456:
	adrp	x9, _gCfg@PAGE
Lloh1457:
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
Lloh1458:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1459:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1460:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1461:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp1434:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1435:
; %bb.211:
Ltmp1436:
	mov	x20, x0
Lloh1462:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1463:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1464:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1465:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1437:
; %bb.212:
Ltmp1439:
	mov	x0, x20
	bl	_objc_release
Ltmp1440:
LBB14_213:
	stp	xzr, xzr, [sp, #192]
	adrp	x19, _gRotation@PAGE
	ldr	w0, [x19, _gRotation@PAGEOFF]
	adrp	x28, _gNatW@PAGE
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1466:
	adrp	x8, _gNatH@PAGE
Lloh1467:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp1441:
	add	x1, sp, #200
	add	x2, sp, #192
	bl	_ti_logical_size
Ltmp1442:
; %bb.214:
Lloh1468:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh1469:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1444:
Lloh1470:
	adrp	x2, l__unnamed_cfstring_.744@PAGE
Lloh1471:
	add	x2, x2, l__unnamed_cfstring_.744@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1445:
; %bb.215:
	mov	x23, x0
Lloh1472:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1473:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1446:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1447:
; %bb.216:
Ltmp1448:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp1449:
; %bb.217:
	tbz	w0, #0, LBB14_221
; %bb.218:
Ltmp1450:
Lloh1474:
	adrp	x2, l__unnamed_cfstring_.744@PAGE
Lloh1475:
	add	x2, x2, l__unnamed_cfstring_.744@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1451:
; %bb.219:
	mov	x21, x0
Lloh1476:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1477:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1452:
	bl	_objc_msgSend
Ltmp1453:
; %bb.220:
Ltmp1455:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1456:
	b	LBB14_222
LBB14_221:
	mov	w22, #0                         ; =0x0
LBB14_222:
Ltmp1457:
	mov	x0, x23
	bl	_objc_release
Ltmp1458:
; %bb.223:
Ltmp1459:
Lloh1478:
	adrp	x2, l__unnamed_cfstring_.741@PAGE
Lloh1479:
	add	x2, x2, l__unnamed_cfstring_.741@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1460:
; %bb.224:
	mov	x23, x0
Lloh1480:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1481:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1461:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1462:
; %bb.225:
Ltmp1463:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp1464:
; %bb.226:
	tbz	w0, #0, LBB14_230
; %bb.227:
Ltmp1465:
Lloh1482:
	adrp	x2, l__unnamed_cfstring_.741@PAGE
Lloh1483:
	add	x2, x2, l__unnamed_cfstring_.741@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1466:
; %bb.228:
	mov	x21, x0
Lloh1484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh1485:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1467:
	bl	_objc_msgSend
Ltmp1468:
; %bb.229:
Ltmp1470:
	mov	x25, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1471:
	b	LBB14_231
LBB14_230:
	mov	w25, #0                         ; =0x0
LBB14_231:
Ltmp1472:
	mov	x0, x23
	bl	_objc_release
Ltmp1473:
; %bb.232:
Ltmp1474:
Lloh1486:
	adrp	x2, l__unnamed_cfstring_.198@PAGE
Lloh1487:
	add	x2, x2, l__unnamed_cfstring_.198@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1475:
; %bb.233:
Ltmp1477:
	mov	x26, x0
	bl	_objc_release
Ltmp1478:
; %bb.234:
Ltmp1479:
Lloh1488:
	adrp	x2, l__unnamed_cfstring_.201@PAGE
Lloh1489:
	add	x2, x2, l__unnamed_cfstring_.201@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1480:
; %bb.235:
	mov	x27, x0
	cmp	x26, #0
	cset	w21, ne
Ltmp1482:
	bl	_objc_release
Ltmp1483:
; %bb.236:
	stp	xzr, xzr, [sp, #176]
	cbz	w21, LBB14_248
; %bb.237:
Ltmp1484:
Lloh1490:
	adrp	x2, l__unnamed_cfstring_.198@PAGE
Lloh1491:
	add	x2, x2, l__unnamed_cfstring_.198@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1485:
; %bb.238:
Ltmp1486:
	mov	x21, x0
	add	x1, sp, #184
	bl	_tsp_obj_double
Ltmp1487:
; %bb.239:
Ltmp1489:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1490:
; %bb.240:
	cbz	x27, LBB14_249
LBB14_241:
Ltmp1491:
Lloh1492:
	adrp	x2, l__unnamed_cfstring_.201@PAGE
Lloh1493:
	add	x2, x2, l__unnamed_cfstring_.201@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1492:
; %bb.242:
Ltmp1493:
	mov	x21, x0
	add	x1, sp, #176
	bl	_tsp_obj_double
Ltmp1494:
; %bb.243:
Ltmp1495:
	mov	x24, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1496:
; %bb.244:
	cbz	w22, LBB14_250
LBB14_245:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Ltmp1559:
Lloh1494:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1495:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1496:
	adrp	x1, l__unnamed_cfstring_.198@PAGE
Lloh1497:
	add	x1, x1, l__unnamed_cfstring_.198@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1560:
; %bb.246:
Ltmp1561:
Lloh1498:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1499:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1500:
	adrp	x1, l__unnamed_cfstring_.201@PAGE
Lloh1501:
	add	x1, x1, l__unnamed_cfstring_.201@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1562:
; %bb.247:
Lloh1502:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1503:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1563:
Lloh1504:
	adrp	x2, l__unnamed_cfstring_.744@PAGE
Lloh1505:
	add	x2, x2, l__unnamed_cfstring_.744@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1564:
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
Ltmp1516:
Lloh1506:
	adrp	x2, l__unnamed_cfstring_.747@PAGE
Lloh1507:
	add	x2, x2, l__unnamed_cfstring_.747@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1517:
; %bb.253:
	mov	x22, x0
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1518:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1519:
; %bb.254:
Ltmp1520:
	mov	x0, x22
	bl	_objc_opt_isKindOfClass
Ltmp1521:
; %bb.255:
	mov	x25, x0
	tbz	w0, #0, LBB14_269
; %bb.256:
Ltmp1522:
Lloh1508:
	adrp	x2, l__unnamed_cfstring_.747@PAGE
Lloh1509:
	add	x2, x2, l__unnamed_cfstring_.747@PAGEOFF
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1523:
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
Lloh1510:
	adrp	x8, _gCfg@PAGE
Lloh1511:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp1497:
	add	x0, sp, #168
	add	x1, sp, #160
	bl	_tsp_clamp_button_center
Ltmp1498:
; %bb.260:
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1512:
	adrp	x8, _gNatH@PAGE
Lloh1513:
	ldr	d1, [x8, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #160]
Ltmp1499:
Lloh1514:
	adrp	x1, _gButtonNatX@PAGE
Lloh1515:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh1516:
	adrp	x2, _gButtonNatY@PAGE
Lloh1517:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1500:
; %bb.261:
	ldp	d0, d1, [sp, #160]
Lloh1518:
	adrp	x8, _gButtonUx@PAGE
	str	d1, [x8, _gButtonUx@PAGEOFF]
Lloh1519:
	adrp	x8, _gButtonUy@PAGE
	str	d0, [x8, _gButtonUy@PAGEOFF]
Lloh1520:
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1521:
	adrp	x8, _gButtonNatX@PAGE
Lloh1522:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh1523:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1524:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1501:
	str	d0, [sp]
Lloh1525:
	adrp	x2, l__unnamed_cfstring_.756@PAGE
Lloh1526:
	add	x2, x2, l__unnamed_cfstring_.756@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1502:
; %bb.262:
Ltmp1503:
	mov	x21, x0
Lloh1527:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1528:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1529:
	adrp	x1, l__unnamed_cfstring_.198@PAGE
Lloh1530:
	add	x1, x1, l__unnamed_cfstring_.198@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1504:
; %bb.263:
Ltmp1505:
	mov	x0, x21
	bl	_objc_release
Ltmp1506:
; %bb.264:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1531:
	adrp	x8, _gButtonNatY@PAGE
Lloh1532:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp1507:
	str	d0, [sp]
Lloh1533:
	adrp	x2, l__unnamed_cfstring_.756@PAGE
Lloh1534:
	add	x2, x2, l__unnamed_cfstring_.756@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1508:
; %bb.265:
Ltmp1509:
	mov	x20, x0
Lloh1535:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1536:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1537:
	adrp	x1, l__unnamed_cfstring_.201@PAGE
Lloh1538:
	add	x1, x1, l__unnamed_cfstring_.201@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1510:
; %bb.266:
Ltmp1511:
	mov	x0, x20
	bl	_objc_release
Ltmp1512:
; %bb.267:
Lloh1539:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1540:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1513:
Lloh1541:
	adrp	x2, l__unnamed_cfstring_.741@PAGE
Lloh1542:
	add	x2, x2, l__unnamed_cfstring_.741@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1514:
	b	LBB14_292
LBB14_268:
	mov	w22, #0                         ; =0x0
	b	LBB14_293
LBB14_269:
	mov	x26, #0                         ; =0x0
LBB14_270:
Ltmp1524:
	mov	x0, x26
	bl	_tsp_trim_lower
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1525:
; %bb.271:
	mov	x21, x0
Lloh1543:
	adrp	x8, l__unnamed_cfstring_.547@PAGE
Lloh1544:
	add	x8, x8, l__unnamed_cfstring_.547@PAGEOFF
	cmp	x0, #0
	csel	x20, x8, x0, eq
	mov	x0, x20
	bl	_objc_retain
Ltmp1527:
	mov	x0, x21
	bl	_objc_release
Ltmp1528:
; %bb.272:
	tbz	w25, #0, LBB14_274
; %bb.273:
Ltmp1529:
	mov	x0, x26
	bl	_objc_release
Ltmp1530:
LBB14_274:
Ltmp1531:
	mov	x0, x22
	bl	_objc_release
Ltmp1532:
; %bb.275:
	adrp	x21, _gButtonUx@PAGE
	ldr	d1, [x21, _gButtonUx@PAGEOFF]
	adrp	x22, _gButtonUy@PAGE
	ldr	d0, [x22, _gButtonUy@PAGEOFF]
	stp	d0, d1, [sp, #160]
Lloh1545:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.694@PAGE
Lloh1546:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.694@PAGEOFF]
Ltmp1533:
Lloh1547:
	adrp	x2, l__unnamed_cfstring_.264@PAGE
Lloh1548:
	add	x2, x2, l__unnamed_cfstring_.264@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1534:
; %bb.276:
	cbz	w0, LBB14_278
; %bb.277:
Lloh1549:
	adrp	x8, _gButtonNatX@PAGE
Lloh1550:
	add	x8, x8, _gButtonNatX@PAGEOFF
	cmp	w23, #0
	add	x9, sp, #184
	csel	x8, x9, x8, ne
	ldr	d2, [x8]
Lloh1551:
	adrp	x8, _gButtonNatY@PAGE
Lloh1552:
	add	x8, x8, _gButtonNatY@PAGEOFF
	cmp	w24, #0
	add	x9, sp, #176
	csel	x8, x9, x8, ne
	ldr	d3, [x8]
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1553:
	adrp	x8, _gNatH@PAGE
Lloh1554:
	ldr	d1, [x8, _gNatH@PAGEOFF]
Ltmp1535:
	add	x1, sp, #168
	add	x2, sp, #160
	bl	_ti_natural_to_logical
Ltmp1536:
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
Lloh1555:
	adrp	x8, _gCfg@PAGE
Lloh1556:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp1538:
	add	x0, sp, #168
	add	x1, sp, #160
	bl	_tsp_clamp_button_center
Ltmp1539:
; %bb.283:
	ldr	w0, [x19, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
Lloh1557:
	adrp	x8, _gNatH@PAGE
Lloh1558:
	ldr	d1, [x8, _gNatH@PAGEOFF]
	ldp	d3, d2, [sp, #160]
Ltmp1540:
Lloh1559:
	adrp	x1, _gButtonNatX@PAGE
Lloh1560:
	add	x1, x1, _gButtonNatX@PAGEOFF
Lloh1561:
	adrp	x2, _gButtonNatY@PAGE
Lloh1562:
	add	x2, x2, _gButtonNatY@PAGEOFF
	bl	_ti_logical_to_natural
Ltmp1541:
; %bb.284:
	ldp	d0, d1, [sp, #160]
	str	d1, [x21, _gButtonUx@PAGEOFF]
	str	d0, [x22, _gButtonUy@PAGEOFF]
Lloh1563:
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1564:
	adrp	x8, _gButtonNatX@PAGE
Lloh1565:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh1566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1567:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1542:
	str	d0, [sp]
Lloh1568:
	adrp	x2, l__unnamed_cfstring_.756@PAGE
Lloh1569:
	add	x2, x2, l__unnamed_cfstring_.756@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1543:
; %bb.285:
Ltmp1544:
	mov	x21, x0
Lloh1570:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1571:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1572:
	adrp	x1, l__unnamed_cfstring_.198@PAGE
Lloh1573:
	add	x1, x1, l__unnamed_cfstring_.198@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1545:
; %bb.286:
Ltmp1546:
	mov	x0, x21
	bl	_objc_release
Ltmp1547:
; %bb.287:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1574:
	adrp	x8, _gButtonNatY@PAGE
Lloh1575:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp1548:
	str	d0, [sp]
Lloh1576:
	adrp	x2, l__unnamed_cfstring_.756@PAGE
Lloh1577:
	add	x2, x2, l__unnamed_cfstring_.756@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1549:
; %bb.288:
Ltmp1550:
	mov	x21, x0
Lloh1578:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1579:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1580:
	adrp	x1, l__unnamed_cfstring_.201@PAGE
Lloh1581:
	add	x1, x1, l__unnamed_cfstring_.201@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp1551:
; %bb.289:
Ltmp1552:
	mov	x0, x21
	bl	_objc_release
Ltmp1553:
; %bb.290:
Lloh1582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh1583:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
Ltmp1554:
Lloh1584:
	adrp	x2, l__unnamed_cfstring_.759@PAGE
Lloh1585:
	add	x2, x2, l__unnamed_cfstring_.759@PAGEOFF
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1555:
; %bb.291:
Ltmp1557:
	mov	x0, x20
	bl	_objc_release
Ltmp1558:
LBB14_292:
	mov	w22, #1                         ; =0x1
LBB14_293:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB14_301
; %bb.294:
Ltmp1567:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1568:
; %bb.295:
	tbnz	w0, #0, LBB14_302
; %bb.296:
Ltmp1569:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1570:
; %bb.297:
	mov	x21, x0
Lloh1586:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.761@PAGE
Lloh1587:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.761@PAGEOFF]
Ltmp1571:
	bl	_objc_msgSend
Ltmp1572:
; %bb.298:
Ltmp1573:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1574:
; %bb.299:
Lloh1588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1589:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1575:
Lloh1590:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh1591:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh1592:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1593:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1576:
; %bb.300:
Lloh1594:
	adrp	x8, _gLastError@PAGE
Lloh1595:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1596:
	adrp	x9, l__unnamed_cfstring_.764@PAGE
Lloh1597:
	add	x9, x9, l__unnamed_cfstring_.764@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1577:
Lloh1598:
	adrp	x3, l__unnamed_cfstring_.615@PAGE
Lloh1599:
	add	x3, x3, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1578:
	b	LBB14_314
LBB14_301:
Ltmp1565:
	mov	w0, #0                          ; =0x0
	bl	_tsp_button_show
Ltmp1566:
LBB14_302:
Lloh1600:
	adrp	x8, _gButtonWin@PAGE
Lloh1601:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB14_304
; %bb.303:
Ltmp1580:
	bl	_tsp_layout_button
Ltmp1581:
LBB14_304:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh1602:
	adrp	x9, l__unnamed_cfstring_.427@PAGE
Lloh1603:
	add	x9, x9, l__unnamed_cfstring_.427@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
Ltmp1583:
	bl	_objc_release
Ltmp1584:
; %bb.305:
Ltmp1585:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1586:
; %bb.306:
	mov	x21, x0
Lloh1604:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.761@PAGE
Lloh1605:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.761@PAGEOFF]
Ltmp1587:
	bl	_objc_msgSend
Ltmp1588:
; %bb.307:
Ltmp1589:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp1590:
; %bb.308:
Lloh1606:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1607:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1591:
Lloh1608:
	adrp	x2, l__unnamed_cfstring_.427@PAGE
Lloh1609:
	add	x2, x2, l__unnamed_cfstring_.427@PAGEOFF
Lloh1610:
	adrp	x3, l__unnamed_cfstring_.753@PAGE
Lloh1611:
	add	x3, x3, l__unnamed_cfstring_.753@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
Ltmp1592:
; %bb.309:
Ltmp1593:
Lloh1612:
	adrp	x3, l__unnamed_cfstring_.767@PAGE
Lloh1613:
	add	x3, x3, l__unnamed_cfstring_.767@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	ldr	x2, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1594:
; %bb.310:
Ltmp1595:
Lloh1614:
	adrp	x3, l__unnamed_cfstring_.770@PAGE
Lloh1615:
	add	x3, x3, l__unnamed_cfstring_.770@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	ldr	x2, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1596:
; %bb.311:
Lloh1616:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1617:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1618:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1619:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1597:
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1598:
; %bb.312:
Ltmp1599:
	mov	x21, x0
Lloh1620:
	adrp	x3, l__unnamed_cfstring_.773@PAGE
Lloh1621:
	add	x3, x3, l__unnamed_cfstring_.773@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1600:
; %bb.313:
Ltmp1615:
	mov	x0, x21
	bl	_objc_release
Ltmp1616:
LBB14_314:
Ltmp1617:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1618:
; %bb.315:
Ltmp1619:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1620:
; %bb.316:
Ltmp1621:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1622:
LBB14_317:
Ltmp1623:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1624:
; %bb.318:
	ldur	x8, [x29, #-96]
Lloh1622:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1623:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1624:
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
	tbz	x16, #62, Ltmp2278
	brk	#0xc471
Ltmp2278:
	b	_objc_autoreleaseReturnValue
LBB14_320:
	bl	___stack_chk_fail
LBB14_321:
Ltmp1285:
	b	LBB14_345
LBB14_322:
Ltmp1537:
	b	LBB14_345
LBB14_323:
Ltmp1515:
	b	LBB14_345
LBB14_324:
Ltmp1579:
	b	LBB14_345
LBB14_325:
Ltmp1481:
	b	LBB14_345
LBB14_326:
Ltmp1476:
	b	LBB14_345
LBB14_327:
Ltmp1443:
	b	LBB14_345
LBB14_328:
Ltmp1199:
	b	LBB14_345
LBB14_329:
Ltmp1194:
	b	LBB14_345
LBB14_330:
Ltmp1191:
	b	LBB14_345
LBB14_331:
Ltmp1526:
	b	LBB14_345
LBB14_332:
Ltmp1488:
	b	LBB14_345
LBB14_333:
Ltmp1556:
	b	LBB14_345
LBB14_334:
Ltmp1469:
	b	LBB14_345
LBB14_335:
Ltmp1454:
	b	LBB14_345
LBB14_336:
Ltmp1188:
	mov	x20, x0
	cbnz	w1, LBB14_346
	b	LBB14_356
LBB14_337:
Ltmp1582:
	b	LBB14_345
LBB14_338:
Ltmp1601:
	b	LBB14_345
LBB14_339:
Ltmp1438:
	b	LBB14_345
LBB14_340:
Ltmp1349:
	b	LBB14_345
LBB14_341:
Ltmp1337:
	b	LBB14_345
LBB14_342:
Ltmp1318:
	b	LBB14_345
LBB14_343:
Ltmp1202:
	b	LBB14_345
LBB14_344:
Ltmp1344:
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
Lloh1625:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1626:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1628:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1602:
	str	x21, [sp]
Lloh1629:
	adrp	x2, l__unnamed_cfstring_.776@PAGE
Lloh1630:
	add	x2, x2, l__unnamed_cfstring_.776@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1603:
; %bb.348:
	mov	x22, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x22, [x8, _gLastError@PAGEOFF]
Ltmp1604:
	bl	_objc_release
Ltmp1605:
; %bb.349:
Ltmp1606:
	str	x21, [sp]
Lloh1631:
	adrp	x0, l__unnamed_cfstring_.779@PAGE
Lloh1632:
	add	x0, x0, l__unnamed_cfstring_.779@PAGEOFF
	bl	_rl_log
Ltmp1607:
; %bb.350:
Ltmp1608:
	mov	x0, x22
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1609:
; %bb.351:
Ltmp1611:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Ltmp1612:
; %bb.352:
Ltmp1613:
	mov	x0, x21
	bl	_objc_release
Ltmp1614:
; %bb.353:
	bl	_objc_end_catch
	b	LBB14_317
LBB14_354:
Ltmp1610:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB14_356
LBB14_355:
Ltmp1625:
	mov	x20, x0
LBB14_356:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1219, Lloh1220, Lloh1221
	.loh AdrpLdrGotLdr	Lloh1225, Lloh1226, Lloh1227
	.loh AdrpLdrGotLdr	Lloh1222, Lloh1223, Lloh1224
	.loh AdrpAdd	Lloh1228, Lloh1229
	.loh AdrpAdd	Lloh1230, Lloh1231
	.loh AdrpLdr	Lloh1232, Lloh1233
	.loh AdrpLdrGot	Lloh1234, Lloh1235
	.loh AdrpAdd	Lloh1236, Lloh1237
	.loh AdrpLdr	Lloh1240, Lloh1241
	.loh AdrpAdd	Lloh1238, Lloh1239
	.loh AdrpLdr	Lloh1242, Lloh1243
	.loh AdrpLdr	Lloh1244, Lloh1245
	.loh AdrpLdr	Lloh1260, Lloh1261
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpAdrp	Lloh1256, Lloh1258
	.loh AdrpLdr	Lloh1256, Lloh1257
	.loh AdrpLdr	Lloh1254, Lloh1255
	.loh AdrpAdrp	Lloh1252, Lloh1254
	.loh AdrpLdr	Lloh1252, Lloh1253
	.loh AdrpAdrp	Lloh1250, Lloh1252
	.loh AdrpLdr	Lloh1250, Lloh1251
	.loh AdrpAdrp	Lloh1248, Lloh1250
	.loh AdrpLdr	Lloh1248, Lloh1249
	.loh AdrpAdrp	Lloh1246, Lloh1248
	.loh AdrpLdr	Lloh1246, Lloh1247
	.loh AdrpAdd	Lloh1262, Lloh1263
	.loh AdrpAdd	Lloh1264, Lloh1265
	.loh AdrpAdd	Lloh1266, Lloh1267
	.loh AdrpAdd	Lloh1268, Lloh1269
	.loh AdrpLdr	Lloh1270, Lloh1271
	.loh AdrpLdr	Lloh1272, Lloh1273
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
	.loh AdrpAdd	Lloh1300, Lloh1301
	.loh AdrpLdr	Lloh1302, Lloh1303
	.loh AdrpAdd	Lloh1304, Lloh1305
	.loh AdrpAdd	Lloh1306, Lloh1307
	.loh AdrpAdd	Lloh1308, Lloh1309
	.loh AdrpAdd	Lloh1310, Lloh1311
	.loh AdrpAdd	Lloh1312, Lloh1313
	.loh AdrpAdd	Lloh1314, Lloh1315
	.loh AdrpAdd	Lloh1316, Lloh1317
	.loh AdrpLdr	Lloh1318, Lloh1319
	.loh AdrpAdd	Lloh1320, Lloh1321
	.loh AdrpAdd	Lloh1322, Lloh1323
	.loh AdrpAdd	Lloh1324, Lloh1325
	.loh AdrpAdd	Lloh1326, Lloh1327
	.loh AdrpAdd	Lloh1328, Lloh1329
	.loh AdrpAdd	Lloh1330, Lloh1331
	.loh AdrpAdd	Lloh1332, Lloh1333
	.loh AdrpAdd	Lloh1334, Lloh1335
	.loh AdrpLdr	Lloh1338, Lloh1339
	.loh AdrpAdrp	Lloh1336, Lloh1338
	.loh AdrpLdr	Lloh1336, Lloh1337
	.loh AdrpAdd	Lloh1342, Lloh1343
	.loh AdrpAdd	Lloh1340, Lloh1341
	.loh AdrpAdd	Lloh1346, Lloh1347
	.loh AdrpLdr	Lloh1344, Lloh1345
	.loh AdrpLdr	Lloh1350, Lloh1351
	.loh AdrpAdrp	Lloh1348, Lloh1350
	.loh AdrpLdr	Lloh1348, Lloh1349
	.loh AdrpAdd	Lloh1354, Lloh1355
	.loh AdrpAdd	Lloh1352, Lloh1353
	.loh AdrpAdd	Lloh1358, Lloh1359
	.loh AdrpLdr	Lloh1356, Lloh1357
	.loh AdrpLdr	Lloh1362, Lloh1363
	.loh AdrpAdrp	Lloh1360, Lloh1362
	.loh AdrpLdr	Lloh1360, Lloh1361
	.loh AdrpAdd	Lloh1366, Lloh1367
	.loh AdrpAdd	Lloh1364, Lloh1365
	.loh AdrpAdd	Lloh1370, Lloh1371
	.loh AdrpLdr	Lloh1368, Lloh1369
	.loh AdrpLdr	Lloh1374, Lloh1375
	.loh AdrpAdrp	Lloh1372, Lloh1374
	.loh AdrpLdr	Lloh1372, Lloh1373
	.loh AdrpAdd	Lloh1378, Lloh1379
	.loh AdrpAdd	Lloh1376, Lloh1377
	.loh AdrpAdd	Lloh1382, Lloh1383
	.loh AdrpLdr	Lloh1380, Lloh1381
	.loh AdrpLdr	Lloh1386, Lloh1387
	.loh AdrpAdrp	Lloh1384, Lloh1386
	.loh AdrpLdr	Lloh1384, Lloh1385
	.loh AdrpAdd	Lloh1390, Lloh1391
	.loh AdrpAdd	Lloh1388, Lloh1389
	.loh AdrpAdd	Lloh1394, Lloh1395
	.loh AdrpLdr	Lloh1392, Lloh1393
	.loh AdrpLdr	Lloh1398, Lloh1399
	.loh AdrpAdrp	Lloh1396, Lloh1398
	.loh AdrpLdr	Lloh1396, Lloh1397
	.loh AdrpAdd	Lloh1402, Lloh1403
	.loh AdrpAdd	Lloh1400, Lloh1401
	.loh AdrpAdd	Lloh1406, Lloh1407
	.loh AdrpLdr	Lloh1404, Lloh1405
	.loh AdrpLdr	Lloh1410, Lloh1411
	.loh AdrpAdrp	Lloh1408, Lloh1410
	.loh AdrpLdr	Lloh1408, Lloh1409
	.loh AdrpAdd	Lloh1414, Lloh1415
	.loh AdrpAdd	Lloh1412, Lloh1413
	.loh AdrpAdd	Lloh1418, Lloh1419
	.loh AdrpLdr	Lloh1416, Lloh1417
	.loh AdrpLdr	Lloh1422, Lloh1423
	.loh AdrpAdrp	Lloh1420, Lloh1422
	.loh AdrpLdr	Lloh1420, Lloh1421
	.loh AdrpAdd	Lloh1426, Lloh1427
	.loh AdrpAdd	Lloh1424, Lloh1425
	.loh AdrpAdd	Lloh1430, Lloh1431
	.loh AdrpLdr	Lloh1428, Lloh1429
	.loh AdrpLdr	Lloh1434, Lloh1435
	.loh AdrpAdrp	Lloh1432, Lloh1434
	.loh AdrpLdr	Lloh1432, Lloh1433
	.loh AdrpAdd	Lloh1438, Lloh1439
	.loh AdrpAdd	Lloh1436, Lloh1437
	.loh AdrpAdd	Lloh1442, Lloh1443
	.loh AdrpLdr	Lloh1440, Lloh1441
	.loh AdrpLdr	Lloh1446, Lloh1447
	.loh AdrpAdrp	Lloh1444, Lloh1446
	.loh AdrpLdr	Lloh1444, Lloh1445
	.loh AdrpAdd	Lloh1450, Lloh1451
	.loh AdrpAdd	Lloh1448, Lloh1449
	.loh AdrpAdd	Lloh1454, Lloh1455
	.loh AdrpLdr	Lloh1452, Lloh1453
	.loh AdrpAdd	Lloh1456, Lloh1457
	.loh AdrpLdr	Lloh1460, Lloh1461
	.loh AdrpAdrp	Lloh1458, Lloh1460
	.loh AdrpLdr	Lloh1458, Lloh1459
	.loh AdrpAdd	Lloh1464, Lloh1465
	.loh AdrpAdd	Lloh1462, Lloh1463
	.loh AdrpLdr	Lloh1466, Lloh1467
	.loh AdrpAdd	Lloh1470, Lloh1471
	.loh AdrpLdr	Lloh1468, Lloh1469
	.loh AdrpLdr	Lloh1472, Lloh1473
	.loh AdrpAdd	Lloh1474, Lloh1475
	.loh AdrpLdr	Lloh1476, Lloh1477
	.loh AdrpAdd	Lloh1478, Lloh1479
	.loh AdrpLdr	Lloh1480, Lloh1481
	.loh AdrpAdd	Lloh1482, Lloh1483
	.loh AdrpLdr	Lloh1484, Lloh1485
	.loh AdrpAdd	Lloh1486, Lloh1487
	.loh AdrpAdd	Lloh1488, Lloh1489
	.loh AdrpAdd	Lloh1490, Lloh1491
	.loh AdrpAdd	Lloh1492, Lloh1493
	.loh AdrpAdd	Lloh1496, Lloh1497
	.loh AdrpAdd	Lloh1494, Lloh1495
	.loh AdrpAdd	Lloh1500, Lloh1501
	.loh AdrpAdd	Lloh1498, Lloh1499
	.loh AdrpAdd	Lloh1504, Lloh1505
	.loh AdrpLdr	Lloh1502, Lloh1503
	.loh AdrpAdd	Lloh1506, Lloh1507
	.loh AdrpAdd	Lloh1508, Lloh1509
	.loh AdrpLdr	Lloh1510, Lloh1511
	.loh AdrpAdd	Lloh1516, Lloh1517
	.loh AdrpAdd	Lloh1514, Lloh1515
	.loh AdrpLdr	Lloh1512, Lloh1513
	.loh AdrpAdd	Lloh1525, Lloh1526
	.loh AdrpLdr	Lloh1523, Lloh1524
	.loh AdrpAdrp	Lloh1521, Lloh1523
	.loh AdrpLdr	Lloh1521, Lloh1522
	.loh AdrpAdrp	Lloh1520, Lloh1521
	.loh AdrpAdrp	Lloh1519, Lloh1520
	.loh AdrpAdrp	Lloh1518, Lloh1519
	.loh AdrpAdd	Lloh1529, Lloh1530
	.loh AdrpAdd	Lloh1527, Lloh1528
	.loh AdrpAdd	Lloh1533, Lloh1534
	.loh AdrpLdr	Lloh1531, Lloh1532
	.loh AdrpAdd	Lloh1537, Lloh1538
	.loh AdrpAdd	Lloh1535, Lloh1536
	.loh AdrpAdd	Lloh1541, Lloh1542
	.loh AdrpLdr	Lloh1539, Lloh1540
	.loh AdrpAdd	Lloh1543, Lloh1544
	.loh AdrpAdd	Lloh1547, Lloh1548
	.loh AdrpLdr	Lloh1545, Lloh1546
	.loh AdrpLdr	Lloh1553, Lloh1554
	.loh AdrpAdd	Lloh1551, Lloh1552
	.loh AdrpAdd	Lloh1549, Lloh1550
	.loh AdrpLdr	Lloh1555, Lloh1556
	.loh AdrpAdd	Lloh1561, Lloh1562
	.loh AdrpAdd	Lloh1559, Lloh1560
	.loh AdrpLdr	Lloh1557, Lloh1558
	.loh AdrpAdd	Lloh1568, Lloh1569
	.loh AdrpLdr	Lloh1566, Lloh1567
	.loh AdrpAdrp	Lloh1564, Lloh1566
	.loh AdrpLdr	Lloh1564, Lloh1565
	.loh AdrpAdrp	Lloh1563, Lloh1564
	.loh AdrpAdd	Lloh1572, Lloh1573
	.loh AdrpAdd	Lloh1570, Lloh1571
	.loh AdrpAdd	Lloh1576, Lloh1577
	.loh AdrpLdr	Lloh1574, Lloh1575
	.loh AdrpAdd	Lloh1580, Lloh1581
	.loh AdrpAdd	Lloh1578, Lloh1579
	.loh AdrpAdd	Lloh1584, Lloh1585
	.loh AdrpLdr	Lloh1582, Lloh1583
	.loh AdrpLdr	Lloh1586, Lloh1587
	.loh AdrpAdd	Lloh1592, Lloh1593
	.loh AdrpLdrGot	Lloh1590, Lloh1591
	.loh AdrpLdr	Lloh1588, Lloh1589
	.loh AdrpAdd	Lloh1598, Lloh1599
	.loh AdrpAdd	Lloh1596, Lloh1597
	.loh AdrpLdr	Lloh1594, Lloh1595
	.loh AdrpLdr	Lloh1600, Lloh1601
	.loh AdrpAdd	Lloh1602, Lloh1603
	.loh AdrpLdr	Lloh1604, Lloh1605
	.loh AdrpAdd	Lloh1610, Lloh1611
	.loh AdrpAdd	Lloh1608, Lloh1609
	.loh AdrpLdr	Lloh1606, Lloh1607
	.loh AdrpAdd	Lloh1612, Lloh1613
	.loh AdrpAdd	Lloh1614, Lloh1615
	.loh AdrpLdr	Lloh1618, Lloh1619
	.loh AdrpAdrp	Lloh1616, Lloh1618
	.loh AdrpLdr	Lloh1616, Lloh1617
	.loh AdrpAdd	Lloh1620, Lloh1621
	.loh AdrpLdrGotLdr	Lloh1622, Lloh1623, Lloh1624
	.loh AdrpAdd	Lloh1629, Lloh1630
	.loh AdrpLdr	Lloh1627, Lloh1628
	.loh AdrpAdrp	Lloh1625, Lloh1627
	.loh AdrpLdr	Lloh1625, Lloh1626
	.loh AdrpAdd	Lloh1631, Lloh1632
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
	.uleb128 Ltmp1180-Lfunc_begin12         ;   Call between Lfunc_begin12 and Ltmp1180
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1180-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1183-Ltmp1180              ;   Call between Ltmp1180 and Ltmp1183
	.uleb128 Ltmp1188-Lfunc_begin12         ;     jumps to Ltmp1188
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1183-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1184-Ltmp1183              ;   Call between Ltmp1183 and Ltmp1184
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1184-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1187-Ltmp1184              ;   Call between Ltmp1184 and Ltmp1187
	.uleb128 Ltmp1188-Lfunc_begin12         ;     jumps to Ltmp1188
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1189-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1190-Ltmp1189              ;   Call between Ltmp1189 and Ltmp1190
	.uleb128 Ltmp1191-Lfunc_begin12         ;     jumps to Ltmp1191
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1192-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1193-Ltmp1192              ;   Call between Ltmp1192 and Ltmp1193
	.uleb128 Ltmp1194-Lfunc_begin12         ;     jumps to Ltmp1194
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1195-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1196-Ltmp1195              ;   Call between Ltmp1195 and Ltmp1196
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1196-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1197-Ltmp1196              ;   Call between Ltmp1196 and Ltmp1197
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1197-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1198-Ltmp1197              ;   Call between Ltmp1197 and Ltmp1198
	.uleb128 Ltmp1199-Lfunc_begin12         ;     jumps to Ltmp1199
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1200-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1201-Ltmp1200              ;   Call between Ltmp1200 and Ltmp1201
	.uleb128 Ltmp1202-Lfunc_begin12         ;     jumps to Ltmp1202
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1203-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Ltmp1212-Ltmp1203              ;   Call between Ltmp1203 and Ltmp1212
	.uleb128 Ltmp1344-Lfunc_begin12         ;     jumps to Ltmp1344
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1310-Lfunc_begin12         ; >> Call Site 12 <<
	.uleb128 Ltmp1317-Ltmp1310              ;   Call between Ltmp1310 and Ltmp1317
	.uleb128 Ltmp1318-Lfunc_begin12         ;     jumps to Ltmp1318
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1319-Lfunc_begin12         ; >> Call Site 13 <<
	.uleb128 Ltmp1322-Ltmp1319              ;   Call between Ltmp1319 and Ltmp1322
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1323-Lfunc_begin12         ; >> Call Site 14 <<
	.uleb128 Ltmp1332-Ltmp1323              ;   Call between Ltmp1323 and Ltmp1332
	.uleb128 Ltmp1337-Lfunc_begin12         ;     jumps to Ltmp1337
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1333-Lfunc_begin12         ; >> Call Site 15 <<
	.uleb128 Ltmp1334-Ltmp1333              ;   Call between Ltmp1333 and Ltmp1334
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1335-Lfunc_begin12         ; >> Call Site 16 <<
	.uleb128 Ltmp1336-Ltmp1335              ;   Call between Ltmp1335 and Ltmp1336
	.uleb128 Ltmp1337-Lfunc_begin12         ;     jumps to Ltmp1337
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1338-Lfunc_begin12         ; >> Call Site 17 <<
	.uleb128 Ltmp1339-Ltmp1338              ;   Call between Ltmp1338 and Ltmp1339
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1213-Lfunc_begin12         ; >> Call Site 18 <<
	.uleb128 Ltmp1260-Ltmp1213              ;   Call between Ltmp1213 and Ltmp1260
	.uleb128 Ltmp1344-Lfunc_begin12         ;     jumps to Ltmp1344
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1261-Lfunc_begin12         ; >> Call Site 19 <<
	.uleb128 Ltmp1284-Ltmp1261              ;   Call between Ltmp1261 and Ltmp1284
	.uleb128 Ltmp1285-Lfunc_begin12         ;     jumps to Ltmp1285
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1286-Lfunc_begin12         ; >> Call Site 20 <<
	.uleb128 Ltmp1287-Ltmp1286              ;   Call between Ltmp1286 and Ltmp1287
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1342-Lfunc_begin12         ; >> Call Site 21 <<
	.uleb128 Ltmp1343-Ltmp1342              ;   Call between Ltmp1342 and Ltmp1343
	.uleb128 Ltmp1344-Lfunc_begin12         ;     jumps to Ltmp1344
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1345-Lfunc_begin12         ; >> Call Site 22 <<
	.uleb128 Ltmp1346-Ltmp1345              ;   Call between Ltmp1345 and Ltmp1346
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1271-Lfunc_begin12         ; >> Call Site 23 <<
	.uleb128 Ltmp1280-Ltmp1271              ;   Call between Ltmp1271 and Ltmp1280
	.uleb128 Ltmp1285-Lfunc_begin12         ;     jumps to Ltmp1285
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1347-Lfunc_begin12         ; >> Call Site 24 <<
	.uleb128 Ltmp1348-Ltmp1347              ;   Call between Ltmp1347 and Ltmp1348
	.uleb128 Ltmp1349-Lfunc_begin12         ;     jumps to Ltmp1349
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1350-Lfunc_begin12         ; >> Call Site 25 <<
	.uleb128 Ltmp1351-Ltmp1350              ;   Call between Ltmp1350 and Ltmp1351
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1352-Lfunc_begin12         ; >> Call Site 26 <<
	.uleb128 Ltmp1357-Ltmp1352              ;   Call between Ltmp1352 and Ltmp1357
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1358-Lfunc_begin12         ; >> Call Site 27 <<
	.uleb128 Ltmp1359-Ltmp1358              ;   Call between Ltmp1358 and Ltmp1359
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1360-Lfunc_begin12         ; >> Call Site 28 <<
	.uleb128 Ltmp1365-Ltmp1360              ;   Call between Ltmp1360 and Ltmp1365
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1366-Lfunc_begin12         ; >> Call Site 29 <<
	.uleb128 Ltmp1367-Ltmp1366              ;   Call between Ltmp1366 and Ltmp1367
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1368-Lfunc_begin12         ; >> Call Site 30 <<
	.uleb128 Ltmp1373-Ltmp1368              ;   Call between Ltmp1368 and Ltmp1373
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1374-Lfunc_begin12         ; >> Call Site 31 <<
	.uleb128 Ltmp1375-Ltmp1374              ;   Call between Ltmp1374 and Ltmp1375
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1376-Lfunc_begin12         ; >> Call Site 32 <<
	.uleb128 Ltmp1381-Ltmp1376              ;   Call between Ltmp1376 and Ltmp1381
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1382-Lfunc_begin12         ; >> Call Site 33 <<
	.uleb128 Ltmp1383-Ltmp1382              ;   Call between Ltmp1382 and Ltmp1383
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1384-Lfunc_begin12         ; >> Call Site 34 <<
	.uleb128 Ltmp1389-Ltmp1384              ;   Call between Ltmp1384 and Ltmp1389
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1390-Lfunc_begin12         ; >> Call Site 35 <<
	.uleb128 Ltmp1391-Ltmp1390              ;   Call between Ltmp1390 and Ltmp1391
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1392-Lfunc_begin12         ; >> Call Site 36 <<
	.uleb128 Ltmp1397-Ltmp1392              ;   Call between Ltmp1392 and Ltmp1397
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1398-Lfunc_begin12         ; >> Call Site 37 <<
	.uleb128 Ltmp1399-Ltmp1398              ;   Call between Ltmp1398 and Ltmp1399
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1400-Lfunc_begin12         ; >> Call Site 38 <<
	.uleb128 Ltmp1405-Ltmp1400              ;   Call between Ltmp1400 and Ltmp1405
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1406-Lfunc_begin12         ; >> Call Site 39 <<
	.uleb128 Ltmp1407-Ltmp1406              ;   Call between Ltmp1406 and Ltmp1407
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1408-Lfunc_begin12         ; >> Call Site 40 <<
	.uleb128 Ltmp1413-Ltmp1408              ;   Call between Ltmp1408 and Ltmp1413
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1414-Lfunc_begin12         ; >> Call Site 41 <<
	.uleb128 Ltmp1415-Ltmp1414              ;   Call between Ltmp1414 and Ltmp1415
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1416-Lfunc_begin12         ; >> Call Site 42 <<
	.uleb128 Ltmp1421-Ltmp1416              ;   Call between Ltmp1416 and Ltmp1421
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1422-Lfunc_begin12         ; >> Call Site 43 <<
	.uleb128 Ltmp1423-Ltmp1422              ;   Call between Ltmp1422 and Ltmp1423
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1424-Lfunc_begin12         ; >> Call Site 44 <<
	.uleb128 Ltmp1429-Ltmp1424              ;   Call between Ltmp1424 and Ltmp1429
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1430-Lfunc_begin12         ; >> Call Site 45 <<
	.uleb128 Ltmp1431-Ltmp1430              ;   Call between Ltmp1430 and Ltmp1431
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1432-Lfunc_begin12         ; >> Call Site 46 <<
	.uleb128 Ltmp1437-Ltmp1432              ;   Call between Ltmp1432 and Ltmp1437
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1439-Lfunc_begin12         ; >> Call Site 47 <<
	.uleb128 Ltmp1440-Ltmp1439              ;   Call between Ltmp1439 and Ltmp1440
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1441-Lfunc_begin12         ; >> Call Site 48 <<
	.uleb128 Ltmp1442-Ltmp1441              ;   Call between Ltmp1441 and Ltmp1442
	.uleb128 Ltmp1443-Lfunc_begin12         ;     jumps to Ltmp1443
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1444-Lfunc_begin12         ; >> Call Site 49 <<
	.uleb128 Ltmp1453-Ltmp1444              ;   Call between Ltmp1444 and Ltmp1453
	.uleb128 Ltmp1454-Lfunc_begin12         ;     jumps to Ltmp1454
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1455-Lfunc_begin12         ; >> Call Site 50 <<
	.uleb128 Ltmp1458-Ltmp1455              ;   Call between Ltmp1455 and Ltmp1458
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1459-Lfunc_begin12         ; >> Call Site 51 <<
	.uleb128 Ltmp1468-Ltmp1459              ;   Call between Ltmp1459 and Ltmp1468
	.uleb128 Ltmp1469-Lfunc_begin12         ;     jumps to Ltmp1469
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1470-Lfunc_begin12         ; >> Call Site 52 <<
	.uleb128 Ltmp1473-Ltmp1470              ;   Call between Ltmp1470 and Ltmp1473
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1474-Lfunc_begin12         ; >> Call Site 53 <<
	.uleb128 Ltmp1475-Ltmp1474              ;   Call between Ltmp1474 and Ltmp1475
	.uleb128 Ltmp1476-Lfunc_begin12         ;     jumps to Ltmp1476
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1477-Lfunc_begin12         ; >> Call Site 54 <<
	.uleb128 Ltmp1478-Ltmp1477              ;   Call between Ltmp1477 and Ltmp1478
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1479-Lfunc_begin12         ; >> Call Site 55 <<
	.uleb128 Ltmp1480-Ltmp1479              ;   Call between Ltmp1479 and Ltmp1480
	.uleb128 Ltmp1481-Lfunc_begin12         ;     jumps to Ltmp1481
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1482-Lfunc_begin12         ; >> Call Site 56 <<
	.uleb128 Ltmp1483-Ltmp1482              ;   Call between Ltmp1482 and Ltmp1483
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1484-Lfunc_begin12         ; >> Call Site 57 <<
	.uleb128 Ltmp1487-Ltmp1484              ;   Call between Ltmp1484 and Ltmp1487
	.uleb128 Ltmp1488-Lfunc_begin12         ;     jumps to Ltmp1488
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1489-Lfunc_begin12         ; >> Call Site 58 <<
	.uleb128 Ltmp1490-Ltmp1489              ;   Call between Ltmp1489 and Ltmp1490
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1491-Lfunc_begin12         ; >> Call Site 59 <<
	.uleb128 Ltmp1494-Ltmp1491              ;   Call between Ltmp1491 and Ltmp1494
	.uleb128 Ltmp1582-Lfunc_begin12         ;     jumps to Ltmp1582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1495-Lfunc_begin12         ; >> Call Site 60 <<
	.uleb128 Ltmp1496-Ltmp1495              ;   Call between Ltmp1495 and Ltmp1496
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1559-Lfunc_begin12         ; >> Call Site 61 <<
	.uleb128 Ltmp1564-Ltmp1559              ;   Call between Ltmp1559 and Ltmp1564
	.uleb128 Ltmp1582-Lfunc_begin12         ;     jumps to Ltmp1582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1516-Lfunc_begin12         ; >> Call Site 62 <<
	.uleb128 Ltmp1523-Ltmp1516              ;   Call between Ltmp1516 and Ltmp1523
	.uleb128 Ltmp1526-Lfunc_begin12         ;     jumps to Ltmp1526
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1497-Lfunc_begin12         ; >> Call Site 63 <<
	.uleb128 Ltmp1504-Ltmp1497              ;   Call between Ltmp1497 and Ltmp1504
	.uleb128 Ltmp1515-Lfunc_begin12         ;     jumps to Ltmp1515
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1505-Lfunc_begin12         ; >> Call Site 64 <<
	.uleb128 Ltmp1506-Ltmp1505              ;   Call between Ltmp1505 and Ltmp1506
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1507-Lfunc_begin12         ; >> Call Site 65 <<
	.uleb128 Ltmp1510-Ltmp1507              ;   Call between Ltmp1507 and Ltmp1510
	.uleb128 Ltmp1515-Lfunc_begin12         ;     jumps to Ltmp1515
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1511-Lfunc_begin12         ; >> Call Site 66 <<
	.uleb128 Ltmp1512-Ltmp1511              ;   Call between Ltmp1511 and Ltmp1512
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1513-Lfunc_begin12         ; >> Call Site 67 <<
	.uleb128 Ltmp1514-Ltmp1513              ;   Call between Ltmp1513 and Ltmp1514
	.uleb128 Ltmp1515-Lfunc_begin12         ;     jumps to Ltmp1515
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1524-Lfunc_begin12         ; >> Call Site 68 <<
	.uleb128 Ltmp1525-Ltmp1524              ;   Call between Ltmp1524 and Ltmp1525
	.uleb128 Ltmp1526-Lfunc_begin12         ;     jumps to Ltmp1526
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1525-Lfunc_begin12         ; >> Call Site 69 <<
	.uleb128 Ltmp1527-Ltmp1525              ;   Call between Ltmp1525 and Ltmp1527
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1527-Lfunc_begin12         ; >> Call Site 70 <<
	.uleb128 Ltmp1532-Ltmp1527              ;   Call between Ltmp1527 and Ltmp1532
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1533-Lfunc_begin12         ; >> Call Site 71 <<
	.uleb128 Ltmp1534-Ltmp1533              ;   Call between Ltmp1533 and Ltmp1534
	.uleb128 Ltmp1556-Lfunc_begin12         ;     jumps to Ltmp1556
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1535-Lfunc_begin12         ; >> Call Site 72 <<
	.uleb128 Ltmp1536-Ltmp1535              ;   Call between Ltmp1535 and Ltmp1536
	.uleb128 Ltmp1537-Lfunc_begin12         ;     jumps to Ltmp1537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1538-Lfunc_begin12         ; >> Call Site 73 <<
	.uleb128 Ltmp1545-Ltmp1538              ;   Call between Ltmp1538 and Ltmp1545
	.uleb128 Ltmp1556-Lfunc_begin12         ;     jumps to Ltmp1556
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1546-Lfunc_begin12         ; >> Call Site 74 <<
	.uleb128 Ltmp1547-Ltmp1546              ;   Call between Ltmp1546 and Ltmp1547
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1548-Lfunc_begin12         ; >> Call Site 75 <<
	.uleb128 Ltmp1551-Ltmp1548              ;   Call between Ltmp1548 and Ltmp1551
	.uleb128 Ltmp1556-Lfunc_begin12         ;     jumps to Ltmp1556
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1552-Lfunc_begin12         ; >> Call Site 76 <<
	.uleb128 Ltmp1553-Ltmp1552              ;   Call between Ltmp1552 and Ltmp1553
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1554-Lfunc_begin12         ; >> Call Site 77 <<
	.uleb128 Ltmp1555-Ltmp1554              ;   Call between Ltmp1554 and Ltmp1555
	.uleb128 Ltmp1556-Lfunc_begin12         ;     jumps to Ltmp1556
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1557-Lfunc_begin12         ; >> Call Site 78 <<
	.uleb128 Ltmp1558-Ltmp1557              ;   Call between Ltmp1557 and Ltmp1558
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1567-Lfunc_begin12         ; >> Call Site 79 <<
	.uleb128 Ltmp1568-Ltmp1567              ;   Call between Ltmp1567 and Ltmp1568
	.uleb128 Ltmp1582-Lfunc_begin12         ;     jumps to Ltmp1582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1569-Lfunc_begin12         ; >> Call Site 80 <<
	.uleb128 Ltmp1572-Ltmp1569              ;   Call between Ltmp1569 and Ltmp1572
	.uleb128 Ltmp1579-Lfunc_begin12         ;     jumps to Ltmp1579
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1573-Lfunc_begin12         ; >> Call Site 81 <<
	.uleb128 Ltmp1574-Ltmp1573              ;   Call between Ltmp1573 and Ltmp1574
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1575-Lfunc_begin12         ; >> Call Site 82 <<
	.uleb128 Ltmp1578-Ltmp1575              ;   Call between Ltmp1575 and Ltmp1578
	.uleb128 Ltmp1579-Lfunc_begin12         ;     jumps to Ltmp1579
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1565-Lfunc_begin12         ; >> Call Site 83 <<
	.uleb128 Ltmp1581-Ltmp1565              ;   Call between Ltmp1565 and Ltmp1581
	.uleb128 Ltmp1582-Lfunc_begin12         ;     jumps to Ltmp1582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1583-Lfunc_begin12         ; >> Call Site 84 <<
	.uleb128 Ltmp1584-Ltmp1583              ;   Call between Ltmp1583 and Ltmp1584
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1585-Lfunc_begin12         ; >> Call Site 85 <<
	.uleb128 Ltmp1588-Ltmp1585              ;   Call between Ltmp1585 and Ltmp1588
	.uleb128 Ltmp1601-Lfunc_begin12         ;     jumps to Ltmp1601
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1589-Lfunc_begin12         ; >> Call Site 86 <<
	.uleb128 Ltmp1590-Ltmp1589              ;   Call between Ltmp1589 and Ltmp1590
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1591-Lfunc_begin12         ; >> Call Site 87 <<
	.uleb128 Ltmp1600-Ltmp1591              ;   Call between Ltmp1591 and Ltmp1600
	.uleb128 Ltmp1601-Lfunc_begin12         ;     jumps to Ltmp1601
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1615-Lfunc_begin12         ; >> Call Site 88 <<
	.uleb128 Ltmp1624-Ltmp1615              ;   Call between Ltmp1615 and Ltmp1624
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1624-Lfunc_begin12         ; >> Call Site 89 <<
	.uleb128 Ltmp1602-Ltmp1624              ;   Call between Ltmp1624 and Ltmp1602
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1602-Lfunc_begin12         ; >> Call Site 90 <<
	.uleb128 Ltmp1603-Ltmp1602              ;   Call between Ltmp1602 and Ltmp1603
	.uleb128 Ltmp1610-Lfunc_begin12         ;     jumps to Ltmp1610
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1603-Lfunc_begin12         ; >> Call Site 91 <<
	.uleb128 Ltmp1604-Ltmp1603              ;   Call between Ltmp1603 and Ltmp1604
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1604-Lfunc_begin12         ; >> Call Site 92 <<
	.uleb128 Ltmp1605-Ltmp1604              ;   Call between Ltmp1604 and Ltmp1605
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1606-Lfunc_begin12         ; >> Call Site 93 <<
	.uleb128 Ltmp1609-Ltmp1606              ;   Call between Ltmp1606 and Ltmp1609
	.uleb128 Ltmp1610-Lfunc_begin12         ;     jumps to Ltmp1610
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1611-Lfunc_begin12         ; >> Call Site 94 <<
	.uleb128 Ltmp1614-Ltmp1611              ;   Call between Ltmp1611 and Ltmp1614
	.uleb128 Ltmp1625-Lfunc_begin12         ;     jumps to Ltmp1625
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1614-Lfunc_begin12         ; >> Call Site 95 <<
	.uleb128 Lfunc_end12-Ltmp1614           ;   Call between Ltmp1614 and Lfunc_end12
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
Ltmp2279:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2279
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
Lloh1633:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1634:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1635:
	ldr	x8, [x8]
Lloh1636:
	adrp	x9, l__unnamed_cfstring_.34@PAGE
Lloh1637:
	add	x9, x9, l__unnamed_cfstring_.34@PAGEOFF
Lloh1638:
	adrp	x10, ___kCFBooleanFalse@GOTPAGE
Lloh1639:
	ldr	x10, [x10, ___kCFBooleanFalse@GOTPAGEOFF]
	stur	x8, [x29, #-40]
Lloh1640:
	adrp	x8, l__unnamed_cfstring_.39@PAGE
Lloh1641:
	add	x8, x8, l__unnamed_cfstring_.39@PAGEOFF
Lloh1642:
	adrp	x11, l__unnamed_cfstring_@PAGE
Lloh1643:
	add	x11, x11, l__unnamed_cfstring_@PAGEOFF
	stp	x9, x8, [sp, #8]
	stp	x10, x11, [sp, #56]
Lloh1644:
	adrp	x8, l__unnamed_cfstring_.50@PAGE
Lloh1645:
	add	x8, x8, l__unnamed_cfstring_.50@PAGEOFF
	str	x8, [sp, #24]
Lloh1646:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1647:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1648:
	adrp	x8, _gInstalled@PAGE
	ldrb	w21, [x8, _gInstalled@PAGEOFF]
Lloh1649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1650:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	bl	_objc_retain
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1651:
	adrp	x8, l__unnamed_cfstring_.615@PAGE
Lloh1652:
	add	x8, x8, l__unnamed_cfstring_.615@PAGEOFF
	cmp	x19, #0
	csel	x9, x8, x19, eq
	stp	x0, x9, [sp, #72]
Lloh1653:
	adrp	x10, l__unnamed_cfstring_.612@PAGE
Lloh1654:
	add	x10, x10, l__unnamed_cfstring_.612@PAGEOFF
	stp	x8, x10, [sp, #32]
Lloh1655:
	adrp	x8, l__unnamed_cfstring_.72@PAGE
Lloh1656:
	add	x8, x8, l__unnamed_cfstring_.72@PAGEOFF
	str	x8, [sp, #48]
Lloh1657:
	adrp	x8, l__unnamed_cfstring_.69@PAGE
Lloh1658:
	add	x8, x8, l__unnamed_cfstring_.69@PAGEOFF
	stp	x9, x8, [sp, #88]
Lloh1659:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGE
Lloh1660:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.167@PAGEOFF]
Lloh1661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh1662:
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
Lloh1663:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1664:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1665:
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
	tbz	x16, #62, Ltmp2280
	brk	#0xc471
Ltmp2280:
	b	_objc_autoreleaseReturnValue
LBB15_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1663, Lloh1664, Lloh1665
	.loh AdrpLdr	Lloh1661, Lloh1662
	.loh AdrpAdrp	Lloh1659, Lloh1661
	.loh AdrpLdr	Lloh1659, Lloh1660
	.loh AdrpAdd	Lloh1657, Lloh1658
	.loh AdrpAdd	Lloh1655, Lloh1656
	.loh AdrpAdd	Lloh1653, Lloh1654
	.loh AdrpAdd	Lloh1651, Lloh1652
	.loh AdrpLdr	Lloh1649, Lloh1650
	.loh AdrpAdrp	Lloh1648, Lloh1649
	.loh AdrpAdrp	Lloh1646, Lloh1648
	.loh AdrpLdr	Lloh1646, Lloh1647
	.loh AdrpAdd	Lloh1644, Lloh1645
	.loh AdrpAdd	Lloh1642, Lloh1643
	.loh AdrpAdd	Lloh1640, Lloh1641
	.loh AdrpLdrGot	Lloh1638, Lloh1639
	.loh AdrpAdd	Lloh1636, Lloh1637
	.loh AdrpLdrGotLdr	Lloh1633, Lloh1634, Lloh1635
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
Lloh1666:
	adrp	x0, _gMachine@PAGE
Lloh1667:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cmp	w0, #0
	cset	w8, ne
	ldrb	w9, [x20, _gPendingDown@PAGEOFF]
	orr	w21, w8, w9
LBB16_4:
Lloh1668:
	adrp	x0, _gLock@PAGE
Lloh1669:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	tbnz	w21, #0, LBB16_9
; %bb.5:
Lloh1670:
	adrp	x8, _gShared@PAGE
Lloh1671:
	ldr	w8, [x8, _gShared@PAGEOFF]
	cbnz	w8, LBB16_9
; %bb.6:
Lloh1672:
	adrp	x8, _gShared@PAGE+4
Lloh1673:
	add	x8, x8, _gShared@PAGEOFF+4
	ldp	w22, w21, [x8]
Lloh1674:
	adrp	x0, _gLock@PAGE
Lloh1675:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	cbnz	w22, LBB16_10
; %bb.7:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	tbz	w8, #0, LBB16_18
LBB16_8:
Lloh1676:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh1677:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh1678:
	adrp	x8, l__unnamed_cfstring_.1146@PAGE
Lloh1679:
	add	x8, x8, l__unnamed_cfstring_.1146@PAGEOFF
	cmp	x0, #0
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
	b	LBB16_17
LBB16_9:
Lloh1680:
	adrp	x0, _gLock@PAGE
Lloh1681:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
LBB16_10:
Lloh1682:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh1683:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh1684:
	adrp	x0, l__unnamed_cfstring_.1149@PAGE
Lloh1685:
	add	x0, x0, l__unnamed_cfstring_.1149@PAGEOFF
	bl	_rl_log
Lloh1686:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh1687:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh1688:
	adrp	x8, l__unnamed_cfstring_.1152@PAGE
Lloh1689:
	add	x8, x8, l__unnamed_cfstring_.1152@PAGEOFF
	cmp	x0, #0
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_end_session
	ldrb	w8, [x20, _gPendingDown@PAGEOFF]
	tbnz	w8, #0, LBB16_12
; %bb.11:
Lloh1690:
	adrp	x0, _gMachine@PAGE
Lloh1691:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	cbz	w0, LBB16_16
LBB16_12:
Lloh1692:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1693:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1694:
	ldr	w8, [x8]
	cbz	w8, LBB16_15
; %bb.13:
Lloh1695:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh1696:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh1697:
	ldr	w8, [x8]
	cbz	w8, LBB16_15
; %bb.14:
Lloh1698:
	adrp	x0, l__unnamed_cfstring_.1152@PAGE
Lloh1699:
	add	x0, x0, l__unnamed_cfstring_.1152@PAGEOFF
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
	tbz	x16, #62, Ltmp2281
	brk	#0xc471
Ltmp2281:
	b	_objc_release
LBB16_18:
Lloh1700:
	adrp	x8, _gPassThrough@PAGE
Lloh1701:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbnz	w8, LBB16_8
; %bb.19:
	adrp	x8, _gSimHiddenFallback@PAGE
	ldrb	w8, [x8, _gSimHiddenFallback@PAGEOFF]
	tbnz	w8, #0, LBB16_8
; %bb.20:
	cbnz	w21, LBB16_8
	b	LBB16_17
	.loh AdrpAdd	Lloh1666, Lloh1667
	.loh AdrpAdd	Lloh1668, Lloh1669
	.loh AdrpLdr	Lloh1670, Lloh1671
	.loh AdrpAdd	Lloh1674, Lloh1675
	.loh AdrpAdd	Lloh1672, Lloh1673
	.loh AdrpAdd	Lloh1678, Lloh1679
	.loh AdrpLdr	Lloh1676, Lloh1677
	.loh AdrpAdd	Lloh1680, Lloh1681
	.loh AdrpAdd	Lloh1688, Lloh1689
	.loh AdrpLdr	Lloh1686, Lloh1687
	.loh AdrpAdd	Lloh1684, Lloh1685
	.loh AdrpAdd	Lloh1682, Lloh1683
	.loh AdrpAdd	Lloh1690, Lloh1691
	.loh AdrpLdrGotLdr	Lloh1692, Lloh1693, Lloh1694
	.loh AdrpLdrGotLdr	Lloh1695, Lloh1696, Lloh1697
	.loh AdrpAdd	Lloh1698, Lloh1699
	.loh AdrpAdd	Lloh1700, Lloh1701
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
Lloh1702:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh1703:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB17_4
; %bb.1:
Lloh1704:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1154@PAGE
Lloh1705:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1154@PAGEOFF]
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
Lloh1706:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1707:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB17_11
; %bb.5:
Lloh1708:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1155@PAGE
Lloh1709:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1155@PAGEOFF]
Lloh1710:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1157@PAGE
Lloh1711:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1157@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh1712:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1159@PAGE
Lloh1713:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1159@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh1714:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh1715:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	cbz	x0, LBB17_10
; %bb.6:
	str	xzr, [sp, #8]
	mov	x0, x21
	bl	_objc_retainAutorelease
Lloh1716:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.706@PAGE
Lloh1717:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.706@PAGEOFF]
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
	.loh AdrpLdr	Lloh1702, Lloh1703
	.loh AdrpLdr	Lloh1704, Lloh1705
	.loh AdrpLdr	Lloh1706, Lloh1707
	.loh AdrpLdr	Lloh1714, Lloh1715
	.loh AdrpLdr	Lloh1712, Lloh1713
	.loh AdrpLdr	Lloh1710, Lloh1711
	.loh AdrpAdrp	Lloh1708, Lloh1710
	.loh AdrpLdr	Lloh1708, Lloh1709
	.loh AdrpLdr	Lloh1716, Lloh1717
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
Lloh1718:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1719:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB18_3
; %bb.1:
Lloh1720:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1155@PAGE
Lloh1721:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1155@PAGEOFF]
Lloh1722:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1157@PAGE
Lloh1723:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1157@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh1724:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1159@PAGE
Lloh1725:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1159@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh1726:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh1727:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB18_4
; %bb.2:
Lloh1728:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.714@PAGE
Lloh1729:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.714@PAGEOFF]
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
	tbz	x16, #62, Ltmp2282
	brk	#0xc471
Ltmp2282:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh1718, Lloh1719
	.loh AdrpLdr	Lloh1726, Lloh1727
	.loh AdrpLdr	Lloh1724, Lloh1725
	.loh AdrpLdr	Lloh1722, Lloh1723
	.loh AdrpAdrp	Lloh1720, Lloh1722
	.loh AdrpLdr	Lloh1720, Lloh1721
	.loh AdrpLdr	Lloh1728, Lloh1729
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
	cbz	w0, LBB19_54
; %bb.1:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	tbz	w8, #0, LBB19_64
; %bb.2:
	adrp	x22, _gButtonView@PAGE
	ldr	x8, [x22, _gButtonView@PAGEOFF]
Lloh1730:
	adrp	x9, _gButtonLabel@PAGE
Lloh1731:
	ldr	x9, [x9, _gButtonLabel@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	ccmp	x9, #0, #4, ne
	b.ne	LBB19_71
; %bb.3:
	adrp	x8, _gInstalled@PAGE
	ldrb	w8, [x8, _gInstalled@PAGEOFF]
Lloh1732:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh1733:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh1734:
	ldr	w9, [x9]
Lloh1735:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh1736:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh1737:
	ldr	w10, [x10]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	b.eq	LBB19_85
; %bb.4:
Ltmp1632:
	bl	_tsp_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1633:
; %bb.5:
	mov	x23, x0
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.1166@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.1170@PAGE
	cbz	x0, LBB19_9
; %bb.6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1166@PAGEOFF]
Ltmp1635:
	bl	_objc_alloc
Ltmp1636:
; %bb.7:
Lloh1738:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1168@PAGE
Lloh1739:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1168@PAGEOFF]
Ltmp1637:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1638:
; %bb.8:
	mov	x20, x0
	cbnz	x0, LBB19_14
LBB19_9:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1166@PAGEOFF]
Ltmp1640:
	bl	_objc_alloc
Ltmp1641:
; %bb.10:
	mov	x20, x0
Lloh1740:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1069@PAGE
Lloh1741:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1069@PAGEOFF]
Lloh1742:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1071@PAGE
Lloh1743:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1071@PAGEOFF]
Ltmp1642:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1643:
; %bb.11:
	mov	x21, x0
Lloh1744:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1073@PAGE
Lloh1745:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1073@PAGEOFF]
Ltmp1644:
	bl	_objc_msgSend
Ltmp1645:
; %bb.12:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.1170@PAGEOFF]
Ltmp1646:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1647:
; %bb.13:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB19_84
LBB19_14:
	str	x23, [sp, #40]                  ; 8-byte Folded Spill
Lloh1746:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGE
Lloh1747:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGEOFF]
Lloh1748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1175@PAGE
Lloh1749:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.1175@PAGEOFF]
Ltmp1649:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1650:
; %bb.15:
	mov	x21, x0
Lloh1750:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1044@PAGE
Lloh1751:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.1044@PAGEOFF]
Ltmp1651:
	mov	x0, x20
	mov	x1, x26
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1652:
; %bb.16:
	mov	x0, x21
	bl	_objc_release
Lloh1752:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1177@PAGE
Lloh1753:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.1177@PAGEOFF]
Ltmp1653:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1654:
; %bb.17:
Lloh1754:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh1755:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh1756:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d8, d0, d1
Lloh1757:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1179@PAGE
Lloh1758:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1179@PAGEOFF]
Ltmp1655:
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp1656:
; %bb.18:
Lloh1759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1181@PAGE
Lloh1760:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.1181@PAGEOFF]
Ltmp1657:
	mov	x0, x20
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1658:
; %bb.19:
Lloh1761:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.951@PAGE
Lloh1762:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.951@PAGEOFF]
Ltmp1659:
	mov	x0, x20
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1660:
; %bb.20:
Lloh1763:
	adrp	x8, _gCfg@PAGE
Lloh1764:
	ldr	d9, [x8, _gCfg@PAGEOFF]
Lloh1765:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1182@PAGE
Lloh1766:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1182@PAGEOFF]
Ltmp1662:
	bl	_objc_alloc
Ltmp1663:
; %bb.21:
	ldr	x24, [x24, _OBJC_SELECTOR_REFERENCES_.1170@PAGEOFF]
Ltmp1664:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x24
	mov.16b	v2, v9
	mov.16b	v3, v9
	bl	_objc_msgSend
Ltmp1665:
; %bb.22:
	mov	x21, x0
	cbz	x0, LBB19_68
; %bb.23:
Lloh1767:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGE
Lloh1768:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGEOFF]
Lloh1769:
	adrp	x8, _gCfg@PAGE+8
Lloh1770:
	ldr	d3, [x8, _gCfg@PAGEOFF+8]
Lloh1771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1042@PAGE
Lloh1772:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1042@PAGEOFF]
Ltmp1666:
Lloh1773:
	adrp	x8, lCPI19_0@PAGE
Lloh1774:
	ldr	d0, [x8, lCPI19_0@PAGEOFF]
Lloh1775:
	adrp	x8, lCPI19_1@PAGE
Lloh1776:
	ldr	d1, [x8, lCPI19_1@PAGEOFF]
	fmov	d2, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1667:
; %bb.24:
Ltmp1668:
	mov	x28, x0
	mov	x0, x21
	mov	x1, x26
	mov	x2, x28
	bl	_objc_msgSend
Ltmp1669:
; %bb.25:
	mov	x0, x28
	bl	_objc_release
Ltmp1670:
	mov	x0, x21
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1671:
; %bb.26:
Ltmp1672:
	mov	x0, x21
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1673:
; %bb.27:
Lloh1777:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1187@PAGE
Lloh1778:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1187@PAGEOFF]
Ltmp1674:
	mov	x0, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1675:
; %bb.28:
Lloh1779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGE
Lloh1780:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGEOFF]
Ltmp1676:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1677:
; %bb.29:
	mov	x28, x0
Lloh1781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1189@PAGE
Lloh1782:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1189@PAGEOFF]
Ltmp1678:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1679:
; %bb.30:
	mov	x0, x28
	bl	_objc_release
	adrp	x28, _gCfg@PAGE+80
	ldr	w0, [x28, _gCfg@PAGEOFF+80]
Ltmp1680:
	mov.16b	v0, v9
	bl	_tsp_corner_radius
Ltmp1681:
; %bb.31:
Ltmp1682:
	mov.16b	v10, v0
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1683:
; %bb.32:
	mov	x27, x0
Lloh1783:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1128@PAGE
Lloh1784:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1128@PAGEOFF]
Ltmp1684:
	mov.16b	v0, v10
	bl	_objc_msgSend
Ltmp1685:
; %bb.33:
	mov	x0, x27
	bl	_objc_release
Lloh1785:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1190@PAGE
Lloh1786:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1190@PAGEOFF]
Ltmp1687:
	bl	_objc_alloc
Ltmp1688:
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
; %bb.34:
	fmov	d0, #-12.00000000
	fadd	d2, d9, d0
Ltmp1689:
	fmov	d0, #6.00000000
	fmov	d1, #6.00000000
	mov	x1, x24
	mov.16b	v3, v2
	bl	_objc_msgSend
Ltmp1690:
; %bb.35:
	mov	x24, x0
Lloh1787:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGE
Lloh1788:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGEOFF]
Ltmp1691:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1692:
; %bb.36:
Ltmp1693:
	mov	x25, x0
	mov	x0, x24
	mov	x1, x26
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1694:
; %bb.37:
	mov	x0, x25
	bl	_objc_release
Lloh1789:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1046@PAGE
Lloh1790:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1046@PAGEOFF]
Ltmp1695:
Lloh1791:
	adrp	x2, l__unnamed_cfstring_.1027@PAGE
Lloh1792:
	add	x2, x2, l__unnamed_cfstring_.1027@PAGEOFF
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1696:
; %bb.38:
Lloh1793:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGE
Lloh1794:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGEOFF]
Lloh1795:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1192@PAGE
Lloh1796:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1192@PAGEOFF]
Ltmp1697:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1698:
; %bb.39:
	mov	x25, x0
Lloh1797:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1194@PAGE
Lloh1798:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1194@PAGEOFF]
Ltmp1699:
	mov	x0, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1700:
; %bb.40:
	mov	x0, x25
	bl	_objc_release
Lloh1799:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1047@PAGE
Lloh1800:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1047@PAGEOFF]
Lloh1801:
	adrp	x8, lCPI19_2@PAGE
Lloh1802:
	ldr	d0, [x8, lCPI19_2@PAGEOFF]
	fmul	d0, d9, d0
	fmov	d1, #26.00000000
	fminnm	d0, d0, d1
	fmov	d1, #11.00000000
	fmaxnm	d0, d0, d1
Lloh1803:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1049@PAGE
Lloh1804:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1049@PAGEOFF]
Ltmp1701:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1702:
; %bb.41:
	mov	x25, x0
Lloh1805:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1051@PAGE
Lloh1806:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1051@PAGEOFF]
Ltmp1703:
	mov	x0, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp1704:
; %bb.42:
	mov	x0, x25
	bl	_objc_release
Lloh1807:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1196@PAGE
Lloh1808:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1196@PAGEOFF]
Ltmp1705:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1706:
; %bb.43:
Lloh1809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1198@PAGE
Lloh1810:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1198@PAGEOFF]
Ltmp1707:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1708:
; %bb.44:
Lloh1811:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1200@PAGE
Lloh1812:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1200@PAGEOFF]
Ltmp1709:
	mov	x0, x24
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1710:
; %bb.45:
Lloh1813:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1202@PAGE
Lloh1814:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1202@PAGEOFF]
Ltmp1711:
	fmov	d0, #0.50000000
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1712:
; %bb.46:
Ltmp1713:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1714:
; %bb.47:
Lloh1815:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1204@PAGE
Lloh1816:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1204@PAGEOFF]
Ltmp1715:
	mov	x0, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp1716:
; %bb.48:
Lloh1817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1206@PAGE
Lloh1818:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.1206@PAGEOFF]
Ltmp1717:
	mov	x0, x21
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1718:
; %bb.49:
Ltmp1719:
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1720:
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
Lloh1819:
	adrp	x8, _g_inj_sbpid@GOTPAGE
Lloh1820:
	ldr	x8, [x8, _g_inj_sbpid@GOTPAGEOFF]
Lloh1821:
	ldr	x8, [x8]
	adrp	x9, _gButtonWindowSBpid@PAGE
	str	x8, [x9, _gButtonWindowSBpid@PAGEOFF]
Lloh1822:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh1823:
	adrp	x8, _gWindowMode@PAGE
	str	wzr, [x8, _gWindowMode@PAGEOFF]
Lloh1824:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
	bl	_tsp_remote_reset_state
Ltmp1721:
	bl	_tsp_remote_capture
Ltmp1722:
; %bb.51:
Ltmp1723:
	mov	x0, x20
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
Ltmp1724:
LBB19_52:
	ldr	w0, [x28, _gCfg@PAGEOFF+80]
Ltmp1726:
	bl	_tsp_shape_name
Ltmp1727:
; %bb.53:
Ltmp1728:
	str	x0, [sp, #16]
	stp	d8, d9, [sp]
Lloh1825:
	adrp	x0, l__unnamed_cfstring_.1209@PAGE
Lloh1826:
	add	x0, x0, l__unnamed_cfstring_.1209@PAGEOFF
	bl	_rl_log
Ltmp1729:
	b	LBB19_70
LBB19_54:
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
Lloh1827:
	adrp	x8, _gButtonView@PAGE
Lloh1828:
	ldr	x8, [x8, _gButtonView@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
Lloh1829:
	adrp	x20, _gPassThrough@PAGE
Lloh1830:
	add	x20, x20, _gPassThrough@PAGEOFF
	b.eq	LBB19_60
; %bb.55:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	tbnz	w8, #0, LBB19_58
; %bb.56:
	adrp	x8, _gSimHiddenFallback@PAGE
	ldrb	w8, [x8, _gSimHiddenFallback@PAGEOFF]
	tbnz	w8, #0, LBB19_58
; %bb.57:
	ldar	w8, [x20]
	cbz	w8, LBB19_59
LBB19_58:
Lloh1831:
	adrp	x1, l__unnamed_cfstring_.1165@PAGE
Lloh1832:
	add	x1, x1, l__unnamed_cfstring_.1165@PAGEOFF
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
LBB19_59:
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
LBB19_60:
	cbz	x0, LBB19_62
; %bb.61:
Lloh1833:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.951@PAGE
Lloh1834:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.951@PAGEOFF]
Ltmp1626:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1627:
LBB19_62:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
	bl	_tsp_idle_timer_stop
	stlr	wzr, [x20]
LBB19_63:
	mov	w0, #1                          ; =0x1
	b	LBB19_86
LBB19_64:
	cbz	x0, LBB19_67
; %bb.65:
Lloh1835:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.951@PAGE
Lloh1836:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.951@PAGEOFF]
Ltmp1629:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1630:
LBB19_66:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
LBB19_67:
	bl	_tsp_idle_timer_stop
	b	LBB19_85
LBB19_68:
Ltmp1731:
	mov	x0, x20
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1732:
LBB19_69:
	adrp	x8, _gLastError@PAGE
	ldr	x24, [x8, _gLastError@PAGEOFF]
Lloh1837:
	adrp	x9, l__unnamed_cfstring_.1185@PAGE
Lloh1838:
	add	x9, x9, l__unnamed_cfstring_.1185@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
LBB19_70:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	cbz	x21, LBB19_85
LBB19_71:
	bl	_tsp_refresh_geometry
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w8, [x8, _gHaveGeometry@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB19_85
; %bb.72:
	bl	_tsp_layout_button
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
Lloh1839:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.951@PAGE
Lloh1840:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.951@PAGEOFF]
Ltmp1741:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1742:
; %bb.73:
	adrp	x8, _gButtonShown@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gButtonShown@PAGEOFF]
Ltmp1743:
	bl	_tsp_apply_button_style
Ltmp1744:
; %bb.74:
Ltmp1745:
	bl	_tsp_idle_timer_start
Ltmp1746:
	b	LBB19_63
LBB19_75:
Ltmp1733:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_99
; %bb.76:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_69
LBB19_77:
Ltmp1725:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_99
; %bb.78:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB19_52
LBB19_79:
Ltmp1634:
	b	LBB19_98
LBB19_80:
Ltmp1639:
	mov	x20, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_99
; %bb.81:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x20
	b	LBB19_9
LBB19_82:
Ltmp1648:
	mov	x19, x23
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_99
; %bb.83:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x23, x19
LBB19_84:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh1841:
	adrp	x9, l__unnamed_cfstring_.1173@PAGE
Lloh1842:
	add	x9, x9, l__unnamed_cfstring_.1173@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
LBB19_85:
	mov	w0, #0                          ; =0x0
LBB19_86:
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
LBB19_87:
Ltmp1631:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_106
; %bb.88:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_66
LBB19_89:
Ltmp1747:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_106
; %bb.90:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1843:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1844:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1845:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1846:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1748:
	str	x19, [sp]
Lloh1847:
	adrp	x2, l__unnamed_cfstring_.1162@PAGE
Lloh1848:
	add	x2, x2, l__unnamed_cfstring_.1162@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1749:
; %bb.91:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
	b	LBB19_103
LBB19_92:
Ltmp1750:
	b	LBB19_105
LBB19_93:
Ltmp1661:
	b	LBB19_98
LBB19_94:
Ltmp1628:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_106
; %bb.95:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_62
LBB19_96:
Ltmp1686:
	b	LBB19_98
LBB19_97:
Ltmp1730:
LBB19_98:
	mov	x23, x0
LBB19_99:
	cmp	w1, #1
	b.ne	LBB19_106
; %bb.100:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1849:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1850:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1851:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1852:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1734:
	str	x19, [sp]
Lloh1853:
	adrp	x2, l__unnamed_cfstring_.1212@PAGE
Lloh1854:
	add	x2, x2, l__unnamed_cfstring_.1212@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1735:
; %bb.101:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1736:
	str	x19, [sp]
Lloh1855:
	adrp	x0, l__unnamed_cfstring_.1215@PAGE
Lloh1856:
	add	x0, x0, l__unnamed_cfstring_.1215@PAGEOFF
	bl	_rl_log
Ltmp1737:
; %bb.102:
Ltmp1738:
	bl	_tsp_button_retire
Ltmp1739:
LBB19_103:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_85
LBB19_104:
Ltmp1740:
LBB19_105:
	mov	x23, x0
	bl	_objc_end_catch
LBB19_106:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1730, Lloh1731
	.loh AdrpLdrGotLdr	Lloh1735, Lloh1736, Lloh1737
	.loh AdrpLdrGotLdr	Lloh1732, Lloh1733, Lloh1734
	.loh AdrpLdr	Lloh1738, Lloh1739
	.loh AdrpLdr	Lloh1742, Lloh1743
	.loh AdrpAdrp	Lloh1740, Lloh1742
	.loh AdrpLdr	Lloh1740, Lloh1741
	.loh AdrpLdr	Lloh1744, Lloh1745
	.loh AdrpLdr	Lloh1748, Lloh1749
	.loh AdrpAdrp	Lloh1746, Lloh1748
	.loh AdrpLdr	Lloh1746, Lloh1747
	.loh AdrpLdr	Lloh1750, Lloh1751
	.loh AdrpLdr	Lloh1752, Lloh1753
	.loh AdrpLdr	Lloh1757, Lloh1758
	.loh AdrpLdrGotLdr	Lloh1754, Lloh1755, Lloh1756
	.loh AdrpLdr	Lloh1759, Lloh1760
	.loh AdrpLdr	Lloh1761, Lloh1762
	.loh AdrpLdr	Lloh1765, Lloh1766
	.loh AdrpAdrp	Lloh1763, Lloh1765
	.loh AdrpLdr	Lloh1763, Lloh1764
	.loh AdrpLdr	Lloh1775, Lloh1776
	.loh AdrpAdrp	Lloh1773, Lloh1775
	.loh AdrpLdr	Lloh1773, Lloh1774
	.loh AdrpAdrp	Lloh1771, Lloh1773
	.loh AdrpLdr	Lloh1771, Lloh1772
	.loh AdrpAdrp	Lloh1769, Lloh1771
	.loh AdrpLdr	Lloh1769, Lloh1770
	.loh AdrpAdrp	Lloh1767, Lloh1769
	.loh AdrpLdr	Lloh1767, Lloh1768
	.loh AdrpLdr	Lloh1777, Lloh1778
	.loh AdrpLdr	Lloh1779, Lloh1780
	.loh AdrpLdr	Lloh1781, Lloh1782
	.loh AdrpLdr	Lloh1783, Lloh1784
	.loh AdrpLdr	Lloh1785, Lloh1786
	.loh AdrpLdr	Lloh1787, Lloh1788
	.loh AdrpAdd	Lloh1791, Lloh1792
	.loh AdrpLdr	Lloh1789, Lloh1790
	.loh AdrpLdr	Lloh1795, Lloh1796
	.loh AdrpAdrp	Lloh1793, Lloh1795
	.loh AdrpLdr	Lloh1793, Lloh1794
	.loh AdrpLdr	Lloh1797, Lloh1798
	.loh AdrpLdr	Lloh1803, Lloh1804
	.loh AdrpAdrp	Lloh1801, Lloh1803
	.loh AdrpLdr	Lloh1801, Lloh1802
	.loh AdrpAdrp	Lloh1799, Lloh1801
	.loh AdrpLdr	Lloh1799, Lloh1800
	.loh AdrpLdr	Lloh1805, Lloh1806
	.loh AdrpLdr	Lloh1807, Lloh1808
	.loh AdrpLdr	Lloh1809, Lloh1810
	.loh AdrpLdr	Lloh1811, Lloh1812
	.loh AdrpLdr	Lloh1813, Lloh1814
	.loh AdrpLdr	Lloh1815, Lloh1816
	.loh AdrpLdr	Lloh1817, Lloh1818
	.loh AdrpAdrp	Lloh1823, Lloh1824
	.loh AdrpAdrp	Lloh1822, Lloh1823
	.loh AdrpLdrGotLdr	Lloh1819, Lloh1820, Lloh1821
	.loh AdrpAdd	Lloh1825, Lloh1826
	.loh AdrpAdd	Lloh1829, Lloh1830
	.loh AdrpLdr	Lloh1827, Lloh1828
	.loh AdrpAdd	Lloh1831, Lloh1832
	.loh AdrpLdr	Lloh1833, Lloh1834
	.loh AdrpLdr	Lloh1835, Lloh1836
	.loh AdrpAdd	Lloh1837, Lloh1838
	.loh AdrpLdr	Lloh1839, Lloh1840
	.loh AdrpAdd	Lloh1841, Lloh1842
	.loh AdrpAdd	Lloh1847, Lloh1848
	.loh AdrpLdr	Lloh1845, Lloh1846
	.loh AdrpAdrp	Lloh1843, Lloh1845
	.loh AdrpLdr	Lloh1843, Lloh1844
	.loh AdrpAdd	Lloh1853, Lloh1854
	.loh AdrpLdr	Lloh1851, Lloh1852
	.loh AdrpAdrp	Lloh1849, Lloh1851
	.loh AdrpLdr	Lloh1849, Lloh1850
	.loh AdrpAdd	Lloh1855, Lloh1856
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
	.uleb128 Ltmp1632-Lfunc_begin13         ; >> Call Site 1 <<
	.uleb128 Ltmp1633-Ltmp1632              ;   Call between Ltmp1632 and Ltmp1633
	.uleb128 Ltmp1634-Lfunc_begin13         ;     jumps to Ltmp1634
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1635-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1638-Ltmp1635              ;   Call between Ltmp1635 and Ltmp1638
	.uleb128 Ltmp1639-Lfunc_begin13         ;     jumps to Ltmp1639
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1640-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1647-Ltmp1640              ;   Call between Ltmp1640 and Ltmp1647
	.uleb128 Ltmp1648-Lfunc_begin13         ;     jumps to Ltmp1648
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1647-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1649-Ltmp1647              ;   Call between Ltmp1647 and Ltmp1649
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1649-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1652-Ltmp1649              ;   Call between Ltmp1649 and Ltmp1652
	.uleb128 Ltmp1661-Lfunc_begin13         ;     jumps to Ltmp1661
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1652-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Ltmp1653-Ltmp1652              ;   Call between Ltmp1652 and Ltmp1653
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1653-Lfunc_begin13         ; >> Call Site 7 <<
	.uleb128 Ltmp1660-Ltmp1653              ;   Call between Ltmp1653 and Ltmp1660
	.uleb128 Ltmp1661-Lfunc_begin13         ;     jumps to Ltmp1661
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1662-Lfunc_begin13         ; >> Call Site 8 <<
	.uleb128 Ltmp1669-Ltmp1662              ;   Call between Ltmp1662 and Ltmp1669
	.uleb128 Ltmp1686-Lfunc_begin13         ;     jumps to Ltmp1686
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1669-Lfunc_begin13         ; >> Call Site 9 <<
	.uleb128 Ltmp1670-Ltmp1669              ;   Call between Ltmp1669 and Ltmp1670
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1670-Lfunc_begin13         ; >> Call Site 10 <<
	.uleb128 Ltmp1679-Ltmp1670              ;   Call between Ltmp1670 and Ltmp1679
	.uleb128 Ltmp1686-Lfunc_begin13         ;     jumps to Ltmp1686
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1679-Lfunc_begin13         ; >> Call Site 11 <<
	.uleb128 Ltmp1680-Ltmp1679              ;   Call between Ltmp1679 and Ltmp1680
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1680-Lfunc_begin13         ; >> Call Site 12 <<
	.uleb128 Ltmp1685-Ltmp1680              ;   Call between Ltmp1680 and Ltmp1685
	.uleb128 Ltmp1686-Lfunc_begin13         ;     jumps to Ltmp1686
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1685-Lfunc_begin13         ; >> Call Site 13 <<
	.uleb128 Ltmp1687-Ltmp1685              ;   Call between Ltmp1685 and Ltmp1687
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1687-Lfunc_begin13         ; >> Call Site 14 <<
	.uleb128 Ltmp1694-Ltmp1687              ;   Call between Ltmp1687 and Ltmp1694
	.uleb128 Ltmp1730-Lfunc_begin13         ;     jumps to Ltmp1730
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1694-Lfunc_begin13         ; >> Call Site 15 <<
	.uleb128 Ltmp1695-Ltmp1694              ;   Call between Ltmp1694 and Ltmp1695
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1695-Lfunc_begin13         ; >> Call Site 16 <<
	.uleb128 Ltmp1700-Ltmp1695              ;   Call between Ltmp1695 and Ltmp1700
	.uleb128 Ltmp1730-Lfunc_begin13         ;     jumps to Ltmp1730
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1700-Lfunc_begin13         ; >> Call Site 17 <<
	.uleb128 Ltmp1701-Ltmp1700              ;   Call between Ltmp1700 and Ltmp1701
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1701-Lfunc_begin13         ; >> Call Site 18 <<
	.uleb128 Ltmp1704-Ltmp1701              ;   Call between Ltmp1701 and Ltmp1704
	.uleb128 Ltmp1730-Lfunc_begin13         ;     jumps to Ltmp1730
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1704-Lfunc_begin13         ; >> Call Site 19 <<
	.uleb128 Ltmp1705-Ltmp1704              ;   Call between Ltmp1704 and Ltmp1705
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1705-Lfunc_begin13         ; >> Call Site 20 <<
	.uleb128 Ltmp1720-Ltmp1705              ;   Call between Ltmp1705 and Ltmp1720
	.uleb128 Ltmp1730-Lfunc_begin13         ;     jumps to Ltmp1730
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1720-Lfunc_begin13         ; >> Call Site 21 <<
	.uleb128 Ltmp1721-Ltmp1720              ;   Call between Ltmp1720 and Ltmp1721
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1721-Lfunc_begin13         ; >> Call Site 22 <<
	.uleb128 Ltmp1722-Ltmp1721              ;   Call between Ltmp1721 and Ltmp1722
	.uleb128 Ltmp1730-Lfunc_begin13         ;     jumps to Ltmp1730
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1723-Lfunc_begin13         ; >> Call Site 23 <<
	.uleb128 Ltmp1724-Ltmp1723              ;   Call between Ltmp1723 and Ltmp1724
	.uleb128 Ltmp1725-Lfunc_begin13         ;     jumps to Ltmp1725
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1726-Lfunc_begin13         ; >> Call Site 24 <<
	.uleb128 Ltmp1729-Ltmp1726              ;   Call between Ltmp1726 and Ltmp1729
	.uleb128 Ltmp1730-Lfunc_begin13         ;     jumps to Ltmp1730
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1729-Lfunc_begin13         ; >> Call Site 25 <<
	.uleb128 Ltmp1626-Ltmp1729              ;   Call between Ltmp1729 and Ltmp1626
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1626-Lfunc_begin13         ; >> Call Site 26 <<
	.uleb128 Ltmp1627-Ltmp1626              ;   Call between Ltmp1626 and Ltmp1627
	.uleb128 Ltmp1628-Lfunc_begin13         ;     jumps to Ltmp1628
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1629-Lfunc_begin13         ; >> Call Site 27 <<
	.uleb128 Ltmp1630-Ltmp1629              ;   Call between Ltmp1629 and Ltmp1630
	.uleb128 Ltmp1631-Lfunc_begin13         ;     jumps to Ltmp1631
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1731-Lfunc_begin13         ; >> Call Site 28 <<
	.uleb128 Ltmp1732-Ltmp1731              ;   Call between Ltmp1731 and Ltmp1732
	.uleb128 Ltmp1733-Lfunc_begin13         ;     jumps to Ltmp1733
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1732-Lfunc_begin13         ; >> Call Site 29 <<
	.uleb128 Ltmp1741-Ltmp1732              ;   Call between Ltmp1732 and Ltmp1741
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1741-Lfunc_begin13         ; >> Call Site 30 <<
	.uleb128 Ltmp1746-Ltmp1741              ;   Call between Ltmp1741 and Ltmp1746
	.uleb128 Ltmp1747-Lfunc_begin13         ;     jumps to Ltmp1747
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1746-Lfunc_begin13         ; >> Call Site 31 <<
	.uleb128 Ltmp1748-Ltmp1746              ;   Call between Ltmp1746 and Ltmp1748
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1748-Lfunc_begin13         ; >> Call Site 32 <<
	.uleb128 Ltmp1749-Ltmp1748              ;   Call between Ltmp1748 and Ltmp1749
	.uleb128 Ltmp1750-Lfunc_begin13         ;     jumps to Ltmp1750
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1749-Lfunc_begin13         ; >> Call Site 33 <<
	.uleb128 Ltmp1734-Ltmp1749              ;   Call between Ltmp1749 and Ltmp1734
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1734-Lfunc_begin13         ; >> Call Site 34 <<
	.uleb128 Ltmp1735-Ltmp1734              ;   Call between Ltmp1734 and Ltmp1735
	.uleb128 Ltmp1740-Lfunc_begin13         ;     jumps to Ltmp1740
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1735-Lfunc_begin13         ; >> Call Site 35 <<
	.uleb128 Ltmp1736-Ltmp1735              ;   Call between Ltmp1735 and Ltmp1736
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1736-Lfunc_begin13         ; >> Call Site 36 <<
	.uleb128 Ltmp1739-Ltmp1736              ;   Call between Ltmp1736 and Ltmp1739
	.uleb128 Ltmp1740-Lfunc_begin13         ;     jumps to Ltmp1740
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1739-Lfunc_begin13         ; >> Call Site 37 <<
	.uleb128 Lfunc_end13-Ltmp1739           ;   Call between Ltmp1739 and Lfunc_end13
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
Ltmp2283:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2283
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
Lloh1857:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1858:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1859:
	ldr	w8, [x8]
Lloh1860:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1861:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1862:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB20_6
; %bb.2:
Lloh1863:
	adrp	x0, l__unnamed_cfstring_.685@PAGE
Lloh1864:
	add	x0, x0, l__unnamed_cfstring_.685@PAGEOFF
	b	LBB20_4
LBB20_3:
Lloh1865:
	adrp	x0, l__unnamed_cfstring_.679@PAGE
Lloh1866:
	add	x0, x0, l__unnamed_cfstring_.679@PAGEOFF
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
	tbz	x16, #62, Ltmp2284
	brk	#0xc471
Ltmp2284:
	b	_objc_autoreleaseReturnValue
LBB20_6:
	mov	x21, x0
Lloh1867:
	adrp	x8, l__unnamed_cfstring_.785@PAGE
Lloh1868:
	add	x8, x8, l__unnamed_cfstring_.785@PAGEOFF
Lloh1869:
	adrp	x9, l__unnamed_cfstring_.782@PAGE
Lloh1870:
	add	x9, x9, l__unnamed_cfstring_.782@PAGEOFF
	cmp	w0, #0
	csel	x19, x9, x8, ne
Ltmp1751:
	mov	x0, x19
	bl	_tsp_abort_session
Ltmp1752:
; %bb.7:
	adrp	x22, _gEnabledPref@PAGE
	strb	w21, [x22, _gEnabledPref@PAGEOFF]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1871:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh1872:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp1753:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1754:
; %bb.8:
Ltmp1755:
	mov	x20, x0
Lloh1873:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1874:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1875:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1876:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
	mov	x2, x20
	bl	_prefs_set
Ltmp1756:
; %bb.9:
	mov	x0, x20
	bl	_objc_release
Ltmp1757:
	bl	_tsp_refresh_geometry
Ltmp1758:
; %bb.10:
	ldrb	w0, [x22, _gEnabledPref@PAGEOFF]
Ltmp1760:
	bl	_tsp_button_show
Ltmp1761:
; %bb.11:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
	str	x19, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh1877:
	adrp	x8, l_.str.790@PAGE
Lloh1878:
	add	x8, x8, l_.str.790@PAGEOFF
Lloh1879:
	adrp	x9, l_.str.789@PAGE
Lloh1880:
	add	x9, x9, l_.str.789@PAGEOFF
	cmp	w21, #0
	csel	x8, x9, x8, ne
	ldrb	w9, [x22, _gEnabledPref@PAGEOFF]
	adrp	x10, _gButtonShown@PAGE
	ldrb	w10, [x10, _gButtonShown@PAGEOFF]
Ltmp1762:
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh1881:
	adrp	x0, l__unnamed_cfstring_.788@PAGE
Lloh1882:
	add	x0, x0, l__unnamed_cfstring_.788@PAGEOFF
	bl	_rl_log
Ltmp1763:
; %bb.12:
Ltmp1765:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1766:
; %bb.13:
	mov	x22, x0
Lloh1883:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.761@PAGE
Lloh1884:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.761@PAGEOFF]
Ltmp1767:
	bl	_objc_msgSend
Ltmp1768:
; %bb.14:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh1885:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh1886:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1769:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1770:
; %bb.15:
	mov	x23, x0
Lloh1887:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1888:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1771:
Lloh1889:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1890:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1772:
; %bb.16:
	mov	x0, x23
	bl	_objc_release
Ltmp1773:
Lloh1891:
	adrp	x3, l__unnamed_cfstring_.753@PAGE
Lloh1892:
	add	x3, x3, l__unnamed_cfstring_.753@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1774:
; %bb.17:
	tbnz	w20, #0, LBB20_5
; %bb.18:
Lloh1893:
	adrp	x8, _gLastError@PAGE
Lloh1894:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh1895:
	adrp	x9, l__unnamed_cfstring_.793@PAGE
Lloh1896:
	add	x9, x9, l__unnamed_cfstring_.793@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp1775:
Lloh1897:
	adrp	x3, l__unnamed_cfstring_.615@PAGE
Lloh1898:
	add	x3, x3, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1776:
	b	LBB20_5
LBB20_19:
Ltmp1764:
	b	LBB20_22
LBB20_20:
Ltmp1759:
	b	LBB20_22
LBB20_21:
Ltmp1777:
LBB20_22:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB20_27
; %bb.23:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1899:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1900:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1901:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1902:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1778:
	str	x19, [sp]
Lloh1903:
	adrp	x2, l__unnamed_cfstring_.796@PAGE
Lloh1904:
	add	x2, x2, l__unnamed_cfstring_.796@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1779:
; %bb.24:
	mov	x20, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x20, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1780:
	mov	x0, x20
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1781:
; %bb.25:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB20_5
LBB20_26:
Ltmp1782:
	mov	x19, x0
	bl	_objc_end_catch
LBB20_27:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1860, Lloh1861, Lloh1862
	.loh AdrpLdrGotLdr	Lloh1857, Lloh1858, Lloh1859
	.loh AdrpAdd	Lloh1863, Lloh1864
	.loh AdrpAdd	Lloh1865, Lloh1866
	.loh AdrpAdd	Lloh1869, Lloh1870
	.loh AdrpAdd	Lloh1867, Lloh1868
	.loh AdrpLdr	Lloh1871, Lloh1872
	.loh AdrpAdd	Lloh1875, Lloh1876
	.loh AdrpAdd	Lloh1873, Lloh1874
	.loh AdrpAdd	Lloh1881, Lloh1882
	.loh AdrpAdd	Lloh1879, Lloh1880
	.loh AdrpAdd	Lloh1877, Lloh1878
	.loh AdrpLdr	Lloh1883, Lloh1884
	.loh AdrpLdr	Lloh1885, Lloh1886
	.loh AdrpAdd	Lloh1889, Lloh1890
	.loh AdrpLdr	Lloh1887, Lloh1888
	.loh AdrpAdd	Lloh1891, Lloh1892
	.loh AdrpAdd	Lloh1897, Lloh1898
	.loh AdrpAdd	Lloh1895, Lloh1896
	.loh AdrpLdr	Lloh1893, Lloh1894
	.loh AdrpAdd	Lloh1903, Lloh1904
	.loh AdrpLdr	Lloh1901, Lloh1902
	.loh AdrpAdrp	Lloh1899, Lloh1901
	.loh AdrpLdr	Lloh1899, Lloh1900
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
	.uleb128 Ltmp1751-Lfunc_begin14         ;   Call between Lfunc_begin14 and Ltmp1751
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1751-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1756-Ltmp1751              ;   Call between Ltmp1751 and Ltmp1756
	.uleb128 Ltmp1759-Lfunc_begin14         ;     jumps to Ltmp1759
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1756-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1757-Ltmp1756              ;   Call between Ltmp1756 and Ltmp1757
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1757-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1758-Ltmp1757              ;   Call between Ltmp1757 and Ltmp1758
	.uleb128 Ltmp1759-Lfunc_begin14         ;     jumps to Ltmp1759
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1760-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1761-Ltmp1760              ;   Call between Ltmp1760 and Ltmp1761
	.uleb128 Ltmp1764-Lfunc_begin14         ;     jumps to Ltmp1764
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1761-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Ltmp1762-Ltmp1761              ;   Call between Ltmp1761 and Ltmp1762
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1762-Lfunc_begin14         ; >> Call Site 7 <<
	.uleb128 Ltmp1763-Ltmp1762              ;   Call between Ltmp1762 and Ltmp1763
	.uleb128 Ltmp1764-Lfunc_begin14         ;     jumps to Ltmp1764
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1765-Lfunc_begin14         ; >> Call Site 8 <<
	.uleb128 Ltmp1768-Ltmp1765              ;   Call between Ltmp1765 and Ltmp1768
	.uleb128 Ltmp1777-Lfunc_begin14         ;     jumps to Ltmp1777
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1768-Lfunc_begin14         ; >> Call Site 9 <<
	.uleb128 Ltmp1769-Ltmp1768              ;   Call between Ltmp1768 and Ltmp1769
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1769-Lfunc_begin14         ; >> Call Site 10 <<
	.uleb128 Ltmp1772-Ltmp1769              ;   Call between Ltmp1769 and Ltmp1772
	.uleb128 Ltmp1777-Lfunc_begin14         ;     jumps to Ltmp1777
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1772-Lfunc_begin14         ; >> Call Site 11 <<
	.uleb128 Ltmp1773-Ltmp1772              ;   Call between Ltmp1772 and Ltmp1773
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1773-Lfunc_begin14         ; >> Call Site 12 <<
	.uleb128 Ltmp1776-Ltmp1773              ;   Call between Ltmp1773 and Ltmp1776
	.uleb128 Ltmp1777-Lfunc_begin14         ;     jumps to Ltmp1777
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1776-Lfunc_begin14         ; >> Call Site 13 <<
	.uleb128 Ltmp1778-Ltmp1776              ;   Call between Ltmp1776 and Ltmp1778
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1778-Lfunc_begin14         ; >> Call Site 14 <<
	.uleb128 Ltmp1779-Ltmp1778              ;   Call between Ltmp1778 and Ltmp1779
	.uleb128 Ltmp1782-Lfunc_begin14         ;     jumps to Ltmp1782
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1779-Lfunc_begin14         ; >> Call Site 15 <<
	.uleb128 Ltmp1780-Ltmp1779              ;   Call between Ltmp1779 and Ltmp1780
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1780-Lfunc_begin14         ; >> Call Site 16 <<
	.uleb128 Ltmp1781-Ltmp1780              ;   Call between Ltmp1780 and Ltmp1781
	.uleb128 Ltmp1782-Lfunc_begin14         ;     jumps to Ltmp1782
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1781-Lfunc_begin14         ; >> Call Site 17 <<
	.uleb128 Lfunc_end14-Ltmp1781           ;   Call between Ltmp1781 and Lfunc_end14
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
Ltmp2285:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2285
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
Lloh1905:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1906:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1907:
	ldr	w8, [x8]
Lloh1908:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1909:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1910:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB21_5
; %bb.2:
Lloh1911:
	adrp	x0, l__unnamed_cfstring_.685@PAGE
Lloh1912:
	add	x0, x0, l__unnamed_cfstring_.685@PAGEOFF
	b	LBB21_4
LBB21_3:
Lloh1913:
	adrp	x0, l__unnamed_cfstring_.679@PAGE
Lloh1914:
	add	x0, x0, l__unnamed_cfstring_.679@PAGEOFF
LBB21_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	LBB21_18
LBB21_5:
Ltmp1783:
Lloh1915:
	adrp	x19, l__unnamed_cfstring_.799@PAGE
Lloh1916:
	add	x19, x19, l__unnamed_cfstring_.799@PAGEOFF
	mov	x0, x19
	bl	_tsp_abort_session
Ltmp1784:
; %bb.6:
Ltmp1785:
	bl	_tsp_refresh_geometry
Ltmp1786:
; %bb.7:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Ltmp1787:
Lloh1917:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1918:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1919:
	adrp	x1, l__unnamed_cfstring_.198@PAGE
Lloh1920:
	add	x1, x1, l__unnamed_cfstring_.198@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1788:
; %bb.8:
Ltmp1789:
Lloh1921:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1922:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1923:
	adrp	x1, l__unnamed_cfstring_.201@PAGE
Lloh1924:
	add	x1, x1, l__unnamed_cfstring_.201@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_prefs_set
Ltmp1790:
; %bb.9:
Lloh1925:
	adrp	x8, _gButtonWin@PAGE
Lloh1926:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB21_11
; %bb.10:
Ltmp1791:
	bl	_tsp_layout_button
Ltmp1792:
	b	LBB21_13
LBB21_11:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB21_13
; %bb.12:
Ltmp1793:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1794:
LBB21_13:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
	str	x19, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh1927:
	adrp	x8, _gButtonUx@PAGE
Lloh1928:
	ldr	d0, [x8, _gButtonUx@PAGEOFF]
Lloh1929:
	adrp	x8, _gButtonUy@PAGE
Lloh1930:
	ldr	d1, [x8, _gButtonUy@PAGEOFF]
Ltmp1795:
	stp	d0, d1, [sp]
Lloh1931:
	adrp	x0, l__unnamed_cfstring_.802@PAGE
Lloh1932:
	add	x0, x0, l__unnamed_cfstring_.802@PAGEOFF
	bl	_rl_log
Ltmp1796:
; %bb.14:
Ltmp1798:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1799:
; %bb.15:
	mov	x20, x0
Lloh1933:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.761@PAGE
Lloh1934:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.761@PAGEOFF]
Ltmp1800:
	bl	_objc_msgSend
Ltmp1801:
; %bb.16:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh1935:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1936:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1802:
Lloh1937:
	adrp	x2, l__unnamed_cfstring_.799@PAGE
Lloh1938:
	add	x2, x2, l__unnamed_cfstring_.799@PAGEOFF
Lloh1939:
	adrp	x3, l__unnamed_cfstring_.753@PAGE
Lloh1940:
	add	x3, x3, l__unnamed_cfstring_.753@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1803:
; %bb.17:
Ltmp1804:
Lloh1941:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1942:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh1943:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh1944:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1805:
LBB21_18:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2286
	brk	#0xc471
Ltmp2286:
	b	_objc_autoreleaseReturnValue
LBB21_19:
Ltmp1806:
	b	LBB21_21
LBB21_20:
Ltmp1797:
LBB21_21:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB21_26
; %bb.22:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1945:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh1946:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1947:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh1948:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1807:
	str	x20, [sp]
Lloh1949:
	adrp	x2, l__unnamed_cfstring_.805@PAGE
Lloh1950:
	add	x2, x2, l__unnamed_cfstring_.805@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1808:
; %bb.23:
	mov	x21, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x21, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1809:
	mov	x0, x21
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1810:
; %bb.24:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB21_18
LBB21_25:
Ltmp1811:
	mov	x19, x0
	bl	_objc_end_catch
LBB21_26:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1908, Lloh1909, Lloh1910
	.loh AdrpLdrGotLdr	Lloh1905, Lloh1906, Lloh1907
	.loh AdrpAdd	Lloh1911, Lloh1912
	.loh AdrpAdd	Lloh1913, Lloh1914
	.loh AdrpAdd	Lloh1915, Lloh1916
	.loh AdrpAdd	Lloh1919, Lloh1920
	.loh AdrpAdd	Lloh1917, Lloh1918
	.loh AdrpAdd	Lloh1923, Lloh1924
	.loh AdrpAdd	Lloh1921, Lloh1922
	.loh AdrpLdr	Lloh1925, Lloh1926
	.loh AdrpAdd	Lloh1931, Lloh1932
	.loh AdrpLdr	Lloh1929, Lloh1930
	.loh AdrpAdrp	Lloh1927, Lloh1929
	.loh AdrpLdr	Lloh1927, Lloh1928
	.loh AdrpLdr	Lloh1933, Lloh1934
	.loh AdrpAdd	Lloh1939, Lloh1940
	.loh AdrpAdd	Lloh1937, Lloh1938
	.loh AdrpLdr	Lloh1935, Lloh1936
	.loh AdrpAdd	Lloh1943, Lloh1944
	.loh AdrpLdrGot	Lloh1941, Lloh1942
	.loh AdrpAdd	Lloh1949, Lloh1950
	.loh AdrpLdr	Lloh1947, Lloh1948
	.loh AdrpAdrp	Lloh1945, Lloh1947
	.loh AdrpLdr	Lloh1945, Lloh1946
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
	.uleb128 Ltmp1783-Lfunc_begin15         ;   Call between Lfunc_begin15 and Ltmp1783
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1783-Lfunc_begin15         ; >> Call Site 2 <<
	.uleb128 Ltmp1794-Ltmp1783              ;   Call between Ltmp1783 and Ltmp1794
	.uleb128 Ltmp1797-Lfunc_begin15         ;     jumps to Ltmp1797
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1794-Lfunc_begin15         ; >> Call Site 3 <<
	.uleb128 Ltmp1795-Ltmp1794              ;   Call between Ltmp1794 and Ltmp1795
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1795-Lfunc_begin15         ; >> Call Site 4 <<
	.uleb128 Ltmp1796-Ltmp1795              ;   Call between Ltmp1795 and Ltmp1796
	.uleb128 Ltmp1797-Lfunc_begin15         ;     jumps to Ltmp1797
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1798-Lfunc_begin15         ; >> Call Site 5 <<
	.uleb128 Ltmp1801-Ltmp1798              ;   Call between Ltmp1798 and Ltmp1801
	.uleb128 Ltmp1806-Lfunc_begin15         ;     jumps to Ltmp1806
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1801-Lfunc_begin15         ; >> Call Site 6 <<
	.uleb128 Ltmp1802-Ltmp1801              ;   Call between Ltmp1801 and Ltmp1802
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1802-Lfunc_begin15         ; >> Call Site 7 <<
	.uleb128 Ltmp1805-Ltmp1802              ;   Call between Ltmp1802 and Ltmp1805
	.uleb128 Ltmp1806-Lfunc_begin15         ;     jumps to Ltmp1806
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1805-Lfunc_begin15         ; >> Call Site 8 <<
	.uleb128 Ltmp1807-Ltmp1805              ;   Call between Ltmp1805 and Ltmp1807
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1807-Lfunc_begin15         ; >> Call Site 9 <<
	.uleb128 Ltmp1808-Ltmp1807              ;   Call between Ltmp1807 and Ltmp1808
	.uleb128 Ltmp1811-Lfunc_begin15         ;     jumps to Ltmp1811
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1808-Lfunc_begin15         ; >> Call Site 10 <<
	.uleb128 Ltmp1809-Ltmp1808              ;   Call between Ltmp1808 and Ltmp1809
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1809-Lfunc_begin15         ; >> Call Site 11 <<
	.uleb128 Ltmp1810-Ltmp1809              ;   Call between Ltmp1809 and Ltmp1810
	.uleb128 Ltmp1811-Lfunc_begin15         ;     jumps to Ltmp1811
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1810-Lfunc_begin15         ; >> Call Site 12 <<
	.uleb128 Lfunc_end15-Ltmp1810           ;   Call between Ltmp1810 and Lfunc_end15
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
Ltmp2287:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2287
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tapspam_simulate
lCPI22_0:
	.quad	0x4097700000000000              ; double 1500
lCPI22_1:
	.quad	0x40c3880000000000              ; double 1.0E+4
lCPI22_2:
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
	tbz	w8, #0, LBB22_3
; %bb.1:
Lloh1951:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1952:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh1953:
	ldr	w8, [x8]
Lloh1954:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh1955:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh1956:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB22_7
; %bb.2:
Lloh1957:
	adrp	x0, l__unnamed_cfstring_.685@PAGE
Lloh1958:
	add	x0, x0, l__unnamed_cfstring_.685@PAGEOFF
	b	LBB22_4
LBB22_3:
Lloh1959:
	adrp	x0, l__unnamed_cfstring_.679@PAGE
Lloh1960:
	add	x0, x0, l__unnamed_cfstring_.679@PAGEOFF
LBB22_4:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB22_5:
	mov	x19, x0
LBB22_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2288
	brk	#0xc471
Ltmp2288:
	b	_objc_autoreleaseReturnValue
LBB22_7:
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
Lloh1961:
	adrp	x8, lCPI22_0@PAGE
Lloh1962:
	ldr	d1, [x8, lCPI22_0@PAGEOFF]
	fcsel	d0, d1, d0, ne
Lloh1963:
	adrp	x8, lCPI22_1@PAGE
Lloh1964:
	ldr	d1, [x8, lCPI22_1@PAGEOFF]
	fcmp	d0, d1
	fcsel	d1, d1, d0, gt
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d2, x8
	fcmp	d0, d2
	fcsel	d8, d2, d1, mi
Ltmp1812:
Lloh1965:
	adrp	x0, l__unnamed_cfstring_.808@PAGE
Lloh1966:
	add	x0, x0, l__unnamed_cfstring_.808@PAGEOFF
	bl	_tsp_abort_session
Ltmp1813:
; %bb.8:
Ltmp1814:
	bl	_tsp_refresh_geometry
Ltmp1815:
; %bb.9:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w9, [x8, _gEnabledPref@PAGEOFF]
	tbnz	w9, #0, LBB22_11
; %bb.10:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gEnabledPref@PAGEOFF]
Ltmp1816:
Lloh1967:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1968:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh1969:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh1970:
	add	x1, x1, l__unnamed_cfstring_.58@PAGEOFF
Lloh1971:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh1972:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
	bl	_prefs_set
Ltmp1817:
LBB22_11:
Lloh1973:
	adrp	x8, _gButtonWin@PAGE
Lloh1974:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
	cbz	x8, LBB22_13
; %bb.12:
Ltmp1818:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1819:
	b	LBB22_15
LBB22_13:
Ltmp1820:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1821:
; %bb.14:
	tbz	w0, #0, LBB22_34
LBB22_15:
Ltmp1824:
	bl	_tsp_layout_button
Ltmp1825:
; %bb.16:
Ltmp1827:
	bl	_CACurrentMediaTime
Ltmp1828:
; %bb.17:
Ltmp1830:
	mov.16b	v9, v0
Lloh1975:
	adrp	x0, _gLock@PAGE
Lloh1976:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1831:
; %bb.18:
Ltmp1832:
Lloh1977:
	adrp	x0, _gShared@PAGE
Lloh1978:
	add	x0, x0, _gShared@PAGEOFF
	bl	_tsp_gate_begin_simulated
Ltmp1833:
; %bb.19:
	cbz	w0, LBB22_32
; %bb.20:
Lloh1979:
	adrp	x8, _gShared@PAGE+56
Lloh1980:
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
Ltmp1834:
Lloh1981:
	adrp	x0, _gLock@PAGE
Lloh1982:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1835:
; %bb.21:
Lloh1983:
	adrp	x8, _gPassThrough@PAGE
Lloh1984:
	add	x8, x8, _gPassThrough@PAGEOFF
	mov	w9, #1                          ; =0x1
	stlr	w9, [x8]
Lloh1985:
	adrp	x8, lCPI22_2@PAGE
Lloh1986:
	ldr	d0, [x8, lCPI22_2@PAGEOFF]
	fdiv	d0, d8, d0
	fadd	d0, d0, d9
	adrp	x23, _gSimulatedUntil@PAGE
	str	d0, [x23, _gSimulatedUntil@PAGEOFF]
	ldr	d0, [x20, _gButtonUx@PAGEOFF]
	ldr	d1, [x21, _gButtonUy@PAGEOFF]
Ltmp1836:
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	mov.16b	v2, v8
	bl	_tsp_begin_session
Ltmp1837:
; %bb.22:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh1987:
	adrp	x9, l__unnamed_cfstring_.814@PAGE
Lloh1988:
	add	x9, x9, l__unnamed_cfstring_.814@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
	ldr	d0, [x20, _gButtonUx@PAGEOFF]
	ldr	d1, [x21, _gButtonUy@PAGEOFF]
Lloh1989:
	adrp	x8, _gCfg@PAGE
Lloh1990:
	ldr	d2, [x8, _gCfg@PAGEOFF]
Ltmp1838:
	stp	d1, d2, [sp, #16]
	stp	d8, d0, [sp]
Lloh1991:
	adrp	x0, l__unnamed_cfstring_.817@PAGE
Lloh1992:
	add	x0, x0, l__unnamed_cfstring_.817@PAGEOFF
	bl	_rl_log
Ltmp1839:
; %bb.23:
Ltmp1840:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1841:
; %bb.24:
	mov	x20, x0
Lloh1993:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.761@PAGE
Lloh1994:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.761@PAGEOFF]
Ltmp1842:
	bl	_objc_msgSend
Ltmp1843:
; %bb.25:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh1995:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh1996:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1844:
Lloh1997:
	adrp	x2, l__unnamed_cfstring_.814@PAGE
Lloh1998:
	add	x2, x2, l__unnamed_cfstring_.814@PAGEOFF
Lloh1999:
	adrp	x3, l__unnamed_cfstring_.753@PAGE
Lloh2000:
	add	x3, x3, l__unnamed_cfstring_.753@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1845:
; %bb.26:
Ltmp1846:
Lloh2001:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh2002:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh2003:
	adrp	x3, l__unnamed_cfstring_.820@PAGE
Lloh2004:
	add	x3, x3, l__unnamed_cfstring_.820@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1847:
; %bb.27:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2005:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh2006:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1848:
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1849:
; %bb.28:
Ltmp1850:
	mov	x22, x0
Lloh2007:
	adrp	x3, l__unnamed_cfstring_.709@PAGE
Lloh2008:
	add	x3, x3, l__unnamed_cfstring_.709@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1851:
; %bb.29:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	ldr	d0, [x23, _gSimulatedUntil@PAGEOFF]
Ltmp1852:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1853:
; %bb.30:
Ltmp1854:
	mov	x21, x0
Lloh2009:
	adrp	x3, l__unnamed_cfstring_.823@PAGE
Lloh2010:
	add	x3, x3, l__unnamed_cfstring_.823@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1855:
; %bb.31:
	mov	x0, x21
	bl	_objc_release
Ltmp1856:
Lloh2011:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh2012:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh2013:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh2014:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1857:
	b	LBB22_6
LBB22_32:
Ltmp1859:
Lloh2015:
	adrp	x0, _gLock@PAGE
Lloh2016:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1860:
; %bb.33:
Ltmp1861:
Lloh2017:
	adrp	x0, l__unnamed_cfstring_.811@PAGE
Lloh2018:
	add	x0, x0, l__unnamed_cfstring_.811@PAGEOFF
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1862:
	b	LBB22_5
LBB22_34:
Lloh2019:
	adrp	x8, _gLastError@PAGE
Lloh2020:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh2021:
	adrp	x9, l__unnamed_cfstring_.793@PAGE
Lloh2022:
	add	x9, x9, l__unnamed_cfstring_.793@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
Ltmp1822:
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1823:
	b	LBB22_5
LBB22_35:
Ltmp1829:
	b	LBB22_39
LBB22_36:
Ltmp1863:
	b	LBB22_39
LBB22_37:
Ltmp1826:
	b	LBB22_39
LBB22_38:
Ltmp1858:
LBB22_39:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB22_44
; %bb.40:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2023:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2024:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2025:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2026:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1864:
	str	x20, [sp]
Lloh2027:
	adrp	x2, l__unnamed_cfstring_.826@PAGE
Lloh2028:
	add	x2, x2, l__unnamed_cfstring_.826@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1865:
; %bb.41:
	mov	x21, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x21, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1866:
	mov	x0, x21
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1867:
; %bb.42:
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB22_6
LBB22_43:
Ltmp1868:
	mov	x19, x0
	bl	_objc_end_catch
LBB22_44:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1954, Lloh1955, Lloh1956
	.loh AdrpLdrGotLdr	Lloh1951, Lloh1952, Lloh1953
	.loh AdrpAdd	Lloh1957, Lloh1958
	.loh AdrpAdd	Lloh1959, Lloh1960
	.loh AdrpAdd	Lloh1965, Lloh1966
	.loh AdrpLdr	Lloh1963, Lloh1964
	.loh AdrpAdrp	Lloh1961, Lloh1963
	.loh AdrpLdr	Lloh1961, Lloh1962
	.loh AdrpLdrGot	Lloh1971, Lloh1972
	.loh AdrpAdd	Lloh1969, Lloh1970
	.loh AdrpAdd	Lloh1967, Lloh1968
	.loh AdrpLdr	Lloh1973, Lloh1974
	.loh AdrpAdd	Lloh1975, Lloh1976
	.loh AdrpAdd	Lloh1977, Lloh1978
	.loh AdrpAdd	Lloh1981, Lloh1982
	.loh AdrpAdd	Lloh1979, Lloh1980
	.loh AdrpLdr	Lloh1985, Lloh1986
	.loh AdrpAdd	Lloh1983, Lloh1984
	.loh AdrpAdd	Lloh1991, Lloh1992
	.loh AdrpLdr	Lloh1989, Lloh1990
	.loh AdrpAdd	Lloh1987, Lloh1988
	.loh AdrpLdr	Lloh1993, Lloh1994
	.loh AdrpAdd	Lloh1999, Lloh2000
	.loh AdrpAdd	Lloh1997, Lloh1998
	.loh AdrpLdr	Lloh1995, Lloh1996
	.loh AdrpAdd	Lloh2003, Lloh2004
	.loh AdrpLdrGot	Lloh2001, Lloh2002
	.loh AdrpLdr	Lloh2005, Lloh2006
	.loh AdrpAdd	Lloh2007, Lloh2008
	.loh AdrpAdd	Lloh2009, Lloh2010
	.loh AdrpAdd	Lloh2013, Lloh2014
	.loh AdrpLdrGot	Lloh2011, Lloh2012
	.loh AdrpAdd	Lloh2015, Lloh2016
	.loh AdrpAdd	Lloh2017, Lloh2018
	.loh AdrpAdd	Lloh2021, Lloh2022
	.loh AdrpLdr	Lloh2019, Lloh2020
	.loh AdrpAdd	Lloh2027, Lloh2028
	.loh AdrpLdr	Lloh2025, Lloh2026
	.loh AdrpAdrp	Lloh2023, Lloh2025
	.loh AdrpLdr	Lloh2023, Lloh2024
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
	.uleb128 Ltmp1812-Lfunc_begin16         ;   Call between Lfunc_begin16 and Ltmp1812
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1812-Lfunc_begin16         ; >> Call Site 2 <<
	.uleb128 Ltmp1825-Ltmp1812              ;   Call between Ltmp1812 and Ltmp1825
	.uleb128 Ltmp1826-Lfunc_begin16         ;     jumps to Ltmp1826
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1827-Lfunc_begin16         ; >> Call Site 3 <<
	.uleb128 Ltmp1828-Ltmp1827              ;   Call between Ltmp1827 and Ltmp1828
	.uleb128 Ltmp1829-Lfunc_begin16         ;     jumps to Ltmp1829
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1830-Lfunc_begin16         ; >> Call Site 4 <<
	.uleb128 Ltmp1837-Ltmp1830              ;   Call between Ltmp1830 and Ltmp1837
	.uleb128 Ltmp1863-Lfunc_begin16         ;     jumps to Ltmp1863
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1837-Lfunc_begin16         ; >> Call Site 5 <<
	.uleb128 Ltmp1838-Ltmp1837              ;   Call between Ltmp1837 and Ltmp1838
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1838-Lfunc_begin16         ; >> Call Site 6 <<
	.uleb128 Ltmp1839-Ltmp1838              ;   Call between Ltmp1838 and Ltmp1839
	.uleb128 Ltmp1863-Lfunc_begin16         ;     jumps to Ltmp1863
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1840-Lfunc_begin16         ; >> Call Site 7 <<
	.uleb128 Ltmp1843-Ltmp1840              ;   Call between Ltmp1840 and Ltmp1843
	.uleb128 Ltmp1858-Lfunc_begin16         ;     jumps to Ltmp1858
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1843-Lfunc_begin16         ; >> Call Site 8 <<
	.uleb128 Ltmp1844-Ltmp1843              ;   Call between Ltmp1843 and Ltmp1844
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1844-Lfunc_begin16         ; >> Call Site 9 <<
	.uleb128 Ltmp1851-Ltmp1844              ;   Call between Ltmp1844 and Ltmp1851
	.uleb128 Ltmp1858-Lfunc_begin16         ;     jumps to Ltmp1858
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1851-Lfunc_begin16         ; >> Call Site 10 <<
	.uleb128 Ltmp1852-Ltmp1851              ;   Call between Ltmp1851 and Ltmp1852
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1852-Lfunc_begin16         ; >> Call Site 11 <<
	.uleb128 Ltmp1855-Ltmp1852              ;   Call between Ltmp1852 and Ltmp1855
	.uleb128 Ltmp1858-Lfunc_begin16         ;     jumps to Ltmp1858
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1855-Lfunc_begin16         ; >> Call Site 12 <<
	.uleb128 Ltmp1856-Ltmp1855              ;   Call between Ltmp1855 and Ltmp1856
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1856-Lfunc_begin16         ; >> Call Site 13 <<
	.uleb128 Ltmp1857-Ltmp1856              ;   Call between Ltmp1856 and Ltmp1857
	.uleb128 Ltmp1858-Lfunc_begin16         ;     jumps to Ltmp1858
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1859-Lfunc_begin16         ; >> Call Site 14 <<
	.uleb128 Ltmp1862-Ltmp1859              ;   Call between Ltmp1859 and Ltmp1862
	.uleb128 Ltmp1863-Lfunc_begin16         ;     jumps to Ltmp1863
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1822-Lfunc_begin16         ; >> Call Site 15 <<
	.uleb128 Ltmp1823-Ltmp1822              ;   Call between Ltmp1822 and Ltmp1823
	.uleb128 Ltmp1826-Lfunc_begin16         ;     jumps to Ltmp1826
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1823-Lfunc_begin16         ; >> Call Site 16 <<
	.uleb128 Ltmp1864-Ltmp1823              ;   Call between Ltmp1823 and Ltmp1864
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1864-Lfunc_begin16         ; >> Call Site 17 <<
	.uleb128 Ltmp1865-Ltmp1864              ;   Call between Ltmp1864 and Ltmp1865
	.uleb128 Ltmp1868-Lfunc_begin16         ;     jumps to Ltmp1868
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1865-Lfunc_begin16         ; >> Call Site 18 <<
	.uleb128 Ltmp1866-Ltmp1865              ;   Call between Ltmp1865 and Ltmp1866
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1866-Lfunc_begin16         ; >> Call Site 19 <<
	.uleb128 Ltmp1867-Ltmp1866              ;   Call between Ltmp1866 and Ltmp1867
	.uleb128 Ltmp1868-Lfunc_begin16         ;     jumps to Ltmp1868
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1867-Lfunc_begin16         ; >> Call Site 20 <<
	.uleb128 Lfunc_end16-Ltmp1867           ;   Call between Ltmp1867 and Lfunc_end16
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
Ltmp2289:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2289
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
	b.ne	LBB23_3
; %bb.1:
Lloh2029:
	adrp	x25, _g_rl_ready@GOTPAGE
Lloh2030:
	ldr	x25, [x25, _g_rl_ready@GOTPAGEOFF]
	ldr	w8, [x25]
Lloh2031:
	adrp	x24, _g_inj_ready@GOTPAGE
Lloh2032:
	ldr	x24, [x24, _g_inj_ready@GOTPAGEOFF]
	ldr	w9, [x24]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB23_4
; %bb.2:
Lloh2033:
	adrp	x8, _gPassThrough@PAGE
Lloh2034:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
LBB23_3:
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
LBB23_4:
	mov.16b	v10, v2
	mov	x20, x1
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x19, x0
Lloh2035:
	adrp	x0, _gLock@PAGE
Lloh2036:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2037:
	adrp	x21, _gShared@PAGE
Lloh2038:
	add	x21, x21, _gShared@PAGEOFF
	ldr	w8, [x21, #208]
	ldr	w9, [x21]
	cmp	w8, w19
	ccmp	w9, #0, #4, eq
	b.ne	LBB23_6
; %bb.5:
Lloh2039:
	adrp	x0, _gLock@PAGE
Lloh2040:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB23_21
LBB23_6:
Lloh2041:
	adrp	x8, _gShared@PAGE+4
Lloh2042:
	ldr	w8, [x8, _gShared@PAGEOFF+4]
	cmp	w8, #0
	cset	w8, eq
	eor	w22, w20, w8
Lloh2043:
	adrp	x0, _gLock@PAGE
Lloh2044:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	tbz	w22, #0, LBB23_21
; %bb.7:
	adrp	x21, _gPendingDown@PAGE
	ldrb	w8, [x21, _gPendingDown@PAGEOFF]
	tbnz	w8, #0, LBB23_9
; %bb.8:
Lloh2045:
	adrp	x0, _gMachine@PAGE
Lloh2046:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	cbz	w0, LBB23_10
LBB23_9:
Lloh2047:
	adrp	x0, l__unnamed_cfstring_.1221@PAGE
Lloh2048:
	add	x0, x0, l__unnamed_cfstring_.1221@PAGEOFF
	bl	_tsp_release_pending
LBB23_10:
	bl	_tsp_drop_stale_button
	adrp	x22, _gButtonWin@PAGE
	ldr	x8, [x22, _gButtonWin@PAGEOFF]
	cbnz	x8, LBB23_13
; %bb.11:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	tbz	w8, #0, LBB23_13
; %bb.12:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
	tbz	w0, #0, LBB23_32
LBB23_13:
	adrp	x8, _gHaveGeometry@PAGE
	ldrb	w8, [x8, _gHaveGeometry@PAGEOFF]
	tbnz	w8, #0, LBB23_15
; %bb.14:
	bl	_tsp_refresh_geometry
LBB23_15:
	ldr	x8, [x22, _gButtonWin@PAGEOFF]
	cbz	x8, LBB23_17
; %bb.16:
	bl	_tsp_layout_button
LBB23_17:
Lloh2049:
	adrp	x22, _gMachine@PAGE
Lloh2050:
	add	x22, x22, _gMachine@PAGEOFF
	bl	_CACurrentMediaTime
	mov.16b	v11, v0
	adrp	x8, _gSimulated@PAGE
	strb	w20, [x8, _gSimulated@PAGEOFF]
	movi.2d	v0, #0000000000000000
	cbz	w20, LBB23_19
; %bb.18:
Lloh2051:
	adrp	x8, lCPI23_0@PAGE
Lloh2052:
	ldr	d0, [x8, lCPI23_0@PAGEOFF]
	fdiv	d0, d10, d0
	fadd	d0, d0, d11
LBB23_19:
Lloh2053:
	adrp	x8, _gSimulatedUntil@PAGE
	str	d0, [x8, _gSimulatedUntil@PAGEOFF]
Lloh2054:
	adrp	x8, _gSessionActive@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSessionActive@PAGEOFF]
Lloh2055:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
Lloh2056:
	adrp	x8, _gConsecutiveFailures@PAGE
	str	wzr, [x8, _gConsecutiveFailures@PAGEOFF]
	strb	wzr, [x21, _gPendingDown@PAGEOFF]
Lloh2057:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh2058:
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
	cmp	w20, #0
	fcsel	d8, d1, d8, ne
	fcsel	d9, d0, d9, ne
Lloh2059:
	adrp	x21, _gCfg@PAGE
Lloh2060:
	add	x21, x21, _gCfg@PAGEOFF
	mov	x0, x22
	mov.16b	v0, v11
	mov.16b	v1, v9
	mov.16b	v2, v8
	mov	x1, x21
	bl	_tsp_machine_begin
Lloh2061:
	adrp	x8, _gSessions@PAGE
	ldr	x9, [x8, _gSessions@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gSessions@PAGEOFF]
Lloh2062:
	adrp	x8, _gLastStartAt@PAGE
	str	d11, [x8, _gLastStartAt@PAGEOFF]
Lloh2063:
	adrp	x8, _gLastStopReason@PAGE
	ldr	x0, [x8, _gLastStopReason@PAGEOFF]
	str	xzr, [x8, _gLastStopReason@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh2064:
	adrp	x9, l__unnamed_cfstring_.1227@PAGE
Lloh2065:
	add	x9, x9, l__unnamed_cfstring_.1227@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh2066:
	adrp	x0, _gLock@PAGE
Lloh2067:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gShared@PAGE+60
	str	wzr, [x8, _gShared@PAGEOFF+60]
	cbz	w20, LBB23_25
; %bb.20:
	ldr	d0, [x26, _gButtonUx@PAGEOFF]
Lloh2068:
	adrp	x8, _gShared@PAGE+144
Lloh2069:
	add	x8, x8, _gShared@PAGEOFF+144
	ldr	d1, [x27, _gButtonUy@PAGEOFF]
	stp	d0, d1, [x8]
	stp	d0, d1, [x8, #16]
	stp	xzr, xzr, [x8, #32]
Lloh2070:
	adrp	x22, l__unnamed_cfstring_.814@PAGE
Lloh2071:
	add	x22, x22, l__unnamed_cfstring_.814@PAGEOFF
	b	LBB23_26
LBB23_21:
Lloh2072:
	adrp	x0, _gLock@PAGE
Lloh2073:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2074:
	adrp	x8, _gShared@PAGE+208
Lloh2075:
	ldr	w8, [x8, _gShared@PAGEOFF+208]
	cmp	w8, w19
	b.ne	LBB23_23
; %bb.22:
	mov	x0, x21
	bl	_tsp_gate_force_end
	str	xzr, [x21, #56]
LBB23_23:
Lloh2076:
	adrp	x0, _gLock@PAGE
Lloh2077:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh2078:
	adrp	x1, l__unnamed_cfstring_.1218@PAGE
Lloh2079:
	add	x1, x1, l__unnamed_cfstring_.1218@PAGEOFF
LBB23_24:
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
	tbz	x16, #62, Ltmp2290
	brk	#0xc471
Ltmp2290:
	b	_tsp_sync_pass_through
LBB23_25:
Lloh2080:
	adrp	x22, l__unnamed_cfstring_.1230@PAGE
Lloh2081:
	add	x22, x22, l__unnamed_cfstring_.1230@PAGEOFF
LBB23_26:
Lloh2082:
	adrp	x0, _gLock@PAGE
Lloh2083:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	mov	w0, #1                          ; =0x1
	mov	x1, x22
	bl	_tsp_sync_pass_through
	bl	_tsp_apply_button_style
	adrp	x28, _gFastTimer@PAGE
	ldr	x8, [x28, _gFastTimer@PAGEOFF]
	cbnz	x8, LBB23_35
; %bb.27:
	ldrb	w8, [x23, _gInstalled@PAGEOFF]
	cbz	w8, LBB23_35
; %bb.28:
	ldr	w8, [x25]
	cbz	w8, LBB23_35
; %bb.29:
	ldr	w8, [x24]
	cbz	w8, LBB23_35
; %bb.30:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh2084:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh2085:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x23
	bl	_dispatch_source_create
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x22, LBB23_33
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
Lloh2086:
	adrp	x0, ___block_literal_global.1238@PAGE
Lloh2087:
	add	x0, x0, ___block_literal_global.1238@PAGEOFF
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
	b	LBB23_34
LBB23_32:
Lloh2088:
	adrp	x1, l__unnamed_cfstring_.1224@PAGE
Lloh2089:
	add	x1, x1, l__unnamed_cfstring_.1224@PAGEOFF
	b	LBB23_24
LBB23_33:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh2090:
	adrp	x9, l__unnamed_cfstring_.1236@PAGE
Lloh2091:
	add	x9, x9, l__unnamed_cfstring_.1236@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB23_34:
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB23_35:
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
Lloh2092:
	adrp	x0, l__unnamed_cfstring_.1233@PAGE
Lloh2093:
	add	x0, x0, l__unnamed_cfstring_.1233@PAGEOFF
	stp	x19, x20, [sp]
	bl	_rl_log
	b	LBB23_3
	.loh AdrpLdrGot	Lloh2031, Lloh2032
	.loh AdrpLdrGot	Lloh2029, Lloh2030
	.loh AdrpAdd	Lloh2033, Lloh2034
	.loh AdrpAdd	Lloh2037, Lloh2038
	.loh AdrpAdd	Lloh2035, Lloh2036
	.loh AdrpAdd	Lloh2039, Lloh2040
	.loh AdrpAdd	Lloh2043, Lloh2044
	.loh AdrpLdr	Lloh2041, Lloh2042
	.loh AdrpAdd	Lloh2045, Lloh2046
	.loh AdrpAdd	Lloh2047, Lloh2048
	.loh AdrpAdd	Lloh2049, Lloh2050
	.loh AdrpLdr	Lloh2051, Lloh2052
	.loh AdrpAdd	Lloh2066, Lloh2067
	.loh AdrpAdd	Lloh2064, Lloh2065
	.loh AdrpAdrp	Lloh2062, Lloh2063
	.loh AdrpAdrp	Lloh2061, Lloh2062
	.loh AdrpAdd	Lloh2059, Lloh2060
	.loh AdrpAdrp	Lloh2057, Lloh2058
	.loh AdrpAdrp	Lloh2056, Lloh2057
	.loh AdrpAdrp	Lloh2055, Lloh2056
	.loh AdrpAdrp	Lloh2054, Lloh2055
	.loh AdrpAdrp	Lloh2053, Lloh2054
	.loh AdrpAdd	Lloh2070, Lloh2071
	.loh AdrpAdd	Lloh2068, Lloh2069
	.loh AdrpLdr	Lloh2074, Lloh2075
	.loh AdrpAdd	Lloh2072, Lloh2073
	.loh AdrpAdd	Lloh2078, Lloh2079
	.loh AdrpAdd	Lloh2076, Lloh2077
	.loh AdrpAdd	Lloh2080, Lloh2081
	.loh AdrpAdd	Lloh2082, Lloh2083
	.loh AdrpLdrGot	Lloh2084, Lloh2085
	.loh AdrpAdd	Lloh2086, Lloh2087
	.loh AdrpAdd	Lloh2088, Lloh2089
	.loh AdrpAdd	Lloh2090, Lloh2091
	.loh AdrpAdd	Lloh2092, Lloh2093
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
Lloh2094:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2095:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2096:
	ldr	w8, [x8]
Lloh2097:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2098:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2099:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB24_5
; %bb.2:
Lloh2100:
	adrp	x0, l__unnamed_cfstring_.685@PAGE
Lloh2101:
	add	x0, x0, l__unnamed_cfstring_.685@PAGEOFF
	b	LBB24_4
LBB24_3:
Lloh2102:
	adrp	x0, l__unnamed_cfstring_.679@PAGE
Lloh2103:
	add	x0, x0, l__unnamed_cfstring_.679@PAGEOFF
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
Ltmp1869:
Lloh2104:
	adrp	x0, _gMachine@PAGE
Lloh2105:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
Ltmp1870:
; %bb.9:
	cmp	w0, #0
	cset	w20, ne
LBB24_10:
Ltmp1871:
Lloh2106:
	adrp	x0, l__unnamed_cfstring_.829@PAGE
Lloh2107:
	add	x0, x0, l__unnamed_cfstring_.829@PAGEOFF
	bl	_tsp_abort_session
Ltmp1872:
; %bb.11:
Ltmp1874:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1875:
; %bb.12:
	mov	x19, x0
Lloh2108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2109:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1877:
Lloh2110:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2111:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1878:
; %bb.13:
	mov	x22, x0
Lloh2112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp1879:
	bl	_objc_msgSend
Ltmp1880:
; %bb.14:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh2114:
	adrp	x9, l__unnamed_cfstring_.832@PAGE
Lloh2115:
	add	x9, x9, l__unnamed_cfstring_.832@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Ltmp1881:
Lloh2116:
	adrp	x2, l__unnamed_cfstring_.838@PAGE
Lloh2117:
	add	x2, x2, l__unnamed_cfstring_.838@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1882:
; %bb.15:
	mov	x22, x0
Lloh2118:
	adrp	x8, l__unnamed_nsconstantintegernumber_.393@PAGE
Lloh2119:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.393@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp1883:
	stp	x23, x8, [sp, #8]
	str	x20, [sp]
Lloh2120:
	adrp	x0, l__unnamed_cfstring_.835@PAGE
Lloh2121:
	add	x0, x0, l__unnamed_cfstring_.835@PAGEOFF
	bl	_rl_log
Ltmp1884:
; %bb.16:
	mov	x0, x22
	bl	_objc_release
Ltmp1886:
	bl	_tapspam_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1887:
; %bb.17:
	mov	x24, x0
Lloh2122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.761@PAGE
Lloh2123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.761@PAGEOFF]
Ltmp1888:
	bl	_objc_msgSend
Ltmp1889:
; %bb.18:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Lloh2124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh2125:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1890:
Lloh2126:
	adrp	x2, l__unnamed_cfstring_.832@PAGE
Lloh2127:
	add	x2, x2, l__unnamed_cfstring_.832@PAGEOFF
Lloh2128:
	adrp	x3, l__unnamed_cfstring_.753@PAGE
Lloh2129:
	add	x3, x3, l__unnamed_cfstring_.753@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1891:
; %bb.19:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh2131:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1892:
	mov	x1, x25
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1893:
; %bb.20:
Ltmp1894:
	mov	x26, x0
Lloh2132:
	adrp	x3, l__unnamed_cfstring_.841@PAGE
Lloh2133:
	add	x3, x3, l__unnamed_cfstring_.841@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1895:
; %bb.21:
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Ltmp1896:
	mov	x1, x25
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1897:
; %bb.22:
Ltmp1898:
	mov	x26, x0
Lloh2134:
	adrp	x3, l__unnamed_cfstring_.844@PAGE
Lloh2135:
	add	x3, x3, l__unnamed_cfstring_.844@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
Ltmp1899:
; %bb.23:
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
	orn	w8, w23, w20
Ltmp1900:
	and	w2, w8, #0x1
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1901:
; %bb.24:
Ltmp1902:
	mov	x20, x0
Lloh2136:
	adrp	x3, l__unnamed_cfstring_.34@PAGE
Lloh2137:
	add	x3, x3, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1903:
; %bb.25:
	mov	x0, x20
	bl	_objc_release
	tbnz	w23, #0, LBB24_29
; %bb.26:
Ltmp1904:
Lloh2138:
	adrp	x2, l__unnamed_cfstring_.615@PAGE
Lloh2139:
	add	x2, x2, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1905:
; %bb.27:
	mov	x20, x0
Lloh2140:
	adrp	x8, l__unnamed_cfstring_.847@PAGE
Lloh2141:
	add	x8, x8, l__unnamed_cfstring_.847@PAGEOFF
	cmp	x0, #0
	csel	x2, x8, x0, eq
Ltmp1906:
Lloh2142:
	adrp	x3, l__unnamed_cfstring_.615@PAGE
Lloh2143:
	add	x3, x3, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1907:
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
	tbz	x16, #62, Ltmp2291
	brk	#0xc471
Ltmp2291:
	b	_objc_autoreleaseReturnValue
LBB24_31:
Ltmp1876:
	b	LBB24_35
LBB24_32:
Ltmp1873:
	b	LBB24_35
LBB24_33:
Ltmp1885:
	b	LBB24_35
LBB24_34:
Ltmp1908:
LBB24_35:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB24_40
; %bb.36:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2144:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2145:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1909:
	str	x19, [sp]
Lloh2148:
	adrp	x2, l__unnamed_cfstring_.850@PAGE
Lloh2149:
	add	x2, x2, l__unnamed_cfstring_.850@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1910:
; %bb.37:
	mov	x20, x0
	bl	_objc_retain
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	x20, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Ltmp1911:
	mov	x0, x20
	bl	_tsp_error_status
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1912:
; %bb.38:
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB24_30
LBB24_39:
Ltmp1913:
	mov	x19, x0
	bl	_objc_end_catch
LBB24_40:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2097, Lloh2098, Lloh2099
	.loh AdrpLdrGotLdr	Lloh2094, Lloh2095, Lloh2096
	.loh AdrpAdd	Lloh2100, Lloh2101
	.loh AdrpAdd	Lloh2102, Lloh2103
	.loh AdrpAdd	Lloh2104, Lloh2105
	.loh AdrpAdd	Lloh2106, Lloh2107
	.loh AdrpAdd	Lloh2110, Lloh2111
	.loh AdrpLdr	Lloh2108, Lloh2109
	.loh AdrpLdr	Lloh2112, Lloh2113
	.loh AdrpAdd	Lloh2116, Lloh2117
	.loh AdrpAdd	Lloh2114, Lloh2115
	.loh AdrpAdd	Lloh2120, Lloh2121
	.loh AdrpAdd	Lloh2118, Lloh2119
	.loh AdrpLdr	Lloh2122, Lloh2123
	.loh AdrpAdd	Lloh2128, Lloh2129
	.loh AdrpAdd	Lloh2126, Lloh2127
	.loh AdrpLdr	Lloh2124, Lloh2125
	.loh AdrpLdr	Lloh2130, Lloh2131
	.loh AdrpAdd	Lloh2132, Lloh2133
	.loh AdrpAdd	Lloh2134, Lloh2135
	.loh AdrpAdd	Lloh2136, Lloh2137
	.loh AdrpAdd	Lloh2138, Lloh2139
	.loh AdrpAdd	Lloh2142, Lloh2143
	.loh AdrpAdd	Lloh2140, Lloh2141
	.loh AdrpAdd	Lloh2148, Lloh2149
	.loh AdrpLdr	Lloh2146, Lloh2147
	.loh AdrpAdrp	Lloh2144, Lloh2146
	.loh AdrpLdr	Lloh2144, Lloh2145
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
	.uleb128 Ltmp1869-Lfunc_begin17         ;   Call between Lfunc_begin17 and Ltmp1869
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1869-Lfunc_begin17         ; >> Call Site 2 <<
	.uleb128 Ltmp1872-Ltmp1869              ;   Call between Ltmp1869 and Ltmp1872
	.uleb128 Ltmp1873-Lfunc_begin17         ;     jumps to Ltmp1873
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1874-Lfunc_begin17         ; >> Call Site 3 <<
	.uleb128 Ltmp1875-Ltmp1874              ;   Call between Ltmp1874 and Ltmp1875
	.uleb128 Ltmp1876-Lfunc_begin17         ;     jumps to Ltmp1876
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1877-Lfunc_begin17         ; >> Call Site 4 <<
	.uleb128 Ltmp1880-Ltmp1877              ;   Call between Ltmp1877 and Ltmp1880
	.uleb128 Ltmp1885-Lfunc_begin17         ;     jumps to Ltmp1885
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1880-Lfunc_begin17         ; >> Call Site 5 <<
	.uleb128 Ltmp1881-Ltmp1880              ;   Call between Ltmp1880 and Ltmp1881
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1881-Lfunc_begin17         ; >> Call Site 6 <<
	.uleb128 Ltmp1884-Ltmp1881              ;   Call between Ltmp1881 and Ltmp1884
	.uleb128 Ltmp1885-Lfunc_begin17         ;     jumps to Ltmp1885
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1884-Lfunc_begin17         ; >> Call Site 7 <<
	.uleb128 Ltmp1886-Ltmp1884              ;   Call between Ltmp1884 and Ltmp1886
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1886-Lfunc_begin17         ; >> Call Site 8 <<
	.uleb128 Ltmp1889-Ltmp1886              ;   Call between Ltmp1886 and Ltmp1889
	.uleb128 Ltmp1908-Lfunc_begin17         ;     jumps to Ltmp1908
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1889-Lfunc_begin17         ; >> Call Site 9 <<
	.uleb128 Ltmp1890-Ltmp1889              ;   Call between Ltmp1889 and Ltmp1890
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1890-Lfunc_begin17         ; >> Call Site 10 <<
	.uleb128 Ltmp1895-Ltmp1890              ;   Call between Ltmp1890 and Ltmp1895
	.uleb128 Ltmp1908-Lfunc_begin17         ;     jumps to Ltmp1908
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1895-Lfunc_begin17         ; >> Call Site 11 <<
	.uleb128 Ltmp1896-Ltmp1895              ;   Call between Ltmp1895 and Ltmp1896
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1896-Lfunc_begin17         ; >> Call Site 12 <<
	.uleb128 Ltmp1899-Ltmp1896              ;   Call between Ltmp1896 and Ltmp1899
	.uleb128 Ltmp1908-Lfunc_begin17         ;     jumps to Ltmp1908
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1899-Lfunc_begin17         ; >> Call Site 13 <<
	.uleb128 Ltmp1900-Ltmp1899              ;   Call between Ltmp1899 and Ltmp1900
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1900-Lfunc_begin17         ; >> Call Site 14 <<
	.uleb128 Ltmp1903-Ltmp1900              ;   Call between Ltmp1900 and Ltmp1903
	.uleb128 Ltmp1908-Lfunc_begin17         ;     jumps to Ltmp1908
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1903-Lfunc_begin17         ; >> Call Site 15 <<
	.uleb128 Ltmp1904-Ltmp1903              ;   Call between Ltmp1903 and Ltmp1904
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1904-Lfunc_begin17         ; >> Call Site 16 <<
	.uleb128 Ltmp1907-Ltmp1904              ;   Call between Ltmp1904 and Ltmp1907
	.uleb128 Ltmp1908-Lfunc_begin17         ;     jumps to Ltmp1908
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1907-Lfunc_begin17         ; >> Call Site 17 <<
	.uleb128 Ltmp1909-Ltmp1907              ;   Call between Ltmp1907 and Ltmp1909
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1909-Lfunc_begin17         ; >> Call Site 18 <<
	.uleb128 Ltmp1910-Ltmp1909              ;   Call between Ltmp1909 and Ltmp1910
	.uleb128 Ltmp1913-Lfunc_begin17         ;     jumps to Ltmp1913
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1910-Lfunc_begin17         ; >> Call Site 19 <<
	.uleb128 Ltmp1911-Ltmp1910              ;   Call between Ltmp1910 and Ltmp1911
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1911-Lfunc_begin17         ; >> Call Site 20 <<
	.uleb128 Ltmp1912-Ltmp1911              ;   Call between Ltmp1911 and Ltmp1912
	.uleb128 Ltmp1913-Lfunc_begin17         ;     jumps to Ltmp1913
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1912-Lfunc_begin17         ; >> Call Site 21 <<
	.uleb128 Lfunc_end17-Ltmp1912           ;   Call between Ltmp1912 and Lfunc_end17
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
Ltmp2292:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2292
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
Lloh2150:
	adrp	x8, _gInstalled@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gInstalled@PAGEOFF]
Lloh2151:
	adrp	x8, _gButtonWin@PAGE
Lloh2152:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
Lloh2153:
	adrp	x9, _gButtonView@PAGE
Lloh2154:
	ldr	x9, [x9, _gButtonView@PAGEOFF]
Lloh2155:
	adrp	x10, _gButtonLabel@PAGE
Lloh2156:
	ldr	x10, [x10, _gButtonLabel@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #0, eq
	ccmp	x10, #0, #0, eq
	adrp	x21, _gLastError@PAGE
	b.eq	LBB25_2
; %bb.1:
Ltmp1914:
	bl	_tsp_button_retire
Ltmp1915:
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
Lloh2157:
	adrp	x8, _gEnabledPref@PAGE
	strb	wzr, [x8, _gEnabledPref@PAGEOFF]
Lloh2158:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
Lloh2159:
	adrp	x8, _gHasSavedPos@PAGE
	strb	wzr, [x8, _gHasSavedPos@PAGEOFF]
Lloh2160:
	adrp	x8, _gNatW@PAGE
	mov	x9, #35184372088832             ; =0x200000000000
	movk	x9, #16505, lsl #48
	str	x9, [x8, _gNatW@PAGEOFF]
Lloh2161:
	adrp	x8, _gNatH@PAGE
	mov	x9, #87960930222080             ; =0x500000000000
	movk	x9, #16523, lsl #48
	str	x9, [x8, _gNatH@PAGEOFF]
Lloh2162:
	adrp	x8, _gRotation@PAGE
	str	wzr, [x8, _gRotation@PAGEOFF]
Lloh2163:
	adrp	x8, _gHaveGeometry@PAGE
	strb	wzr, [x8, _gHaveGeometry@PAGEOFF]
Lloh2164:
	adrp	x8, _gLastGeomPoll@PAGE
	str	xzr, [x8, _gLastGeomPoll@PAGEOFF]
Lloh2165:
	adrp	x8, _gOrientNotifStarted@PAGE
	strb	wzr, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh2166:
	adrp	x8, _gHaveRotation@PAGE
	strb	wzr, [x8, _gHaveRotation@PAGEOFF]
Lloh2167:
	adrp	x8, _gDetectedRotation@PAGE
	str	wzr, [x8, _gDetectedRotation@PAGEOFF]
Lloh2168:
	adrp	x8, _gRotationSource@PAGE
	ldr	x0, [x8, _gRotationSource@PAGEOFF]
Lloh2169:
	adrp	x9, l__unnamed_cfstring_.12@PAGE
Lloh2170:
	add	x9, x9, l__unnamed_cfstring_.12@PAGEOFF
	str	x9, [x8, _gRotationSource@PAGEOFF]
	bl	_objc_release
Lloh2171:
	adrp	x8, _gRotRawFBS@PAGE
	str	wzr, [x8, _gRotRawFBS@PAGEOFF]
Lloh2172:
	adrp	x8, _gRotRawActive@PAGE
	str	wzr, [x8, _gRotRawActive@PAGEOFF]
Lloh2173:
	adrp	x8, _gRotRawScene@PAGE
	str	wzr, [x8, _gRotRawScene@PAGEOFF]
Lloh2174:
	adrp	x8, _gRotRawUI@PAGE
	str	wzr, [x8, _gRotRawUI@PAGEOFF]
Lloh2175:
	adrp	x8, _gRotRawDevice@PAGE
	str	wzr, [x8, _gRotRawDevice@PAGEOFF]
Lloh2176:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh2177:
	adrp	x8, _gWindowMode@PAGE
	str	wzr, [x8, _gWindowMode@PAGEOFF]
Lloh2178:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2179:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2180:
	adrp	x8, _gSimulatedUntil@PAGE
	str	xzr, [x8, _gSimulatedUntil@PAGEOFF]
Lloh2181:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
Lloh2182:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Lloh2183:
	adrp	x8, _gPendingDownAt@PAGE
	str	xzr, [x8, _gPendingDownAt@PAGEOFF]
Lloh2184:
	adrp	x8, _gPendingUy@PAGE
	str	xzr, [x8, _gPendingUy@PAGEOFF]
Lloh2185:
	adrp	x8, _gPendingUx@PAGE
	str	xzr, [x8, _gPendingUx@PAGEOFF]
Lloh2186:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh2187:
	adrp	x8, _gConsecutiveFailures@PAGE
	str	wzr, [x8, _gConsecutiveFailures@PAGEOFF]
Lloh2188:
	adrp	x8, _gSessionStartDowns@PAGE
	str	xzr, [x8, _gSessionStartDowns@PAGEOFF]
Lloh2189:
	adrp	x8, _gResidualReleases@PAGE
	str	xzr, [x8, _gResidualReleases@PAGEOFF]
Lloh2190:
	adrp	x8, _gUpFails@PAGE
	str	xzr, [x8, _gUpFails@PAGEOFF]
Lloh2191:
	adrp	x8, _gCancels@PAGE
	str	xzr, [x8, _gCancels@PAGEOFF]
Lloh2192:
	adrp	x8, _gShortPresses@PAGE
	str	xzr, [x8, _gShortPresses@PAGEOFF]
Lloh2193:
	adrp	x8, _gDrags@PAGE
	str	xzr, [x8, _gDrags@PAGEOFF]
Lloh2194:
	adrp	x8, _gLongPressStarts@PAGE
	str	xzr, [x8, _gLongPressStarts@PAGEOFF]
Lloh2195:
	adrp	x8, _gSessions@PAGE
	str	xzr, [x8, _gSessions@PAGEOFF]
Lloh2196:
	adrp	x8, _gFailures@PAGE
	str	xzr, [x8, _gFailures@PAGEOFF]
Lloh2197:
	adrp	x8, _gTaps@PAGE
	str	xzr, [x8, _gTaps@PAGEOFF]
Lloh2198:
	adrp	x8, _gUps@PAGE
	str	xzr, [x8, _gUps@PAGEOFF]
Lloh2199:
	adrp	x8, _gDowns@PAGE
	str	xzr, [x8, _gDowns@PAGEOFF]
Lloh2200:
	adrp	x8, _gIntervalSampleCount@PAGE
	str	wzr, [x8, _gIntervalSampleCount@PAGEOFF]
Lloh2201:
	adrp	x8, _gHoldSampleCount@PAGE
	str	wzr, [x8, _gHoldSampleCount@PAGEOFF]
Lloh2202:
	adrp	x8, _gPointSampleCount@PAGE
	str	wzr, [x8, _gPointSampleCount@PAGEOFF]
Lloh2203:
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
Lloh2204:
	adrp	x8, _gLastStartAt@PAGE
	str	xzr, [x8, _gLastStartAt@PAGEOFF]
Lloh2205:
	adrp	x8, _gLastStopAt@PAGE
	str	xzr, [x8, _gLastStopAt@PAGEOFF]
Lloh2206:
	adrp	x8, _gInitCleanup@PAGE
	ldr	x0, [x8, _gInitCleanup@PAGEOFF]
	str	xzr, [x8, _gInitCleanup@PAGEOFF]
	bl	_objc_release
Lloh2207:
	adrp	x8, _gButtonNatY@PAGE
	str	xzr, [x8, _gButtonNatY@PAGEOFF]
Lloh2208:
	adrp	x8, _gButtonNatX@PAGE
	str	xzr, [x8, _gButtonNatX@PAGEOFF]
Lloh2209:
	adrp	x8, _gButtonUy@PAGE
	str	xzr, [x8, _gButtonUy@PAGEOFF]
Lloh2210:
	adrp	x8, _gButtonUx@PAGE
	str	xzr, [x8, _gButtonUx@PAGEOFF]
Ltmp1916:
Lloh2211:
	adrp	x0, _gCfg@PAGE
Lloh2212:
	add	x0, x0, _gCfg@PAGEOFF
	bl	_tsp_config_defaults
Ltmp1917:
; %bb.7:
Ltmp1918:
Lloh2213:
	adrp	x0, _gMachine@PAGE
Lloh2214:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_reset
Ltmp1919:
; %bb.8:
	bl	_tsp_remote_reset_state
Lloh2215:
	adrp	x8, _gPassThrough@PAGE
Lloh2216:
	add	x8, x8, _gPassThrough@PAGEOFF
Lloh2217:
	adrp	x9, _gTSShapeAtomic@PAGE
Lloh2218:
	add	x9, x9, _gTSShapeAtomic@PAGEOFF
	stlr	wzr, [x8]
	stlr	wzr, [x9]
Lloh2219:
	adrp	x8, lCPI25_0@PAGE
Lloh2220:
	ldr	d0, [x8, lCPI25_0@PAGEOFF]
	fcvtas	x8, d0
Lloh2221:
	adrp	x9, _gTSSizeMilliPt@PAGE
Lloh2222:
	add	x9, x9, _gTSSizeMilliPt@PAGEOFF
	stlr	w8, [x9]
Lloh2223:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2224:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	stlr	wzr, [x8]
Ltmp1920:
Lloh2225:
	adrp	x0, _gLock@PAGE
Lloh2226:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp1921:
; %bb.9:
Lloh2227:
	adrp	x8, _gShared@PAGE
Lloh2228:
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
Ltmp1922:
Lloh2229:
	adrp	x0, _gLock@PAGE
Lloh2230:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp1923:
; %bb.10:
Lloh2231:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh2232:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh2233:
	ldr	d0, [x8]
	fmov	d1, #15.00000000
	fadd	d0, d0, d1
Lloh2234:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2235:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2236:
	ldr	w8, [x8]
Ltmp1924:
	mov	x9, #4634766966517661696        ; =0x4052000000000000
	stp	x9, x8, [sp, #8]
	str	d0, [sp]
Lloh2237:
	adrp	x0, l__unnamed_cfstring_.853@PAGE
Lloh2238:
	add	x0, x0, l__unnamed_cfstring_.853@PAGEOFF
	bl	_rl_log
Ltmp1925:
; %bb.11:
Ltmp1926:
Lloh2239:
	adrp	x0, l_.str.854@PAGE
Lloh2240:
	add	x0, x0, l_.str.854@PAGEOFF
Lloh2241:
	adrp	x1, ___block_literal_global@PAGE
Lloh2242:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp1927:
; %bb.12:
Ltmp1928:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1929:
; %bb.13:
Ltmp1930:
	mov	x19, x0
Lloh2243:
	adrp	x0, ___block_literal_global.857@PAGE
Lloh2244:
	add	x0, x0, ___block_literal_global.857@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1931:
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
	tbz	x16, #62, Ltmp2293
	brk	#0xc471
Ltmp2293:
	b	_objc_release
LBB25_15:
Ltmp1932:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB25_20
; %bb.16:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2245:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2246:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1933:
	str	x19, [sp]
Lloh2249:
	adrp	x2, l__unnamed_cfstring_.883@PAGE
Lloh2250:
	add	x2, x2, l__unnamed_cfstring_.883@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1934:
; %bb.17:
	ldr	x8, [x21, _gLastError@PAGEOFF]
	str	x0, [x21, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1935:
	str	x19, [sp]
Lloh2251:
	adrp	x0, l__unnamed_cfstring_.886@PAGE
Lloh2252:
	add	x0, x0, l__unnamed_cfstring_.886@PAGEOFF
	bl	_rl_log
Ltmp1936:
; %bb.18:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2294
	brk	#0xc471
Ltmp2294:
	b	_objc_end_catch
LBB25_19:
Ltmp1937:
	mov	x19, x0
	bl	_objc_end_catch
LBB25_20:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2155, Lloh2156
	.loh AdrpLdr	Lloh2153, Lloh2154
	.loh AdrpLdr	Lloh2151, Lloh2152
	.loh AdrpAdrp	Lloh2150, Lloh2151
	.loh AdrpAdd	Lloh2211, Lloh2212
	.loh AdrpAdrp	Lloh2209, Lloh2210
	.loh AdrpAdrp	Lloh2208, Lloh2209
	.loh AdrpAdrp	Lloh2207, Lloh2208
	.loh AdrpAdrp	Lloh2205, Lloh2206
	.loh AdrpAdrp	Lloh2204, Lloh2205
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
	.loh AdrpAdrp	Lloh2177, Lloh2178
	.loh AdrpAdrp	Lloh2176, Lloh2177
	.loh AdrpAdrp	Lloh2175, Lloh2176
	.loh AdrpAdrp	Lloh2174, Lloh2175
	.loh AdrpAdrp	Lloh2173, Lloh2174
	.loh AdrpAdrp	Lloh2172, Lloh2173
	.loh AdrpAdrp	Lloh2171, Lloh2172
	.loh AdrpAdd	Lloh2169, Lloh2170
	.loh AdrpAdrp	Lloh2167, Lloh2168
	.loh AdrpAdrp	Lloh2166, Lloh2167
	.loh AdrpAdrp	Lloh2165, Lloh2166
	.loh AdrpAdrp	Lloh2164, Lloh2165
	.loh AdrpAdrp	Lloh2163, Lloh2164
	.loh AdrpAdrp	Lloh2162, Lloh2163
	.loh AdrpAdrp	Lloh2161, Lloh2162
	.loh AdrpAdrp	Lloh2160, Lloh2161
	.loh AdrpAdrp	Lloh2159, Lloh2160
	.loh AdrpAdrp	Lloh2158, Lloh2159
	.loh AdrpAdrp	Lloh2157, Lloh2158
	.loh AdrpAdd	Lloh2213, Lloh2214
	.loh AdrpAdd	Lloh2225, Lloh2226
	.loh AdrpAdd	Lloh2223, Lloh2224
	.loh AdrpAdd	Lloh2221, Lloh2222
	.loh AdrpLdr	Lloh2219, Lloh2220
	.loh AdrpAdd	Lloh2217, Lloh2218
	.loh AdrpAdd	Lloh2215, Lloh2216
	.loh AdrpAdd	Lloh2229, Lloh2230
	.loh AdrpAdd	Lloh2227, Lloh2228
	.loh AdrpAdd	Lloh2237, Lloh2238
	.loh AdrpLdrGotLdr	Lloh2234, Lloh2235, Lloh2236
	.loh AdrpLdrGotLdr	Lloh2231, Lloh2232, Lloh2233
	.loh AdrpAdd	Lloh2241, Lloh2242
	.loh AdrpAdd	Lloh2239, Lloh2240
	.loh AdrpAdd	Lloh2243, Lloh2244
	.loh AdrpAdd	Lloh2249, Lloh2250
	.loh AdrpLdr	Lloh2247, Lloh2248
	.loh AdrpAdrp	Lloh2245, Lloh2247
	.loh AdrpLdr	Lloh2245, Lloh2246
	.loh AdrpAdd	Lloh2251, Lloh2252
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
	.uleb128 Ltmp1914-Lfunc_begin18         ; >> Call Site 1 <<
	.uleb128 Ltmp1915-Ltmp1914              ;   Call between Ltmp1914 and Ltmp1915
	.uleb128 Ltmp1932-Lfunc_begin18         ;     jumps to Ltmp1932
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1915-Lfunc_begin18         ; >> Call Site 2 <<
	.uleb128 Ltmp1916-Ltmp1915              ;   Call between Ltmp1915 and Ltmp1916
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1916-Lfunc_begin18         ; >> Call Site 3 <<
	.uleb128 Ltmp1931-Ltmp1916              ;   Call between Ltmp1916 and Ltmp1931
	.uleb128 Ltmp1932-Lfunc_begin18         ;     jumps to Ltmp1932
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1931-Lfunc_begin18         ; >> Call Site 4 <<
	.uleb128 Ltmp1933-Ltmp1931              ;   Call between Ltmp1931 and Ltmp1933
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1933-Lfunc_begin18         ; >> Call Site 5 <<
	.uleb128 Ltmp1934-Ltmp1933              ;   Call between Ltmp1933 and Ltmp1934
	.uleb128 Ltmp1937-Lfunc_begin18         ;     jumps to Ltmp1937
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1934-Lfunc_begin18         ; >> Call Site 6 <<
	.uleb128 Ltmp1935-Ltmp1934              ;   Call between Ltmp1934 and Ltmp1935
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1935-Lfunc_begin18         ; >> Call Site 7 <<
	.uleb128 Ltmp1936-Ltmp1935              ;   Call between Ltmp1935 and Ltmp1936
	.uleb128 Ltmp1937-Lfunc_begin18         ;     jumps to Ltmp1937
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1936-Lfunc_begin18         ; >> Call Site 8 <<
	.uleb128 Lfunc_end18-Ltmp1936           ;   Call between Ltmp1936 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2295:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2295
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
Lloh2253:
	adrp	x0, l_.str.854@PAGE
Lloh2254:
	add	x0, x0, l_.str.854@PAGEOFF
Lloh2255:
	adrp	x1, ___block_literal_global.1317@PAGE
Lloh2256:
	add	x1, x1, ___block_literal_global.1317@PAGEOFF
	bl	_rl_pref_changed
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2257:
	adrp	x0, ___block_literal_global.1319@PAGE
Lloh2258:
	add	x0, x0, ___block_literal_global.1319@PAGEOFF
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
	tbz	x16, #62, Ltmp2296
	brk	#0xc471
Ltmp2296:
	b	_objc_release
LBB27_2:
	ret
	.loh AdrpAdd	Lloh2257, Lloh2258
	.loh AdrpAdd	Lloh2255, Lloh2256
	.loh AdrpAdd	Lloh2253, Lloh2254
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
Lloh2259:
	adrp	x25, _g_rl_ready@GOTPAGE
Lloh2260:
	ldr	x25, [x25, _g_rl_ready@GOTPAGEOFF]
	ldr	w8, [x25]
Lloh2261:
	adrp	x26, _g_inj_ready@GOTPAGE
Lloh2262:
	ldr	x26, [x26, _g_inj_ready@GOTPAGEOFF]
	ldr	w9, [x26]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB28_7
; %bb.2:
Ltmp1938:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1939:
; %bb.3:
	cbz	x0, LBB28_7
; %bb.4:
Lloh2263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.761@PAGE
Lloh2264:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.761@PAGEOFF]
Ltmp1941:
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp1942:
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
Lloh2265:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh2266:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
Lloh2267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh2268:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp1943:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1944:
; %bb.8:
	mov	x20, x0
	str	xzr, [sp, #104]                 ; 8-byte Folded Spill
	mov	w21, #0                         ; =0x0
LBB28_9:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh2270:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp1945:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1946:
; %bb.10:
	mov	x23, x0
Lloh2271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh2272:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp1947:
Lloh2273:
	adrp	x3, l__unnamed_cfstring_.630@PAGE
Lloh2274:
	add	x3, x3, l__unnamed_cfstring_.630@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp1948:
; %bb.11:
	mov	x0, x23
	bl	_objc_release
	ldr	x24, [x19, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh2275:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.858@PAGE
Lloh2276:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.858@PAGEOFF]
Lloh2277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.860@PAGE
Lloh2278:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.860@PAGEOFF]
Ltmp1949:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1950:
; %bb.12:
	mov	x23, x0
Lloh2279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.862@PAGE
Lloh2280:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.862@PAGEOFF]
Ltmp1951:
	bl	_objc_msgSend
Ltmp1952:
; %bb.13:
Lloh2281:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh2282:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp1953:
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1954:
; %bb.14:
Ltmp1955:
	mov	x24, x0
Lloh2283:
	adrp	x3, l__unnamed_cfstring_.865@PAGE
Lloh2284:
	add	x3, x3, l__unnamed_cfstring_.865@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
Ltmp1956:
; %bb.15:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	tbnz	w21, #0, LBB28_17
; %bb.16:
Ltmp1957:
Lloh2285:
	adrp	x2, l__unnamed_cfstring_.868@PAGE
Lloh2286:
	add	x2, x2, l__unnamed_cfstring_.868@PAGEOFF
Lloh2287:
	adrp	x3, l__unnamed_cfstring_.615@PAGE
Lloh2288:
	add	x3, x3, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
Ltmp1958:
LBB28_17:
Lloh2289:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh2290:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
Ltmp1959:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp1960:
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
Ltmp1962:
	bl	_tsp_refresh_geometry
Ltmp1963:
; %bb.20:
Ltmp1964:
	bl	_tsp_prefs_load
Ltmp1965:
; %bb.21:
	ldrb	w8, [x19, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB28_23
; %bb.22:
Ltmp1966:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp1967:
LBB28_23:
	ldrb	w27, [x19, _gEnabledPref@PAGEOFF]
Lloh2291:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w28, [x8, _gButtonShown@PAGEOFF]
Lloh2292:
	adrp	x8, _gCfg@PAGE
Lloh2293:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	d8, [x8]
	ldr	w0, [x8, #80]
Ltmp1968:
	bl	_tsp_shape_name
Ltmp1969:
; %bb.24:
	mov	x23, x0
Lloh2294:
	adrp	x8, _gCfg@PAGE+24
Lloh2295:
	add	x8, x8, _gCfg@PAGEOFF+24
	ldp	d9, d10, [x8]
	ldr	d11, [x8, #16]
Lloh2296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2297:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp1970:
Lloh2298:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2299:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1971:
; %bb.25:
	mov	x22, x0
Lloh2300:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh2301:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
	cmp	x0, #0
	csel	x19, x8, x0, eq
Ltmp1972:
Lloh2302:
	adrp	x2, l__unnamed_cfstring_.874@PAGE
Lloh2303:
	add	x2, x2, l__unnamed_cfstring_.874@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1973:
; %bb.26:
Ltmp1974:
	mov	x24, x0
Lloh2304:
	adrp	x2, l__unnamed_cfstring_.838@PAGE
Lloh2305:
	add	x2, x2, l__unnamed_cfstring_.838@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1975:
; %bb.27:
	mov	x25, x0
Lloh2306:
	adrp	x8, l__unnamed_nsconstantintegernumber_.393@PAGE
Lloh2307:
	add	x8, x8, l__unnamed_nsconstantintegernumber_.393@PAGEOFF
	cmp	x24, #0
	csel	x9, x8, x24, eq
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp1976:
	stp	x9, x8, [sp, #80]
	stp	x21, x19, [sp, #64]
	stp	d10, d11, [sp, #48]
	str	d9, [sp, #40]
	str	x23, [sp, #32]
	str	d8, [sp, #24]
	stp	x28, x26, [sp, #8]
Lloh2308:
	adrp	x0, l__unnamed_cfstring_.871@PAGE
Lloh2309:
	add	x0, x0, l__unnamed_cfstring_.871@PAGEOFF
	str	x27, [sp]
	bl	_rl_log
Ltmp1977:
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
	tbz	x16, #62, Ltmp2297
	brk	#0xc471
Ltmp2297:
	b	_objc_release
LBB28_29:
Ltmp1940:
	b	LBB28_32
LBB28_30:
Ltmp1978:
	b	LBB28_32
LBB28_31:
Ltmp1961:
LBB28_32:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB28_37
; %bb.33:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2310:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2311:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2313:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1979:
	str	x19, [sp]
Lloh2314:
	adrp	x2, l__unnamed_cfstring_.877@PAGE
Lloh2315:
	add	x2, x2, l__unnamed_cfstring_.877@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1980:
; %bb.34:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp1981:
	str	x19, [sp]
Lloh2316:
	adrp	x0, l__unnamed_cfstring_.880@PAGE
Lloh2317:
	add	x0, x0, l__unnamed_cfstring_.880@PAGEOFF
	bl	_rl_log
Ltmp1982:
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
	tbz	x16, #62, Ltmp2298
	brk	#0xc471
Ltmp2298:
	b	_objc_end_catch
LBB28_36:
Ltmp1983:
	mov	x19, x0
	bl	_objc_end_catch
LBB28_37:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh2261, Lloh2262
	.loh AdrpLdrGot	Lloh2259, Lloh2260
	.loh AdrpLdr	Lloh2263, Lloh2264
	.loh AdrpLdr	Lloh2267, Lloh2268
	.loh AdrpAdrp	Lloh2265, Lloh2267
	.loh AdrpLdr	Lloh2265, Lloh2266
	.loh AdrpLdr	Lloh2269, Lloh2270
	.loh AdrpAdd	Lloh2273, Lloh2274
	.loh AdrpLdr	Lloh2271, Lloh2272
	.loh AdrpLdr	Lloh2277, Lloh2278
	.loh AdrpAdrp	Lloh2275, Lloh2277
	.loh AdrpLdr	Lloh2275, Lloh2276
	.loh AdrpLdr	Lloh2279, Lloh2280
	.loh AdrpLdr	Lloh2281, Lloh2282
	.loh AdrpAdd	Lloh2283, Lloh2284
	.loh AdrpAdd	Lloh2287, Lloh2288
	.loh AdrpAdd	Lloh2285, Lloh2286
	.loh AdrpLdr	Lloh2289, Lloh2290
	.loh AdrpAdd	Lloh2292, Lloh2293
	.loh AdrpAdrp	Lloh2291, Lloh2292
	.loh AdrpAdd	Lloh2298, Lloh2299
	.loh AdrpLdr	Lloh2296, Lloh2297
	.loh AdrpAdd	Lloh2294, Lloh2295
	.loh AdrpAdd	Lloh2302, Lloh2303
	.loh AdrpLdrGot	Lloh2300, Lloh2301
	.loh AdrpAdd	Lloh2304, Lloh2305
	.loh AdrpAdd	Lloh2308, Lloh2309
	.loh AdrpAdd	Lloh2306, Lloh2307
	.loh AdrpAdd	Lloh2314, Lloh2315
	.loh AdrpLdr	Lloh2312, Lloh2313
	.loh AdrpAdrp	Lloh2310, Lloh2312
	.loh AdrpLdr	Lloh2310, Lloh2311
	.loh AdrpAdd	Lloh2316, Lloh2317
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
	.uleb128 Ltmp1938-Lfunc_begin19         ; >> Call Site 1 <<
	.uleb128 Ltmp1939-Ltmp1938              ;   Call between Ltmp1938 and Ltmp1939
	.uleb128 Ltmp1940-Lfunc_begin19         ;     jumps to Ltmp1940
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1941-Lfunc_begin19         ; >> Call Site 2 <<
	.uleb128 Ltmp1948-Ltmp1941              ;   Call between Ltmp1941 and Ltmp1948
	.uleb128 Ltmp1961-Lfunc_begin19         ;     jumps to Ltmp1961
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1948-Lfunc_begin19         ; >> Call Site 3 <<
	.uleb128 Ltmp1949-Ltmp1948              ;   Call between Ltmp1948 and Ltmp1949
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1949-Lfunc_begin19         ; >> Call Site 4 <<
	.uleb128 Ltmp1956-Ltmp1949              ;   Call between Ltmp1949 and Ltmp1956
	.uleb128 Ltmp1961-Lfunc_begin19         ;     jumps to Ltmp1961
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1956-Lfunc_begin19         ; >> Call Site 5 <<
	.uleb128 Ltmp1957-Ltmp1956              ;   Call between Ltmp1956 and Ltmp1957
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1957-Lfunc_begin19         ; >> Call Site 6 <<
	.uleb128 Ltmp1960-Ltmp1957              ;   Call between Ltmp1957 and Ltmp1960
	.uleb128 Ltmp1961-Lfunc_begin19         ;     jumps to Ltmp1961
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1960-Lfunc_begin19         ; >> Call Site 7 <<
	.uleb128 Ltmp1962-Ltmp1960              ;   Call between Ltmp1960 and Ltmp1962
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1962-Lfunc_begin19         ; >> Call Site 8 <<
	.uleb128 Ltmp1977-Ltmp1962              ;   Call between Ltmp1962 and Ltmp1977
	.uleb128 Ltmp1978-Lfunc_begin19         ;     jumps to Ltmp1978
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1977-Lfunc_begin19         ; >> Call Site 9 <<
	.uleb128 Ltmp1979-Ltmp1977              ;   Call between Ltmp1977 and Ltmp1979
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1979-Lfunc_begin19         ; >> Call Site 10 <<
	.uleb128 Ltmp1980-Ltmp1979              ;   Call between Ltmp1979 and Ltmp1980
	.uleb128 Ltmp1983-Lfunc_begin19         ;     jumps to Ltmp1983
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1980-Lfunc_begin19         ; >> Call Site 11 <<
	.uleb128 Ltmp1981-Ltmp1980              ;   Call between Ltmp1980 and Ltmp1981
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1981-Lfunc_begin19         ; >> Call Site 12 <<
	.uleb128 Ltmp1982-Ltmp1981              ;   Call between Ltmp1981 and Ltmp1982
	.uleb128 Ltmp1983-Lfunc_begin19         ;     jumps to Ltmp1983
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1982-Lfunc_begin19         ; >> Call Site 13 <<
	.uleb128 Lfunc_end19-Ltmp1982           ;   Call between Ltmp1982 and Lfunc_end19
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
Ltmp2299:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2299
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
Lloh2318:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2319:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2320:
	adrp	x1, l__unnamed_cfstring_.58@PAGE
Lloh2321:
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
	tbz	w0, #0, LBB29_2
; %bb.1:
Lloh2322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2323:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB29_15
LBB29_2:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB29_14
; %bb.3:
Lloh2324:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.714@PAGE
Lloh2325:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.714@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.694@PAGE
Lloh2327:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.694@PAGEOFF]
Lloh2328:
	adrp	x2, l__unnamed_cfstring_.717@PAGE
Lloh2329:
	add	x2, x2, l__unnamed_cfstring_.717@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_7
; %bb.4:
Lloh2330:
	adrp	x2, l__unnamed_cfstring_.720@PAGE
Lloh2331:
	add	x2, x2, l__unnamed_cfstring_.720@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_7
; %bb.5:
Lloh2332:
	adrp	x2, l__unnamed_cfstring_.723@PAGE
Lloh2333:
	add	x2, x2, l__unnamed_cfstring_.723@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_7
; %bb.6:
Lloh2334:
	adrp	x2, l__unnamed_cfstring_.726@PAGE
Lloh2335:
	add	x2, x2, l__unnamed_cfstring_.726@PAGEOFF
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
Lloh2336:
	adrp	x2, l__unnamed_cfstring_.729@PAGE
Lloh2337:
	add	x2, x2, l__unnamed_cfstring_.729@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_12
; %bb.10:
Lloh2338:
	adrp	x2, l__unnamed_cfstring_.732@PAGE
Lloh2339:
	add	x2, x2, l__unnamed_cfstring_.732@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_12
; %bb.11:
Lloh2340:
	adrp	x2, l__unnamed_cfstring_.735@PAGE
Lloh2341:
	add	x2, x2, l__unnamed_cfstring_.735@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cbz	w0, LBB29_13
LBB29_12:
	mov	w21, #0                         ; =0x0
	b	LBB29_8
LBB29_13:
Lloh2342:
	adrp	x2, l__unnamed_cfstring_.738@PAGE
Lloh2343:
	add	x2, x2, l__unnamed_cfstring_.738@PAGEOFF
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
Lloh2344:
	adrp	x0, l__unnamed_cfstring_.321@PAGE
Lloh2345:
	add	x0, x0, l__unnamed_cfstring_.321@PAGEOFF
	mov	x8, #4634766966517661696        ; =0x4052000000000000
	fmov	d0, x8
	bl	_tsp_pref_number
	str	d0, [sp, #24]
Lloh2346:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2347:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2348:
	adrp	x1, l__unnamed_cfstring_.234@PAGE
Lloh2349:
	add	x1, x1, l__unnamed_cfstring_.234@PAGEOFF
	bl	_prefs_get
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB29_18
; %bb.16:
Lloh2350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh2351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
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
Lloh2352:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.704@PAGE
Lloh2353:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.704@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	b	LBB29_21
LBB29_20:
Lloh2354:
	adrp	x20, l__unnamed_cfstring_.415@PAGE
Lloh2355:
	add	x20, x20, l__unnamed_cfstring_.415@PAGEOFF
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
Lloh2356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.706@PAGE
Lloh2357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.706@PAGEOFF]
	bl	_objc_msgSend
	bl	_tsp_shape_from_string
	tbnz	w0, #31, LBB29_24
; %bb.23:
	str	w0, [sp, #104]
LBB29_24:
Lloh2358:
	adrp	x0, l__unnamed_cfstring_.237@PAGE
Lloh2359:
	add	x0, x0, l__unnamed_cfstring_.237@PAGEOFF
Lloh2360:
	adrp	x8, lCPI29_0@PAGE
Lloh2361:
	ldr	d0, [x8, lCPI29_0@PAGEOFF]
	bl	_tsp_pref_number
	str	d0, [sp, #32]
Lloh2362:
	adrp	x0, l__unnamed_cfstring_.324@PAGE
Lloh2363:
	add	x0, x0, l__unnamed_cfstring_.324@PAGEOFF
Lloh2364:
	adrp	x8, lCPI29_1@PAGE
Lloh2365:
	ldr	d0, [x8, lCPI29_1@PAGEOFF]
	bl	_tsp_pref_number
	str	d0, [sp, #40]
Lloh2366:
	adrp	x0, l__unnamed_cfstring_.327@PAGE
Lloh2367:
	add	x0, x0, l__unnamed_cfstring_.327@PAGEOFF
	fmov	d0, #15.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #48]
Lloh2368:
	adrp	x0, l__unnamed_cfstring_.330@PAGE
Lloh2369:
	add	x0, x0, l__unnamed_cfstring_.330@PAGEOFF
	fmov	d0, #25.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #56]
Lloh2370:
	adrp	x0, l__unnamed_cfstring_.333@PAGE
Lloh2371:
	add	x0, x0, l__unnamed_cfstring_.333@PAGEOFF
	fmov	d0, #20.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #64]
Lloh2372:
	adrp	x0, l__unnamed_cfstring_.345@PAGE
Lloh2373:
	add	x0, x0, l__unnamed_cfstring_.345@PAGEOFF
	fmov	d0, #15.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #72]
Lloh2374:
	adrp	x0, l__unnamed_cfstring_.348@PAGE
Lloh2375:
	add	x0, x0, l__unnamed_cfstring_.348@PAGEOFF
	fmov	d0, #1.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #80]
Lloh2376:
	adrp	x0, l__unnamed_cfstring_.351@PAGE
Lloh2377:
	add	x0, x0, l__unnamed_cfstring_.351@PAGEOFF
	fmov	d0, #12.00000000
	bl	_tsp_pref_number
	str	d0, [sp, #88]
Lloh2378:
	adrp	x0, l__unnamed_cfstring_.354@PAGE
Lloh2379:
	add	x0, x0, l__unnamed_cfstring_.354@PAGEOFF
	movi.2d	v0, #0000000000000000
	bl	_tsp_pref_number
	str	d0, [sp, #96]
	add	x0, sp, #24
	bl	_tsp_config_clamp
Lloh2380:
	adrp	x8, _gCfg@PAGE
Lloh2381:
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
Lloh2382:
	adrp	x20, l__unnamed_cfstring_@PAGE
Lloh2383:
	add	x20, x20, l__unnamed_cfstring_@PAGEOFF
Lloh2384:
	adrp	x1, l__unnamed_cfstring_.198@PAGE
Lloh2385:
	add	x1, x1, l__unnamed_cfstring_.198@PAGEOFF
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
Lloh2386:
	adrp	x1, l__unnamed_cfstring_.201@PAGE
Lloh2387:
	add	x1, x1, l__unnamed_cfstring_.201@PAGEOFF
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
Lloh2388:
	adrp	x8, _gCfg@PAGE
Lloh2389:
	ldr	d2, [x8, _gCfg@PAGEOFF]
	fmov	d3, #0.50000000
	fmul	d2, d2, d3
	fcmp	d0, d2
	fcsel	d0, d2, d0, mi
	fcmp	d1, d2
	fcsel	d1, d2, d1, mi
Lloh2390:
	adrp	x8, _gNatW@PAGE
Lloh2391:
	ldr	d3, [x8, _gNatW@PAGEOFF]
	fsub	d3, d3, d2
	fcmp	d0, d3
	fcsel	d0, d3, d0, gt
Lloh2392:
	adrp	x8, _gNatH@PAGE
Lloh2393:
	ldr	d3, [x8, _gNatH@PAGEOFF]
	fsub	d2, d3, d2
	fcmp	d1, d2
	fcsel	d1, d2, d1, gt
Lloh2394:
	adrp	x8, _gButtonNatX@PAGE
	str	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh2395:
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
	.loh AdrpAdd	Lloh2320, Lloh2321
	.loh AdrpAdd	Lloh2318, Lloh2319
	.loh AdrpLdr	Lloh2322, Lloh2323
	.loh AdrpAdd	Lloh2328, Lloh2329
	.loh AdrpLdr	Lloh2326, Lloh2327
	.loh AdrpLdr	Lloh2324, Lloh2325
	.loh AdrpAdd	Lloh2330, Lloh2331
	.loh AdrpAdd	Lloh2332, Lloh2333
	.loh AdrpAdd	Lloh2334, Lloh2335
	.loh AdrpAdd	Lloh2336, Lloh2337
	.loh AdrpAdd	Lloh2338, Lloh2339
	.loh AdrpAdd	Lloh2340, Lloh2341
	.loh AdrpAdd	Lloh2342, Lloh2343
	.loh AdrpAdd	Lloh2348, Lloh2349
	.loh AdrpAdd	Lloh2346, Lloh2347
	.loh AdrpAdd	Lloh2344, Lloh2345
	.loh AdrpLdr	Lloh2350, Lloh2351
	.loh AdrpLdr	Lloh2352, Lloh2353
	.loh AdrpAdd	Lloh2354, Lloh2355
	.loh AdrpLdr	Lloh2356, Lloh2357
	.loh AdrpAdd	Lloh2386, Lloh2387
	.loh AdrpAdd	Lloh2384, Lloh2385
	.loh AdrpAdd	Lloh2382, Lloh2383
	.loh AdrpAdd	Lloh2380, Lloh2381
	.loh AdrpAdd	Lloh2378, Lloh2379
	.loh AdrpAdd	Lloh2376, Lloh2377
	.loh AdrpAdd	Lloh2374, Lloh2375
	.loh AdrpAdd	Lloh2372, Lloh2373
	.loh AdrpAdd	Lloh2370, Lloh2371
	.loh AdrpAdd	Lloh2368, Lloh2369
	.loh AdrpAdd	Lloh2366, Lloh2367
	.loh AdrpLdr	Lloh2364, Lloh2365
	.loh AdrpAdd	Lloh2362, Lloh2363
	.loh AdrpLdr	Lloh2360, Lloh2361
	.loh AdrpAdd	Lloh2358, Lloh2359
	.loh AdrpAdrp	Lloh2394, Lloh2395
	.loh AdrpAdrp	Lloh2392, Lloh2394
	.loh AdrpLdr	Lloh2392, Lloh2393
	.loh AdrpAdrp	Lloh2390, Lloh2392
	.loh AdrpLdr	Lloh2390, Lloh2391
	.loh AdrpAdrp	Lloh2388, Lloh2390
	.loh AdrpLdr	Lloh2388, Lloh2389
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
Ltmp1984:
	movi.2d	v2, #0000000000000000
	mov	x0, x8
	mov	w1, #0                          ; =0x0
	bl	_tsp_begin_session
Ltmp1985:
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB30_2:
Ltmp1986:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB30_6
; %bb.3:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2396:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2397:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1987:
	str	x19, [sp]
Lloh2400:
	adrp	x2, l__unnamed_cfstring_.889@PAGE
Lloh2401:
	add	x2, x2, l__unnamed_cfstring_.889@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1988:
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
	tbz	x16, #62, Ltmp2300
	brk	#0xc471
Ltmp2300:
	b	_objc_end_catch
LBB30_5:
Ltmp1989:
	mov	x19, x0
	bl	_objc_end_catch
LBB30_6:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2400, Lloh2401
	.loh AdrpLdr	Lloh2398, Lloh2399
	.loh AdrpAdrp	Lloh2396, Lloh2398
	.loh AdrpLdr	Lloh2396, Lloh2397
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
	.uleb128 Ltmp1984-Lfunc_begin20         ; >> Call Site 1 <<
	.uleb128 Ltmp1985-Ltmp1984              ;   Call between Ltmp1984 and Ltmp1985
	.uleb128 Ltmp1986-Lfunc_begin20         ;     jumps to Ltmp1986
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1985-Lfunc_begin20         ; >> Call Site 2 <<
	.uleb128 Ltmp1987-Ltmp1985              ;   Call between Ltmp1985 and Ltmp1987
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1987-Lfunc_begin20         ; >> Call Site 3 <<
	.uleb128 Ltmp1988-Ltmp1987              ;   Call between Ltmp1987 and Ltmp1988
	.uleb128 Ltmp1989-Lfunc_begin20         ;     jumps to Ltmp1989
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1988-Lfunc_begin20         ; >> Call Site 4 <<
	.uleb128 Lfunc_end20-Ltmp1988           ;   Call between Ltmp1988 and Lfunc_end20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end20:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2301:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2301
Lttbase20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function tsp_schedule_drag_layout
_tsp_schedule_drag_layout:              ; @tsp_schedule_drag_layout
	.cfi_startproc
; %bb.0:
Lloh2402:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2403:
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
Lloh2404:
	adrp	x0, ___block_literal_global.911@PAGE
Lloh2405:
	add	x0, x0, ___block_literal_global.911@PAGEOFF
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
	tbz	x16, #62, Ltmp2302
	brk	#0xc471
Ltmp2302:
	b	_objc_release
	.loh AdrpAdd	Lloh2402, Lloh2403
	.loh AdrpAdd	Lloh2404, Lloh2405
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
Ltmp1990:
	mov	x0, x8
	bl	_tsp_end_session
Ltmp1991:
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB32_2:
Ltmp1992:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB32_6
; %bb.3:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2406:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2407:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2409:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1993:
	str	x19, [sp]
Lloh2410:
	adrp	x2, l__unnamed_cfstring_.902@PAGE
Lloh2411:
	add	x2, x2, l__unnamed_cfstring_.902@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1994:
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
	tbz	x16, #62, Ltmp2303
	brk	#0xc471
Ltmp2303:
	b	_objc_end_catch
LBB32_5:
Ltmp1995:
	mov	x19, x0
	bl	_objc_end_catch
LBB32_6:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2410, Lloh2411
	.loh AdrpLdr	Lloh2408, Lloh2409
	.loh AdrpAdrp	Lloh2406, Lloh2408
	.loh AdrpLdr	Lloh2406, Lloh2407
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
	.uleb128 Ltmp1990-Lfunc_begin21         ; >> Call Site 1 <<
	.uleb128 Ltmp1991-Ltmp1990              ;   Call between Ltmp1990 and Ltmp1991
	.uleb128 Ltmp1992-Lfunc_begin21         ;     jumps to Ltmp1992
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1991-Lfunc_begin21         ; >> Call Site 2 <<
	.uleb128 Ltmp1993-Ltmp1991              ;   Call between Ltmp1991 and Ltmp1993
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1993-Lfunc_begin21         ; >> Call Site 3 <<
	.uleb128 Ltmp1994-Ltmp1993              ;   Call between Ltmp1993 and Ltmp1994
	.uleb128 Ltmp1995-Lfunc_begin21         ;     jumps to Ltmp1995
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1994-Lfunc_begin21         ; >> Call Site 4 <<
	.uleb128 Lfunc_end21-Ltmp1994           ;   Call between Ltmp1994 and Lfunc_end21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end21:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2304:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2304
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
Lloh2412:
	adrp	x0, _gLock@PAGE
Lloh2413:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	cbz	w20, LBB33_4
; %bb.2:
Lloh2414:
	adrp	x8, _gShared@PAGE+208
Lloh2415:
	ldr	w8, [x8, _gShared@PAGEOFF+208]
	cmp	w8, w20
	b.eq	LBB33_4
; %bb.3:
Lloh2416:
	adrp	x0, _gLock@PAGE
Lloh2417:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB33_28
LBB33_4:
Lloh2418:
	adrp	x21, _gShared@PAGE
Lloh2419:
	add	x21, x21, _gShared@PAGEOFF
	ldp	w24, w28, [x21, #56]
	ldr	w27, [x21, #4]
	mov	x0, x21
	bl	_tsp_gate_force_end
	str	xzr, [x21, #56]
	ldr	w8, [x21, #208]
	add	w8, w8, #1
	str	w8, [x21, #208]
Lloh2420:
	adrp	x0, _gLock@PAGE
Lloh2421:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	bl	_tsp_fast_timer_stop
Lloh2422:
	adrp	x22, _gMachine@PAGE
Lloh2423:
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
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.916@PAGE
	cbnz	w0, LBB33_6
; %bb.5:
	ldrb	w9, [x8, _gPendingDown@PAGEOFF]
	cbz	w9, LBB33_9
LBB33_6:
Lloh2424:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh2425:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh2426:
	ldr	w9, [x9]
Lloh2427:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh2428:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh2429:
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
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
Lloh2430:
	adrp	x8, l__unnamed_cfstring_.919@PAGE
Lloh2431:
	add	x8, x8, l__unnamed_cfstring_.919@PAGEOFF
	csel	x0, x8, x19, eq
	bl	_tsp_release_pending
LBB33_9:
	mov	w8, #0                          ; =0x0
	cbnz	w28, LBB33_13
; %bb.10:
	cbnz	w21, LBB33_13
; %bb.11:
	cmp	w25, #4
	b.eq	LBB33_13
; %bb.12:
Lloh2432:
	adrp	x8, _gMachine@PAGE+120
Lloh2433:
	ldr	x8, [x8, _gMachine@PAGEOFF+120]
Lloh2434:
	adrp	x9, _gSessionStartDowns@PAGE
Lloh2435:
	ldr	x9, [x9, _gSessionStartDowns@PAGEOFF]
	cmp	x8, x9
	cset	w8, le
LBB33_13:
	cbz	w24, LBB33_19
; %bb.14:
Lloh2436:
	adrp	x8, _gDrags@PAGE
	ldr	x9, [x8, _gDrags@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDrags@PAGEOFF]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2437:
	adrp	x8, _gButtonNatX@PAGE
Lloh2438:
	ldr	d0, [x8, _gButtonNatX@PAGEOFF]
Lloh2439:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2440:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp1996:
	str	d0, [sp]
Lloh2441:
	adrp	x2, l__unnamed_cfstring_.756@PAGE
Lloh2442:
	add	x2, x2, l__unnamed_cfstring_.756@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1997:
; %bb.15:
Ltmp1998:
	mov	x22, x0
Lloh2443:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2444:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2445:
	adrp	x1, l__unnamed_cfstring_.198@PAGE
Lloh2446:
	add	x1, x1, l__unnamed_cfstring_.198@PAGEOFF
	mov	x2, x22
	bl	_prefs_set
Ltmp1999:
; %bb.16:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2447:
	adrp	x8, _gButtonNatY@PAGE
Lloh2448:
	ldr	d0, [x8, _gButtonNatY@PAGEOFF]
Ltmp2000:
	str	d0, [sp]
Lloh2449:
	adrp	x2, l__unnamed_cfstring_.756@PAGE
Lloh2450:
	add	x2, x2, l__unnamed_cfstring_.756@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2001:
; %bb.17:
Ltmp2002:
	mov	x21, x0
Lloh2451:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh2452:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
Lloh2453:
	adrp	x1, l__unnamed_cfstring_.201@PAGE
Lloh2454:
	add	x1, x1, l__unnamed_cfstring_.201@PAGEOFF
	mov	x2, x21
	bl	_prefs_set
Ltmp2003:
; %bb.18:
	mov	x0, x21
	bl	_objc_release
	adrp	x8, _gHasSavedPos@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gHasSavedPos@PAGEOFF]
	b	LBB33_22
LBB33_19:
	cmp	w20, #0
	eor	w8, w8, #0x1
	csinc	w8, w8, wzr, ne
	tbnz	w8, #0, LBB33_22
; %bb.20:
	cbnz	w27, LBB33_22
; %bb.21:
	adrp	x8, _gShortPresses@PAGE
	ldr	x9, [x8, _gShortPresses@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gShortPresses@PAGEOFF]
LBB33_22:
	ldr	x21, [x26, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #0
Lloh2455:
	adrp	x8, l__unnamed_cfstring_.919@PAGE
Lloh2456:
	add	x8, x8, l__unnamed_cfstring_.919@PAGEOFF
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
Lloh2457:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2458:
	adrp	x8, _gSimulatedUntil@PAGE
	str	xzr, [x8, _gSimulatedUntil@PAGEOFF]
Lloh2459:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2460:
	adrp	x8, _gSpamFault@PAGE
	strb	wzr, [x8, _gSpamFault@PAGEOFF]
	bl	_CACurrentMediaTime
	adrp	x8, _gLastStopAt@PAGE
	str	d0, [x8, _gLastStopAt@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh2461:
	adrp	x21, l__unnamed_cfstring_.139@PAGE
Lloh2462:
	add	x21, x21, l__unnamed_cfstring_.139@PAGEOFF
	cbz	x0, LBB33_24
; %bb.23:
Lloh2463:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh2464:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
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
Lloh2465:
	adrp	x9, l__unnamed_cfstring_.922@PAGE
Lloh2466:
	add	x9, x9, l__unnamed_cfstring_.922@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
	bl	_tsp_apply_button_style
	cmp	x19, #0
	csel	x8, x21, x19, eq
Lloh2467:
	adrp	x9, _gTaps@PAGE
Lloh2468:
	ldr	x9, [x9, _gTaps@PAGEOFF]
Lloh2469:
	adrp	x10, _gDowns@PAGE
Lloh2470:
	ldr	x10, [x10, _gDowns@PAGEOFF]
Lloh2471:
	adrp	x11, _gUps@PAGE
Lloh2472:
	ldr	x11, [x11, _gUps@PAGEOFF]
Lloh2473:
	adrp	x12, _gCancels@PAGE
Lloh2474:
	ldr	x12, [x12, _gCancels@PAGEOFF]
	stp	x23, x22, [sp, #48]
	stp	x11, x12, [sp, #32]
	stp	x9, x10, [sp, #16]
Lloh2475:
	adrp	x0, l__unnamed_cfstring_.925@PAGE
Lloh2476:
	add	x0, x0, l__unnamed_cfstring_.925@PAGEOFF
	stp	x20, x8, [sp]
	bl	_rl_log
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB33_28
; %bb.26:
Lloh2477:
	adrp	x8, _gIdleTimer@PAGE
Lloh2478:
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
	tbz	x16, #62, Ltmp2305
	brk	#0xc471
Ltmp2305:
	b	_objc_release
LBB33_29:
Ltmp2004:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB33_22
	.loh AdrpAdd	Lloh2412, Lloh2413
	.loh AdrpLdr	Lloh2414, Lloh2415
	.loh AdrpAdd	Lloh2416, Lloh2417
	.loh AdrpAdd	Lloh2422, Lloh2423
	.loh AdrpAdd	Lloh2420, Lloh2421
	.loh AdrpAdd	Lloh2418, Lloh2419
	.loh AdrpLdrGotLdr	Lloh2427, Lloh2428, Lloh2429
	.loh AdrpLdrGotLdr	Lloh2424, Lloh2425, Lloh2426
	.loh AdrpAdd	Lloh2430, Lloh2431
	.loh AdrpLdr	Lloh2434, Lloh2435
	.loh AdrpLdr	Lloh2432, Lloh2433
	.loh AdrpAdd	Lloh2441, Lloh2442
	.loh AdrpLdr	Lloh2439, Lloh2440
	.loh AdrpAdrp	Lloh2437, Lloh2439
	.loh AdrpLdr	Lloh2437, Lloh2438
	.loh AdrpAdrp	Lloh2436, Lloh2437
	.loh AdrpAdd	Lloh2445, Lloh2446
	.loh AdrpAdd	Lloh2443, Lloh2444
	.loh AdrpAdd	Lloh2449, Lloh2450
	.loh AdrpLdr	Lloh2447, Lloh2448
	.loh AdrpAdd	Lloh2453, Lloh2454
	.loh AdrpAdd	Lloh2451, Lloh2452
	.loh AdrpAdd	Lloh2461, Lloh2462
	.loh AdrpAdrp	Lloh2459, Lloh2460
	.loh AdrpAdrp	Lloh2458, Lloh2459
	.loh AdrpAdrp	Lloh2457, Lloh2458
	.loh AdrpAdd	Lloh2455, Lloh2456
	.loh AdrpLdr	Lloh2463, Lloh2464
	.loh AdrpAdd	Lloh2475, Lloh2476
	.loh AdrpLdr	Lloh2473, Lloh2474
	.loh AdrpLdr	Lloh2471, Lloh2472
	.loh AdrpLdr	Lloh2469, Lloh2470
	.loh AdrpLdr	Lloh2467, Lloh2468
	.loh AdrpAdd	Lloh2465, Lloh2466
	.loh AdrpLdr	Lloh2477, Lloh2478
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
	.uleb128 Ltmp1996-Lfunc_begin22         ;   Call between Lfunc_begin22 and Ltmp1996
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1996-Lfunc_begin22         ; >> Call Site 2 <<
	.uleb128 Ltmp1999-Ltmp1996              ;   Call between Ltmp1996 and Ltmp1999
	.uleb128 Ltmp2004-Lfunc_begin22         ;     jumps to Ltmp2004
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1999-Lfunc_begin22         ; >> Call Site 3 <<
	.uleb128 Ltmp2000-Ltmp1999              ;   Call between Ltmp1999 and Ltmp2000
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2000-Lfunc_begin22         ; >> Call Site 4 <<
	.uleb128 Ltmp2003-Ltmp2000              ;   Call between Ltmp2000 and Ltmp2003
	.uleb128 Ltmp2004-Lfunc_begin22         ;     jumps to Ltmp2004
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp2003-Lfunc_begin22         ; >> Call Site 5 <<
	.uleb128 Lfunc_end22-Ltmp2003           ;   Call between Ltmp2003 and Lfunc_end22
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end22:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2306:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2306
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
Lloh2479:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2480:
	add	x8, x8, _gDragLayoutPending@PAGEOFF
	swpal	wzr, w8, [x8]
	cbz	w8, LBB36_10
; %bb.1:
Lloh2481:
	adrp	x19, _gLock@PAGE
Lloh2482:
	add	x19, x19, _gLock@PAGEOFF
Lloh2483:
	adrp	x26, _gShared@PAGE+128
Lloh2484:
	add	x26, x26, _gShared@PAGEOFF+128
	adrp	x27, _gRotation@PAGE
	adrp	x28, _gNatW@PAGE
	adrp	x23, _gNatH@PAGE
	adrp	x24, _gButtonUy@PAGE
Lloh2485:
	adrp	x20, _gButtonNatX@PAGE
Lloh2486:
	add	x20, x20, _gButtonNatX@PAGEOFF
	adrp	x22, _gHasSavedPos@PAGE
	mov	w25, #1                         ; =0x1
Lloh2487:
	adrp	x21, _gButtonNatY@PAGE
Lloh2488:
	add	x21, x21, _gButtonNatY@PAGEOFF
LBB36_2:                                ; =>This Inner Loop Header: Depth=1
Lloh2489:
	adrp	x8, _gButtonWin@PAGE
Lloh2490:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
Lloh2491:
	adrp	x9, _gButtonView@PAGE
Lloh2492:
	ldr	x9, [x9, _gButtonView@PAGEOFF]
	adrp	x10, _gHaveGeometry@PAGE
	ldrb	w10, [x10, _gHaveGeometry@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	ccmp	w10, #0, #4, ne
	b.eq	LBB36_10
; %bb.3:                                ;   in Loop: Header=BB36_2 Depth=1
	stp	xzr, xzr, [sp, #32]
Ltmp2005:
	mov	x0, x19
	bl	_pthread_mutex_lock
Ltmp2006:
; %bb.4:                                ;   in Loop: Header=BB36_2 Depth=1
	ldp	d0, d1, [x26]
	stp	d1, d0, [sp, #32]
Ltmp2007:
	mov	x0, x19
	bl	_pthread_mutex_unlock
Ltmp2008:
; %bb.5:                                ;   in Loop: Header=BB36_2 Depth=1
	stp	xzr, xzr, [sp, #16]
	ldr	w0, [x27, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp2010:
	add	x1, sp, #24
	add	x2, sp, #16
	bl	_ti_logical_size
Ltmp2011:
; %bb.6:                                ;   in Loop: Header=BB36_2 Depth=1
	ldp	d1, d0, [sp, #32]
	ldp	d3, d2, [sp, #16]
Lloh2493:
	adrp	x8, _gCfg@PAGE
Lloh2494:
	ldr	d4, [x8, _gCfg@PAGEOFF]
Ltmp2012:
	add	x0, sp, #40
	add	x1, sp, #32
	bl	_tsp_clamp_button_center
Ltmp2013:
; %bb.7:                                ;   in Loop: Header=BB36_2 Depth=1
	ldp	d3, d2, [sp, #32]
	adrp	x8, _gButtonUx@PAGE
	str	d2, [x8, _gButtonUx@PAGEOFF]
	str	d3, [x24, _gButtonUy@PAGEOFF]
	ldr	w0, [x27, _gRotation@PAGEOFF]
	ldr	d0, [x28, _gNatW@PAGEOFF]
	ldr	d1, [x23, _gNatH@PAGEOFF]
Ltmp2014:
	mov	x1, x20
	mov	x2, x21
	bl	_ti_logical_to_natural
Ltmp2015:
; %bb.8:                                ;   in Loop: Header=BB36_2 Depth=1
	strb	w25, [x22, _gHasSavedPos@PAGEOFF]
Ltmp2016:
	bl	_tsp_layout_button
Ltmp2017:
; %bb.9:                                ;   in Loop: Header=BB36_2 Depth=1
Lloh2495:
	adrp	x8, _gDragLayoutPending@PAGE
Lloh2496:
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
Ltmp2009:
	b	LBB36_13
LBB36_12:
Ltmp2018:
LBB36_13:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB36_17
; %bb.14:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2497:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2498:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2499:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2500:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2019:
	str	x19, [sp]
Lloh2501:
	adrp	x2, l__unnamed_cfstring_.914@PAGE
Lloh2502:
	add	x2, x2, l__unnamed_cfstring_.914@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2020:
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
Ltmp2021:
	mov	x19, x0
	bl	_objc_end_catch
LBB36_17:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2479, Lloh2480
	.loh AdrpAdd	Lloh2487, Lloh2488
	.loh AdrpAdd	Lloh2485, Lloh2486
	.loh AdrpAdd	Lloh2483, Lloh2484
	.loh AdrpAdd	Lloh2481, Lloh2482
	.loh AdrpLdr	Lloh2491, Lloh2492
	.loh AdrpLdr	Lloh2489, Lloh2490
	.loh AdrpLdr	Lloh2493, Lloh2494
	.loh AdrpAdd	Lloh2495, Lloh2496
	.loh AdrpAdd	Lloh2501, Lloh2502
	.loh AdrpLdr	Lloh2499, Lloh2500
	.loh AdrpAdrp	Lloh2497, Lloh2499
	.loh AdrpLdr	Lloh2497, Lloh2498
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
	.uleb128 Ltmp2005-Lfunc_begin23         ; >> Call Site 1 <<
	.uleb128 Ltmp2008-Ltmp2005              ;   Call between Ltmp2005 and Ltmp2008
	.uleb128 Ltmp2009-Lfunc_begin23         ;     jumps to Ltmp2009
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2010-Lfunc_begin23         ; >> Call Site 2 <<
	.uleb128 Ltmp2017-Ltmp2010              ;   Call between Ltmp2010 and Ltmp2017
	.uleb128 Ltmp2018-Lfunc_begin23         ;     jumps to Ltmp2018
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2017-Lfunc_begin23         ; >> Call Site 3 <<
	.uleb128 Ltmp2019-Ltmp2017              ;   Call between Ltmp2017 and Ltmp2019
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2019-Lfunc_begin23         ; >> Call Site 4 <<
	.uleb128 Ltmp2020-Ltmp2019              ;   Call between Ltmp2019 and Ltmp2020
	.uleb128 Ltmp2021-Lfunc_begin23         ;     jumps to Ltmp2021
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2020-Lfunc_begin23         ; >> Call Site 5 <<
	.uleb128 Lfunc_end23-Ltmp2020           ;   Call between Ltmp2020 and Lfunc_end23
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
Ltmp2307:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2307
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
	tbz	x16, #62, Ltmp2308
	brk	#0xc471
Ltmp2308:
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
Lloh2503:
	adrp	x0, _gMachine@PAGE
Lloh2504:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_pending_down
	adrp	x8, _gPendingDown@PAGE
	ldrb	w27, [x8, _gPendingDown@PAGEOFF]
	tbnz	w27, #0, LBB38_2
; %bb.1:
	cbz	w0, LBB38_28
LBB38_2:
Lloh2505:
	adrp	x9, _gPendingUx@PAGE
Lloh2506:
	ldr	d8, [x9, _gPendingUx@PAGEOFF]
Lloh2507:
	adrp	x9, _gPendingUy@PAGE
Lloh2508:
	ldr	d9, [x9, _gPendingUy@PAGEOFF]
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
Ltmp2022:
Lloh2509:
	adrp	x0, l__unnamed_cfstring_.832@PAGE
Lloh2510:
	add	x0, x0, l__unnamed_cfstring_.832@PAGEOFF
Lloh2511:
	adrp	x2, l__unnamed_cfstring_.547@PAGE
Lloh2512:
	add	x2, x2, l__unnamed_cfstring_.547@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2023:
; %bb.3:
	mov	x20, x0
Lloh2513:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh2514:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp2024:
Lloh2515:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2516:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2025:
; %bb.4:
	mov	x21, x0
Lloh2517:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh2518:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp2026:
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2027:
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
Ltmp2028:
Lloh2519:
	adrp	x2, l__unnamed_cfstring_.615@PAGE
Lloh2520:
	add	x2, x2, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2029:
; %bb.8:
	mov	x22, x0
Lloh2521:
	adrp	x8, l__unnamed_cfstring_.928@PAGE
Lloh2522:
	add	x8, x8, l__unnamed_cfstring_.928@PAGEOFF
	cmp	x0, #0
	csel	x21, x8, x0, eq
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x22
	bl	_objc_release
Ltmp2031:
Lloh2523:
	adrp	x0, l__unnamed_cfstring_.931@PAGE
Lloh2524:
	add	x0, x0, l__unnamed_cfstring_.931@PAGEOFF
Lloh2525:
	adrp	x2, l__unnamed_cfstring_.547@PAGE
Lloh2526:
	add	x2, x2, l__unnamed_cfstring_.547@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2032:
; %bb.9:
Ltmp2033:
	mov	x22, x0
Lloh2527:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2528:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2034:
; %bb.10:
Ltmp2035:
	mov	x24, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2036:
; %bb.11:
	mov	x26, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w26, #0, LBB38_13
; %bb.12:
	mov	w23, #1                         ; =0x1
	b	LBB38_24
LBB38_13:
Ltmp2037:
Lloh2529:
	adrp	x2, l__unnamed_cfstring_.615@PAGE
Lloh2530:
	add	x2, x2, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2038:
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
Ltmp2040:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2041:
; %bb.15:
Ltmp2042:
	mov	x22, x0
Lloh2531:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh2532:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2043:
; %bb.16:
Ltmp2044:
	mov	x21, x0
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2045:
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
Ltmp2047:
Lloh2533:
	adrp	x2, l__unnamed_cfstring_.615@PAGE
Lloh2534:
	add	x2, x2, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2048:
; %bb.20:
	mov	x23, x0
Lloh2535:
	adrp	x8, l__unnamed_cfstring_.934@PAGE
Lloh2536:
	add	x8, x8, l__unnamed_cfstring_.934@PAGEOFF
	cmp	x0, #0
	csel	x21, x8, x0, eq
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x23
	bl	_objc_release
Lloh2537:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2538:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2539:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2540:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x23, x8, x19, eq
Lloh2541:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2542:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2049:
	stp	x24, x21, [sp, #8]
	str	x23, [sp]
Lloh2543:
	adrp	x2, l__unnamed_cfstring_.937@PAGE
Lloh2544:
	add	x2, x2, l__unnamed_cfstring_.937@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2050:
; %bb.21:
	adrp	x25, _gLastError@PAGE
	ldr	x8, [x25, _gLastError@PAGEOFF]
	str	x0, [x25, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x25, _gLastError@PAGEOFF]
Ltmp2051:
	stp	x23, x8, [sp]
Lloh2545:
	adrp	x0, l__unnamed_cfstring_.940@PAGE
Lloh2546:
	add	x0, x0, l__unnamed_cfstring_.940@PAGEOFF
	bl	_rl_log
Ltmp2052:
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
Lloh2547:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh2548:
	adrp	x8, _gCancels@PAGE
	ldr	x9, [x8, _gCancels@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gCancels@PAGEOFF]
Lloh2549:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2550:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	stp	d8, d9, [sp, #8]
	str	x8, [sp]
Lloh2551:
	adrp	x0, l__unnamed_cfstring_.949@PAGE
Lloh2552:
	add	x0, x0, l__unnamed_cfstring_.949@PAGEOFF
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
	tbz	x16, #62, Ltmp2309
	brk	#0xc471
Ltmp2309:
	b	_objc_release
LBB38_29:
Ltmp2053:
	b	LBB38_31
LBB38_30:
Ltmp2046:
LBB38_31:
	mov	x20, x0
	mov	x21, x24
	b	LBB38_34
LBB38_32:
Ltmp2039:
	mov	x20, x0
	b	LBB38_34
LBB38_33:
Ltmp2030:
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
Lloh2553:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh2554:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2555:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2556:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2557:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Lloh2558:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2559:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2054:
	stp	x8, x20, [sp]
Lloh2560:
	adrp	x2, l__unnamed_cfstring_.943@PAGE
Lloh2561:
	add	x2, x2, l__unnamed_cfstring_.943@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2055:
; %bb.36:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2056:
	str	x20, [sp]
Lloh2562:
	adrp	x0, l__unnamed_cfstring_.946@PAGE
Lloh2563:
	add	x0, x0, l__unnamed_cfstring_.946@PAGEOFF
	bl	_rl_log
Ltmp2057:
; %bb.37:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB38_27
LBB38_38:
Ltmp2058:
	mov	x20, x0
	bl	_objc_end_catch
LBB38_39:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2503, Lloh2504
	.loh AdrpAdd	Lloh2511, Lloh2512
	.loh AdrpAdd	Lloh2509, Lloh2510
	.loh AdrpLdr	Lloh2507, Lloh2508
	.loh AdrpAdrp	Lloh2505, Lloh2507
	.loh AdrpLdr	Lloh2505, Lloh2506
	.loh AdrpAdd	Lloh2515, Lloh2516
	.loh AdrpLdr	Lloh2513, Lloh2514
	.loh AdrpLdr	Lloh2517, Lloh2518
	.loh AdrpAdd	Lloh2519, Lloh2520
	.loh AdrpAdd	Lloh2525, Lloh2526
	.loh AdrpAdd	Lloh2523, Lloh2524
	.loh AdrpAdd	Lloh2521, Lloh2522
	.loh AdrpAdd	Lloh2527, Lloh2528
	.loh AdrpAdd	Lloh2529, Lloh2530
	.loh AdrpAdd	Lloh2531, Lloh2532
	.loh AdrpAdd	Lloh2533, Lloh2534
	.loh AdrpAdd	Lloh2543, Lloh2544
	.loh AdrpLdr	Lloh2541, Lloh2542
	.loh AdrpAdd	Lloh2539, Lloh2540
	.loh AdrpAdrp	Lloh2537, Lloh2539
	.loh AdrpLdr	Lloh2537, Lloh2538
	.loh AdrpAdd	Lloh2535, Lloh2536
	.loh AdrpAdd	Lloh2545, Lloh2546
	.loh AdrpAdd	Lloh2551, Lloh2552
	.loh AdrpAdd	Lloh2549, Lloh2550
	.loh AdrpAdrp	Lloh2548, Lloh2549
	.loh AdrpAdrp	Lloh2547, Lloh2548
	.loh AdrpAdd	Lloh2560, Lloh2561
	.loh AdrpLdr	Lloh2558, Lloh2559
	.loh AdrpAdd	Lloh2556, Lloh2557
	.loh AdrpAdrp	Lloh2554, Lloh2556
	.loh AdrpLdr	Lloh2554, Lloh2555
	.loh AdrpAdrp	Lloh2553, Lloh2554
	.loh AdrpAdd	Lloh2562, Lloh2563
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
	.uleb128 Ltmp2022-Lfunc_begin24         ;   Call between Lfunc_begin24 and Ltmp2022
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2022-Lfunc_begin24         ; >> Call Site 2 <<
	.uleb128 Ltmp2027-Ltmp2022              ;   Call between Ltmp2022 and Ltmp2027
	.uleb128 Ltmp2030-Lfunc_begin24         ;     jumps to Ltmp2030
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2027-Lfunc_begin24         ; >> Call Site 3 <<
	.uleb128 Ltmp2028-Ltmp2027              ;   Call between Ltmp2027 and Ltmp2028
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2028-Lfunc_begin24         ; >> Call Site 4 <<
	.uleb128 Ltmp2029-Ltmp2028              ;   Call between Ltmp2028 and Ltmp2029
	.uleb128 Ltmp2030-Lfunc_begin24         ;     jumps to Ltmp2030
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2029-Lfunc_begin24         ; >> Call Site 5 <<
	.uleb128 Ltmp2031-Ltmp2029              ;   Call between Ltmp2029 and Ltmp2031
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2031-Lfunc_begin24         ; >> Call Site 6 <<
	.uleb128 Ltmp2036-Ltmp2031              ;   Call between Ltmp2031 and Ltmp2036
	.uleb128 Ltmp2039-Lfunc_begin24         ;     jumps to Ltmp2039
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2036-Lfunc_begin24         ; >> Call Site 7 <<
	.uleb128 Ltmp2037-Ltmp2036              ;   Call between Ltmp2036 and Ltmp2037
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2037-Lfunc_begin24         ; >> Call Site 8 <<
	.uleb128 Ltmp2038-Ltmp2037              ;   Call between Ltmp2037 and Ltmp2038
	.uleb128 Ltmp2039-Lfunc_begin24         ;     jumps to Ltmp2039
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2038-Lfunc_begin24         ; >> Call Site 9 <<
	.uleb128 Ltmp2040-Ltmp2038              ;   Call between Ltmp2038 and Ltmp2040
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2040-Lfunc_begin24         ; >> Call Site 10 <<
	.uleb128 Ltmp2045-Ltmp2040              ;   Call between Ltmp2040 and Ltmp2045
	.uleb128 Ltmp2046-Lfunc_begin24         ;     jumps to Ltmp2046
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2045-Lfunc_begin24         ; >> Call Site 11 <<
	.uleb128 Ltmp2047-Ltmp2045              ;   Call between Ltmp2045 and Ltmp2047
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2047-Lfunc_begin24         ; >> Call Site 12 <<
	.uleb128 Ltmp2048-Ltmp2047              ;   Call between Ltmp2047 and Ltmp2048
	.uleb128 Ltmp2053-Lfunc_begin24         ;     jumps to Ltmp2053
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2048-Lfunc_begin24         ; >> Call Site 13 <<
	.uleb128 Ltmp2049-Ltmp2048              ;   Call between Ltmp2048 and Ltmp2049
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2049-Lfunc_begin24         ; >> Call Site 14 <<
	.uleb128 Ltmp2050-Ltmp2049              ;   Call between Ltmp2049 and Ltmp2050
	.uleb128 Ltmp2053-Lfunc_begin24         ;     jumps to Ltmp2053
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2050-Lfunc_begin24         ; >> Call Site 15 <<
	.uleb128 Ltmp2051-Ltmp2050              ;   Call between Ltmp2050 and Ltmp2051
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2051-Lfunc_begin24         ; >> Call Site 16 <<
	.uleb128 Ltmp2052-Ltmp2051              ;   Call between Ltmp2051 and Ltmp2052
	.uleb128 Ltmp2053-Lfunc_begin24         ;     jumps to Ltmp2053
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2052-Lfunc_begin24         ; >> Call Site 17 <<
	.uleb128 Ltmp2054-Ltmp2052              ;   Call between Ltmp2052 and Ltmp2054
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2054-Lfunc_begin24         ; >> Call Site 18 <<
	.uleb128 Ltmp2055-Ltmp2054              ;   Call between Ltmp2054 and Ltmp2055
	.uleb128 Ltmp2058-Lfunc_begin24         ;     jumps to Ltmp2058
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2055-Lfunc_begin24         ; >> Call Site 19 <<
	.uleb128 Ltmp2056-Ltmp2055              ;   Call between Ltmp2055 and Ltmp2056
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2056-Lfunc_begin24         ; >> Call Site 20 <<
	.uleb128 Ltmp2057-Ltmp2056              ;   Call between Ltmp2056 and Ltmp2057
	.uleb128 Ltmp2058-Lfunc_begin24         ;     jumps to Ltmp2058
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2057-Lfunc_begin24         ; >> Call Site 21 <<
	.uleb128 Lfunc_end24-Ltmp2057           ;   Call between Ltmp2057 and Lfunc_end24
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
Ltmp2310:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2310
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
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x1
	mov	x20, x0
	mov	x0, x1
	bl	_objc_retain
Lloh2564:
	adrp	x0, _gLock@PAGE
Lloh2565:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
	cbz	w20, LBB39_7
; %bb.1:
	adrp	x8, _gShared@PAGE+8
	mov	w20, #1                         ; =0x1
	str	w20, [x8, _gShared@PAGEOFF+8]
Lloh2566:
	adrp	x0, _gLock@PAGE
Lloh2567:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh2568:
	adrp	x8, _gPassThrough@PAGE
Lloh2569:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	w20, [x8]
	mov	w0, #1                          ; =0x1
	bl	_tsp_remote_set_passthrough
	cbnz	w0, LBB39_6
; %bb.2:
	adrp	x8, _gSimulated@PAGE
	ldrb	w8, [x8, _gSimulated@PAGEOFF]
	tbz	w8, #0, LBB39_6
; %bb.3:
Lloh2570:
	adrp	x8, _gButtonWin@PAGE
Lloh2571:
	ldr	x0, [x8, _gButtonWin@PAGEOFF]
	cbz	x0, LBB39_6
; %bb.4:
Lloh2572:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.951@PAGE
Lloh2573:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.951@PAGEOFF]
Ltmp2064:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp2065:
; %bb.5:
Lloh2574:
	adrp	x8, _gSimHiddenFallback@PAGE
	strb	w20, [x8, _gSimHiddenFallback@PAGEOFF]
Lloh2575:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
Lloh2576:
	adrp	x8, _gRemotePassThroughError@PAGE
Lloh2577:
	ldr	x8, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2578:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh2579:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Ltmp2066:
	str	x8, [sp]
Lloh2580:
	adrp	x0, l__unnamed_cfstring_.954@PAGE
Lloh2581:
	add	x0, x0, l__unnamed_cfstring_.954@PAGEOFF
	bl	_rl_log
Ltmp2067:
LBB39_6:
Lloh2582:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2583:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	adrp	x9, _gRemotePassThroughOn@PAGE
	ldrb	w9, [x9, _gRemotePassThroughOn@PAGEOFF]
	adrp	x10, _gRemotePassThroughVerified@PAGE
	ldrb	w10, [x10, _gRemotePassThroughVerified@PAGEOFF]
	adrp	x11, _gSimHiddenFallback@PAGE
	ldrb	w11, [x11, _gSimHiddenFallback@PAGEOFF]
	stp	x10, x11, [sp, #16]
	stp	x8, x9, [sp]
Lloh2584:
	adrp	x0, l__unnamed_cfstring_.957@PAGE
Lloh2585:
	add	x0, x0, l__unnamed_cfstring_.957@PAGEOFF
	b	LBB39_19
LBB39_7:
Lloh2586:
	adrp	x8, _gShared@PAGE
Lloh2587:
	add	x8, x8, _gShared@PAGEOFF
	ldp	w9, w8, [x8]
	orr	w8, w9, w8
	cbnz	w8, LBB39_9
; %bb.8:
	adrp	x8, _gShared@PAGE+8
	str	wzr, [x8, _gShared@PAGEOFF+8]
LBB39_9:
Lloh2588:
	adrp	x0, _gLock@PAGE
Lloh2589:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh2590:
	adrp	x8, _gPassThrough@PAGE
Lloh2591:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
	adrp	x8, _gRemoteHitSaved@PAGE
	ldrb	w8, [x8, _gRemoteHitSaved@PAGEOFF]
	tbnz	w8, #0, LBB39_11
; %bb.10:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	cbz	w8, LBB39_12
LBB39_11:
	mov	w0, #0                          ; =0x0
	bl	_tsp_remote_set_passthrough
LBB39_12:
	adrp	x20, _gSimHiddenFallback@PAGE
	ldrb	w8, [x20, _gSimHiddenFallback@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB39_18
; %bb.13:
Lloh2592:
	adrp	x8, _gButtonWin@PAGE
Lloh2593:
	ldr	x0, [x8, _gButtonWin@PAGEOFF]
	cbz	x0, LBB39_17
; %bb.14:
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	tbz	w8, #0, LBB39_17
; %bb.15:
Lloh2594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.951@PAGE
Lloh2595:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.951@PAGEOFF]
Ltmp2059:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp2060:
; %bb.16:
	adrp	x8, _gButtonShown@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gButtonShown@PAGEOFF]
Ltmp2061:
	bl	_tsp_apply_button_style
Ltmp2062:
LBB39_17:
	strb	wzr, [x20, _gSimHiddenFallback@PAGEOFF]
LBB39_18:
Lloh2596:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh2597:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh2598:
	adrp	x0, l__unnamed_cfstring_.960@PAGE
Lloh2599:
	add	x0, x0, l__unnamed_cfstring_.960@PAGEOFF
LBB39_19:
	bl	_rl_log
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2311
	brk	#0xc471
Ltmp2311:
	b	_objc_release
LBB39_20:
Ltmp2063:
	cmp	w1, #1
	b.ne	LBB39_24
; %bb.21:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB39_17
LBB39_22:
Ltmp2068:
	cmp	w1, #1
	b.ne	LBB39_24
; %bb.23:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB39_6
LBB39_24:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2564, Lloh2565
	.loh AdrpAdd	Lloh2568, Lloh2569
	.loh AdrpAdd	Lloh2566, Lloh2567
	.loh AdrpLdr	Lloh2570, Lloh2571
	.loh AdrpLdr	Lloh2572, Lloh2573
	.loh AdrpAdd	Lloh2580, Lloh2581
	.loh AdrpAdd	Lloh2578, Lloh2579
	.loh AdrpLdr	Lloh2576, Lloh2577
	.loh AdrpAdrp	Lloh2575, Lloh2576
	.loh AdrpAdrp	Lloh2574, Lloh2575
	.loh AdrpAdd	Lloh2584, Lloh2585
	.loh AdrpAdd	Lloh2582, Lloh2583
	.loh AdrpAdd	Lloh2586, Lloh2587
	.loh AdrpAdd	Lloh2590, Lloh2591
	.loh AdrpAdd	Lloh2588, Lloh2589
	.loh AdrpLdr	Lloh2592, Lloh2593
	.loh AdrpLdr	Lloh2594, Lloh2595
	.loh AdrpAdd	Lloh2598, Lloh2599
	.loh AdrpAdd	Lloh2596, Lloh2597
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
	.uleb128 Ltmp2064-Lfunc_begin25         ;   Call between Lfunc_begin25 and Ltmp2064
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2064-Lfunc_begin25         ; >> Call Site 2 <<
	.uleb128 Ltmp2067-Ltmp2064              ;   Call between Ltmp2064 and Ltmp2067
	.uleb128 Ltmp2068-Lfunc_begin25         ;     jumps to Ltmp2068
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2067-Lfunc_begin25         ; >> Call Site 3 <<
	.uleb128 Ltmp2059-Ltmp2067              ;   Call between Ltmp2067 and Ltmp2059
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2059-Lfunc_begin25         ; >> Call Site 4 <<
	.uleb128 Ltmp2062-Ltmp2059              ;   Call between Ltmp2059 and Ltmp2062
	.uleb128 Ltmp2063-Lfunc_begin25         ;     jumps to Ltmp2063
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp2062-Lfunc_begin25         ; >> Call Site 5 <<
	.uleb128 Lfunc_end25-Ltmp2062           ;   Call between Ltmp2062 and Lfunc_end25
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
Ltmp2312:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2312
Lttbase25:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_apply_button_style
lCPI40_0:
	.quad	0x3fc3333333333333              ; double 0.14999999999999999
lCPI40_1:
	.quad	0x3fe28f5c28f5c28f              ; double 0.57999999999999996
lCPI40_2:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI40_3:
	.quad	0x3fdccccccccccccd              ; double 0.45000000000000001
lCPI40_4:
	.quad	0x3fe8f5c28f5c28f6              ; double 0.78000000000000003
lCPI40_5:
	.quad	0x3fc70a3d70a3d70a              ; double 0.17999999999999999
lCPI40_6:
	.quad	0x3fc47ae147ae147b              ; double 0.16
lCPI40_7:
	.quad	0x3fcc28f5c28f5c29              ; double 0.22
lCPI40_8:
	.quad	0x3fe0a3d70a3d70a4              ; double 0.52000000000000002
lCPI40_9:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI40_10:
	.quad	0x3fe3d70a3d70a3d7              ; double 0.62
lCPI40_11:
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
	b.ne	LBB40_2
; %bb.1:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #112            ; 16-byte Folded Reload
	retab
LBB40_2:
Lloh2600:
	adrp	x19, _gLock@PAGE
Lloh2601:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2602:
	adrp	x8, _gShared@PAGE
Lloh2603:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w20, [x8]
	ldp	w24, w23, [x8, #56]
	mov	x0, x19
	bl	_pthread_mutex_unlock
Lloh2604:
	adrp	x8, _gCfg@PAGE+8
Lloh2605:
	ldr	d0, [x8, _gCfg@PAGEOFF+8]
	fmov	x8, d0
	and	x8, x8, #0x7fffffffffffffff
	fmov	d11, #1.00000000
	fcmp	d0, d11
	fcsel	d1, d11, d0, gt
	mov	x9, #9218868437227405311        ; =0x7fefffffffffffff
	cmp	x8, x9
Lloh2606:
	adrp	x8, lCPI40_0@PAGE
Lloh2607:
	ldr	d13, [x8, lCPI40_0@PAGEOFF]
	fccmp	d0, d13, #8, le
	fcsel	d12, d13, d1, mi
Lloh2608:
	adrp	x8, _gSpamFault@PAGE
	ldrb	w8, [x8, _gSpamFault@PAGEOFF]
	tbz	w8, #0, LBB40_4
; %bb.3:
Lloh2609:
	adrp	x19, l__unnamed_cfstring_.1030@PAGE
Lloh2610:
	add	x19, x19, l__unnamed_cfstring_.1030@PAGEOFF
Lloh2611:
	adrp	x8, lCPI40_1@PAGE
Lloh2612:
	ldr	d8, [x8, lCPI40_1@PAGEOFF]
Lloh2613:
	adrp	x8, lCPI40_2@PAGE
Lloh2614:
	ldr	d9, [x8, lCPI40_2@PAGEOFF]
	mov.16b	v10, v9
	b	LBB40_10
LBB40_4:
	cbz	w24, LBB40_6
; %bb.5:
Lloh2615:
	adrp	x19, l__unnamed_cfstring_.1033@PAGE
Lloh2616:
	add	x19, x19, l__unnamed_cfstring_.1033@PAGEOFF
Lloh2617:
	adrp	x8, lCPI40_3@PAGE
Lloh2618:
	ldr	d8, [x8, lCPI40_3@PAGEOFF]
Lloh2619:
	adrp	x8, lCPI40_4@PAGE
Lloh2620:
	ldr	d10, [x8, lCPI40_4@PAGEOFF]
Lloh2621:
	adrp	x8, lCPI40_5@PAGE
Lloh2622:
	ldr	d9, [x8, lCPI40_5@PAGEOFF]
	b	LBB40_10
LBB40_6:
	fmov	d9, #1.00000000
Lloh2623:
	adrp	x8, lCPI40_6@PAGE
Lloh2624:
	ldr	d8, [x8, lCPI40_6@PAGEOFF]
Lloh2625:
	adrp	x8, lCPI40_7@PAGE
Lloh2626:
	ldr	d10, [x8, lCPI40_7@PAGEOFF]
	cbnz	w23, LBB40_9
; %bb.7:
Ltmp2069:
Lloh2627:
	adrp	x0, _gMachine@PAGE
Lloh2628:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
Ltmp2070:
; %bb.8:
	cbz	w0, LBB40_16
LBB40_9:
Lloh2629:
	adrp	x19, l__unnamed_cfstring_.1036@PAGE
Lloh2630:
	add	x19, x19, l__unnamed_cfstring_.1036@PAGEOFF
LBB40_10:
	fadd	d0, d12, d13
	fminnm	d0, d0, d11
	cmp	w20, #0
	fcsel	d3, d12, d0, eq
Lloh2631:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGE
Lloh2632:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1040@PAGEOFF]
Lloh2633:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1042@PAGE
Lloh2634:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1042@PAGEOFF]
Ltmp2071:
	mov.16b	v0, v9
	mov.16b	v1, v10
	mov.16b	v2, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2072:
; %bb.11:
	mov	x20, x0
	ldr	x0, [x22, _gButtonView@PAGEOFF]
Lloh2635:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1044@PAGE
Lloh2636:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1044@PAGEOFF]
Ltmp2073:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp2074:
; %bb.12:
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Lloh2637:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1046@PAGE
Lloh2638:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1046@PAGEOFF]
Ltmp2075:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp2076:
; %bb.13:
Lloh2639:
	adrp	x8, _gCfg@PAGE
Lloh2640:
	ldr	d0, [x8, _gCfg@PAGEOFF]
Lloh2641:
	adrp	x8, lCPI40_11@PAGE
Lloh2642:
	ldr	d1, [x8, lCPI40_11@PAGEOFF]
	fmul	d0, d0, d1
	fmov	d1, #26.00000000
	fminnm	d0, d0, d1
	fmov	d1, #11.00000000
	fmaxnm	d0, d0, d1
Lloh2643:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1047@PAGE
Lloh2644:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1047@PAGEOFF]
Lloh2645:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1049@PAGE
Lloh2646:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1049@PAGEOFF]
Ltmp2078:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2079:
; %bb.14:
	mov	x19, x0
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
Lloh2647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1051@PAGE
Lloh2648:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1051@PAGEOFF]
Ltmp2080:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp2081:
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
	tbz	x16, #62, Ltmp2313
	brk	#0xc471
Ltmp2313:
	b	_objc_release
LBB40_16:
	adrp	x8, lCPI40_9@PAGE
	cbz	w20, LBB40_18
; %bb.17:
Lloh2649:
	adrp	x19, l__unnamed_cfstring_.1039@PAGE
Lloh2650:
	add	x19, x19, l__unnamed_cfstring_.1039@PAGEOFF
	ldr	d8, [x8, lCPI40_9@PAGEOFF]
Lloh2651:
	adrp	x8, lCPI40_10@PAGE
Lloh2652:
	ldr	d10, [x8, lCPI40_10@PAGEOFF]
	b	LBB40_10
LBB40_18:
	fmov	d8, #1.00000000
Lloh2653:
	adrp	x19, l__unnamed_cfstring_.1027@PAGE
Lloh2654:
	add	x19, x19, l__unnamed_cfstring_.1027@PAGEOFF
Lloh2655:
	adrp	x9, lCPI40_8@PAGE
Lloh2656:
	ldr	d10, [x9, lCPI40_8@PAGEOFF]
	ldr	d9, [x8, lCPI40_9@PAGEOFF]
	b	LBB40_10
LBB40_19:
Ltmp2082:
	cmp	w1, #1
	b.ne	LBB40_21
	b	LBB40_22
LBB40_20:
Ltmp2077:
LBB40_21:
	cmp	w1, #1
	b.ne	LBB40_23
LBB40_22:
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
	tbz	x16, #62, Ltmp2314
	brk	#0xc471
Ltmp2314:
	b	_objc_end_catch
LBB40_23:
	bl	__Unwind_Resume
	.loh AdrpAdrp	Lloh2606, Lloh2608
	.loh AdrpLdr	Lloh2606, Lloh2607
	.loh AdrpLdr	Lloh2604, Lloh2605
	.loh AdrpAdd	Lloh2602, Lloh2603
	.loh AdrpAdd	Lloh2600, Lloh2601
	.loh AdrpLdr	Lloh2613, Lloh2614
	.loh AdrpAdrp	Lloh2611, Lloh2613
	.loh AdrpLdr	Lloh2611, Lloh2612
	.loh AdrpAdd	Lloh2609, Lloh2610
	.loh AdrpLdr	Lloh2621, Lloh2622
	.loh AdrpAdrp	Lloh2619, Lloh2621
	.loh AdrpLdr	Lloh2619, Lloh2620
	.loh AdrpAdrp	Lloh2617, Lloh2619
	.loh AdrpLdr	Lloh2617, Lloh2618
	.loh AdrpAdd	Lloh2615, Lloh2616
	.loh AdrpLdr	Lloh2625, Lloh2626
	.loh AdrpAdrp	Lloh2623, Lloh2625
	.loh AdrpLdr	Lloh2623, Lloh2624
	.loh AdrpAdd	Lloh2627, Lloh2628
	.loh AdrpAdd	Lloh2629, Lloh2630
	.loh AdrpLdr	Lloh2633, Lloh2634
	.loh AdrpAdrp	Lloh2631, Lloh2633
	.loh AdrpLdr	Lloh2631, Lloh2632
	.loh AdrpLdr	Lloh2635, Lloh2636
	.loh AdrpLdr	Lloh2637, Lloh2638
	.loh AdrpLdr	Lloh2645, Lloh2646
	.loh AdrpAdrp	Lloh2643, Lloh2645
	.loh AdrpLdr	Lloh2643, Lloh2644
	.loh AdrpAdrp	Lloh2641, Lloh2643
	.loh AdrpLdr	Lloh2641, Lloh2642
	.loh AdrpAdrp	Lloh2639, Lloh2641
	.loh AdrpLdr	Lloh2639, Lloh2640
	.loh AdrpLdr	Lloh2647, Lloh2648
	.loh AdrpLdr	Lloh2651, Lloh2652
	.loh AdrpAdd	Lloh2649, Lloh2650
	.loh AdrpLdr	Lloh2655, Lloh2656
	.loh AdrpAdd	Lloh2653, Lloh2654
Lfunc_end26:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table40:
Lexception26:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase26-Lttbaseref26
Lttbaseref26:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end26-Lcst_begin26
Lcst_begin26:
	.uleb128 Lfunc_begin26-Lfunc_begin26    ; >> Call Site 1 <<
	.uleb128 Ltmp2069-Lfunc_begin26         ;   Call between Lfunc_begin26 and Ltmp2069
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2069-Lfunc_begin26         ; >> Call Site 2 <<
	.uleb128 Ltmp2074-Ltmp2069              ;   Call between Ltmp2069 and Ltmp2074
	.uleb128 Ltmp2077-Lfunc_begin26         ;     jumps to Ltmp2077
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2074-Lfunc_begin26         ; >> Call Site 3 <<
	.uleb128 Ltmp2075-Ltmp2074              ;   Call between Ltmp2074 and Ltmp2075
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2075-Lfunc_begin26         ; >> Call Site 4 <<
	.uleb128 Ltmp2076-Ltmp2075              ;   Call between Ltmp2075 and Ltmp2076
	.uleb128 Ltmp2077-Lfunc_begin26         ;     jumps to Ltmp2077
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2078-Lfunc_begin26         ; >> Call Site 5 <<
	.uleb128 Ltmp2081-Ltmp2078              ;   Call between Ltmp2078 and Ltmp2081
	.uleb128 Ltmp2082-Lfunc_begin26         ;     jumps to Ltmp2082
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2081-Lfunc_begin26         ; >> Call Site 6 <<
	.uleb128 Lfunc_end26-Ltmp2081           ;   Call between Ltmp2081 and Lfunc_end26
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
Ltmp2315:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2315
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
Lloh2657:
	adrp	x10, _g_rl_ready@GOTPAGE
Lloh2658:
	ldr	x10, [x10, _g_rl_ready@GOTPAGEOFF]
Lloh2659:
	adrp	x11, _g_inj_ready@GOTPAGE
Lloh2660:
	ldr	x11, [x11, _g_inj_ready@GOTPAGEOFF]
Lloh2661:
	ldr	w10, [x10]
Lloh2662:
	ldr	w11, [x11]
	cmp	x8, #0
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	ccmp	w11, #0, #4, ne
	b.ne	LBB41_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB41_2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2663:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh2664:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x19, LBB41_4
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
Lloh2665:
	adrp	x0, ___block_literal_global.1056@PAGE
Lloh2666:
	add	x0, x0, ___block_literal_global.1056@PAGEOFF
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
	b	LBB41_5
LBB41_4:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
Lloh2667:
	adrp	x9, l__unnamed_cfstring_.1054@PAGE
Lloh2668:
	add	x9, x9, l__unnamed_cfstring_.1054@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
LBB41_5:
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2316
	brk	#0xc471
Ltmp2316:
	b	_objc_release
	.loh AdrpLdrGotLdr	Lloh2659, Lloh2660, Lloh2662
	.loh AdrpLdrGotLdr	Lloh2657, Lloh2658, Lloh2661
	.loh AdrpLdrGot	Lloh2663, Lloh2664
	.loh AdrpAdd	Lloh2665, Lloh2666
	.loh AdrpAdd	Lloh2667, Lloh2668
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
	tbz	w0, #0, LBB42_17
; %bb.1:
	tbnz	w8, #0, LBB42_3
; %bb.2:
	bl	_tsp_remote_capture
	tbz	w0, #0, LBB42_29
LBB42_3:
	bl	_tsp_remote_is_usable
	tbz	w0, #0, LBB42_28
; %bb.4:
Ltmp2106:
Lloh2669:
	adrp	x0, l_.str.961@PAGE
Lloh2670:
	add	x0, x0, l_.str.961@PAGEOFF
	bl	_rl_sel
Ltmp2107:
; %bb.5:
Ltmp2109:
	mov	x20, x0
Lloh2671:
	adrp	x0, l_.str.962@PAGE
Lloh2672:
	add	x0, x0, l_.str.962@PAGEOFF
	bl	_rl_sel
Ltmp2110:
; %bb.6:
Ltmp2112:
	mov	x19, x0
Lloh2673:
	adrp	x0, l_.str.963@PAGE
Lloh2674:
	add	x0, x0, l_.str.963@PAGEOFF
	bl	_rl_cstr
Ltmp2113:
; %bb.7:
Ltmp2115:
	mov	x22, x0
Lloh2675:
	adrp	x0, l_.str.964@PAGE
Lloh2676:
	add	x0, x0, l_.str.964@PAGEOFF
	bl	_rl_cstr
Ltmp2116:
; %bb.8:
	mov	x21, x0
	adrp	x25, _gRemoteWinClass@PAGE
	ldr	x8, [x25, _gRemoteWinClass@PAGEOFF]
	adrp	x24, _gRemoteZeroImp@PAGE
	cbz	x8, LBB42_32
; %bb.9:
	ldr	x9, [x24, _gRemoteZeroImp@PAGEOFF]
Ltmp2118:
	stp	x9, x22, [sp, #16]
	stp	x8, x20, [sp]
Lloh2677:
	adrp	x0, l_.str.965@PAGE
Lloh2678:
	add	x0, x0, l_.str.965@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2119:
; %bb.10:
	mov	x23, x0
	ldr	x8, [x25, _gRemoteWinClass@PAGEOFF]
	ldr	x9, [x24, _gRemoteZeroImp@PAGEOFF]
Ltmp2121:
	stp	x9, x21, [sp, #16]
	stp	x8, x19, [sp]
Lloh2679:
	adrp	x0, l_.str.965@PAGE
Lloh2680:
	add	x0, x0, l_.str.965@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2122:
; %bb.11:
	adrp	x8, _gRemoteWinHitOrig@PAGE
	ldr	x9, [x8, _gRemoteWinHitOrig@PAGEOFF]
	cbnz	x9, LBB42_13
; %bb.12:
	str	x23, [x8, _gRemoteWinHitOrig@PAGEOFF]
LBB42_13:
	adrp	x8, _gRemoteWinInsideOrig@PAGE
	ldr	x9, [x8, _gRemoteWinInsideOrig@PAGEOFF]
	cbnz	x9, LBB42_15
; %bb.14:
	str	x0, [x8, _gRemoteWinInsideOrig@PAGEOFF]
LBB42_15:
	cmp	x23, #0
	ccmp	x0, #0, #4, ne
	cset	w23, ne
Lloh2681:
	adrp	x8, _gRemoteViewClass@PAGE
Lloh2682:
	ldr	x8, [x8, _gRemoteViewClass@PAGEOFF]
	cbnz	x8, LBB42_33
; %bb.16:
Lloh2683:
	adrp	x8, _gRemotePassThroughOn@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2684:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	cbz	w23, LBB42_40
	b	LBB42_57
LBB42_17:
	adrp	x24, _gRemotePassThroughOn@PAGE
	ldrb	w9, [x24, _gRemotePassThroughOn@PAGEOFF]
	and	w8, w8, w9
	tbz	w8, #0, LBB42_27
; %bb.18:
	bl	_tsp_remote_is_usable
	tbz	w0, #0, LBB42_30
; %bb.19:
Ltmp2083:
Lloh2685:
	adrp	x0, l_.str.961@PAGE
Lloh2686:
	add	x0, x0, l_.str.961@PAGEOFF
	bl	_rl_sel
Ltmp2084:
; %bb.20:
Ltmp2086:
	mov	x21, x0
Lloh2687:
	adrp	x0, l_.str.962@PAGE
Lloh2688:
	add	x0, x0, l_.str.962@PAGEOFF
	bl	_rl_sel
Ltmp2087:
; %bb.21:
Ltmp2089:
	mov	x20, x0
Lloh2689:
	adrp	x0, l_.str.963@PAGE
Lloh2690:
	add	x0, x0, l_.str.963@PAGEOFF
	bl	_rl_cstr
Ltmp2090:
; %bb.22:
Ltmp2092:
	mov	x23, x0
Lloh2691:
	adrp	x0, l_.str.964@PAGE
Lloh2692:
	add	x0, x0, l_.str.964@PAGEOFF
	bl	_rl_cstr
Ltmp2093:
; %bb.23:
	mov	x22, x0
	adrp	x25, _gRemoteWinClass@PAGE
	ldr	x8, [x25, _gRemoteWinClass@PAGEOFF]
	cbz	x8, LBB42_43
; %bb.24:
Lloh2693:
	adrp	x9, _gRemoteWinHitOrig@PAGE
Lloh2694:
	ldr	x9, [x9, _gRemoteWinHitOrig@PAGEOFF]
	cbz	x9, LBB42_44
; %bb.25:
Ltmp2094:
	stp	x9, x23, [sp, #16]
	stp	x8, x21, [sp]
Lloh2695:
	adrp	x0, l_.str.965@PAGE
Lloh2696:
	add	x0, x0, l_.str.965@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2095:
; %bb.26:
	cmp	x0, #0
	cset	w19, ne
	b	LBB42_45
LBB42_27:
	strb	wzr, [x24, _gRemotePassThroughOn@PAGEOFF]
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	mov	w19, #1                         ; =0x1
	b	LBB42_72
LBB42_28:
Lloh2697:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	wzr, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2698:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
Lloh2699:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x0, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2700:
	adrp	x9, l__unnamed_cfstring_.974@PAGE
Lloh2701:
	add	x9, x9, l__unnamed_cfstring_.974@PAGEOFF
	str	x9, [x8, _gRemotePassThroughError@PAGEOFF]
	bl	_objc_release
	mov	w19, #0                         ; =0x0
	b	LBB42_72
LBB42_29:
	mov	w19, #0                         ; =0x0
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	wzr, [x8, _gRemotePassThroughOn@PAGEOFF]
	b	LBB42_31
LBB42_30:
	mov	w19, #0                         ; =0x0
	strb	wzr, [x24, _gRemotePassThroughOn@PAGEOFF]
LBB42_31:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	b	LBB42_72
LBB42_32:
Lloh2702:
	adrp	x8, _gRemoteViewClass@PAGE
Lloh2703:
	ldr	x8, [x8, _gRemoteViewClass@PAGEOFF]
	mov	w23, #1                         ; =0x1
	cbz	x8, LBB42_56
LBB42_33:
	ldr	x9, [x24, _gRemoteZeroImp@PAGEOFF]
Ltmp2124:
	stp	x9, x22, [sp, #16]
	stp	x8, x20, [sp]
Lloh2704:
	adrp	x0, l_.str.965@PAGE
Lloh2705:
	add	x0, x0, l_.str.965@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2125:
; %bb.34:
	mov	x20, x0
Lloh2706:
	adrp	x8, _gRemoteViewClass@PAGE
Lloh2707:
	ldr	x8, [x8, _gRemoteViewClass@PAGEOFF]
	ldr	x9, [x24, _gRemoteZeroImp@PAGEOFF]
Ltmp2127:
	stp	x9, x21, [sp, #16]
	stp	x8, x19, [sp]
Lloh2708:
	adrp	x0, l_.str.965@PAGE
Lloh2709:
	add	x0, x0, l_.str.965@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2128:
; %bb.35:
	adrp	x8, _gRemoteViewHitOrig@PAGE
	ldr	x9, [x8, _gRemoteViewHitOrig@PAGEOFF]
	cbnz	x9, LBB42_37
; %bb.36:
	str	x20, [x8, _gRemoteViewHitOrig@PAGEOFF]
LBB42_37:
	adrp	x8, _gRemoteViewInsideOrig@PAGE
	ldr	x9, [x8, _gRemoteViewInsideOrig@PAGEOFF]
	cbnz	x9, LBB42_39
; %bb.38:
	str	x0, [x8, _gRemoteViewInsideOrig@PAGEOFF]
LBB42_39:
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	cset	w8, ne
	and	w8, w8, w23
Lloh2710:
	adrp	x9, _gRemotePassThroughOn@PAGE
	mov	w10, #1                         ; =0x1
	strb	w10, [x9, _gRemotePassThroughOn@PAGEOFF]
Lloh2711:
	adrp	x9, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x9, _gRemotePassThroughVerified@PAGEOFF]
	tbnz	w8, #0, LBB42_57
LBB42_40:
	adrp	x19, _gRemotePassThroughError@PAGE
	ldr	x0, [x19, _gRemotePassThroughError@PAGEOFF]
Lloh2712:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh2713:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
	bl	_objc_msgSend
	cbnz	x0, LBB42_42
; %bb.41:
	ldr	x0, [x19, _gRemotePassThroughError@PAGEOFF]
Lloh2714:
	adrp	x8, l__unnamed_cfstring_.983@PAGE
Lloh2715:
	add	x8, x8, l__unnamed_cfstring_.983@PAGEOFF
	str	x8, [x19, _gRemotePassThroughError@PAGEOFF]
	bl	_objc_release
LBB42_42:
	mov	w8, #0                          ; =0x0
	b	LBB42_71
LBB42_43:
	mov	w19, #1                         ; =0x1
	b	LBB42_48
LBB42_44:
	mov	w19, #1                         ; =0x1
LBB42_45:
Lloh2716:
	adrp	x8, _gRemoteWinInsideOrig@PAGE
Lloh2717:
	ldr	x8, [x8, _gRemoteWinInsideOrig@PAGEOFF]
	cbz	x8, LBB42_48
; %bb.46:
	ldr	x9, [x25, _gRemoteWinClass@PAGEOFF]
Ltmp2096:
	stp	x8, x22, [sp, #16]
	stp	x9, x20, [sp]
Lloh2718:
	adrp	x0, l_.str.965@PAGE
Lloh2719:
	add	x0, x0, l_.str.965@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2097:
; %bb.47:
	cmp	x0, #0
	cset	w8, ne
	and	w19, w8, w19
LBB42_48:
	adrp	x25, _gRemoteViewClass@PAGE
	ldr	x8, [x25, _gRemoteViewClass@PAGEOFF]
	cbz	x8, LBB42_55
; %bb.49:
Lloh2720:
	adrp	x9, _gRemoteViewHitOrig@PAGE
Lloh2721:
	ldr	x9, [x9, _gRemoteViewHitOrig@PAGEOFF]
	cbz	x9, LBB42_52
; %bb.50:
Ltmp2098:
	stp	x9, x23, [sp, #16]
	stp	x8, x21, [sp]
Lloh2722:
	adrp	x0, l_.str.965@PAGE
Lloh2723:
	add	x0, x0, l_.str.965@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2099:
; %bb.51:
	cmp	x0, #0
	cset	w8, ne
	and	w19, w8, w19
LBB42_52:
Lloh2724:
	adrp	x8, _gRemoteViewInsideOrig@PAGE
Lloh2725:
	ldr	x8, [x8, _gRemoteViewInsideOrig@PAGEOFF]
	cbz	x8, LBB42_55
; %bb.53:
	ldr	x9, [x25, _gRemoteViewClass@PAGEOFF]
Ltmp2100:
	stp	x8, x22, [sp, #16]
	stp	x9, x20, [sp]
Lloh2726:
	adrp	x0, l_.str.965@PAGE
Lloh2727:
	add	x0, x0, l_.str.965@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp2101:
; %bb.54:
	cmp	x0, #0
	cset	w8, ne
	and	w19, w8, w19
LBB42_55:
	strb	wzr, [x24, _gRemotePassThroughOn@PAGEOFF]
Lloh2728:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
Lloh2729:
	adrp	x8, _gRemoteWinClass@PAGE
Lloh2730:
	ldr	x8, [x8, _gRemoteWinClass@PAGEOFF]
Lloh2731:
	adrp	x9, _gRemoteViewClass@PAGE
Lloh2732:
	ldr	x9, [x9, _gRemoteViewClass@PAGEOFF]
	stp	x8, x9, [sp, #8]
	str	x19, [sp]
Lloh2733:
	adrp	x0, l__unnamed_cfstring_.971@PAGE
Lloh2734:
	add	x0, x0, l__unnamed_cfstring_.971@PAGEOFF
	bl	_rl_log
	b	LBB42_72
LBB42_56:
Lloh2735:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	w23, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2736:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
LBB42_57:
Lloh2737:
	adrp	x8, _gRemoteWinRemote@PAGE
Lloh2738:
	ldr	x0, [x8, _gRemoteWinRemote@PAGEOFF]
	cbz	x0, LBB42_65
; %bb.58:
	bl	_rl_plain_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB42_66
; %bb.59:
Lloh2739:
	adrp	x8, _gCfg@PAGE
Lloh2740:
	ldr	d0, [x8, _gCfg@PAGEOFF]
	fmov	d1, #0.50000000
	fmul	d1, d0, d1
	fmov	d2, #1.00000000
	fcmp	d0, d2
	mov	x8, #4630263366890291200        ; =0x4042000000000000
	fmov	d0, x8
	fcsel	d0, d1, d0, gt
Lloh2741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2742:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp2133:
	mov	x0, x19
	mov.16b	v1, v0
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2134:
; %bb.60:
	mov	x20, x0
	cbz	x0, LBB42_73
; %bb.61:
Lloh2743:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2744:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp2135:
	mov	x0, x20
	bl	_objc_opt_class
Ltmp2136:
; %bb.62:
Ltmp2137:
	bl	_rl_NSStringFromClass
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2138:
; %bb.63:
	mov	x21, x0
Lloh2745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2746:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2139:
	str	x0, [sp]
Lloh2747:
	adrp	x2, l__unnamed_cfstring_.1021@PAGE
Lloh2748:
	add	x2, x2, l__unnamed_cfstring_.1021@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2140:
; %bb.64:
	adrp	x9, _gRemotePassThroughError@PAGE
	ldr	x8, [x9, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x9, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	b	LBB42_67
LBB42_65:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x19, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2749:
	adrp	x9, l__unnamed_cfstring_.1015@PAGE
Lloh2750:
	add	x9, x9, l__unnamed_cfstring_.1015@PAGEOFF
	str	x9, [x8, _gRemotePassThroughError@PAGEOFF]
	b	LBB42_68
LBB42_66:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x0, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2751:
	adrp	x9, l__unnamed_cfstring_.1018@PAGE
Lloh2752:
	add	x9, x9, l__unnamed_cfstring_.1018@PAGEOFF
	str	x9, [x8, _gRemotePassThroughError@PAGEOFF]
LBB42_67:
	bl	_objc_release
LBB42_68:
	mov	x0, x19
	bl	_objc_release
Lloh2753:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	adrp	x19, _gRemotePassThroughError@PAGE
	ldr	x0, [x19, _gRemotePassThroughError@PAGEOFF]
Lloh2754:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.916@PAGE
Lloh2755:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.916@PAGEOFF]
	bl	_objc_msgSend
	cbnz	x0, LBB42_70
; %bb.69:
	ldr	x0, [x19, _gRemotePassThroughError@PAGEOFF]
Lloh2756:
	adrp	x8, l__unnamed_cfstring_.980@PAGE
Lloh2757:
	add	x8, x8, l__unnamed_cfstring_.980@PAGEOFF
	str	x8, [x19, _gRemotePassThroughError@PAGEOFF]
	bl	_objc_release
LBB42_70:
	mov	w8, #1                          ; =0x1
LBB42_71:
	adrp	x19, _gRemotePassThroughVerified@PAGE
	ldrb	w9, [x19, _gRemotePassThroughVerified@PAGEOFF]
Lloh2758:
	adrp	x10, _gRemoteWinClass@PAGE
Lloh2759:
	ldr	x10, [x10, _gRemoteWinClass@PAGEOFF]
Lloh2760:
	adrp	x11, _gRemoteViewClass@PAGE
Lloh2761:
	ldr	x11, [x11, _gRemoteViewClass@PAGEOFF]
Lloh2762:
	adrp	x12, _gRemoteWinHitOrig@PAGE
Lloh2763:
	ldr	x12, [x12, _gRemoteWinHitOrig@PAGEOFF]
Lloh2764:
	adrp	x13, _gRemoteWinInsideOrig@PAGE
Lloh2765:
	ldr	x13, [x13, _gRemoteWinInsideOrig@PAGEOFF]
Lloh2766:
	adrp	x14, _gRemoteViewHitOrig@PAGE
Lloh2767:
	ldr	x14, [x14, _gRemoteViewHitOrig@PAGEOFF]
Lloh2768:
	adrp	x15, _gRemoteViewInsideOrig@PAGE
Lloh2769:
	ldr	x15, [x15, _gRemoteViewInsideOrig@PAGEOFF]
Lloh2770:
	adrp	x16, _gRemotePassThroughError@PAGE
Lloh2771:
	ldr	x16, [x16, _gRemotePassThroughError@PAGEOFF]
Lloh2772:
	adrp	x17, l__unnamed_cfstring_.139@PAGE
Lloh2773:
	add	x17, x17, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x16, #0
	csel	x16, x17, x16, eq
	stp	x15, x16, [sp, #56]
	stp	x13, x14, [sp, #40]
	stp	x11, x12, [sp, #24]
	stp	x8, x10, [sp, #8]
Lloh2774:
	adrp	x0, l__unnamed_cfstring_.986@PAGE
Lloh2775:
	add	x0, x0, l__unnamed_cfstring_.986@PAGEOFF
	str	x9, [sp]
	bl	_rl_log
	ldrb	w19, [x19, _gRemotePassThroughVerified@PAGEOFF]
LBB42_72:
	mov	x0, x19
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB42_73:
	mov	x0, x19
	bl	_objc_release
	adrp	x9, _gRemotePassThroughVerified@PAGE
	mov	w8, #1                          ; =0x1
	strb	w8, [x9, _gRemotePassThroughVerified@PAGEOFF]
	b	LBB42_71
LBB42_74:
Ltmp2129:
	b	LBB42_89
LBB42_75:
Ltmp2126:
	b	LBB42_89
LBB42_76:
Ltmp2123:
	b	LBB42_89
LBB42_77:
Ltmp2120:
	b	LBB42_89
LBB42_78:
Ltmp2141:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB42_99
; %bb.79:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh2776:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2777:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2778:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2779:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2142:
	str	x20, [sp]
Lloh2780:
	adrp	x2, l__unnamed_cfstring_.1024@PAGE
Lloh2781:
	add	x2, x2, l__unnamed_cfstring_.1024@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2143:
; %bb.80:
	adrp	x9, _gRemotePassThroughError@PAGE
	ldr	x8, [x9, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x9, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB42_68
LBB42_81:
Ltmp2144:
	b	LBB42_98
LBB42_82:
Ltmp2091:
	b	LBB42_94
LBB42_83:
Ltmp2088:
	b	LBB42_94
LBB42_84:
Ltmp2085:
	b	LBB42_94
LBB42_85:
Ltmp2117:
	b	LBB42_89
LBB42_86:
Ltmp2114:
	b	LBB42_89
LBB42_87:
Ltmp2111:
	b	LBB42_89
LBB42_88:
Ltmp2108:
LBB42_89:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB42_99
; %bb.90:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2782:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2783:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2784:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2785:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2130:
	str	x19, [sp]
Lloh2786:
	adrp	x2, l__unnamed_cfstring_.977@PAGE
Lloh2787:
	add	x2, x2, l__unnamed_cfstring_.977@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2131:
; %bb.91:
	adrp	x9, _gRemotePassThroughError@PAGE
	ldr	x8, [x9, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x9, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
Lloh2788:
	adrp	x8, _gRemotePassThroughOn@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2789:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
	b	LBB42_40
LBB42_92:
Ltmp2132:
	b	LBB42_98
LBB42_93:
Ltmp2102:
LBB42_94:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB42_99
; %bb.95:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh2790:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2791:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2792:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2793:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2103:
	str	x19, [sp]
Lloh2794:
	adrp	x2, l__unnamed_cfstring_.968@PAGE
Lloh2795:
	add	x2, x2, l__unnamed_cfstring_.968@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2104:
; %bb.96:
	adrp	x9, _gRemotePassThroughError@PAGE
	ldr	x8, [x9, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x9, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB42_55
LBB42_97:
Ltmp2105:
LBB42_98:
	mov	x20, x0
	bl	_objc_end_catch
LBB42_99:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh2669, Lloh2670
	.loh AdrpAdd	Lloh2671, Lloh2672
	.loh AdrpAdd	Lloh2673, Lloh2674
	.loh AdrpAdd	Lloh2675, Lloh2676
	.loh AdrpAdd	Lloh2677, Lloh2678
	.loh AdrpAdd	Lloh2679, Lloh2680
	.loh AdrpLdr	Lloh2681, Lloh2682
	.loh AdrpAdrp	Lloh2683, Lloh2684
	.loh AdrpAdd	Lloh2685, Lloh2686
	.loh AdrpAdd	Lloh2687, Lloh2688
	.loh AdrpAdd	Lloh2689, Lloh2690
	.loh AdrpAdd	Lloh2691, Lloh2692
	.loh AdrpLdr	Lloh2693, Lloh2694
	.loh AdrpAdd	Lloh2695, Lloh2696
	.loh AdrpAdd	Lloh2700, Lloh2701
	.loh AdrpAdrp	Lloh2698, Lloh2699
	.loh AdrpAdrp	Lloh2697, Lloh2698
	.loh AdrpLdr	Lloh2702, Lloh2703
	.loh AdrpAdd	Lloh2704, Lloh2705
	.loh AdrpAdd	Lloh2708, Lloh2709
	.loh AdrpLdr	Lloh2706, Lloh2707
	.loh AdrpAdrp	Lloh2710, Lloh2711
	.loh AdrpLdr	Lloh2712, Lloh2713
	.loh AdrpAdd	Lloh2714, Lloh2715
	.loh AdrpLdr	Lloh2716, Lloh2717
	.loh AdrpAdd	Lloh2718, Lloh2719
	.loh AdrpLdr	Lloh2720, Lloh2721
	.loh AdrpAdd	Lloh2722, Lloh2723
	.loh AdrpLdr	Lloh2724, Lloh2725
	.loh AdrpAdd	Lloh2726, Lloh2727
	.loh AdrpAdd	Lloh2733, Lloh2734
	.loh AdrpLdr	Lloh2731, Lloh2732
	.loh AdrpLdr	Lloh2729, Lloh2730
	.loh AdrpAdrp	Lloh2728, Lloh2729
	.loh AdrpAdrp	Lloh2735, Lloh2736
	.loh AdrpLdr	Lloh2737, Lloh2738
	.loh AdrpLdr	Lloh2741, Lloh2742
	.loh AdrpLdr	Lloh2739, Lloh2740
	.loh AdrpLdr	Lloh2743, Lloh2744
	.loh AdrpAdd	Lloh2747, Lloh2748
	.loh AdrpLdr	Lloh2745, Lloh2746
	.loh AdrpAdd	Lloh2749, Lloh2750
	.loh AdrpAdd	Lloh2751, Lloh2752
	.loh AdrpLdr	Lloh2754, Lloh2755
	.loh AdrpAdrp	Lloh2753, Lloh2754
	.loh AdrpAdd	Lloh2756, Lloh2757
	.loh AdrpAdd	Lloh2774, Lloh2775
	.loh AdrpAdd	Lloh2772, Lloh2773
	.loh AdrpLdr	Lloh2770, Lloh2771
	.loh AdrpLdr	Lloh2768, Lloh2769
	.loh AdrpLdr	Lloh2766, Lloh2767
	.loh AdrpLdr	Lloh2764, Lloh2765
	.loh AdrpLdr	Lloh2762, Lloh2763
	.loh AdrpLdr	Lloh2760, Lloh2761
	.loh AdrpLdr	Lloh2758, Lloh2759
	.loh AdrpAdd	Lloh2780, Lloh2781
	.loh AdrpLdr	Lloh2778, Lloh2779
	.loh AdrpAdrp	Lloh2776, Lloh2778
	.loh AdrpLdr	Lloh2776, Lloh2777
	.loh AdrpAdd	Lloh2786, Lloh2787
	.loh AdrpLdr	Lloh2784, Lloh2785
	.loh AdrpAdrp	Lloh2782, Lloh2784
	.loh AdrpLdr	Lloh2782, Lloh2783
	.loh AdrpAdrp	Lloh2788, Lloh2789
	.loh AdrpAdd	Lloh2794, Lloh2795
	.loh AdrpLdr	Lloh2792, Lloh2793
	.loh AdrpAdrp	Lloh2790, Lloh2792
	.loh AdrpLdr	Lloh2790, Lloh2791
Lfunc_end27:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table42:
Lexception27:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase27-Lttbaseref27
Lttbaseref27:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end27-Lcst_begin27
Lcst_begin27:
	.uleb128 Lfunc_begin27-Lfunc_begin27    ; >> Call Site 1 <<
	.uleb128 Ltmp2106-Lfunc_begin27         ;   Call between Lfunc_begin27 and Ltmp2106
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2106-Lfunc_begin27         ; >> Call Site 2 <<
	.uleb128 Ltmp2107-Ltmp2106              ;   Call between Ltmp2106 and Ltmp2107
	.uleb128 Ltmp2108-Lfunc_begin27         ;     jumps to Ltmp2108
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2109-Lfunc_begin27         ; >> Call Site 3 <<
	.uleb128 Ltmp2110-Ltmp2109              ;   Call between Ltmp2109 and Ltmp2110
	.uleb128 Ltmp2111-Lfunc_begin27         ;     jumps to Ltmp2111
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2112-Lfunc_begin27         ; >> Call Site 4 <<
	.uleb128 Ltmp2113-Ltmp2112              ;   Call between Ltmp2112 and Ltmp2113
	.uleb128 Ltmp2114-Lfunc_begin27         ;     jumps to Ltmp2114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2115-Lfunc_begin27         ; >> Call Site 5 <<
	.uleb128 Ltmp2116-Ltmp2115              ;   Call between Ltmp2115 and Ltmp2116
	.uleb128 Ltmp2117-Lfunc_begin27         ;     jumps to Ltmp2117
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2118-Lfunc_begin27         ; >> Call Site 6 <<
	.uleb128 Ltmp2119-Ltmp2118              ;   Call between Ltmp2118 and Ltmp2119
	.uleb128 Ltmp2120-Lfunc_begin27         ;     jumps to Ltmp2120
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2121-Lfunc_begin27         ; >> Call Site 7 <<
	.uleb128 Ltmp2122-Ltmp2121              ;   Call between Ltmp2121 and Ltmp2122
	.uleb128 Ltmp2123-Lfunc_begin27         ;     jumps to Ltmp2123
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2083-Lfunc_begin27         ; >> Call Site 8 <<
	.uleb128 Ltmp2084-Ltmp2083              ;   Call between Ltmp2083 and Ltmp2084
	.uleb128 Ltmp2085-Lfunc_begin27         ;     jumps to Ltmp2085
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2086-Lfunc_begin27         ; >> Call Site 9 <<
	.uleb128 Ltmp2087-Ltmp2086              ;   Call between Ltmp2086 and Ltmp2087
	.uleb128 Ltmp2088-Lfunc_begin27         ;     jumps to Ltmp2088
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2089-Lfunc_begin27         ; >> Call Site 10 <<
	.uleb128 Ltmp2090-Ltmp2089              ;   Call between Ltmp2089 and Ltmp2090
	.uleb128 Ltmp2091-Lfunc_begin27         ;     jumps to Ltmp2091
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2092-Lfunc_begin27         ; >> Call Site 11 <<
	.uleb128 Ltmp2095-Ltmp2092              ;   Call between Ltmp2092 and Ltmp2095
	.uleb128 Ltmp2102-Lfunc_begin27         ;     jumps to Ltmp2102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2095-Lfunc_begin27         ; >> Call Site 12 <<
	.uleb128 Ltmp2124-Ltmp2095              ;   Call between Ltmp2095 and Ltmp2124
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2124-Lfunc_begin27         ; >> Call Site 13 <<
	.uleb128 Ltmp2125-Ltmp2124              ;   Call between Ltmp2124 and Ltmp2125
	.uleb128 Ltmp2126-Lfunc_begin27         ;     jumps to Ltmp2126
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2127-Lfunc_begin27         ; >> Call Site 14 <<
	.uleb128 Ltmp2128-Ltmp2127              ;   Call between Ltmp2127 and Ltmp2128
	.uleb128 Ltmp2129-Lfunc_begin27         ;     jumps to Ltmp2129
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2128-Lfunc_begin27         ; >> Call Site 15 <<
	.uleb128 Ltmp2096-Ltmp2128              ;   Call between Ltmp2128 and Ltmp2096
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2096-Lfunc_begin27         ; >> Call Site 16 <<
	.uleb128 Ltmp2101-Ltmp2096              ;   Call between Ltmp2096 and Ltmp2101
	.uleb128 Ltmp2102-Lfunc_begin27         ;     jumps to Ltmp2102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2101-Lfunc_begin27         ; >> Call Site 17 <<
	.uleb128 Ltmp2133-Ltmp2101              ;   Call between Ltmp2101 and Ltmp2133
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2133-Lfunc_begin27         ; >> Call Site 18 <<
	.uleb128 Ltmp2140-Ltmp2133              ;   Call between Ltmp2133 and Ltmp2140
	.uleb128 Ltmp2141-Lfunc_begin27         ;     jumps to Ltmp2141
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2140-Lfunc_begin27         ; >> Call Site 19 <<
	.uleb128 Ltmp2142-Ltmp2140              ;   Call between Ltmp2140 and Ltmp2142
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2142-Lfunc_begin27         ; >> Call Site 20 <<
	.uleb128 Ltmp2143-Ltmp2142              ;   Call between Ltmp2142 and Ltmp2143
	.uleb128 Ltmp2144-Lfunc_begin27         ;     jumps to Ltmp2144
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2143-Lfunc_begin27         ; >> Call Site 21 <<
	.uleb128 Ltmp2130-Ltmp2143              ;   Call between Ltmp2143 and Ltmp2130
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2130-Lfunc_begin27         ; >> Call Site 22 <<
	.uleb128 Ltmp2131-Ltmp2130              ;   Call between Ltmp2130 and Ltmp2131
	.uleb128 Ltmp2132-Lfunc_begin27         ;     jumps to Ltmp2132
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2131-Lfunc_begin27         ; >> Call Site 23 <<
	.uleb128 Ltmp2103-Ltmp2131              ;   Call between Ltmp2131 and Ltmp2103
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2103-Lfunc_begin27         ; >> Call Site 24 <<
	.uleb128 Ltmp2104-Ltmp2103              ;   Call between Ltmp2103 and Ltmp2104
	.uleb128 Ltmp2105-Lfunc_begin27         ;     jumps to Ltmp2105
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2104-Lfunc_begin27         ; >> Call Site 25 <<
	.uleb128 Lfunc_end27-Ltmp2104           ;   Call between Ltmp2104 and Lfunc_end27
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
Ltmp2317:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2317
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
Lloh2796:
	adrp	x9, _g_rl_ready@GOTPAGE
Lloh2797:
	ldr	x9, [x9, _g_rl_ready@GOTPAGEOFF]
Lloh2798:
	ldr	w9, [x9]
Lloh2799:
	adrp	x10, _g_inj_ready@GOTPAGE
Lloh2800:
	ldr	x10, [x10, _g_inj_ready@GOTPAGEOFF]
Lloh2801:
	ldr	w10, [x10]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	ccmp	w10, #0, #4, ne
	b.eq	LBB43_2
; %bb.1:
Lloh2802:
	adrp	x8, _gButtonWin@PAGE
Lloh2803:
	ldr	x8, [x8, _gButtonWin@PAGEOFF]
Lloh2804:
	adrp	x9, _gButtonView@PAGE
Lloh2805:
	ldr	x9, [x9, _gButtonView@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB43_3
LBB43_2:
	mov	w0, #0                          ; =0x0
	ret
LBB43_3:
Lloh2806:
	adrp	x8, _gButtonWindowSBpid@PAGE
Lloh2807:
	ldr	x8, [x8, _gButtonWindowSBpid@PAGEOFF]
	cmp	x8, #0
Lloh2808:
	adrp	x9, _g_inj_sbpid@GOTPAGE
Lloh2809:
	ldr	x9, [x9, _g_inj_sbpid@GOTPAGEOFF]
Lloh2810:
	ldr	x9, [x9]
	ccmp	x9, #0, #4, ne
	ccmp	x8, x9, #4, ne
	cset	w0, eq
	ret
	.loh AdrpLdrGotLdr	Lloh2799, Lloh2800, Lloh2801
	.loh AdrpLdrGotLdr	Lloh2796, Lloh2797, Lloh2798
	.loh AdrpLdr	Lloh2804, Lloh2805
	.loh AdrpLdr	Lloh2802, Lloh2803
	.loh AdrpLdrGotLdr	Lloh2808, Lloh2809, Lloh2810
	.loh AdrpLdr	Lloh2806, Lloh2807
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_remote_capture
_tsp_remote_capture:                    ; @tsp_remote_capture
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #192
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
	adrp	x23, _gRemoteHitSaved@PAGE
	ldrb	w8, [x23, _gRemoteHitSaved@PAGEOFF]
	tbz	w8, #0, LBB44_2
; %bb.1:
	mov	w24, #1                         ; =0x1
	b	LBB44_39
LBB44_2:
	bl	_tsp_remote_is_usable
	tbz	w0, #0, LBB44_16
; %bb.3:
Lloh2811:
	adrp	x8, _gButtonWin@PAGE
Lloh2812:
	ldr	x0, [x8, _gButtonWin@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2813:
	adrp	x8, _gButtonView@PAGE
Lloh2814:
	ldr	x0, [x8, _gButtonView@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.905@PAGE
	cbz	x19, LBB44_18
; %bb.4:
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.905@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x24, x0
	cbz	x25, LBB44_19
LBB44_5:
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.905@PAGEOFF]
	mov	x0, x25
	bl	_objc_msgSend
	mov	x22, x0
	cbz	x24, LBB44_20
LBB44_6:
	str	x24, [sp]
Lloh2815:
	adrp	x0, l_.str.990@PAGE
Lloh2816:
	add	x0, x0, l_.str.990@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	mov	x21, x0
	cbz	x22, LBB44_8
LBB44_7:
	str	x22, [sp]
Lloh2817:
	adrp	x0, l_.str.990@PAGE
Lloh2818:
	add	x0, x0, l_.str.990@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	mov	x22, x0
LBB44_8:
Lloh2819:
	adrp	x0, l_.str.991@PAGE
Lloh2820:
	add	x0, x0, l_.str.991@PAGEOFF
	bl	_rl_fn
	mov	x20, x0
	cbz	x21, LBB44_17
; %bb.9:
	cbz	x20, LBB44_17
; %bb.10:
	str	x25, [sp, #88]                  ; 8-byte Folded Spill
Lloh2821:
	adrp	x0, l_.str.961@PAGE
Lloh2822:
	add	x0, x0, l_.str.961@PAGEOFF
	bl	_rl_sel
	mov	x28, x0
Lloh2823:
	adrp	x0, l_.str.962@PAGE
Lloh2824:
	add	x0, x0, l_.str.962@PAGEOFF
	bl	_rl_sel
	mov	x26, x0
	stp	x21, x28, [sp]
Lloh2825:
	adrp	x25, l_.str.998@PAGE
Lloh2826:
	add	x25, x25, l_.str.998@PAGEOFF
	mov	x0, x25
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	mov	x27, x0
	stp	x21, x26, [sp]
	mov	x0, x25
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	mov	x25, x0
	str	x22, [sp, #80]                  ; 8-byte Folded Spill
	cbz	x22, LBB44_21
; %bb.11:
	stp	x22, x28, [sp]
Lloh2827:
	adrp	x28, l_.str.998@PAGE
Lloh2828:
	add	x28, x28, l_.str.998@PAGEOFF
	mov	x0, x28
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	mov	x8, x22
	mov	x22, x0
	stp	x8, x26, [sp]
	mov	x0, x28
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	cbz	x27, LBB44_26
; %bb.12:
	cbz	x25, LBB44_26
; %bb.13:
	cbz	x22, LBB44_15
; %bb.14:
	mov	x26, x0
	cbnz	x0, LBB44_24
LBB44_15:
	adrp	x20, _gRemotePassThroughError@PAGE
	ldr	x0, [x20, _gRemotePassThroughError@PAGEOFF]
Lloh2829:
	adrp	x8, l__unnamed_cfstring_.1006@PAGE
Lloh2830:
	add	x8, x8, l__unnamed_cfstring_.1006@PAGEOFF
	str	x8, [x20, _gRemotePassThroughError@PAGEOFF]
	b	LBB44_27
LBB44_16:
	mov	w24, #0                         ; =0x0
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x19, [x8, _gRemotePassThroughError@PAGEOFF]
Lloh2831:
	adrp	x9, l__unnamed_cfstring_.989@PAGE
Lloh2832:
	add	x9, x9, l__unnamed_cfstring_.989@PAGEOFF
	str	x9, [x8, _gRemotePassThroughError@PAGEOFF]
	b	LBB44_38
LBB44_17:
Lloh2833:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2834:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2835:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2836:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	stp	x21, x20, [sp]
Lloh2837:
	adrp	x2, l__unnamed_cfstring_.994@PAGE
Lloh2838:
	add	x2, x2, l__unnamed_cfstring_.994@PAGEOFF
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
Lloh2839:
	adrp	x0, l__unnamed_cfstring_.997@PAGE
Lloh2840:
	add	x0, x0, l__unnamed_cfstring_.997@PAGEOFF
	bl	_rl_log
	mov	w24, #0                         ; =0x0
	b	LBB44_37
LBB44_18:
	mov	x24, #0                         ; =0x0
	cbnz	x25, LBB44_5
LBB44_19:
	mov	x22, #0                         ; =0x0
	cbnz	x24, LBB44_6
LBB44_20:
	mov	x21, #0                         ; =0x0
	cbnz	x22, LBB44_7
	b	LBB44_8
LBB44_21:
	cbz	x27, LBB44_26
; %bb.22:
	cbz	x25, LBB44_26
; %bb.23:
	mov	x22, #0                         ; =0x0
	mov	x26, #0                         ; =0x0
LBB44_24:
Lloh2841:
	adrp	x8, _gRemoteWinClass@PAGE
	str	x21, [x8, _gRemoteWinClass@PAGEOFF]
Lloh2842:
	adrp	x8, _gRemoteViewClass@PAGE
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	str	x9, [x8, _gRemoteViewClass@PAGEOFF]
Lloh2843:
	adrp	x8, _gRemoteWinRemote@PAGE
	str	x24, [x8, _gRemoteWinRemote@PAGEOFF]
Lloh2844:
	adrp	x8, _gRemoteZeroImp@PAGE
	str	x20, [sp, #72]                  ; 8-byte Folded Spill
	str	x20, [x8, _gRemoteZeroImp@PAGEOFF]
	str	x27, [sp]
Lloh2845:
	adrp	x20, l_.str.1007@PAGE
Lloh2846:
	add	x20, x20, l_.str.1007@PAGEOFF
	mov	x0, x20
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	adrp	x8, _gRemoteWinHitOrig@PAGE
	str	x0, [x8, _gRemoteWinHitOrig@PAGEOFF]
	str	x25, [sp]
	mov	x0, x20
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	adrp	x20, _gRemoteWinInsideOrig@PAGE
	str	x0, [x20, _gRemoteWinInsideOrig@PAGEOFF]
	cbz	x22, LBB44_28
; %bb.25:
	str	x22, [sp]
Lloh2847:
	adrp	x0, l_.str.1007@PAGE
Lloh2848:
	add	x0, x0, l_.str.1007@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	b	LBB44_29
LBB44_26:
Lloh2849:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2850:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2851:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh2852:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Lloh2853:
	adrp	x8, l_.str.1002@PAGE
Lloh2854:
	add	x8, x8, l_.str.1002@PAGEOFF
	str	x8, [sp]
Lloh2855:
	adrp	x2, l__unnamed_cfstring_.1001@PAGE
Lloh2856:
	add	x2, x2, l__unnamed_cfstring_.1001@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x20, _gRemotePassThroughError@PAGE
	ldr	x8, [x20, _gRemotePassThroughError@PAGEOFF]
	str	x0, [x20, _gRemotePassThroughError@PAGEOFF]
	mov	x0, x8
LBB44_27:
	bl	_objc_release
	ldr	x8, [x20, _gRemotePassThroughError@PAGEOFF]
	str	x8, [sp]
Lloh2857:
	adrp	x0, l__unnamed_cfstring_.997@PAGE
Lloh2858:
	add	x0, x0, l__unnamed_cfstring_.997@PAGEOFF
	bl	_rl_log
	mov	w24, #0                         ; =0x0
	b	LBB44_36
LBB44_28:
	mov	x0, #0                          ; =0x0
LBB44_29:
	adrp	x25, _gRemoteViewHitOrig@PAGE
	str	x0, [x25, _gRemoteViewHitOrig@PAGEOFF]
	ldr	x22, [sp, #80]                  ; 8-byte Folded Reload
	cbz	x26, LBB44_31
; %bb.30:
	str	x26, [sp]
Lloh2859:
	adrp	x0, l_.str.1007@PAGE
Lloh2860:
	add	x0, x0, l_.str.1007@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	b	LBB44_32
LBB44_31:
	mov	x0, #0                          ; =0x0
LBB44_32:
	adrp	x26, _gRemoteViewInsideOrig@PAGE
	str	x0, [x26, _gRemoteViewInsideOrig@PAGEOFF]
Lloh2861:
	adrp	x0, l_.str.1009@PAGE
Lloh2862:
	add	x0, x0, l_.str.1009@PAGEOFF
	bl	_rl_cstr
	stp	x21, x0, [sp]
Lloh2863:
	adrp	x0, l_.str.1008@PAGE
Lloh2864:
	add	x0, x0, l_.str.1008@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	cmp	x0, #0
	cset	w8, ne
	adrp	x28, _gRemoteWinHasIgnoresHitTestIvar@PAGE
	strb	w8, [x28, _gRemoteWinHasIgnoresHitTestIvar@PAGEOFF]
	cbz	x22, LBB44_34
; %bb.33:
Lloh2865:
	adrp	x0, l_.str.1009@PAGE
Lloh2866:
	add	x0, x0, l_.str.1009@PAGEOFF
	bl	_rl_cstr
	stp	x22, x0, [sp]
Lloh2867:
	adrp	x0, l_.str.1008@PAGE
Lloh2868:
	add	x0, x0, l_.str.1008@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	cmp	x0, #0
	cset	w8, ne
	b	LBB44_35
LBB44_34:
	mov	w8, #0                          ; =0x0
LBB44_35:
	adrp	x27, _gRemoteViewHasIgnoresHitTestIvar@PAGE
	strb	w8, [x27, _gRemoteViewHasIgnoresHitTestIvar@PAGEOFF]
	mov	w24, #1                         ; =0x1
	strb	w24, [x23, _gRemoteHitSaved@PAGEOFF]
Lloh2869:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	wzr, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2870:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
Lloh2871:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x0, [x8, _gRemotePassThroughError@PAGEOFF]
	str	xzr, [x8, _gRemotePassThroughError@PAGEOFF]
	bl	_objc_release
Lloh2872:
	adrp	x8, _gRemoteWinHitOrig@PAGE
Lloh2873:
	ldr	x8, [x8, _gRemoteWinHitOrig@PAGEOFF]
	ldr	x9, [x20, _gRemoteWinInsideOrig@PAGEOFF]
	ldr	x10, [x25, _gRemoteViewHitOrig@PAGEOFF]
	ldr	x11, [x26, _gRemoteViewInsideOrig@PAGEOFF]
	ldrb	w12, [x28, _gRemoteWinHasIgnoresHitTestIvar@PAGEOFF]
	ldrb	w13, [x27, _gRemoteViewHasIgnoresHitTestIvar@PAGEOFF]
	ldr	x14, [sp, #72]                  ; 8-byte Folded Reload
	stp	x13, x14, [sp, #56]
	stp	x11, x12, [sp, #40]
	stp	x9, x10, [sp, #24]
	stp	x22, x8, [sp, #8]
Lloh2874:
	adrp	x0, l__unnamed_cfstring_.1012@PAGE
Lloh2875:
	add	x0, x0, l__unnamed_cfstring_.1012@PAGEOFF
	str	x21, [sp]
	bl	_rl_log
LBB44_36:
	ldr	x25, [sp, #88]                  ; 8-byte Folded Reload
LBB44_37:
	mov	x0, x25
	bl	_objc_release
LBB44_38:
	mov	x0, x19
	bl	_objc_release
LBB44_39:
	mov	x0, x24
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
	.loh AdrpLdr	Lloh2813, Lloh2814
	.loh AdrpLdr	Lloh2811, Lloh2812
	.loh AdrpAdd	Lloh2815, Lloh2816
	.loh AdrpAdd	Lloh2817, Lloh2818
	.loh AdrpAdd	Lloh2819, Lloh2820
	.loh AdrpAdd	Lloh2825, Lloh2826
	.loh AdrpAdd	Lloh2823, Lloh2824
	.loh AdrpAdd	Lloh2821, Lloh2822
	.loh AdrpAdd	Lloh2827, Lloh2828
	.loh AdrpAdd	Lloh2829, Lloh2830
	.loh AdrpAdd	Lloh2831, Lloh2832
	.loh AdrpAdd	Lloh2839, Lloh2840
	.loh AdrpAdd	Lloh2837, Lloh2838
	.loh AdrpLdr	Lloh2835, Lloh2836
	.loh AdrpAdrp	Lloh2833, Lloh2835
	.loh AdrpLdr	Lloh2833, Lloh2834
	.loh AdrpAdd	Lloh2845, Lloh2846
	.loh AdrpAdrp	Lloh2843, Lloh2844
	.loh AdrpAdrp	Lloh2842, Lloh2843
	.loh AdrpAdrp	Lloh2841, Lloh2842
	.loh AdrpAdd	Lloh2847, Lloh2848
	.loh AdrpAdd	Lloh2855, Lloh2856
	.loh AdrpAdd	Lloh2853, Lloh2854
	.loh AdrpAdrp	Lloh2851, Lloh2853
	.loh AdrpLdr	Lloh2851, Lloh2852
	.loh AdrpAdrp	Lloh2849, Lloh2851
	.loh AdrpLdr	Lloh2849, Lloh2850
	.loh AdrpAdd	Lloh2857, Lloh2858
	.loh AdrpAdd	Lloh2859, Lloh2860
	.loh AdrpAdd	Lloh2863, Lloh2864
	.loh AdrpAdd	Lloh2861, Lloh2862
	.loh AdrpAdd	Lloh2867, Lloh2868
	.loh AdrpAdd	Lloh2865, Lloh2866
	.loh AdrpAdd	Lloh2874, Lloh2875
	.loh AdrpLdr	Lloh2872, Lloh2873
	.loh AdrpAdrp	Lloh2870, Lloh2871
	.loh AdrpAdrp	Lloh2869, Lloh2870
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
	b.ne	LBB45_22
; %bb.1:
Lloh2876:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2877:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2878:
	ldr	w8, [x8]
Lloh2879:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2880:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2881:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB45_3
; %bb.2:
	bl	_tsp_idle_timer_stop
	bl	_tsp_fast_timer_stop
Lloh2882:
	adrp	x19, _gLock@PAGE
Lloh2883:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2884:
	adrp	x8, _gShared@PAGE
Lloh2885:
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
Lloh2886:
	adrp	x8, _gPassThrough@PAGE
Lloh2887:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh2888:
	adrp	x0, _gMachine@PAGE
Lloh2889:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh2890:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2891:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2892:
	adrp	x8, _gPendingDown@PAGE
	strb	wzr, [x8, _gPendingDown@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2318
	brk	#0xc471
Ltmp2318:
	b	_tsp_button_retire
LBB45_3:
	bl	_tsp_drop_stale_button
	adrp	x8, _gEnabledPref@PAGE
	ldrb	w8, [x8, _gEnabledPref@PAGEOFF]
	tbz	w8, #0, LBB45_10
; %bb.4:
	adrp	x19, _gButtonWin@PAGE
	ldr	x8, [x19, _gButtonWin@PAGEOFF]
	cbnz	x8, LBB45_6
; %bb.5:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
	cbz	w0, LBB45_22
LBB45_6:
	adrp	x20, _gSessionActive@PAGE
	ldrb	w8, [x20, _gSessionActive@PAGEOFF]
	tbnz	w8, #0, LBB45_19
; %bb.7:
Lloh2893:
	adrp	x0, _gMachine@PAGE
Lloh2894:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cbnz	w0, LBB45_18
; %bb.8:
Lloh2895:
	adrp	x0, _gLock@PAGE
Lloh2896:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh2897:
	adrp	x8, _gShared@PAGE
Lloh2898:
	add	x8, x8, _gShared@PAGEOFF
	ldp	w9, w8, [x8]
	orr	w8, w9, w8
	cbz	w8, LBB45_11
; %bb.9:
Lloh2899:
	adrp	x0, _gLock@PAGE
Lloh2900:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB45_16
LBB45_10:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2319
	brk	#0xc471
Ltmp2319:
	b	_tsp_idle_timer_stop
LBB45_11:
Lloh2901:
	adrp	x8, _gShared@PAGE+60
Lloh2902:
	ldr	w21, [x8, _gShared@PAGEOFF+60]
Lloh2903:
	adrp	x0, _gLock@PAGE
Lloh2904:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	cbnz	w21, LBB45_16
; %bb.12:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	tbnz	w8, #0, LBB45_15
; %bb.13:
	adrp	x8, _gSimHiddenFallback@PAGE
	ldrb	w8, [x8, _gSimHiddenFallback@PAGEOFF]
	tbnz	w8, #0, LBB45_15
; %bb.14:
Lloh2905:
	adrp	x8, _gPassThrough@PAGE
Lloh2906:
	add	x8, x8, _gPassThrough@PAGEOFF
	ldar	w8, [x8]
	cbz	w8, LBB45_16
LBB45_15:
Lloh2907:
	adrp	x1, l__unnamed_cfstring_.1059@PAGE
Lloh2908:
	add	x1, x1, l__unnamed_cfstring_.1059@PAGEOFF
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
LBB45_16:
	bl	_tsp_refresh_geometry
	ldr	x8, [x19, _gButtonWin@PAGEOFF]
	cbz	x8, LBB45_18
; %bb.17:
	bl	_tsp_layout_button
LBB45_18:
	ldrb	w8, [x20, _gSessionActive@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB45_22
LBB45_19:
Lloh2909:
	adrp	x20, _gLock@PAGE
Lloh2910:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh2911:
	adrp	x8, _gShared@PAGE
Lloh2912:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w19, [x8, #208]
	ldp	w21, w22, [x8]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	cbz	w22, LBB45_21
; %bb.20:
	bl	_CACurrentMediaTime
Lloh2913:
	adrp	x8, _gSimulatedUntil@PAGE
Lloh2914:
	ldr	d1, [x8, _gSimulatedUntil@PAGEOFF]
	fcmp	d0, d1
	b.ge	LBB45_23
LBB45_21:
	cbz	w21, LBB45_24
LBB45_22:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB45_23:
Lloh2915:
	adrp	x1, l__unnamed_cfstring_.1062@PAGE
Lloh2916:
	add	x1, x1, l__unnamed_cfstring_.1062@PAGEOFF
	b	LBB45_25
LBB45_24:
Lloh2917:
	adrp	x1, l__unnamed_cfstring_.1065@PAGE
Lloh2918:
	add	x1, x1, l__unnamed_cfstring_.1065@PAGEOFF
LBB45_25:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2320
	brk	#0xc471
Ltmp2320:
	b	_tsp_end_session
	.loh AdrpLdrGotLdr	Lloh2879, Lloh2880, Lloh2881
	.loh AdrpLdrGotLdr	Lloh2876, Lloh2877, Lloh2878
	.loh AdrpAdrp	Lloh2891, Lloh2892
	.loh AdrpAdrp	Lloh2890, Lloh2891
	.loh AdrpAdd	Lloh2888, Lloh2889
	.loh AdrpAdd	Lloh2886, Lloh2887
	.loh AdrpAdd	Lloh2884, Lloh2885
	.loh AdrpAdd	Lloh2882, Lloh2883
	.loh AdrpAdd	Lloh2893, Lloh2894
	.loh AdrpAdd	Lloh2897, Lloh2898
	.loh AdrpAdd	Lloh2895, Lloh2896
	.loh AdrpAdd	Lloh2899, Lloh2900
	.loh AdrpAdd	Lloh2903, Lloh2904
	.loh AdrpLdr	Lloh2901, Lloh2902
	.loh AdrpAdd	Lloh2905, Lloh2906
	.loh AdrpAdd	Lloh2907, Lloh2908
	.loh AdrpAdd	Lloh2911, Lloh2912
	.loh AdrpAdd	Lloh2909, Lloh2910
	.loh AdrpLdr	Lloh2913, Lloh2914
	.loh AdrpAdd	Lloh2915, Lloh2916
	.loh AdrpAdd	Lloh2917, Lloh2918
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
	cbz	x0, LBB46_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gIdleTimer@PAGEOFF]
	str	xzr, [x19, _gIdleTimer@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2321
	brk	#0xc471
Ltmp2321:
	b	_objc_release
LBB46_2:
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
	tbnz	w8, #0, LBB47_2
; %bb.1:
	adrp	x8, _gRemotePassThroughOn@PAGE
	ldrb	w8, [x8, _gRemotePassThroughOn@PAGEOFF]
	cbz	w8, LBB47_4
LBB47_2:
	bl	_tsp_remote_is_usable
	cbz	w0, LBB47_4
; %bb.3:
	mov	w0, #0                          ; =0x0
	bl	_tsp_remote_set_passthrough
LBB47_4:
	bl	_tsp_remote_reset_state
Lloh2919:
	adrp	x19, _gLock@PAGE
Lloh2920:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2921:
	adrp	x20, _gShared@PAGE
Lloh2922:
	add	x20, x20, _gShared@PAGEOFF
	mov	x0, x20
	bl	_tsp_gate_force_end
	str	wzr, [x20, #120]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	adrp	x19, _gButtonWin@PAGE
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	cbz	x0, LBB47_6
; %bb.5:
	bl	_tsp_retire_object
LBB47_6:
	adrp	x20, _gButtonView@PAGE
	ldr	x0, [x20, _gButtonView@PAGEOFF]
	cbz	x0, LBB47_8
; %bb.7:
	bl	_tsp_retire_object
LBB47_8:
	adrp	x21, _gButtonLabel@PAGE
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
	cbz	x0, LBB47_10
; %bb.9:
	bl	_tsp_retire_object
LBB47_10:
	ldr	x0, [x19, _gButtonWin@PAGEOFF]
	str	xzr, [x19, _gButtonWin@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x20, _gButtonView@PAGEOFF]
	str	xzr, [x20, _gButtonView@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x21, _gButtonLabel@PAGEOFF]
	str	xzr, [x21, _gButtonLabel@PAGEOFF]
	bl	_objc_release
Lloh2923:
	adrp	x8, _gButtonShown@PAGE
	strb	wzr, [x8, _gButtonShown@PAGEOFF]
Lloh2924:
	adrp	x8, _gButtonWindowSBpid@PAGE
	str	xzr, [x8, _gButtonWindowSBpid@PAGEOFF]
Lloh2925:
	adrp	x8, _gWindowModeKnown@PAGE
	strb	wzr, [x8, _gWindowModeKnown@PAGEOFF]
Lloh2926:
	adrp	x8, _gPassThrough@PAGE
Lloh2927:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh2921, Lloh2922
	.loh AdrpAdd	Lloh2919, Lloh2920
	.loh AdrpAdd	Lloh2926, Lloh2927
	.loh AdrpAdrp	Lloh2925, Lloh2926
	.loh AdrpAdrp	Lloh2924, Lloh2925
	.loh AdrpAdrp	Lloh2923, Lloh2924
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_remote_reset_state
_tsp_remote_reset_state:                ; @tsp_remote_reset_state
	.cfi_startproc
; %bb.0:
Lloh2928:
	adrp	x8, _gRemoteWinClass@PAGE
	str	xzr, [x8, _gRemoteWinClass@PAGEOFF]
Lloh2929:
	adrp	x8, _gRemoteViewClass@PAGE
	str	xzr, [x8, _gRemoteViewClass@PAGEOFF]
Lloh2930:
	adrp	x8, _gRemoteWinRemote@PAGE
	str	xzr, [x8, _gRemoteWinRemote@PAGEOFF]
Lloh2931:
	adrp	x8, _gRemoteWinHitOrig@PAGE
	str	xzr, [x8, _gRemoteWinHitOrig@PAGEOFF]
Lloh2932:
	adrp	x8, _gRemoteWinInsideOrig@PAGE
	str	xzr, [x8, _gRemoteWinInsideOrig@PAGEOFF]
Lloh2933:
	adrp	x8, _gRemoteViewHitOrig@PAGE
	str	xzr, [x8, _gRemoteViewHitOrig@PAGEOFF]
Lloh2934:
	adrp	x8, _gRemoteViewInsideOrig@PAGE
	str	xzr, [x8, _gRemoteViewInsideOrig@PAGEOFF]
Lloh2935:
	adrp	x8, _gRemoteZeroImp@PAGE
	str	xzr, [x8, _gRemoteZeroImp@PAGEOFF]
Lloh2936:
	adrp	x8, _gRemoteHitSaved@PAGE
	strb	wzr, [x8, _gRemoteHitSaved@PAGEOFF]
Lloh2937:
	adrp	x8, _gRemotePassThroughOn@PAGE
	strb	wzr, [x8, _gRemotePassThroughOn@PAGEOFF]
Lloh2938:
	adrp	x8, _gRemotePassThroughVerified@PAGE
	strb	wzr, [x8, _gRemotePassThroughVerified@PAGEOFF]
Lloh2939:
	adrp	x8, _gRemoteWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x8, _gRemoteWinHasIgnoresHitTestIvar@PAGEOFF]
Lloh2940:
	adrp	x8, _gRemoteViewHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x8, _gRemoteViewHasIgnoresHitTestIvar@PAGEOFF]
Lloh2941:
	adrp	x8, _gSimHiddenFallback@PAGE
	strb	wzr, [x8, _gSimHiddenFallback@PAGEOFF]
Lloh2942:
	adrp	x8, _gRemotePassThroughError@PAGE
	ldr	x0, [x8, _gRemotePassThroughError@PAGEOFF]
	str	xzr, [x8, _gRemotePassThroughError@PAGEOFF]
	b	_objc_release
	.loh AdrpAdrp	Lloh2941, Lloh2942
	.loh AdrpAdrp	Lloh2940, Lloh2941
	.loh AdrpAdrp	Lloh2939, Lloh2940
	.loh AdrpAdrp	Lloh2938, Lloh2939
	.loh AdrpAdrp	Lloh2937, Lloh2938
	.loh AdrpAdrp	Lloh2936, Lloh2937
	.loh AdrpAdrp	Lloh2935, Lloh2936
	.loh AdrpAdrp	Lloh2934, Lloh2935
	.loh AdrpAdrp	Lloh2933, Lloh2934
	.loh AdrpAdrp	Lloh2932, Lloh2933
	.loh AdrpAdrp	Lloh2931, Lloh2932
	.loh AdrpAdrp	Lloh2930, Lloh2931
	.loh AdrpAdrp	Lloh2929, Lloh2930
	.loh AdrpAdrp	Lloh2928, Lloh2929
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
	cbnz	x0, LBB49_2
; %bb.1:
Lloh2943:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
Lloh2944:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh2945:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.688@PAGE
Lloh2946:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.688@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, _gRetiredProxies@PAGEOFF]
	str	x0, [x20, _gRetiredProxies@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x20, _gRetiredProxies@PAGEOFF]
LBB49_2:
Lloh2947:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh2948:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2322
	brk	#0xc471
Ltmp2322:
	b	_objc_release
	.loh AdrpLdr	Lloh2945, Lloh2946
	.loh AdrpAdrp	Lloh2943, Lloh2945
	.loh AdrpLdr	Lloh2943, Lloh2944
	.loh AdrpLdr	Lloh2947, Lloh2948
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function tsp_active_scene
_tsp_active_scene:                      ; @tsp_active_scene
Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception28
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
Lloh2949:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2950:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2951:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2952:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1081@PAGE
Lloh2953:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1081@PAGEOFF]
Lloh2954:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGE
Lloh2955:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGEOFF]
Ltmp2145:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2146:
; %bb.1:
Ltmp2147:
	mov	x19, x0
Lloh2956:
	adrp	x0, l__unnamed_cfstring_.1098@PAGE
Lloh2957:
	add	x0, x0, l__unnamed_cfstring_.1098@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp2148:
; %bb.2:
Ltmp2149:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp2150:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.692@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB50_26
; %bb.4:
Ltmp2152:
Lloh2958:
	adrp	x0, l__unnamed_cfstring_.1098@PAGE
Lloh2959:
	add	x0, x0, l__unnamed_cfstring_.1098@PAGEOFF
	bl	_NSSelectorFromString
Ltmp2153:
; %bb.5:
	mov	x2, x0
Lloh2960:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1100@PAGE
Lloh2961:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1100@PAGEOFF]
Ltmp2154:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2155:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
Ltmp2157:
Lloh2962:
	adrp	x0, l__unnamed_nsarray_.1109@PAGE
Lloh2963:
	add	x0, x0, l__unnamed_nsarray_.1109@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2158:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB50_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh2964:
	adrp	x25, l__unnamed_nsarray_.1109@PAGE
Lloh2965:
	add	x25, x25, l__unnamed_nsarray_.1109@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.1110@PAGE
LBB50_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB50_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB50_10:                               ;   Parent Loop BB50_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB50_12
; %bb.11:                               ;   in Loop: Header=BB50_10 Depth=2
Ltmp2160:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp2161:
LBB50_12:                               ;   in Loop: Header=BB50_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp2163:
	bl	_NSSelectorFromString
Ltmp2164:
; %bb.13:                               ;   in Loop: Header=BB50_10 Depth=2
	cbz	x28, LBB50_21
; %bb.14:                               ;   in Loop: Header=BB50_10 Depth=2
Ltmp2165:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp2166:
; %bb.15:                               ;   in Loop: Header=BB50_10 Depth=2
	tbz	w0, #0, LBB50_21
; %bb.16:                               ;   in Loop: Header=BB50_10 Depth=2
Ltmp2168:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2169:
; %bb.17:                               ;   in Loop: Header=BB50_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.1110@PAGEOFF]
Ltmp2170:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2171:
; %bb.18:                               ;   in Loop: Header=BB50_10 Depth=2
Ltmp2172:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp2173:
; %bb.19:                               ;   in Loop: Header=BB50_10 Depth=2
	tbnz	w0, #0, LBB50_50
; %bb.20:                               ;   in Loop: Header=BB50_10 Depth=2
Ltmp2175:
	mov	x0, x21
	bl	_objc_release
Ltmp2176:
LBB50_21:                               ;   in Loop: Header=BB50_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB50_10
; %bb.22:                               ;   in Loop: Header=BB50_9 Depth=1
Ltmp2177:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2178:
; %bb.23:                               ;   in Loop: Header=BB50_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB50_9
LBB50_24:
Ltmp2180:
	mov	x0, x28
	bl	_objc_release
Ltmp2181:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB50_26:
Ltmp2182:
Lloh2966:
	adrp	x0, l__unnamed_cfstring_.1113@PAGE
Lloh2967:
	add	x0, x0, l__unnamed_cfstring_.1113@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp2183:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh2968:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1115@PAGE
Lloh2969:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1115@PAGEOFF]
Ltmp2185:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2186:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.692@PAGEOFF]
Ltmp2187:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2188:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB50_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.1110@PAGE
LBB50_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB50_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh2970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1117@PAGE
Lloh2971:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.1117@PAGEOFF]
LBB50_32:                               ;   Parent Loop BB50_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB50_34
; %bb.33:                               ;   in Loop: Header=BB50_32 Depth=2
Ltmp2190:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp2191:
LBB50_34:                               ;   in Loop: Header=BB50_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.1110@PAGEOFF]
Ltmp2192:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp2193:
; %bb.35:                               ;   in Loop: Header=BB50_32 Depth=2
Ltmp2194:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp2195:
; %bb.36:                               ;   in Loop: Header=BB50_32 Depth=2
	tbz	w0, #0, LBB50_45
; %bb.37:                               ;   in Loop: Header=BB50_32 Depth=2
	cbz	x22, LBB50_40
; %bb.38:                               ;   in Loop: Header=BB50_32 Depth=2
Ltmp2197:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp2198:
; %bb.39:                               ;   in Loop: Header=BB50_32 Depth=2
	mov	x27, x0
	b	LBB50_41
LBB50_40:                               ;   in Loop: Header=BB50_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB50_41:                               ;   in Loop: Header=BB50_32 Depth=2
Ltmp2199:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp2200:
; %bb.42:                               ;   in Loop: Header=BB50_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB50_45
; %bb.43:                               ;   in Loop: Header=BB50_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp2202:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2203:
; %bb.44:                               ;   in Loop: Header=BB50_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB50_45:                               ;   in Loop: Header=BB50_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB50_32
; %bb.46:                               ;   in Loop: Header=BB50_31 Depth=1
Ltmp2204:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp2205:
; %bb.47:                               ;   in Loop: Header=BB50_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB50_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB50_50
LBB50_49:
	mov	x21, #0                         ; =0x0
LBB50_50:
Ltmp2207:
	mov	x0, x28
	bl	_objc_release
Ltmp2208:
; %bb.51:
Ltmp2209:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp2210:
LBB50_52:
	ldur	x8, [x29, #-96]
Lloh2972:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2973:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2974:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB50_54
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
	tbz	x16, #62, Ltmp2323
	brk	#0xc471
Ltmp2323:
	b	_objc_autoreleaseReturnValue
LBB50_54:
	bl	___stack_chk_fail
LBB50_55:
Ltmp2159:
	b	LBB50_69
LBB50_56:
Ltmp2184:
	b	LBB50_69
LBB50_57:
Ltmp2179:
	b	LBB50_69
LBB50_58:
Ltmp2156:
	b	LBB50_69
LBB50_59:
Ltmp2189:
	b	LBB50_69
LBB50_60:
Ltmp2151:
	b	LBB50_69
LBB50_61:
Ltmp2206:
	b	LBB50_69
LBB50_62:
Ltmp2162:
	b	LBB50_69
LBB50_63:
Ltmp2174:
	b	LBB50_69
LBB50_64:
Ltmp2167:
	b	LBB50_69
LBB50_65:
Ltmp2211:
LBB50_66:
	bl	__Unwind_Resume
LBB50_67:
Ltmp2201:
	b	LBB50_69
LBB50_68:
Ltmp2196:
LBB50_69:
	cmp	w1, #1
	b.ne	LBB50_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB50_52
	.loh AdrpLdr	Lloh2954, Lloh2955
	.loh AdrpAdrp	Lloh2952, Lloh2954
	.loh AdrpLdr	Lloh2952, Lloh2953
	.loh AdrpLdrGotLdr	Lloh2949, Lloh2950, Lloh2951
	.loh AdrpAdd	Lloh2956, Lloh2957
	.loh AdrpAdd	Lloh2958, Lloh2959
	.loh AdrpLdr	Lloh2960, Lloh2961
	.loh AdrpAdd	Lloh2962, Lloh2963
	.loh AdrpAdd	Lloh2964, Lloh2965
	.loh AdrpAdd	Lloh2966, Lloh2967
	.loh AdrpLdr	Lloh2968, Lloh2969
	.loh AdrpLdr	Lloh2970, Lloh2971
	.loh AdrpLdrGotLdr	Lloh2972, Lloh2973, Lloh2974
Lfunc_end28:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table50:
Lexception28:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase28-Lttbaseref28
Lttbaseref28:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end28-Lcst_begin28
Lcst_begin28:
	.uleb128 Ltmp2145-Lfunc_begin28         ; >> Call Site 1 <<
	.uleb128 Ltmp2150-Ltmp2145              ;   Call between Ltmp2145 and Ltmp2150
	.uleb128 Ltmp2151-Lfunc_begin28         ;     jumps to Ltmp2151
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2152-Lfunc_begin28         ; >> Call Site 2 <<
	.uleb128 Ltmp2155-Ltmp2152              ;   Call between Ltmp2152 and Ltmp2155
	.uleb128 Ltmp2156-Lfunc_begin28         ;     jumps to Ltmp2156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2157-Lfunc_begin28         ; >> Call Site 3 <<
	.uleb128 Ltmp2158-Ltmp2157              ;   Call between Ltmp2157 and Ltmp2158
	.uleb128 Ltmp2159-Lfunc_begin28         ;     jumps to Ltmp2159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2160-Lfunc_begin28         ; >> Call Site 4 <<
	.uleb128 Ltmp2161-Ltmp2160              ;   Call between Ltmp2160 and Ltmp2161
	.uleb128 Ltmp2162-Lfunc_begin28         ;     jumps to Ltmp2162
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2163-Lfunc_begin28         ; >> Call Site 5 <<
	.uleb128 Ltmp2166-Ltmp2163              ;   Call between Ltmp2163 and Ltmp2166
	.uleb128 Ltmp2167-Lfunc_begin28         ;     jumps to Ltmp2167
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2168-Lfunc_begin28         ; >> Call Site 6 <<
	.uleb128 Ltmp2173-Ltmp2168              ;   Call between Ltmp2168 and Ltmp2173
	.uleb128 Ltmp2174-Lfunc_begin28         ;     jumps to Ltmp2174
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2175-Lfunc_begin28         ; >> Call Site 7 <<
	.uleb128 Ltmp2176-Ltmp2175              ;   Call between Ltmp2175 and Ltmp2176
	.uleb128 Ltmp2211-Lfunc_begin28         ;     jumps to Ltmp2211
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2177-Lfunc_begin28         ; >> Call Site 8 <<
	.uleb128 Ltmp2178-Ltmp2177              ;   Call between Ltmp2177 and Ltmp2178
	.uleb128 Ltmp2179-Lfunc_begin28         ;     jumps to Ltmp2179
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2180-Lfunc_begin28         ; >> Call Site 9 <<
	.uleb128 Ltmp2181-Ltmp2180              ;   Call between Ltmp2180 and Ltmp2181
	.uleb128 Ltmp2211-Lfunc_begin28         ;     jumps to Ltmp2211
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2182-Lfunc_begin28         ; >> Call Site 10 <<
	.uleb128 Ltmp2183-Ltmp2182              ;   Call between Ltmp2182 and Ltmp2183
	.uleb128 Ltmp2184-Lfunc_begin28         ;     jumps to Ltmp2184
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2185-Lfunc_begin28         ; >> Call Site 11 <<
	.uleb128 Ltmp2188-Ltmp2185              ;   Call between Ltmp2185 and Ltmp2188
	.uleb128 Ltmp2189-Lfunc_begin28         ;     jumps to Ltmp2189
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2190-Lfunc_begin28         ; >> Call Site 12 <<
	.uleb128 Ltmp2195-Ltmp2190              ;   Call between Ltmp2190 and Ltmp2195
	.uleb128 Ltmp2196-Lfunc_begin28         ;     jumps to Ltmp2196
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2197-Lfunc_begin28         ; >> Call Site 13 <<
	.uleb128 Ltmp2200-Ltmp2197              ;   Call between Ltmp2197 and Ltmp2200
	.uleb128 Ltmp2201-Lfunc_begin28         ;     jumps to Ltmp2201
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2200-Lfunc_begin28         ; >> Call Site 14 <<
	.uleb128 Ltmp2202-Ltmp2200              ;   Call between Ltmp2200 and Ltmp2202
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2202-Lfunc_begin28         ; >> Call Site 15 <<
	.uleb128 Ltmp2203-Ltmp2202              ;   Call between Ltmp2202 and Ltmp2203
	.uleb128 Ltmp2211-Lfunc_begin28         ;     jumps to Ltmp2211
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2204-Lfunc_begin28         ; >> Call Site 16 <<
	.uleb128 Ltmp2205-Ltmp2204              ;   Call between Ltmp2204 and Ltmp2205
	.uleb128 Ltmp2206-Lfunc_begin28         ;     jumps to Ltmp2206
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2207-Lfunc_begin28         ; >> Call Site 17 <<
	.uleb128 Ltmp2210-Ltmp2207              ;   Call between Ltmp2207 and Ltmp2210
	.uleb128 Ltmp2211-Lfunc_begin28         ;     jumps to Ltmp2211
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2210-Lfunc_begin28         ; >> Call Site 18 <<
	.uleb128 Lfunc_end28-Ltmp2210           ;   Call between Ltmp2210 and Lfunc_end28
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
Ltmp2324:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2324
Lttbase28:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __tsp_fast_timer_start_block_invoke
lCPI51_0:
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
	b.ne	LBB51_27
; %bb.1:
Lloh2975:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh2976:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2977:
	ldr	w8, [x8]
Lloh2978:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh2979:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh2980:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB51_3
; %bb.2:
	bl	_tsp_fast_timer_stop
Lloh2981:
	adrp	x19, _gLock@PAGE
Lloh2982:
	add	x19, x19, _gLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh2983:
	adrp	x8, _gShared@PAGE
Lloh2984:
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
Lloh2985:
	adrp	x8, _gPassThrough@PAGE
Lloh2986:
	add	x8, x8, _gPassThrough@PAGEOFF
	stlr	wzr, [x8]
Lloh2987:
	adrp	x0, _gMachine@PAGE
Lloh2988:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_end
Lloh2989:
	adrp	x8, _gSessionActive@PAGE
	strb	wzr, [x8, _gSessionActive@PAGEOFF]
Lloh2990:
	adrp	x8, _gSimulated@PAGE
	strb	wzr, [x8, _gSimulated@PAGEOFF]
Lloh2991:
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
	tbz	x16, #62, Ltmp2325
	brk	#0xc471
Ltmp2325:
	b	_tsp_button_retire
LBB51_3:
	bl	_tsp_drop_stale_button
	adrp	x8, _gSessionActive@PAGE
	ldrb	w8, [x8, _gSessionActive@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB51_8
; %bb.4:
Lloh2992:
	adrp	x0, _gMachine@PAGE
Lloh2993:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_holding
	cbz	w0, LBB51_8
; %bb.5:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh2994:
	adrp	x20, _gLock@PAGE
Lloh2995:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh2996:
	adrp	x8, _gShared@PAGE
Lloh2997:
	add	x8, x8, _gShared@PAGEOFF
	ldr	w19, [x8, #208]
	ldr	w21, [x8, #56]
	ldp	w22, w23, [x8]
	ldp	d9, d10, [x8, #160]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	cbz	w23, LBB51_9
; %bb.6:
Lloh2998:
	adrp	x8, _gSimulatedUntil@PAGE
Lloh2999:
	ldr	d0, [x8, _gSimulatedUntil@PAGEOFF]
	fcmp	d8, d0
	b.lt	LBB51_9
; %bb.7:
Lloh3000:
	adrp	x1, l__unnamed_cfstring_.1062@PAGE
Lloh3001:
	add	x1, x1, l__unnamed_cfstring_.1062@PAGEOFF
	b	LBB51_22
LBB51_8:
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
	tbz	x16, #62, Ltmp2326
	brk	#0xc471
Ltmp2326:
	b	_tsp_fast_timer_stop
LBB51_9:
	cbz	w22, LBB51_21
; %bb.10:
	adrp	x22, _gMachine@PAGE
	ldr	w8, [x22, _gMachine@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB51_13
; %bb.11:
	cbz	w21, LBB51_13
; %bb.12:
Lloh3002:
	adrp	x8, _gCfg@PAGE+64
Lloh3003:
	ldr	d3, [x8, _gCfg@PAGEOFF+64]
Lloh3004:
	adrp	x19, _gMachine@PAGE
Lloh3005:
	add	x19, x19, _gMachine@PAGEOFF
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_tsp_machine_move
	mov	x0, x19
	bl	_tsp_machine_spamming
	cbz	w0, LBB51_23
LBB51_13:
Lloh3006:
	adrp	x19, _gMachine@PAGE
Lloh3007:
	add	x19, x19, _gMachine@PAGEOFF
	mov	x0, x19
	bl	_tsp_machine_spamming
	mov	x21, x0
	str	wzr, [sp, #60]
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
Lloh3008:
	adrp	x8, lCPI51_0@PAGE
Lloh3009:
	ldr	d11, [x8, lCPI51_0@PAGEOFF]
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
Lloh3010:
	adrp	x20, _gCfg@PAGE
Lloh3011:
	add	x20, x20, _gCfg@PAGEOFF
	add	x2, sp, #60
	mov	x0, x19
	mov.16b	v0, v8
	mov	x1, x20
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_tsp_machine_tick
	mov	x19, x0
	cbnz	w21, LBB51_16
; %bb.14:
Lloh3012:
	adrp	x0, _gMachine@PAGE
Lloh3013:
	add	x0, x0, _gMachine@PAGEOFF
	bl	_tsp_machine_spamming
	cbz	w0, LBB51_16
; %bb.15:
Lloh3014:
	adrp	x8, _gLongPressStarts@PAGE
	ldr	x9, [x8, _gLongPressStarts@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gLongPressStarts@PAGEOFF]
Lloh3015:
	adrp	x8, _gLastAction@PAGE
	ldr	x0, [x8, _gLastAction@PAGEOFF]
Lloh3016:
	adrp	x9, l__unnamed_cfstring_.1244@PAGE
Lloh3017:
	add	x9, x9, l__unnamed_cfstring_.1244@PAGEOFF
	str	x9, [x8, _gLastAction@PAGEOFF]
	bl	_objc_release
Lloh3018:
	adrp	x8, _gButtonUx@PAGE
Lloh3019:
	ldr	d10, [x8, _gButtonUx@PAGEOFF]
Lloh3020:
	adrp	x8, _gButtonUy@PAGE
Lloh3021:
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
Lloh3022:
	adrp	x0, l__unnamed_cfstring_.1247@PAGE
Lloh3023:
	add	x0, x0, l__unnamed_cfstring_.1247@PAGEOFF
	str	d10, [sp]
	bl	_rl_log
LBB51_16:
	cbz	w19, LBB51_27
; %bb.17:
	ldr	w8, [sp, #60]
	cmp	w8, #3
	b.eq	LBB51_26
; %bb.18:
	cmp	w8, #2
	b.eq	LBB51_24
; %bb.19:
	cmp	w8, #1
	b.ne	LBB51_27
; %bb.20:
	mov.16b	v0, v8
	bl	_tsp_do_tap_down
	b	LBB51_27
LBB51_21:
Lloh3024:
	adrp	x1, l__unnamed_cfstring_.1241@PAGE
Lloh3025:
	add	x1, x1, l__unnamed_cfstring_.1241@PAGEOFF
LBB51_22:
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
	tbz	x16, #62, Ltmp2327
	brk	#0xc471
Ltmp2327:
	b	_tsp_end_session
LBB51_23:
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
	tbz	x16, #62, Ltmp2328
	brk	#0xc471
Ltmp2328:
	b	_tsp_apply_button_style
LBB51_24:
	mov.16b	v0, v8
	bl	_tsp_do_tap_up
	ldr	w8, [x22, _gMachine@PAGEOFF]
	cmp	w8, #4
	b.ne	LBB51_27
; %bb.25:
	adrp	x8, _gSpamFault@PAGE
	ldrb	w8, [x8, _gSpamFault@PAGEOFF]
	tbnz	w8, #0, LBB51_27
LBB51_26:
Lloh3026:
	adrp	x0, l__unnamed_cfstring_.1250@PAGE
Lloh3027:
	add	x0, x0, l__unnamed_cfstring_.1250@PAGEOFF
	bl	_tsp_finish_spam
LBB51_27:
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #96]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #80]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
	.loh AdrpLdrGotLdr	Lloh2978, Lloh2979, Lloh2980
	.loh AdrpLdrGotLdr	Lloh2975, Lloh2976, Lloh2977
	.loh AdrpAdrp	Lloh2990, Lloh2991
	.loh AdrpAdrp	Lloh2989, Lloh2990
	.loh AdrpAdd	Lloh2987, Lloh2988
	.loh AdrpAdd	Lloh2985, Lloh2986
	.loh AdrpAdd	Lloh2983, Lloh2984
	.loh AdrpAdd	Lloh2981, Lloh2982
	.loh AdrpAdd	Lloh2992, Lloh2993
	.loh AdrpAdd	Lloh2996, Lloh2997
	.loh AdrpAdd	Lloh2994, Lloh2995
	.loh AdrpLdr	Lloh2998, Lloh2999
	.loh AdrpAdd	Lloh3000, Lloh3001
	.loh AdrpAdd	Lloh3004, Lloh3005
	.loh AdrpLdr	Lloh3002, Lloh3003
	.loh AdrpAdd	Lloh3010, Lloh3011
	.loh AdrpLdr	Lloh3008, Lloh3009
	.loh AdrpAdd	Lloh3006, Lloh3007
	.loh AdrpAdd	Lloh3012, Lloh3013
	.loh AdrpAdd	Lloh3022, Lloh3023
	.loh AdrpLdr	Lloh3020, Lloh3021
	.loh AdrpAdrp	Lloh3018, Lloh3020
	.loh AdrpLdr	Lloh3018, Lloh3019
	.loh AdrpAdd	Lloh3016, Lloh3017
	.loh AdrpAdrp	Lloh3014, Lloh3015
	.loh AdrpAdd	Lloh3024, Lloh3025
	.loh AdrpAdd	Lloh3026, Lloh3027
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_do_tap_down
lCPI52_0:
	.quad	0x412e848000000000              ; double 1.0E+6
lCPI52_1:
	.quad	0x408f400000000000              ; double 1000
lCPI52_2:
	.quad	0x40ed4c0000000000              ; double 6.0E+4
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_do_tap_down:                       ; @tsp_do_tap_down
	.cfi_startproc
; %bb.0:
Lloh3028:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh3029:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh3030:
	ldr	w8, [x8]
Lloh3031:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh3032:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh3033:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB52_29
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
Lloh3034:
	adrp	x27, _gCfg@PAGE
Lloh3035:
	add	x27, x27, _gCfg@PAGEOFF
	ldr	w19, [x27, #80]
Lloh3036:
	adrp	x8, _gButtonUx@PAGE
Lloh3037:
	ldr	d9, [x8, _gButtonUx@PAGEOFF]
Lloh3038:
	adrp	x8, _gButtonUy@PAGE
Lloh3039:
	ldr	d10, [x8, _gButtonUy@PAGEOFF]
	ldr	d11, [x27]
	ldp	d13, d12, [sp, #152]
	mov	w0, #16961                      ; =0x4241
	movk	w0, #15, lsl #16
	bl	_arc4random_uniform
	ucvtf	d0, w0
Lloh3040:
	adrp	x8, lCPI52_0@PAGE
Lloh3041:
	ldr	d15, [x8, lCPI52_0@PAGEOFF]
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
	cbz	w0, LBB52_8
; %bb.2:
	ldp	d1, d0, [sp, #136]
Lloh3042:
	adrp	x0, l__unnamed_cfstring_.579@PAGE
Lloh3043:
	add	x0, x0, l__unnamed_cfstring_.579@PAGEOFF
Lloh3044:
	adrp	x2, l__unnamed_cfstring_.547@PAGE
Lloh3045:
	add	x2, x2, l__unnamed_cfstring_.547@PAGEOFF
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh3046:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh3047:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh3048:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh3049:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh3050:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh3051:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB52_10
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
	b.le	LBB52_13
; %bb.4:
	fsub	d0, d8, d0
Lloh3052:
	adrp	x8, lCPI52_1@PAGE
Lloh3053:
	ldr	d1, [x8, lCPI52_1@PAGEOFF]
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
	b.eq	LBB52_13
; %bb.5:
Lloh3054:
	adrp	x8, lCPI52_2@PAGE
Lloh3055:
	ldr	d0, [x8, lCPI52_2@PAGEOFF]
	fcmp	d9, d0
	b.pl	LBB52_13
; %bb.6:
	adrp	x9, _gIntervalSampleCount@PAGE
	ldrsw	x8, [x9, _gIntervalSampleCount@PAGEOFF]
	cmp	w8, #63
	b.gt	LBB52_12
; %bb.7:
	add	w10, w8, #1
	str	w10, [x9, _gIntervalSampleCount@PAGEOFF]
Lloh3056:
	adrp	x9, _gIntervalSamples@PAGE
Lloh3057:
	add	x9, x9, _gIntervalSamples@PAGEOFF
	str	d9, [x9, x8, lsl #3]
	b	LBB52_13
LBB52_8:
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
Lloh3058:
	adrp	x9, l__unnamed_cfstring_.1253@PAGE
Lloh3059:
	add	x9, x9, l__unnamed_cfstring_.1253@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh3060:
	adrp	x0, _gMachine@PAGE
Lloh3061:
	add	x0, x0, _gMachine@PAGEOFF
	mov.16b	v0, v8
	bl	_tsp_machine_down_failed
	ldr	w8, [x19, _gConsecutiveFailures@PAGEOFF]
	cmp	w8, #5
	b.lt	LBB52_28
; %bb.9:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh3062:
	adrp	x0, l__unnamed_cfstring_.1256@PAGE
Lloh3063:
	add	x0, x0, l__unnamed_cfstring_.1256@PAGEOFF
	bl	_tsp_finish_spam
	b	LBB52_28
LBB52_10:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
	adrp	x22, _gConsecutiveFailures@PAGE
	ldr	w8, [x22, _gConsecutiveFailures@PAGEOFF]
	add	w8, w8, #1
	str	w8, [x22, _gConsecutiveFailures@PAGEOFF]
Lloh3064:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3065:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh3066:
	adrp	x2, l__unnamed_cfstring_.615@PAGE
Lloh3067:
	add	x2, x2, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh3068:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh3069:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Lloh3070:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh3071:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	str	x8, [sp]
Lloh3072:
	adrp	x2, l__unnamed_cfstring_.1259@PAGE
Lloh3073:
	add	x2, x2, l__unnamed_cfstring_.1259@PAGEOFF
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
Lloh3074:
	adrp	x0, _gMachine@PAGE
Lloh3075:
	add	x0, x0, _gMachine@PAGEOFF
	mov.16b	v0, v8
	bl	_tsp_machine_down_failed
	ldr	x8, [x21, _gLastError@PAGEOFF]
	ldr	w9, [x22, _gConsecutiveFailures@PAGEOFF]
	stp	x9, x8, [sp]
Lloh3076:
	adrp	x0, l__unnamed_cfstring_.1262@PAGE
Lloh3077:
	add	x0, x0, l__unnamed_cfstring_.1262@PAGEOFF
	bl	_rl_log
	ldr	w8, [x22, _gConsecutiveFailures@PAGEOFF]
	cmp	w8, #5
	b.lt	LBB52_27
; %bb.11:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh3078:
	adrp	x0, l__unnamed_cfstring_.1265@PAGE
Lloh3079:
	add	x0, x0, l__unnamed_cfstring_.1265@PAGEOFF
	bl	_tsp_finish_spam
	b	LBB52_27
LBB52_12:
Lloh3080:
	adrp	x20, _gIntervalSamples@PAGE
Lloh3081:
	add	x20, x20, _gIntervalSamples@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d9, [x20, #504]
LBB52_13:
	str	d8, [x21, _gLastDownAt@PAGEOFF]
Lloh3082:
	adrp	x8, _gPendingDown@PAGE
	mov	w21, #1                         ; =0x1
	strb	w21, [x8, _gPendingDown@PAGEOFF]
	ldp	d0, d1, [sp, #136]
Lloh3083:
	adrp	x8, _gPendingUx@PAGE
	str	d1, [x8, _gPendingUx@PAGEOFF]
Lloh3084:
	adrp	x8, _gPendingUy@PAGE
	str	d0, [x8, _gPendingUy@PAGEOFF]
Lloh3085:
	adrp	x8, _gPendingDownAt@PAGE
	str	d8, [x8, _gPendingDownAt@PAGEOFF]
Lloh3086:
	adrp	x20, _gLock@PAGE
Lloh3087:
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
	b.gt	LBB52_18
; %bb.14:
	tbnz	w8, #0, LBB52_18
; %bb.15:
	adrp	x8, _gPointSampleCount@PAGE
	ldrsw	x9, [x8, _gPointSampleCount@PAGEOFF]
	cmp	w9, #63
	b.gt	LBB52_17
; %bb.16:
Lloh3088:
	adrp	x10, _gPointXs@PAGE
Lloh3089:
	add	x10, x10, _gPointXs@PAGEOFF
	str	d9, [x10, x9, lsl #3]
Lloh3090:
	adrp	x10, _gPointYs@PAGE
Lloh3091:
	add	x10, x10, _gPointYs@PAGEOFF
	str	d10, [x10, x9, lsl #3]
	add	w9, w9, #1
	str	w9, [x8, _gPointSampleCount@PAGEOFF]
	b	LBB52_18
LBB52_17:
Lloh3092:
	adrp	x20, _gPointXs@PAGE
Lloh3093:
	add	x20, x20, _gPointXs@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
Lloh3094:
	adrp	x21, _gPointYs@PAGE
Lloh3095:
	add	x21, x21, _gPointYs@PAGEOFF
	add	x1, x21, #8
	mov	x0, x21
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d9, [x20, #504]
	str	d10, [x21, #504]
LBB52_18:
Lloh3096:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh3097:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh3098:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh3099:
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
Lloh3100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh3101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh3102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1281@PAGE
Lloh3103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1281@PAGEOFF]
Lloh3104:
	adrp	x8, l__unnamed_cfstring_.1279@PAGE
Lloh3105:
	add	x8, x8, l__unnamed_cfstring_.1279@PAGEOFF
	stp	x8, xzr, [sp, #96]
Lloh3106:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.1276@PAGE
Lloh3107:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.1276@PAGEOFF
Lloh3108:
	adrp	x9, l__unnamed_cfstring_.1274@PAGE
Lloh3109:
	add	x9, x9, l__unnamed_cfstring_.1274@PAGEOFF
	stp	x9, x8, [sp, #80]
Lloh3110:
	adrp	x8, l__unnamed_cfstring_.865@PAGE
Lloh3111:
	add	x8, x8, l__unnamed_cfstring_.865@PAGEOFF
Lloh3112:
	adrp	x9, l__unnamed_cfstring_.1271@PAGE
Lloh3113:
	add	x9, x9, l__unnamed_cfstring_.1271@PAGEOFF
	stp	x8, x0, [sp, #64]
	stp	x9, x25, [sp, #48]
Lloh3114:
	adrp	x8, l__unnamed_cfstring_.1268@PAGE
Lloh3115:
	add	x8, x8, l__unnamed_cfstring_.1268@PAGEOFF
	stp	x8, x24, [sp, #32]
Lloh3116:
	adrp	x8, l__unnamed_cfstring_.585@PAGE
Lloh3117:
	add	x8, x8, l__unnamed_cfstring_.585@PAGEOFF
Lloh3118:
	adrp	x9, l__unnamed_cfstring_.582@PAGE
Lloh3119:
	add	x9, x9, l__unnamed_cfstring_.582@PAGEOFF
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
	cbnz	x0, LBB52_20
; %bb.19:
Lloh3120:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGE
Lloh3121:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.686@PAGEOFF]
Lloh3122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.688@PAGE
Lloh3123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.688@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x23, _gLastPoints@PAGEOFF]
	str	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
LBB52_20:
Lloh3124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.702@PAGE
Lloh3125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.702@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
Lloh3126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1283@PAGE
Lloh3127:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.1283@PAGEOFF]
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #13
	adrp	x24, _gButtonUx@PAGE
	adrp	x25, _gButtonUy@PAGE
	b.lt	LBB52_23
; %bb.21:
Lloh3128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1285@PAGE
Lloh3129:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1285@PAGEOFF]
LBB52_22:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x23, _gLastPoints@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #12
	b.gt	LBB52_22
LBB52_23:
	adrp	x8, _gLastRecord@PAGE
	ldr	x21, [x8, _gLastRecord@PAGEOFF]
	str	x20, [x8, _gLastRecord@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
Lloh3130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh3131:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gLastPoint@PAGE
	ldr	x8, [x9, _gLastPoint@PAGEOFF]
	str	x0, [x9, _gLastPoint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh3132:
	adrp	x8, _gDowns@PAGE
Lloh3133:
	ldr	x20, [x8, _gDowns@PAGEOFF]
	cmp	x20, #11
	b.lt	LBB52_25
; %bb.24:
	mov	x8, #-8608480567731124088       ; =0x8888888888888888
	movk	x8, #34953
	umulh	x8, x20, x8
	lsr	x8, x8, #3
	sub	x8, x8, x8, lsl #4
	add	x8, x20, x8
	cbnz	x8, LBB52_26
LBB52_25:
	ldp	d9, d8, [sp, #136]
	ldp	d11, d10, [sp, #120]
	ldr	d12, [x24, _gButtonUx@PAGEOFF]
	ldr	d13, [x25, _gButtonUy@PAGEOFF]
	ldr	d14, [x27]
	ldr	w0, [x27, #80]
	bl	_tsp_shape_name
Lloh3134:
	adrp	x8, _gMachine@PAGE+104
Lloh3135:
	ldr	d0, [x8, _gMachine@PAGEOFF+104]
	str	d0, [sp, #72]
	str	x0, [sp, #64]
	stp	d13, d14, [sp, #48]
	stp	d11, d12, [sp, #32]
	stp	d9, d10, [sp, #16]
	str	d8, [sp, #8]
Lloh3136:
	adrp	x0, l__unnamed_cfstring_.1288@PAGE
Lloh3137:
	add	x0, x0, l__unnamed_cfstring_.1288@PAGEOFF
	str	x20, [sp]
	bl	_rl_log
LBB52_26:
	bl	_tsp_apply_button_style
LBB52_27:
	mov	x0, x19
	bl	_objc_release
LBB52_28:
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
LBB52_29:
	ret
	.loh AdrpLdrGotLdr	Lloh3031, Lloh3032, Lloh3033
	.loh AdrpLdrGotLdr	Lloh3028, Lloh3029, Lloh3030
	.loh AdrpLdr	Lloh3040, Lloh3041
	.loh AdrpLdr	Lloh3038, Lloh3039
	.loh AdrpAdrp	Lloh3036, Lloh3038
	.loh AdrpLdr	Lloh3036, Lloh3037
	.loh AdrpAdd	Lloh3034, Lloh3035
	.loh AdrpLdr	Lloh3050, Lloh3051
	.loh AdrpAdd	Lloh3048, Lloh3049
	.loh AdrpLdr	Lloh3046, Lloh3047
	.loh AdrpAdd	Lloh3044, Lloh3045
	.loh AdrpAdd	Lloh3042, Lloh3043
	.loh AdrpLdr	Lloh3052, Lloh3053
	.loh AdrpLdr	Lloh3054, Lloh3055
	.loh AdrpAdd	Lloh3056, Lloh3057
	.loh AdrpAdd	Lloh3060, Lloh3061
	.loh AdrpAdd	Lloh3058, Lloh3059
	.loh AdrpAdd	Lloh3062, Lloh3063
	.loh AdrpAdd	Lloh3076, Lloh3077
	.loh AdrpAdd	Lloh3074, Lloh3075
	.loh AdrpAdd	Lloh3072, Lloh3073
	.loh AdrpLdr	Lloh3070, Lloh3071
	.loh AdrpAdd	Lloh3068, Lloh3069
	.loh AdrpAdd	Lloh3066, Lloh3067
	.loh AdrpLdr	Lloh3064, Lloh3065
	.loh AdrpAdd	Lloh3078, Lloh3079
	.loh AdrpAdd	Lloh3080, Lloh3081
	.loh AdrpAdd	Lloh3086, Lloh3087
	.loh AdrpAdrp	Lloh3084, Lloh3085
	.loh AdrpAdrp	Lloh3083, Lloh3084
	.loh AdrpAdrp	Lloh3082, Lloh3083
	.loh AdrpAdd	Lloh3090, Lloh3091
	.loh AdrpAdd	Lloh3088, Lloh3089
	.loh AdrpAdd	Lloh3094, Lloh3095
	.loh AdrpAdd	Lloh3092, Lloh3093
	.loh AdrpAdd	Lloh3118, Lloh3119
	.loh AdrpAdd	Lloh3116, Lloh3117
	.loh AdrpAdd	Lloh3114, Lloh3115
	.loh AdrpAdd	Lloh3112, Lloh3113
	.loh AdrpAdd	Lloh3110, Lloh3111
	.loh AdrpAdd	Lloh3108, Lloh3109
	.loh AdrpAdd	Lloh3106, Lloh3107
	.loh AdrpAdd	Lloh3104, Lloh3105
	.loh AdrpAdrp	Lloh3102, Lloh3104
	.loh AdrpLdr	Lloh3102, Lloh3103
	.loh AdrpLdr	Lloh3100, Lloh3101
	.loh AdrpLdr	Lloh3098, Lloh3099
	.loh AdrpAdrp	Lloh3096, Lloh3098
	.loh AdrpLdr	Lloh3096, Lloh3097
	.loh AdrpLdr	Lloh3122, Lloh3123
	.loh AdrpAdrp	Lloh3120, Lloh3122
	.loh AdrpLdr	Lloh3120, Lloh3121
	.loh AdrpLdr	Lloh3126, Lloh3127
	.loh AdrpLdr	Lloh3124, Lloh3125
	.loh AdrpLdr	Lloh3128, Lloh3129
	.loh AdrpLdr	Lloh3132, Lloh3133
	.loh AdrpLdr	Lloh3130, Lloh3131
	.loh AdrpAdd	Lloh3136, Lloh3137
	.loh AdrpLdr	Lloh3134, Lloh3135
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function tsp_do_tap_up
lCPI53_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_tsp_do_tap_up:                         ; @tsp_do_tap_up
Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception29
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
	tbz	w8, #0, LBB53_4
; %bb.1:
Lloh3138:
	adrp	x8, _gPendingUx@PAGE
Lloh3139:
	ldr	d8, [x8, _gPendingUx@PAGEOFF]
Lloh3140:
	adrp	x8, _gPendingUy@PAGE
Lloh3141:
	ldr	d9, [x8, _gPendingUy@PAGEOFF]
Lloh3142:
	adrp	x8, _gPendingDownAt@PAGE
Lloh3143:
	ldr	d1, [x8, _gPendingDownAt@PAGEOFF]
	fsub	d0, d0, d1
Lloh3144:
	adrp	x8, lCPI53_0@PAGE
Lloh3145:
	ldr	d1, [x8, lCPI53_0@PAGEOFF]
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
Lloh3146:
	adrp	x0, l__unnamed_cfstring_.931@PAGE
Lloh3147:
	add	x0, x0, l__unnamed_cfstring_.931@PAGEOFF
Lloh3148:
	adrp	x2, l__unnamed_cfstring_.547@PAGE
Lloh3149:
	add	x2, x2, l__unnamed_cfstring_.547@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh3150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh3151:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh3152:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh3153:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh3154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh3155:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	cbz	w21, LBB53_5
; %bb.2:
Lloh3156:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh3157:
	adrp	x8, _gTaps@PAGE
	ldr	x9, [x8, _gTaps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gTaps@PAGEOFF]
	adrp	x9, _gHoldSampleCount@PAGE
	ldrsw	x8, [x9, _gHoldSampleCount@PAGEOFF]
	cmp	w8, #63
	b.gt	LBB53_15
; %bb.3:
	add	w10, w8, #1
	str	w10, [x9, _gHoldSampleCount@PAGEOFF]
Lloh3158:
	adrp	x9, _gHoldSamples@PAGE
Lloh3159:
	add	x9, x9, _gHoldSamples@PAGEOFF
	str	d10, [x9, x8, lsl #3]
	b	LBB53_16
LBB53_4:
Lloh3160:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh3161:
	adrp	x8, _gLastError@PAGE
	ldr	x19, [x8, _gLastError@PAGEOFF]
Lloh3162:
	adrp	x9, l__unnamed_cfstring_.1291@PAGE
Lloh3163:
	add	x9, x9, l__unnamed_cfstring_.1291@PAGEOFF
	str	x9, [x8, _gLastError@PAGEOFF]
	b	LBB53_25
LBB53_5:
Lloh3164:
	adrp	x2, l__unnamed_cfstring_.615@PAGE
Lloh3165:
	add	x2, x2, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh3166:
	adrp	x8, l__unnamed_cfstring_.1294@PAGE
Lloh3167:
	add	x8, x8, l__unnamed_cfstring_.1294@PAGEOFF
	cmp	x0, #0
	csel	x20, x8, x0, eq
	mov	x0, x20
	bl	_objc_retain
	mov	x0, x21
	bl	_objc_release
Lloh3168:
	adrp	x8, _gFailures@PAGE
	ldr	x9, [x8, _gFailures@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFailures@PAGEOFF]
Lloh3169:
	adrp	x8, _gUpFails@PAGE
	ldr	x9, [x8, _gUpFails@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUpFails@PAGEOFF]
Lloh3170:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3171:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh3172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh3173:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	str	x20, [sp]
Lloh3174:
	adrp	x2, l__unnamed_cfstring_.1297@PAGE
Lloh3175:
	add	x2, x2, l__unnamed_cfstring_.1297@PAGEOFF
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
Lloh3176:
	adrp	x0, l__unnamed_cfstring_.1300@PAGE
Lloh3177:
	add	x0, x0, l__unnamed_cfstring_.1300@PAGEOFF
	bl	_rl_log
Ltmp2212:
Lloh3178:
	adrp	x0, l__unnamed_cfstring_.832@PAGE
Lloh3179:
	add	x0, x0, l__unnamed_cfstring_.832@PAGEOFF
Lloh3180:
	adrp	x2, l__unnamed_cfstring_.547@PAGE
Lloh3181:
	add	x2, x2, l__unnamed_cfstring_.547@PAGEOFF
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov	w1, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_touchinject_phase
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2213:
; %bb.6:
Ltmp2214:
	mov	x24, x0
Lloh3182:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh3183:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2215:
; %bb.7:
Ltmp2216:
	mov	x25, x0
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2217:
; %bb.8:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	tbnz	w26, #0, LBB53_14
; %bb.9:
Ltmp2219:
	mov	x0, #0                          ; =0x0
	bl	_touchinject_cancel_all
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2220:
; %bb.10:
Ltmp2221:
	mov	x25, x0
Lloh3184:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh3185:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2222:
; %bb.11:
Ltmp2223:
	mov	x26, x0
	mov	x1, x23
	bl	_objc_msgSend
Ltmp2224:
; %bb.12:
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
	cbz	w23, LBB53_20
; %bb.13:
	adrp	x8, _gResidualReleases@PAGE
	ldr	x9, [x8, _gResidualReleases@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gResidualReleases@PAGEOFF]
	mov	x0, x25
	bl	_objc_release
LBB53_14:
	mov	x0, x24
	bl	_objc_release
Lloh3186:
	adrp	x8, _gUps@PAGE
	ldr	x9, [x8, _gUps@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gUps@PAGEOFF]
Lloh3187:
	adrp	x8, _gCancels@PAGE
	ldr	x9, [x8, _gCancels@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gCancels@PAGEOFF]
	b	LBB53_23
LBB53_15:
Lloh3188:
	adrp	x20, _gHoldSamples@PAGE
Lloh3189:
	add	x20, x20, _gHoldSamples@PAGEOFF
	add	x1, x20, #8
	mov	x0, x20
	mov	w2, #504                        ; =0x1f8
	bl	_memmove
	str	d10, [x20, #504]
LBB53_16:
	adrp	x21, _gLastRecord@PAGE
	ldr	x8, [x21, _gLastRecord@PAGEOFF]
	cbz	x8, LBB53_18
; %bb.17:
Lloh3190:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGE
Lloh3191:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.21@PAGEOFF]
Lloh3192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh3193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, _gLastRecord@PAGEOFF]
Lloh3194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh3195:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Lloh3196:
	adrp	x3, l__unnamed_cfstring_.1279@PAGE
Lloh3197:
	add	x3, x3, l__unnamed_cfstring_.1279@PAGEOFF
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _gLastRecord@PAGEOFF]
Lloh3198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh3199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
	bl	_objc_msgSend
	adrp	x9, _gLastPoint@PAGE
	ldr	x8, [x9, _gLastPoint@PAGEOFF]
	str	x0, [x9, _gLastPoint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x20, [x21, _gLastRecord@PAGEOFF]
	b	LBB53_19
LBB53_18:
	mov	x20, #0                         ; =0x0
LBB53_19:
	strb	wzr, [x27, _gPendingDown@PAGEOFF]
	str	xzr, [x21, _gLastRecord@PAGEOFF]
	b	LBB53_24
LBB53_20:
Lloh3200:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3201:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp2225:
Lloh3202:
	adrp	x2, l__unnamed_cfstring_.615@PAGE
Lloh3203:
	add	x2, x2, l__unnamed_cfstring_.615@PAGEOFF
	mov	x0, x25
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2226:
; %bb.21:
	mov	x22, x0
Lloh3204:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh3205:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Ltmp2227:
	stp	x20, x8, [sp]
Lloh3206:
	adrp	x2, l__unnamed_cfstring_.1303@PAGE
Lloh3207:
	add	x2, x2, l__unnamed_cfstring_.1303@PAGEOFF
	mov	x0, x23
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2228:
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
LBB53_23:
	strb	wzr, [x27, _gPendingDown@PAGEOFF]
	adrp	x8, _gLastRecord@PAGE
	ldr	x0, [x8, _gLastRecord@PAGEOFF]
	str	xzr, [x8, _gLastRecord@PAGEOFF]
	bl	_objc_release
Lloh3208:
	adrp	x8, _gLastDownAt@PAGE
	str	xzr, [x8, _gLastDownAt@PAGEOFF]
Lloh3209:
	adrp	x8, _gSpamFault@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gSpamFault@PAGEOFF]
Lloh3210:
	adrp	x0, l__unnamed_cfstring_.1309@PAGE
Lloh3211:
	add	x0, x0, l__unnamed_cfstring_.1309@PAGEOFF
	bl	_tsp_finish_spam
LBB53_24:
	mov	x0, x20
	bl	_objc_release
LBB53_25:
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
	tbz	x16, #62, Ltmp2329
	brk	#0xc471
Ltmp2329:
	b	_objc_release
LBB53_26:
Ltmp2229:
	b	LBB53_28
LBB53_27:
Ltmp2218:
LBB53_28:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB53_32
; %bb.29:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x22, x0
	bl	_objc_retain
Lloh3212:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3213:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp2230:
	stp	x20, x22, [sp]
Lloh3214:
	adrp	x2, l__unnamed_cfstring_.1306@PAGE
Lloh3215:
	add	x2, x2, l__unnamed_cfstring_.1306@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2231:
; %bb.30:
	ldr	x8, [x28, _gLastError@PAGEOFF]
	str	x0, [x28, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB53_23
LBB53_31:
Ltmp2232:
	mov	x22, x0
	bl	_objc_end_catch
LBB53_32:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh3154, Lloh3155
	.loh AdrpAdd	Lloh3152, Lloh3153
	.loh AdrpLdr	Lloh3150, Lloh3151
	.loh AdrpAdd	Lloh3148, Lloh3149
	.loh AdrpAdd	Lloh3146, Lloh3147
	.loh AdrpLdr	Lloh3144, Lloh3145
	.loh AdrpAdrp	Lloh3142, Lloh3144
	.loh AdrpLdr	Lloh3142, Lloh3143
	.loh AdrpAdrp	Lloh3140, Lloh3142
	.loh AdrpLdr	Lloh3140, Lloh3141
	.loh AdrpAdrp	Lloh3138, Lloh3140
	.loh AdrpLdr	Lloh3138, Lloh3139
	.loh AdrpAdrp	Lloh3156, Lloh3157
	.loh AdrpAdd	Lloh3158, Lloh3159
	.loh AdrpAdd	Lloh3162, Lloh3163
	.loh AdrpAdrp	Lloh3160, Lloh3161
	.loh AdrpAdd	Lloh3180, Lloh3181
	.loh AdrpAdd	Lloh3178, Lloh3179
	.loh AdrpAdd	Lloh3176, Lloh3177
	.loh AdrpAdd	Lloh3174, Lloh3175
	.loh AdrpLdr	Lloh3172, Lloh3173
	.loh AdrpAdrp	Lloh3170, Lloh3172
	.loh AdrpLdr	Lloh3170, Lloh3171
	.loh AdrpAdrp	Lloh3169, Lloh3170
	.loh AdrpAdrp	Lloh3168, Lloh3169
	.loh AdrpAdd	Lloh3166, Lloh3167
	.loh AdrpAdd	Lloh3164, Lloh3165
	.loh AdrpAdd	Lloh3182, Lloh3183
	.loh AdrpAdd	Lloh3184, Lloh3185
	.loh AdrpAdrp	Lloh3186, Lloh3187
	.loh AdrpAdd	Lloh3188, Lloh3189
	.loh AdrpLdr	Lloh3198, Lloh3199
	.loh AdrpAdd	Lloh3196, Lloh3197
	.loh AdrpLdr	Lloh3194, Lloh3195
	.loh AdrpLdr	Lloh3192, Lloh3193
	.loh AdrpAdrp	Lloh3190, Lloh3192
	.loh AdrpLdr	Lloh3190, Lloh3191
	.loh AdrpAdd	Lloh3202, Lloh3203
	.loh AdrpLdr	Lloh3200, Lloh3201
	.loh AdrpAdd	Lloh3206, Lloh3207
	.loh AdrpAdd	Lloh3204, Lloh3205
	.loh AdrpAdd	Lloh3210, Lloh3211
	.loh AdrpAdrp	Lloh3208, Lloh3209
	.loh AdrpAdd	Lloh3214, Lloh3215
	.loh AdrpLdr	Lloh3212, Lloh3213
Lfunc_end29:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table53:
Lexception29:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase29-Lttbaseref29
Lttbaseref29:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end29-Lcst_begin29
Lcst_begin29:
	.uleb128 Lfunc_begin29-Lfunc_begin29    ; >> Call Site 1 <<
	.uleb128 Ltmp2212-Lfunc_begin29         ;   Call between Lfunc_begin29 and Ltmp2212
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2212-Lfunc_begin29         ; >> Call Site 2 <<
	.uleb128 Ltmp2217-Ltmp2212              ;   Call between Ltmp2212 and Ltmp2217
	.uleb128 Ltmp2218-Lfunc_begin29         ;     jumps to Ltmp2218
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2217-Lfunc_begin29         ; >> Call Site 3 <<
	.uleb128 Ltmp2219-Ltmp2217              ;   Call between Ltmp2217 and Ltmp2219
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2219-Lfunc_begin29         ; >> Call Site 4 <<
	.uleb128 Ltmp2224-Ltmp2219              ;   Call between Ltmp2219 and Ltmp2224
	.uleb128 Ltmp2229-Lfunc_begin29         ;     jumps to Ltmp2229
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2224-Lfunc_begin29         ; >> Call Site 5 <<
	.uleb128 Ltmp2225-Ltmp2224              ;   Call between Ltmp2224 and Ltmp2225
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2225-Lfunc_begin29         ; >> Call Site 6 <<
	.uleb128 Ltmp2228-Ltmp2225              ;   Call between Ltmp2225 and Ltmp2228
	.uleb128 Ltmp2229-Lfunc_begin29         ;     jumps to Ltmp2229
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp2228-Lfunc_begin29         ; >> Call Site 7 <<
	.uleb128 Ltmp2230-Ltmp2228              ;   Call between Ltmp2228 and Ltmp2230
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2230-Lfunc_begin29         ; >> Call Site 8 <<
	.uleb128 Ltmp2231-Ltmp2230              ;   Call between Ltmp2230 and Ltmp2231
	.uleb128 Ltmp2232-Lfunc_begin29         ;     jumps to Ltmp2232
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2231-Lfunc_begin29         ; >> Call Site 9 <<
	.uleb128 Lfunc_end29-Ltmp2231           ;   Call between Ltmp2231 and Lfunc_end29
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
Ltmp2330:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2330
Lttbase29:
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
Lloh3216:
	adrp	x0, _gLock@PAGE
Lloh3217:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_lock
Lloh3218:
	adrp	x8, _gShared@PAGE
Lloh3219:
	add	x8, x8, _gShared@PAGEOFF
	str	wzr, [x8, #60]
	ldr	w8, [x8]
	cbz	w8, LBB54_2
; %bb.1:
Lloh3220:
	adrp	x0, _gLock@PAGE
Lloh3221:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	bl	_tsp_fast_timer_stop
	b	LBB54_3
LBB54_2:
	adrp	x8, _gShared@PAGE+8
	str	wzr, [x8, _gShared@PAGEOFF+8]
Lloh3222:
	adrp	x0, _gLock@PAGE
Lloh3223:
	add	x0, x0, _gLock@PAGEOFF
	bl	_pthread_mutex_unlock
	bl	_tsp_fast_timer_stop
Lloh3224:
	adrp	x8, l__unnamed_cfstring_.1312@PAGE
Lloh3225:
	add	x8, x8, l__unnamed_cfstring_.1312@PAGEOFF
	cmp	x19, #0
	csel	x1, x8, x19, eq
	mov	w0, #0                          ; =0x0
	bl	_tsp_sync_pass_through
LBB54_3:
	bl	_tsp_apply_button_style
Lloh3226:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh3227:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Lloh3228:
	adrp	x9, _gTaps@PAGE
Lloh3229:
	ldr	x9, [x9, _gTaps@PAGEOFF]
Lloh3230:
	adrp	x10, _gDowns@PAGE
Lloh3231:
	ldr	x10, [x10, _gDowns@PAGEOFF]
Lloh3232:
	adrp	x11, _gUps@PAGE
Lloh3233:
	ldr	x11, [x11, _gUps@PAGEOFF]
	adrp	x12, _gSpamFault@PAGE
	ldrb	w12, [x12, _gSpamFault@PAGEOFF]
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh3234:
	adrp	x0, l__unnamed_cfstring_.1315@PAGE
Lloh3235:
	add	x0, x0, l__unnamed_cfstring_.1315@PAGEOFF
	bl	_rl_log
	adrp	x8, _gSimulated@PAGE
	ldrb	w8, [x8, _gSimulated@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB54_5
; %bb.4:
Lloh3236:
	adrp	x20, _gLock@PAGE
Lloh3237:
	add	x20, x20, _gLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
Lloh3238:
	adrp	x8, _gShared@PAGE+208
Lloh3239:
	ldr	w21, [x8, _gShared@PAGEOFF+208]
	mov	x0, x20
	bl	_pthread_mutex_unlock
Lloh3240:
	adrp	x8, l__unnamed_cfstring_.1062@PAGE
Lloh3241:
	add	x8, x8, l__unnamed_cfstring_.1062@PAGEOFF
	cmp	x19, #0
	csel	x1, x8, x19, eq
	mov	x0, x21
	bl	_tsp_end_session
LBB54_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2331
	brk	#0xc471
Ltmp2331:
	b	_objc_release
	.loh AdrpAdd	Lloh3218, Lloh3219
	.loh AdrpAdd	Lloh3216, Lloh3217
	.loh AdrpAdd	Lloh3220, Lloh3221
	.loh AdrpAdd	Lloh3224, Lloh3225
	.loh AdrpAdd	Lloh3222, Lloh3223
	.loh AdrpAdd	Lloh3234, Lloh3235
	.loh AdrpLdr	Lloh3232, Lloh3233
	.loh AdrpLdr	Lloh3230, Lloh3231
	.loh AdrpLdr	Lloh3228, Lloh3229
	.loh AdrpAdd	Lloh3226, Lloh3227
	.loh AdrpAdd	Lloh3240, Lloh3241
	.loh AdrpLdr	Lloh3238, Lloh3239
	.loh AdrpAdd	Lloh3236, Lloh3237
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
Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception30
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
	b.ne	LBB56_13
; %bb.1:
Lloh3242:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh3243:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh3244:
	ldr	w8, [x8]
Lloh3245:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh3246:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh3247:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB56_13
; %bb.2:
Ltmp2233:
Lloh3248:
	adrp	x0, l__unnamed_cfstring_.1328@PAGE
Lloh3249:
	add	x0, x0, l__unnamed_cfstring_.1328@PAGEOFF
	bl	_tsp_abort_session
Ltmp2234:
; %bb.3:
Ltmp2235:
	bl	_tsp_drop_stale_button
Ltmp2236:
; %bb.4:
Ltmp2237:
	bl	_tsp_refresh_geometry
Ltmp2238:
; %bb.5:
Ltmp2239:
	bl	_tsp_prefs_load
Ltmp2240:
; %bb.6:
	adrp	x19, _gEnabledPref@PAGE
	ldrb	w8, [x19, _gEnabledPref@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB56_10
; %bb.7:
Ltmp2243:
	mov	w0, #1                          ; =0x1
	bl	_tsp_button_show
Ltmp2244:
; %bb.8:
	tbnz	w0, #0, LBB56_11
; %bb.9:
Lloh3250:
	adrp	x8, _gLastError@PAGE
Lloh3251:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh3252:
	adrp	x9, l__unnamed_cfstring_.139@PAGE
Lloh3253:
	add	x9, x9, l__unnamed_cfstring_.139@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
Ltmp2245:
	str	x8, [sp]
Lloh3254:
	adrp	x0, l__unnamed_cfstring_.1331@PAGE
Lloh3255:
	add	x0, x0, l__unnamed_cfstring_.1331@PAGEOFF
	bl	_rl_log
Ltmp2246:
	b	LBB56_11
LBB56_10:
Ltmp2241:
	mov	w0, #0                          ; =0x0
	bl	_tsp_button_show
Ltmp2242:
LBB56_11:
	ldrb	w19, [x19, _gEnabledPref@PAGEOFF]
Lloh3256:
	adrp	x8, _gButtonShown@PAGE
	ldrb	w20, [x8, _gButtonShown@PAGEOFF]
Lloh3257:
	adrp	x8, _gCfg@PAGE
Lloh3258:
	add	x8, x8, _gCfg@PAGEOFF
	ldr	d8, [x8]
	ldr	w0, [x8, #80]
Ltmp2247:
	bl	_tsp_shape_name
Ltmp2248:
; %bb.12:
Lloh3259:
	adrp	x8, _gCfg@PAGE+8
Lloh3260:
	add	x8, x8, _gCfg@PAGEOFF+8
	ldp	q0, q1, [x8]
	ldp	q2, q3, [x8, #32]
	ldr	d4, [x8, #64]
	adrp	x8, _gHasSavedPos@PAGE
	ldrb	w8, [x8, _gHasSavedPos@PAGEOFF]
Ltmp2249:
	str	x8, [sp, #104]
	str	d4, [sp, #96]
	stp	q2, q3, [sp, #64]
	stp	q0, q1, [sp, #32]
	str	x0, [sp, #24]
	str	d8, [sp, #16]
Lloh3261:
	adrp	x0, l__unnamed_cfstring_.1334@PAGE
Lloh3262:
	add	x0, x0, l__unnamed_cfstring_.1334@PAGEOFF
	stp	x19, x20, [sp]
	bl	_rl_log
Ltmp2250:
LBB56_13:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB56_14:
Ltmp2251:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB56_19
; %bb.15:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh3263:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh3264:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh3265:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh3266:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp2252:
	str	x19, [sp]
Lloh3267:
	adrp	x2, l__unnamed_cfstring_.1322@PAGE
Lloh3268:
	add	x2, x2, l__unnamed_cfstring_.1322@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp2253:
; %bb.16:
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp2254:
	str	x19, [sp]
Lloh3269:
	adrp	x0, l__unnamed_cfstring_.1325@PAGE
Lloh3270:
	add	x0, x0, l__unnamed_cfstring_.1325@PAGEOFF
	bl	_rl_log
Ltmp2255:
; %bb.17:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	add	sp, sp, #160
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2332
	brk	#0xc471
Ltmp2332:
	b	_objc_end_catch
LBB56_18:
Ltmp2256:
	mov	x19, x0
	bl	_objc_end_catch
LBB56_19:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh3245, Lloh3246, Lloh3247
	.loh AdrpLdrGotLdr	Lloh3242, Lloh3243, Lloh3244
	.loh AdrpAdd	Lloh3248, Lloh3249
	.loh AdrpAdd	Lloh3254, Lloh3255
	.loh AdrpAdd	Lloh3252, Lloh3253
	.loh AdrpLdr	Lloh3250, Lloh3251
	.loh AdrpAdd	Lloh3257, Lloh3258
	.loh AdrpAdrp	Lloh3256, Lloh3257
	.loh AdrpAdd	Lloh3261, Lloh3262
	.loh AdrpAdd	Lloh3259, Lloh3260
	.loh AdrpAdd	Lloh3267, Lloh3268
	.loh AdrpLdr	Lloh3265, Lloh3266
	.loh AdrpAdrp	Lloh3263, Lloh3265
	.loh AdrpLdr	Lloh3263, Lloh3264
	.loh AdrpAdd	Lloh3269, Lloh3270
Lfunc_end30:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table56:
Lexception30:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase30-Lttbaseref30
Lttbaseref30:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end30-Lcst_begin30
Lcst_begin30:
	.uleb128 Ltmp2233-Lfunc_begin30         ; >> Call Site 1 <<
	.uleb128 Ltmp2250-Ltmp2233              ;   Call between Ltmp2233 and Ltmp2250
	.uleb128 Ltmp2251-Lfunc_begin30         ;     jumps to Ltmp2251
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp2250-Lfunc_begin30         ; >> Call Site 2 <<
	.uleb128 Ltmp2252-Ltmp2250              ;   Call between Ltmp2250 and Ltmp2252
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2252-Lfunc_begin30         ; >> Call Site 3 <<
	.uleb128 Ltmp2253-Ltmp2252              ;   Call between Ltmp2252 and Ltmp2253
	.uleb128 Ltmp2256-Lfunc_begin30         ;     jumps to Ltmp2256
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2253-Lfunc_begin30         ; >> Call Site 4 <<
	.uleb128 Ltmp2254-Ltmp2253              ;   Call between Ltmp2253 and Ltmp2254
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2254-Lfunc_begin30         ; >> Call Site 5 <<
	.uleb128 Ltmp2255-Ltmp2254              ;   Call between Ltmp2254 and Ltmp2255
	.uleb128 Ltmp2256-Lfunc_begin30         ;     jumps to Ltmp2256
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2255-Lfunc_begin30         ; >> Call Site 6 <<
	.uleb128 Lfunc_end30-Ltmp2255           ;   Call between Ltmp2255 and Lfunc_end30
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end30:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp2333:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp2333
Lttbase30:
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
Lloh3271:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh3272:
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
	.loh AdrpAdd	Lloh3271, Lloh3272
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
	.asciz	"simulateHiddenFallback"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.172
l__unnamed_cfstring_.172:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.171
	.quad	22                              ; 0x16

.zerofill __DATA,__bss,_gSimHiddenFallback,1,0 ; @gSimHiddenFallback
	.section	__TEXT,__cstring,cstring_literals
l_.str.174:                             ; @.str.174
	.asciz	"remoteError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.175
l__unnamed_cfstring_.175:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.174
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gRemotePassThroughError,8,3 ; @gRemotePassThroughError
	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"passThroughDetail"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.178
l__unnamed_cfstring_.178:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.177
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.179:              ; @OBJC_METH_VAR_NAME_.179
	.asciz	"stringWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.180
_OBJC_SELECTOR_REFERENCES_.180:
	.quad	l_OBJC_METH_VAR_NAME_.179

	.section	__TEXT,__cstring,cstring_literals
l_.str.182:                             ; @.str.182
	.asciz	"state"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.183
l__unnamed_cfstring_.183:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.182
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"stateCode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.186
l__unnamed_cfstring_.186:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.185
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.188:                             ; @.str.188
	.asciz	"sessionActive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.189
l__unnamed_cfstring_.189:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.188
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gFastTimer,8,3  ; @gFastTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str.191:                             ; @.str.191
	.asciz	"timerRunning"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.192
l__unnamed_cfstring_.192:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.191
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_gIdleTimer,8,3  ; @gIdleTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str.194:                             ; @.str.194
	.asciz	"timerIntervalMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.195
l__unnamed_cfstring_.195:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.194
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.197:                             ; @.str.197
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.198
l__unnamed_cfstring_.198:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.197
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gButtonUx,8,3   ; @gButtonUx
	.section	__TEXT,__cstring,cstring_literals
l_.str.200:                             ; @.str.200
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.201
l__unnamed_cfstring_.201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.200
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gButtonUy,8,3   ; @gButtonUy
	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"buttonCenterUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.203
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gButtonNatX,8,3 ; @gButtonNatX
.zerofill __DATA,__bss,_gButtonNatY,8,3 ; @gButtonNatY
	.section	__TEXT,__cstring,cstring_literals
l_.str.206:                             ; @.str.206
	.asciz	"buttonCenterNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.207
l__unnamed_cfstring_.207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.206
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.209:                             ; @.str.209
	.asciz	"centerUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.210
l__unnamed_cfstring_.210:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.209
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.212:                             ; @.str.212
	.asciz	"centerNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.213
l__unnamed_cfstring_.213:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.212
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"frameUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.218:                             ; @.str.218
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.219
l__unnamed_cfstring_.219:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.218
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.221:                             ; @.str.221
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.222
l__unnamed_cfstring_.222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.221
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.224:                             ; @.str.224
	.asciz	"frameNatural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.225
l__unnamed_cfstring_.225:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.224
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.227:                             ; @.str.227
	.asciz	"defaultCenterUpright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.228
l__unnamed_cfstring_.228:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.227
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.230:                             ; @.str.230
	.asciz	"sizePt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.231
l__unnamed_cfstring_.231:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.230
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.233:                             ; @.str.233
	.asciz	"shape"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.234
l__unnamed_cfstring_.234:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.233
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.236:                             ; @.str.236
	.asciz	"opacity"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.237
l__unnamed_cfstring_.237:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.236
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"cornerRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.242:                             ; @.str.242
	.asciz	"windowClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.243
l__unnamed_cfstring_.243:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.242
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.245:                             ; @.str.245
	.asciz	"TapSpamButtonWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.248:                             ; @.str.248
	.asciz	"viewClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.249
l__unnamed_cfstring_.249:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.248
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.251:                             ; @.str.251
	.asciz	"TapSpamButtonView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.252
l__unnamed_cfstring_.252:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.251
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.254:                             ; @.str.254
	.asciz	"windowLevel"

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
	.asciz	"windowMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.258
l__unnamed_cfstring_.258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.257
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"rotated"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"natural"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.264
l__unnamed_cfstring_.264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.263
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"windowFrame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.269:                             ; @.str.269
	.asciz	"windowFrameValid"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.270
l__unnamed_cfstring_.270:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.269
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.272:                             ; @.str.272
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.273
l__unnamed_cfstring_.273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.272
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.276
l__unnamed_cfstring_.276:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.275
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"exists"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"button"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.284:                             ; @.str.284
	.asciz	"radius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.285
l__unnamed_cfstring_.285:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.284
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"innerRadius"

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
	.asciz	"halfExtent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.293:                             ; @.str.293
	.asciz	"innerPadPt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.294
l__unnamed_cfstring_.294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.293
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.296:                             ; @.str.296
	.asciz	"description"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.297
l__unnamed_cfstring_.297:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.296
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.299:                             ; @.str.299
	.asciz	"uniform random point inside the circle (r = (size/2 - pad) * sqrt(u), angle = 2*pi*v)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.300
l__unnamed_cfstring_.300:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.299
	.quad	85                              ; 0x55

	.section	__TEXT,__cstring,cstring_literals
l_.str.302:                             ; @.str.302
	.asciz	"random point inside the rounded-rect shape (1.5 pt inside)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.303
l__unnamed_cfstring_.303:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.302
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"random point inside the square (1.5 pt inside)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.308:                             ; @.str.308
	.asciz	"spamRange"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.311:                             ; @.str.311
	.asciz	"xNat"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.312
l__unnamed_cfstring_.312:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.311
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.314:                             ; @.str.314
	.asciz	"yNat"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.315
l__unnamed_cfstring_.315:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.314
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.317:                             ; @.str.317
	.asciz	"hasSavedPos"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.318
l__unnamed_cfstring_.318:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.317
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gHasSavedPos,1,0 ; @gHasSavedPos
	.section	__TEXT,__cstring,cstring_literals
l_.str.320:                             ; @.str.320
	.asciz	"buttonSizePt"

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
	.asciz	"longPressDelayMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.324
l__unnamed_cfstring_.324:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.323
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.326:                             ; @.str.326
	.asciz	"baseRateHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.327
l__unnamed_cfstring_.327:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.326
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.329:                             ; @.str.329
	.asciz	"maxRateHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.330
l__unnamed_cfstring_.330:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.329
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.332:                             ; @.str.332
	.asciz	"rateTolerance"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.333
l__unnamed_cfstring_.333:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.332
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
	.asciz	"rateTolerancePct"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.336
l__unnamed_cfstring_.336:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.335
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.338:                             ; @.str.338
	.asciz	"rateLowerHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.339
l__unnamed_cfstring_.339:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.338
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.341:                             ; @.str.341
	.asciz	"rateUpperHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.342
l__unnamed_cfstring_.342:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.341
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.344:                             ; @.str.344
	.asciz	"tapHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.345
l__unnamed_cfstring_.345:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.344
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.347:                             ; @.str.347
	.asciz	"jitterMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.348
l__unnamed_cfstring_.348:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.347
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.350:                             ; @.str.350
	.asciz	"dragThresholdPt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.351
l__unnamed_cfstring_.351:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.350
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.353:                             ; @.str.353
	.asciz	"maxHoldMs"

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
	.asciz	"effectiveMaxHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.357
l__unnamed_cfstring_.357:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.356
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.359:                             ; @.str.359
	.asciz	"rateChoicesHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.360
l__unnamed_cfstring_.360:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.359
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.361:                             ; @.str.361
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	5                               ; 0x5

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.363
l__unnamed_nsconstantintegernumber_.363:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	8                               ; 0x8

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.365
l__unnamed_nsconstantintegernumber_.365:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	10                              ; 0xa

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.367
l__unnamed_nsconstantintegernumber_.367:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	12                              ; 0xc

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.369
l__unnamed_nsconstantintegernumber_.369:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	15                              ; 0xf

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.371
l__unnamed_nsconstantintegernumber_.371:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	20                              ; 0x14

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.373
l__unnamed_nsconstantintegernumber_.373:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	25                              ; 0x19

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.375
l__unnamed_nsconstantintegernumber_.375:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	30                              ; 0x1e

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_nsconstantintegernumber_
	.quad	l__unnamed_nsconstantintegernumber_.363
	.quad	l__unnamed_nsconstantintegernumber_.365
	.quad	l__unnamed_nsconstantintegernumber_.367
	.quad	l__unnamed_nsconstantintegernumber_.369
	.quad	l__unnamed_nsconstantintegernumber_.371
	.quad	l__unnamed_nsconstantintegernumber_.373
	.quad	l__unnamed_nsconstantintegernumber_.375

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	8                               ; 0x8
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.377:                             ; @.str.377
	.asciz	"maxRateChoicesHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.378
l__unnamed_cfstring_.378:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.377
	.quad	16                              ; 0x10

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.380
l__unnamed_nsconstantintegernumber_.380:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	35                              ; 0x23

	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.382
l__unnamed_nsconstantintegernumber_.382:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	40                              ; 0x28

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.384
__unnamed_array_storage.384:
	.quad	l__unnamed_nsconstantintegernumber_
	.quad	l__unnamed_nsconstantintegernumber_.363
	.quad	l__unnamed_nsconstantintegernumber_.365
	.quad	l__unnamed_nsconstantintegernumber_.367
	.quad	l__unnamed_nsconstantintegernumber_.369
	.quad	l__unnamed_nsconstantintegernumber_.371
	.quad	l__unnamed_nsconstantintegernumber_.373
	.quad	l__unnamed_nsconstantintegernumber_.375
	.quad	l__unnamed_nsconstantintegernumber_.380
	.quad	l__unnamed_nsconstantintegernumber_.382

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.385
l__unnamed_nsarray_.385:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	10                              ; 0xa
	.quad	__unnamed_array_storage.384

	.section	__TEXT,__cstring,cstring_literals
l_.str.387:                             ; @.str.387
	.asciz	"toleranceRangePct"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.388
l__unnamed_cfstring_.388:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.387
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.390:                             ; @.str.390
	.asciz	"min"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.391
l__unnamed_cfstring_.391:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.390
	.quad	3                               ; 0x3

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.393
l__unnamed_nsconstantintegernumber_.393:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.395:                             ; @.str.395
	.asciz	"max"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.396
l__unnamed_cfstring_.396:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.395
	.quad	3                               ; 0x3

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.398
l__unnamed_nsconstantintegernumber_.398:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.361
	.quad	50                              ; 0x32

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.399
__unnamed_array_storage.399:
	.quad	l__unnamed_cfstring_.396
	.quad	l__unnamed_cfstring_.391

	.p2align	3, 0x0                          ; @_unnamed_array_storage.400
__unnamed_array_storage.400:
	.quad	l__unnamed_nsconstantintegernumber_.398
	.quad	l__unnamed_nsconstantintegernumber_.393

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_
l__unnamed_nsdictionary_:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.399
	.quad	__unnamed_array_storage.400

	.section	__TEXT,__cstring,cstring_literals
l_.str.402:                             ; @.str.402
	.asciz	"sizeRangePt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.403
l__unnamed_cfstring_.403:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.402
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4046000000000000              ; double 44

	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.405
l__unnamed_nsconstantdoublenumber_.405:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x406e000000000000              ; double 240

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.407
__unnamed_array_storage.407:
	.quad	l__unnamed_cfstring_.396
	.quad	l__unnamed_cfstring_.391

	.p2align	3, 0x0                          ; @_unnamed_array_storage.408
__unnamed_array_storage.408:
	.quad	l__unnamed_nsconstantdoublenumber_.405
	.quad	l__unnamed_nsconstantdoublenumber_

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.409
l__unnamed_nsdictionary_.409:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.407
	.quad	__unnamed_array_storage.408

	.section	__TEXT,__cstring,cstring_literals
l_.str.411:                             ; @.str.411
	.asciz	"shapes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.412
l__unnamed_cfstring_.412:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.411
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"circle"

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
	.asciz	"rounded"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.418
l__unnamed_cfstring_.418:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.417
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.420:                             ; @.str.420
	.asciz	"square"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.421
l__unnamed_cfstring_.421:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.420
	.quad	6                               ; 0x6

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.423
__unnamed_array_storage.423:
	.quad	l__unnamed_cfstring_.415
	.quad	l__unnamed_cfstring_.418
	.quad	l__unnamed_cfstring_.421

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.424
l__unnamed_nsarray_.424:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.423

	.section	__TEXT,__cstring,cstring_literals
l_.str.426:                             ; @.str.426
	.asciz	"config"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.427
l__unnamed_cfstring_.427:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.426
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.429:                             ; @.str.429
	.asciz	"downs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.430
l__unnamed_cfstring_.430:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.429
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.432:                             ; @.str.432
	.asciz	"ups"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.433
l__unnamed_cfstring_.433:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.432
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"taps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.438:                             ; @.str.438
	.asciz	"failures"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.439
l__unnamed_cfstring_.439:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.438
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.441:                             ; @.str.441
	.asciz	"sessions"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.442
l__unnamed_cfstring_.442:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.441
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.444:                             ; @.str.444
	.asciz	"longPressStarts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.445
l__unnamed_cfstring_.445:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.444
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.447:                             ; @.str.447
	.asciz	"drags"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.448
l__unnamed_cfstring_.448:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.447
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.450:                             ; @.str.450
	.asciz	"shortPresses"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.451
l__unnamed_cfstring_.451:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.450
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.453:                             ; @.str.453
	.asciz	"cancels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.454
l__unnamed_cfstring_.454:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.453
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.456:                             ; @.str.456
	.asciz	"upFails"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.457
l__unnamed_cfstring_.457:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.456
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.459:                             ; @.str.459
	.asciz	"residualReleases"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.460
l__unnamed_cfstring_.460:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.459
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.462:                             ; @.str.462
	.asciz	"counts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.463
l__unnamed_cfstring_.463:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.462
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.465:                             ; @.str.465
	.asciz	"rateSamples"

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
	.asciz	"rateAvgHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.469
l__unnamed_cfstring_.469:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.468
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.471:                             ; @.str.471
	.asciz	"rateMinHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.472
l__unnamed_cfstring_.472:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.471
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.474:                             ; @.str.474
	.asciz	"rateMaxHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.475
l__unnamed_cfstring_.475:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.474
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.477:                             ; @.str.477
	.asciz	"rateStdHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.478
l__unnamed_cfstring_.478:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.477
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.480:                             ; @.str.480
	.asciz	"intervalSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.481
l__unnamed_cfstring_.481:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.480
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.483:                             ; @.str.483
	.asciz	"intervalAvgMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.484
l__unnamed_cfstring_.484:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.483
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.486:                             ; @.str.486
	.asciz	"intervalMinMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.487
l__unnamed_cfstring_.487:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.486
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.489:                             ; @.str.489
	.asciz	"intervalMaxMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.490
l__unnamed_cfstring_.490:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.489
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.492:                             ; @.str.492
	.asciz	"intervalStdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.493
l__unnamed_cfstring_.493:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.492
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.495:                             ; @.str.495
	.asciz	"lastIntervalMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.496
l__unnamed_cfstring_.496:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.495
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.498:                             ; @.str.498
	.asciz	"holdSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.499
l__unnamed_cfstring_.499:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.498
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.501:                             ; @.str.501
	.asciz	"holdAvgMs"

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
	.asciz	"holdMinMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.505
l__unnamed_cfstring_.505:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.504
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.507:                             ; @.str.507
	.asciz	"holdMaxMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.508
l__unnamed_cfstring_.508:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.507
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.510:                             ; @.str.510
	.asciz	"holdStdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.511
l__unnamed_cfstring_.511:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.510
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.513:                             ; @.str.513
	.asciz	"lastHoldMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.514
l__unnamed_cfstring_.514:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.513
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.516:                             ; @.str.516
	.asciz	"pointSamples"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.517
l__unnamed_cfstring_.517:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.516
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.519:                             ; @.str.519
	.asciz	"pointStdX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.520
l__unnamed_cfstring_.520:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.519
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.522:                             ; @.str.522
	.asciz	"pointStdY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.523
l__unnamed_cfstring_.523:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.522
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.525:                             ; @.str.525
	.asciz	"pointMinX"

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
	.asciz	"pointMaxX"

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
	.asciz	"pointMinY"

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
	.asciz	"pointMaxY"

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
	.asciz	"pointMeanX"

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
	.asciz	"pointMeanY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.541
l__unnamed_cfstring_.541:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.540
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.543:                             ; @.str.543
	.asciz	"pointSpace"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.544
l__unnamed_cfstring_.544:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.543
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.546:                             ; @.str.546
	.asciz	"upright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.547
l__unnamed_cfstring_.547:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.546
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.549:                             ; @.str.549
	.asciz	"pointSampleCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.550
l__unnamed_cfstring_.550:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.549
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.552:                             ; @.str.552
	.asciz	"pointStdXSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.553
l__unnamed_cfstring_.553:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.552
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.555:                             ; @.str.555
	.asciz	"pointStdYSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.556
l__unnamed_cfstring_.556:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.555
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.558:                             ; @.str.558
	.asciz	"rateSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.559
l__unnamed_cfstring_.559:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.558
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.561:                             ; @.str.561
	.asciz	"intervalSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.562
l__unnamed_cfstring_.562:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.561
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.564:                             ; @.str.564
	.asciz	"holdSummary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.565
l__unnamed_cfstring_.565:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.564
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.567:                             ; @.str.567
	.asciz	"measured"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.568
l__unnamed_cfstring_.568:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.567
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gLastPoints,8,3 ; @gLastPoints
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.569:              ; @OBJC_METH_VAR_NAME_.569
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.570
_OBJC_SELECTOR_REFERENCES_.570:
	.quad	l_OBJC_METH_VAR_NAME_.569

	.section	__TEXT,__cstring,cstring_literals
l_.str.572:                             ; @.str.572
	.asciz	"lastPoints"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.573
l__unnamed_cfstring_.573:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.572
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gLastPoint,8,3  ; @gLastPoint
	.section	__TEXT,__cstring,cstring_literals
l_.str.575:                             ; @.str.575
	.asciz	"lastPoint"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.576
l__unnamed_cfstring_.576:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.575
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.578:                             ; @.str.578
	.asciz	"down"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.579
l__unnamed_cfstring_.579:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.578
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.581:                             ; @.str.581
	.asciz	"uprightX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.582
l__unnamed_cfstring_.582:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.581
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gPendingUx,8,3  ; @gPendingUx
	.section	__TEXT,__cstring,cstring_literals
l_.str.584:                             ; @.str.584
	.asciz	"uprightY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.585
l__unnamed_cfstring_.585:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.584
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gPendingUy,8,3  ; @gPendingUy
	.section	__TEXT,__cstring,cstring_literals
l_.str.587:                             ; @.str.587
	.asciz	"pending"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.588
l__unnamed_cfstring_.588:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.587
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.590:                             ; @.str.590
	.asciz	"tapspamPendingDown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.591
l__unnamed_cfstring_.591:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.590
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.593:                             ; @.str.593
	.asciz	"downUpDelta"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.594
l__unnamed_cfstring_.594:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.593
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.596:                             ; @.str.596
	.asciz	"touchInjectDownFingerCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.597
l__unnamed_cfstring_.597:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.596
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.599:                             ; @.str.599
	.asciz	"touchInjectResidualDown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.600
l__unnamed_cfstring_.600:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.599
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.602:                             ; @.str.602
	.asciz	"touchInjectDownFingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.603
l__unnamed_cfstring_.603:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.602
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.605:                             ; @.str.605
	.asciz	"residual"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.606
l__unnamed_cfstring_.606:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.605
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.608:                             ; @.str.608
	.asciz	"residualFingers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.609
l__unnamed_cfstring_.609:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.608
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.611:                             ; @.str.611
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.612
l__unnamed_cfstring_.612:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.611
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.614:                             ; @.str.614
	.asciz	"error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.615
l__unnamed_cfstring_.615:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.614
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gLastAction,8,3 ; @gLastAction
	.section	__TEXT,__cstring,cstring_literals
l_.str.617:                             ; @.str.617
	.asciz	"lastAction"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.618
l__unnamed_cfstring_.618:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.617
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gLastStopReason,8,3 ; @gLastStopReason
	.section	__TEXT,__cstring,cstring_literals
l_.str.620:                             ; @.str.620
	.asciz	"lastStopReason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.621
l__unnamed_cfstring_.621:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.620
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gLastStartAt,8,3 ; @gLastStartAt
	.section	__TEXT,__cstring,cstring_literals
l_.str.623:                             ; @.str.623
	.asciz	"lastStartAt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.624
l__unnamed_cfstring_.624:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.623
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastStopAt,8,3 ; @gLastStopAt
	.section	__TEXT,__cstring,cstring_literals
l_.str.626:                             ; @.str.626
	.asciz	"lastStopAt"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.627
l__unnamed_cfstring_.627:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.626
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gInitCleanup,8,3 ; @gInitCleanup
	.section	__TEXT,__cstring,cstring_literals
l_.str.629:                             ; @.str.629
	.asciz	"done"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.630
l__unnamed_cfstring_.630:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.629
	.quad	4                               ; 0x4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.632
__unnamed_array_storage.632:
	.quad	l__unnamed_cfstring_.630

	.p2align	3, 0x0                          ; @_unnamed_array_storage.633
__unnamed_array_storage.633:
	.quad	___kCFBooleanFalse

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.634
l__unnamed_nsdictionary_.634:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	1                               ; 0x1
	.quad	__unnamed_array_storage.632
	.quad	__unnamed_array_storage.633

	.section	__TEXT,__cstring,cstring_literals
l_.str.636:                             ; @.str.636
	.asciz	"initCleanup"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.637
l__unnamed_cfstring_.637:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.636
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.639:                             ; @.str.639
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.640
l__unnamed_cfstring_.640:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.639
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.642:                             ; @.str.642
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.643
l__unnamed_cfstring_.643:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.642
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.645:                             ; @.str.645
	.asciz	"naturalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.646
l__unnamed_cfstring_.646:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.645
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.648:                             ; @.str.648
	.asciz	"naturalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.649
l__unnamed_cfstring_.649:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.648
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.651:                             ; @.str.651
	.asciz	"uprightWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.652
l__unnamed_cfstring_.652:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.651
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.654:                             ; @.str.654
	.asciz	"uprightHeight"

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
	.asciz	"geometryKnown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.658
l__unnamed_cfstring_.658:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.657
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gHaveGeometry,1,0 ; @gHaveGeometry
	.section	__TEXT,__cstring,cstring_literals
l_.str.660:                             ; @.str.660
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.661
l__unnamed_cfstring_.661:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.660
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRotRawDevice,4,2 ; @gRotRawDevice
	.section	__TEXT,__cstring,cstring_literals
l_.str.663:                             ; @.str.663
	.asciz	"statusBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.664
l__unnamed_cfstring_.664:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.663
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gRotRawUI,4,2   ; @gRotRawUI
	.section	__TEXT,__cstring,cstring_literals
l_.str.666:                             ; @.str.666
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.667
l__unnamed_cfstring_.667:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.666
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gRotRawScene,4,2 ; @gRotRawScene
	.section	__TEXT,__cstring,cstring_literals
l_.str.669:                             ; @.str.669
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.670
l__unnamed_cfstring_.670:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.669
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRotRawActive,4,2 ; @gRotRawActive
	.section	__TEXT,__cstring,cstring_literals
l_.str.672:                             ; @.str.672
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.673
l__unnamed_cfstring_.673:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.672
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gRotRawFBS,4,2  ; @gRotRawFBS
	.section	__TEXT,__cstring,cstring_literals
l_.str.675:                             ; @.str.675
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.676
l__unnamed_cfstring_.676:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.675
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.678:                             ; @.str.678
	.asciz	"TapSpam tweak is not loaded (enable its switch in Tweaks and Inject)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.679
l__unnamed_cfstring_.679:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.678
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.681:                             ; @.str.681
	.asciz	"tapspam_status exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.682
l__unnamed_cfstring_.682:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.681
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.684:                             ; @.str.684
	.asciz	"not injected: tap Inject on the Log tab first (or run_action {\"action\":\"inject\"})"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.685
l__unnamed_cfstring_.685:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.684
	.quad	81                              ; 0x51

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.686"
_OBJC_CLASSLIST_REFERENCES_$_.686:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.687:              ; @OBJC_METH_VAR_NAME_.687
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.688
_OBJC_SELECTOR_REFERENCES_.688:
	.quad	l_OBJC_METH_VAR_NAME_.687

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.689:              ; @OBJC_METH_VAR_NAME_.689
	.asciz	"allKeys"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.690
_OBJC_SELECTOR_REFERENCES_.690:
	.quad	l_OBJC_METH_VAR_NAME_.689

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.691:              ; @OBJC_METH_VAR_NAME_.691
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.692
_OBJC_SELECTOR_REFERENCES_.692:
	.quad	l_OBJC_METH_VAR_NAME_.691

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.693:              ; @OBJC_METH_VAR_NAME_.693
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.694
_OBJC_SELECTOR_REFERENCES_.694:
	.quad	l_OBJC_METH_VAR_NAME_.693

	.section	__TEXT,__cstring,cstring_literals
l_.str.696:                             ; @.str.696
	.asciz	"buttonSize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.697
l__unnamed_cfstring_.697:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.696
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.699:                             ; @.str.699
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.700
l__unnamed_cfstring_.700:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.699
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.701:              ; @OBJC_METH_VAR_NAME_.701
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.702
_OBJC_SELECTOR_REFERENCES_.702:
	.quad	l_OBJC_METH_VAR_NAME_.701

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.703:              ; @OBJC_METH_VAR_NAME_.703
	.asciz	"stringValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.704
_OBJC_SELECTOR_REFERENCES_.704:
	.quad	l_OBJC_METH_VAR_NAME_.703

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.705:              ; @OBJC_METH_VAR_NAME_.705
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.706
_OBJC_SELECTOR_REFERENCES_.706:
	.quad	l_OBJC_METH_VAR_NAME_.705

	.section	__TEXT,__cstring,cstring_literals
l_.str.708:                             ; @.str.708
	.asciz	"durationMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.709
l__unnamed_cfstring_.709:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.708
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.711:                             ; @.str.711
	.asciz	"duration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.712
l__unnamed_cfstring_.712:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.711
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.713:              ; @OBJC_METH_VAR_NAME_.713
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.714
_OBJC_SELECTOR_REFERENCES_.714:
	.quad	l_OBJC_METH_VAR_NAME_.713

	.section	__TEXT,__cstring,cstring_literals
l_.str.716:                             ; @.str.716
	.asciz	"1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.717
l__unnamed_cfstring_.717:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.716
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.719:                             ; @.str.719
	.asciz	"true"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.720
l__unnamed_cfstring_.720:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.719
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.722:                             ; @.str.722
	.asciz	"yes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.723
l__unnamed_cfstring_.723:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.722
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.725:                             ; @.str.725
	.asciz	"on"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.726
l__unnamed_cfstring_.726:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.725
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.728:                             ; @.str.728
	.asciz	"0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.729
l__unnamed_cfstring_.729:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.728
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.731:                             ; @.str.731
	.asciz	"false"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.732
l__unnamed_cfstring_.732:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.731
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.734:                             ; @.str.734
	.asciz	"no"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.735
l__unnamed_cfstring_.735:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.734
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.737:                             ; @.str.737
	.asciz	"off"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.738
l__unnamed_cfstring_.738:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.737
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.740:                             ; @.str.740
	.asciz	"center"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.741
l__unnamed_cfstring_.741:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.740
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.743:                             ; @.str.743
	.asciz	"resetPosition"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.744
l__unnamed_cfstring_.744:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.743
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.746:                             ; @.str.746
	.asciz	"space"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.747
l__unnamed_cfstring_.747:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.746
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.749:                             ; @.str.749
	.asciz	"all"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.750
l__unnamed_cfstring_.750:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.749
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.752:                             ; @.str.752
	.asciz	"action"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.753
l__unnamed_cfstring_.753:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.752
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.755:                             ; @.str.755
	.asciz	"%.1f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.756
l__unnamed_cfstring_.756:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.755
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.758:                             ; @.str.758
	.asciz	"position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.759
l__unnamed_cfstring_.759:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.758
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.760:              ; @OBJC_METH_VAR_NAME_.760
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.761
_OBJC_SELECTOR_REFERENCES_.761:
	.quad	l_OBJC_METH_VAR_NAME_.760

	.section	__TEXT,__cstring,cstring_literals
l_.str.763:                             ; @.str.763
	.asciz	"button show failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.764
l__unnamed_cfstring_.764:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.763
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.766:                             ; @.str.766
	.asciz	"applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.767
l__unnamed_cfstring_.767:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.766
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.769:                             ; @.str.769
	.asciz	"ignored"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.770
l__unnamed_cfstring_.770:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.769
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.772:                             ; @.str.772
	.asciz	"positionChanged"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.773
l__unnamed_cfstring_.773:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.772
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.775:                             ; @.str.775
	.asciz	"tapspam_config exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.776
l__unnamed_cfstring_.776:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.775
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.778:                             ; @.str.778
	.asciz	"[tapspam] config exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.779
l__unnamed_cfstring_.779:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.778
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.781:                             ; @.str.781
	.asciz	"enable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.782
l__unnamed_cfstring_.782:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.781
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.784:                             ; @.str.784
	.asciz	"disable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.785
l__unnamed_cfstring_.785:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.784
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.787:                             ; @.str.787
	.asciz	"[tapspam] %s: enabled=%d shown=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.788
l__unnamed_cfstring_.788:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.787
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.789:                             ; @.str.789
	.asciz	"enable"

l_.str.790:                             ; @.str.790
	.asciz	"disable"

l_.str.792:                             ; @.str.792
	.asciz	"button could not be shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.793
l__unnamed_cfstring_.793:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.792
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.795:                             ; @.str.795
	.asciz	"tapspam_set_enabled exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.796
l__unnamed_cfstring_.796:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.795
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.798:                             ; @.str.798
	.asciz	"reset_position"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.799
l__unnamed_cfstring_.799:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.798
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.801:                             ; @.str.801
	.asciz	"[tapspam] position reset to default (%.1f, %.1f) upright"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.802
l__unnamed_cfstring_.802:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.801
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.804:                             ; @.str.804
	.asciz	"tapspam_reset_position exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.805
l__unnamed_cfstring_.805:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.804
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.807:                             ; @.str.807
	.asciz	"simulate_restart"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.808
l__unnamed_cfstring_.808:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.807
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.810:                             ; @.str.810
	.asciz	"simulate: button is busy (another hold/session is active)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.811
l__unnamed_cfstring_.811:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.810
	.quad	57                              ; 0x39

.zerofill __DATA,__bss,_gSimulatedUntil,8,3 ; @gSimulatedUntil
	.section	__TEXT,__cstring,cstring_literals
l_.str.813:                             ; @.str.813
	.asciz	"simulate"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.814
l__unnamed_cfstring_.814:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.813
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.816:                             ; @.str.816
	.asciz	"[tapspam] simulate started: duration=%.0fms button=(%.1f,%.1f) size=%.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.817
l__unnamed_cfstring_.817:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.816
	.quad	72                              ; 0x48

	.section	__TEXT,__cstring,cstring_literals
l_.str.819:                             ; @.str.819
	.asciz	"started"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.820
l__unnamed_cfstring_.820:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.819
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.822:                             ; @.str.822
	.asciz	"simulatedUntil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.823
l__unnamed_cfstring_.823:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.822
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.825:                             ; @.str.825
	.asciz	"tapspam_simulate exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.826
l__unnamed_cfstring_.826:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.825
	.quad	30                              ; 0x1e

.zerofill __DATA,__bss,_gSimulated,1,0  ; @gSimulated
	.section	__TEXT,__cstring,cstring_literals
l_.str.828:                             ; @.str.828
	.asciz	"mcp_cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.829
l__unnamed_cfstring_.829:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.828
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.831:                             ; @.str.831
	.asciz	"cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.832
l__unnamed_cfstring_.832:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.831
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.834:                             ; @.str.834
	.asciz	"[tapspam] cancel: active=%d touchinjectCancelAllOk=%d errors=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.835
l__unnamed_cfstring_.835:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.834
	.quad	63                              ; 0x3f

	.section	__TEXT,__cstring,cstring_literals
l_.str.837:                             ; @.str.837
	.asciz	"errors"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.838
l__unnamed_cfstring_.838:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.837
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.840:                             ; @.str.840
	.asciz	"aborted"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.841
l__unnamed_cfstring_.841:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.840
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.843:                             ; @.str.843
	.asciz	"cancelAllOk"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.844
l__unnamed_cfstring_.844:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.843
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.846:                             ; @.str.846
	.asciz	"touchinject_cancel_all failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.847
l__unnamed_cfstring_.847:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.846
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.849:                             ; @.str.849
	.asciz	"tapspam_cancel exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.850
l__unnamed_cfstring_.850:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.849
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.852:                             ; @.str.852
	.asciz	"[tapspam] TapSpam tweak loaded (tweak=TapSpam prefix=[tapspam] level=%.0f size=%.0f shape=circle g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.853
l__unnamed_cfstring_.853:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.852
	.quad	111                             ; 0x6f

	.section	__TEXT,__cstring,cstring_literals
l_.str.854:                             ; @.str.854
	.asciz	"TapSpam"

l_.str.855:                             ; @.str.855
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.855
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tapspam_ctor_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.p2align	3, 0x0                          ; @__block_literal_global.857
___block_literal_global.857:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tapspam_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.858"
_OBJC_CLASSLIST_REFERENCES_$_.858:
	.quad	_OBJC_CLASS_$_NSDate

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.859:              ; @OBJC_METH_VAR_NAME_.859
	.asciz	"date"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.860
_OBJC_SELECTOR_REFERENCES_.860:
	.quad	l_OBJC_METH_VAR_NAME_.859

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.861:              ; @OBJC_METH_VAR_NAME_.861
	.asciz	"timeIntervalSince1970"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.862
_OBJC_SELECTOR_REFERENCES_.862:
	.quad	l_OBJC_METH_VAR_NAME_.861

	.section	__TEXT,__cstring,cstring_literals
l_.str.864:                             ; @.str.864
	.asciz	"at"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.865
l__unnamed_cfstring_.865:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.864
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.867:                             ; @.str.867
	.asciz	"skipped: bridge not ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.868
l__unnamed_cfstring_.868:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.867
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.870:                             ; @.str.870
	.asciz	"[tapspam] ready: enabled=%d shown=%d injected=%d size=%.0f shape=%s base=%.1f max=%.1f tol=%.0f initCleanup done=%d ok=%@ sent=%@ errors=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.871
l__unnamed_cfstring_.871:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.870
	.quad	139                             ; 0x8b

	.section	__TEXT,__cstring,cstring_literals
l_.str.873:                             ; @.str.873
	.asciz	"sent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.874
l__unnamed_cfstring_.874:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.873
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.876:                             ; @.str.876
	.asciz	"init: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.877
l__unnamed_cfstring_.877:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.876
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.879:                             ; @.str.879
	.asciz	"[tapspam] initial apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.880
l__unnamed_cfstring_.880:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.879
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.882:                             ; @.str.882
	.asciz	"ctor: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.883
l__unnamed_cfstring_.883:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.882
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.885:                             ; @.str.885
	.asciz	"[tapspam] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.886
l__unnamed_cfstring_.886:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.885
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gButtonView,8,3 ; @gButtonView
.zerofill __DATA,__bss,_gButtonLabel,8,3 ; @gButtonLabel
.zerofill __DATA,__bss,_gRetiredProxies,8,3 ; @gRetiredProxies
.zerofill __DATA,__bss,_gLastRecord,8,3 ; @gLastRecord
	.section	__TEXT,__cstring,cstring_literals
l_.str.888:                             ; @.str.888
	.asciz	"begin: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.889
l__unnamed_cfstring_.889:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.888
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.890:                 ; @OBJC_CLASS_NAME_.890
	.space	1

	.private_extern	"___block_descriptor_52_e5_v8?0l" ; @"__block_descriptor_52_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_52_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_52_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_52_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	52                              ; 0x34
	.quad	l_.str.855
	.quad	l_OBJC_CLASS_NAME_.890

	.section	__TEXT,__cstring,cstring_literals
l_.str.892:                             ; @.str.892
	.asciz	"touch_cancelled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.893
l__unnamed_cfstring_.893:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.892
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.895:                             ; @.str.895
	.asciz	"drag_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.896
l__unnamed_cfstring_.896:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.895
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.898:                             ; @.str.898
	.asciz	"touch_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.899
l__unnamed_cfstring_.899:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.898
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.901:                             ; @.str.901
	.asciz	"end: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.902
l__unnamed_cfstring_.902:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.901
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
	.quad	l_.str.855
	.quad	256                             ; 0x100

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.903"
_OBJC_CLASSLIST_REFERENCES_$_.903:
	.quad	_OBJC_CLASS_$_NSSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.904:              ; @OBJC_METH_VAR_NAME_.904
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.905
_OBJC_SELECTOR_REFERENCES_.905:
	.quad	l_OBJC_METH_VAR_NAME_.904

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.906:              ; @OBJC_METH_VAR_NAME_.906
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.907
_OBJC_SELECTOR_REFERENCES_.907:
	.quad	l_OBJC_METH_VAR_NAME_.906

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.908:              ; @OBJC_METH_VAR_NAME_.908
	.asciz	"preciseLocationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.909
_OBJC_SELECTOR_REFERENCES_.909:
	.quad	l_OBJC_METH_VAR_NAME_.908

.zerofill __DATA,__bss,_gDragLayoutPending,4,2 ; @gDragLayoutPending
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.911
___block_literal_global.911:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_schedule_drag_layout_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.913:                             ; @.str.913
	.asciz	"drag layout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.914
l__unnamed_cfstring_.914:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.913
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.915:              ; @OBJC_METH_VAR_NAME_.915
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.916
_OBJC_SELECTOR_REFERENCES_.916:
	.quad	l_OBJC_METH_VAR_NAME_.915

	.section	__TEXT,__cstring,cstring_literals
l_.str.918:                             ; @.str.918
	.asciz	"session_end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.919
l__unnamed_cfstring_.919:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.918
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastDownAt,8,3 ; @gLastDownAt
.zerofill __DATA,__bss,_gSessionStartDowns,8,3 ; @gSessionStartDowns
.zerofill __DATA,__bss,_gSpamFault,1,0  ; @gSpamFault
	.section	__TEXT,__cstring,cstring_literals
l_.str.921:                             ; @.str.921
	.asciz	"end"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.922
l__unnamed_cfstring_.922:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.921
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.924:                             ; @.str.924
	.asciz	"[tapspam] session end: gen=%d reason=%@ taps=%lld downs=%lld ups=%lld cancels=%lld pending=%d drag=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.925
l__unnamed_cfstring_.925:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.924
	.quad	101                             ; 0x65

	.section	__TEXT,__cstring,cstring_literals
l_.str.927:                             ; @.str.927
	.asciz	"cancel failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.928
l__unnamed_cfstring_.928:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.927
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.930:                             ; @.str.930
	.asciz	"up"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.931
l__unnamed_cfstring_.931:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.930
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.933:                             ; @.str.933
	.asciz	"cancel_all failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.934
l__unnamed_cfstring_.934:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.933
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.936:                             ; @.str.936
	.asciz	"pending release FAILED (%@): cancel/up: %@; cancel_all: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.937
l__unnamed_cfstring_.937:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.936
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.939:                             ; @.str.939
	.asciz	"[tapspam] pending release FAILED (%@): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.940
l__unnamed_cfstring_.940:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.939
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.942:                             ; @.str.942
	.asciz	"pending release exception (%@): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.943
l__unnamed_cfstring_.943:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.942
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.945:                             ; @.str.945
	.asciz	"[tapspam] pending release exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.946
l__unnamed_cfstring_.946:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.945
	.quad	39                              ; 0x27

	.section	__TEXT,__cstring,cstring_literals
l_.str.948:                             ; @.str.948
	.asciz	"[tapspam] pending release ok (%@) at (%.1f, %.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.949
l__unnamed_cfstring_.949:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.948
	.quad	49                              ; 0x31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.950:              ; @OBJC_METH_VAR_NAME_.950
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.951
_OBJC_SELECTOR_REFERENCES_.951:
	.quad	l_OBJC_METH_VAR_NAME_.950

	.section	__TEXT,__cstring,cstring_literals
l_.str.953:                             ; @.str.953
	.asciz	"[tapspam] simulate fallback: hid button window (remote pass-through not verified: %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.954
l__unnamed_cfstring_.954:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.953
	.quad	85                              ; 0x55

	.section	__TEXT,__cstring,cstring_literals
l_.str.956:                             ; @.str.956
	.asciz	"[tapspam] pass-through ON (%@): remoteForced=%d remoteVerified=%d fallbackHidden=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.957
l__unnamed_cfstring_.957:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.956
	.quad	83                              ; 0x53

.zerofill __DATA,__bss,_gRemoteHitSaved,1,0 ; @gRemoteHitSaved
	.section	__TEXT,__cstring,cstring_literals
l_.str.959:                             ; @.str.959
	.asciz	"[tapspam] pass-through OFF (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.960
l__unnamed_cfstring_.960:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.959
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.961:                             ; @.str.961
	.asciz	"hitTest:withEvent:"

l_.str.962:                             ; @.str.962
	.asciz	"pointInside:withEvent:"

l_.str.963:                             ; @.str.963
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.964:                             ; @.str.964
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.965:                             ; @.str.965
	.asciz	"class_replaceMethod"

l_.str.967:                             ; @.str.967
	.asciz	"restore exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.968
l__unnamed_cfstring_.968:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.967
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.970:                             ; @.str.970
	.asciz	"[tapspam] remote pass-through OFF restored=%d winClass=0x%llx viewClass=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.971
l__unnamed_cfstring_.971:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.970
	.quad	78                              ; 0x4e

	.section	__TEXT,__cstring,cstring_literals
l_.str.973:                             ; @.str.973
	.asciz	"remote pass-through: window/bridge not usable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.974
l__unnamed_cfstring_.974:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.973
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.976:                             ; @.str.976
	.asciz	"force exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.977
l__unnamed_cfstring_.977:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.976
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.979:                             ; @.str.979
	.asciz	"remote hit-test probe was not nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.980
l__unnamed_cfstring_.980:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.979
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.982:                             ; @.str.982
	.asciz	"class_replaceMethod failed while forcing hitTest/pointInside"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.983
l__unnamed_cfstring_.983:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.982
	.quad	60                              ; 0x3c

	.section	__TEXT,__cstring,cstring_literals
l_.str.985:                             ; @.str.985
	.asciz	"[tapspam] remote pass-through ON verified=%d applied=%d winClass=0x%llx viewClass=0x%llx origWinHit=0x%llx origWinInside=0x%llx origViewHit=0x%llx origViewInside=0x%llx err=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.986
l__unnamed_cfstring_.986:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.985
	.quad	175                             ; 0xaf

.zerofill __DATA,__bss,_gButtonWindowSBpid,8,3 ; @gButtonWindowSBpid
	.section	__TEXT,__cstring,cstring_literals
l_.str.988:                             ; @.str.988
	.asciz	"remote hit-test capture: window/bridge not ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.989
l__unnamed_cfstring_.989:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.988
	.quad	48                              ; 0x30

	.section	__TEXT,__cstring,cstring_literals
l_.str.990:                             ; @.str.990
	.asciz	"object_getClass"

l_.str.991:                             ; @.str.991
	.asciz	"sched_yield"

l_.str.993:                             ; @.str.993
	.asciz	"remote hitTest capture failed: winClass=0x%llx zeroIMP=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.994
l__unnamed_cfstring_.994:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.993
	.quad	61                              ; 0x3d

	.section	__TEXT,__cstring,cstring_literals
l_.str.996:                             ; @.str.996
	.asciz	"[tapspam] %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.997
l__unnamed_cfstring_.997:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.996
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.998:                             ; @.str.998
	.asciz	"class_getInstanceMethod"

l_.str.1000:                            ; @.str.1000
	.asciz	"remote hitTest capture failed: window class %s has no hitTest/pointInside method"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1001
l__unnamed_cfstring_.1001:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1000
	.quad	80                              ; 0x50

	.section	__TEXT,__cstring,cstring_literals
l_.str.1002:                            ; @.str.1002
	.asciz	"TapSpamButtonWindow"

l_.str.1005:                            ; @.str.1005
	.asciz	"remote hitTest capture failed: view class has no hitTest/pointInside method"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1006
l__unnamed_cfstring_.1006:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1005
	.quad	75                              ; 0x4b

.zerofill __DATA,__bss,_gRemoteWinRemote,8,3 ; @gRemoteWinRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.1007:                            ; @.str.1007
	.asciz	"method_getImplementation"

l_.str.1008:                            ; @.str.1008
	.asciz	"class_getInstanceVariable"

l_.str.1009:                            ; @.str.1009
	.asciz	"_ignoresHitTest"

l_.str.1011:                            ; @.str.1011
	.asciz	"[tapspam] remote hit-test ready: winClass=0x%llx viewClass=0x%llx origWinHit=0x%llx origWinInside=0x%llx origViewHit=0x%llx origViewInside=0x%llx ignoresHitTestIvar=%d/%d zeroIMP=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1012
l__unnamed_cfstring_.1012:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1011
	.quad	185                             ; 0xb9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1014:                            ; @.str.1014
	.asciz	"probe: no remote window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1015
l__unnamed_cfstring_.1015:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1014
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.1017:                            ; @.str.1017
	.asciz	"probe: rl_plain_proxy returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1018
l__unnamed_cfstring_.1018:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1017
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.1020:                            ; @.str.1020
	.asciz	"probe: remote hitTest still returned %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1021
l__unnamed_cfstring_.1021:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1020
	.quad	39                              ; 0x27

	.section	__TEXT,__cstring,cstring_literals
l_.str.1023:                            ; @.str.1023
	.asciz	"probe exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1024
l__unnamed_cfstring_.1024:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1023
	.quad	19                              ; 0x13

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1026
l_.str.1026:
	.short	36899                           ; 0x9023
	.short	25171                           ; 0x6253
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1027
l__unnamed_cfstring_.1027:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1026
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1029
l_.str.1029:
	.short	20572                           ; 0x505c
	.short	27490                           ; 0x6b62
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1030
l__unnamed_cfstring_.1030:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1029
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1032
l_.str.1032:
	.short	31227                           ; 0x79fb
	.short	21205                           ; 0x52d5
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1033
l__unnamed_cfstring_.1033:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1032
	.quad	2                               ; 0x2

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1035
l_.str.1035:
	.short	36899                           ; 0x9023
	.short	25171                           ; 0x6253
	.short	20013                           ; 0x4e2d
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1036
l__unnamed_cfstring_.1036:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1035
	.quad	3                               ; 0x3

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.1038
l_.str.1038:
	.short	24453                           ; 0x5f85
	.short	27231                           ; 0x6a5f
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1039
l__unnamed_cfstring_.1039:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.1038
	.quad	2                               ; 0x2

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1040"
_OBJC_CLASSLIST_REFERENCES_$_.1040:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1041:             ; @OBJC_METH_VAR_NAME_.1041
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1042
_OBJC_SELECTOR_REFERENCES_.1042:
	.quad	l_OBJC_METH_VAR_NAME_.1041

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1043:             ; @OBJC_METH_VAR_NAME_.1043
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1044
_OBJC_SELECTOR_REFERENCES_.1044:
	.quad	l_OBJC_METH_VAR_NAME_.1043

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1045:             ; @OBJC_METH_VAR_NAME_.1045
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1046
_OBJC_SELECTOR_REFERENCES_.1046:
	.quad	l_OBJC_METH_VAR_NAME_.1045

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1047"
_OBJC_CLASSLIST_REFERENCES_$_.1047:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1048:             ; @OBJC_METH_VAR_NAME_.1048
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1049
_OBJC_SELECTOR_REFERENCES_.1049:
	.quad	l_OBJC_METH_VAR_NAME_.1048

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1050:             ; @OBJC_METH_VAR_NAME_.1050
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1051
_OBJC_SELECTOR_REFERENCES_.1051:
	.quad	l_OBJC_METH_VAR_NAME_.1050

	.section	__TEXT,__cstring,cstring_literals
l_.str.1053:                            ; @.str.1053
	.asciz	"TapSpam idle timer could not be created"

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
	.quad	___tsp_idle_timer_start_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1058:                            ; @.str.1058
	.asciz	"idle_watchdog"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1059
l__unnamed_cfstring_.1059:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1058
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.1061:                            ; @.str.1061
	.asciz	"simulated_done"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1062
l__unnamed_cfstring_.1062:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1061
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.1064:                            ; @.str.1064
	.asciz	"watchdog"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1065
l__unnamed_cfstring_.1065:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1064
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gWindowModeKnown,1,0 ; @gWindowModeKnown
	.section	__TEXT,__cstring,cstring_literals
l_.str.1067:                            ; @.str.1067
	.asciz	"[tapspam] SpringBoard changed (pid %llu -> %llu): dropping stale button references and stopping"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1068
l__unnamed_cfstring_.1068:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1067
	.quad	95                              ; 0x5f

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1069"
_OBJC_CLASSLIST_REFERENCES_$_.1069:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1070:             ; @OBJC_METH_VAR_NAME_.1070
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1071
_OBJC_SELECTOR_REFERENCES_.1071:
	.quad	l_OBJC_METH_VAR_NAME_.1070

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1072:             ; @OBJC_METH_VAR_NAME_.1072
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1073
_OBJC_SELECTOR_REFERENCES_.1073:
	.quad	l_OBJC_METH_VAR_NAME_.1072

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastGeomPoll,8,3 ; @gLastGeomPoll
.zerofill __DATA,__bss,_gDetectedRotation,4,2 ; @gDetectedRotation
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1074"
_OBJC_CLASSLIST_REFERENCES_$_.1074:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1075:             ; @OBJC_METH_VAR_NAME_.1075
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1076
_OBJC_SELECTOR_REFERENCES_.1076:
	.quad	l_OBJC_METH_VAR_NAME_.1075

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1077:             ; @OBJC_METH_VAR_NAME_.1077
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1078
_OBJC_SELECTOR_REFERENCES_.1078:
	.quad	l_OBJC_METH_VAR_NAME_.1077

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1079:             ; @OBJC_METH_VAR_NAME_.1079
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1080
_OBJC_SELECTOR_REFERENCES_.1080:
	.quad	l_OBJC_METH_VAR_NAME_.1079

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1081"
_OBJC_CLASSLIST_REFERENCES_$_.1081:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1082:             ; @OBJC_METH_VAR_NAME_.1082
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1083
_OBJC_SELECTOR_REFERENCES_.1083:
	.quad	l_OBJC_METH_VAR_NAME_.1082

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1084:             ; @OBJC_METH_VAR_NAME_.1084
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1085
_OBJC_SELECTOR_REFERENCES_.1085:
	.quad	l_OBJC_METH_VAR_NAME_.1084

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1086:             ; @OBJC_METH_VAR_NAME_.1086
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1087
_OBJC_SELECTOR_REFERENCES_.1087:
	.quad	l_OBJC_METH_VAR_NAME_.1086

	.section	__TEXT,__cstring,cstring_literals
l_.str.1089:                            ; @.str.1089
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1090
l__unnamed_cfstring_.1090:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1089
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1091:             ; @OBJC_METH_VAR_NAME_.1091
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1092
_OBJC_SELECTOR_REFERENCES_.1092:
	.quad	l_OBJC_METH_VAR_NAME_.1091

	.section	__TEXT,__cstring,cstring_literals
l_.str.1094:                            ; @.str.1094
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1095
l__unnamed_cfstring_.1095:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1094
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.1097:                            ; @.str.1097
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1098
l__unnamed_cfstring_.1098:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1097
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1099:             ; @OBJC_METH_VAR_NAME_.1099
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1100
_OBJC_SELECTOR_REFERENCES_.1100:
	.quad	l_OBJC_METH_VAR_NAME_.1099

	.section	__TEXT,__cstring,cstring_literals
l_.str.1102:                            ; @.str.1102
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1103
l__unnamed_cfstring_.1103:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1102
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.1105:                            ; @.str.1105
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1106
l__unnamed_cfstring_.1106:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1105
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.1108
__unnamed_array_storage.1108:
	.quad	l__unnamed_cfstring_.1103
	.quad	l__unnamed_cfstring_.1106

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.1109
l__unnamed_nsarray_.1109:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.1108

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1110"
_OBJC_CLASSLIST_REFERENCES_$_.1110:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.1112:                            ; @.str.1112
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1113
l__unnamed_cfstring_.1113:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1112
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1114:             ; @OBJC_METH_VAR_NAME_.1114
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1115
_OBJC_SELECTOR_REFERENCES_.1115:
	.quad	l_OBJC_METH_VAR_NAME_.1114

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1116:             ; @OBJC_METH_VAR_NAME_.1116
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1117
_OBJC_SELECTOR_REFERENCES_.1117:
	.quad	l_OBJC_METH_VAR_NAME_.1116

.zerofill __DATA,__bss,_gWindowMode,4,2 ; @gWindowMode
	.section	__TEXT,__cstring,cstring_literals
l_.str.1119:                            ; @.str.1119
	.asciz	"[tapspam] button window coordinate space: %s bounds=%.0fx%.0f (natural=%.0fx%.0f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1120
l__unnamed_cfstring_.1120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1119
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.1121:                            ; @.str.1121
	.asciz	"rotated"

l_.str.1122:                            ; @.str.1122
	.asciz	"natural"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1123:             ; @OBJC_METH_VAR_NAME_.1123
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1124
_OBJC_SELECTOR_REFERENCES_.1124:
	.quad	l_OBJC_METH_VAR_NAME_.1123

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1125:             ; @OBJC_METH_VAR_NAME_.1125
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1126
_OBJC_SELECTOR_REFERENCES_.1126:
	.quad	l_OBJC_METH_VAR_NAME_.1125

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1127:             ; @OBJC_METH_VAR_NAME_.1127
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1128
_OBJC_SELECTOR_REFERENCES_.1128:
	.quad	l_OBJC_METH_VAR_NAME_.1127

	.section	__TEXT,__cstring,cstring_literals
l_.str.1130:                            ; @.str.1130
	.asciz	"button layout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1131
l__unnamed_cfstring_.1131:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1130
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.1133:                            ; @.str.1133
	.asciz	"[tapspam] button layout error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1134
l__unnamed_cfstring_.1134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1133
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1136:                            ; @.str.1136
	.asciz	"count"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1137
l__unnamed_cfstring_.1137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1136
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1139:                            ; @.str.1139
	.asciz	"mean"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1140
l__unnamed_cfstring_.1140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1139
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.1142:                            ; @.str.1142
	.asciz	"stddev"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1143
l__unnamed_cfstring_.1143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1142
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1145:                            ; @.str.1145
	.asciz	"abort_idle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1146
l__unnamed_cfstring_.1146:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1145
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.1148:                            ; @.str.1148
	.asciz	"[tapspam] aborting active session: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1149
l__unnamed_cfstring_.1149:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1148
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.1151:                            ; @.str.1151
	.asciz	"abort"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1152
l__unnamed_cfstring_.1152:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1151
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1153:             ; @OBJC_METH_VAR_NAME_.1153
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1154
_OBJC_SELECTOR_REFERENCES_.1154:
	.quad	l_OBJC_METH_VAR_NAME_.1153

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1155"
_OBJC_CLASSLIST_REFERENCES_$_.1155:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1156:             ; @OBJC_METH_VAR_NAME_.1156
	.asciz	"whitespaceAndNewlineCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1157
_OBJC_SELECTOR_REFERENCES_.1157:
	.quad	l_OBJC_METH_VAR_NAME_.1156

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1158:             ; @OBJC_METH_VAR_NAME_.1158
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1159
_OBJC_SELECTOR_REFERENCES_.1159:
	.quad	l_OBJC_METH_VAR_NAME_.1158

	.section	__TEXT,__cstring,cstring_literals
l_.str.1161:                            ; @.str.1161
	.asciz	"button show: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1162
l__unnamed_cfstring_.1162:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1161
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.1164:                            ; @.str.1164
	.asciz	"hide"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1165
l__unnamed_cfstring_.1165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1164
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1166"
_OBJC_CLASSLIST_REFERENCES_$_.1166:
	.quad	_OBJC_CLASS_$_TapSpamButtonWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1167:             ; @OBJC_METH_VAR_NAME_.1167
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1168
_OBJC_SELECTOR_REFERENCES_.1168:
	.quad	l_OBJC_METH_VAR_NAME_.1167

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1169:             ; @OBJC_METH_VAR_NAME_.1169
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1170
_OBJC_SELECTOR_REFERENCES_.1170:
	.quad	l_OBJC_METH_VAR_NAME_.1169

	.section	__TEXT,__cstring,cstring_literals
l_.str.1172:                            ; @.str.1172
	.asciz	"TapSpamButtonWindow could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1173
l__unnamed_cfstring_.1173:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1172
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1174:             ; @OBJC_METH_VAR_NAME_.1174
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1175
_OBJC_SELECTOR_REFERENCES_.1175:
	.quad	l_OBJC_METH_VAR_NAME_.1174

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1176:             ; @OBJC_METH_VAR_NAME_.1176
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1177
_OBJC_SELECTOR_REFERENCES_.1177:
	.quad	l_OBJC_METH_VAR_NAME_.1176

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1178:             ; @OBJC_METH_VAR_NAME_.1178
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1179
_OBJC_SELECTOR_REFERENCES_.1179:
	.quad	l_OBJC_METH_VAR_NAME_.1178

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1180:             ; @OBJC_METH_VAR_NAME_.1180
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1181
_OBJC_SELECTOR_REFERENCES_.1181:
	.quad	l_OBJC_METH_VAR_NAME_.1180

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1182"
_OBJC_CLASSLIST_REFERENCES_$_.1182:
	.quad	_OBJC_CLASS_$_TapSpamButtonView

	.section	__TEXT,__cstring,cstring_literals
l_.str.1184:                            ; @.str.1184
	.asciz	"TapSpamButtonView could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1185
l__unnamed_cfstring_.1185:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1184
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1186:             ; @OBJC_METH_VAR_NAME_.1186
	.asciz	"setMultipleTouchEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1187
_OBJC_SELECTOR_REFERENCES_.1187:
	.quad	l_OBJC_METH_VAR_NAME_.1186

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1188:             ; @OBJC_METH_VAR_NAME_.1188
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1189
_OBJC_SELECTOR_REFERENCES_.1189:
	.quad	l_OBJC_METH_VAR_NAME_.1188

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1190"
_OBJC_CLASSLIST_REFERENCES_$_.1190:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1191:             ; @OBJC_METH_VAR_NAME_.1191
	.asciz	"whiteColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1192
_OBJC_SELECTOR_REFERENCES_.1192:
	.quad	l_OBJC_METH_VAR_NAME_.1191

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1193:             ; @OBJC_METH_VAR_NAME_.1193
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1194
_OBJC_SELECTOR_REFERENCES_.1194:
	.quad	l_OBJC_METH_VAR_NAME_.1193

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1195:             ; @OBJC_METH_VAR_NAME_.1195
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1196
_OBJC_SELECTOR_REFERENCES_.1196:
	.quad	l_OBJC_METH_VAR_NAME_.1195

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1197:             ; @OBJC_METH_VAR_NAME_.1197
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1198
_OBJC_SELECTOR_REFERENCES_.1198:
	.quad	l_OBJC_METH_VAR_NAME_.1197

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1199:             ; @OBJC_METH_VAR_NAME_.1199
	.asciz	"setAdjustsFontSizeToFitWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1200
_OBJC_SELECTOR_REFERENCES_.1200:
	.quad	l_OBJC_METH_VAR_NAME_.1199

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1201:             ; @OBJC_METH_VAR_NAME_.1201
	.asciz	"setMinimumScaleFactor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1202
_OBJC_SELECTOR_REFERENCES_.1202:
	.quad	l_OBJC_METH_VAR_NAME_.1201

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1203:             ; @OBJC_METH_VAR_NAME_.1203
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1204
_OBJC_SELECTOR_REFERENCES_.1204:
	.quad	l_OBJC_METH_VAR_NAME_.1203

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1205:             ; @OBJC_METH_VAR_NAME_.1205
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1206
_OBJC_SELECTOR_REFERENCES_.1206:
	.quad	l_OBJC_METH_VAR_NAME_.1205

	.section	__TEXT,__cstring,cstring_literals
l_.str.1208:                            ; @.str.1208
	.asciz	"[tapspam] button created: class=TapSpamButtonWindow level=%.0f size=%.0f shape=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1209
l__unnamed_cfstring_.1209:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1208
	.quad	81                              ; 0x51

	.section	__TEXT,__cstring,cstring_literals
l_.str.1211:                            ; @.str.1211
	.asciz	"button create: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1212
l__unnamed_cfstring_.1212:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1211
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.1214:                            ; @.str.1214
	.asciz	"[tapspam] button create failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1215
l__unnamed_cfstring_.1215:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1214
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.1217:                            ; @.str.1217
	.asciz	"begin_invalid"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1218
l__unnamed_cfstring_.1218:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1217
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.1220:                            ; @.str.1220
	.asciz	"stale_before_begin"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1221
l__unnamed_cfstring_.1221:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1220
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1223:                            ; @.str.1223
	.asciz	"begin_no_window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1224
l__unnamed_cfstring_.1224:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1223
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gConsecutiveFailures,4,2 ; @gConsecutiveFailures
	.section	__TEXT,__cstring,cstring_literals
l_.str.1226:                            ; @.str.1226
	.asciz	"begin"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1227
l__unnamed_cfstring_.1227:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1226
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1229:                            ; @.str.1229
	.asciz	"hold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1230
l__unnamed_cfstring_.1230:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1229
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.1232:                            ; @.str.1232
	.asciz	"[tapspam] session begin: gen=%d simulated=%d point=(%.1f,%.1f) delay=%.0fms base=%.1fHz max=%.1fHz tol=%.0f%% hold=%.0fms size=%.0f shape=%s button=(%.1f,%.1f)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1233
l__unnamed_cfstring_.1233:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1232
	.quad	159                             ; 0x9f

	.section	__TEXT,__cstring,cstring_literals
l_.str.1235:                            ; @.str.1235
	.asciz	"TapSpam spam timer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1236
l__unnamed_cfstring_.1236:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1235
	.quad	39                              ; 0x27

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1238
___block_literal_global.1238:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_fast_timer_start_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1240:                            ; @.str.1240
	.asciz	"watchdog_no_finger"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1241
l__unnamed_cfstring_.1241:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1240
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1243:                            ; @.str.1243
	.asciz	"spam_start"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1244
l__unnamed_cfstring_.1244:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1243
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.1246:                            ; @.str.1246
	.asciz	"[tapspam] long press reached: spam start button=(%.1f,%.1f) size=%.0f shape=%s range=[target %.1f..%.1f Hz, max %.1f Hz]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1247
l__unnamed_cfstring_.1247:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1246
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.1249:                            ; @.str.1249
	.asciz	"max_hold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1250
l__unnamed_cfstring_.1250:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1249
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1252:                            ; @.str.1252
	.asciz	"tsp_pick_tap_point failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1253
l__unnamed_cfstring_.1253:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1252
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.1255:                            ; @.str.1255
	.asciz	"pick_failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1256
l__unnamed_cfstring_.1256:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1255
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.1258:                            ; @.str.1258
	.asciz	"tap down failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1259
l__unnamed_cfstring_.1259:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1258
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.1261:                            ; @.str.1261
	.asciz	"[tapspam] tap down failed #%d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1262
l__unnamed_cfstring_.1262:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1261
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1264:                            ; @.str.1264
	.asciz	"down_failures"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1265
l__unnamed_cfstring_.1265:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1264
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gPendingDownAt,8,3 ; @gPendingDownAt
.zerofill __DATA,__bss,_gPointSeq,8,3   ; @gPointSeq
	.section	__TEXT,__cstring,cstring_literals
l_.str.1267:                            ; @.str.1267
	.asciz	"naturalX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1268
l__unnamed_cfstring_.1268:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1267
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1270:                            ; @.str.1270
	.asciz	"naturalY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1271
l__unnamed_cfstring_.1271:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1270
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1273:                            ; @.str.1273
	.asciz	"index"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1274
l__unnamed_cfstring_.1274:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1273
	.quad	5                               ; 0x5

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.1276
l__unnamed_nsconstantdoublenumber_.1276:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x0000000000000000              ; double 0

	.section	__TEXT,__cstring,cstring_literals
l_.str.1278:                            ; @.str.1278
	.asciz	"holdMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1279
l__unnamed_cfstring_.1279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1278
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1280:             ; @OBJC_METH_VAR_NAME_.1280
	.asciz	"dictionaryWithObjectsAndKeys:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1281
_OBJC_SELECTOR_REFERENCES_.1281:
	.quad	l_OBJC_METH_VAR_NAME_.1280

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1282:             ; @OBJC_METH_VAR_NAME_.1282
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1283
_OBJC_SELECTOR_REFERENCES_.1283:
	.quad	l_OBJC_METH_VAR_NAME_.1282

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1284:             ; @OBJC_METH_VAR_NAME_.1284
	.asciz	"removeObjectAtIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1285
_OBJC_SELECTOR_REFERENCES_.1285:
	.quad	l_OBJC_METH_VAR_NAME_.1284

	.section	__TEXT,__cstring,cstring_literals
l_.str.1287:                            ; @.str.1287
	.asciz	"[tapspam] tap #%lld down upright=(%.1f,%.1f) natural=(%.1f,%.1f) buttonUpright=(%.1f,%.1f) size=%.0f shape=%s interval=%.1fms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1288
l__unnamed_cfstring_.1288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1287
	.quad	125                             ; 0x7d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1290:                            ; @.str.1290
	.asciz	"tap up without a pending down"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1291
l__unnamed_cfstring_.1291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1290
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1293:                            ; @.str.1293
	.asciz	"up failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1294
l__unnamed_cfstring_.1294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1293
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1296:                            ; @.str.1296
	.asciz	"tap up failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1297
l__unnamed_cfstring_.1297:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1296
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.1299:                            ; @.str.1299
	.asciz	"[tapspam] tap up failed: %@ -> emergency cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1300
l__unnamed_cfstring_.1300:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1299
	.quad	47                              ; 0x2f

	.section	__TEXT,__cstring,cstring_literals
l_.str.1302:                            ; @.str.1302
	.asciz	"tap up failed (%@) and cancel_all failed (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1303
l__unnamed_cfstring_.1303:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1302
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1305:                            ; @.str.1305
	.asciz	"tap up failed (%@) and cancel exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1306
l__unnamed_cfstring_.1306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1305
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.1308:                            ; @.str.1308
	.asciz	"up_failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1309
l__unnamed_cfstring_.1309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1308
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1311:                            ; @.str.1311
	.asciz	"finish_spam"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1312
l__unnamed_cfstring_.1312:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1311
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.1314:                            ; @.str.1314
	.asciz	"[tapspam] spam stopped: reason=%@ taps=%lld downs=%lld ups=%lld fault=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1315
l__unnamed_cfstring_.1315:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1314
	.quad	72                              ; 0x48

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1317
___block_literal_global.1317:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_pref_changed_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.p2align	3, 0x0                          ; @__block_literal_global.1319
___block_literal_global.1319:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___tsp_pref_changed_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1321:                            ; @.str.1321
	.asciz	"pref apply: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1322
l__unnamed_cfstring_.1322:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1321
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.1324:                            ; @.str.1324
	.asciz	"[tapspam] pref apply exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1325
l__unnamed_cfstring_.1325:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1324
	.quad	34                              ; 0x22

	.section	__TEXT,__cstring,cstring_literals
l_.str.1327:                            ; @.str.1327
	.asciz	"pref_changed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1328
l__unnamed_cfstring_.1328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1327
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.1330:                            ; @.str.1330
	.asciz	"[tapspam] enabled but button show failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1331
l__unnamed_cfstring_.1331:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1330
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.1333:                            ; @.str.1333
	.asciz	"[tapspam] prefs applied: enabled=%d shown=%d size=%.0f shape=%s opacity=%.2f delay=%.0f base=%.1f max=%.1f tol=%.0f hold=%.1f jitter=%.1f drag=%.0f maxHold=%.0f savedPos=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1334
l__unnamed_cfstring_.1334:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1333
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
	.p2align	2, 0x0                          ; @switch.table.tsp_refresh_geometry.1337
l_switch.table.tsp_refresh_geometry.1337:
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
