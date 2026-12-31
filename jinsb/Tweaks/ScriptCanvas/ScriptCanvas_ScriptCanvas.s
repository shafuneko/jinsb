	.build_version ios, 15, 0	sdk_version 26, 5
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[ScriptCanvasWindow hitTest:withEvent:]
"-[ScriptCanvasWindow hitTest:withEvent:]": ; @"\01-[ScriptCanvasWindow hitTest:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	x0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ScriptCanvasWindow pointInside:withEvent:]
"-[ScriptCanvasWindow pointInside:withEvent:]": ; @"\01-[ScriptCanvasWindow pointInside:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ScriptCanvasRootView hitTest:withEvent:]
"-[ScriptCanvasRootView hitTest:withEvent:]": ; @"\01-[ScriptCanvasRootView hitTest:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	x0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ScriptCanvasRootView pointInside:withEvent:]
"-[ScriptCanvasRootView pointInside:withEvent:]": ; @"\01-[ScriptCanvasRootView pointInside:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_set_owner        ; -- Begin function script_canvas_set_owner
	.p2align	2
_script_canvas_set_owner:               ; @script_canvas_set_owner
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh0:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	adrp	x9, _gOwner@PAGE
	ldr	x8, [x9, _gOwner@PAGEOFF]
	str	x0, [x9, _gOwner@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp739
	brk	#0xc471
Ltmp739:
	b	_objc_release
	.loh AdrpLdr	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_owner            ; -- Begin function script_canvas_owner
	.p2align	2
_script_canvas_owner:                   ; @script_canvas_owner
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
Lloh2:
	adrp	x8, _gOwner@PAGE
Lloh3:
	ldr	x8, [x8, _gOwner@PAGEOFF]
Lloh4:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh5:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp740
	brk	#0xc471
Ltmp740:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpLdr	Lloh2, Lloh3
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_show             ; -- Begin function script_canvas_show
	.p2align	2
_script_canvas_show:                    ; @script_canvas_show
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	sub	sp, sp, #224
	stp	d11, d10, [sp, #96]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #112]              ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
Lloh6:
	adrp	x21, _g_rl_ready@GOTPAGE
Lloh7:
	ldr	x21, [x21, _g_rl_ready@GOTPAGEOFF]
Lloh8:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh9:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
	cbz	x0, LBB6_3
; %bb.1:
	str	xzr, [x0]
	ldr	w8, [x21]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_4
; %bb.2:
	mov	x9, x0
	mov	w0, #0                          ; =0x0
Lloh10:
	adrp	x8, l__unnamed_cfstring_.8@PAGE
Lloh11:
	add	x8, x8, l__unnamed_cfstring_.8@PAGEOFF
	str	x8, [x9]
	b	LBB6_152
LBB6_3:
	ldr	w8, [x21]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB6_151
LBB6_4:
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Lloh12:
	adrp	x8, _gWin@PAGE
Lloh13:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh14:
	adrp	x8, _gRoot@PAGE
Lloh15:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB6_12
; %bb.5:
Ltmp0:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp1:
; %bb.6:
Lloh16:
	adrp	x8, _gWinIsPassive@PAGE
	strb	wzr, [x8, _gWinIsPassive@PAGEOFF]
Lloh17:
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	wzr, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp3:
Lloh18:
	adrp	x0, l__unnamed_cfstring_.221@PAGE
Lloh19:
	add	x0, x0, l__unnamed_cfstring_.221@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp4:
; %bb.7:
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.230@PAGE
	adrp	x19, _OBJC_SELECTOR_REFERENCES_.232@PAGE
	cbz	x0, LBB6_23
; %bb.8:
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.223@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.223@PAGEOFF]
Ltmp5:
	bl	_objc_msgSend
Ltmp6:
; %bb.9:
	mov	x20, x0
	bl	_objc_retain
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	cbz	x2, LBB6_13
; %bb.10:
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.225@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.225@PAGEOFF]
Ltmp7:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp8:
; %bb.11:
	mov	x22, x0
	b	LBB6_17
LBB6_12:
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh25:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	b	LBB6_92
LBB6_13:
Lloh26:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGE
Lloh27:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGEOFF]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
Ltmp9:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp10:
; %bb.14:
	mov	x23, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
Ltmp11:
	bl	_objc_msgSend
Ltmp12:
; %bb.15:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
Ltmp13:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp14:
; %bb.16:
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
	mov	x20, x23
LBB6_17:
	mov	x0, x20
	bl	_objc_release
	cbz	x22, LBB6_23
; %bb.18:
	mov	w8, #1                          ; =0x1
	adrp	x9, _gWinIsPassive@PAGE
	strb	w8, [x9, _gWinIsPassive@PAGEOFF]
	b	LBB6_32
LBB6_19:
Ltmp2:
	b	LBB6_218
LBB6_20:
Ltmp15:
	mov	x20, x1
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cmp	w20, #1
	b.ne	LBB6_219
; %bb.21:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp16:
	str	x20, [sp]
Lloh30:
	adrp	x0, l__unnamed_cfstring_.235@PAGE
Lloh31:
	add	x0, x0, l__unnamed_cfstring_.235@PAGEOFF
	bl	_rl_log
Ltmp17:
; %bb.22:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB6_23:
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.236@PAGE
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cbz	x8, LBB6_27
; %bb.24:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.236@PAGEOFF]
Ltmp19:
	bl	_objc_alloc
Ltmp20:
; %bb.25:
Lloh32:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.225@PAGE
Lloh33:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.225@PAGEOFF]
Ltmp21:
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp22:
; %bb.26:
	mov	x22, x0
	cbnz	x0, LBB6_32
LBB6_27:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.236@PAGEOFF]
Ltmp23:
	bl	_objc_alloc
Ltmp24:
; %bb.28:
	mov	x20, x0
Lloh34:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGE
Lloh35:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGEOFF]
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh37:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
Ltmp25:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp26:
; %bb.29:
	mov	x23, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
Ltmp27:
	bl	_objc_msgSend
Ltmp28:
; %bb.30:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
Ltmp29:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp30:
; %bb.31:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x22, LBB6_147
LBB6_32:
Lloh38:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGE
Lloh39:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGEOFF]
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.239@PAGE
Lloh41:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.239@PAGEOFF]
Ltmp32:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.33:
	mov	x20, x0
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.241@PAGE
Lloh43:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.241@PAGEOFF]
Ltmp34:
	mov	x0, x22
	mov	x1, x25
	mov	x2, x20
	bl	_objc_msgSend
Ltmp35:
; %bb.34:
	mov	x0, x20
	bl	_objc_release
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh45:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Ltmp36:
	mov	x0, x22
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp37:
; %bb.35:
Lloh46:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh47:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh48:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.245@PAGE
Lloh50:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.245@PAGEOFF]
Ltmp38:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp39:
; %bb.36:
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh52:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
Ltmp40:
	mov	x0, x22
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp41:
; %bb.37:
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp42:
	mov	x0, x22
	str	x1, [sp, #64]                   ; 8-byte Folded Spill
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp43:
; %bb.38:
	adrp	x8, _gWinIsPassive@PAGE
	ldrb	w8, [x8, _gWinIsPassive@PAGEOFF]
	tbnz	w8, #0, LBB6_57
; %bb.39:
Ltmp44:
	mov	x0, x22
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp45:
; %bb.40:
	mov	x23, x0
	cbz	x0, LBB6_55
; %bb.41:
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.287@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.287@PAGEOFF]
Ltmp46:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp47:
; %bb.42:
	cbz	x0, LBB6_55
; %bb.43:
Ltmp48:
	str	x0, [sp]
Lloh57:
	adrp	x0, l_.str.288@PAGE
Lloh58:
	add	x0, x0, l_.str.288@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp49:
; %bb.44:
Ltmp50:
Lloh59:
	adrp	x0, l_.str.289@PAGE
Lloh60:
	add	x0, x0, l_.str.289@PAGEOFF
	bl	_rl_fn
Ltmp51:
; %bb.45:
	mov	x28, x21
	mov	w21, #0                         ; =0x0
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	cbz	x8, LBB6_56
; %bb.46:
	mov	x20, x0
	cbz	x0, LBB6_56
; %bb.47:
Ltmp52:
Lloh61:
	adrp	x0, l_.str.290@PAGE
Lloh62:
	add	x0, x0, l_.str.290@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp53:
; %bb.48:
Ltmp54:
Lloh63:
	adrp	x0, l_.str.291@PAGE
Lloh64:
	add	x0, x0, l_.str.291@PAGEOFF
	bl	_rl_sel
Ltmp55:
; %bb.49:
Ltmp56:
	mov	x21, x0
Lloh65:
	adrp	x0, l_.str.292@PAGE
Lloh66:
	add	x0, x0, l_.str.292@PAGEOFF
	bl	_rl_cstr
Ltmp57:
; %bb.50:
Ltmp58:
	stp	x20, x0, [sp, #16]
	ldp	x9, x8, [sp, #48]               ; 16-byte Folded Reload
	stp	x8, x9, [sp]
Lloh67:
	adrp	x0, l_.str.293@PAGE
Lloh68:
	add	x0, x0, l_.str.293@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp59:
; %bb.51:
Ltmp60:
Lloh69:
	adrp	x0, l_.str.294@PAGE
Lloh70:
	add	x0, x0, l_.str.294@PAGEOFF
	bl	_rl_cstr
Ltmp61:
; %bb.52:
Ltmp62:
	stp	x20, x0, [sp, #16]
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	stp	x8, x21, [sp]
Lloh71:
	adrp	x0, l_.str.293@PAGE
Lloh72:
	add	x0, x0, l_.str.293@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp63:
; %bb.53:
Ltmp64:
	ldp	x9, x8, [sp, #48]               ; 16-byte Folded Reload
	stp	x9, x0, [sp, #8]
	str	x8, [sp]
Lloh73:
	adrp	x0, l__unnamed_cfstring_.297@PAGE
Lloh74:
	add	x0, x0, l__unnamed_cfstring_.297@PAGEOFF
	bl	_rl_log
Ltmp65:
; %bb.54:
	mov	w21, #1                         ; =0x1
	b	LBB6_56
LBB6_55:
	mov	x28, x21
	mov	w21, #0                         ; =0x0
LBB6_56:
	mov	x0, x23
	bl	_objc_release
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	w21, [x8, _gWinForcedHitTestNil@PAGEOFF]
	mov	x21, x28
LBB6_57:
Lloh75:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.248@PAGE
Lloh76:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.248@PAGEOFF]
Ltmp66:
	bl	_objc_alloc
Ltmp67:
; %bb.58:
	mov	x20, x0
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh78:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
Ltmp68:
	mov	x0, x22
	mov	x1, x28
	bl	_objc_msgSend
Ltmp69:
; %bb.59:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
Ltmp70:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp71:
; %bb.60:
	mov	x23, x0
	cbz	x0, LBB6_103
; %bb.61:
Lloh79:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGE
Lloh80:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGEOFF]
Ltmp72:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp73:
; %bb.62:
Ltmp74:
	mov	x20, x0
	mov	x0, x23
	mov	x1, x25
	mov	x2, x20
	bl	_objc_msgSend
Ltmp75:
; %bb.63:
	mov	x0, x20
	bl	_objc_release
Ltmp76:
	mov	x0, x23
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp77:
; %bb.64:
Ltmp78:
	mov	x0, x23
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp79:
; %bb.65:
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh82:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
Ltmp80:
	mov	x0, x23
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp81:
; %bb.66:
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp82:
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp83:
; %bb.67:
	mov	x0, x22
	bl	_objc_retain
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	x22, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	mov	x0, x23
	bl	_objc_retain
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	x23, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
Ltmp84:
	mov	x0, x22
	mov	x1, x28
	bl	_objc_msgSend
Ltmp85:
; %bb.68:
Lloh85:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh86:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh87:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh88:
	adrp	x8, _gBounds.3@PAGE
	str	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp87:
	mov	x0, x23
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp88:
; %bb.69:
	mov	x0, x22
	bl	_objc_retain
	adrp	x19, _gWinRemoteClass@PAGE
	ldr	x0, [x19, _gWinRemoteClass@PAGEOFF]
	str	xzr, [x19, _gWinRemoteClass@PAGEOFF]
	bl	_objc_release
	adrp	x27, _gWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp89:
	mov	x0, x22
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp90:
; %bb.70:
	mov	x24, x0
	cbz	x0, LBB6_89
; %bb.71:
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.287@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.287@PAGEOFF]
Ltmp91:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp92:
; %bb.72:
	cbz	x0, LBB6_89
; %bb.73:
Ltmp93:
	str	x0, [sp]
Lloh91:
	adrp	x0, l_.str.288@PAGE
Lloh92:
	add	x0, x0, l_.str.288@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp94:
; %bb.74:
	mov	x25, x0
	cbz	x0, LBB6_89
; %bb.75:
Ltmp95:
	str	x25, [sp]
Lloh93:
	adrp	x0, l_.str.300@PAGE
Lloh94:
	add	x0, x0, l_.str.300@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp96:
; %bb.76:
Ltmp97:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp98:
; %bb.77:
	ldr	x8, [x19, _gWinRemoteClass@PAGEOFF]
	str	x0, [x19, _gWinRemoteClass@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp99:
Lloh95:
	adrp	x0, l_.str.290@PAGE
Lloh96:
	add	x0, x0, l_.str.290@PAGEOFF
	bl	_rl_sel
Ltmp100:
; %bb.78:
Ltmp101:
	mov	x20, x0
	stp	x25, x0, [sp]
Lloh97:
	adrp	x0, l_.str.301@PAGE
Lloh98:
	add	x0, x0, l_.str.301@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp102:
; %bb.79:
	cbz	x0, LBB6_81
; %bb.80:
Ltmp103:
	str	x0, [sp]
Lloh99:
	adrp	x0, l_.str.302@PAGE
Lloh100:
	add	x0, x0, l_.str.302@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp104:
LBB6_81:
Ltmp105:
Lloh101:
	adrp	x0, l_.str.303@PAGE
Lloh102:
	add	x0, x0, l_.str.303@PAGEOFF
	bl	_rl_class
Ltmp106:
; %bb.82:
	cbz	x0, LBB6_86
; %bb.83:
Ltmp107:
	stp	x0, x20, [sp]
Lloh103:
	adrp	x0, l_.str.301@PAGE
Lloh104:
	add	x0, x0, l_.str.301@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp108:
; %bb.84:
	cbz	x0, LBB6_86
; %bb.85:
Ltmp109:
	str	x0, [sp]
Lloh105:
	adrp	x0, l_.str.302@PAGE
Lloh106:
	add	x0, x0, l_.str.302@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp110:
LBB6_86:
Ltmp111:
Lloh107:
	adrp	x0, l_.str.305@PAGE
Lloh108:
	add	x0, x0, l_.str.305@PAGEOFF
	bl	_rl_cstr
Ltmp112:
; %bb.87:
Ltmp113:
	stp	x25, x0, [sp]
Lloh109:
	adrp	x0, l_.str.304@PAGE
Lloh110:
	add	x0, x0, l_.str.304@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp114:
; %bb.88:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB6_89:
Lloh111:
	adrp	x27, l__unnamed_cfstring_.308@PAGE
Lloh112:
	add	x27, x27, l__unnamed_cfstring_.308@PAGEOFF
	str	x27, [sp, #88]
Ltmp115:
	add	x1, sp, #88
	mov	x0, x22
	bl	_sc_probe_remote_hit_test
Ltmp116:
; %bb.90:
	mov	x25, x0
	ldr	x20, [sp, #88]
	mov	x0, x20
	bl	_objc_retain
	adrp	x26, _gWinRemoteHitTestNil@PAGE
	strb	w25, [x26, _gWinRemoteHitTestNil@PAGEOFF]
	cmp	x20, #0
	csel	x25, x27, x20, eq
	mov	x0, x25
	bl	_objc_retain
	adrp	x28, _gWinHitTestTarget@PAGE
	ldr	x0, [x28, _gWinHitTestTarget@PAGEOFF]
	str	x25, [x28, _gWinHitTestTarget@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x19, _gWinRemoteClass@PAGEOFF]
	cmp	x8, #0
	csel	x8, x27, x8, eq
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w9, [x9, _gWinIsPassive@PAGEOFF]
	adrp	x10, _gWinForcedHitTestNil@PAGE
	ldrb	w10, [x10, _gWinForcedHitTestNil@PAGEOFF]
	ldrb	w11, [x26, _gWinRemoteHitTestNil@PAGEOFF]
	ldr	x12, [x28, _gWinHitTestTarget@PAGEOFF]
Ltmp117:
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh113:
	adrp	x0, l__unnamed_cfstring_.311@PAGE
Lloh114:
	add	x0, x0, l__unnamed_cfstring_.311@PAGEOFF
	bl	_rl_log
Ltmp118:
; %bb.91:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh115:
	adrp	x8, _gWin@PAGE
Lloh116:
	ldr	x0, [x8, _gWin@PAGEOFF]
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
LBB6_92:
	adrp	x22, _gShown@PAGE
	ldrb	w20, [x22, _gShown@PAGEOFF]
	mov	x27, x1
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	w8, #1                          ; =0x1
	strb	w8, [x22, _gShown@PAGEOFF]
	tbnz	w20, #0, LBB6_94
; %bb.93:
Lloh117:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh118:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh119:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh120:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh121:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh122:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh123:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh124:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh125:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh126:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh127:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
LBB6_94:
Lloh128:
	adrp	x8, _gWebView@PAGE
Lloh129:
	ldr	x8, [x8, _gWebView@PAGEOFF]
	cbz	x8, LBB6_96
LBB6_95:
	mov	w0, #1                          ; =0x1
	b	LBB6_152
LBB6_96:
	ldr	w8, [x21]
Lloh130:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh131:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh132:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_105
; %bb.97:
Lloh133:
	adrp	x25, l__unnamed_cfstring_.328@PAGE
Lloh134:
	add	x25, x25, l__unnamed_cfstring_.328@PAGEOFF
LBB6_98:
	mov	x0, x25
	bl	_objc_retain
LBB6_99:
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	cbz	x9, LBB6_101
; %bb.100:
Lloh135:
	adrp	x8, l__unnamed_cfstring_.16@PAGE
Lloh136:
	add	x8, x8, l__unnamed_cfstring_.16@PAGEOFF
	cmp	x25, #0
	mov	x19, x9
	csel	x0, x8, x25, eq
	bl	_objc_retainAutorelease
	str	x0, [x19]
LBB6_101:
	strb	wzr, [x22, _gShown@PAGEOFF]
Lloh137:
	adrp	x8, _gWin@PAGE
Lloh138:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp246:
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp247:
LBB6_102:
	mov	x0, x25
	bl	_objc_release
	b	LBB6_151
LBB6_103:
Ltmp119:
Lloh139:
	adrp	x0, l__unnamed_cfstring_.251@PAGE
Lloh140:
	add	x0, x0, l__unnamed_cfstring_.251@PAGEOFF
	bl	_sc_error
Ltmp120:
; %bb.104:
	mov	x0, x22
	bl	_objc_release
	b	LBB6_148
LBB6_105:
Ltmp130:
Lloh141:
	adrp	x0, l__unnamed_cfstring_.331@PAGE
Lloh142:
	add	x0, x0, l__unnamed_cfstring_.331@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp131:
; %bb.106:
Ltmp133:
	mov	x23, x0
Lloh143:
	adrp	x0, l__unnamed_cfstring_.334@PAGE
Lloh144:
	add	x0, x0, l__unnamed_cfstring_.334@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp134:
; %bb.107:
	cbz	x23, LBB6_109
; %bb.108:
	mov	x20, x0
	cbnz	x0, LBB6_114
LBB6_109:
Ltmp136:
Lloh145:
	adrp	x0, l_.str.336@PAGE
Lloh146:
	add	x0, x0, l_.str.336@PAGEOFF
	bl	_rl_cstr
Ltmp137:
; %bb.110:
Ltmp138:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh147:
	adrp	x0, l_.str.335@PAGE
Lloh148:
	add	x0, x0, l_.str.335@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp139:
; %bb.111:
Ltmp140:
	mov	x21, x0
Lloh149:
	adrp	x0, l__unnamed_cfstring_.331@PAGE
Lloh150:
	add	x0, x0, l__unnamed_cfstring_.331@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp141:
; %bb.112:
Ltmp142:
	mov	x23, x0
Lloh151:
	adrp	x0, l__unnamed_cfstring_.334@PAGE
Lloh152:
	add	x0, x0, l__unnamed_cfstring_.334@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp143:
; %bb.113:
	mov	x20, x0
Lloh153:
	adrp	x8, l_.str.340@PAGE
Lloh154:
	add	x8, x8, l_.str.340@PAGEOFF
Lloh155:
	adrp	x9, l_.str.341@PAGE
Lloh156:
	add	x9, x9, l_.str.341@PAGEOFF
	cmp	x23, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp144:
	stp	x10, x8, [sp, #8]
	str	x21, [sp]
Lloh157:
	adrp	x0, l__unnamed_cfstring_.339@PAGE
Lloh158:
	add	x0, x0, l__unnamed_cfstring_.339@PAGEOFF
	bl	_rl_log
Ltmp145:
LBB6_114:
Lloh159:
	adrp	x25, l__unnamed_cfstring_.344@PAGE
Lloh160:
	add	x25, x25, l__unnamed_cfstring_.344@PAGEOFF
	cbz	x23, LBB6_98
; %bb.115:
	cbz	x20, LBB6_98
; %bb.116:
Lloh161:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.223@PAGE
Lloh162:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.223@PAGEOFF]
Ltmp147:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp148:
; %bb.117:
	mov	x20, x0
	bl	_objc_retain
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.346@PAGE
Lloh164:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.346@PAGEOFF]
Ltmp150:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp151:
; %bb.118:
	mov	x26, x0
	cbz	x0, LBB6_153
; %bb.119:
Ltmp153:
	str	x20, [sp, #80]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp154:
; %bb.120:
	mov	x23, x0
	bl	_objc_retain
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.351@PAGE
Lloh166:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.351@PAGEOFF]
	adrp	x20, _gBounds.0@PAGE
	ldr	d0, [x20, _gBounds.0@PAGEOFF]
	adrp	x21, _gBounds.1@PAGE
	ldr	d1, [x21, _gBounds.1@PAGEOFF]
Lloh167:
	adrp	x8, _gBounds.2@PAGE
Lloh168:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh169:
	adrp	x8, _gBounds.3@PAGE
Lloh170:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp156:
	stp	x23, x26, [sp, #56]             ; 16-byte Folded Spill
	mov	x0, x23
	mov	x2, x26
	bl	_objc_msgSend
Ltmp157:
; %bb.121:
	mov	x24, x0
	cmp	x0, #0
	cset	w23, ne
	cbz	x0, LBB6_154
; %bb.122:
	str	w23, [sp, #48]                  ; 4-byte Folded Spill
	ldr	d0, [x20, _gBounds.0@PAGEOFF]
	ldr	d1, [x21, _gBounds.1@PAGEOFF]
Lloh171:
	adrp	x8, _gBounds.2@PAGE
Lloh172:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh173:
	adrp	x8, _gBounds.3@PAGE
Lloh174:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
Ltmp158:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp159:
; %bb.123:
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh178:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
Ltmp160:
	mov	x0, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp161:
; %bb.124:
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh180:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
Ltmp162:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp163:
; %bb.125:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGEOFF]
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.239@PAGE
Lloh182:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.239@PAGEOFF]
Ltmp164:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp165:
; %bb.126:
	mov	x25, x0
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.241@PAGE
Lloh184:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.241@PAGEOFF]
Ltmp166:
	mov	x0, x24
	mov	x1, x28
	mov	x2, x25
	bl	_objc_msgSend
Ltmp167:
; %bb.127:
	mov	x0, x25
	bl	_objc_release
Lloh185:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh186:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
Ltmp168:
	mov	x0, x24
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp169:
; %bb.128:
Lloh187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh188:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
Ltmp170:
	mov	x0, x24
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp171:
; %bb.129:
	mov	x26, x0
	cbz	x0, LBB6_142
; %bb.130:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.237@PAGEOFF]
Ltmp172:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp173:
; %bb.131:
Ltmp174:
	mov	x20, x0
	mov	x0, x26
	mov	x1, x28
	mov	x2, x20
	bl	_objc_msgSend
Ltmp175:
; %bb.132:
	mov	x0, x20
	bl	_objc_release
Ltmp176:
	mov	x0, x26
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp177:
; %bb.133:
Lloh189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh190:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
Ltmp178:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp179:
; %bb.134:
Ltmp180:
	mov	x0, x26
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp181:
; %bb.135:
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.362@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.362@PAGEOFF]
Ltmp182:
	mov	x0, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp183:
; %bb.136:
	mov	x20, x0
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp184:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp185:
; %bb.137:
	mov	x0, x20
	bl	_objc_release
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh196:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
Ltmp186:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp187:
; %bb.138:
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp188:
	mov	x0, x26
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp189:
; %bb.139:
Lloh199:
	adrp	x8, _UIEdgeInsetsZero@GOTPAGE
Lloh200:
	ldr	x8, [x8, _UIEdgeInsetsZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Ltmp190:
	mov	x0, x26
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp191:
; %bb.140:
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
Lloh204:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
Ltmp192:
	mov	x0, x26
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp193:
; %bb.141:
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
Ltmp194:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp195:
LBB6_142:
	mov	x0, x26
	bl	_objc_release
LBB6_143:
Lloh207:
	adrp	x8, _gRoot@PAGE
Lloh208:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp200:
	mov	x2, x24
	adrp	x20, _gWebView@PAGE
	bl	_objc_msgSend
Ltmp201:
; %bb.144:
	mov	x0, x24
	bl	_objc_retain
	ldr	x0, [x20, _gWebView@PAGEOFF]
	str	x24, [x20, _gWebView@PAGEOFF]
	bl	_objc_release
Ltmp203:
	mov	x0, x24
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp204:
; %bb.145:
	mov	x23, x0
	cbz	x0, LBB6_155
; %bb.146:
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.287@PAGE
Lloh212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.287@PAGEOFF]
Ltmp205:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp206:
	b	LBB6_156
LBB6_147:
Ltmp122:
Lloh213:
	adrp	x0, l__unnamed_cfstring_.11@PAGE
Lloh214:
	add	x0, x0, l__unnamed_cfstring_.11@PAGEOFF
	bl	_sc_error
Ltmp123:
LBB6_148:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB6_149:
	ldr	x10, [sp, #72]                  ; 8-byte Folded Reload
	cbz	x10, LBB6_151
; %bb.150:
Lloh215:
	adrp	x8, _gLastError@PAGE
Lloh216:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh217:
	adrp	x9, l__unnamed_cfstring_.11@PAGE
Lloh218:
	add	x9, x9, l__unnamed_cfstring_.11@PAGEOFF
	cmp	x8, #0
	csel	x20, x9, x8, eq
	mov	x19, x10
	mov	x0, x20
	bl	_objc_retainAutorelease
	mov	w0, #0                          ; =0x0
	str	x20, [x19]
	b	LBB6_152
LBB6_151:
	mov	w0, #0                          ; =0x0
LBB6_152:
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #144]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
LBB6_153:
	mov	w23, #0                         ; =0x0
Lloh219:
	adrp	x25, l__unnamed_cfstring_.349@PAGE
Lloh220:
	add	x25, x25, l__unnamed_cfstring_.349@PAGEOFF
	b	LBB6_183
LBB6_154:
Lloh221:
	adrp	x25, l__unnamed_cfstring_.354@PAGE
Lloh222:
	add	x25, x25, l__unnamed_cfstring_.354@PAGEOFF
	b	LBB6_182
LBB6_155:
	mov	x0, #0                          ; =0x0
LBB6_156:
	adrp	x21, _gWebViewRemote@PAGE
	str	x0, [x21, _gWebViewRemote@PAGEOFF]
Ltmp207:
	bl	_CACurrentMediaTime
Ltmp208:
; %bb.157:
Lloh223:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh224:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh225:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh226:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh227:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh228:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh229:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh230:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh231:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh232:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh233:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh234:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh235:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh236:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh237:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	adrp	x20, _gCustomHTML@PAGE
	ldr	x0, [x20, _gCustomHTML@PAGEOFF]
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh239:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp210:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp211:
; %bb.158:
	cbz	x0, LBB6_160
; %bb.159:
	ldr	x28, [x20, _gCustomHTML@PAGEOFF]
	mov	x0, x28
	bl	_objc_retain
	b	LBB6_162
LBB6_160:
Ltmp212:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp213:
; %bb.161:
	mov	x28, x0
LBB6_162:
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh241:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp214:
	mov	x0, x24
	mov	x2, x28
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp215:
; %bb.163:
Lloh242:
	adrp	x8, _gWin@PAGE
Lloh243:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB6_179
; %bb.164:
Lloh244:
	adrp	x8, _gRoot@PAGE
Lloh245:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB6_179
; %bb.165:
Ltmp216:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp217:
LBB6_166:
Lloh246:
	adrp	x8, _gRoot@PAGE
Lloh247:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp219:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp220:
LBB6_167:
Lloh248:
	adrp	x8, _gWebView@PAGE
Lloh249:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB6_178
; %bb.168:
Ltmp222:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp223:
LBB6_169:
Lloh250:
	adrp	x8, _gWebView@PAGE
Lloh251:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Ltmp225:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp226:
; %bb.170:
	mov	x20, x0
	cbz	x0, LBB6_176
; %bb.171:
Lloh252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh253:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
Ltmp227:
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp228:
; %bb.172:
Ltmp229:
	mov	x0, x20
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp230:
; %bb.173:
Lloh254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.362@PAGE
Lloh255:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.362@PAGEOFF]
Ltmp231:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp232:
; %bb.174:
	mov	x25, x0
Lloh256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh257:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp233:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp234:
; %bb.175:
	mov	x0, x25
	bl	_objc_release
LBB6_176:
	mov	x0, x20
	bl	_objc_release
LBB6_177:
	adrp	x20, _gCustomHTML@PAGE
LBB6_178:
Lloh258:
	adrp	x8, _gRoot@PAGE
Lloh259:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp236:
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp237:
LBB6_179:
	mov	x9, x20
	ldr	x20, [x21, _gWebViewRemote@PAGEOFF]
Lloh260:
	adrp	x8, _gBounds.2@PAGE
Lloh261:
	ldr	d8, [x8, _gBounds.2@PAGEOFF]
Lloh262:
	adrp	x8, _gBounds.3@PAGE
Lloh263:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x9, _gCustomHTML@PAGEOFF]
Ltmp238:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp239:
; %bb.180:
Lloh264:
	adrp	x8, l_.str.381@PAGE
Lloh265:
	add	x8, x8, l_.str.381@PAGEOFF
Lloh266:
	adrp	x9, l_.str.382@PAGE
Lloh267:
	add	x9, x9, l_.str.382@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp240:
	str	x8, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x20, [sp]
Lloh268:
	adrp	x0, l__unnamed_cfstring_.380@PAGE
Lloh269:
	add	x0, x0, l__unnamed_cfstring_.380@PAGEOFF
	bl	_rl_log
Ltmp241:
; %bb.181:
	mov	x0, x28
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x25, #0                         ; =0x0
	ldr	w23, [sp, #48]                  ; 4-byte Folded Reload
LBB6_182:
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x20, [sp, #80]                  ; 8-byte Folded Reload
	ldr	x26, [sp, #64]                  ; 8-byte Folded Reload
LBB6_183:
	mov	x0, x26
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	tbnz	w23, #0, LBB6_95
	b	LBB6_99
LBB6_184:
Ltmp18:
	mov	x20, x1
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
	b	LBB6_219
LBB6_185:
Ltmp224:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_203
; %bb.186:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_169
LBB6_187:
Ltmp221:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_203
; %bb.188:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	adrp	x20, _gCustomHTML@PAGE
	b	LBB6_167
LBB6_189:
Ltmp218:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_203
; %bb.190:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	adrp	x20, _gCustomHTML@PAGE
	b	LBB6_166
LBB6_191:
Ltmp235:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_203
; %bb.192:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_177
LBB6_193:
Ltmp155:
	b	LBB6_210
LBB6_194:
Ltmp152:
	b	LBB6_210
LBB6_195:
Ltmp149:
	b	LBB6_210
LBB6_196:
Ltmp209:
	b	LBB6_210
LBB6_197:
Ltmp242:
	b	LBB6_210
LBB6_198:
Ltmp135:
	b	LBB6_210
LBB6_199:
Ltmp132:
	b	LBB6_210
LBB6_200:
Ltmp196:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_203
; %bb.201:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp197:
	str	x20, [sp]
Lloh270:
	adrp	x0, l__unnamed_cfstring_.377@PAGE
Lloh271:
	add	x0, x0, l__unnamed_cfstring_.377@PAGEOFF
	bl	_rl_log
Ltmp198:
; %bb.202:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB6_143
LBB6_203:
	mov	x20, x1
	b	LBB6_211
LBB6_204:
Ltmp199:
	mov	x20, x1
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
	b	LBB6_211
LBB6_205:
Ltmp202:
	b	LBB6_210
LBB6_206:
Ltmp248:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_225
; %bb.207:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_102
LBB6_208:
Ltmp86:
	b	LBB6_218
LBB6_209:
Ltmp146:
LBB6_210:
	mov	x20, x1
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
LBB6_211:
	cmp	w20, #1
	b.ne	LBB6_225
; %bb.212:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh272:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh273:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh275:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp243:
	str	x20, [sp]
Lloh276:
	adrp	x2, l__unnamed_cfstring_.385@PAGE
Lloh277:
	add	x2, x2, l__unnamed_cfstring_.385@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.213:
	mov	x25, x0
	bl	_objc_autorelease
	adrp	x8, _gWebView@PAGE
	ldr	x0, [x8, _gWebView@PAGEOFF]
	str	xzr, [x8, _gWebView@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB6_98
LBB6_214:
Ltmp245:
	b	LBB6_224
LBB6_215:
Ltmp31:
	b	LBB6_218
LBB6_216:
Ltmp124:
	b	LBB6_218
LBB6_217:
Ltmp121:
LBB6_218:
	mov	x20, x1
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
LBB6_219:
	cmp	w20, #1
	b.ne	LBB6_225
; %bb.220:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh278:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh279:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh281:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp125:
	str	x20, [sp]
Lloh282:
	adrp	x2, l__unnamed_cfstring_.258@PAGE
Lloh283:
	add	x2, x2, l__unnamed_cfstring_.258@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp126:
; %bb.221:
Ltmp127:
	mov	x21, x0
	bl	_sc_error
Ltmp128:
; %bb.222:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB6_149
LBB6_223:
Ltmp129:
LBB6_224:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
LBB6_225:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh8, Lloh9
	.loh AdrpLdrGot	Lloh6, Lloh7
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdrp	Lloh12, Lloh14
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdrp	Lloh16, Lloh17
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdrp	Lloh26, Lloh28
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpAdd	Lloh30, Lloh31
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdrp	Lloh34, Lloh36
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpAdrp	Lloh38, Lloh40
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdrGotLdr	Lloh46, Lloh47, Lloh48
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpAdd	Lloh59, Lloh60
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpAdd	Lloh63, Lloh64
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpAdd	Lloh69, Lloh70
	.loh AdrpAdd	Lloh71, Lloh72
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdrp	Lloh87, Lloh88
	.loh AdrpAdrp	Lloh86, Lloh87
	.loh AdrpAdrp	Lloh85, Lloh86
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh93, Lloh94
	.loh AdrpAdd	Lloh95, Lloh96
	.loh AdrpAdd	Lloh97, Lloh98
	.loh AdrpAdd	Lloh99, Lloh100
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh105, Lloh106
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpAdrp	Lloh126, Lloh127
	.loh AdrpAdrp	Lloh125, Lloh126
	.loh AdrpAdrp	Lloh124, Lloh125
	.loh AdrpAdrp	Lloh123, Lloh124
	.loh AdrpAdrp	Lloh121, Lloh122
	.loh AdrpAdrp	Lloh120, Lloh121
	.loh AdrpAdrp	Lloh119, Lloh120
	.loh AdrpAdrp	Lloh118, Lloh119
	.loh AdrpAdrp	Lloh117, Lloh118
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpLdrGotLdr	Lloh130, Lloh131, Lloh132
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpAdd	Lloh135, Lloh136
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh145, Lloh146
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdrp	Lloh167, Lloh169
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpAdrp	Lloh165, Lloh167
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpAdrp	Lloh173, Lloh175
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdrp	Lloh171, Lloh173
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdrGot	Lloh199, Lloh200
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpAdrp	Lloh207, Lloh209
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpAdd	Lloh221, Lloh222
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpAdrp	Lloh237, Lloh238
	.loh AdrpAdrp	Lloh236, Lloh237
	.loh AdrpAdrp	Lloh235, Lloh236
	.loh AdrpAdrp	Lloh234, Lloh235
	.loh AdrpAdrp	Lloh233, Lloh234
	.loh AdrpAdrp	Lloh231, Lloh232
	.loh AdrpAdrp	Lloh230, Lloh231
	.loh AdrpAdrp	Lloh229, Lloh230
	.loh AdrpAdrp	Lloh228, Lloh229
	.loh AdrpAdrp	Lloh227, Lloh228
	.loh AdrpAdrp	Lloh226, Lloh227
	.loh AdrpAdrp	Lloh224, Lloh225
	.loh AdrpAdrp	Lloh223, Lloh224
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpAdrp	Lloh260, Lloh262
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdd	Lloh268, Lloh269
	.loh AdrpAdd	Lloh266, Lloh267
	.loh AdrpAdd	Lloh264, Lloh265
	.loh AdrpAdd	Lloh270, Lloh271
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpAdrp	Lloh272, Lloh274
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpAdd	Lloh282, Lloh283
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpAdrp	Lloh278, Lloh280
	.loh AdrpLdr	Lloh278, Lloh279
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 1 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp124-Lfunc_begin0           ;     jumps to Ltmp124
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp5-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp6-Ltmp5                    ;   Call between Ltmp5 and Ltmp6
	.uleb128 Ltmp15-Lfunc_begin0            ;     jumps to Ltmp15
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp14-Ltmp7                   ;   Call between Ltmp7 and Ltmp14
	.uleb128 Ltmp15-Lfunc_begin0            ;     jumps to Ltmp15
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp14-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp16-Ltmp14                  ;   Call between Ltmp14 and Ltmp16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp16-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp17-Ltmp16                  ;   Call between Ltmp16 and Ltmp17
	.uleb128 Ltmp18-Lfunc_begin0            ;     jumps to Ltmp18
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp17-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp19-Ltmp17                  ;   Call between Ltmp17 and Ltmp19
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp19-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp30-Ltmp19                  ;   Call between Ltmp19 and Ltmp30
	.uleb128 Ltmp31-Lfunc_begin0            ;     jumps to Ltmp31
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp30-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp32-Ltmp30                  ;   Call between Ltmp30 and Ltmp32
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp32-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp35-Ltmp32                  ;   Call between Ltmp32 and Ltmp35
	.uleb128 Ltmp124-Lfunc_begin0           ;     jumps to Ltmp124
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp35-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp36-Ltmp35                  ;   Call between Ltmp35 and Ltmp36
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp65-Ltmp36                  ;   Call between Ltmp36 and Ltmp65
	.uleb128 Ltmp124-Lfunc_begin0           ;     jumps to Ltmp124
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp65-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp66-Ltmp65                  ;   Call between Ltmp65 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp75-Ltmp66                  ;   Call between Ltmp66 and Ltmp75
	.uleb128 Ltmp121-Lfunc_begin0           ;     jumps to Ltmp121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp75-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp76-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp83-Ltmp76                  ;   Call between Ltmp76 and Ltmp83
	.uleb128 Ltmp121-Lfunc_begin0           ;     jumps to Ltmp121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp83-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp84-Ltmp83                  ;   Call between Ltmp83 and Ltmp84
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp84-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp85-Ltmp84                  ;   Call between Ltmp84 and Ltmp85
	.uleb128 Ltmp86-Lfunc_begin0            ;     jumps to Ltmp86
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp87-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Ltmp88-Ltmp87                  ;   Call between Ltmp87 and Ltmp88
	.uleb128 Ltmp121-Lfunc_begin0           ;     jumps to Ltmp121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp88-Lfunc_begin0            ; >> Call Site 21 <<
	.uleb128 Ltmp89-Ltmp88                  ;   Call between Ltmp88 and Ltmp89
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp89-Lfunc_begin0            ; >> Call Site 22 <<
	.uleb128 Ltmp98-Ltmp89                  ;   Call between Ltmp89 and Ltmp98
	.uleb128 Ltmp121-Lfunc_begin0           ;     jumps to Ltmp121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp98-Lfunc_begin0            ; >> Call Site 23 <<
	.uleb128 Ltmp99-Ltmp98                  ;   Call between Ltmp98 and Ltmp99
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp99-Lfunc_begin0            ; >> Call Site 24 <<
	.uleb128 Ltmp116-Ltmp99                 ;   Call between Ltmp99 and Ltmp116
	.uleb128 Ltmp121-Lfunc_begin0           ;     jumps to Ltmp121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp116-Lfunc_begin0           ; >> Call Site 25 <<
	.uleb128 Ltmp117-Ltmp116                ;   Call between Ltmp116 and Ltmp117
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin0           ; >> Call Site 26 <<
	.uleb128 Ltmp118-Ltmp117                ;   Call between Ltmp117 and Ltmp118
	.uleb128 Ltmp121-Lfunc_begin0           ;     jumps to Ltmp121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp118-Lfunc_begin0           ; >> Call Site 27 <<
	.uleb128 Ltmp246-Ltmp118                ;   Call between Ltmp118 and Ltmp246
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp246-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp247-Ltmp246                ;   Call between Ltmp246 and Ltmp247
	.uleb128 Ltmp248-Lfunc_begin0           ;     jumps to Ltmp248
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp247-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp119-Ltmp247                ;   Call between Ltmp247 and Ltmp119
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp119-Lfunc_begin0           ; >> Call Site 30 <<
	.uleb128 Ltmp120-Ltmp119                ;   Call between Ltmp119 and Ltmp120
	.uleb128 Ltmp121-Lfunc_begin0           ;     jumps to Ltmp121
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp120-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp130-Ltmp120                ;   Call between Ltmp120 and Ltmp130
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp130-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp131-Ltmp130                ;   Call between Ltmp130 and Ltmp131
	.uleb128 Ltmp132-Lfunc_begin0           ;     jumps to Ltmp132
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp134-Ltmp133                ;   Call between Ltmp133 and Ltmp134
	.uleb128 Ltmp135-Lfunc_begin0           ;     jumps to Ltmp135
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp136-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp145-Ltmp136                ;   Call between Ltmp136 and Ltmp145
	.uleb128 Ltmp146-Lfunc_begin0           ;     jumps to Ltmp146
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp147-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin0           ;     jumps to Ltmp149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp148-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp150-Ltmp148                ;   Call between Ltmp148 and Ltmp150
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp150-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin0           ;     jumps to Ltmp152
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp153-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp154-Ltmp153                ;   Call between Ltmp153 and Ltmp154
	.uleb128 Ltmp155-Lfunc_begin0           ;     jumps to Ltmp155
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp154-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp156-Ltmp154                ;   Call between Ltmp154 and Ltmp156
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp156-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp167-Ltmp156                ;   Call between Ltmp156 and Ltmp167
	.uleb128 Ltmp202-Lfunc_begin0           ;     jumps to Ltmp202
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp167-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp168-Ltmp167                ;   Call between Ltmp167 and Ltmp168
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp168-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp169-Ltmp168                ;   Call between Ltmp168 and Ltmp169
	.uleb128 Ltmp202-Lfunc_begin0           ;     jumps to Ltmp202
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp170-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp175-Ltmp170                ;   Call between Ltmp170 and Ltmp175
	.uleb128 Ltmp196-Lfunc_begin0           ;     jumps to Ltmp196
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp175-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp176-Ltmp175                ;   Call between Ltmp175 and Ltmp176
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp176-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp185-Ltmp176                ;   Call between Ltmp176 and Ltmp185
	.uleb128 Ltmp196-Lfunc_begin0           ;     jumps to Ltmp196
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp185-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp186-Ltmp185                ;   Call between Ltmp185 and Ltmp186
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp186-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp195-Ltmp186                ;   Call between Ltmp186 and Ltmp195
	.uleb128 Ltmp196-Lfunc_begin0           ;     jumps to Ltmp196
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp195-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp200-Ltmp195                ;   Call between Ltmp195 and Ltmp200
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp200-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp201-Ltmp200                ;   Call between Ltmp200 and Ltmp201
	.uleb128 Ltmp202-Lfunc_begin0           ;     jumps to Ltmp202
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp201-Lfunc_begin0           ; >> Call Site 50 <<
	.uleb128 Ltmp203-Ltmp201                ;   Call between Ltmp201 and Ltmp203
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp203-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp206-Ltmp203                ;   Call between Ltmp203 and Ltmp206
	.uleb128 Ltmp209-Lfunc_begin0           ;     jumps to Ltmp209
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp122-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp123-Ltmp122                ;   Call between Ltmp122 and Ltmp123
	.uleb128 Ltmp124-Lfunc_begin0           ;     jumps to Ltmp124
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp123-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp207-Ltmp123                ;   Call between Ltmp123 and Ltmp207
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp207-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp208-Ltmp207                ;   Call between Ltmp207 and Ltmp208
	.uleb128 Ltmp209-Lfunc_begin0           ;     jumps to Ltmp209
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp208-Lfunc_begin0           ; >> Call Site 55 <<
	.uleb128 Ltmp210-Ltmp208                ;   Call between Ltmp208 and Ltmp210
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin0           ; >> Call Site 56 <<
	.uleb128 Ltmp211-Ltmp210                ;   Call between Ltmp210 and Ltmp211
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp211-Lfunc_begin0           ; >> Call Site 57 <<
	.uleb128 Ltmp212-Ltmp211                ;   Call between Ltmp211 and Ltmp212
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp212-Lfunc_begin0           ; >> Call Site 58 <<
	.uleb128 Ltmp215-Ltmp212                ;   Call between Ltmp212 and Ltmp215
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp216-Lfunc_begin0           ; >> Call Site 59 <<
	.uleb128 Ltmp217-Ltmp216                ;   Call between Ltmp216 and Ltmp217
	.uleb128 Ltmp218-Lfunc_begin0           ;     jumps to Ltmp218
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp219-Lfunc_begin0           ; >> Call Site 60 <<
	.uleb128 Ltmp220-Ltmp219                ;   Call between Ltmp219 and Ltmp220
	.uleb128 Ltmp221-Lfunc_begin0           ;     jumps to Ltmp221
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp222-Lfunc_begin0           ; >> Call Site 61 <<
	.uleb128 Ltmp223-Ltmp222                ;   Call between Ltmp222 and Ltmp223
	.uleb128 Ltmp224-Lfunc_begin0           ;     jumps to Ltmp224
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp225-Lfunc_begin0           ; >> Call Site 62 <<
	.uleb128 Ltmp234-Ltmp225                ;   Call between Ltmp225 and Ltmp234
	.uleb128 Ltmp235-Lfunc_begin0           ;     jumps to Ltmp235
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp234-Lfunc_begin0           ; >> Call Site 63 <<
	.uleb128 Ltmp236-Ltmp234                ;   Call between Ltmp234 and Ltmp236
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp236-Lfunc_begin0           ; >> Call Site 64 <<
	.uleb128 Ltmp241-Ltmp236                ;   Call between Ltmp236 and Ltmp241
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp241-Lfunc_begin0           ; >> Call Site 65 <<
	.uleb128 Ltmp197-Ltmp241                ;   Call between Ltmp241 and Ltmp197
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp197-Lfunc_begin0           ; >> Call Site 66 <<
	.uleb128 Ltmp198-Ltmp197                ;   Call between Ltmp197 and Ltmp198
	.uleb128 Ltmp199-Lfunc_begin0           ;     jumps to Ltmp199
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp198-Lfunc_begin0           ; >> Call Site 67 <<
	.uleb128 Ltmp243-Ltmp198                ;   Call between Ltmp198 and Ltmp243
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp243-Lfunc_begin0           ; >> Call Site 68 <<
	.uleb128 Ltmp244-Ltmp243                ;   Call between Ltmp243 and Ltmp244
	.uleb128 Ltmp245-Lfunc_begin0           ;     jumps to Ltmp245
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp244-Lfunc_begin0           ; >> Call Site 69 <<
	.uleb128 Ltmp125-Ltmp244                ;   Call between Ltmp244 and Ltmp125
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp125-Lfunc_begin0           ; >> Call Site 70 <<
	.uleb128 Ltmp128-Ltmp125                ;   Call between Ltmp125 and Ltmp128
	.uleb128 Ltmp129-Lfunc_begin0           ;     jumps to Ltmp129
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin0           ; >> Call Site 71 <<
	.uleb128 Lfunc_end0-Ltmp128             ;   Call between Ltmp128 and Lfunc_end0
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
Ltmp741:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp741
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_hide             ; -- Begin function script_canvas_hide
	.p2align	2
_script_canvas_hide:                    ; @script_canvas_hide
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh284:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh285:
	adrp	x8, _gWin@PAGE
Lloh286:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB7_2
; %bb.1:
Lloh287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh288:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp249:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp250:
LBB7_2:
Lloh289:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh290:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh291:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh292:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh293:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh294:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh295:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh296:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh297:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh298:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh299:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB7_3:
Ltmp251:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_2
	.loh AdrpLdr	Lloh285, Lloh286
	.loh AdrpAdrp	Lloh284, Lloh285
	.loh AdrpLdr	Lloh287, Lloh288
	.loh AdrpAdrp	Lloh298, Lloh299
	.loh AdrpAdrp	Lloh297, Lloh298
	.loh AdrpAdrp	Lloh296, Lloh297
	.loh AdrpAdrp	Lloh295, Lloh296
	.loh AdrpAdrp	Lloh293, Lloh294
	.loh AdrpAdrp	Lloh292, Lloh293
	.loh AdrpAdrp	Lloh291, Lloh292
	.loh AdrpAdrp	Lloh290, Lloh291
	.loh AdrpAdrp	Lloh289, Lloh290
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp249-Lfunc_begin1           ; >> Call Site 1 <<
	.uleb128 Ltmp250-Ltmp249                ;   Call between Ltmp249 and Ltmp250
	.uleb128 Ltmp251-Lfunc_begin1           ;     jumps to Ltmp251
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp250-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Lfunc_end1-Ltmp250             ;   Call between Ltmp250 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp742:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp742
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_reset            ; -- Begin function script_canvas_reset
	.p2align	2
_script_canvas_reset:                   ; @script_canvas_reset
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
	bl	_script_canvas_hide
	adrp	x19, _gWebView@PAGE
	ldr	x0, [x19, _gWebView@PAGEOFF]
	cbz	x0, LBB8_2
; %bb.1:
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.387@PAGE
Lloh301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.387@PAGEOFF]
Ltmp252:
	bl	_objc_msgSend
Ltmp253:
LBB8_2:
	ldr	x0, [x19, _gWebView@PAGEOFF]
	str	xzr, [x19, _gWebView@PAGEOFF]
	bl	_objc_release
Lloh302:
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
Lloh303:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh304:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh305:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh306:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
	adrp	x19, _gSendEwmaMs@PAGE
	str	xzr, [x19, _gSendEwmaMs@PAGEOFF]
	adrp	x20, _gLastSendMs@PAGE
	str	xzr, [x20, _gLastSendMs@PAGEOFF]
	adrp	x21, _gLastSendAt@PAGE
	str	xzr, [x21, _gLastSendAt@PAGEOFF]
	adrp	x22, _gLastDropAt@PAGE
	str	xzr, [x22, _gLastDropAt@PAGEOFF]
	adrp	x23, _gBackpressured@PAGE
	strb	wzr, [x23, _gBackpressured@PAGEOFF]
	adrp	x24, _gLastDropReason@PAGE
	ldr	x0, [x24, _gLastDropReason@PAGEOFF]
	str	xzr, [x24, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gCustomHTML@PAGE
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
	str	xzr, [x8, _gCustomHTML@PAGEOFF]
	bl	_objc_release
	str	xzr, [x19, _gSendEwmaMs@PAGEOFF]
	str	xzr, [x20, _gLastSendMs@PAGEOFF]
	str	xzr, [x21, _gLastSendAt@PAGEOFF]
	str	xzr, [x22, _gLastDropAt@PAGEOFF]
	strb	wzr, [x23, _gBackpressured@PAGEOFF]
	ldr	x0, [x24, _gLastDropReason@PAGEOFF]
	str	xzr, [x24, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh307:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh308:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh309:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh310:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh311:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh312:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh313:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh314:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh315:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh316:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	xzr, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gOwner@PAGE
	ldr	x0, [x8, _gOwner@PAGEOFF]
	str	xzr, [x8, _gOwner@PAGEOFF]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp743
	brk	#0xc471
Ltmp743:
	b	_objc_release
LBB8_3:
Ltmp254:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_2
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdrp	Lloh315, Lloh316
	.loh AdrpAdrp	Lloh314, Lloh315
	.loh AdrpAdrp	Lloh313, Lloh314
	.loh AdrpAdrp	Lloh312, Lloh313
	.loh AdrpAdrp	Lloh311, Lloh312
	.loh AdrpAdrp	Lloh310, Lloh311
	.loh AdrpAdrp	Lloh309, Lloh310
	.loh AdrpAdrp	Lloh308, Lloh309
	.loh AdrpAdrp	Lloh307, Lloh308
	.loh AdrpAdrp	Lloh305, Lloh306
	.loh AdrpAdrp	Lloh303, Lloh304
	.loh AdrpAdrp	Lloh302, Lloh303
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp252-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp252
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp252-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp253-Ltmp252                ;   Call between Ltmp252 and Ltmp253
	.uleb128 Ltmp254-Lfunc_begin2           ;     jumps to Ltmp254
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp253-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp253             ;   Call between Ltmp253 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp744:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp744
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_shown            ; -- Begin function script_canvas_shown
	.p2align	2
_script_canvas_shown:                   ; @script_canvas_shown
	.cfi_startproc
; %bb.0:
	adrp	x8, _gShown@PAGE
	ldrb	w0, [x8, _gShown@PAGEOFF]
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function script_canvas_draw_json
lCPI10_0:
	.quad	0x408f400000000000              ; double 1000
lCPI10_1:
	.quad	0x40ed4c0000000000              ; double 6.0E+4
lCPI10_2:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
lCPI10_3:
	.quad	0x3fe999999999999a              ; double 0.80000000000000004
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_draw_json
	.p2align	2
_script_canvas_draw_json:               ; @script_canvas_draw_json
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
	cbz	x20, LBB10_3
; %bb.1:
	str	xzr, [x20]
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh317:
	adrp	x9, _gWebView@PAGE
Lloh318:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB10_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh319:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh320:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
	b	LBB10_12
LBB10_3:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh321:
	adrp	x9, _gWebView@PAGE
Lloh322:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.eq	LBB10_30
LBB10_4:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB10_10
; %bb.5:
Lloh323:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh324:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB10_10
; %bb.6:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #16, lsl #12                ; =65536
	b.ls	LBB10_13
; %bb.7:
Lloh325:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh326:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh327:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh328:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.8:
	ldr	x22, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh329:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh330:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh331:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh332:
	add	x2, x2, l__unnamed_cfstring_.30@PAGEOFF
	mov	x0, x22
LBB10_9:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w21, #0                         ; =0x0
	str	x0, [x20]
	b	LBB10_31
LBB10_10:
	cbz	x20, LBB10_30
; %bb.11:
	mov	w21, #0                         ; =0x0
Lloh333:
	adrp	x8, l__unnamed_cfstring_.24@PAGE
Lloh334:
	add	x8, x8, l__unnamed_cfstring_.24@PAGEOFF
LBB10_12:
	str	x8, [x20]
	b	LBB10_31
LBB10_13:
	bl	_CACurrentMediaTime
	adrp	x26, _gPushes@PAGE
	ldr	x8, [x26, _gPushes@PAGEOFF]
	adrp	x25, _gSendEwmaMs@PAGE
	adrp	x27, _gLastSendAt@PAGE
	cmp	x8, #6
	b.lo	LBB10_18
; %bb.14:
	ldr	d1, [x25, _gSendEwmaMs@PAGEOFF]
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	fmov	d2, x8
	fcmp	d1, d2
	b.le	LBB10_18
; %bb.15:
	ldr	d2, [x27, _gLastSendAt@PAGEOFF]
	fcmp	d2, #0.0
	b.le	LBB10_21
; %bb.16:
	fsub	d2, d0, d2
	fmov	d3, #0.75000000
	fcmp	d2, d3
	b.lt	LBB10_21
; %bb.17:
	adrp	x8, _gProbeSends@PAGE
	ldr	x9, [x8, _gProbeSends@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gProbeSends@PAGEOFF]
LBB10_18:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh335:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh336:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp255:
	str	x19, [sp]
Lloh337:
	adrp	x2, l__unnamed_cfstring_.41@PAGE
Lloh338:
	add	x2, x2, l__unnamed_cfstring_.41@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp256:
; %bb.19:
	mov	x23, x0
Lloh339:
	adrp	x8, _gWebView@PAGE
Lloh340:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh341:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh342:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp257:
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp258:
; %bb.20:
	mov	x0, x23
	bl	_objc_release
	bl	_CACurrentMediaTime
	fsub	d0, d0, d8
Lloh343:
	adrp	x8, lCPI10_0@PAGE
Lloh344:
	ldr	d1, [x8, lCPI10_0@PAGEOFF]
	fmul	d0, d0, d1
Lloh345:
	adrp	x8, lCPI10_1@PAGE
Lloh346:
	ldr	d1, [x8, lCPI10_1@PAGEOFF]
	fcmp	d0, d1
	movi.2d	v1, #0000000000000000
	fccmp	d0, d1, #8, le
	fcsel	d8, d1, d0, lt
Lloh347:
	adrp	x8, _gLastSendMs@PAGE
	str	d8, [x8, _gLastSendMs@PAGEOFF]
	bl	_CACurrentMediaTime
	str	d0, [x27, _gLastSendAt@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh348:
	adrp	x8, lCPI10_2@PAGE
Lloh349:
	ldr	d1, [x8, lCPI10_2@PAGEOFF]
	fmul	d1, d8, d1
Lloh350:
	adrp	x8, lCPI10_3@PAGE
Lloh351:
	ldr	d2, [x8, lCPI10_3@PAGEOFF]
	fmadd	d1, d0, d2, d1
	fcmp	d0, #0.0
	fcsel	d0, d1, d8, gt
	str	d0, [x25, _gSendEwmaMs@PAGEOFF]
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	fmov	d1, x8
	fcmp	d0, d1
	cset	w8, gt
	adrp	x9, _gBackpressured@PAGE
	strb	w8, [x9, _gBackpressured@PAGEOFF]
	ldr	x8, [x26, _gPushes@PAGEOFF]
	add	x8, x8, #1
	str	x8, [x26, _gPushes@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	adrp	x8, _gLastBytes@PAGE
	str	x0, [x8, _gLastBytes@PAGEOFF]
	mov	w21, #1                         ; =0x1
	b	LBB10_31
LBB10_21:
Lloh352:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh353:
	adrp	x8, _gBackpressureDrops@PAGE
	ldr	x9, [x8, _gBackpressureDrops@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gBackpressureDrops@PAGEOFF]
Lloh354:
	adrp	x8, _gBackpressured@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gBackpressured@PAGEOFF]
	adrp	x9, _gLastDropAt@PAGE
	str	d0, [x9, _gLastDropAt@PAGEOFF]
	fmov	d0, #0.50000000
	fmul	d0, d1, d0
	str	d0, [x25, _gSendEwmaMs@PAGEOFF]
	mov	x9, #4635329916471083008        ; =0x4054000000000000
	fmov	d1, x9
	fcmp	d0, d1
	b.hi	LBB10_23
; %bb.22:
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
LBB10_23:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh355:
	adrp	x9, l__unnamed_cfstring_.35@PAGE
Lloh356:
	add	x9, x9, l__unnamed_cfstring_.35@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh358:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh359:
	adrp	x2, l__unnamed_cfstring_.38@PAGE
Lloh360:
	add	x2, x2, l__unnamed_cfstring_.38@PAGEOFF
	b	LBB10_9
LBB10_25:
Ltmp259:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB10_33
; %bb.26:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
	cbz	x20, LBB10_29
; %bb.27:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp260:
	str	x21, [sp]
Lloh361:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh362:
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp261:
; %bb.28:
	bl	_objc_autorelease
	str	x0, [x20]
LBB10_29:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
LBB10_30:
	mov	w21, #0                         ; =0x0
LBB10_31:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB10_32:
Ltmp262:
	mov	x21, x0
	bl	_objc_end_catch
LBB10_33:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh317, Lloh318
	.loh AdrpAdd	Lloh319, Lloh320
	.loh AdrpLdr	Lloh321, Lloh322
	.loh AdrpLdr	Lloh323, Lloh324
	.loh AdrpAdd	Lloh327, Lloh328
	.loh AdrpAdrp	Lloh325, Lloh326
	.loh AdrpAdd	Lloh331, Lloh332
	.loh AdrpLdr	Lloh329, Lloh330
	.loh AdrpAdd	Lloh333, Lloh334
	.loh AdrpAdd	Lloh337, Lloh338
	.loh AdrpLdr	Lloh335, Lloh336
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpAdrp	Lloh339, Lloh341
	.loh AdrpLdr	Lloh339, Lloh340
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdrp	Lloh348, Lloh350
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpAdrp	Lloh345, Lloh347
	.loh AdrpLdr	Lloh345, Lloh346
	.loh AdrpAdrp	Lloh343, Lloh345
	.loh AdrpLdr	Lloh343, Lloh344
	.loh AdrpAdrp	Lloh353, Lloh354
	.loh AdrpAdrp	Lloh352, Lloh353
	.loh AdrpAdd	Lloh355, Lloh356
	.loh AdrpAdd	Lloh359, Lloh360
	.loh AdrpLdr	Lloh357, Lloh358
	.loh AdrpAdd	Lloh361, Lloh362
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table10:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp255-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp255
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp255-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp259-Lfunc_begin3           ;     jumps to Ltmp259
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp258-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp260-Ltmp258                ;   Call between Ltmp258 and Ltmp260
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp260-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp261-Ltmp260                ;   Call between Ltmp260 and Ltmp261
	.uleb128 Ltmp262-Lfunc_begin3           ;     jumps to Ltmp262
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Lfunc_end3-Ltmp261             ;   Call between Ltmp261 and Lfunc_end3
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
Ltmp745:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp745
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_load_html        ; -- Begin function script_canvas_load_html
	.p2align	2
_script_canvas_load_html:               ; @script_canvas_load_html
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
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
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
	cbz	x20, LBB11_2
; %bb.1:
	str	xzr, [x20]
LBB11_2:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB11_4
; %bb.3:
	mov	x0, x19
	bl	_objc_release
	mov	x19, #0                         ; =0x0
LBB11_4:
Lloh363:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh364:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #128, lsl #12               ; =524288
	b.ls	LBB11_7
; %bb.5:
	cbz	x20, LBB11_26
; %bb.6:
	mov	w21, #0                         ; =0x0
Lloh365:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh366:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
	str	x8, [x20]
	b	LBB11_27
LBB11_7:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB11_9
; %bb.8:
Lloh367:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh368:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB11_9:
	adrp	x23, _gCustomHTML@PAGE
	ldr	x8, [x23, _gCustomHTML@PAGEOFF]
	str	x0, [x23, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh369:
	adrp	x8, _gWebView@PAGE
Lloh370:
	ldr	x22, [x8, _gWebView@PAGEOFF]
	cbz	x22, LBB11_13
; %bb.10:
	ldr	x0, [x23, _gCustomHTML@PAGEOFF]
Ltmp263:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp264:
; %bb.11:
	mov	x21, x0
	cbz	x0, LBB11_14
; %bb.12:
	ldr	x23, [x23, _gCustomHTML@PAGEOFF]
	b	LBB11_16
LBB11_13:
	mov	w21, #1                         ; =0x1
	b	LBB11_27
LBB11_14:
Ltmp265:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp266:
; %bb.15:
	mov	x23, x0
LBB11_16:
Lloh371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh372:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp267:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp268:
; %bb.17:
	cbnz	x21, LBB11_19
; %bb.18:
	mov	x0, x23
	bl	_objc_release
LBB11_19:
Ltmp269:
	bl	_CACurrentMediaTime
Ltmp270:
; %bb.20:
Lloh373:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh374:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh375:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh376:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh377:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh378:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh379:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh380:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh381:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh382:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh383:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh384:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh385:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh386:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh387:
	adrp	x8, _gLastBytes@PAGE
	mov	w21, #1                         ; =0x1
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	b	LBB11_27
LBB11_21:
Ltmp271:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB11_29
; %bb.22:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
	cbz	x20, LBB11_25
; %bb.23:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh388:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh389:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp272:
	str	x21, [sp]
Lloh390:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh391:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp273:
; %bb.24:
	bl	_objc_autorelease
	str	x0, [x20]
LBB11_25:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
LBB11_26:
	mov	w21, #0                         ; =0x0
LBB11_27:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB11_28:
Ltmp274:
	mov	x21, x0
	bl	_objc_end_catch
LBB11_29:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh363, Lloh364
	.loh AdrpAdd	Lloh365, Lloh366
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpAdrp	Lloh386, Lloh387
	.loh AdrpAdrp	Lloh385, Lloh386
	.loh AdrpAdrp	Lloh384, Lloh385
	.loh AdrpAdrp	Lloh383, Lloh384
	.loh AdrpAdrp	Lloh381, Lloh382
	.loh AdrpAdrp	Lloh380, Lloh381
	.loh AdrpAdrp	Lloh379, Lloh380
	.loh AdrpAdrp	Lloh378, Lloh379
	.loh AdrpAdrp	Lloh377, Lloh378
	.loh AdrpAdrp	Lloh376, Lloh377
	.loh AdrpAdrp	Lloh374, Lloh375
	.loh AdrpAdrp	Lloh373, Lloh374
	.loh AdrpAdd	Lloh390, Lloh391
	.loh AdrpLdr	Lloh388, Lloh389
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp263-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp263
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp263-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp268-Ltmp263                ;   Call between Ltmp263 and Ltmp268
	.uleb128 Ltmp271-Lfunc_begin4           ;     jumps to Ltmp271
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp268-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp269-Ltmp268                ;   Call between Ltmp268 and Ltmp269
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp269-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.uleb128 Ltmp271-Lfunc_begin4           ;     jumps to Ltmp271
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp270-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp272-Ltmp270                ;   Call between Ltmp270 and Ltmp272
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp272-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp273-Ltmp272                ;   Call between Ltmp272 and Ltmp273
	.uleb128 Ltmp274-Lfunc_begin4           ;     jumps to Ltmp274
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp273-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Lfunc_end4-Ltmp273             ;   Call between Ltmp273 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp746:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp746
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_eval             ; -- Begin function script_canvas_eval
	.p2align	2
_script_canvas_eval:                    ; @script_canvas_eval
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
	cbz	x20, LBB12_4
; %bb.1:
	str	xzr, [x20]
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh392:
	adrp	x9, _gWebView@PAGE
Lloh393:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB12_6
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh394:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh395:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
LBB12_3:
	str	x8, [x20]
	b	LBB12_13
LBB12_4:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh396:
	adrp	x9, _gWebView@PAGE
Lloh397:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB12_6
LBB12_5:
	mov	w21, #0                         ; =0x0
	b	LBB12_13
LBB12_6:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB12_12
; %bb.7:
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh399:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB12_12
; %bb.8:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #128, lsl #12               ; =524288
	b.ls	LBB12_11
; %bb.9:
	cbz	x20, LBB12_5
; %bb.10:
	mov	w21, #0                         ; =0x0
Lloh400:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh401:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	b	LBB12_3
LBB12_11:
Lloh402:
	adrp	x8, _gWebView@PAGE
Lloh403:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh404:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh405:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp275:
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp276:
LBB12_12:
	mov	w21, #1                         ; =0x1
LBB12_13:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB12_14:
Ltmp277:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB12_20
; %bb.15:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
	cbz	x20, LBB12_18
; %bb.16:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh406:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh407:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp278:
	str	x21, [sp]
Lloh408:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh409:
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp279:
; %bb.17:
	bl	_objc_autorelease
	str	x0, [x20]
LBB12_18:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB12_5
LBB12_19:
Ltmp280:
	mov	x21, x0
	bl	_objc_end_catch
LBB12_20:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpAdd	Lloh394, Lloh395
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpAdd	Lloh400, Lloh401
	.loh AdrpLdr	Lloh404, Lloh405
	.loh AdrpAdrp	Lloh402, Lloh404
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpAdd	Lloh408, Lloh409
	.loh AdrpLdr	Lloh406, Lloh407
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp275-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp275
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp275-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp276-Ltmp275                ;   Call between Ltmp275 and Ltmp276
	.uleb128 Ltmp277-Lfunc_begin5           ;     jumps to Ltmp277
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp276-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp278-Ltmp276                ;   Call between Ltmp276 and Ltmp278
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp278-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp279-Ltmp278                ;   Call between Ltmp278 and Ltmp279
	.uleb128 Ltmp280-Lfunc_begin5           ;     jumps to Ltmp280
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp279-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Lfunc_end5-Ltmp279             ;   Call between Ltmp279 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp747:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp747
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_title            ; -- Begin function script_canvas_title
	.p2align	2
_script_canvas_title:                   ; @script_canvas_title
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
Lloh410:
	adrp	x8, _gWebView@PAGE
Lloh411:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh412:
	adrp	x19, l__unnamed_cfstring_@PAGE
Lloh413:
	add	x19, x19, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB13_4
; %bb.1:
Lloh414:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh415:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp281:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp282:
; %bb.2:
	mov	x20, x0
LBB13_3:
Lloh416:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh417:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	cmp	x20, #0
	csel	x8, x19, x20, eq
	tst	w0, #0x1
	csel	x19, x8, x19, ne
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_release
LBB13_4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp748
	brk	#0xc471
Ltmp748:
	b	_objc_autoreleaseReturnValue
LBB13_5:
Ltmp283:
	cmp	w1, #1
	b.ne	LBB13_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB13_3
LBB13_7:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh412, Lloh413
	.loh AdrpLdr	Lloh410, Lloh411
	.loh AdrpLdr	Lloh414, Lloh415
	.loh AdrpLdr	Lloh416, Lloh417
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Ltmp281-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp282-Ltmp281                ;   Call between Ltmp281 and Ltmp282
	.uleb128 Ltmp283-Lfunc_begin6           ;     jumps to Ltmp283
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp282-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Lfunc_end6-Ltmp282             ;   Call between Ltmp282 and Lfunc_end6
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
Ltmp749:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp749
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_orientation      ; -- Begin function script_canvas_orientation
	.p2align	2
_script_canvas_orientation:             ; @script_canvas_orientation
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #336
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
Lloh418:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh419:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh420:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_CACurrentMediaTime
	bl	_sc_detect_rotation
	mov	x25, x0
	stp	xzr, xzr, [sp, #16]
	add	x0, sp, #24
	add	x1, sp, #16
	bl	_sc_window_size
	ldp	d8, d9, [sp, #16]
Lloh421:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh422:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh423:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh424:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh426:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #120]
Lloh427:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh428:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh429:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh430:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #128]
Lloh431:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh432:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh433:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh434:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #136]
Lloh435:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh436:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh437:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh438:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #144]
Lloh439:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh440:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh441:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh442:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #152]
Lloh443:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh444:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x22
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh445:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh446:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	str	x0, [sp, #160]
	str	x8, [sp, #80]
Lloh447:
	adrp	x8, _gRotationSource@PAGE
Lloh448:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB14_2
; %bb.1:
Lloh449:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh450:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB14_3
LBB14_2:
Lloh451:
	adrp	x8, l__unnamed_cfstring_.421@PAGE
Lloh452:
	add	x8, x8, l__unnamed_cfstring_.421@PAGEOFF
LBB14_3:
	cmp	w25, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w25, w9, #4, ne
	fcvtzs	w9, d8
	csel	w27, w10, w9, eq
	csel	w28, w9, w10, eq
	str	x8, [sp, #168]
Lloh453:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh454:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh455:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh456:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x1, x19
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #176]
Lloh457:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh458:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #96]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x19
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #184]
Lloh459:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh460:
	add	x8, x8, l__unnamed_cfstring_.94@PAGEOFF
	str	x8, [sp, #104]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #192]
Lloh461:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh462:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x8, [sp, #112]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x22
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #200]
Lloh463:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh464:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
	add	x2, sp, #120
	add	x3, sp, #32
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x27
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh467:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh468:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh469:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB14_5
; %bb.4:
	mov	x0, x22
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #224]              ; 16-byte Folded Reload
	add	sp, sp, #336
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp750
	brk	#0xc471
Ltmp750:
	b	_objc_autoreleaseReturnValue
LBB14_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpAdd	Lloh445, Lloh446
	.loh AdrpAdd	Lloh443, Lloh444
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpAdd	Lloh439, Lloh440
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpAdd	Lloh435, Lloh436
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpAdd	Lloh431, Lloh432
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpAdd	Lloh427, Lloh428
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdrp	Lloh423, Lloh425
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpLdrGotLdr	Lloh418, Lloh419, Lloh420
	.loh AdrpAdd	Lloh449, Lloh450
	.loh AdrpAdd	Lloh451, Lloh452
	.loh AdrpLdrGotLdr	Lloh467, Lloh468, Lloh469
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdrp	Lloh463, Lloh465
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpAdd	Lloh461, Lloh462
	.loh AdrpAdd	Lloh459, Lloh460
	.loh AdrpAdd	Lloh457, Lloh458
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpAdd	Lloh453, Lloh454
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_detect_rotation
_sc_detect_rotation:                    ; @sc_detect_rotation
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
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
	adrp	x8, _gLastOrientPoll@PAGE
	ldr	d1, [x8, _gLastOrientPoll@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #0.25000000
	fcmp	d1, d2
	b.ge	LBB15_2
; %bb.1:
Lloh470:
	adrp	x8, _gLastRotation@PAGE
Lloh471:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB15_60
LBB15_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh472:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.390@PAGE
Lloh473:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.390@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.388@PAGE
	tbnz	w9, #0, LBB15_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.388@PAGEOFF]
Ltmp284:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp285:
; %bb.4:
	mov	x20, x0
Lloh474:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.392@PAGE
Lloh475:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.392@PAGEOFF]
Ltmp286:
	bl	_objc_msgSend
Ltmp287:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB15_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.388@PAGEOFF]
Ltmp289:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp290:
; %bb.7:
	mov	x19, x0
Lloh476:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.394@PAGE
Lloh477:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.394@PAGEOFF]
Ltmp291:
	bl	_objc_msgSend
Ltmp292:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB15_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGEOFF]
Lloh478:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.264@PAGE
Lloh479:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.264@PAGEOFF]
Ltmp294:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp295:
; %bb.10:
	mov	x22, x0
Lloh480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.396@PAGE
Lloh481:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.396@PAGEOFF]
Ltmp296:
	bl	_objc_msgSend
Ltmp297:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB15_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGEOFF]
Ltmp299:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp300:
; %bb.13:
	mov	x22, x0
	cbz	x0, LBB15_18
; %bb.14:
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh483:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
Ltmp301:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp302:
; %bb.15:
	tbz	w0, #0, LBB15_18
; %bb.16:
Ltmp303:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp304:
; %bb.17:
	mov	x19, x0
	b	LBB15_19
LBB15_18:
	mov	w19, #0                         ; =0x0
LBB15_19:
	mov	x0, x22
	bl	_objc_release
LBB15_20:
Ltmp306:
Lloh484:
	adrp	x0, l__unnamed_cfstring_.401@PAGE
Lloh485:
	add	x0, x0, l__unnamed_cfstring_.401@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp307:
; %bb.21:
	cbz	x0, LBB15_36
; %bb.22:
Ltmp309:
	bl	_objc_alloc_init
Ltmp310:
; %bb.23:
	mov	x23, x0
	cbz	x0, LBB15_28
; %bb.24:
Lloh486:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh487:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
Ltmp311:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp312:
; %bb.25:
	tbz	w0, #0, LBB15_28
; %bb.26:
Ltmp313:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp314:
; %bb.27:
	mov	x22, x0
	b	LBB15_29
LBB15_28:
	mov	w22, #0                         ; =0x0
LBB15_29:
	mov	x0, x23
	bl	_objc_release
	b	LBB15_37
LBB15_30:
Ltmp288:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.31:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_6
LBB15_32:
Ltmp308:
	b	LBB15_34
LBB15_33:
Ltmp315:
LBB15_34:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.35:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB15_36:
	mov	w22, #0                         ; =0x0
LBB15_37:
Ltmp316:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp317:
; %bb.38:
	mov	x24, x0
	cbz	x0, LBB15_41
; %bb.39:
Lloh488:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.403@PAGE
Lloh489:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.403@PAGEOFF]
Ltmp318:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp319:
; %bb.40:
	mov	x23, x0
	b	LBB15_42
LBB15_41:
	mov	w23, #0                         ; =0x0
LBB15_42:
	mov	x0, x24
	bl	_objc_release
LBB15_43:
Lloh490:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh491:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh492:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh493:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh494:
	adrp	x8, _gFbsOrientRaw@PAGE
	str	w22, [x8, _gFbsOrientRaw@PAGEOFF]
	cmp	w19, #2
	b.gt	LBB15_48
; %bb.44:
	cmp	w19, #1
	b.eq	LBB15_56
; %bb.45:
	cmp	w19, #2
	b.ne	LBB15_52
; %bb.46:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB15_47:
	mov	w9, #180                        ; =0xb4
	b	LBB15_59
LBB15_48:
	cmp	w19, #3
	b.eq	LBB15_57
; %bb.49:
	cmp	w19, #4
	b.ne	LBB15_52
; %bb.50:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB15_51:
	mov	w9, #270                        ; =0x10e
	b	LBB15_59
LBB15_52:
	cmp	w20, #2
	b.gt	LBB15_61
; %bb.53:
	cmp	w20, #1
	b.eq	LBB15_68
; %bb.54:
	cmp	w20, #2
	b.ne	LBB15_64
; %bb.55:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB15_47
LBB15_56:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	b	LBB15_59
LBB15_57:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB15_58:
	mov	w9, #90                         ; =0x5a
LBB15_59:
	adrp	x10, _gHaveRotation@PAGE
	ldrb	w11, [x10, _gHaveRotation@PAGEOFF]
	adrp	x12, _gLastRotation@PAGE
	ldr	w13, [x12, _gLastRotation@PAGEOFF]
	tst	w8, w11
	csel	w8, w13, w9, ne
	mov	w9, #5                          ; =0x5
	csel	w9, w9, w19, ne
	bic	w0, w8, w8, asr #31
	cmp	w8, #0
	csel	w8, wzr, w9, lt
	str	w0, [x12, _gLastRotation@PAGEOFF]
	adrp	x9, _gRotationSource@PAGE
	str	w8, [x9, _gRotationSource@PAGEOFF]
	mov	w8, #1                          ; =0x1
	strb	w8, [x10, _gHaveRotation@PAGEOFF]
LBB15_60:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB15_61:
	cmp	w20, #3
	b.eq	LBB15_69
; %bb.62:
	cmp	w20, #4
	b.ne	LBB15_64
; %bb.63:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB15_51
LBB15_64:
	cmp	w22, #2
	b.gt	LBB15_70
; %bb.65:
	cmp	w22, #1
	b.eq	LBB15_77
; %bb.66:
	cmp	w22, #2
	b.ne	LBB15_73
; %bb.67:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB15_47
LBB15_68:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB15_59
LBB15_69:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB15_58
LBB15_70:
	cmp	w22, #3
	b.eq	LBB15_78
; %bb.71:
	cmp	w22, #4
	b.ne	LBB15_73
; %bb.72:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB15_51
LBB15_73:
	cmp	w23, #2
	b.gt	LBB15_79
; %bb.74:
	cmp	w23, #1
	b.eq	LBB15_83
; %bb.75:
	cmp	w23, #2
	b.ne	LBB15_82
; %bb.76:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB15_47
LBB15_77:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB15_59
LBB15_78:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB15_58
LBB15_79:
	cmp	w23, #3
	b.eq	LBB15_84
; %bb.80:
	cmp	w23, #4
	b.ne	LBB15_82
; %bb.81:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB15_51
LBB15_82:
	mov	w19, #4                         ; =0x4
	mov	w9, #-1                         ; =0xffffffff
	mov	w8, #1                          ; =0x1
	b	LBB15_59
LBB15_83:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB15_59
LBB15_84:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB15_58
LBB15_85:
Ltmp320:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.86:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB15_43
LBB15_87:
Ltmp305:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.88:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB15_20
LBB15_89:
Ltmp298:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.90:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB15_12
LBB15_91:
Ltmp293:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.92:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB15_9
LBB15_93:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh470, Lloh471
	.loh AdrpLdr	Lloh472, Lloh473
	.loh AdrpLdr	Lloh474, Lloh475
	.loh AdrpLdr	Lloh476, Lloh477
	.loh AdrpLdr	Lloh478, Lloh479
	.loh AdrpLdr	Lloh480, Lloh481
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpAdd	Lloh484, Lloh485
	.loh AdrpLdr	Lloh486, Lloh487
	.loh AdrpLdr	Lloh488, Lloh489
	.loh AdrpAdrp	Lloh493, Lloh494
	.loh AdrpAdrp	Lloh492, Lloh493
	.loh AdrpAdrp	Lloh491, Lloh492
	.loh AdrpAdrp	Lloh490, Lloh491
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table15:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp284-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp287-Ltmp284                ;   Call between Ltmp284 and Ltmp287
	.uleb128 Ltmp288-Lfunc_begin7           ;     jumps to Ltmp288
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp287-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp289-Ltmp287                ;   Call between Ltmp287 and Ltmp289
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp292-Ltmp289                ;   Call between Ltmp289 and Ltmp292
	.uleb128 Ltmp293-Lfunc_begin7           ;     jumps to Ltmp293
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp292-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp294-Ltmp292                ;   Call between Ltmp292 and Ltmp294
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp294-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp297-Ltmp294                ;   Call between Ltmp294 and Ltmp297
	.uleb128 Ltmp298-Lfunc_begin7           ;     jumps to Ltmp298
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp297-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp299-Ltmp297                ;   Call between Ltmp297 and Ltmp299
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp299-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp304-Ltmp299                ;   Call between Ltmp299 and Ltmp304
	.uleb128 Ltmp305-Lfunc_begin7           ;     jumps to Ltmp305
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp304-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp306-Ltmp304                ;   Call between Ltmp304 and Ltmp306
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp307-Ltmp306                ;   Call between Ltmp306 and Ltmp307
	.uleb128 Ltmp308-Lfunc_begin7           ;     jumps to Ltmp308
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp309-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp314-Ltmp309                ;   Call between Ltmp309 and Ltmp314
	.uleb128 Ltmp315-Lfunc_begin7           ;     jumps to Ltmp315
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp314-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp316-Ltmp314                ;   Call between Ltmp314 and Ltmp316
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp316-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp319-Ltmp316                ;   Call between Ltmp316 and Ltmp319
	.uleb128 Ltmp320-Lfunc_begin7           ;     jumps to Ltmp320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp319-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Lfunc_end7-Ltmp319             ;   Call between Ltmp319 and Lfunc_end7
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp751:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp751
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_window_size
lCPI16_0:
	.quad	0x408b500000000000              ; double 874
lCPI16_1:
	.quad	0x4079200000000000              ; double 402
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_window_size:                        ; @sc_window_size
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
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
	mov	x19, x1
	mov	x20, x0
Lloh495:
	adrp	x8, _gWin@PAGE
Lloh496:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh497:
	adrp	x9, _gBounds.2@PAGE
Lloh498:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh499:
	adrp	x9, _gBounds.3@PAGE
Lloh500:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB16_5
; %bb.1:
Lloh501:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGE
Lloh502:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGEOFF]
Lloh503:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh504:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
Ltmp321:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp322:
; %bb.2:
	mov	x21, x0
Lloh505:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh506:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
Ltmp323:
	bl	_objc_msgSend
Ltmp324:
; %bb.3:
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x21
	bl	_objc_release
LBB16_4:
	fmov	d0, #1.00000000
	fcmp	d9, d0
Lloh507:
	adrp	x8, lCPI16_1@PAGE
Lloh508:
	ldr	d1, [x8, lCPI16_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh509:
	adrp	x8, lCPI16_0@PAGE
Lloh510:
	ldr	d0, [x8, lCPI16_0@PAGEOFF]
	fcsel	d0, d8, d0, gt
	b	LBB16_6
LBB16_5:
	str	d1, [x20]
LBB16_6:
	str	d0, [x19]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB16_7:
Ltmp325:
	cmp	w1, #1
	b.ne	LBB16_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh511:
	adrp	x8, lCPI16_0@PAGE
Lloh512:
	ldr	d8, [x8, lCPI16_0@PAGEOFF]
Lloh513:
	adrp	x8, lCPI16_1@PAGE
Lloh514:
	ldr	d9, [x8, lCPI16_1@PAGEOFF]
	b	LBB16_4
LBB16_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpAdrp	Lloh497, Lloh499
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpAdrp	Lloh501, Lloh503
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpLdr	Lloh509, Lloh510
	.loh AdrpAdrp	Lloh507, Lloh509
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpLdr	Lloh513, Lloh514
	.loh AdrpAdrp	Lloh511, Lloh513
	.loh AdrpLdr	Lloh511, Lloh512
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp321-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp324-Ltmp321                ;   Call between Ltmp321 and Ltmp324
	.uleb128 Ltmp325-Lfunc_begin8           ;     jumps to Ltmp325
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp324-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Lfunc_end8-Ltmp324             ;   Call between Ltmp324 and Lfunc_end8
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
Ltmp752:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp752
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function script_canvas_status
lCPI17_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_status
	.p2align	2
_script_canvas_status:                  ; @script_canvas_status
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
	sub	sp, sp, #1344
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
Lloh515:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh516:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh517:
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
Lloh518:
	adrp	x8, _gWebView@PAGE
Lloh519:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB17_80
; %bb.1:
Lloh520:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh521:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp326:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp327:
; %bb.2:
	mov	x20, x0
Lloh522:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh523:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB17_79
; %bb.3:
Lloh524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh525:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB17_79
; %bb.4:
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w8, [x8, _gTitleSeen@PAGEOFF]
	tbnz	w8, #0, LBB17_6
; %bb.5:
	mov	w8, #1                          ; =0x1
	adrp	x9, _gTitleSeen@PAGE
	strb	w8, [x9, _gTitleSeen@PAGEOFF]
	str	x20, [sp]
Lloh526:
	adrp	x0, l__unnamed_cfstring_.424@PAGE
Lloh527:
	add	x0, x0, l__unnamed_cfstring_.424@PAGEOFF
	bl	_rl_log
LBB17_6:
Lloh528:
	adrp	x8, _gTitleLast@PAGE
Lloh529:
	ldr	x2, [x8, _gTitleLast@PAGEOFF]
Lloh530:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
	cbz	x2, LBB17_8
; %bb.7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB17_79
LBB17_8:
	sub	x19, x29, #240
Lloh531:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh532:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gTitleLast@PAGE
	ldr	x8, [x9, _gTitleLast@PAGEOFF]
	str	x0, [x9, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
Lloh533:
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19]
	stp	q0, q0, [x19, #32]
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.431@PAGE
Lloh535:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.431@PAGEOFF]
Lloh536:
	adrp	x2, l__unnamed_cfstring_.429@PAGE
Lloh537:
	add	x2, x2, l__unnamed_cfstring_.429@PAGEOFF
	str	x20, [sp, #264]                 ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #336]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp329:
	sub	x2, x29, #240
	add	x3, sp, #1088
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
	str	x1, [sp, #280]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp330:
; %bb.9:
	mov	x23, x0
	cbz	x0, LBB17_77
; %bb.10:
	ldur	x8, [x29, #-224]
	ldr	x27, [x8]
LBB17_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB17_12 Depth 2
	mov	x20, #0                         ; =0x0
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
Lloh541:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.436@PAGEOFF]
Lloh542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh543:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
Lloh544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
Lloh545:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.443@PAGE
Lloh547:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.443@PAGEOFF]
	stp	x8, x9, [sp, #312]              ; 16-byte Folded Spill
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh549:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
Lloh550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh551:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
Lloh552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.455@PAGE
Lloh553:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.455@PAGEOFF]
	stp	x8, x9, [sp, #288]              ; 16-byte Folded Spill
Lloh554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh555:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
	str	x8, [sp, #304]                  ; 8-byte Folded Spill
LBB17_12:                               ;   Parent Loop BB17_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldur	x8, [x29, #-224]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB17_14
; %bb.13:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp331:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp332:
LBB17_14:                               ;   in Loop: Header=BB17_12 Depth=2
	ldur	x8, [x29, #-232]
	add	x8, x8, x20, lsl #3
	ldr	x0, [x8]
Ltmp333:
	ldr	x1, [sp, #336]                  ; 8-byte Folded Reload
Lloh556:
	adrp	x2, l__unnamed_cfstring_.434@PAGE
Lloh557:
	add	x2, x2, l__unnamed_cfstring_.434@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp334:
; %bb.15:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp335:
	mov	x25, x0
	mov	x1, x19
	bl	_objc_msgSend
Ltmp336:
; %bb.16:                               ;   in Loop: Header=BB17_12 Depth=2
	cmp	x0, #2
	b.lo	LBB17_73
; %bb.17:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp337:
	mov	x0, x25
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp338:
; %bb.18:                               ;   in Loop: Header=BB17_12 Depth=2
	mov	x21, x0
Lloh558:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.439@PAGE
Lloh559:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.439@PAGEOFF]
Ltmp339:
	ldr	x1, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.19:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp341:
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp342:
; %bb.20:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp343:
	mov	x24, x0
	mov	x0, x22
	bl	_objc_release
Ltmp344:
; %bb.21:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp345:
	mov	x0, x21
	bl	_objc_release
Ltmp346:
; %bb.22:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp347:
	mov	x0, x25
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp348:
; %bb.23:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp349:
	mov	x21, x0
	mov	x0, x24
	mov	x1, x26
Lloh560:
	adrp	x2, l__unnamed_cfstring_.446@PAGE
Lloh561:
	add	x2, x2, l__unnamed_cfstring_.446@PAGEOFF
	bl	_objc_msgSend
Ltmp350:
; %bb.24:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_27
; %bb.25:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp403:
	mov	x0, x21
	ldr	x1, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp404:
; %bb.26:                               ;   in Loop: Header=BB17_12 Depth=2
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, _gTitleReady@PAGE
	strb	w8, [x9, _gTitleReady@PAGEOFF]
	b	LBB17_71
LBB17_27:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp351:
	mov	x0, x24
	mov	x1, x26
Lloh562:
	adrp	x2, l__unnamed_cfstring_.127@PAGE
Lloh563:
	add	x2, x2, l__unnamed_cfstring_.127@PAGEOFF
	bl	_objc_msgSend
Ltmp352:
; %bb.28:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_31
; %bb.29:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp401:
	mov	x0, x21
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp402:
; %bb.30:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gFps@PAGE
	str	d0, [x8, _gFps@PAGEOFF]
	b	LBB17_71
LBB17_31:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp353:
	mov	x0, x24
	mov	x1, x26
Lloh564:
	adrp	x2, l__unnamed_cfstring_.453@PAGE
Lloh565:
	add	x2, x2, l__unnamed_cfstring_.453@PAGEOFF
	bl	_objc_msgSend
Ltmp354:
; %bb.32:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_35
; %bb.33:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp399:
	mov	x0, x21
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp400:
; %bb.34:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gDrawMs@PAGE
	str	d0, [x8, _gDrawMs@PAGEOFF]
	b	LBB17_71
LBB17_35:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp355:
	mov	x0, x24
	mov	x1, x26
Lloh566:
	adrp	x2, l__unnamed_cfstring_.133@PAGE
Lloh567:
	add	x2, x2, l__unnamed_cfstring_.133@PAGEOFF
	bl	_objc_msgSend
Ltmp356:
; %bb.36:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_39
; %bb.37:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp397:
	mov	x0, x21
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp398:
; %bb.38:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gOpsCount@PAGE
	str	w0, [x8, _gOpsCount@PAGEOFF]
	b	LBB17_71
LBB17_39:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp357:
	mov	x0, x24
	mov	x1, x26
Lloh568:
	adrp	x2, l__unnamed_cfstring_.458@PAGE
Lloh569:
	add	x2, x2, l__unnamed_cfstring_.458@PAGEOFF
	bl	_objc_msgSend
Ltmp358:
; %bb.40:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_43
; %bb.41:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp395:
	mov	x0, x21
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp396:
; %bb.42:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gRenderRot@PAGE
	str	w0, [x8, _gRenderRot@PAGEOFF]
	b	LBB17_71
LBB17_43:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp359:
	mov	x0, x24
	mov	x1, x26
Lloh570:
	adrp	x2, l__unnamed_cfstring_.461@PAGE
Lloh571:
	add	x2, x2, l__unnamed_cfstring_.461@PAGEOFF
	bl	_objc_msgSend
Ltmp360:
; %bb.44:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_47
; %bb.45:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp393:
	mov	x0, x21
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp394:
; %bb.46:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gViewW@PAGE
	str	d0, [x8, _gViewW@PAGEOFF]
	b	LBB17_71
LBB17_47:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp361:
	mov	x0, x24
	mov	x1, x26
Lloh572:
	adrp	x2, l__unnamed_cfstring_.464@PAGE
Lloh573:
	add	x2, x2, l__unnamed_cfstring_.464@PAGEOFF
	bl	_objc_msgSend
Ltmp362:
; %bb.48:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_51
; %bb.49:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp391:
	mov	x0, x21
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp392:
; %bb.50:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gViewH@PAGE
	str	d0, [x8, _gViewH@PAGEOFF]
	b	LBB17_71
LBB17_51:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp363:
	mov	x0, x24
	mov	x1, x26
Lloh574:
	adrp	x2, l__unnamed_cfstring_.148@PAGE
Lloh575:
	add	x2, x2, l__unnamed_cfstring_.148@PAGEOFF
	bl	_objc_msgSend
Ltmp364:
; %bb.52:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_55
; %bb.53:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp389:
	mov	x0, x21
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp390:
; %bb.54:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gDpr@PAGE
	str	d0, [x8, _gDpr@PAGEOFF]
	b	LBB17_71
LBB17_55:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp365:
	mov	x0, x24
	mov	x1, x26
Lloh576:
	adrp	x2, l__unnamed_cfstring_.467@PAGE
Lloh577:
	add	x2, x2, l__unnamed_cfstring_.467@PAGEOFF
	bl	_objc_msgSend
Ltmp366:
; %bb.56:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_67
; %bb.57:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp371:
	mov	x0, x21
	ldr	x1, [sp, #336]                  ; 8-byte Folded Reload
Lloh578:
	adrp	x2, l__unnamed_cfstring_.470@PAGE
Lloh579:
	add	x2, x2, l__unnamed_cfstring_.470@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp372:
; %bb.58:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp373:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
Ltmp374:
; %bb.59:                               ;   in Loop: Header=BB17_12 Depth=2
	cmp	x0, #2
	b.lo	LBB17_66
; %bb.60:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp375:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp376:
; %bb.61:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp377:
	mov	x22, x0
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp378:
; %bb.62:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gOffTop@PAGE
	str	d0, [x8, _gOffTop@PAGEOFF]
Ltmp379:
	mov	x0, x22
	bl	_objc_release
Ltmp380:
; %bb.63:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp381:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp382:
; %bb.64:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp383:
	mov	x22, x0
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp384:
; %bb.65:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gOffLeft@PAGE
	str	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp385:
	mov	x0, x22
	bl	_objc_release
Ltmp386:
LBB17_66:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp387:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp388:
	b	LBB17_71
LBB17_67:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp367:
	mov	x0, x24
	mov	x1, x26
Lloh580:
	adrp	x2, l__unnamed_cfstring_.473@PAGE
Lloh581:
	add	x2, x2, l__unnamed_cfstring_.473@PAGEOFF
	bl	_objc_msgSend
Ltmp368:
; %bb.68:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_71
; %bb.69:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp369:
	mov	x0, x21
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp370:
; %bb.70:                               ;   in Loop: Header=BB17_12 Depth=2
	adrp	x8, _gVH@PAGE
	str	d0, [x8, _gVH@PAGEOFF]
LBB17_71:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp405:
	mov	x0, x21
	bl	_objc_release
Ltmp406:
; %bb.72:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp407:
	mov	x0, x24
	bl	_objc_release
Ltmp408:
LBB17_73:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp409:
	mov	x0, x25
	bl	_objc_release
Ltmp410:
; %bb.74:                               ;   in Loop: Header=BB17_12 Depth=2
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	LBB17_12
; %bb.75:                               ;   in Loop: Header=BB17_11 Depth=1
Ltmp411:
	sub	x2, x29, #240
	add	x3, sp, #1088
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp412:
; %bb.76:                               ;   in Loop: Header=BB17_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB17_11
LBB17_77:
Ltmp413:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp414:
; %bb.78:
	ldr	x20, [sp, #264]                 ; 8-byte Folded Reload
LBB17_79:
Ltmp415:
	mov	x0, x20
	bl	_objc_release
Ltmp416:
LBB17_80:
Ltmp417:
	bl	_CACurrentMediaTime
Ltmp418:
; %bb.81:
Ltmp419:
	mov.16b	v8, v0
	bl	_sc_detect_rotation
Ltmp420:
; %bb.82:
	mov	x21, x0
	stp	xzr, xzr, [sp, #344]
Ltmp421:
	add	x0, sp, #352
	add	x1, sp, #344
	bl	_sc_window_size
Ltmp422:
; %bb.83:
	cmp	w21, #90
	mov	w8, #270                        ; =0x10e
	ldp	d1, d0, [sp, #344]
	fcvtzs	w9, d1
	fcvtzs	w10, d0
	ccmp	w21, w8, #4, ne
	csel	w27, w9, w10, eq
	csel	w26, w10, w9, eq
Lloh582:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh583:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
	str	x8, [sp, #640]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh584:
	adrp	x8, _gShown@PAGE
	ldrb	w2, [x8, _gShown@PAGEOFF]
Lloh585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh586:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp423:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp424:
; %bb.84:
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	str	x8, [sp, #864]
Lloh587:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh588:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #648]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleReady@PAGE
	ldrb	w2, [x8, _gTitleReady@PAGEOFF]
Ltmp425:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp426:
; %bb.85:
	add	x20, sp, #864
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	stur	x8, [x20, #8]
Lloh589:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh590:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
	str	x8, [sp, #656]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w2, [x8, _gTitleSeen@PAGEOFF]
Ltmp427:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp428:
; %bb.86:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	stur	x8, [x20, #16]
Lloh591:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh592:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #664]
Lloh593:
	adrp	x8, _gCustomHTML@PAGE
Lloh594:
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
Lloh595:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh596:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp429:
	bl	_objc_msgSend
Ltmp430:
; %bb.87:
Lloh597:
	adrp	x8, l__unnamed_cfstring_.127@PAGE
Lloh598:
	add	x8, x8, l__unnamed_cfstring_.127@PAGEOFF
	add	x22, sp, #864
Lloh599:
	adrp	x9, l__unnamed_cfstring_.115@PAGE
Lloh600:
	add	x9, x9, l__unnamed_cfstring_.115@PAGEOFF
Lloh601:
	adrp	x10, l__unnamed_cfstring_.118@PAGE
Lloh602:
	add	x10, x10, l__unnamed_cfstring_.118@PAGEOFF
	cmp	x0, #0
	csel	x9, x10, x9, eq
	stur	x9, [x22, #24]
Lloh603:
	adrp	x9, l__unnamed_cfstring_.121@PAGE
Lloh604:
	add	x9, x9, l__unnamed_cfstring_.121@PAGEOFF
Lloh605:
	adrp	x10, _gOwner@PAGE
Lloh606:
	ldr	x10, [x10, _gOwner@PAGEOFF]
Lloh607:
	adrp	x24, l__unnamed_cfstring_@PAGE
Lloh608:
	add	x24, x24, l__unnamed_cfstring_@PAGEOFF
	cmp	x10, #0
	csel	x10, x24, x10, eq
Lloh609:
	adrp	x11, l__unnamed_cfstring_.124@PAGE
Lloh610:
	add	x11, x11, l__unnamed_cfstring_.124@PAGEOFF
	str	x9, [sp, #672]
	str	x11, [sp, #680]
Lloh611:
	adrp	x9, _gTitleLast@PAGE
Lloh612:
	ldr	x9, [x9, _gTitleLast@PAGEOFF]
	cmp	x9, #0
	csel	x9, x24, x9, eq
	str	x10, [sp, #896]
	str	x9, [sp, #904]
	str	x8, [sp, #688]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh613:
	adrp	x8, _gFps@PAGE
Lloh614:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh615:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh616:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
Ltmp431:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp432:
; %bb.88:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	stur	x8, [x22, #48]
Lloh617:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh618:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	str	x8, [sp, #696]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh619:
	adrp	x8, _gDrawMs@PAGE
Lloh620:
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Ltmp433:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp434:
; %bb.89:
Lloh621:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh622:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	add	x22, sp, #864
	ldr	x9, [sp, #296]                  ; 8-byte Folded Reload
	stur	x9, [x22, #56]
	str	x8, [sp, #704]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh623:
	adrp	x8, _gOpsCount@PAGE
Lloh624:
	ldr	w2, [x8, _gOpsCount@PAGEOFF]
Ltmp435:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp436:
; %bb.90:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	stur	x8, [x22, #64]
Lloh625:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh626:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #712]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh627:
	adrp	x8, _gRenderRot@PAGE
Lloh628:
	ldr	w2, [x8, _gRenderRot@PAGEOFF]
Ltmp437:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp438:
; %bb.91:
	add	x22, sp, #864
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	stur	x8, [x22, #72]
Lloh629:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh630:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #720]
Lloh631:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh632:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #544]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh633:
	adrp	x8, _gViewW@PAGE
Lloh634:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp439:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp440:
; %bb.92:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #592]
Lloh635:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh636:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #552]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh637:
	adrp	x8, _gViewH@PAGE
Lloh638:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp441:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp442:
; %bb.93:
Lloh639:
	adrp	x8, l__unnamed_cfstring_.148@PAGE
Lloh640:
	add	x8, x8, l__unnamed_cfstring_.148@PAGEOFF
	add	x25, sp, #592
	ldr	x9, [sp, #264]                  ; 8-byte Folded Reload
	stur	x9, [x25, #8]
	str	x8, [sp, #560]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh641:
	adrp	x8, _gDpr@PAGE
Lloh642:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp443:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp444:
; %bb.94:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	stur	x8, [x25, #16]
Lloh643:
	adrp	x8, l__unnamed_cfstring_.151@PAGE
Lloh644:
	add	x8, x8, l__unnamed_cfstring_.151@PAGEOFF
	str	x8, [sp, #568]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh645:
	adrp	x8, _gOffTop@PAGE
Lloh646:
	ldr	d0, [x8, _gOffTop@PAGEOFF]
Ltmp445:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp446:
; %bb.95:
	add	x25, sp, #592
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	stur	x8, [x25, #24]
Lloh647:
	adrp	x8, l__unnamed_cfstring_.154@PAGE
Lloh648:
	add	x8, x8, l__unnamed_cfstring_.154@PAGEOFF
	str	x8, [sp, #576]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh649:
	adrp	x8, _gOffLeft@PAGE
Lloh650:
	ldr	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp447:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp448:
; %bb.96:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	stur	x8, [x25, #32]
Lloh651:
	adrp	x8, l__unnamed_cfstring_.157@PAGE
Lloh652:
	add	x8, x8, l__unnamed_cfstring_.157@PAGEOFF
	str	x8, [sp, #584]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh653:
	adrp	x8, _gVH@PAGE
Lloh654:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp449:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp450:
; %bb.97:
	add	x8, sp, #592
	ldr	x9, [sp, #232]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh655:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh656:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Lloh657:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh658:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
Ltmp451:
	add	x2, sp, #592
	add	x3, sp, #544
	str	x1, [sp, #336]                  ; 8-byte Folded Spill
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp452:
; %bb.98:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	stur	x8, [x22, #80]
Lloh659:
	adrp	x8, l__unnamed_cfstring_.160@PAGE
Lloh660:
	add	x8, x8, l__unnamed_cfstring_.160@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh661:
	adrp	x8, _gPushes@PAGE
Lloh662:
	ldr	x2, [x8, _gPushes@PAGEOFF]
Lloh663:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh664:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
Ltmp453:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp454:
; %bb.99:
	add	x25, sp, #864
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	stur	x8, [x25, #88]
Lloh665:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh666:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #736]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh667:
	adrp	x8, _gDropped@PAGE
Lloh668:
	ldr	x2, [x8, _gDropped@PAGEOFF]
Ltmp455:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp456:
; %bb.100:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	stur	x8, [x25, #96]
Lloh669:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh670:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
	str	x8, [sp, #744]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh671:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh672:
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Ltmp457:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp458:
; %bb.101:
	add	x25, sp, #864
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	stur	x8, [x25, #104]
Lloh673:
	adrp	x8, l__unnamed_cfstring_.171@PAGE
Lloh674:
	add	x8, x8, l__unnamed_cfstring_.171@PAGEOFF
	str	x8, [sp, #752]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh675:
	adrp	x8, _gLastSendMs@PAGE
Lloh676:
	ldr	d0, [x8, _gLastSendMs@PAGEOFF]
Ltmp459:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp460:
; %bb.102:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	stur	x8, [x25, #112]
Lloh677:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh678:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
	str	x8, [sp, #760]
Lloh679:
	adrp	x8, _gLastSendAt@PAGE
Lloh680:
	ldr	d9, [x8, _gLastSendAt@PAGEOFF]
	fcmp	d9, #0.0
	b.le	LBB17_104
; %bb.103:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d9
Lloh681:
	adrp	x8, lCPI17_0@PAGE
Lloh682:
	ldr	d1, [x8, lCPI17_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp461:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp462:
	b	LBB17_105
LBB17_104:
Lloh683:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh684:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB17_105:
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	str	x0, [sp, #984]
Lloh685:
	adrp	x8, l__unnamed_cfstring_.178@PAGE
Lloh686:
	add	x8, x8, l__unnamed_cfstring_.178@PAGEOFF
	str	x8, [sp, #768]
Lloh687:
	adrp	x8, _gLastDropAt@PAGE
Lloh688:
	ldr	d10, [x8, _gLastDropAt@PAGEOFF]
	fcmp	d10, #0.0
	b.le	LBB17_107
; %bb.106:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d10
Lloh689:
	adrp	x8, lCPI17_0@PAGE
Lloh690:
	ldr	d1, [x8, lCPI17_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp463:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp464:
	b	LBB17_108
LBB17_107:
Lloh691:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh692:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB17_108:
Lloh693:
	adrp	x8, l__unnamed_cfstring_.181@PAGE
Lloh694:
	add	x8, x8, l__unnamed_cfstring_.181@PAGEOFF
Lloh695:
	adrp	x9, _gLastDropReason@PAGE
Lloh696:
	ldr	x9, [x9, _gLastDropReason@PAGEOFF]
	cmp	x9, #0
	csel	x9, x24, x9, eq
Lloh697:
	adrp	x10, l__unnamed_cfstring_.184@PAGE
Lloh698:
	add	x10, x10, l__unnamed_cfstring_.184@PAGEOFF
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #992]
	str	x9, [sp, #1000]
	str	x8, [sp, #776]
	str	x10, [sp, #784]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gBackpressured@PAGE
	ldrb	w2, [x8, _gBackpressured@PAGEOFF]
Ltmp465:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp466:
; %bb.109:
	add	x25, sp, #864
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	stur	x8, [x25, #144]
Lloh699:
	adrp	x8, l__unnamed_cfstring_.187@PAGE
Lloh700:
	add	x8, x8, l__unnamed_cfstring_.187@PAGEOFF
	str	x8, [sp, #792]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh701:
	adrp	x8, _gProbeSends@PAGE
Lloh702:
	ldr	x2, [x8, _gProbeSends@PAGEOFF]
Ltmp467:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp468:
; %bb.110:
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	stur	x8, [x25, #152]
Lloh703:
	adrp	x8, l__unnamed_cfstring_.190@PAGE
Lloh704:
	add	x8, x8, l__unnamed_cfstring_.190@PAGEOFF
	str	x8, [sp, #800]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh705:
	adrp	x8, _gBackpressureDrops@PAGE
Lloh706:
	ldr	x2, [x8, _gBackpressureDrops@PAGEOFF]
Ltmp469:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp470:
; %bb.111:
	add	x22, sp, #864
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	stur	x8, [x22, #160]
Lloh707:
	adrp	x8, l__unnamed_cfstring_.193@PAGE
Lloh708:
	add	x8, x8, l__unnamed_cfstring_.193@PAGEOFF
Lloh709:
	adrp	x9, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh710:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_@PAGEOFF
Lloh711:
	adrp	x10, l__unnamed_cfstring_.196@PAGE
Lloh712:
	add	x10, x10, l__unnamed_cfstring_.196@PAGEOFF
	str	x8, [sp, #808]
	str	x10, [sp, #816]
Lloh713:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.198@PAGE
Lloh714:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.198@PAGEOFF
	str	x9, [sp, #1032]
	str	x8, [sp, #1040]
Lloh715:
	adrp	x8, l__unnamed_cfstring_.201@PAGE
Lloh716:
	add	x8, x8, l__unnamed_cfstring_.201@PAGEOFF
	str	x8, [sp, #824]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh717:
	adrp	x8, _gLastBytes@PAGE
Lloh718:
	ldr	x2, [x8, _gLastBytes@PAGEOFF]
Lloh719:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh720:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
Ltmp471:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp472:
; %bb.112:
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	stur	x8, [x22, #184]
Lloh721:
	adrp	x8, l__unnamed_cfstring_.206@PAGE
Lloh722:
	add	x8, x8, l__unnamed_cfstring_.206@PAGEOFF
	str	x8, [sp, #832]
Lloh723:
	adrp	x8, _gLastTitleChange@PAGE
Lloh724:
	ldr	d11, [x8, _gLastTitleChange@PAGEOFF]
	fcmp	d11, #0.0
	b.le	LBB17_114
; %bb.113:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d11
Lloh725:
	adrp	x8, lCPI17_0@PAGE
Lloh726:
	ldr	d1, [x8, lCPI17_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp473:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp474:
	b	LBB17_115
LBB17_114:
Lloh727:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh728:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB17_115:
Lloh729:
	adrp	x8, l__unnamed_cfstring_.209@PAGE
Lloh730:
	add	x8, x8, l__unnamed_cfstring_.209@PAGEOFF
Lloh731:
	adrp	x9, _gLastError@PAGE
Lloh732:
	ldr	x9, [x9, _gLastError@PAGEOFF]
	cmp	x9, #0
	csel	x9, x24, x9, eq
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #1056]
	str	x9, [sp, #1064]
Lloh733:
	adrp	x9, l__unnamed_cfstring_.212@PAGE
Lloh734:
	add	x9, x9, l__unnamed_cfstring_.212@PAGEOFF
	str	x8, [sp, #840]
	str	x9, [sp, #848]
Lloh735:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh736:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #368]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp475:
	mov	x1, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp476:
; %bb.116:
Lloh737:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh738:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	ldr	x9, [sp, #152]                  ; 8-byte Folded Reload
	str	x9, [sp, #456]
	str	x8, [sp, #376]
Lloh739:
	adrp	x8, _gRotationSource@PAGE
Lloh740:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB17_118
; %bb.117:
Lloh741:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh742:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB17_119
LBB17_118:
Lloh743:
	adrp	x8, l__unnamed_cfstring_.421@PAGE
Lloh744:
	add	x8, x8, l__unnamed_cfstring_.421@PAGEOFF
LBB17_119:
	str	x8, [sp, #464]
Lloh745:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh746:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #384]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh747:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh748:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp477:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp478:
; %bb.120:
	add	x21, sp, #456
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	stur	x8, [x21, #16]
Lloh749:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh750:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #392]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh751:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh752:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp479:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp480:
; %bb.121:
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	stur	x8, [x21, #24]
Lloh753:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh754:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #400]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh755:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh756:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp481:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp482:
; %bb.122:
	add	x21, sp, #456
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	stur	x8, [x21, #32]
Lloh757:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh758:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #408]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh759:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh760:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp483:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp484:
; %bb.123:
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	stur	x8, [x21, #40]
Lloh761:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh762:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #416]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh763:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh764:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp485:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp486:
; %bb.124:
	add	x21, sp, #456
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	stur	x8, [x21, #48]
Lloh765:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh766:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #424]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #352]
Ltmp487:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp488:
; %bb.125:
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	stur	x8, [x21, #56]
Lloh767:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh768:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #432]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #344]
Ltmp489:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp490:
; %bb.126:
	add	x21, sp, #456
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	stur	x8, [x21, #64]
Lloh769:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh770:
	add	x8, x8, l__unnamed_cfstring_.94@PAGEOFF
	str	x8, [sp, #440]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp491:
	mov	x1, x19
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp492:
; %bb.127:
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stur	x8, [x21, #72]
Lloh771:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh772:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x8, [sp, #448]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp493:
	mov	x1, x19
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp494:
; %bb.128:
	add	x8, sp, #456
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh773:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh774:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Ltmp495:
	add	x2, sp, #456
	add	x3, sp, #368
	ldr	x1, [sp, #336]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp496:
; %bb.129:
Lloh775:
	adrp	x8, l__unnamed_cfstring_.215@PAGE
Lloh776:
	add	x8, x8, l__unnamed_cfstring_.215@PAGEOFF
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	str	x9, [sp, #1072]
	str	x8, [sp, #856]
	adrp	x27, _gWin@PAGE
	ldr	x0, [x27, _gWin@PAGEOFF]
Lloh777:
	adrp	x24, ___NSDictionary0__struct@GOTPAGE
Lloh778:
	ldr	x24, [x24, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB17_163
; %bb.130:
Lloh779:
	adrp	x8, _gRoot@PAGE
Lloh780:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB17_163
; %bb.131:
Ltmp497:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp498:
; %bb.132:
	ldr	x0, [x27, _gWin@PAGEOFF]
	str	xzr, [sp, #360]
Ltmp500:
	add	x1, sp, #360
	bl	_sc_probe_remote_hit_test
Ltmp501:
; %bb.133:
	mov	x25, x0
	ldr	x0, [sp, #360]
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_retain
	ldr	x22, [x27, _gWin@PAGEOFF]
	adrp	x21, _gBounds.0@PAGE
	ldr	d0, [x21, _gBounds.0@PAGEOFF]
	adrp	x24, _gBounds.1@PAGE
	ldr	d1, [x24, _gBounds.1@PAGEOFF]
	adrp	x28, _gBounds.2@PAGE
	ldr	d2, [x28, _gBounds.2@PAGEOFF]
	adrp	x26, _gBounds.3@PAGE
	ldr	d3, [x26, _gBounds.3@PAGEOFF]
Ltmp503:
	bl	_CGRectGetMidX
Ltmp504:
; %bb.134:
	mov.16b	v8, v0
	ldr	d0, [x21, _gBounds.0@PAGEOFF]
	ldr	d1, [x24, _gBounds.1@PAGEOFF]
	ldr	d2, [x28, _gBounds.2@PAGEOFF]
	ldr	d3, [x26, _gBounds.3@PAGEOFF]
Ltmp505:
	bl	_CGRectGetMidY
Ltmp506:
; %bb.135:
	mov.16b	v1, v0
Lloh781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.315@PAGE
Lloh782:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.315@PAGEOFF]
Ltmp507:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp508:
; %bb.136:
	cmp	x0, #0
	cset	w26, eq
Ltmp510:
	bl	_objc_release
Ltmp511:
LBB17_137:
Lloh783:
	adrp	x8, l__unnamed_cfstring_.476@PAGE
Lloh784:
	add	x8, x8, l__unnamed_cfstring_.476@PAGEOFF
	stur	x8, [x29, #-240]
Lloh785:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh786:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB17_139
; %bb.138:
Lloh787:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.287@PAGE
Lloh788:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.287@PAGEOFF]
Ltmp512:
	bl	_objc_msgSend
Ltmp513:
LBB17_139:
Lloh789:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh790:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp514:
	str	x0, [sp]
Lloh791:
	adrp	x2, l__unnamed_cfstring_.479@PAGE
Lloh792:
	add	x2, x2, l__unnamed_cfstring_.479@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp515:
; %bb.140:
Lloh793:
	adrp	x8, l__unnamed_cfstring_.482@PAGE
Lloh794:
	add	x8, x8, l__unnamed_cfstring_.482@PAGEOFF
Lloh795:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh796:
	adrp	x9, l__unnamed_cfstring_.485@PAGE
Lloh797:
	add	x9, x9, l__unnamed_cfstring_.485@PAGEOFF
Lloh798:
	adrp	x10, l__unnamed_cfstring_.221@PAGE
Lloh799:
	add	x10, x10, l__unnamed_cfstring_.221@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh800:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh801:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #32]                  ; 8-byte Folded Reload
	str	x10, [sp, #1088]
	str	x9, [sp, #1096]
Lloh802:
	adrp	x9, l__unnamed_cfstring_.488@PAGE
Lloh803:
	add	x9, x9, l__unnamed_cfstring_.488@PAGEOFF
	stp	x8, x9, [x29, #-232]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp516:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp517:
; %bb.141:
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	str	x8, [sp, #1104]
Lloh804:
	adrp	x8, l__unnamed_cfstring_.491@PAGE
Lloh805:
	add	x8, x8, l__unnamed_cfstring_.491@PAGEOFF
	stur	x8, [x29, #-216]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp518:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp519:
; %bb.142:
	mov	x21, x0
	str	x0, [sp, #1112]
Lloh806:
	adrp	x8, l__unnamed_cfstring_.494@PAGE
Lloh807:
	add	x8, x8, l__unnamed_cfstring_.494@PAGEOFF
	stur	x8, [x29, #-208]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp520:
	mov	x1, x19
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp521:
; %bb.143:
	mov	x25, x0
	str	x0, [sp, #1120]
Lloh808:
	adrp	x8, l__unnamed_cfstring_.497@PAGE
Lloh809:
	add	x8, x8, l__unnamed_cfstring_.497@PAGEOFF
	stur	x8, [x29, #-200]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp522:
	mov	x1, x19
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp523:
; %bb.144:
	mov	x26, x0
Lloh810:
	adrp	x8, l__unnamed_cfstring_.500@PAGE
Lloh811:
	add	x8, x8, l__unnamed_cfstring_.500@PAGEOFF
Lloh812:
	adrp	x9, l__unnamed_cfstring_.308@PAGE
Lloh813:
	add	x9, x9, l__unnamed_cfstring_.308@PAGEOFF
	ldr	x10, [sp, #16]                  ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh814:
	adrp	x10, l__unnamed_cfstring_.503@PAGE
Lloh815:
	add	x10, x10, l__unnamed_cfstring_.503@PAGEOFF
	str	x0, [sp, #1128]
	str	x9, [sp, #1136]
	stp	x8, x10, [x29, #-192]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp524:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp525:
; %bb.145:
	mov	x19, x0
Lloh816:
	adrp	x8, l__unnamed_cfstring_.506@PAGE
Lloh817:
	add	x8, x8, l__unnamed_cfstring_.506@PAGEOFF
	str	x0, [sp, #1144]
	stur	x8, [x29, #-176]
	ldr	x22, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	x0, [x27, _gWin@PAGEOFF]
Lloh818:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.508@PAGE
Lloh819:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.508@PAGEOFF]
Ltmp526:
	bl	_objc_msgSend
Ltmp527:
; %bb.146:
	mov	x2, x0
Lloh820:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.510@PAGE
Lloh821:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.510@PAGEOFF]
Ltmp528:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp529:
; %bb.147:
	mov	x22, x0
	str	x0, [sp, #1152]
Lloh822:
	adrp	x8, l__unnamed_cfstring_.513@PAGE
Lloh823:
	add	x8, x8, l__unnamed_cfstring_.513@PAGEOFF
	stur	x8, [x29, #-168]
Lloh824:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh825:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh826:
	adrp	x8, _gWebViewRemote@PAGE
Lloh827:
	ldr	x8, [x8, _gWebViewRemote@PAGEOFF]
Ltmp530:
	str	x8, [sp]
Lloh828:
	adrp	x2, l__unnamed_cfstring_.479@PAGE
Lloh829:
	add	x2, x2, l__unnamed_cfstring_.479@PAGEOFF
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp531:
; %bb.148:
	mov	x27, x0
	str	x0, [sp, #1160]
Lloh830:
	adrp	x8, l__unnamed_cfstring_.516@PAGE
Lloh831:
	add	x8, x8, l__unnamed_cfstring_.516@PAGEOFF
	stur	x8, [x29, #-160]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [x28, _gBounds.2@PAGEOFF]
Ltmp532:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp533:
; %bb.149:
	mov	x28, x0
	str	x0, [sp, #1168]
Lloh832:
	adrp	x8, l__unnamed_cfstring_.519@PAGE
Lloh833:
	add	x8, x8, l__unnamed_cfstring_.519@PAGEOFF
	stur	x8, [x29, #-152]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh834:
	adrp	x8, _gBounds.3@PAGE
Lloh835:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp534:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp535:
; %bb.150:
	mov	x20, x0
	str	x0, [sp, #1176]
Lloh836:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh837:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Ltmp536:
	add	x2, sp, #1088
	sub	x3, x29, #240
	ldr	x1, [sp, #336]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp537:
; %bb.151:
Ltmp539:
	mov	x24, x0
	mov	x0, x20
	bl	_objc_release
Ltmp540:
; %bb.152:
Ltmp541:
	mov	x0, x28
	bl	_objc_release
Ltmp542:
; %bb.153:
Ltmp543:
	mov	x0, x27
	bl	_objc_release
Ltmp544:
; %bb.154:
Ltmp545:
	mov	x0, x22
	bl	_objc_release
Ltmp546:
; %bb.155:
Ltmp547:
	mov	x0, x19
	bl	_objc_release
Ltmp548:
; %bb.156:
Ltmp549:
	mov	x0, x26
	bl	_objc_release
Ltmp550:
; %bb.157:
Ltmp551:
	mov	x0, x25
	bl	_objc_release
Ltmp552:
; %bb.158:
Ltmp553:
	mov	x0, x21
	bl	_objc_release
Ltmp554:
; %bb.159:
Ltmp555:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp556:
; %bb.160:
Ltmp557:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp558:
; %bb.161:
Ltmp559:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp560:
; %bb.162:
Ltmp561:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp562:
LBB17_163:
	fcmp	d11, #0.0
	cset	w20, gt
	str	x24, [sp, #1080]
Lloh838:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh839:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Ltmp563:
	add	x2, sp, #864
	add	x3, sp, #640
	ldr	x1, [sp, #336]                  ; 8-byte Folded Reload
	mov	w4, #28                         ; =0x1c
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp564:
; %bb.164:
Ltmp565:
	mov	x19, x0
	mov	x0, x24
	bl	_objc_release
Ltmp566:
; %bb.165:
Ltmp567:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp568:
; %bb.166:
Ltmp569:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp570:
; %bb.167:
Ltmp571:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp572:
; %bb.168:
Ltmp573:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp574:
; %bb.169:
Ltmp575:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp576:
; %bb.170:
Ltmp577:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp578:
; %bb.171:
Ltmp579:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp580:
; %bb.172:
Ltmp581:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp582:
; %bb.173:
Ltmp583:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp584:
; %bb.174:
Ltmp585:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp586:
; %bb.175:
Ltmp587:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp588:
; %bb.176:
	cbz	w20, LBB17_178
; %bb.177:
Ltmp589:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp590:
LBB17_178:
	fcmp	d10, #0.0
	cset	w20, gt
Ltmp591:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp592:
; %bb.179:
Ltmp593:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp594:
; %bb.180:
Ltmp595:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp596:
; %bb.181:
Ltmp597:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp598:
; %bb.182:
	cbz	w20, LBB17_184
; %bb.183:
Ltmp599:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp600:
LBB17_184:
	fcmp	d9, #0.0
	b.le	LBB17_186
; %bb.185:
Ltmp601:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp602:
LBB17_186:
Ltmp603:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp604:
; %bb.187:
Ltmp605:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp606:
; %bb.188:
Ltmp607:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp608:
; %bb.189:
Ltmp609:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp610:
; %bb.190:
Ltmp611:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp612:
; %bb.191:
Ltmp613:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp614:
; %bb.192:
Ltmp615:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp616:
; %bb.193:
Ltmp617:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp618:
; %bb.194:
Ltmp619:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp620:
; %bb.195:
Ltmp621:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp622:
; %bb.196:
Ltmp623:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp624:
; %bb.197:
Ltmp625:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp626:
; %bb.198:
Ltmp627:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp628:
; %bb.199:
Ltmp629:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp630:
; %bb.200:
Ltmp631:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp632:
; %bb.201:
Ltmp633:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp634:
; %bb.202:
Ltmp635:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp636:
; %bb.203:
Ltmp637:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp638:
; %bb.204:
	ldur	x8, [x29, #-136]
Lloh840:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh841:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh842:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB17_206
; %bb.205:
	mov	x0, x19
	add	sp, sp, #1344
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
	tbz	x16, #62, Ltmp753
	brk	#0xc471
Ltmp753:
	b	_objc_autoreleaseReturnValue
LBB17_206:
	bl	___stack_chk_fail
LBB17_207:
Ltmp502:
	b	LBB17_214
LBB17_208:
Ltmp499:
	b	LBB17_214
LBB17_209:
Ltmp328:
	cmp	w1, #1
	b.ne	LBB17_217
; %bb.210:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB17_79
LBB17_211:
Ltmp509:
	cmp	w1, #1
	b.ne	LBB17_214
; %bb.212:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w26, #1                         ; =0x1
	b	LBB17_137
LBB17_213:
Ltmp538:
LBB17_214:
	cmp	w1, #1
	b.ne	LBB17_217
; %bb.215:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh843:
	adrp	x24, ___NSDictionary0__struct@GOTPAGE
Lloh844:
	ldr	x24, [x24, ___NSDictionary0__struct@GOTPAGEOFF]
	b	LBB17_163
LBB17_216:
Ltmp639:
LBB17_217:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpLdrGotLdr	Lloh515, Lloh516, Lloh517
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpLdr	Lloh522, Lloh523
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdrp	Lloh528, Lloh530
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpAdd	Lloh536, Lloh537
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpAdrp	Lloh533, Lloh534
	.loh AdrpLdr	Lloh531, Lloh532
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpAdrp	Lloh550, Lloh552
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpAdrp	Lloh548, Lloh550
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpAdrp	Lloh544, Lloh546
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpAdrp	Lloh542, Lloh544
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpAdrp	Lloh540, Lloh542
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpAdd	Lloh556, Lloh557
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpAdd	Lloh560, Lloh561
	.loh AdrpAdd	Lloh562, Lloh563
	.loh AdrpAdd	Lloh564, Lloh565
	.loh AdrpAdd	Lloh566, Lloh567
	.loh AdrpAdd	Lloh568, Lloh569
	.loh AdrpAdd	Lloh570, Lloh571
	.loh AdrpAdd	Lloh572, Lloh573
	.loh AdrpAdd	Lloh574, Lloh575
	.loh AdrpAdd	Lloh576, Lloh577
	.loh AdrpAdd	Lloh578, Lloh579
	.loh AdrpAdd	Lloh580, Lloh581
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpAdrp	Lloh584, Lloh585
	.loh AdrpAdd	Lloh582, Lloh583
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpLdr	Lloh595, Lloh596
	.loh AdrpAdrp	Lloh593, Lloh595
	.loh AdrpLdr	Lloh593, Lloh594
	.loh AdrpAdd	Lloh591, Lloh592
	.loh AdrpLdr	Lloh615, Lloh616
	.loh AdrpAdrp	Lloh613, Lloh615
	.loh AdrpLdr	Lloh613, Lloh614
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpLdr	Lloh605, Lloh606
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpAdd	Lloh601, Lloh602
	.loh AdrpAdd	Lloh599, Lloh600
	.loh AdrpAdd	Lloh597, Lloh598
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdd	Lloh617, Lloh618
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpAdd	Lloh621, Lloh622
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpAdd	Lloh625, Lloh626
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpAdd	Lloh629, Lloh630
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpAdd	Lloh635, Lloh636
	.loh AdrpLdr	Lloh641, Lloh642
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpLdr	Lloh645, Lloh646
	.loh AdrpAdd	Lloh643, Lloh644
	.loh AdrpLdr	Lloh649, Lloh650
	.loh AdrpAdd	Lloh647, Lloh648
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpAdd	Lloh651, Lloh652
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpAdrp	Lloh655, Lloh657
	.loh AdrpLdr	Lloh655, Lloh656
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpAdrp	Lloh661, Lloh663
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpAdd	Lloh659, Lloh660
	.loh AdrpLdr	Lloh667, Lloh668
	.loh AdrpAdd	Lloh665, Lloh666
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpLdr	Lloh675, Lloh676
	.loh AdrpAdd	Lloh673, Lloh674
	.loh AdrpLdr	Lloh679, Lloh680
	.loh AdrpAdd	Lloh677, Lloh678
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpAdd	Lloh683, Lloh684
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpAdd	Lloh685, Lloh686
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpAdd	Lloh691, Lloh692
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpAdd	Lloh703, Lloh704
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdrp	Lloh717, Lloh719
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpAdd	Lloh707, Lloh708
	.loh AdrpLdr	Lloh723, Lloh724
	.loh AdrpAdd	Lloh721, Lloh722
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpAdd	Lloh727, Lloh728
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpAdd	Lloh733, Lloh734
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpAdd	Lloh741, Lloh742
	.loh AdrpAdd	Lloh743, Lloh744
	.loh AdrpLdr	Lloh747, Lloh748
	.loh AdrpAdd	Lloh745, Lloh746
	.loh AdrpLdr	Lloh751, Lloh752
	.loh AdrpAdd	Lloh749, Lloh750
	.loh AdrpLdr	Lloh755, Lloh756
	.loh AdrpAdd	Lloh753, Lloh754
	.loh AdrpLdr	Lloh759, Lloh760
	.loh AdrpAdd	Lloh757, Lloh758
	.loh AdrpLdr	Lloh763, Lloh764
	.loh AdrpAdd	Lloh761, Lloh762
	.loh AdrpAdd	Lloh765, Lloh766
	.loh AdrpAdd	Lloh767, Lloh768
	.loh AdrpAdd	Lloh769, Lloh770
	.loh AdrpAdd	Lloh771, Lloh772
	.loh AdrpLdr	Lloh773, Lloh774
	.loh AdrpLdrGot	Lloh777, Lloh778
	.loh AdrpAdd	Lloh775, Lloh776
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpLdr	Lloh781, Lloh782
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpAdd	Lloh783, Lloh784
	.loh AdrpLdr	Lloh787, Lloh788
	.loh AdrpAdd	Lloh791, Lloh792
	.loh AdrpLdr	Lloh789, Lloh790
	.loh AdrpAdd	Lloh802, Lloh803
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpAdd	Lloh798, Lloh799
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpAdrp	Lloh795, Lloh796
	.loh AdrpAdd	Lloh793, Lloh794
	.loh AdrpAdd	Lloh804, Lloh805
	.loh AdrpAdd	Lloh806, Lloh807
	.loh AdrpAdd	Lloh808, Lloh809
	.loh AdrpAdd	Lloh814, Lloh815
	.loh AdrpAdd	Lloh812, Lloh813
	.loh AdrpAdd	Lloh810, Lloh811
	.loh AdrpLdr	Lloh818, Lloh819
	.loh AdrpAdd	Lloh816, Lloh817
	.loh AdrpLdr	Lloh820, Lloh821
	.loh AdrpAdd	Lloh828, Lloh829
	.loh AdrpLdr	Lloh826, Lloh827
	.loh AdrpAdrp	Lloh824, Lloh826
	.loh AdrpLdr	Lloh824, Lloh825
	.loh AdrpAdd	Lloh822, Lloh823
	.loh AdrpAdd	Lloh830, Lloh831
	.loh AdrpLdr	Lloh834, Lloh835
	.loh AdrpAdd	Lloh832, Lloh833
	.loh AdrpLdr	Lloh836, Lloh837
	.loh AdrpLdr	Lloh838, Lloh839
	.loh AdrpLdrGotLdr	Lloh840, Lloh841, Lloh842
	.loh AdrpLdrGot	Lloh843, Lloh844
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp326-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp327-Ltmp326                ;   Call between Ltmp326 and Ltmp327
	.uleb128 Ltmp328-Lfunc_begin9           ;     jumps to Ltmp328
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp327-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp329-Ltmp327                ;   Call between Ltmp327 and Ltmp329
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp329-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp496-Ltmp329                ;   Call between Ltmp329 and Ltmp496
	.uleb128 Ltmp639-Lfunc_begin9           ;     jumps to Ltmp639
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp497-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp498-Ltmp497                ;   Call between Ltmp497 and Ltmp498
	.uleb128 Ltmp499-Lfunc_begin9           ;     jumps to Ltmp499
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp500-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp501-Ltmp500                ;   Call between Ltmp500 and Ltmp501
	.uleb128 Ltmp502-Lfunc_begin9           ;     jumps to Ltmp502
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp501-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp503-Ltmp501                ;   Call between Ltmp501 and Ltmp503
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp503-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp508-Ltmp503                ;   Call between Ltmp503 and Ltmp508
	.uleb128 Ltmp509-Lfunc_begin9           ;     jumps to Ltmp509
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp510-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp511-Ltmp510                ;   Call between Ltmp510 and Ltmp511
	.uleb128 Ltmp639-Lfunc_begin9           ;     jumps to Ltmp639
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp512-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp537-Ltmp512                ;   Call between Ltmp512 and Ltmp537
	.uleb128 Ltmp538-Lfunc_begin9           ;     jumps to Ltmp538
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp539-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Ltmp638-Ltmp539                ;   Call between Ltmp539 and Ltmp638
	.uleb128 Ltmp639-Lfunc_begin9           ;     jumps to Ltmp639
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp638-Lfunc_begin9           ; >> Call Site 11 <<
	.uleb128 Lfunc_end9-Ltmp638             ;   Call between Ltmp638 and Lfunc_end9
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
Ltmp754:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp754
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_error
_sc_error:                              ; @sc_error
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
	bl	_objc_retain
Lloh845:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh846:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh847:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh848:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB18_2
; %bb.1:
	str	x19, [sp]
Lloh849:
	adrp	x0, l__unnamed_cfstring_.261@PAGE
Lloh850:
	add	x0, x0, l__unnamed_cfstring_.261@PAGEOFF
	bl	_rl_log
LBB18_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp755
	brk	#0xc471
Ltmp755:
	b	_objc_release
	.loh AdrpLdr	Lloh847, Lloh848
	.loh AdrpLdr	Lloh845, Lloh846
	.loh AdrpAdd	Lloh849, Lloh850
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_active_scene
_sc_active_scene:                       ; @sc_active_scene
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
Lloh851:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh852:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh853:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh854:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGE
Lloh855:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGEOFF]
Lloh856:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.264@PAGE
Lloh857:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.264@PAGEOFF]
Ltmp640:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp641:
; %bb.1:
Ltmp642:
	mov	x19, x0
Lloh858:
	adrp	x0, l__unnamed_cfstring_.267@PAGE
Lloh859:
	add	x0, x0, l__unnamed_cfstring_.267@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp643:
; %bb.2:
Ltmp644:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp645:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.277@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB19_26
; %bb.4:
Ltmp647:
Lloh860:
	adrp	x0, l__unnamed_cfstring_.267@PAGE
Lloh861:
	add	x0, x0, l__unnamed_cfstring_.267@PAGEOFF
	bl	_NSSelectorFromString
Ltmp648:
; %bb.5:
	mov	x2, x0
Lloh862:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh863:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
Ltmp649:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp650:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp652:
Lloh864:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh865:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp653:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB19_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh866:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh867:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGE
LBB19_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB19_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB19_10:                               ;   Parent Loop BB19_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB19_12
; %bb.11:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp655:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp656:
LBB19_12:                               ;   in Loop: Header=BB19_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp658:
	bl	_NSSelectorFromString
Ltmp659:
; %bb.13:                               ;   in Loop: Header=BB19_10 Depth=2
	cbz	x28, LBB19_21
; %bb.14:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp660:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp661:
; %bb.15:                               ;   in Loop: Header=BB19_10 Depth=2
	tbz	w0, #0, LBB19_21
; %bb.16:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp663:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp664:
; %bb.17:                               ;   in Loop: Header=BB19_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGEOFF]
Ltmp665:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp666:
; %bb.18:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp667:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp668:
; %bb.19:                               ;   in Loop: Header=BB19_10 Depth=2
	tbnz	w0, #0, LBB19_50
; %bb.20:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp670:
	mov	x0, x21
	bl	_objc_release
Ltmp671:
LBB19_21:                               ;   in Loop: Header=BB19_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB19_10
; %bb.22:                               ;   in Loop: Header=BB19_9 Depth=1
Ltmp672:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp673:
; %bb.23:                               ;   in Loop: Header=BB19_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB19_9
LBB19_24:
Ltmp675:
	mov	x0, x28
	bl	_objc_release
Ltmp676:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB19_26:
Ltmp677:
Lloh868:
	adrp	x0, l__unnamed_cfstring_.281@PAGE
Lloh869:
	add	x0, x0, l__unnamed_cfstring_.281@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp678:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh870:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.283@PAGE
Lloh871:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.283@PAGEOFF]
Ltmp680:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp681:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp682:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp683:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB19_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGE
LBB19_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB19_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh872:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh873:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
LBB19_32:                               ;   Parent Loop BB19_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB19_34
; %bb.33:                               ;   in Loop: Header=BB19_32 Depth=2
Ltmp685:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp686:
LBB19_34:                               ;   in Loop: Header=BB19_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGEOFF]
Ltmp687:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp688:
; %bb.35:                               ;   in Loop: Header=BB19_32 Depth=2
Ltmp689:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp690:
; %bb.36:                               ;   in Loop: Header=BB19_32 Depth=2
	tbz	w0, #0, LBB19_45
; %bb.37:                               ;   in Loop: Header=BB19_32 Depth=2
	cbz	x22, LBB19_40
; %bb.38:                               ;   in Loop: Header=BB19_32 Depth=2
Ltmp692:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp693:
; %bb.39:                               ;   in Loop: Header=BB19_32 Depth=2
	mov	x27, x0
	b	LBB19_41
LBB19_40:                               ;   in Loop: Header=BB19_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB19_41:                               ;   in Loop: Header=BB19_32 Depth=2
Ltmp694:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp695:
; %bb.42:                               ;   in Loop: Header=BB19_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB19_45
; %bb.43:                               ;   in Loop: Header=BB19_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp697:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp698:
; %bb.44:                               ;   in Loop: Header=BB19_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB19_45:                               ;   in Loop: Header=BB19_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB19_32
; %bb.46:                               ;   in Loop: Header=BB19_31 Depth=1
Ltmp699:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp700:
; %bb.47:                               ;   in Loop: Header=BB19_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB19_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB19_50
LBB19_49:
	mov	x21, #0                         ; =0x0
LBB19_50:
Ltmp702:
	mov	x0, x28
	bl	_objc_release
Ltmp703:
; %bb.51:
Ltmp704:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp705:
LBB19_52:
	ldur	x8, [x29, #-96]
Lloh874:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh875:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh876:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB19_54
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
	tbz	x16, #62, Ltmp756
	brk	#0xc471
Ltmp756:
	b	_objc_autoreleaseReturnValue
LBB19_54:
	bl	___stack_chk_fail
LBB19_55:
Ltmp654:
	b	LBB19_69
LBB19_56:
Ltmp679:
	b	LBB19_69
LBB19_57:
Ltmp674:
	b	LBB19_69
LBB19_58:
Ltmp651:
	b	LBB19_69
LBB19_59:
Ltmp684:
	b	LBB19_69
LBB19_60:
Ltmp646:
	b	LBB19_69
LBB19_61:
Ltmp701:
	b	LBB19_69
LBB19_62:
Ltmp657:
	b	LBB19_69
LBB19_63:
Ltmp669:
	b	LBB19_69
LBB19_64:
Ltmp662:
	b	LBB19_69
LBB19_65:
Ltmp706:
LBB19_66:
	bl	__Unwind_Resume
LBB19_67:
Ltmp696:
	b	LBB19_69
LBB19_68:
Ltmp691:
LBB19_69:
	cmp	w1, #1
	b.ne	LBB19_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB19_52
	.loh AdrpLdr	Lloh856, Lloh857
	.loh AdrpAdrp	Lloh854, Lloh856
	.loh AdrpLdr	Lloh854, Lloh855
	.loh AdrpLdrGotLdr	Lloh851, Lloh852, Lloh853
	.loh AdrpAdd	Lloh858, Lloh859
	.loh AdrpAdd	Lloh860, Lloh861
	.loh AdrpLdr	Lloh862, Lloh863
	.loh AdrpAdd	Lloh864, Lloh865
	.loh AdrpAdd	Lloh866, Lloh867
	.loh AdrpAdd	Lloh868, Lloh869
	.loh AdrpLdr	Lloh870, Lloh871
	.loh AdrpLdr	Lloh872, Lloh873
	.loh AdrpLdrGotLdr	Lloh874, Lloh875, Lloh876
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Ltmp640-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp645-Ltmp640                ;   Call between Ltmp640 and Ltmp645
	.uleb128 Ltmp646-Lfunc_begin10          ;     jumps to Ltmp646
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp647-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp650-Ltmp647                ;   Call between Ltmp647 and Ltmp650
	.uleb128 Ltmp651-Lfunc_begin10          ;     jumps to Ltmp651
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp652-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp653-Ltmp652                ;   Call between Ltmp652 and Ltmp653
	.uleb128 Ltmp654-Lfunc_begin10          ;     jumps to Ltmp654
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp655-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp656-Ltmp655                ;   Call between Ltmp655 and Ltmp656
	.uleb128 Ltmp657-Lfunc_begin10          ;     jumps to Ltmp657
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp658-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp661-Ltmp658                ;   Call between Ltmp658 and Ltmp661
	.uleb128 Ltmp662-Lfunc_begin10          ;     jumps to Ltmp662
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp663-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp668-Ltmp663                ;   Call between Ltmp663 and Ltmp668
	.uleb128 Ltmp669-Lfunc_begin10          ;     jumps to Ltmp669
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp670-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp671-Ltmp670                ;   Call between Ltmp670 and Ltmp671
	.uleb128 Ltmp706-Lfunc_begin10          ;     jumps to Ltmp706
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp672-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp673-Ltmp672                ;   Call between Ltmp672 and Ltmp673
	.uleb128 Ltmp674-Lfunc_begin10          ;     jumps to Ltmp674
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp675-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp676-Ltmp675                ;   Call between Ltmp675 and Ltmp676
	.uleb128 Ltmp706-Lfunc_begin10          ;     jumps to Ltmp706
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp677-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp678-Ltmp677                ;   Call between Ltmp677 and Ltmp678
	.uleb128 Ltmp679-Lfunc_begin10          ;     jumps to Ltmp679
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp680-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp683-Ltmp680                ;   Call between Ltmp680 and Ltmp683
	.uleb128 Ltmp684-Lfunc_begin10          ;     jumps to Ltmp684
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp685-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Ltmp690-Ltmp685                ;   Call between Ltmp685 and Ltmp690
	.uleb128 Ltmp691-Lfunc_begin10          ;     jumps to Ltmp691
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp692-Lfunc_begin10          ; >> Call Site 13 <<
	.uleb128 Ltmp695-Ltmp692                ;   Call between Ltmp692 and Ltmp695
	.uleb128 Ltmp696-Lfunc_begin10          ;     jumps to Ltmp696
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp695-Lfunc_begin10          ; >> Call Site 14 <<
	.uleb128 Ltmp697-Ltmp695                ;   Call between Ltmp695 and Ltmp697
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp697-Lfunc_begin10          ; >> Call Site 15 <<
	.uleb128 Ltmp698-Ltmp697                ;   Call between Ltmp697 and Ltmp698
	.uleb128 Ltmp706-Lfunc_begin10          ;     jumps to Ltmp706
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp699-Lfunc_begin10          ; >> Call Site 16 <<
	.uleb128 Ltmp700-Ltmp699                ;   Call between Ltmp699 and Ltmp700
	.uleb128 Ltmp701-Lfunc_begin10          ;     jumps to Ltmp701
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp702-Lfunc_begin10          ; >> Call Site 17 <<
	.uleb128 Ltmp705-Ltmp702                ;   Call between Ltmp702 and Ltmp705
	.uleb128 Ltmp706-Lfunc_begin10          ;     jumps to Ltmp706
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp705-Lfunc_begin10          ; >> Call Site 18 <<
	.uleb128 Lfunc_end10-Ltmp705            ;   Call between Ltmp705 and Lfunc_end10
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
Ltmp757:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp757
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_disable_interaction_recursive
_sc_disable_interaction_recursive:      ; @sc_disable_interaction_recursive
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
; %bb.0:
	pacibsp
	sub	sp, sp, #288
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
	mov	x20, x1
	mov	x19, x0
Lloh877:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh878:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh879:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB20_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB20_17
; %bb.2:
Lloh880:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh881:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
Ltmp707:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp708:
LBB20_3:
Lloh882:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.299@PAGE
Lloh883:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.299@PAGEOFF]
Ltmp710:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp711:
; %bb.4:
	mov	x21, x0
LBB20_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh884:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh885:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp713:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp714:
; %bb.6:
	mov	x23, x0
	cbz	x0, LBB20_15
; %bb.7:
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
LBB20_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_9 Depth 2
	mov	x25, #0                         ; =0x0
LBB20_9:                                ;   Parent Loop BB20_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB20_11
; %bb.10:                               ;   in Loop: Header=BB20_9 Depth=2
Ltmp715:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp716:
LBB20_11:                               ;   in Loop: Header=BB20_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp717:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp718:
; %bb.12:                               ;   in Loop: Header=BB20_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB20_9
; %bb.13:                               ;   in Loop: Header=BB20_8 Depth=1
Ltmp719:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp720:
; %bb.14:                               ;   in Loop: Header=BB20_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB20_8
LBB20_15:
Ltmp721:
	mov	x0, x21
	bl	_objc_release
Ltmp722:
; %bb.16:
Ltmp723:
	mov	x0, x21
	bl	_objc_release
Ltmp724:
LBB20_17:
Ltmp725:
	mov	x0, x19
	bl	_objc_release
Ltmp726:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh886:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh887:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh888:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB20_20
; %bb.19:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
LBB20_20:
	bl	___stack_chk_fail
LBB20_21:
Ltmp712:
	cmp	w1, #1
	b.ne	LBB20_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB20_5
LBB20_23:
Ltmp709:
	cbz	w1, LBB20_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB20_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB20_3
LBB20_26:
Ltmp727:
LBB20_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh877, Lloh878, Lloh879
	.loh AdrpLdr	Lloh880, Lloh881
	.loh AdrpLdr	Lloh882, Lloh883
	.loh AdrpLdr	Lloh884, Lloh885
	.loh AdrpLdrGotLdr	Lloh886, Lloh887, Lloh888
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table20:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp707-Lfunc_begin11          ;   Call between Lfunc_begin11 and Ltmp707
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp707-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp708-Ltmp707                ;   Call between Ltmp707 and Ltmp708
	.uleb128 Ltmp709-Lfunc_begin11          ;     jumps to Ltmp709
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp710-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp711-Ltmp710                ;   Call between Ltmp710 and Ltmp711
	.uleb128 Ltmp712-Lfunc_begin11          ;     jumps to Ltmp712
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp711-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp713-Ltmp711                ;   Call between Ltmp711 and Ltmp713
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp713-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp726-Ltmp713                ;   Call between Ltmp713 and Ltmp726
	.uleb128 Ltmp727-Lfunc_begin11          ;     jumps to Ltmp727
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp726-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Lfunc_end11-Ltmp726            ;   Call between Ltmp726 and Lfunc_end11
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
Ltmp758:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp758
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_probe_remote_hit_test
lCPI21_0:
	.quad	0x4069200000000000              ; double 201
lCPI21_1:
	.quad	0x407b500000000000              ; double 437
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_probe_remote_hit_test:              ; @sc_probe_remote_hit_test
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
	mov	x21, x1
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x19
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB21_5
; %bb.1:
Lloh889:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.287@PAGE
Lloh890:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.287@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB21_5
; %bb.2:
	bl	_rl_plain_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x23, _gBounds.2@PAGE
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
	fmov	d9, #1.00000000
	fcmp	d2, d9
	adrp	x24, _gBounds.3@PAGE
	b.le	LBB21_6
; %bb.3:
Lloh891:
	adrp	x8, _gBounds.0@PAGE
Lloh892:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh893:
	adrp	x8, _gBounds.1@PAGE
Lloh894:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp728:
	bl	_CGRectGetMidX
Ltmp729:
; %bb.4:
	mov.16b	v8, v0
	b	LBB21_7
LBB21_5:
Lloh895:
	adrp	x8, l__unnamed_cfstring_.314@PAGE
Lloh896:
	add	x8, x8, l__unnamed_cfstring_.314@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB21_17
LBB21_6:
Lloh897:
	adrp	x8, lCPI21_0@PAGE
Lloh898:
	ldr	d8, [x8, lCPI21_0@PAGEOFF]
LBB21_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB21_10
; %bb.8:
Lloh899:
	adrp	x8, _gBounds.0@PAGE
Lloh900:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh901:
	adrp	x8, _gBounds.1@PAGE
Lloh902:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp731:
	bl	_CGRectGetMidY
Ltmp732:
; %bb.9:
	mov.16b	v1, v0
	b	LBB21_11
LBB21_10:
Lloh903:
	adrp	x8, lCPI21_1@PAGE
Lloh904:
	ldr	d1, [x8, lCPI21_1@PAGEOFF]
LBB21_11:
Lloh905:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.315@PAGE
Lloh906:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.315@PAGEOFF]
Ltmp733:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp734:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB21_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh907:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh908:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh909:
	adrp	x9, l_.str.325@PAGE
Lloh910:
	add	x9, x9, l_.str.325@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh911:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh912:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	str	x9, [sp]
Lloh913:
	adrp	x2, l__unnamed_cfstring_.324@PAGE
Lloh914:
	add	x2, x2, l__unnamed_cfstring_.324@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	mov	w21, #0                         ; =0x0
	b	LBB21_16
LBB21_14:
Lloh915:
	adrp	x8, l__unnamed_cfstring_.321@PAGE
Lloh916:
	add	x8, x8, l__unnamed_cfstring_.321@PAGEOFF
	str	x8, [x21]
LBB21_15:
	mov	w21, #1                         ; =0x1
LBB21_16:
	mov	x0, x22
	bl	_objc_release
LBB21_17:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB21_18:
Ltmp730:
	b	LBB21_20
LBB21_19:
Ltmp735:
LBB21_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB21_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh917:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh918:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh919:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh920:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp736:
	str	x23, [sp]
Lloh921:
	adrp	x2, l__unnamed_cfstring_.318@PAGE
Lloh922:
	add	x2, x2, l__unnamed_cfstring_.318@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp737:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB21_15
LBB21_23:
Ltmp738:
	mov	x23, x0
	bl	_objc_end_catch
LBB21_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh889, Lloh890
	.loh AdrpLdr	Lloh893, Lloh894
	.loh AdrpAdrp	Lloh891, Lloh893
	.loh AdrpLdr	Lloh891, Lloh892
	.loh AdrpAdd	Lloh895, Lloh896
	.loh AdrpLdr	Lloh897, Lloh898
	.loh AdrpLdr	Lloh901, Lloh902
	.loh AdrpAdrp	Lloh899, Lloh901
	.loh AdrpLdr	Lloh899, Lloh900
	.loh AdrpLdr	Lloh903, Lloh904
	.loh AdrpLdr	Lloh905, Lloh906
	.loh AdrpAdd	Lloh913, Lloh914
	.loh AdrpLdr	Lloh911, Lloh912
	.loh AdrpAdd	Lloh909, Lloh910
	.loh AdrpLdr	Lloh907, Lloh908
	.loh AdrpAdd	Lloh915, Lloh916
	.loh AdrpAdd	Lloh921, Lloh922
	.loh AdrpLdr	Lloh919, Lloh920
	.loh AdrpAdrp	Lloh917, Lloh919
	.loh AdrpLdr	Lloh917, Lloh918
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Lfunc_begin12-Lfunc_begin12    ; >> Call Site 1 <<
	.uleb128 Ltmp728-Lfunc_begin12          ;   Call between Lfunc_begin12 and Ltmp728
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp728-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp729-Ltmp728                ;   Call between Ltmp728 and Ltmp729
	.uleb128 Ltmp730-Lfunc_begin12          ;     jumps to Ltmp730
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp731-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp734-Ltmp731                ;   Call between Ltmp731 and Ltmp734
	.uleb128 Ltmp735-Lfunc_begin12          ;     jumps to Ltmp735
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp734-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp736-Ltmp734                ;   Call between Ltmp734 and Ltmp736
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp736-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp737-Ltmp736                ;   Call between Ltmp736 and Ltmp737
	.uleb128 Ltmp738-Lfunc_begin12          ;     jumps to Ltmp738
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp737-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Lfunc_end12-Ltmp737            ;   Call between Ltmp737 and Lfunc_end12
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
Ltmp759:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp759
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ScriptCanvasWindow"
__OBJC_METACLASS_RO_$_ScriptCanvasWindow:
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
	.globl	_OBJC_METACLASS_$_ScriptCanvasWindow ; @"OBJC_METACLASS_$_ScriptCanvasWindow"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ScriptCanvasWindow:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ScriptCanvasWindow@AUTH(da,25080,addr)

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
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ScriptCanvasWindow"
__OBJC_$_INSTANCE_METHODS_ScriptCanvasWindow:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ScriptCanvasWindow hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[ScriptCanvasWindow pointInside:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ScriptCanvasWindow"
__OBJC_CLASS_RO_$_ScriptCanvasWindow:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ScriptCanvasWindow@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ScriptCanvasWindow ; @"OBJC_CLASS_$_ScriptCanvasWindow"
	.p2align	3, 0x0
_OBJC_CLASS_$_ScriptCanvasWindow:
	.quad	_OBJC_METACLASS_$_ScriptCanvasWindow@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ScriptCanvasWindow@AUTH(da,25080,addr)

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.3:                   ; @OBJC_CLASS_NAME_.3
	.asciz	"ScriptCanvasRootView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ScriptCanvasRootView"
__OBJC_METACLASS_RO_$_ScriptCanvasRootView:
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
	.globl	_OBJC_METACLASS_$_ScriptCanvasRootView ; @"OBJC_METACLASS_$_ScriptCanvasRootView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ScriptCanvasRootView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ScriptCanvasRootView@AUTH(da,25080,addr)

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ScriptCanvasRootView"
__OBJC_$_INSTANCE_METHODS_ScriptCanvasRootView:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ScriptCanvasRootView hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[ScriptCanvasRootView pointInside:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ScriptCanvasRootView"
__OBJC_CLASS_RO_$_ScriptCanvasRootView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.3
	.quad	__OBJC_$_INSTANCE_METHODS_ScriptCanvasRootView@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ScriptCanvasRootView ; @"OBJC_CLASS_$_ScriptCanvasRootView"
	.p2align	3, 0x0
_OBJC_CLASS_$_ScriptCanvasRootView:
	.quad	_OBJC_METACLASS_$_ScriptCanvasRootView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ScriptCanvasRootView@AUTH(da,25080,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_.5

.zerofill __DATA,__bss,_gOwner,8,3      ; @gOwner
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.7:                               ; @.str.7
	.asciz	"not injected: tap Inject on the Log tab first"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.8
l__unnamed_cfstring_.8:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.7
	.quad	45                              ; 0x2d

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"overlay window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.11
l__unnamed_cfstring_.11:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.10
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gShown,1,0      ; @gShown
.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

.zerofill __DATA,__bss,_gWebView,8,3    ; @gWebView
	.section	__TEXT,__cstring,cstring_literals
l_.str.15:                              ; @.str.15
	.asciz	"canvas setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.16
l__unnamed_cfstring_.16:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.15
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gCustomHTML,8,3 ; @gCustomHTML
.zerofill __DATA,__bss,_gFps,8,3        ; @gFps
.zerofill __DATA,__bss,_gDrawMs,8,3     ; @gDrawMs
.zerofill __DATA,__bss,_gOpsCount,4,2   ; @gOpsCount
.zerofill __DATA,__bss,_gRenderRot,4,2  ; @gRenderRot
	.section	__TEXT,__cstring,cstring_literals
l_.str.18:                              ; @.str.18
	.asciz	"overlay is not shown (call overlay.show first)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.19
l__unnamed_cfstring_.19:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.18
	.quad	46                              ; 0x2e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__cstring,cstring_literals
l_.str.23:                              ; @.str.23
	.asciz	"scene is empty"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.24
l__unnamed_cfstring_.24:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.23
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gDropped,8,3    ; @gDropped
	.section	__TEXT,__cstring,cstring_literals
l_.str.26:                              ; @.str.26
	.asciz	"scene too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.27
l__unnamed_cfstring_.27:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.26
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gLastDropReason,8,3 ; @gLastDropReason
	.section	__TEXT,__cstring,cstring_literals
l_.str.29:                              ; @.str.29
	.asciz	"scene too large (%lu bytes > %u)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.30
l__unnamed_cfstring_.30:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.29
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

.zerofill __DATA,__bss,_gPushes,8,3     ; @gPushes
.zerofill __DATA,__bss,_gSendEwmaMs,8,3 ; @gSendEwmaMs
.zerofill __DATA,__bss,_gLastSendAt,8,3 ; @gLastSendAt
.zerofill __DATA,__bss,_gProbeSends,8,3 ; @gProbeSends
.zerofill __DATA,__bss,_gBackpressureDrops,8,3 ; @gBackpressureDrops
.zerofill __DATA,__bss,_gBackpressured,1,0 ; @gBackpressured
.zerofill __DATA,__bss,_gLastDropAt,8,3 ; @gLastDropAt
	.section	__TEXT,__cstring,cstring_literals
l_.str.34:                              ; @.str.34
	.asciz	"renderer backpressure"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.35
l__unnamed_cfstring_.35:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.34
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.37:                              ; @.str.37
	.asciz	"dropped: renderer backpressure (ewma=%.1fms max=%.0fms)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.38
l__unnamed_cfstring_.38:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.37
	.quad	55                              ; 0x37

	.section	__TEXT,__cstring,cstring_literals
l_.str.40:                              ; @.str.40
	.asciz	"window.__frame(%@);"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.41
l__unnamed_cfstring_.41:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.40
	.quad	19                              ; 0x13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"evaluateJavaScript:completionHandler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

	.section	__TEXT,__cstring,cstring_literals
l_.str.45:                              ; @.str.45
	.asciz	"evaluateJavaScript: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.46
l__unnamed_cfstring_.46:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.45
	.quad	22                              ; 0x16

.zerofill __DATA,__bss,_gLastSendMs,8,3 ; @gLastSendMs
.zerofill __DATA,__bss,_gLastBytes,8,3  ; @gLastBytes
	.section	__TEXT,__cstring,cstring_literals
l_.str.48:                              ; @.str.48
	.asciz	"HTML too large (max 512 KiB)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.49
l__unnamed_cfstring_.49:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.48
	.quad	28                              ; 0x1c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"loadHTMLString:baseURL:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

.zerofill __DATA,__bss,_gTitleSeen,1,0  ; @gTitleSeen
.zerofill __DATA,__bss,_gTitleReady,1,0 ; @gTitleReady
.zerofill __DATA,__bss,_gTitleLast,8,3  ; @gTitleLast
.zerofill __DATA,__bss,_gLastTitleChange,8,3 ; @gLastTitleChange
	.section	__TEXT,__cstring,cstring_literals
l_.str.53:                              ; @.str.53
	.asciz	"loadHTMLString: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.54
l__unnamed_cfstring_.54:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.53
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.56:                              ; @.str.56
	.asciz	"script too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.57
l__unnamed_cfstring_.57:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.56
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.58:               ; @OBJC_METH_VAR_NAME_.58
	.asciz	"title"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.59
_OBJC_SELECTOR_REFERENCES_.59:
	.quad	l_OBJC_METH_VAR_NAME_.58

	.section	__TEXT,__cstring,cstring_literals
l_.str.61:                              ; @.str.61
	.asciz	"deviceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.62
l__unnamed_cfstring_.62:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.61
	.quad	17                              ; 0x11

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.63"
_OBJC_CLASSLIST_REFERENCES_$_.63:
	.quad	_OBJC_CLASS_$_NSNumber

.zerofill __DATA,__bss,_gDevOrientRaw,4,2 ; @gDevOrientRaw
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__cstring,cstring_literals
l_.str.67:                              ; @.str.67
	.asciz	"statusBarOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.68
l__unnamed_cfstring_.68:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.67
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gStatusBarOrientRaw,4,2 ; @gStatusBarOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.70:                              ; @.str.70
	.asciz	"sceneOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.71
l__unnamed_cfstring_.71:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.70
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gSceneOrientRaw,4,2 ; @gSceneOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.73:                              ; @.str.73
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.74
l__unnamed_cfstring_.74:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.73
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_gActiveOrientRaw,4,2 ; @gActiveOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.76:                              ; @.str.76
	.asciz	"fbsOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.77
l__unnamed_cfstring_.77:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.76
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gFbsOrientRaw,4,2 ; @gFbsOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.82:                              ; @.str.82
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.83
l__unnamed_cfstring_.83:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.82
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.85:                              ; @.str.85
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.86
l__unnamed_cfstring_.86:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.85
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.87:               ; @OBJC_METH_VAR_NAME_.87
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.88
_OBJC_SELECTOR_REFERENCES_.88:
	.quad	l_OBJC_METH_VAR_NAME_.87

	.section	__TEXT,__cstring,cstring_literals
l_.str.90:                              ; @.str.90
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.91
l__unnamed_cfstring_.91:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.90
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.93:                              ; @.str.93
	.asciz	"logicalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.94
l__unnamed_cfstring_.94:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.93
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.96:                              ; @.str.96
	.asciz	"logicalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.97
l__unnamed_cfstring_.97:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.96
	.quad	13                              ; 0xd

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.98"
_OBJC_CLASSLIST_REFERENCES_$_.98:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.99:               ; @OBJC_METH_VAR_NAME_.99
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.100
_OBJC_SELECTOR_REFERENCES_.100:
	.quad	l_OBJC_METH_VAR_NAME_.99

	.section	__TEXT,__cstring,cstring_literals
l_.str.102:                             ; @.str.102
	.asciz	"shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.103
l__unnamed_cfstring_.103:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.102
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.105:                             ; @.str.105
	.asciz	"ready"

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
	.asciz	"titleSeen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.109
l__unnamed_cfstring_.109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.108
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"htmlMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"custom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"default"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.120:                             ; @.str.120
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.121
l__unnamed_cfstring_.121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.120
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.123:                             ; @.str.123
	.asciz	"title"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.124
l__unnamed_cfstring_.124:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.123
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.126:                             ; @.str.126
	.asciz	"fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.127
l__unnamed_cfstring_.127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.126
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.132:                             ; @.str.132
	.asciz	"ops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.133
l__unnamed_cfstring_.133:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.132
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"renderRotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.asciz	"viewport"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.139
l__unnamed_cfstring_.139:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.138
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.141:                             ; @.str.141
	.asciz	"innerWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gViewW,8,3      ; @gViewW
	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"innerHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gViewH,8,3      ; @gViewH
	.section	__TEXT,__cstring,cstring_literals
l_.str.147:                             ; @.str.147
	.asciz	"dpr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.148
l__unnamed_cfstring_.148:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.147
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDpr,8,3        ; @gDpr
	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"visualViewportOffsetTop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	23                              ; 0x17

.zerofill __DATA,__bss,_gOffTop,8,3     ; @gOffTop
	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"visualViewportOffsetLeft"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	24                              ; 0x18

.zerofill __DATA,__bss,_gOffLeft,8,3    ; @gOffLeft
	.section	__TEXT,__cstring,cstring_literals
l_.str.156:                             ; @.str.156
	.asciz	"visualViewportHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.157
l__unnamed_cfstring_.157:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.156
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gVH,8,3         ; @gVH
	.section	__TEXT,__cstring,cstring_literals
l_.str.159:                             ; @.str.159
	.asciz	"pushes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.160
l__unnamed_cfstring_.160:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.159
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.161:              ; @OBJC_METH_VAR_NAME_.161
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.162
_OBJC_SELECTOR_REFERENCES_.162:
	.quad	l_OBJC_METH_VAR_NAME_.161

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.167:                             ; @.str.167
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.168
l__unnamed_cfstring_.168:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.167
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"last_send_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"last_send_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.175:                             ; @.str.175
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.175
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"last_drop_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.178
l__unnamed_cfstring_.178:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.177
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.180:                             ; @.str.180
	.asciz	"last_drop_reason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.181
l__unnamed_cfstring_.181:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.180
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"backpressured"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.184
l__unnamed_cfstring_.184:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.183
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"probe_sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.187
l__unnamed_cfstring_.187:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.186
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"backpressure_drops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.190
l__unnamed_cfstring_.190:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.189
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"max_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4054000000000000              ; double 80

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"probe_interval_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	17                              ; 0x11

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.198
l__unnamed_nsconstantdoublenumber_.198:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4087700000000000              ; double 750

	.section	__TEXT,__cstring,cstring_literals
l_.str.200:                             ; @.str.200
	.asciz	"last_scene_bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.201
l__unnamed_cfstring_.201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.200
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.202:              ; @OBJC_METH_VAR_NAME_.202
	.asciz	"numberWithLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.203
_OBJC_SELECTOR_REFERENCES_.203:
	.quad	l_OBJC_METH_VAR_NAME_.202

	.section	__TEXT,__cstring,cstring_literals
l_.str.205:                             ; @.str.205
	.asciz	"title_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.206
l__unnamed_cfstring_.206:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.205
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.208:                             ; @.str.208
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.209
l__unnamed_cfstring_.209:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.208
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.211:                             ; @.str.211
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.212
l__unnamed_cfstring_.212:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.211
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.214:                             ; @.str.214
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.215
l__unnamed_cfstring_.215:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.214
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gWinRemoteClass,8,3 ; @gWinRemoteClass
.zerofill __DATA,__bss,_gWinHitTestTarget,8,3 ; @gWinHitTestTarget
.zerofill __DATA,__bss,_gWinIsPassive,1,0 ; @gWinIsPassive
.zerofill __DATA,__bss,_gWinForcedHitTestNil,1,0 ; @gWinForcedHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.220:                             ; @.str.220
	.asciz	"AXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.221
l__unnamed_cfstring_.221:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.220
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.222:              ; @OBJC_METH_VAR_NAME_.222
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.223
_OBJC_SELECTOR_REFERENCES_.223:
	.quad	l_OBJC_METH_VAR_NAME_.222

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.224:              ; @OBJC_METH_VAR_NAME_.224
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.225
_OBJC_SELECTOR_REFERENCES_.225:
	.quad	l_OBJC_METH_VAR_NAME_.224

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.226"
_OBJC_CLASSLIST_REFERENCES_$_.226:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.227:              ; @OBJC_METH_VAR_NAME_.227
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.228
_OBJC_SELECTOR_REFERENCES_.228:
	.quad	l_OBJC_METH_VAR_NAME_.227

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.229:              ; @OBJC_METH_VAR_NAME_.229
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.230
_OBJC_SELECTOR_REFERENCES_.230:
	.quad	l_OBJC_METH_VAR_NAME_.229

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.231:              ; @OBJC_METH_VAR_NAME_.231
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.232
_OBJC_SELECTOR_REFERENCES_.232:
	.quad	l_OBJC_METH_VAR_NAME_.231

	.section	__TEXT,__cstring,cstring_literals
l_.str.234:                             ; @.str.234
	.asciz	"[scriptcanvas] AXUIPassiveWindow creation failed: %@; using ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.235
l__unnamed_cfstring_.235:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.234
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.236"
_OBJC_CLASSLIST_REFERENCES_$_.236:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.237"
_OBJC_CLASSLIST_REFERENCES_$_.237:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.239
_OBJC_SELECTOR_REFERENCES_.239:
	.quad	l_OBJC_METH_VAR_NAME_.238

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.240:              ; @OBJC_METH_VAR_NAME_.240
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.241
_OBJC_SELECTOR_REFERENCES_.241:
	.quad	l_OBJC_METH_VAR_NAME_.240

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.242:              ; @OBJC_METH_VAR_NAME_.242
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.243
_OBJC_SELECTOR_REFERENCES_.243:
	.quad	l_OBJC_METH_VAR_NAME_.242

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.244:              ; @OBJC_METH_VAR_NAME_.244
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.245
_OBJC_SELECTOR_REFERENCES_.245:
	.quad	l_OBJC_METH_VAR_NAME_.244

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.247
_OBJC_SELECTOR_REFERENCES_.247:
	.quad	l_OBJC_METH_VAR_NAME_.246

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.248"
_OBJC_CLASSLIST_REFERENCES_$_.248:
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.250:                             ; @.str.250
	.asciz	"overlay root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.251
l__unnamed_cfstring_.251:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.250
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.252:              ; @OBJC_METH_VAR_NAME_.252
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.253
_OBJC_SELECTOR_REFERENCES_.253:
	.quad	l_OBJC_METH_VAR_NAME_.252

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.254:              ; @OBJC_METH_VAR_NAME_.254
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.255
_OBJC_SELECTOR_REFERENCES_.255:
	.quad	l_OBJC_METH_VAR_NAME_.254

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__TEXT,__cstring,cstring_literals
l_.str.257:                             ; @.str.257
	.asciz	"overlay window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.258
l__unnamed_cfstring_.258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.257
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"[scriptcanvas] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	24                              ; 0x18

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.262"
_OBJC_CLASSLIST_REFERENCES_$_.262:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.263:              ; @OBJC_METH_VAR_NAME_.263
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.264
_OBJC_SELECTOR_REFERENCES_.264:
	.quad	l_OBJC_METH_VAR_NAME_.263

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.269
_OBJC_SELECTOR_REFERENCES_.269:
	.quad	l_OBJC_METH_VAR_NAME_.268

	.section	__TEXT,__cstring,cstring_literals
l_.str.271:                             ; @.str.271
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.272
l__unnamed_cfstring_.272:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.271
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.274:                             ; @.str.274
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.275
l__unnamed_cfstring_.275:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.274
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.272
	.quad	l__unnamed_cfstring_.275

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.278"
_OBJC_CLASSLIST_REFERENCES_$_.278:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.280:                             ; @.str.280
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.281
l__unnamed_cfstring_.281:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.280
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.282:              ; @OBJC_METH_VAR_NAME_.282
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.283
_OBJC_SELECTOR_REFERENCES_.283:
	.quad	l_OBJC_METH_VAR_NAME_.282

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.284:              ; @OBJC_METH_VAR_NAME_.284
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.285
_OBJC_SELECTOR_REFERENCES_.285:
	.quad	l_OBJC_METH_VAR_NAME_.284

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.286:              ; @OBJC_METH_VAR_NAME_.286
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.287
_OBJC_SELECTOR_REFERENCES_.287:
	.quad	l_OBJC_METH_VAR_NAME_.286

	.section	__TEXT,__cstring,cstring_literals
l_.str.288:                             ; @.str.288
	.asciz	"object_getClass"

l_.str.289:                             ; @.str.289
	.asciz	"sched_yield"

l_.str.290:                             ; @.str.290
	.asciz	"hitTest:withEvent:"

l_.str.291:                             ; @.str.291
	.asciz	"pointInside:withEvent:"

l_.str.292:                             ; @.str.292
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.293:                             ; @.str.293
	.asciz	"class_replaceMethod"

l_.str.294:                             ; @.str.294
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.296:                             ; @.str.296
	.asciz	"[scriptcanvas] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.297
l__unnamed_cfstring_.297:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.296
	.quad	104                             ; 0x68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.298:              ; @OBJC_METH_VAR_NAME_.298
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.299
_OBJC_SELECTOR_REFERENCES_.299:
	.quad	l_OBJC_METH_VAR_NAME_.298

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.300:                             ; @.str.300
	.asciz	"class_getName"

l_.str.301:                             ; @.str.301
	.asciz	"class_getInstanceMethod"

l_.str.302:                             ; @.str.302
	.asciz	"method_getImplementation"

l_.str.303:                             ; @.str.303
	.asciz	"UIWindow"

l_.str.304:                             ; @.str.304
	.asciz	"class_getInstanceVariable"

l_.str.305:                             ; @.str.305
	.asciz	"_ignoresHitTest"

l_.str.307:                             ; @.str.307
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.308
l__unnamed_cfstring_.308:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.307
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.310:                             ; @.str.310
	.asciz	"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.311
l__unnamed_cfstring_.311:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.310
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.313:                             ; @.str.313
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.314
l__unnamed_cfstring_.314:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.313
	.quad	9                               ; 0x9

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.315
_OBJC_SELECTOR_REFERENCES_.315:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.317:                             ; @.str.317
	.asciz	"probe-exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.318
l__unnamed_cfstring_.318:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.317
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.320:                             ; @.str.320
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.321
l__unnamed_cfstring_.321:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.320
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.323:                             ; @.str.323
	.asciz	"%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.324
l__unnamed_cfstring_.324:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.323
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.325:                             ; @.str.325
	.asciz	"?"

l_.str.327:                             ; @.str.327
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.328
l__unnamed_cfstring_.328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.327
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.330:                             ; @.str.330
	.asciz	"WKWebView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.331
l__unnamed_cfstring_.331:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.330
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.333:                             ; @.str.333
	.asciz	"WKWebViewConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.334
l__unnamed_cfstring_.334:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.333
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
	.asciz	"dlopen"

l_.str.336:                             ; @.str.336
	.asciz	"/System/Library/Frameworks/WebKit.framework/WebKit"

l_.str.338:                             ; @.str.338
	.asciz	"[scriptcanvas] WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.339
l__unnamed_cfstring_.339:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.338
	.quad	105                             ; 0x69

	.section	__TEXT,__cstring,cstring_literals
l_.str.340:                             ; @.str.340
	.asciz	"yes"

l_.str.341:                             ; @.str.341
	.asciz	"no"

l_.str.343:                             ; @.str.343
	.asciz	"WKWebView is not available in SpringBoard (WebKit could not be loaded)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.344
l__unnamed_cfstring_.344:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.343
	.quad	70                              ; 0x46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.345:              ; @OBJC_METH_VAR_NAME_.345
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.346
_OBJC_SELECTOR_REFERENCES_.346:
	.quad	l_OBJC_METH_VAR_NAME_.345

	.section	__TEXT,__cstring,cstring_literals
l_.str.348:                             ; @.str.348
	.asciz	"WKWebViewConfiguration could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.349
l__unnamed_cfstring_.349:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.348
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.350:              ; @OBJC_METH_VAR_NAME_.350
	.asciz	"initWithFrame:configuration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.351
_OBJC_SELECTOR_REFERENCES_.351:
	.quad	l_OBJC_METH_VAR_NAME_.350

	.section	__TEXT,__cstring,cstring_literals
l_.str.353:                             ; @.str.353
	.asciz	"WKWebView -initWithFrame:configuration: returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.354
l__unnamed_cfstring_.354:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.353
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.355:              ; @OBJC_METH_VAR_NAME_.355
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.356
_OBJC_SELECTOR_REFERENCES_.356:
	.quad	l_OBJC_METH_VAR_NAME_.355

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.357:              ; @OBJC_METH_VAR_NAME_.357
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.358
_OBJC_SELECTOR_REFERENCES_.358:
	.quad	l_OBJC_METH_VAR_NAME_.357

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.359:              ; @OBJC_METH_VAR_NAME_.359
	.asciz	"setScrollEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.360
_OBJC_SELECTOR_REFERENCES_.360:
	.quad	l_OBJC_METH_VAR_NAME_.359

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.361:              ; @OBJC_METH_VAR_NAME_.361
	.asciz	"panGestureRecognizer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.362
_OBJC_SELECTOR_REFERENCES_.362:
	.quad	l_OBJC_METH_VAR_NAME_.361

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.363:              ; @OBJC_METH_VAR_NAME_.363
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.364
_OBJC_SELECTOR_REFERENCES_.364:
	.quad	l_OBJC_METH_VAR_NAME_.363

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"setBounces:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.366
_OBJC_SELECTOR_REFERENCES_.366:
	.quad	l_OBJC_METH_VAR_NAME_.365

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"setContentInsetAdjustmentBehavior:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"setContentInset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"setScrollIndicatorInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.372
_OBJC_SELECTOR_REFERENCES_.372:
	.quad	l_OBJC_METH_VAR_NAME_.371

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.373:              ; @OBJC_METH_VAR_NAME_.373
	.asciz	"setInsetsLayoutMarginsFromSafeArea:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.374
_OBJC_SELECTOR_REFERENCES_.374:
	.quad	l_OBJC_METH_VAR_NAME_.373

	.section	__TEXT,__cstring,cstring_literals
l_.str.376:                             ; @.str.376
	.asciz	"[scriptcanvas] scrollView setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.377
l__unnamed_cfstring_.377:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.376
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gWebViewRemote,8,3 ; @gWebViewRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.379:                             ; @.str.379
	.asciz	"[scriptcanvas] WKWebView created id=0x%llx bounds=%.0fx%.0f html=%s chars"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.380
l__unnamed_cfstring_.380:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.379
	.quad	73                              ; 0x49

	.section	__TEXT,__cstring,cstring_literals
l_.str.381:                             ; @.str.381
	.asciz	"custom"

l_.str.382:                             ; @.str.382
	.asciz	"default"

l_.str.384:                             ; @.str.384
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.385
l__unnamed_cfstring_.385:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.384
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.386:              ; @OBJC_METH_VAR_NAME_.386
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.387
_OBJC_SELECTOR_REFERENCES_.387:
	.quad	l_OBJC_METH_VAR_NAME_.386

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.388"
_OBJC_CLASSLIST_REFERENCES_$_.388:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.389:              ; @OBJC_METH_VAR_NAME_.389
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.390
_OBJC_SELECTOR_REFERENCES_.390:
	.quad	l_OBJC_METH_VAR_NAME_.389

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.391:              ; @OBJC_METH_VAR_NAME_.391
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.392
_OBJC_SELECTOR_REFERENCES_.392:
	.quad	l_OBJC_METH_VAR_NAME_.391

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.393:              ; @OBJC_METH_VAR_NAME_.393
	.asciz	"orientation"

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

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.405:                             ; @.str.405
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.406
l__unnamed_cfstring_.406:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.405
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.408:                             ; @.str.408
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.409
l__unnamed_cfstring_.409:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.408
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.411:                             ; @.str.411
	.asciz	"device"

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
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.417:                             ; @.str.417
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.418
l__unnamed_cfstring_.418:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.417
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.420:                             ; @.str.420
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.421
l__unnamed_cfstring_.421:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.420
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.423:                             ; @.str.423
	.asciz	"[scriptcanvas] WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.424
l__unnamed_cfstring_.424:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.423
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.425:              ; @OBJC_METH_VAR_NAME_.425
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.426
_OBJC_SELECTOR_REFERENCES_.426:
	.quad	l_OBJC_METH_VAR_NAME_.425

	.section	__TEXT,__cstring,cstring_literals
l_.str.428:                             ; @.str.428
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.429
l__unnamed_cfstring_.429:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.428
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.430:              ; @OBJC_METH_VAR_NAME_.430
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.431
_OBJC_SELECTOR_REFERENCES_.431:
	.quad	l_OBJC_METH_VAR_NAME_.430

	.section	__TEXT,__cstring,cstring_literals
l_.str.433:                             ; @.str.433
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.434
l__unnamed_cfstring_.434:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.433
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.435:              ; @OBJC_METH_VAR_NAME_.435
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.436
_OBJC_SELECTOR_REFERENCES_.436:
	.quad	l_OBJC_METH_VAR_NAME_.435

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.437:              ; @OBJC_METH_VAR_NAME_.437
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.438
_OBJC_SELECTOR_REFERENCES_.438:
	.quad	l_OBJC_METH_VAR_NAME_.437

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.439"
_OBJC_CLASSLIST_REFERENCES_$_.439:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.440:              ; @OBJC_METH_VAR_NAME_.440
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.441
_OBJC_SELECTOR_REFERENCES_.441:
	.quad	l_OBJC_METH_VAR_NAME_.440

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.442:              ; @OBJC_METH_VAR_NAME_.442
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.443
_OBJC_SELECTOR_REFERENCES_.443:
	.quad	l_OBJC_METH_VAR_NAME_.442

	.section	__TEXT,__cstring,cstring_literals
l_.str.445:                             ; @.str.445
	.asciz	"rdy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.446
l__unnamed_cfstring_.446:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.445
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.447:              ; @OBJC_METH_VAR_NAME_.447
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.448
_OBJC_SELECTOR_REFERENCES_.448:
	.quad	l_OBJC_METH_VAR_NAME_.447

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.449:              ; @OBJC_METH_VAR_NAME_.449
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.450
_OBJC_SELECTOR_REFERENCES_.450:
	.quad	l_OBJC_METH_VAR_NAME_.449

	.section	__TEXT,__cstring,cstring_literals
l_.str.452:                             ; @.str.452
	.asciz	"draw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.453
l__unnamed_cfstring_.453:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.452
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.454:              ; @OBJC_METH_VAR_NAME_.454
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.455
_OBJC_SELECTOR_REFERENCES_.455:
	.quad	l_OBJC_METH_VAR_NAME_.454

	.section	__TEXT,__cstring,cstring_literals
l_.str.457:                             ; @.str.457
	.asciz	"rot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.458
l__unnamed_cfstring_.458:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.457
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.460:                             ; @.str.460
	.asciz	"vw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.461
l__unnamed_cfstring_.461:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.460
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.463:                             ; @.str.463
	.asciz	"vh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.464
l__unnamed_cfstring_.464:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.463
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.466:                             ; @.str.466
	.asciz	"vvo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.467
l__unnamed_cfstring_.467:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.466
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.469:                             ; @.str.469
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.470
l__unnamed_cfstring_.470:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.469
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.472:                             ; @.str.472
	.asciz	"vvh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.473
l__unnamed_cfstring_.473:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.472
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.475:                             ; @.str.475
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.476
l__unnamed_cfstring_.476:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.475
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.478:                             ; @.str.478
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.479
l__unnamed_cfstring_.479:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.478
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.481:                             ; @.str.481
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.482
l__unnamed_cfstring_.482:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.481
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.484:                             ; @.str.484
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.485
l__unnamed_cfstring_.485:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.484
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.487:                             ; @.str.487
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.488
l__unnamed_cfstring_.488:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.487
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.490:                             ; @.str.490
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.491
l__unnamed_cfstring_.491:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.490
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.493:                             ; @.str.493
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.494
l__unnamed_cfstring_.494:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.493
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.496:                             ; @.str.496
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.497
l__unnamed_cfstring_.497:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.496
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.499:                             ; @.str.499
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.500
l__unnamed_cfstring_.500:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.499
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.502:                             ; @.str.502
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.503
l__unnamed_cfstring_.503:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.502
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.505:                             ; @.str.505
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.506
l__unnamed_cfstring_.506:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.505
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.507:              ; @OBJC_METH_VAR_NAME_.507
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.508
_OBJC_SELECTOR_REFERENCES_.508:
	.quad	l_OBJC_METH_VAR_NAME_.507

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.509:              ; @OBJC_METH_VAR_NAME_.509
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.510
_OBJC_SELECTOR_REFERENCES_.510:
	.quad	l_OBJC_METH_VAR_NAME_.509

	.section	__TEXT,__cstring,cstring_literals
l_.str.512:                             ; @.str.512
	.asciz	"webviewId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.513
l__unnamed_cfstring_.513:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.512
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.515:                             ; @.str.515
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.516
l__unnamed_cfstring_.516:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.515
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.518:                             ; @.str.518
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.519
l__unnamed_cfstring_.519:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.518
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.406
	.quad	l__unnamed_cfstring_.409
	.quad	l__unnamed_cfstring_.412
	.quad	l__unnamed_cfstring_.415
	.quad	l__unnamed_cfstring_.418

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
l_rl_cn_0:
	.asciz	"ScriptCanvasWindow"
l_rl_sn_0:
	.asciz	"UIWindow"
l_rl_cn_1:
	.asciz	"ScriptCanvasRootView"
l_rl_sn_1:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	l_rl_cn_1
	.quad	l_rl_sn_1
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView
.subsections_via_symbols
