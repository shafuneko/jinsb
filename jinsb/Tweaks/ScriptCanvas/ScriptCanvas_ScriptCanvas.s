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
	tbz	x16, #62, Ltmp1272
	brk	#0xc471
Ltmp1272:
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
	tbz	x16, #62, Ltmp1273
	brk	#0xc471
Ltmp1273:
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
	stp	d11, d10, [sp, #-128]!          ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	sub	sp, sp, #752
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
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh7:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh8:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
	cbz	x0, LBB6_3
; %bb.1:
	str	xzr, [x0]
Lloh9:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh10:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh11:
	ldr	w8, [x8]
Lloh12:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh13:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh14:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_4
; %bb.2:
	mov	x9, x0
	mov	w0, #0                          ; =0x0
Lloh15:
	adrp	x8, l__unnamed_cfstring_.8@PAGE
Lloh16:
	add	x8, x8, l__unnamed_cfstring_.8@PAGEOFF
	str	x8, [x9]
	b	LBB6_275
LBB6_3:
Lloh17:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh18:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh19:
	ldr	w8, [x8]
Lloh20:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh21:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh22:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB6_274
LBB6_4:
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Lloh23:
	adrp	x8, _gWin@PAGE
Lloh24:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh25:
	adrp	x8, _gRoot@PAGE
Lloh26:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB6_12
; %bb.5:
Ltmp0:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp1:
; %bb.6:
	adrp	x21, _gWinIsPassive@PAGE
	strb	wzr, [x21, _gWinIsPassive@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	wzr, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp3:
Lloh27:
	adrp	x0, l__unnamed_cfstring_.252@PAGE
Lloh28:
	add	x0, x0, l__unnamed_cfstring_.252@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp4:
; %bb.7:
	cbz	x0, LBB6_23
; %bb.8:
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh30:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp5:
	bl	_objc_msgSend
Ltmp6:
; %bb.9:
	mov	x19, x0
	bl	_objc_retain
	ldr	x2, [sp, #312]                  ; 8-byte Folded Reload
	cbz	x2, LBB6_13
; %bb.10:
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.256@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
Ltmp7:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp8:
; %bb.11:
	mov	x22, x0
	b	LBB6_17
LBB6_12:
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh34:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	b	LBB6_94
LBB6_13:
Lloh35:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh36:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh38:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp9:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp10:
; %bb.14:
	mov	x20, x0
Lloh39:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh40:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp11:
	bl	_objc_msgSend
Ltmp12:
; %bb.15:
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh42:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Ltmp13:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp14:
; %bb.16:
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
	mov	x19, x20
LBB6_17:
	mov	x0, x19
	bl	_objc_release
	cbz	x22, LBB6_23
; %bb.18:
	mov	w8, #1                          ; =0x1
	strb	w8, [x21, _gWinIsPassive@PAGEOFF]
	b	LBB6_32
LBB6_19:
Ltmp2:
	b	LBB6_496
LBB6_20:
Ltmp15:
	mov	x19, x1
	mov	x24, x0
	cmp	w19, #1
	b.ne	LBB6_497
; %bb.21:
	mov	x0, x24
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp16:
	str	x19, [sp]
Lloh43:
	adrp	x0, l__unnamed_cfstring_.266@PAGE
Lloh44:
	add	x0, x0, l__unnamed_cfstring_.266@PAGEOFF
	bl	_rl_log
Ltmp17:
; %bb.22:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
LBB6_23:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.267@PAGE
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	cbz	x8, LBB6_27
; %bb.24:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.267@PAGEOFF]
Ltmp19:
	bl	_objc_alloc
Ltmp20:
; %bb.25:
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.256@PAGE
Lloh46:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
Ltmp21:
	ldr	x2, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp22:
; %bb.26:
	mov	x22, x0
	cbnz	x0, LBB6_32
LBB6_27:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.267@PAGEOFF]
Ltmp23:
	bl	_objc_alloc
Ltmp24:
; %bb.28:
	mov	x19, x0
Lloh47:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh48:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh50:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp25:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp26:
; %bb.29:
	mov	x20, x0
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh52:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp27:
	bl	_objc_msgSend
Ltmp28:
; %bb.30:
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Ltmp29:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp30:
; %bb.31:
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x22, LBB6_270
LBB6_32:
Lloh55:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGE
Lloh56:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
Lloh57:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh58:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp32:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.33:
	mov	x19, x0
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh60:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
Ltmp34:
	mov	x0, x22
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
Ltmp35:
; %bb.34:
	mov	x0, x19
	bl	_objc_release
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh62:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
Ltmp36:
	mov	x0, x22
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp37:
; %bb.35:
Lloh63:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh64:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh65:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.276@PAGE
Lloh67:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.276@PAGEOFF]
Ltmp38:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp39:
; %bb.36:
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh69:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
Ltmp40:
	mov	x0, x22
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp41:
; %bb.37:
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh71:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp42:
	mov	x0, x22
	str	x1, [sp, #304]                  ; 8-byte Folded Spill
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp43:
; %bb.38:
	ldrb	w8, [x21, _gWinIsPassive@PAGEOFF]
	tbnz	w8, #0, LBB6_57
; %bb.39:
Ltmp44:
	mov	x0, x22
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp45:
; %bb.40:
	mov	x19, x0
	cbz	x0, LBB6_55
; %bb.41:
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh73:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp46:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp47:
; %bb.42:
	cbz	x0, LBB6_55
; %bb.43:
Ltmp48:
	str	x0, [sp]
Lloh74:
	adrp	x0, l_.str.319@PAGE
Lloh75:
	add	x0, x0, l_.str.319@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp49:
; %bb.44:
Ltmp50:
	mov	x26, x0
Lloh76:
	adrp	x0, l_.str.320@PAGE
Lloh77:
	add	x0, x0, l_.str.320@PAGEOFF
	bl	_rl_fn
Ltmp51:
; %bb.45:
	mov	w28, #0                         ; =0x0
	cbz	x26, LBB6_56
; %bb.46:
	mov	x27, x0
	cbz	x0, LBB6_56
; %bb.47:
Ltmp52:
Lloh78:
	adrp	x0, l_.str.321@PAGE
Lloh79:
	add	x0, x0, l_.str.321@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp53:
; %bb.48:
Ltmp54:
Lloh80:
	adrp	x0, l_.str.322@PAGE
Lloh81:
	add	x0, x0, l_.str.322@PAGEOFF
	bl	_rl_sel
Ltmp55:
; %bb.49:
Ltmp56:
	mov	x28, x0
Lloh82:
	adrp	x0, l_.str.323@PAGE
Lloh83:
	add	x0, x0, l_.str.323@PAGEOFF
	bl	_rl_cstr
Ltmp57:
; %bb.50:
Ltmp58:
	stp	x27, x0, [sp, #16]
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	stp	x26, x8, [sp]
Lloh84:
	adrp	x0, l_.str.324@PAGE
Lloh85:
	add	x0, x0, l_.str.324@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp59:
; %bb.51:
Ltmp60:
Lloh86:
	adrp	x0, l_.str.325@PAGE
Lloh87:
	add	x0, x0, l_.str.325@PAGEOFF
	bl	_rl_cstr
Ltmp61:
; %bb.52:
Ltmp62:
	stp	x27, x0, [sp, #16]
	stp	x26, x28, [sp]
Lloh88:
	adrp	x0, l_.str.324@PAGE
Lloh89:
	add	x0, x0, l_.str.324@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp63:
; %bb.53:
Ltmp64:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	stp	x8, x0, [sp, #8]
	str	x26, [sp]
Lloh90:
	adrp	x0, l__unnamed_cfstring_.328@PAGE
Lloh91:
	add	x0, x0, l__unnamed_cfstring_.328@PAGEOFF
	bl	_rl_log
Ltmp65:
; %bb.54:
	mov	w28, #1                         ; =0x1
	b	LBB6_56
LBB6_55:
	mov	w28, #0                         ; =0x0
LBB6_56:
	mov	x0, x19
	bl	_objc_release
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	w28, [x8, _gWinForcedHitTestNil@PAGEOFF]
LBB6_57:
Lloh92:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.279@PAGE
Lloh93:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.279@PAGEOFF]
Ltmp66:
	bl	_objc_alloc
Ltmp67:
; %bb.58:
	mov	x19, x0
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh95:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp68:
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
Ltmp69:
; %bb.59:
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh97:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Ltmp70:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp71:
; %bb.60:
	mov	x19, x0
	cbz	x0, LBB6_106
; %bb.61:
Lloh98:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGE
Lloh99:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
Ltmp72:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp73:
; %bb.62:
Ltmp74:
	mov	x20, x0
	mov	x0, x19
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
Ltmp75:
; %bb.63:
	mov	x0, x20
	bl	_objc_release
Ltmp76:
	mov	x0, x19
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp77:
; %bb.64:
Ltmp78:
	mov	x0, x19
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp79:
; %bb.65:
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp80:
	mov	x0, x19
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp81:
; %bb.66:
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.286@PAGE
Lloh103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.286@PAGEOFF]
Ltmp82:
	mov	x0, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp83:
; %bb.67:
	mov	x0, x22
	bl	_objc_retain
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	x22, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	x19, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
Ltmp84:
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
Ltmp85:
; %bb.68:
Lloh104:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh105:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh106:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh107:
	adrp	x8, _gBounds.3@PAGE
	str	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp87:
	mov	x0, x22
	bl	_sc_apply_frame_rate_range
Ltmp88:
; %bb.69:
Ltmp89:
	mov	x0, x19
	bl	_sc_apply_frame_rate_range
Ltmp90:
; %bb.70:
Ltmp91:
	mov	x0, x19
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp92:
; %bb.71:
	mov	x0, x22
	bl	_objc_retain
	adrp	x25, _gWinRemoteClass@PAGE
	ldr	x0, [x25, _gWinRemoteClass@PAGEOFF]
	str	xzr, [x25, _gWinRemoteClass@PAGEOFF]
	bl	_objc_release
	adrp	x26, _gWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x26, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp93:
	mov	x0, x22
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.72:
	mov	x20, x0
	cbz	x0, LBB6_91
; %bb.73:
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp95:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp96:
; %bb.74:
	cbz	x0, LBB6_91
; %bb.75:
Ltmp97:
	str	x0, [sp]
Lloh110:
	adrp	x0, l_.str.319@PAGE
Lloh111:
	add	x0, x0, l_.str.319@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp98:
; %bb.76:
	mov	x23, x0
	cbz	x0, LBB6_91
; %bb.77:
Ltmp99:
	str	x23, [sp]
Lloh112:
	adrp	x0, l_.str.349@PAGE
Lloh113:
	add	x0, x0, l_.str.349@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp100:
; %bb.78:
Ltmp101:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp102:
; %bb.79:
	ldr	x8, [x25, _gWinRemoteClass@PAGEOFF]
	str	x0, [x25, _gWinRemoteClass@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp103:
Lloh114:
	adrp	x0, l_.str.321@PAGE
Lloh115:
	add	x0, x0, l_.str.321@PAGEOFF
	bl	_rl_sel
Ltmp104:
; %bb.80:
Ltmp105:
	mov	x24, x0
	stp	x23, x0, [sp]
Lloh116:
	adrp	x0, l_.str.350@PAGE
Lloh117:
	add	x0, x0, l_.str.350@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp106:
; %bb.81:
	cbz	x0, LBB6_83
; %bb.82:
Ltmp107:
	str	x0, [sp]
Lloh118:
	adrp	x0, l_.str.351@PAGE
Lloh119:
	add	x0, x0, l_.str.351@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp108:
LBB6_83:
Ltmp109:
Lloh120:
	adrp	x0, l_.str.352@PAGE
Lloh121:
	add	x0, x0, l_.str.352@PAGEOFF
	bl	_rl_class
Ltmp110:
; %bb.84:
	cbz	x0, LBB6_88
; %bb.85:
Ltmp111:
	stp	x0, x24, [sp]
Lloh122:
	adrp	x0, l_.str.350@PAGE
Lloh123:
	add	x0, x0, l_.str.350@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp112:
; %bb.86:
	cbz	x0, LBB6_88
; %bb.87:
Ltmp113:
	str	x0, [sp]
Lloh124:
	adrp	x0, l_.str.351@PAGE
Lloh125:
	add	x0, x0, l_.str.351@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp114:
LBB6_88:
Ltmp115:
Lloh126:
	adrp	x0, l_.str.354@PAGE
Lloh127:
	add	x0, x0, l_.str.354@PAGEOFF
	bl	_rl_cstr
Ltmp116:
; %bb.89:
Ltmp117:
	stp	x23, x0, [sp]
Lloh128:
	adrp	x0, l_.str.353@PAGE
Lloh129:
	add	x0, x0, l_.str.353@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp118:
; %bb.90:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x26, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB6_91:
Lloh130:
	adrp	x26, l__unnamed_cfstring_.357@PAGE
Lloh131:
	add	x26, x26, l__unnamed_cfstring_.357@PAGEOFF
	stur	x26, [x29, #-256]
Ltmp119:
	sub	x1, x29, #256
	mov	x0, x22
	bl	_sc_probe_remote_hit_test
Ltmp120:
; %bb.92:
	mov	x24, x0
	ldur	x23, [x29, #-256]
	mov	x0, x23
	bl	_objc_retain
	adrp	x27, _gWinRemoteHitTestNil@PAGE
	strb	w24, [x27, _gWinRemoteHitTestNil@PAGEOFF]
	cmp	x23, #0
	csel	x24, x26, x23, eq
	mov	x0, x24
	bl	_objc_retain
	adrp	x28, _gWinHitTestTarget@PAGE
	ldr	x0, [x28, _gWinHitTestTarget@PAGEOFF]
	str	x24, [x28, _gWinHitTestTarget@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x25, _gWinRemoteClass@PAGEOFF]
	cmp	x8, #0
	csel	x8, x26, x8, eq
	ldrb	w9, [x21, _gWinIsPassive@PAGEOFF]
	adrp	x10, _gWinForcedHitTestNil@PAGE
	ldrb	w10, [x10, _gWinForcedHitTestNil@PAGEOFF]
	ldrb	w11, [x27, _gWinRemoteHitTestNil@PAGEOFF]
	ldr	x12, [x28, _gWinHitTestTarget@PAGEOFF]
Ltmp121:
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh132:
	adrp	x0, l__unnamed_cfstring_.360@PAGE
Lloh133:
	add	x0, x0, l__unnamed_cfstring_.360@PAGEOFF
	bl	_rl_log
Ltmp122:
; %bb.93:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh134:
	adrp	x8, _gWin@PAGE
Lloh135:
	ldr	x0, [x8, _gWin@PAGEOFF]
	ldr	x1, [sp, #304]                  ; 8-byte Folded Reload
LBB6_94:
	adrp	x20, _gShown@PAGE
	ldrb	w19, [x20, _gShown@PAGEOFF]
	str	x1, [sp, #304]                  ; 8-byte Folded Spill
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	w8, #1                          ; =0x1
	strb	w8, [x20, _gShown@PAGEOFF]
	tbnz	w19, #0, LBB6_96
; %bb.95:
Lloh136:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh137:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh138:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh139:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh140:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh141:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh142:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh143:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh144:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh145:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh146:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
LBB6_96:
Lloh147:
	adrp	x8, _gWebView@PAGE
Lloh148:
	ldr	x8, [x8, _gWebView@PAGEOFF]
	cbz	x8, LBB6_98
LBB6_97:
	mov	w0, #1                          ; =0x1
	b	LBB6_275
LBB6_98:
Lloh149:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh150:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh151:
	ldr	w8, [x8]
Lloh152:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh153:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh154:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_108
; %bb.99:
Lloh155:
	adrp	x19, l__unnamed_cfstring_.377@PAGE
Lloh156:
	add	x19, x19, l__unnamed_cfstring_.377@PAGEOFF
LBB6_100:
	mov	x0, x19
	bl	_objc_retain
LBB6_101:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	cbz	x8, LBB6_104
; %bb.102:
Lloh157:
	adrp	x8, l__unnamed_cfstring_.16@PAGE
Lloh158:
	add	x8, x8, l__unnamed_cfstring_.16@PAGEOFF
	cmp	x19, #0
	csel	x0, x8, x19, eq
Ltmp623:
	bl	_objc_retainAutorelease
Ltmp624:
; %bb.103:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x0, [x8]
LBB6_104:
Lloh159:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh160:
	adrp	x8, _gWin@PAGE
Lloh161:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp625:
	ldr	x1, [sp, #304]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp626:
LBB6_105:
Ltmp630:
	mov	x0, x19
	bl	_objc_release
Ltmp631:
	b	LBB6_274
LBB6_106:
Ltmp123:
Lloh162:
	adrp	x0, l__unnamed_cfstring_.282@PAGE
Lloh163:
	add	x0, x0, l__unnamed_cfstring_.282@PAGEOFF
	bl	_sc_error
Ltmp124:
; %bb.107:
	mov	x0, x22
	bl	_objc_release
	b	LBB6_271
LBB6_108:
Ltmp134:
Lloh164:
	adrp	x0, l__unnamed_cfstring_.380@PAGE
Lloh165:
	add	x0, x0, l__unnamed_cfstring_.380@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp135:
; %bb.109:
Ltmp137:
	mov	x20, x0
Lloh166:
	adrp	x0, l__unnamed_cfstring_.383@PAGE
Lloh167:
	add	x0, x0, l__unnamed_cfstring_.383@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp138:
; %bb.110:
	cbz	x20, LBB6_112
; %bb.111:
	mov	x21, x0
	cbnz	x0, LBB6_117
LBB6_112:
Ltmp140:
Lloh168:
	adrp	x0, l_.str.385@PAGE
Lloh169:
	add	x0, x0, l_.str.385@PAGEOFF
	bl	_rl_cstr
Ltmp141:
; %bb.113:
Ltmp142:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh170:
	adrp	x0, l_.str.384@PAGE
Lloh171:
	add	x0, x0, l_.str.384@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp143:
; %bb.114:
Ltmp144:
	mov	x19, x0
Lloh172:
	adrp	x0, l__unnamed_cfstring_.380@PAGE
Lloh173:
	add	x0, x0, l__unnamed_cfstring_.380@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp145:
; %bb.115:
Ltmp146:
	mov	x20, x0
Lloh174:
	adrp	x0, l__unnamed_cfstring_.383@PAGE
Lloh175:
	add	x0, x0, l__unnamed_cfstring_.383@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp147:
; %bb.116:
	mov	x21, x0
Lloh176:
	adrp	x8, l_.str.389@PAGE
Lloh177:
	add	x8, x8, l_.str.389@PAGEOFF
Lloh178:
	adrp	x9, l_.str.390@PAGE
Lloh179:
	add	x9, x9, l_.str.390@PAGEOFF
	cmp	x20, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp148:
	stp	x10, x8, [sp, #8]
	str	x19, [sp]
Lloh180:
	adrp	x0, l__unnamed_cfstring_.388@PAGE
Lloh181:
	add	x0, x0, l__unnamed_cfstring_.388@PAGEOFF
	bl	_rl_log
Ltmp149:
LBB6_117:
Lloh182:
	adrp	x19, l__unnamed_cfstring_.393@PAGE
Lloh183:
	add	x19, x19, l__unnamed_cfstring_.393@PAGEOFF
	cbz	x20, LBB6_100
; %bb.118:
	cbz	x21, LBB6_100
; %bb.119:
Lloh184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh185:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp151:
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
Ltmp152:
; %bb.120:
	mov	x21, x0
	bl	_objc_retain
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.395@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.395@PAGEOFF]
Ltmp154:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp155:
; %bb.121:
	mov	x22, x0
	str	x21, [sp, #200]                 ; 8-byte Folded Spill
	cbz	x0, LBB6_277
; %bb.122:
Ltmp157:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
Ltmp158:
; %bb.123:
	mov	x21, x0
	bl	_objc_retain
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh189:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	adrp	x19, _gBounds.0@PAGE
	ldr	d0, [x19, _gBounds.0@PAGEOFF]
	adrp	x20, _gBounds.1@PAGE
	ldr	d1, [x20, _gBounds.1@PAGEOFF]
Lloh190:
	adrp	x8, _gBounds.2@PAGE
Lloh191:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh192:
	adrp	x8, _gBounds.3@PAGE
Lloh193:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp160:
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Ltmp161:
; %bb.124:
	mov	x25, x0
	cmp	x0, #0
	cset	w8, ne
	str	w8, [sp, #196]                  ; 4-byte Folded Spill
	cbz	x0, LBB6_278
; %bb.125:
	ldr	d0, [x19, _gBounds.0@PAGEOFF]
	ldr	d1, [x20, _gBounds.1@PAGEOFF]
Lloh194:
	adrp	x8, _gBounds.2@PAGE
Lloh195:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh196:
	adrp	x8, _gBounds.3@PAGE
Lloh197:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Lloh198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.405@PAGE
Lloh199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.405@PAGEOFF]
Ltmp162:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp163:
; %bb.126:
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp164:
	mov	x0, x25
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp165:
; %bb.127:
Lloh202:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh203:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
Ltmp166:
	mov	x0, x25
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp167:
; %bb.128:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh205:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp168:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp169:
; %bb.129:
	mov	x19, x0
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh207:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
Ltmp170:
	mov	x0, x25
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp171:
; %bb.130:
	mov	x0, x19
	bl	_objc_release
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh209:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
Ltmp172:
	mov	x0, x25
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp173:
; %bb.131:
Lloh210:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.407@PAGE
Lloh211:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.407@PAGEOFF]
Ltmp174:
	mov	x0, x25
	str	x1, [sp, #144]                  ; 8-byte Folded Spill
	str	x25, [sp, #232]                 ; 8-byte Folded Spill
	str	x24, [sp, #104]                 ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp175:
; %bb.132:
	mov	x19, x0
	cbz	x0, LBB6_145
; %bb.133:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
Ltmp176:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp177:
; %bb.134:
Ltmp178:
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
Ltmp179:
; %bb.135:
	mov	x0, x21
	bl	_objc_release
Ltmp180:
	mov	x0, x19
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp181:
; %bb.136:
Lloh212:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.409@PAGE
Lloh213:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.409@PAGEOFF]
Ltmp182:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp183:
; %bb.137:
Ltmp184:
	mov	x0, x19
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp185:
; %bb.138:
Lloh214:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.411@PAGE
Lloh215:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.411@PAGEOFF]
Ltmp186:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp187:
; %bb.139:
	mov	x20, x0
Lloh216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.413@PAGE
Lloh217:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.413@PAGEOFF]
Ltmp188:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp189:
; %bb.140:
	mov	x0, x20
	bl	_objc_release
Lloh218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.415@PAGE
Lloh219:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.415@PAGEOFF]
Ltmp190:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp191:
; %bb.141:
Lloh220:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.417@PAGE
Lloh221:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.417@PAGEOFF]
Ltmp192:
	mov	x0, x19
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp193:
; %bb.142:
Lloh222:
	adrp	x8, _UIEdgeInsetsZero@GOTPAGE
Lloh223:
	ldr	x8, [x8, _UIEdgeInsetsZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
Lloh224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.419@PAGE
Lloh225:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.419@PAGEOFF]
Ltmp194:
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp195:
; %bb.143:
Lloh226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.421@PAGE
Lloh227:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.421@PAGEOFF]
Ltmp196:
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp197:
; %bb.144:
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.423@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.423@PAGEOFF]
Ltmp198:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp199:
LBB6_145:
	mov	x0, x19
	bl	_objc_release
LBB6_146:
Lloh230:
	adrp	x8, _gRoot@PAGE
Lloh231:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.286@PAGE
Lloh233:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.286@PAGEOFF]
Ltmp204:
	mov	x2, x25
	bl	_objc_msgSend
Ltmp205:
; %bb.147:
	mov	x0, x25
	bl	_objc_retain
	adrp	x8, _gWebView@PAGE
	ldr	x0, [x8, _gWebView@PAGEOFF]
	str	x25, [x8, _gWebView@PAGEOFF]
	bl	_objc_release
Ltmp206:
	bl	_sc_device_max_fps
Ltmp207:
; %bb.148:
Lloh234:
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
Lloh235:
	adrp	x8, _sc_probe_frame_rate_api.done@PAGE
	ldrb	w9, [x8, _sc_probe_frame_rate_api.done@PAGEOFF]
	tbnz	w9, #0, LBB6_243
; %bb.149:
	mov	x20, #0                         ; =0x0
	mov	w9, #1                          ; =0x1
Lloh236:
	adrp	x22, l___const.sc_probe_frame_rate_api.classes@PAGE
Lloh237:
	add	x22, x22, l___const.sc_probe_frame_rate_api.classes@PAGEOFF
	strb	w9, [x8, _sc_probe_frame_rate_api.done@PAGEOFF]
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh239:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh240:
	adrp	x23, l_.str.481@PAGE
Lloh241:
	add	x23, x23, l_.str.481@PAGEOFF
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh243:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.526@PAGE
Lloh245:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.526@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh246:
	adrp	x24, _sc_probe_frame_rate_api.needles@PAGE
Lloh247:
	add	x24, x24, _sc_probe_frame_rate_api.needles@PAGEOFF
LBB6_150:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_163 Depth 2
                                        ;       Child Loop BB6_171 Depth 3
	add	x8, x22, x20, lsl #3
	ldr	x26, [x8]
Ltmp208:
	mov	x0, x26
	bl	_rl_cstr
Ltmp209:
; %bb.151:                              ;   in Loop: Header=BB6_150 Depth=1
Ltmp210:
	str	x0, [sp]
	mov	x0, x23
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp211:
; %bb.152:                              ;   in Loop: Header=BB6_150 Depth=1
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	cbz	x8, LBB6_242
; %bb.153:                              ;   in Loop: Header=BB6_150 Depth=1
	stur	xzr, [x29, #-256]
Ltmp212:
	sub	x1, x29, #256
	mov	w0, #4                          ; =0x4
	bl	_rl_scratch
Ltmp213:
; %bb.154:                              ;   in Loop: Header=BB6_150 Depth=1
	mov	x19, x0
	cbz	x0, LBB6_242
; %bb.155:                              ;   in Loop: Header=BB6_150 Depth=1
	str	wzr, [x19]
	ldur	x9, [x29, #-256]
Ltmp214:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	stp	x8, x9, [sp]
Lloh248:
	adrp	x0, l_.str.482@PAGE
Lloh249:
	add	x0, x0, l_.str.482@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp215:
; %bb.156:                              ;   in Loop: Header=BB6_150 Depth=1
	mov	x27, x0
	cbz	x0, LBB6_240
; %bb.157:                              ;   in Loop: Header=BB6_150 Depth=1
	ldr	w8, [x19]
	cbz	w8, LBB6_240
; %bb.158:                              ;   in Loop: Header=BB6_150 Depth=1
	cmp	w8, #600
	mov	w9, #600                        ; =0x258
	csel	w8, w8, w9, lo
	str	xzr, [sp, #384]
	str	x8, [sp, #264]                  ; 8-byte Folded Spill
	lsl	w19, w8, #3
Ltmp216:
	add	x1, sp, #384
	mov	x0, x19
	bl	_rl_scratch
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp217:
; %bb.159:                              ;   in Loop: Header=BB6_150 Depth=1
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	cbz	x8, LBB6_240
; %bb.160:                              ;   in Loop: Header=BB6_150 Depth=1
	ldr	x8, [sp, #384]
Ltmp218:
	stp	x27, x19, [sp, #8]
	str	x8, [sp]
Lloh250:
	adrp	x0, l_.str.483@PAGE
Lloh251:
	add	x0, x0, l_.str.483@PAGEOFF
	mov	w1, #3                          ; =0x3
	bl	_rl_c
Ltmp219:
; %bb.161:                              ;   in Loop: Header=BB6_150 Depth=1
Lloh252:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh253:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Ltmp220:
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp221:
; %bb.162:                              ;   in Loop: Header=BB6_150 Depth=1
	stp	x27, x20, [sp, #152]            ; 16-byte Folded Spill
	str	x26, [sp, #168]                 ; 8-byte Folded Spill
	mov	x25, #0                         ; =0x0
Lloh254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh255:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Lloh256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.486@PAGE
Lloh257:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.486@PAGEOFF]
Lloh258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh259:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
Lloh260:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh261:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
	stp	x8, x9, [sp, #240]              ; 16-byte Folded Spill
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh263:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh265:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
	str	x8, [sp, #224]                  ; 8-byte Folded Spill
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.497@PAGE
Lloh267:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.497@PAGEOFF]
	stp	x9, x8, [sp, #208]              ; 16-byte Folded Spill
Lloh268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.505@PAGE
Lloh269:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.505@PAGEOFF]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh271:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
Lloh272:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.507@PAGE
Lloh273:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.507@PAGEOFF]
Lloh274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.515@PAGE
Lloh275:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.515@PAGEOFF]
	stp	x9, x8, [sp, #176]              ; 16-byte Folded Spill
LBB6_163:                               ;   Parent Loop BB6_150 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB6_171 Depth 3
Ltmp222:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp223:
; %bb.164:                              ;   in Loop: Header=BB6_163 Depth=2
	cmp	x0, #16
	b.hs	LBB6_233
; %bb.165:                              ;   in Loop: Header=BB6_163 Depth=2
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	add	x8, x8, x25, lsl #3
	ldr	x8, [x8]
Ltmp224:
	str	x8, [sp]
Lloh276:
	adrp	x0, l_.str.484@PAGE
Lloh277:
	add	x0, x0, l_.str.484@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp225:
; %bb.166:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp226:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp227:
; %bb.167:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp228:
	mov	x23, x0
	mov	x1, x27
	bl	_objc_msgSend
Ltmp229:
; %bb.168:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	x0, LBB6_231
; %bb.169:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp230:
	mov	x0, x23
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp231:
; %bb.170:                              ;   in Loop: Header=BB6_163 Depth=2
	mov	x26, x0
	mov	x22, #0                         ; =0x0
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.488@PAGE
Lloh279:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
LBB6_171:                               ;   Parent Loop BB6_150 Depth=1
                                        ;     Parent Loop BB6_163 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	add	x8, x24, x22
	ldr	x2, [x8]
Ltmp232:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp233:
; %bb.172:                              ;   in Loop: Header=BB6_171 Depth=3
Ltmp234:
	mov	x19, x0
	mov	x1, x27
	bl	_objc_msgSend
Ltmp235:
; %bb.173:                              ;   in Loop: Header=BB6_171 Depth=3
	cbz	x0, LBB6_176
; %bb.174:                              ;   in Loop: Header=BB6_171 Depth=3
Ltmp236:
	mov	x0, x26
	mov	x1, x28
	mov	x2, x19
	bl	_objc_msgSend
Ltmp237:
; %bb.175:                              ;   in Loop: Header=BB6_171 Depth=3
	cbnz	w0, LBB6_178
LBB6_176:                               ;   in Loop: Header=BB6_171 Depth=3
Ltmp308:
	mov	x0, x19
	bl	_objc_release
Ltmp309:
; %bb.177:                              ;   in Loop: Header=BB6_171 Depth=3
	add	x22, x22, #8
	cmp	x22, #40
	b.ne	LBB6_171
	b	LBB6_230
LBB6_178:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp239:
	mov	x0, x23
	bl	_objc_retainAutorelease
Ltmp240:
; %bb.179:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp241:
	mov	x0, x23
	ldr	x1, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp242:
; %bb.180:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp243:
	bl	_rl_sel
Ltmp244:
; %bb.181:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp245:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	stp	x8, x0, [sp]
Lloh280:
	adrp	x0, l_.str.350@PAGE
Lloh281:
	add	x0, x0, l_.str.350@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp246:
; %bb.182:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	x0, LBB6_189
; %bb.183:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp247:
	mov	x0, x23
	bl	_objc_retainAutorelease
Ltmp248:
; %bb.184:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp249:
	mov	x0, x23
	ldr	x1, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp250:
; %bb.185:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp251:
	bl	_rl_sel
Ltmp252:
; %bb.186:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp253:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	stp	x8, x0, [sp]
Lloh282:
	adrp	x0, l_.str.350@PAGE
Lloh283:
	add	x0, x0, l_.str.350@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp254:
; %bb.187:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp255:
	str	x0, [sp]
Lloh284:
	adrp	x0, l_.str.489@PAGE
Lloh285:
	add	x0, x0, l_.str.489@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp256:
; %bb.188:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp257:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp258:
LBB6_189:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp259:
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
	mov	x1, x27
	bl	_objc_msgSend
Ltmp260:
; %bb.190:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	x0, LBB6_194
; %bb.191:                              ;   in Loop: Header=BB6_163 Depth=2
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp261:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	stp	x23, x8, [sp]
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
Lloh286:
	adrp	x2, l__unnamed_cfstring_.492@PAGE
Lloh287:
	add	x2, x2, l__unnamed_cfstring_.492@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp262:
; %bb.192:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp263:
	mov	x22, x0
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
Ltmp264:
; %bb.193:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp265:
	mov	x0, x22
	bl	_objc_release
Ltmp266:
	b	LBB6_195
LBB6_194:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp267:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp268:
LBB6_195:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp269:
	mov	x0, x23
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
Lloh288:
	adrp	x2, l__unnamed_cfstring_.495@PAGE
Lloh289:
	add	x2, x2, l__unnamed_cfstring_.495@PAGEOFF
	bl	_objc_msgSend
Ltmp270:
; %bb.196:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	w0, LBB6_228
; %bb.197:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp271:
	mov	x0, x26
	mov	x1, x28
Lloh290:
	adrp	x2, l__unnamed_cfstring_.500@PAGE
Lloh291:
	add	x2, x2, l__unnamed_cfstring_.500@PAGEOFF
	bl	_objc_msgSend
Ltmp272:
; %bb.198:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	w0, LBB6_203
; %bb.199:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp273:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_objc_msgSend
Ltmp274:
; %bb.200:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	x0, LBB6_203
; %bb.201:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp275:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
Lloh292:
	adrp	x2, l__unnamed_cfstring_.503@PAGE
Lloh293:
	add	x2, x2, l__unnamed_cfstring_.503@PAGEOFF
	bl	_objc_msgSend
Ltmp276:
; %bb.202:                              ;   in Loop: Header=BB6_163 Depth=2
	mov	x8, #9223372036854775807        ; =0x7fffffffffffffff
	cmp	x0, x8
	b.ne	LBB6_219
LBB6_203:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp285:
	mov	x0, x26
	mov	x1, x28
Lloh294:
	adrp	x2, l__unnamed_cfstring_.510@PAGE
Lloh295:
	add	x2, x2, l__unnamed_cfstring_.510@PAGEOFF
	bl	_objc_msgSend
Ltmp286:
; %bb.204:                              ;   in Loop: Header=BB6_163 Depth=2
	tbnz	w0, #0, LBB6_207
; %bb.205:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp287:
	mov	x0, x26
	mov	x1, x28
Lloh296:
	adrp	x2, l__unnamed_cfstring_.500@PAGE
Lloh297:
	add	x2, x2, l__unnamed_cfstring_.500@PAGEOFF
	bl	_objc_msgSend
Ltmp288:
; %bb.206:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	w0, LBB6_228
LBB6_207:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp289:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
Lloh298:
	adrp	x2, l__unnamed_cfstring_.513@PAGE
Lloh299:
	add	x2, x2, l__unnamed_cfstring_.513@PAGEOFF
	bl	_objc_msgSend
Ltmp290:
; %bb.208:                              ;   in Loop: Header=BB6_163 Depth=2
	tbnz	w0, #0, LBB6_211
; %bb.209:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp291:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	mov	x1, x28
Lloh300:
	adrp	x2, l__unnamed_cfstring_.518@PAGE
Lloh301:
	add	x2, x2, l__unnamed_cfstring_.518@PAGEOFF
	bl	_objc_msgSend
Ltmp292:
; %bb.210:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	w0, LBB6_228
LBB6_211:                               ;   in Loop: Header=BB6_163 Depth=2
Lloh302:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh303:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
	cbnz	x0, LBB6_215
; %bb.212:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh304:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh305:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Ltmp293:
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp294:
; %bb.213:                              ;   in Loop: Header=BB6_163 Depth=2
	adrp	x9, _gHighRefreshSetCandidate@PAGE
	ldr	x8, [x9, _gHighRefreshSetCandidate@PAGEOFF]
	str	x0, [x9, _gHighRefreshSetCandidate@PAGEOFF]
Ltmp295:
	mov	x0, x8
	bl	_objc_release
Ltmp296:
; %bb.214:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh306:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh307:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
LBB6_215:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp297:
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp298:
; %bb.216:                              ;   in Loop: Header=BB6_163 Depth=2
	tbnz	w0, #0, LBB6_228
; %bb.217:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh308:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh309:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
Ltmp299:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp300:
; %bb.218:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh310:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh311:
	add	x8, x8, _gHighRefreshSetCandidate@PAGEOFF
	cmp	x0, #7
	b.ls	LBB6_227
	b	LBB6_228
LBB6_219:                               ;   in Loop: Header=BB6_163 Depth=2
Lloh312:
	adrp	x8, _gFrameRateSetCandidate@PAGE
Lloh313:
	ldr	x0, [x8, _gFrameRateSetCandidate@PAGEOFF]
	cbnz	x0, LBB6_223
; %bb.220:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh314:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh315:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Ltmp277:
Lloh316:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh317:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	stp	x8, xzr, [sp]
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
Lloh318:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh319:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp278:
; %bb.221:                              ;   in Loop: Header=BB6_163 Depth=2
	adrp	x9, _gFrameRateSetCandidate@PAGE
	ldr	x8, [x9, _gFrameRateSetCandidate@PAGEOFF]
	str	x0, [x9, _gFrameRateSetCandidate@PAGEOFF]
Ltmp279:
	mov	x0, x8
	bl	_objc_release
Ltmp280:
; %bb.222:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh320:
	adrp	x8, _gFrameRateSetCandidate@PAGE
Lloh321:
	ldr	x0, [x8, _gFrameRateSetCandidate@PAGEOFF]
LBB6_223:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp281:
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp282:
; %bb.224:                              ;   in Loop: Header=BB6_163 Depth=2
	tbnz	w0, #0, LBB6_228
; %bb.225:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh322:
	adrp	x8, _gFrameRateSetCandidate@PAGE
Lloh323:
	ldr	x0, [x8, _gFrameRateSetCandidate@PAGEOFF]
Ltmp283:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp284:
; %bb.226:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh324:
	adrp	x8, _gFrameRateSetCandidate@PAGE
Lloh325:
	add	x8, x8, _gFrameRateSetCandidate@PAGEOFF
	cmp	x0, #12
	b.hs	LBB6_228
LBB6_227:                               ;   in Loop: Header=BB6_163 Depth=2
	ldr	x0, [x8]
Ltmp301:
	ldr	x1, [sp, #224]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
Ltmp302:
LBB6_228:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp304:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp305:
; %bb.229:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp306:
	mov	x0, x19
	bl	_objc_release
Ltmp307:
LBB6_230:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp310:
	mov	x0, x26
	bl	_objc_release
Ltmp311:
LBB6_231:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp312:
	mov	x0, x23
	bl	_objc_release
Ltmp313:
; %bb.232:                              ;   in Loop: Header=BB6_163 Depth=2
	add	x25, x25, #1
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	cmp	x25, x8
	b.ne	LBB6_163
LBB6_233:                               ;   in Loop: Header=BB6_150 Depth=1
Ltmp314:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp315:
	ldr	x20, [sp, #168]                 ; 8-byte Folded Reload
; %bb.234:                              ;   in Loop: Header=BB6_150 Depth=1
	cbz	x0, LBB6_238
; %bb.235:                              ;   in Loop: Header=BB6_150 Depth=1
Ltmp316:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
Lloh326:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh327:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp317:
; %bb.236:                              ;   in Loop: Header=BB6_150 Depth=1
Ltmp318:
	mov	x19, x0
	stp	x20, x0, [sp]
Lloh328:
	adrp	x0, l__unnamed_cfstring_.521@PAGE
Lloh329:
	add	x0, x0, l__unnamed_cfstring_.521@PAGEOFF
	bl	_rl_log
Ltmp319:
; %bb.237:                              ;   in Loop: Header=BB6_150 Depth=1
Ltmp320:
	mov	x0, x19
	bl	_objc_release
Ltmp321:
LBB6_238:                               ;   in Loop: Header=BB6_150 Depth=1
Ltmp322:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp323:
; %bb.239:                              ;   in Loop: Header=BB6_150 Depth=1
	ldr	x25, [sp, #232]                 ; 8-byte Folded Reload
	ldp	x27, x20, [sp, #152]            ; 16-byte Folded Reload
Lloh330:
	adrp	x22, l___const.sc_probe_frame_rate_api.classes@PAGE
Lloh331:
	add	x22, x22, l___const.sc_probe_frame_rate_api.classes@PAGEOFF
Lloh332:
	adrp	x23, l_.str.481@PAGE
Lloh333:
	add	x23, x23, l_.str.481@PAGEOFF
LBB6_240:                               ;   in Loop: Header=BB6_150 Depth=1
	cbz	x27, LBB6_242
; %bb.241:                              ;   in Loop: Header=BB6_150 Depth=1
Ltmp324:
	str	x27, [sp]
Lloh334:
	adrp	x0, l_.str.527@PAGE
Lloh335:
	add	x0, x0, l_.str.527@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp325:
LBB6_242:                               ;   in Loop: Header=BB6_150 Depth=1
	add	x20, x20, #1
	cmp	x20, #12
	b.ne	LBB6_150
LBB6_243:
Lloh336:
	adrp	x8, _gWin@PAGE
Lloh337:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp327:
	bl	_sc_apply_frame_rate_range
Ltmp328:
; %bb.244:
Lloh338:
	adrp	x8, _gRoot@PAGE
Lloh339:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp329:
	bl	_sc_apply_frame_rate_range
Ltmp330:
; %bb.245:
Ltmp331:
	mov	x0, x25
	bl	_sc_apply_frame_rate_range
Ltmp332:
; %bb.246:
Ltmp333:
	mov	x0, x25
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp334:
; %bb.247:
Ltmp335:
	mov	x19, x0
	bl	_sc_apply_frame_rate_range
Ltmp336:
; %bb.248:
Ltmp340:
	mov	x0, x19
	bl	_objc_release
Ltmp341:
LBB6_249:
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
Ltmp342:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	str	x1, [sp, #264]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp343:
; %bb.250:
Ltmp344:
	mov	x19, x0
	bl	_sc_apply_frame_rate_range
Ltmp345:
; %bb.251:
Ltmp349:
	mov	x0, x19
	bl	_objc_release
Ltmp350:
LBB6_252:
Lloh342:
	adrp	x8, _gWin@PAGE
Lloh343:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp351:
	ldr	x1, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp352:
; %bb.253:
Ltmp353:
	mov	x19, x0
	bl	_sc_apply_frame_rate_range
Ltmp354:
; %bb.254:
Ltmp358:
	mov	x0, x19
	bl	_objc_release
Ltmp359:
LBB6_255:
Lloh344:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh345:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp360:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp361:
; %bb.256:
Ltmp362:
	mov	x19, x0
	bl	_sc_apply_frame_rate_range
Ltmp363:
; %bb.257:
Ltmp367:
	mov	x0, x19
	bl	_objc_release
Ltmp368:
LBB6_258:
Lloh348:
	adrp	x8, _gWin@PAGE
Lloh349:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.430@PAGE
Lloh351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.430@PAGEOFF]
Ltmp369:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp370:
; %bb.259:
Ltmp371:
	mov	x19, x0
	bl	_sc_apply_frame_rate_range
Ltmp372:
; %bb.260:
Ltmp376:
	mov	x0, x19
	bl	_objc_release
Ltmp377:
LBB6_261:
	ldr	x19, [sp, #232]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh352:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh353:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh355:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
Ltmp378:
	mov	x1, x20
	bl	_objc_msgSend
Ltmp379:
; %bb.262:
	str	x20, [sp, #256]                 ; 8-byte Folded Spill
	cbz	x0, LBB6_312
; %bb.263:
Ltmp380:
	mov	x0, x19
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp381:
; %bb.264:
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
	cbz	x0, LBB6_310
; %bb.265:
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp382:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp383:
; %bb.266:
	cbz	x0, LBB6_310
; %bb.267:
Ltmp385:
Lloh358:
	adrp	x1, l_.str.528@PAGE
Lloh359:
	add	x1, x1, l_.str.528@PAGEOFF
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp386:
; %bb.268:
	mov	x19, x0
	cbz	x0, LBB6_279
; %bb.269:
Ltmp388:
Lloh360:
	adrp	x1, l_.str.529@PAGE
Lloh361:
	add	x1, x1, l_.str.529@PAGEOFF
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_rl_m
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp389:
	b	LBB6_280
LBB6_270:
Ltmp126:
Lloh362:
	adrp	x0, l__unnamed_cfstring_.11@PAGE
Lloh363:
	add	x0, x0, l__unnamed_cfstring_.11@PAGEOFF
	bl	_sc_error
Ltmp127:
LBB6_271:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB6_272:
	ldr	x10, [sp, #296]                 ; 8-byte Folded Reload
	cbz	x10, LBB6_274
; %bb.273:
Lloh364:
	adrp	x8, _gLastError@PAGE
Lloh365:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh366:
	adrp	x9, l__unnamed_cfstring_.11@PAGE
Lloh367:
	add	x9, x9, l__unnamed_cfstring_.11@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x20, x10
	mov	x0, x19
	bl	_objc_retainAutorelease
	mov	w0, #0                          ; =0x0
	str	x19, [x20]
	b	LBB6_275
LBB6_274:
	mov	w0, #0                          ; =0x0
LBB6_275:
	ldur	x8, [x29, #-128]
Lloh368:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh369:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh370:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB6_430
; %bb.276:
	add	sp, sp, #752
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #128            ; 16-byte Folded Reload
	retab
LBB6_277:
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
Lloh371:
	adrp	x19, l__unnamed_cfstring_.398@PAGE
Lloh372:
	add	x19, x19, l__unnamed_cfstring_.398@PAGEOFF
	b	LBB6_427
LBB6_278:
Lloh373:
	adrp	x19, l__unnamed_cfstring_.403@PAGE
Lloh374:
	add	x19, x19, l__unnamed_cfstring_.403@PAGEOFF
	b	LBB6_424
LBB6_279:
	str	xzr, [sp, #280]                 ; 8-byte Folded Spill
LBB6_280:
	mov	x21, #0                         ; =0x0
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh376:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
	mov	w23, #1                         ; =0x1
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh378:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
	str	x8, [sp, #312]                  ; 8-byte Folded Spill
Lloh379:
	adrp	x24, l_.str.342@PAGE
Lloh380:
	add	x24, x24, l_.str.342@PAGEOFF
	mov	w8, #1                          ; =0x1
LBB6_281:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_286 Depth 2
                                        ;       Child Loop BB6_287 Depth 3
	mov	x9, x8
	cbz	x19, LBB6_309
; %bb.282:                              ;   in Loop: Header=BB6_281 Depth=1
	str	w9, [sp, #288]                  ; 4-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
Lloh381:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh382:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
Ltmp391:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp392:
; %bb.283:                              ;   in Loop: Header=BB6_281 Depth=1
Ltmp393:
	mov	x28, x0
	add	x2, sp, #384
	sub	x3, x29, #256
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp394:
; %bb.284:                              ;   in Loop: Header=BB6_281 Depth=1
	mov	x25, x0
	cbz	x0, LBB6_307
; %bb.285:                              ;   in Loop: Header=BB6_281 Depth=1
	ldr	x8, [sp, #400]
	ldr	x26, [x8]
LBB6_286:                               ;   Parent Loop BB6_281 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB6_287 Depth 3
	mov	x27, #0                         ; =0x0
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh384:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
LBB6_287:                               ;   Parent Loop BB6_281 Depth=1
                                        ;     Parent Loop BB6_286 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB6_289
; %bb.288:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp396:
	mov	x0, x28
	bl	_objc_enumerationMutation
Ltmp397:
LBB6_289:                               ;   in Loop: Header=BB6_287 Depth=3
	ldr	x8, [sp, #392]
	add	x8, x8, x27, lsl #3
	ldr	x22, [x8]
Ltmp398:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp399:
; %bb.290:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp400:
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
Ltmp401:
; %bb.291:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp402:
	bl	_rl_sel
Ltmp403:
; %bb.292:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp404:
	str	x0, [sp]
	mov	x0, x19
	mov	x1, x24
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp405:
; %bb.293:                              ;   in Loop: Header=BB6_287 Depth=3
	tbz	w0, #0, LBB6_304
; %bb.294:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp406:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp407:
; %bb.295:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp408:
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	mov	x1, x0
Ltmp409:
; %bb.296:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp410:
	str	x23, [sp]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp411:
; %bb.297:                              ;   in Loop: Header=BB6_287 Depth=3
Lloh385:
	adrp	x8, _gDeviceMaxFps@PAGE
Lloh386:
	ldr	w8, [x8, _gDeviceMaxFps@PAGEOFF]
	cmp	w8, #60
	mov	w9, #60                         ; =0x3c
	csel	w9, w8, w9, lt
	scvtf	s0, w9
	adrp	x9, _gPrefFpsMin@PAGE
	str	s0, [x9, _gPrefFpsMin@PAGEOFF]
	scvtf	s0, w8
Lloh387:
	adrp	x8, _gPrefFpsMax@PAGE
	str	s0, [x8, _gPrefFpsMax@PAGEOFF]
Lloh388:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	s0, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh389:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	w23, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh390:
	adrp	x8, _gPrefFpsSelector@PAGE
	ldrb	w8, [x8, _gPrefFpsSelector@PAGEOFF]
	cbnz	w8, LBB6_301
; %bb.298:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp413:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp414:
; %bb.299:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp415:
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	mov	x1, x0
Ltmp416:
; %bb.300:                              ;   in Loop: Header=BB6_287 Depth=3
Lloh391:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh392:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
LBB6_301:                               ;   in Loop: Header=BB6_287 Depth=3
Ltmp417:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp418:
; %bb.302:                              ;   in Loop: Header=BB6_287 Depth=3
Ltmp419:
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
Ltmp420:
; %bb.303:                              ;   in Loop: Header=BB6_287 Depth=3
Lloh393:
	adrp	x8, l___const.sc_apply_frame_rate_preferences.labels@PAGE
Lloh394:
	add	x8, x8, l___const.sc_apply_frame_rate_preferences.labels@PAGEOFF
	ldr	x8, [x8, x21, lsl #3]
Ltmp421:
	stp	x0, x8, [sp]
Lloh395:
	adrp	x0, l__unnamed_cfstring_.532@PAGE
Lloh396:
	add	x0, x0, l__unnamed_cfstring_.532@PAGEOFF
	bl	_rl_log
Ltmp422:
LBB6_304:                               ;   in Loop: Header=BB6_287 Depth=3
	add	x27, x27, #1
	cmp	x25, x27
	b.ne	LBB6_287
; %bb.305:                              ;   in Loop: Header=BB6_286 Depth=2
Ltmp424:
	add	x2, sp, #384
	sub	x3, x29, #256
	mov	x0, x28
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp425:
; %bb.306:                              ;   in Loop: Header=BB6_286 Depth=2
	mov	x25, x0
	cbnz	x0, LBB6_286
LBB6_307:                               ;   in Loop: Header=BB6_281 Depth=1
Ltmp427:
	mov	x0, x28
	bl	_objc_release
Ltmp428:
; %bb.308:                              ;   in Loop: Header=BB6_281 Depth=1
	ldr	w9, [sp, #288]                  ; 4-byte Folded Reload
LBB6_309:                               ;   in Loop: Header=BB6_281 Depth=1
	mov	w8, #0                          ; =0x0
	ldr	x19, [sp, #280]                 ; 8-byte Folded Reload
	mov	w21, #1                         ; =0x1
	tbnz	w9, #0, LBB6_281
LBB6_310:
Ltmp429:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp430:
; %bb.311:
	ldr	x19, [sp, #232]                 ; 8-byte Folded Reload
LBB6_312:
Ltmp431:
	mov	x0, x19
	bl	_objc_release
Ltmp432:
; %bb.313:
Lloh397:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh398:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Lloh399:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh400:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
Ltmp433:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp434:
; %bb.314:
	mov	x27, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
Lloh401:
	adrp	x8, _gWin@PAGE
Lloh402:
	ldr	x21, [x8, _gWin@PAGEOFF]
	mov	x23, x21
	cbnz	x21, LBB6_317
; %bb.315:
Lloh403:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
Lloh404:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Lloh405:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh406:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp436:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp437:
; %bb.316:
	mov	x23, x0
LBB6_317:
	str	x23, [sp, #456]
Lloh407:
	adrp	x8, _gRoot@PAGE
Lloh408:
	ldr	x24, [x8, _gRoot@PAGEOFF]
	mov	x22, x24
	cbnz	x24, LBB6_320
; %bb.318:
Lloh409:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
Lloh410:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Lloh411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh412:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp438:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp439:
; %bb.319:
	mov	x22, x0
LBB6_320:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	stp	x22, x8, [sp, #464]
Lloh413:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.436@PAGE
Lloh414:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.436@PAGEOFF]
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh416:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
Ltmp440:
	add	x2, sp, #456
	mov	w3, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp441:
; %bb.321:
	mov	x19, x0
	cbnz	x24, LBB6_323
; %bb.322:
Ltmp442:
	mov	x0, x22
	bl	_objc_release
Ltmp443:
LBB6_323:
	cbnz	x21, LBB6_325
; %bb.324:
Ltmp444:
	mov	x0, x23
	bl	_objc_release
Ltmp445:
LBB6_325:
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh418:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp446:
	add	x2, sp, #320
	add	x3, sp, #480
	mov	x0, x19
	mov	x1, x24
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp447:
; %bb.326:
	mov	x22, x0
	cbz	x0, LBB6_335
; %bb.327:
	ldr	x8, [sp, #336]
	ldr	x21, [x8]
LBB6_328:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_329 Depth 2
	mov	x25, #0                         ; =0x0
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh420:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
LBB6_329:                               ;   Parent Loop BB6_328 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB6_331
; %bb.330:                              ;   in Loop: Header=BB6_329 Depth=2
Ltmp449:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp450:
LBB6_331:                               ;   in Loop: Header=BB6_329 Depth=2
	ldr	x8, [sp, #328]
	add	x8, x8, x25, lsl #3
	ldr	x2, [x8]
Ltmp451:
	mov	x0, x27
	mov	x1, x23
	bl	_objc_msgSend
Ltmp452:
; %bb.332:                              ;   in Loop: Header=BB6_329 Depth=2
	add	x25, x25, #1
	cmp	x22, x25
	b.ne	LBB6_329
; %bb.333:                              ;   in Loop: Header=BB6_328 Depth=1
Ltmp454:
	add	x2, sp, #320
	add	x3, sp, #480
	mov	x0, x19
	mov	x1, x24
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp455:
; %bb.334:                              ;   in Loop: Header=BB6_328 Depth=1
	mov	x22, x0
	cbnz	x0, LBB6_328
LBB6_335:
Ltmp457:
	mov	x0, x19
	bl	_objc_release
Ltmp458:
; %bb.336:
Ltmp459:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp460:
; %bb.337:
	mov	x23, x0
	mov	x22, x0
	cbnz	x0, LBB6_340
; %bb.338:
Lloh421:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
Lloh422:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Lloh423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh424:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp461:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp462:
; %bb.339:
	mov	x22, x0
LBB6_340:
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh426:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
Ltmp463:
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp464:
; %bb.341:
	cbnz	x23, LBB6_343
; %bb.342:
Ltmp475:
	mov	x0, x22
	bl	_objc_release
Ltmp476:
LBB6_343:
Ltmp477:
	mov	x0, x23
	bl	_objc_release
Ltmp478:
LBB6_344:
Ltmp479:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp480:
; %bb.345:
	mov	x23, x0
	mov	x22, x0
	cbnz	x0, LBB6_348
; %bb.346:
Lloh427:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
Lloh428:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Lloh429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp481:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp482:
; %bb.347:
	mov	x22, x0
LBB6_348:
Ltmp483:
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp484:
; %bb.349:
	cbnz	x23, LBB6_351
; %bb.350:
Ltmp495:
	mov	x0, x22
	bl	_objc_release
Ltmp496:
LBB6_351:
Ltmp497:
	mov	x0, x23
	bl	_objc_release
Ltmp498:
LBB6_352:
	ldr	x21, [sp, #256]                 ; 8-byte Folded Reload
	mov	x0, x27
	bl	_objc_retain
Lloh431:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh432:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Ltmp499:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp500:
; %bb.353:
Ltmp501:
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
Ltmp502:
; %bb.354:
Ltmp503:
	mov	x19, x0
Lloh433:
	adrp	x0, l__unnamed_nsarray_.455@PAGE
Lloh434:
	add	x0, x0, l__unnamed_nsarray_.455@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp504:
; %bb.355:
	cmp	x19, x0
	csel	x8, x19, x0, lo
	str	x8, [sp, #288]                  ; 8-byte Folded Spill
	cbz	x8, LBB6_385
; %bb.356:
	mov	x20, #0                         ; =0x0
Lloh435:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.534@PAGE
Lloh436:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.534@PAGEOFF]
Lloh437:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh438:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Lloh439:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh440:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
	stp	x8, x9, [sp, #264]              ; 16-byte Folded Spill
Lloh441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh442:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	str	x8, [sp, #280]                  ; 8-byte Folded Spill
Lloh443:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh444:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
LBB6_357:                               ; =>This Inner Loop Header: Depth=1
Ltmp505:
	mov	x0, x27
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp506:
; %bb.358:                              ;   in Loop: Header=BB6_357 Depth=1
	mov	x25, x0
	cbz	x0, LBB6_372
; %bb.359:                              ;   in Loop: Header=BB6_357 Depth=1
Lloh445:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
Lloh446:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Ltmp507:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp508:
; %bb.360:                              ;   in Loop: Header=BB6_357 Depth=1
	mov	x19, x0
	cmp	x25, x0
	b.eq	LBB6_371
; %bb.361:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp509:
	mov	x0, x25
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp510:
; %bb.362:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp511:
	mov	x28, x0
	mov	x0, x19
	bl	_objc_release
Ltmp512:
; %bb.363:                              ;   in Loop: Header=BB6_357 Depth=1
	cbz	x28, LBB6_373
; %bb.364:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp513:
	mov	x0, x28
	ldr	x1, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp514:
; %bb.365:                              ;   in Loop: Header=BB6_357 Depth=1
	mov	x19, x0
	cbz	x0, LBB6_373
; %bb.366:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp515:
	mov	w21, #0                         ; =0x0
Lloh447:
	adrp	x0, l_.str.535@PAGE
Lloh448:
	add	x0, x0, l_.str.535@PAGEOFF
	bl	_rl_sel
Ltmp516:
; %bb.367:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp517:
	mov	w21, #0                         ; =0x0
	str	x0, [sp]
	mov	x0, x19
Lloh449:
	adrp	x1, l_.str.342@PAGE
Lloh450:
	add	x1, x1, l_.str.342@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp518:
; %bb.368:                              ;   in Loop: Header=BB6_357 Depth=1
	mov	x21, x0
Ltmp519:
Lloh451:
	adrp	x0, l_.str.536@PAGE
Lloh452:
	add	x0, x0, l_.str.536@PAGEOFF
	bl	_rl_sel
Ltmp520:
; %bb.369:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp521:
	str	x0, [sp]
	mov	x0, x19
Lloh453:
	adrp	x1, l_.str.342@PAGE
Lloh454:
	add	x1, x1, l_.str.342@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp522:
; %bb.370:                              ;   in Loop: Header=BB6_357 Depth=1
	and	w26, w0, #0x1
	b	LBB6_375
LBB6_371:                               ;   in Loop: Header=BB6_357 Depth=1
Ltmp524:
	mov	x0, x19
	bl	_objc_release
Ltmp525:
LBB6_372:                               ;   in Loop: Header=BB6_357 Depth=1
	mov	x28, #0                         ; =0x0
LBB6_373:                               ;   in Loop: Header=BB6_357 Depth=1
	mov	w21, #0                         ; =0x0
LBB6_374:                               ;   in Loop: Header=BB6_357 Depth=1
	mov	w26, #0                         ; =0x0
LBB6_375:                               ;   in Loop: Header=BB6_357 Depth=1
Lloh455:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh456:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp526:
Lloh457:
	adrp	x0, l__unnamed_nsarray_.455@PAGE
Lloh458:
	add	x0, x0, l__unnamed_nsarray_.455@PAGEOFF
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp527:
; %bb.376:                              ;   in Loop: Header=BB6_357 Depth=1
	mov	x19, x0
	and	w8, w21, #0x1
Ltmp528:
	stp	x8, x26, [sp, #8]
	str	x0, [sp]
	mov	x0, x24
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh459:
	adrp	x2, l__unnamed_cfstring_.539@PAGE
Lloh460:
	add	x2, x2, l__unnamed_cfstring_.539@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp529:
; %bb.377:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp530:
	mov	x24, x0
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
Ltmp531:
; %bb.378:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp533:
	mov	x0, x24
	bl	_objc_release
Ltmp534:
; %bb.379:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp535:
	mov	x0, x19
	bl	_objc_release
Ltmp536:
; %bb.380:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp537:
	mov	x0, x28
	bl	_objc_release
Ltmp538:
; %bb.381:                              ;   in Loop: Header=BB6_357 Depth=1
Ltmp539:
	mov	x0, x25
	bl	_objc_release
Ltmp540:
; %bb.382:                              ;   in Loop: Header=BB6_357 Depth=1
	add	x20, x20, #1
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	cmp	x8, x20
	b.ne	LBB6_357
	b	LBB6_385
LBB6_383:                               ;   in Loop: Header=BB6_357 Depth=1
Ltmp523:
	mov	x8, x1
	mov	x24, x0
	cmp	w8, #1
	b.ne	LBB6_493
; %bb.384:                              ;   in Loop: Header=BB6_357 Depth=1
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_374
LBB6_385:
Lloh461:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.526@PAGE
Lloh462:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.526@PAGEOFF]
Ltmp541:
Lloh463:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh464:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp542:
; %bb.386:
Ltmp544:
	mov	x20, x0
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp545:
; %bb.387:
Ltmp546:
	mov	x0, x27
	bl	_objc_release
Ltmp547:
; %bb.388:
Ltmp548:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp549:
; %bb.389:
	mov	x25, x0
	cbz	x0, LBB6_391
; %bb.390:
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp550:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp551:
	b	LBB6_392
LBB6_391:
	mov	x0, #0                          ; =0x0
LBB6_392:
	adrp	x26, _gWebViewRemote@PAGE
	str	x0, [x26, _gWebViewRemote@PAGEOFF]
Ltmp552:
	bl	_CACurrentMediaTime
Ltmp553:
; %bb.393:
Lloh467:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh468:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh469:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
Ltmp555:
	bl	_objc_release
Ltmp556:
; %bb.394:
Lloh470:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh471:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh472:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh473:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh474:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh475:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh476:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh477:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh478:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
Ltmp557:
	bl	_objc_release
Ltmp558:
; %bb.395:
Lloh479:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh480:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh481:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh482:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh483:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	adrp	x21, _gCustomHTML@PAGE
	ldr	x0, [x21, _gCustomHTML@PAGEOFF]
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh485:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp559:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp560:
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
; %bb.396:
	cbz	x0, LBB6_398
; %bb.397:
	ldr	x23, [x21, _gCustomHTML@PAGEOFF]
	mov	x0, x23
	bl	_objc_retain
	b	LBB6_401
LBB6_398:
Ltmp561:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp562:
; %bb.399:
	mov	x23, x0
	bl	_objc_retain
Ltmp563:
	mov	x0, x23
	bl	_objc_release
Ltmp564:
; %bb.400:
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
LBB6_401:
Lloh486:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh487:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp565:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp566:
; %bb.402:
Lloh488:
	adrp	x8, _gWin@PAGE
Lloh489:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB6_417
; %bb.403:
Lloh490:
	adrp	x8, _gRoot@PAGE
Lloh491:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB6_417
; %bb.404:
Ltmp567:
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp568:
LBB6_405:
Lloh492:
	adrp	x8, _gRoot@PAGE
Lloh493:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp570:
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp571:
LBB6_406:
Lloh494:
	adrp	x8, _gWebView@PAGE
Lloh495:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB6_416
; %bb.407:
Ltmp573:
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp574:
LBB6_408:
Lloh496:
	adrp	x8, _gWebView@PAGE
Lloh497:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Ltmp576:
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp577:
; %bb.409:
	mov	x22, x0
	cbz	x0, LBB6_415
; %bb.410:
Lloh498:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.409@PAGE
Lloh499:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.409@PAGEOFF]
Ltmp578:
	mov	x0, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp579:
; %bb.411:
Ltmp580:
	mov	x0, x22
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp581:
; %bb.412:
Lloh500:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.411@PAGE
Lloh501:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.411@PAGEOFF]
Ltmp582:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp583:
; %bb.413:
	mov	x24, x0
Lloh502:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.413@PAGE
Lloh503:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.413@PAGEOFF]
Ltmp584:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp585:
; %bb.414:
Ltmp587:
	mov	x0, x24
	bl	_objc_release
Ltmp588:
LBB6_415:
Ltmp589:
	mov	x0, x22
	bl	_objc_release
Ltmp590:
LBB6_416:
Lloh504:
	adrp	x8, _gRoot@PAGE
Lloh505:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp591:
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp592:
LBB6_417:
	ldr	x22, [x26, _gWebViewRemote@PAGEOFF]
Lloh506:
	adrp	x8, _gBounds.2@PAGE
Lloh507:
	ldr	d8, [x8, _gBounds.2@PAGEOFF]
Lloh508:
	adrp	x8, _gBounds.3@PAGE
Lloh509:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x21, _gCustomHTML@PAGEOFF]
Ltmp593:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp594:
; %bb.418:
Lloh510:
	adrp	x8, _gPrefFpsSelector@PAGE
Lloh511:
	add	x8, x8, _gPrefFpsSelector@PAGEOFF
Lloh512:
	adrp	x9, l_.str.459@PAGE
Lloh513:
	add	x9, x9, l_.str.459@PAGEOFF
Lloh514:
	adrp	x10, l_.str.460@PAGE
Lloh515:
	add	x10, x10, l_.str.460@PAGEOFF
	cmp	x0, #0
	csel	x9, x10, x9, eq
Lloh516:
	adrp	x10, _gPrefFpsMin@PAGE
Lloh517:
	ldr	s0, [x10, _gPrefFpsMin@PAGEOFF]
	fcvt	d0, s0
Lloh518:
	adrp	x10, _gPrefFpsMax@PAGE
Lloh519:
	ldr	s1, [x10, _gPrefFpsMax@PAGEOFF]
	fcvt	d1, s1
Lloh520:
	adrp	x10, _gPrefFpsPreferred@PAGE
Lloh521:
	ldr	s2, [x10, _gPrefFpsPreferred@PAGEOFF]
	fcvt	d2, s2
Lloh522:
	adrp	x10, _gPrefFpsApplied@PAGE
	ldrb	w10, [x10, _gPrefFpsApplied@PAGEOFF]
	ldrb	w11, [x8]
Lloh523:
	adrp	x12, l_.str.461@PAGE
Lloh524:
	add	x12, x12, l_.str.461@PAGEOFF
	cmp	w11, #0
	csel	x8, x12, x8, eq
Lloh525:
	adrp	x11, _gDeviceMaxFps@PAGE
Lloh526:
	ldr	w11, [x11, _gDeviceMaxFps@PAGEOFF]
Ltmp595:
	stp	x8, x20, [sp, #72]
	str	x10, [sp, #64]
	stp	d1, d2, [sp, #48]
	str	d0, [sp, #40]
	stp	x9, x11, [sp, #24]
	stp	d8, d9, [sp, #8]
Lloh527:
	adrp	x0, l__unnamed_cfstring_.458@PAGE
Lloh528:
	add	x0, x0, l__unnamed_cfstring_.458@PAGEOFF
	str	x22, [sp]
	bl	_rl_log
Ltmp596:
; %bb.419:
Ltmp607:
	mov	x0, x23
	bl	_objc_release
Ltmp608:
; %bb.420:
Ltmp609:
	mov	x0, x25
	bl	_objc_release
Ltmp610:
; %bb.421:
Ltmp611:
	mov	x0, x20
	bl	_objc_release
Ltmp612:
; %bb.422:
Ltmp613:
	mov	x0, x27
	bl	_objc_release
Ltmp614:
; %bb.423:
	mov	x19, #0                         ; =0x0
	ldr	x25, [sp, #232]                 ; 8-byte Folded Reload
LBB6_424:
Ltmp615:
	mov	x0, x25
	bl	_objc_release
Ltmp616:
; %bb.425:
Ltmp617:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp618:
; %bb.426:
	ldr	x22, [sp, #128]                 ; 8-byte Folded Reload
LBB6_427:
Ltmp619:
	mov	x0, x22
	bl	_objc_release
Ltmp620:
; %bb.428:
Ltmp621:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp622:
; %bb.429:
	ldr	w8, [sp, #196]                  ; 4-byte Folded Reload
	tbnz	w8, #0, LBB6_97
	b	LBB6_101
LBB6_430:
	bl	___stack_chk_fail
LBB6_431:
Ltmp18:
	mov	x19, x1
	mov	x24, x0
	bl	_objc_end_catch
	b	LBB6_497
LBB6_432:
Ltmp390:
	b	LBB6_508
LBB6_433:
Ltmp387:
	b	LBB6_508
LBB6_434:
Ltmp575:
	mov	x8, x1
	mov	x24, x0
	cmp	w8, #1
	b.ne	LBB6_493
; %bb.435:
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
	b	LBB6_408
LBB6_436:
Ltmp572:
	mov	x8, x1
	mov	x24, x0
	cmp	w8, #1
	b.ne	LBB6_493
; %bb.437:
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
	b	LBB6_406
LBB6_438:
Ltmp569:
	mov	x8, x1
	mov	x24, x0
	cmp	w8, #1
	b.ne	LBB6_493
; %bb.439:
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
	b	LBB6_405
LBB6_440:
Ltmp435:
	b	LBB6_505
LBB6_441:
Ltmp586:
	mov	x8, x1
	mov	x24, x0
	cmp	w8, #1
	b.ne	LBB6_493
; %bb.442:
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_416
LBB6_443:
Ltmp159:
	b	LBB6_505
LBB6_444:
Ltmp373:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_493
; %bb.445:
Ltmp374:
	mov	x0, x24
	bl	_script_canvas_show.cold.5
Ltmp375:
	b	LBB6_261
LBB6_446:
Ltmp364:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_493
; %bb.447:
Ltmp365:
	mov	x0, x24
	bl	_script_canvas_show.cold.4
Ltmp366:
	b	LBB6_258
LBB6_448:
Ltmp355:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_493
; %bb.449:
Ltmp356:
	mov	x0, x24
	bl	_script_canvas_show.cold.3
Ltmp357:
	b	LBB6_255
LBB6_450:
Ltmp346:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_493
; %bb.451:
Ltmp347:
	mov	x0, x24
	bl	_script_canvas_show.cold.2
Ltmp348:
	b	LBB6_252
LBB6_452:
Ltmp337:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_493
; %bb.453:
Ltmp338:
	mov	x0, x24
	bl	_script_canvas_show.cold.1
Ltmp339:
	b	LBB6_249
LBB6_454:
Ltmp485:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_493
; %bb.455:
	mov	x0, x24
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh529:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
Lloh530:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Lloh531:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh532:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp486:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp487:
; %bb.456:
Ltmp488:
	mov	x22, x0
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp489:
; %bb.457:
Ltmp491:
	mov	x0, x22
	bl	_objc_release
Ltmp492:
; %bb.458:
Ltmp493:
	mov	x0, x23
	bl	_objc_release
Ltmp494:
; %bb.459:
	bl	_objc_end_catch
	b	LBB6_352
LBB6_460:
Ltmp490:
	b	LBB6_480
LBB6_461:
Ltmp465:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_493
; %bb.462:
	mov	x0, x24
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh533:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
Lloh534:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Lloh535:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh536:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp466:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp467:
; %bb.463:
	mov	x22, x0
Lloh537:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.440@PAGE
Lloh538:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.440@PAGEOFF]
Ltmp468:
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp469:
; %bb.464:
Ltmp471:
	mov	x0, x22
	bl	_objc_release
Ltmp472:
; %bb.465:
Ltmp473:
	mov	x0, x23
	bl	_objc_release
Ltmp474:
; %bb.466:
	bl	_objc_end_catch
	b	LBB6_344
LBB6_467:
Ltmp470:
	b	LBB6_480
LBB6_468:
Ltmp156:
	b	LBB6_505
LBB6_469:
Ltmp153:
	b	LBB6_505
LBB6_470:
Ltmp554:
	b	LBB6_492
LBB6_471:
Ltmp448:
	b	LBB6_505
LBB6_472:
Ltmp543:
	b	LBB6_492
LBB6_473:
Ltmp597:
	b	LBB6_492
LBB6_474:
Ltmp139:
	b	LBB6_505
LBB6_475:
Ltmp136:
	b	LBB6_505
LBB6_476:
Ltmp200:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_493
; %bb.477:
	mov	x0, x24
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp201:
	str	x19, [sp]
Lloh539:
	adrp	x0, l__unnamed_cfstring_.426@PAGE
Lloh540:
	add	x0, x0, l__unnamed_cfstring_.426@PAGEOFF
	bl	_rl_log
Ltmp202:
; %bb.478:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	ldr	x25, [sp, #232]                 ; 8-byte Folded Reload
	b	LBB6_146
LBB6_479:
Ltmp203:
LBB6_480:
	mov	x19, x1
	mov	x24, x0
	bl	_objc_end_catch
	b	LBB6_510
LBB6_481:
Ltmp395:
	b	LBB6_508
LBB6_482:
Ltmp627:
	mov	x24, x0
	cmp	w1, #1
	b.ne	LBB6_519
; %bb.483:
Ltmp628:
	mov	x0, x24
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_script_canvas_show.cold.6
Ltmp629:
	b	LBB6_105
LBB6_484:
Ltmp86:
	b	LBB6_496
LBB6_485:
Ltmp150:
	b	LBB6_505
LBB6_486:
Ltmp384:
	b	LBB6_505
LBB6_487:
Ltmp456:
	b	LBB6_505
LBB6_488:
Ltmp31:
	b	LBB6_496
LBB6_489:
Ltmp326:
	b	LBB6_505
LBB6_490:
Ltmp426:
	b	LBB6_508
LBB6_491:
Ltmp532:
LBB6_492:
	mov	x24, x0
LBB6_493:
	mov	x19, x1
	b	LBB6_510
LBB6_494:
Ltmp128:
	b	LBB6_496
LBB6_495:
Ltmp125:
LBB6_496:
	mov	x19, x1
	mov	x24, x0
LBB6_497:
	cmp	w19, #1
	b.ne	LBB6_519
; %bb.498:
	mov	x0, x24
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh541:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh542:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh543:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh544:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp129:
	str	x19, [sp]
Lloh545:
	adrp	x2, l__unnamed_cfstring_.289@PAGE
Lloh546:
	add	x2, x2, l__unnamed_cfstring_.289@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp130:
; %bb.499:
Ltmp131:
	mov	x20, x0
	bl	_sc_error
Ltmp132:
; %bb.500:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB6_272
LBB6_501:
Ltmp133:
	b	LBB6_517
LBB6_502:
Ltmp303:
	b	LBB6_505
LBB6_503:
Ltmp453:
	b	LBB6_505
LBB6_504:
Ltmp238:
LBB6_505:
	mov	x19, x1
	mov	x24, x0
	b	LBB6_510
LBB6_506:
Ltmp423:
	b	LBB6_508
LBB6_507:
Ltmp412:
LBB6_508:
	mov	x19, x1
	mov	x24, x0
	cmp	w19, #1
	b.ne	LBB6_510
; %bb.509:
	mov	x0, x24
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_310
LBB6_510:
	cmp	w19, #1
	b.ne	LBB6_519
; %bb.511:
	mov	x0, x24
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh547:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh548:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh549:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh550:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp598:
	str	x20, [sp]
Lloh551:
	adrp	x2, l__unnamed_cfstring_.464@PAGE
Lloh552:
	add	x2, x2, l__unnamed_cfstring_.464@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp599:
; %bb.512:
Ltmp601:
	mov	x19, x0
	bl	_objc_autorelease
Ltmp602:
; %bb.513:
	adrp	x8, _gWebView@PAGE
	ldr	x0, [x8, _gWebView@PAGEOFF]
	str	xzr, [x8, _gWebView@PAGEOFF]
Ltmp603:
	bl	_objc_release
Ltmp604:
; %bb.514:
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
Ltmp605:
	mov	x0, x20
	bl	_objc_release
Ltmp606:
; %bb.515:
	bl	_objc_end_catch
	b	LBB6_100
LBB6_516:
Ltmp600:
LBB6_517:
	mov	x24, x0
	bl	_objc_end_catch
	b	LBB6_519
LBB6_518:
Ltmp632:
	mov	x24, x0
LBB6_519:
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh6, Lloh7, Lloh8
	.loh AdrpLdrGotLdr	Lloh12, Lloh13, Lloh14
	.loh AdrpLdrGotLdr	Lloh9, Lloh10, Lloh11
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpLdrGotLdr	Lloh20, Lloh21, Lloh22
	.loh AdrpLdrGotLdr	Lloh17, Lloh18, Lloh19
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpAdrp	Lloh23, Lloh25
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpAdrp	Lloh35, Lloh37
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpAdd	Lloh43, Lloh44
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpAdrp	Lloh47, Lloh49
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpAdrp	Lloh55, Lloh57
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpLdrGotLdr	Lloh63, Lloh64, Lloh65
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpAdd	Lloh74, Lloh75
	.loh AdrpAdd	Lloh76, Lloh77
	.loh AdrpAdd	Lloh78, Lloh79
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpAdd	Lloh86, Lloh87
	.loh AdrpAdd	Lloh88, Lloh89
	.loh AdrpAdd	Lloh90, Lloh91
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpAdrp	Lloh106, Lloh107
	.loh AdrpAdrp	Lloh105, Lloh106
	.loh AdrpAdrp	Lloh104, Lloh105
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpAdd	Lloh110, Lloh111
	.loh AdrpAdd	Lloh112, Lloh113
	.loh AdrpAdd	Lloh114, Lloh115
	.loh AdrpAdd	Lloh116, Lloh117
	.loh AdrpAdd	Lloh118, Lloh119
	.loh AdrpAdd	Lloh120, Lloh121
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpAdd	Lloh126, Lloh127
	.loh AdrpAdd	Lloh128, Lloh129
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpAdd	Lloh132, Lloh133
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpAdrp	Lloh145, Lloh146
	.loh AdrpAdrp	Lloh144, Lloh145
	.loh AdrpAdrp	Lloh143, Lloh144
	.loh AdrpAdrp	Lloh142, Lloh143
	.loh AdrpAdrp	Lloh140, Lloh141
	.loh AdrpAdrp	Lloh139, Lloh140
	.loh AdrpAdrp	Lloh138, Lloh139
	.loh AdrpAdrp	Lloh137, Lloh138
	.loh AdrpAdrp	Lloh136, Lloh137
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpLdrGotLdr	Lloh152, Lloh153, Lloh154
	.loh AdrpLdrGotLdr	Lloh149, Lloh150, Lloh151
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpAdrp	Lloh159, Lloh160
	.loh AdrpAdd	Lloh162, Lloh163
	.loh AdrpAdd	Lloh164, Lloh165
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpAdd	Lloh168, Lloh169
	.loh AdrpAdd	Lloh170, Lloh171
	.loh AdrpAdd	Lloh172, Lloh173
	.loh AdrpAdd	Lloh174, Lloh175
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpAdd	Lloh182, Lloh183
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpAdrp	Lloh190, Lloh192
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpAdrp	Lloh188, Lloh190
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpAdrp	Lloh196, Lloh198
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpAdrp	Lloh194, Lloh196
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpLdr	Lloh214, Lloh215
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpLdrGot	Lloh222, Lloh223
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpAdrp	Lloh230, Lloh232
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpAdrp	Lloh234, Lloh235
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpAdd	Lloh240, Lloh241
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpAdd	Lloh236, Lloh237
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpAdd	Lloh250, Lloh251
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpAdrp	Lloh272, Lloh274
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpAdrp	Lloh262, Lloh264
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdrp	Lloh258, Lloh260
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpAdrp	Lloh256, Lloh258
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpAdrp	Lloh254, Lloh256
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpAdd	Lloh282, Lloh283
	.loh AdrpAdd	Lloh284, Lloh285
	.loh AdrpAdd	Lloh286, Lloh287
	.loh AdrpAdd	Lloh288, Lloh289
	.loh AdrpAdd	Lloh290, Lloh291
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpAdd	Lloh294, Lloh295
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpAdd	Lloh310, Lloh311
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdd	Lloh318, Lloh319
	.loh AdrpAdd	Lloh316, Lloh317
	.loh AdrpAdrp	Lloh314, Lloh316
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpAdd	Lloh326, Lloh327
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpAdd	Lloh332, Lloh333
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpAdrp	Lloh344, Lloh346
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdrp	Lloh348, Lloh350
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpAdrp	Lloh352, Lloh354
	.loh AdrpLdr	Lloh352, Lloh353
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpAdd	Lloh358, Lloh359
	.loh AdrpAdd	Lloh360, Lloh361
	.loh AdrpAdd	Lloh362, Lloh363
	.loh AdrpAdd	Lloh366, Lloh367
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdrGotLdr	Lloh368, Lloh369, Lloh370
	.loh AdrpAdd	Lloh371, Lloh372
	.loh AdrpAdd	Lloh373, Lloh374
	.loh AdrpAdd	Lloh379, Lloh380
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpAdrp	Lloh389, Lloh390
	.loh AdrpAdrp	Lloh388, Lloh389
	.loh AdrpAdrp	Lloh387, Lloh388
	.loh AdrpLdr	Lloh385, Lloh386
	.loh AdrpAdd	Lloh391, Lloh392
	.loh AdrpAdd	Lloh395, Lloh396
	.loh AdrpAdd	Lloh393, Lloh394
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpAdrp	Lloh397, Lloh399
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpLdr	Lloh405, Lloh406
	.loh AdrpAdrp	Lloh403, Lloh405
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpAdrp	Lloh409, Lloh411
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpAdrp	Lloh413, Lloh415
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdrp	Lloh421, Lloh423
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpAdrp	Lloh427, Lloh429
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpAdd	Lloh433, Lloh434
	.loh AdrpLdr	Lloh443, Lloh444
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpLdr	Lloh439, Lloh440
	.loh AdrpAdrp	Lloh437, Lloh439
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpAdrp	Lloh435, Lloh437
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpAdd	Lloh447, Lloh448
	.loh AdrpAdd	Lloh449, Lloh450
	.loh AdrpAdd	Lloh451, Lloh452
	.loh AdrpAdd	Lloh453, Lloh454
	.loh AdrpAdd	Lloh457, Lloh458
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpAdd	Lloh459, Lloh460
	.loh AdrpAdd	Lloh463, Lloh464
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdrp	Lloh468, Lloh469
	.loh AdrpAdrp	Lloh467, Lloh468
	.loh AdrpAdrp	Lloh477, Lloh478
	.loh AdrpAdrp	Lloh476, Lloh477
	.loh AdrpAdrp	Lloh475, Lloh476
	.loh AdrpAdrp	Lloh474, Lloh475
	.loh AdrpAdrp	Lloh473, Lloh474
	.loh AdrpAdrp	Lloh472, Lloh473
	.loh AdrpAdrp	Lloh471, Lloh472
	.loh AdrpAdrp	Lloh470, Lloh471
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpAdrp	Lloh483, Lloh484
	.loh AdrpAdrp	Lloh482, Lloh483
	.loh AdrpAdrp	Lloh481, Lloh482
	.loh AdrpAdrp	Lloh480, Lloh481
	.loh AdrpAdrp	Lloh479, Lloh480
	.loh AdrpLdr	Lloh486, Lloh487
	.loh AdrpLdr	Lloh488, Lloh489
	.loh AdrpLdr	Lloh490, Lloh491
	.loh AdrpLdr	Lloh492, Lloh493
	.loh AdrpLdr	Lloh494, Lloh495
	.loh AdrpLdr	Lloh496, Lloh497
	.loh AdrpLdr	Lloh498, Lloh499
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpLdr	Lloh502, Lloh503
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpAdrp	Lloh506, Lloh508
	.loh AdrpLdr	Lloh506, Lloh507
	.loh AdrpAdd	Lloh527, Lloh528
	.loh AdrpLdr	Lloh525, Lloh526
	.loh AdrpAdd	Lloh523, Lloh524
	.loh AdrpAdrp	Lloh520, Lloh522
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpAdrp	Lloh518, Lloh520
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpAdrp	Lloh516, Lloh518
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpLdr	Lloh531, Lloh532
	.loh AdrpAdrp	Lloh529, Lloh531
	.loh AdrpLdr	Lloh529, Lloh530
	.loh AdrpLdr	Lloh535, Lloh536
	.loh AdrpAdrp	Lloh533, Lloh535
	.loh AdrpLdr	Lloh533, Lloh534
	.loh AdrpLdr	Lloh537, Lloh538
	.loh AdrpAdd	Lloh539, Lloh540
	.loh AdrpAdd	Lloh545, Lloh546
	.loh AdrpLdr	Lloh543, Lloh544
	.loh AdrpAdrp	Lloh541, Lloh543
	.loh AdrpLdr	Lloh541, Lloh542
	.loh AdrpAdd	Lloh551, Lloh552
	.loh AdrpLdr	Lloh549, Lloh550
	.loh AdrpAdrp	Lloh547, Lloh549
	.loh AdrpLdr	Lloh547, Lloh548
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
	.uleb128 Ltmp128-Lfunc_begin0           ;     jumps to Ltmp128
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
	.uleb128 Ltmp128-Lfunc_begin0           ;     jumps to Ltmp128
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp35-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp36-Ltmp35                  ;   Call between Ltmp35 and Ltmp36
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp65-Ltmp36                  ;   Call between Ltmp36 and Ltmp65
	.uleb128 Ltmp128-Lfunc_begin0           ;     jumps to Ltmp128
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp65-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp66-Ltmp65                  ;   Call between Ltmp65 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp75-Ltmp66                  ;   Call between Ltmp66 and Ltmp75
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp75-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp76-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp83-Ltmp76                  ;   Call between Ltmp76 and Ltmp83
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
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
	.uleb128 Ltmp92-Ltmp87                  ;   Call between Ltmp87 and Ltmp92
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp92-Lfunc_begin0            ; >> Call Site 21 <<
	.uleb128 Ltmp93-Ltmp92                  ;   Call between Ltmp92 and Ltmp93
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp93-Lfunc_begin0            ; >> Call Site 22 <<
	.uleb128 Ltmp102-Ltmp93                 ;   Call between Ltmp93 and Ltmp102
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp102-Lfunc_begin0           ; >> Call Site 23 <<
	.uleb128 Ltmp103-Ltmp102                ;   Call between Ltmp102 and Ltmp103
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp103-Lfunc_begin0           ; >> Call Site 24 <<
	.uleb128 Ltmp120-Ltmp103                ;   Call between Ltmp103 and Ltmp120
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp120-Lfunc_begin0           ; >> Call Site 25 <<
	.uleb128 Ltmp121-Ltmp120                ;   Call between Ltmp120 and Ltmp121
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin0           ; >> Call Site 26 <<
	.uleb128 Ltmp122-Ltmp121                ;   Call between Ltmp121 and Ltmp122
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp122-Lfunc_begin0           ; >> Call Site 27 <<
	.uleb128 Ltmp623-Ltmp122                ;   Call between Ltmp122 and Ltmp623
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp623-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp624-Ltmp623                ;   Call between Ltmp623 and Ltmp624
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp625-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp626-Ltmp625                ;   Call between Ltmp625 and Ltmp626
	.uleb128 Ltmp627-Lfunc_begin0           ;     jumps to Ltmp627
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp630-Lfunc_begin0           ; >> Call Site 30 <<
	.uleb128 Ltmp631-Ltmp630                ;   Call between Ltmp630 and Ltmp631
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp124-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp134-Ltmp124                ;   Call between Ltmp124 and Ltmp134
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp134-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp135-Ltmp134                ;   Call between Ltmp134 and Ltmp135
	.uleb128 Ltmp136-Lfunc_begin0           ;     jumps to Ltmp136
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp137-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp138-Ltmp137                ;   Call between Ltmp137 and Ltmp138
	.uleb128 Ltmp139-Lfunc_begin0           ;     jumps to Ltmp139
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp140-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp149-Ltmp140                ;   Call between Ltmp140 and Ltmp149
	.uleb128 Ltmp150-Lfunc_begin0           ;     jumps to Ltmp150
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp151-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp152-Ltmp151                ;   Call between Ltmp151 and Ltmp152
	.uleb128 Ltmp153-Lfunc_begin0           ;     jumps to Ltmp153
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp152-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp154-Ltmp152                ;   Call between Ltmp152 and Ltmp154
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp154-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp155-Ltmp154                ;   Call between Ltmp154 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin0           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp157-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin0           ;     jumps to Ltmp159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp158-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp160-Ltmp158                ;   Call between Ltmp158 and Ltmp160
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp160-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp171-Ltmp160                ;   Call between Ltmp160 and Ltmp171
	.uleb128 Ltmp384-Lfunc_begin0           ;     jumps to Ltmp384
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp172-Ltmp171                ;   Call between Ltmp171 and Ltmp172
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp172-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp173-Ltmp172                ;   Call between Ltmp172 and Ltmp173
	.uleb128 Ltmp384-Lfunc_begin0           ;     jumps to Ltmp384
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp174-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp179-Ltmp174                ;   Call between Ltmp174 and Ltmp179
	.uleb128 Ltmp200-Lfunc_begin0           ;     jumps to Ltmp200
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp179-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp180-Ltmp179                ;   Call between Ltmp179 and Ltmp180
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp180-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp189-Ltmp180                ;   Call between Ltmp180 and Ltmp189
	.uleb128 Ltmp200-Lfunc_begin0           ;     jumps to Ltmp200
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp189-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp190-Ltmp189                ;   Call between Ltmp189 and Ltmp190
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp190-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp199-Ltmp190                ;   Call between Ltmp190 and Ltmp199
	.uleb128 Ltmp200-Lfunc_begin0           ;     jumps to Ltmp200
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp204-Ltmp199                ;   Call between Ltmp199 and Ltmp204
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp204-Lfunc_begin0           ; >> Call Site 50 <<
	.uleb128 Ltmp205-Ltmp204                ;   Call between Ltmp204 and Ltmp205
	.uleb128 Ltmp384-Lfunc_begin0           ;     jumps to Ltmp384
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp205-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp206-Ltmp205                ;   Call between Ltmp205 and Ltmp206
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp206-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp207-Ltmp206                ;   Call between Ltmp206 and Ltmp207
	.uleb128 Ltmp384-Lfunc_begin0           ;     jumps to Ltmp384
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp208-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp221-Ltmp208                ;   Call between Ltmp208 and Ltmp221
	.uleb128 Ltmp326-Lfunc_begin0           ;     jumps to Ltmp326
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp222-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp231-Ltmp222                ;   Call between Ltmp222 and Ltmp231
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp232-Lfunc_begin0           ; >> Call Site 55 <<
	.uleb128 Ltmp237-Ltmp232                ;   Call between Ltmp232 and Ltmp237
	.uleb128 Ltmp238-Lfunc_begin0           ;     jumps to Ltmp238
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp308-Lfunc_begin0           ; >> Call Site 56 <<
	.uleb128 Ltmp240-Ltmp308                ;   Call between Ltmp308 and Ltmp240
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp241-Lfunc_begin0           ; >> Call Site 57 <<
	.uleb128 Ltmp246-Ltmp241                ;   Call between Ltmp241 and Ltmp246
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp247-Lfunc_begin0           ; >> Call Site 58 <<
	.uleb128 Ltmp248-Ltmp247                ;   Call between Ltmp247 and Ltmp248
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin0           ; >> Call Site 59 <<
	.uleb128 Ltmp264-Ltmp249                ;   Call between Ltmp249 and Ltmp264
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp265-Lfunc_begin0           ; >> Call Site 60 <<
	.uleb128 Ltmp266-Ltmp265                ;   Call between Ltmp265 and Ltmp266
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp267-Lfunc_begin0           ; >> Call Site 61 <<
	.uleb128 Ltmp294-Ltmp267                ;   Call between Ltmp267 and Ltmp294
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp295-Lfunc_begin0           ; >> Call Site 62 <<
	.uleb128 Ltmp296-Ltmp295                ;   Call between Ltmp295 and Ltmp296
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp297-Lfunc_begin0           ; >> Call Site 63 <<
	.uleb128 Ltmp278-Ltmp297                ;   Call between Ltmp297 and Ltmp278
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp279-Lfunc_begin0           ; >> Call Site 64 <<
	.uleb128 Ltmp280-Ltmp279                ;   Call between Ltmp279 and Ltmp280
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp281-Lfunc_begin0           ; >> Call Site 65 <<
	.uleb128 Ltmp302-Ltmp281                ;   Call between Ltmp281 and Ltmp302
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp304-Lfunc_begin0           ; >> Call Site 66 <<
	.uleb128 Ltmp313-Ltmp304                ;   Call between Ltmp304 and Ltmp313
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp314-Lfunc_begin0           ; >> Call Site 67 <<
	.uleb128 Ltmp319-Ltmp314                ;   Call between Ltmp314 and Ltmp319
	.uleb128 Ltmp326-Lfunc_begin0           ;     jumps to Ltmp326
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp320-Lfunc_begin0           ; >> Call Site 68 <<
	.uleb128 Ltmp323-Ltmp320                ;   Call between Ltmp320 and Ltmp323
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp324-Lfunc_begin0           ; >> Call Site 69 <<
	.uleb128 Ltmp325-Ltmp324                ;   Call between Ltmp324 and Ltmp325
	.uleb128 Ltmp326-Lfunc_begin0           ;     jumps to Ltmp326
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp327-Lfunc_begin0           ; >> Call Site 70 <<
	.uleb128 Ltmp332-Ltmp327                ;   Call between Ltmp327 and Ltmp332
	.uleb128 Ltmp384-Lfunc_begin0           ;     jumps to Ltmp384
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp333-Lfunc_begin0           ; >> Call Site 71 <<
	.uleb128 Ltmp336-Ltmp333                ;   Call between Ltmp333 and Ltmp336
	.uleb128 Ltmp337-Lfunc_begin0           ;     jumps to Ltmp337
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp340-Lfunc_begin0           ; >> Call Site 72 <<
	.uleb128 Ltmp341-Ltmp340                ;   Call between Ltmp340 and Ltmp341
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp342-Lfunc_begin0           ; >> Call Site 73 <<
	.uleb128 Ltmp345-Ltmp342                ;   Call between Ltmp342 and Ltmp345
	.uleb128 Ltmp346-Lfunc_begin0           ;     jumps to Ltmp346
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp349-Lfunc_begin0           ; >> Call Site 74 <<
	.uleb128 Ltmp350-Ltmp349                ;   Call between Ltmp349 and Ltmp350
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin0           ; >> Call Site 75 <<
	.uleb128 Ltmp354-Ltmp351                ;   Call between Ltmp351 and Ltmp354
	.uleb128 Ltmp355-Lfunc_begin0           ;     jumps to Ltmp355
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp358-Lfunc_begin0           ; >> Call Site 76 <<
	.uleb128 Ltmp359-Ltmp358                ;   Call between Ltmp358 and Ltmp359
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp360-Lfunc_begin0           ; >> Call Site 77 <<
	.uleb128 Ltmp363-Ltmp360                ;   Call between Ltmp360 and Ltmp363
	.uleb128 Ltmp364-Lfunc_begin0           ;     jumps to Ltmp364
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp367-Lfunc_begin0           ; >> Call Site 78 <<
	.uleb128 Ltmp368-Ltmp367                ;   Call between Ltmp367 and Ltmp368
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp369-Lfunc_begin0           ; >> Call Site 79 <<
	.uleb128 Ltmp372-Ltmp369                ;   Call between Ltmp369 and Ltmp372
	.uleb128 Ltmp373-Lfunc_begin0           ;     jumps to Ltmp373
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp376-Lfunc_begin0           ; >> Call Site 80 <<
	.uleb128 Ltmp377-Ltmp376                ;   Call between Ltmp376 and Ltmp377
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp377-Lfunc_begin0           ; >> Call Site 81 <<
	.uleb128 Ltmp378-Ltmp377                ;   Call between Ltmp377 and Ltmp378
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp378-Lfunc_begin0           ; >> Call Site 82 <<
	.uleb128 Ltmp383-Ltmp378                ;   Call between Ltmp378 and Ltmp383
	.uleb128 Ltmp384-Lfunc_begin0           ;     jumps to Ltmp384
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp385-Lfunc_begin0           ; >> Call Site 83 <<
	.uleb128 Ltmp386-Ltmp385                ;   Call between Ltmp385 and Ltmp386
	.uleb128 Ltmp387-Lfunc_begin0           ;     jumps to Ltmp387
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp388-Lfunc_begin0           ; >> Call Site 84 <<
	.uleb128 Ltmp389-Ltmp388                ;   Call between Ltmp388 and Ltmp389
	.uleb128 Ltmp390-Lfunc_begin0           ;     jumps to Ltmp390
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp126-Lfunc_begin0           ; >> Call Site 85 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp128-Lfunc_begin0           ;     jumps to Ltmp128
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp127-Lfunc_begin0           ; >> Call Site 86 <<
	.uleb128 Ltmp391-Ltmp127                ;   Call between Ltmp127 and Ltmp391
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp391-Lfunc_begin0           ; >> Call Site 87 <<
	.uleb128 Ltmp394-Ltmp391                ;   Call between Ltmp391 and Ltmp394
	.uleb128 Ltmp395-Lfunc_begin0           ;     jumps to Ltmp395
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp396-Lfunc_begin0           ; >> Call Site 88 <<
	.uleb128 Ltmp397-Ltmp396                ;   Call between Ltmp396 and Ltmp397
	.uleb128 Ltmp412-Lfunc_begin0           ;     jumps to Ltmp412
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp398-Lfunc_begin0           ; >> Call Site 89 <<
	.uleb128 Ltmp399-Ltmp398                ;   Call between Ltmp398 and Ltmp399
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp400-Lfunc_begin0           ; >> Call Site 90 <<
	.uleb128 Ltmp405-Ltmp400                ;   Call between Ltmp400 and Ltmp405
	.uleb128 Ltmp412-Lfunc_begin0           ;     jumps to Ltmp412
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp406-Lfunc_begin0           ; >> Call Site 91 <<
	.uleb128 Ltmp407-Ltmp406                ;   Call between Ltmp406 and Ltmp407
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp408-Lfunc_begin0           ; >> Call Site 92 <<
	.uleb128 Ltmp411-Ltmp408                ;   Call between Ltmp408 and Ltmp411
	.uleb128 Ltmp412-Lfunc_begin0           ;     jumps to Ltmp412
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp413-Lfunc_begin0           ; >> Call Site 93 <<
	.uleb128 Ltmp414-Ltmp413                ;   Call between Ltmp413 and Ltmp414
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp415-Lfunc_begin0           ; >> Call Site 94 <<
	.uleb128 Ltmp416-Ltmp415                ;   Call between Ltmp415 and Ltmp416
	.uleb128 Ltmp423-Lfunc_begin0           ;     jumps to Ltmp423
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp417-Lfunc_begin0           ; >> Call Site 95 <<
	.uleb128 Ltmp418-Ltmp417                ;   Call between Ltmp417 and Ltmp418
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp419-Lfunc_begin0           ; >> Call Site 96 <<
	.uleb128 Ltmp422-Ltmp419                ;   Call between Ltmp419 and Ltmp422
	.uleb128 Ltmp423-Lfunc_begin0           ;     jumps to Ltmp423
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp424-Lfunc_begin0           ; >> Call Site 97 <<
	.uleb128 Ltmp425-Ltmp424                ;   Call between Ltmp424 and Ltmp425
	.uleb128 Ltmp426-Lfunc_begin0           ;     jumps to Ltmp426
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp427-Lfunc_begin0           ; >> Call Site 98 <<
	.uleb128 Ltmp432-Ltmp427                ;   Call between Ltmp427 and Ltmp432
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp433-Lfunc_begin0           ; >> Call Site 99 <<
	.uleb128 Ltmp434-Ltmp433                ;   Call between Ltmp433 and Ltmp434
	.uleb128 Ltmp435-Lfunc_begin0           ;     jumps to Ltmp435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp436-Lfunc_begin0           ; >> Call Site 100 <<
	.uleb128 Ltmp441-Ltmp436                ;   Call between Ltmp436 and Ltmp441
	.uleb128 Ltmp448-Lfunc_begin0           ;     jumps to Ltmp448
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp442-Lfunc_begin0           ; >> Call Site 101 <<
	.uleb128 Ltmp445-Ltmp442                ;   Call between Ltmp442 and Ltmp445
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp446-Lfunc_begin0           ; >> Call Site 102 <<
	.uleb128 Ltmp447-Ltmp446                ;   Call between Ltmp446 and Ltmp447
	.uleb128 Ltmp448-Lfunc_begin0           ;     jumps to Ltmp448
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp449-Lfunc_begin0           ; >> Call Site 103 <<
	.uleb128 Ltmp452-Ltmp449                ;   Call between Ltmp449 and Ltmp452
	.uleb128 Ltmp453-Lfunc_begin0           ;     jumps to Ltmp453
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp454-Lfunc_begin0           ; >> Call Site 104 <<
	.uleb128 Ltmp455-Ltmp454                ;   Call between Ltmp454 and Ltmp455
	.uleb128 Ltmp456-Lfunc_begin0           ;     jumps to Ltmp456
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp457-Lfunc_begin0           ; >> Call Site 105 <<
	.uleb128 Ltmp458-Ltmp457                ;   Call between Ltmp457 and Ltmp458
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp459-Lfunc_begin0           ; >> Call Site 106 <<
	.uleb128 Ltmp464-Ltmp459                ;   Call between Ltmp459 and Ltmp464
	.uleb128 Ltmp465-Lfunc_begin0           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp475-Lfunc_begin0           ; >> Call Site 107 <<
	.uleb128 Ltmp478-Ltmp475                ;   Call between Ltmp475 and Ltmp478
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp479-Lfunc_begin0           ; >> Call Site 108 <<
	.uleb128 Ltmp484-Ltmp479                ;   Call between Ltmp479 and Ltmp484
	.uleb128 Ltmp485-Lfunc_begin0           ;     jumps to Ltmp485
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp495-Lfunc_begin0           ; >> Call Site 109 <<
	.uleb128 Ltmp498-Ltmp495                ;   Call between Ltmp495 and Ltmp498
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp498-Lfunc_begin0           ; >> Call Site 110 <<
	.uleb128 Ltmp499-Ltmp498                ;   Call between Ltmp498 and Ltmp499
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp499-Lfunc_begin0           ; >> Call Site 111 <<
	.uleb128 Ltmp504-Ltmp499                ;   Call between Ltmp499 and Ltmp504
	.uleb128 Ltmp543-Lfunc_begin0           ;     jumps to Ltmp543
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp505-Lfunc_begin0           ; >> Call Site 112 <<
	.uleb128 Ltmp510-Ltmp505                ;   Call between Ltmp505 and Ltmp510
	.uleb128 Ltmp532-Lfunc_begin0           ;     jumps to Ltmp532
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp511-Lfunc_begin0           ; >> Call Site 113 <<
	.uleb128 Ltmp512-Ltmp511                ;   Call between Ltmp511 and Ltmp512
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp513-Lfunc_begin0           ; >> Call Site 114 <<
	.uleb128 Ltmp514-Ltmp513                ;   Call between Ltmp513 and Ltmp514
	.uleb128 Ltmp532-Lfunc_begin0           ;     jumps to Ltmp532
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp515-Lfunc_begin0           ; >> Call Site 115 <<
	.uleb128 Ltmp522-Ltmp515                ;   Call between Ltmp515 and Ltmp522
	.uleb128 Ltmp523-Lfunc_begin0           ;     jumps to Ltmp523
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp524-Lfunc_begin0           ; >> Call Site 116 <<
	.uleb128 Ltmp525-Ltmp524                ;   Call between Ltmp524 and Ltmp525
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp526-Lfunc_begin0           ; >> Call Site 117 <<
	.uleb128 Ltmp531-Ltmp526                ;   Call between Ltmp526 and Ltmp531
	.uleb128 Ltmp532-Lfunc_begin0           ;     jumps to Ltmp532
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp533-Lfunc_begin0           ; >> Call Site 118 <<
	.uleb128 Ltmp540-Ltmp533                ;   Call between Ltmp533 and Ltmp540
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp540-Lfunc_begin0           ; >> Call Site 119 <<
	.uleb128 Ltmp541-Ltmp540                ;   Call between Ltmp540 and Ltmp541
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp541-Lfunc_begin0           ; >> Call Site 120 <<
	.uleb128 Ltmp542-Ltmp541                ;   Call between Ltmp541 and Ltmp542
	.uleb128 Ltmp543-Lfunc_begin0           ;     jumps to Ltmp543
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp544-Lfunc_begin0           ; >> Call Site 121 <<
	.uleb128 Ltmp547-Ltmp544                ;   Call between Ltmp544 and Ltmp547
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp548-Lfunc_begin0           ; >> Call Site 122 <<
	.uleb128 Ltmp553-Ltmp548                ;   Call between Ltmp548 and Ltmp553
	.uleb128 Ltmp554-Lfunc_begin0           ;     jumps to Ltmp554
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp555-Lfunc_begin0           ; >> Call Site 123 <<
	.uleb128 Ltmp558-Ltmp555                ;   Call between Ltmp555 and Ltmp558
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp559-Lfunc_begin0           ; >> Call Site 124 <<
	.uleb128 Ltmp560-Ltmp559                ;   Call between Ltmp559 and Ltmp560
	.uleb128 Ltmp597-Lfunc_begin0           ;     jumps to Ltmp597
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp560-Lfunc_begin0           ; >> Call Site 125 <<
	.uleb128 Ltmp561-Ltmp560                ;   Call between Ltmp560 and Ltmp561
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp561-Lfunc_begin0           ; >> Call Site 126 <<
	.uleb128 Ltmp562-Ltmp561                ;   Call between Ltmp561 and Ltmp562
	.uleb128 Ltmp597-Lfunc_begin0           ;     jumps to Ltmp597
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp562-Lfunc_begin0           ; >> Call Site 127 <<
	.uleb128 Ltmp563-Ltmp562                ;   Call between Ltmp562 and Ltmp563
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp563-Lfunc_begin0           ; >> Call Site 128 <<
	.uleb128 Ltmp564-Ltmp563                ;   Call between Ltmp563 and Ltmp564
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp565-Lfunc_begin0           ; >> Call Site 129 <<
	.uleb128 Ltmp566-Ltmp565                ;   Call between Ltmp565 and Ltmp566
	.uleb128 Ltmp597-Lfunc_begin0           ;     jumps to Ltmp597
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp567-Lfunc_begin0           ; >> Call Site 130 <<
	.uleb128 Ltmp568-Ltmp567                ;   Call between Ltmp567 and Ltmp568
	.uleb128 Ltmp569-Lfunc_begin0           ;     jumps to Ltmp569
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp570-Lfunc_begin0           ; >> Call Site 131 <<
	.uleb128 Ltmp571-Ltmp570                ;   Call between Ltmp570 and Ltmp571
	.uleb128 Ltmp572-Lfunc_begin0           ;     jumps to Ltmp572
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp573-Lfunc_begin0           ; >> Call Site 132 <<
	.uleb128 Ltmp574-Ltmp573                ;   Call between Ltmp573 and Ltmp574
	.uleb128 Ltmp575-Lfunc_begin0           ;     jumps to Ltmp575
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp576-Lfunc_begin0           ; >> Call Site 133 <<
	.uleb128 Ltmp585-Ltmp576                ;   Call between Ltmp576 and Ltmp585
	.uleb128 Ltmp586-Lfunc_begin0           ;     jumps to Ltmp586
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp587-Lfunc_begin0           ; >> Call Site 134 <<
	.uleb128 Ltmp590-Ltmp587                ;   Call between Ltmp587 and Ltmp590
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp591-Lfunc_begin0           ; >> Call Site 135 <<
	.uleb128 Ltmp596-Ltmp591                ;   Call between Ltmp591 and Ltmp596
	.uleb128 Ltmp597-Lfunc_begin0           ;     jumps to Ltmp597
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp607-Lfunc_begin0           ; >> Call Site 136 <<
	.uleb128 Ltmp622-Ltmp607                ;   Call between Ltmp607 and Ltmp622
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp622-Lfunc_begin0           ; >> Call Site 137 <<
	.uleb128 Ltmp374-Ltmp622                ;   Call between Ltmp622 and Ltmp374
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp374-Lfunc_begin0           ; >> Call Site 138 <<
	.uleb128 Ltmp339-Ltmp374                ;   Call between Ltmp374 and Ltmp339
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp339-Lfunc_begin0           ; >> Call Site 139 <<
	.uleb128 Ltmp486-Ltmp339                ;   Call between Ltmp339 and Ltmp486
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp486-Lfunc_begin0           ; >> Call Site 140 <<
	.uleb128 Ltmp489-Ltmp486                ;   Call between Ltmp486 and Ltmp489
	.uleb128 Ltmp490-Lfunc_begin0           ;     jumps to Ltmp490
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp491-Lfunc_begin0           ; >> Call Site 141 <<
	.uleb128 Ltmp494-Ltmp491                ;   Call between Ltmp491 and Ltmp494
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp494-Lfunc_begin0           ; >> Call Site 142 <<
	.uleb128 Ltmp466-Ltmp494                ;   Call between Ltmp494 and Ltmp466
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp466-Lfunc_begin0           ; >> Call Site 143 <<
	.uleb128 Ltmp469-Ltmp466                ;   Call between Ltmp466 and Ltmp469
	.uleb128 Ltmp470-Lfunc_begin0           ;     jumps to Ltmp470
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp471-Lfunc_begin0           ; >> Call Site 144 <<
	.uleb128 Ltmp474-Ltmp471                ;   Call between Ltmp471 and Ltmp474
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp474-Lfunc_begin0           ; >> Call Site 145 <<
	.uleb128 Ltmp201-Ltmp474                ;   Call between Ltmp474 and Ltmp201
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp201-Lfunc_begin0           ; >> Call Site 146 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp203-Lfunc_begin0           ;     jumps to Ltmp203
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp202-Lfunc_begin0           ; >> Call Site 147 <<
	.uleb128 Ltmp628-Ltmp202                ;   Call between Ltmp202 and Ltmp628
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp628-Lfunc_begin0           ; >> Call Site 148 <<
	.uleb128 Ltmp629-Ltmp628                ;   Call between Ltmp628 and Ltmp629
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp629-Lfunc_begin0           ; >> Call Site 149 <<
	.uleb128 Ltmp129-Ltmp629                ;   Call between Ltmp629 and Ltmp129
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin0           ; >> Call Site 150 <<
	.uleb128 Ltmp132-Ltmp129                ;   Call between Ltmp129 and Ltmp132
	.uleb128 Ltmp133-Lfunc_begin0           ;     jumps to Ltmp133
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp132-Lfunc_begin0           ; >> Call Site 151 <<
	.uleb128 Ltmp598-Ltmp132                ;   Call between Ltmp132 and Ltmp598
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp598-Lfunc_begin0           ; >> Call Site 152 <<
	.uleb128 Ltmp599-Ltmp598                ;   Call between Ltmp598 and Ltmp599
	.uleb128 Ltmp600-Lfunc_begin0           ;     jumps to Ltmp600
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp601-Lfunc_begin0           ; >> Call Site 153 <<
	.uleb128 Ltmp606-Ltmp601                ;   Call between Ltmp601 and Ltmp606
	.uleb128 Ltmp632-Lfunc_begin0           ;     jumps to Ltmp632
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp606-Lfunc_begin0           ; >> Call Site 154 <<
	.uleb128 Lfunc_end0-Ltmp606             ;   Call between Ltmp606 and Lfunc_end0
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
Ltmp1274:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1274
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
Lloh553:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh554:
	adrp	x8, _gWin@PAGE
Lloh555:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB7_2
; %bb.1:
Lloh556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh557:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp633:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp634:
LBB7_2:
Lloh558:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh559:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh560:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh561:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh562:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh563:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh564:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh565:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh566:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh567:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh568:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB7_3:
Ltmp635:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_2
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpAdrp	Lloh553, Lloh554
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpAdrp	Lloh567, Lloh568
	.loh AdrpAdrp	Lloh566, Lloh567
	.loh AdrpAdrp	Lloh565, Lloh566
	.loh AdrpAdrp	Lloh564, Lloh565
	.loh AdrpAdrp	Lloh562, Lloh563
	.loh AdrpAdrp	Lloh561, Lloh562
	.loh AdrpAdrp	Lloh560, Lloh561
	.loh AdrpAdrp	Lloh559, Lloh560
	.loh AdrpAdrp	Lloh558, Lloh559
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
	.uleb128 Ltmp633-Lfunc_begin1           ; >> Call Site 1 <<
	.uleb128 Ltmp634-Ltmp633                ;   Call between Ltmp633 and Ltmp634
	.uleb128 Ltmp635-Lfunc_begin1           ;     jumps to Ltmp635
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp634-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Lfunc_end1-Ltmp634             ;   Call between Ltmp634 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1275:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1275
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
Lloh569:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.541@PAGE
Lloh570:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.541@PAGEOFF]
Ltmp636:
	bl	_objc_msgSend
Ltmp637:
LBB8_2:
	ldr	x0, [x19, _gWebView@PAGEOFF]
	str	xzr, [x19, _gWebView@PAGEOFF]
	bl	_objc_release
Lloh571:
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
Lloh572:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh573:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh574:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh575:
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
Lloh576:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh577:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh578:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh579:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh580:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh581:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh582:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh583:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh584:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh585:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh586:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh587:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh588:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh589:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh590:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh591:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Lloh592:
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
	tbz	x16, #62, Ltmp1276
	brk	#0xc471
Ltmp1276:
	b	_objc_release
LBB8_3:
Ltmp638:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_2
	.loh AdrpLdr	Lloh569, Lloh570
	.loh AdrpAdrp	Lloh591, Lloh592
	.loh AdrpAdrp	Lloh590, Lloh591
	.loh AdrpAdrp	Lloh589, Lloh590
	.loh AdrpAdrp	Lloh588, Lloh589
	.loh AdrpAdrp	Lloh587, Lloh588
	.loh AdrpAdrp	Lloh586, Lloh587
	.loh AdrpAdrp	Lloh585, Lloh586
	.loh AdrpAdrp	Lloh584, Lloh585
	.loh AdrpAdrp	Lloh583, Lloh584
	.loh AdrpAdrp	Lloh582, Lloh583
	.loh AdrpAdrp	Lloh581, Lloh582
	.loh AdrpAdrp	Lloh580, Lloh581
	.loh AdrpAdrp	Lloh579, Lloh580
	.loh AdrpAdrp	Lloh578, Lloh579
	.loh AdrpAdrp	Lloh577, Lloh578
	.loh AdrpAdrp	Lloh576, Lloh577
	.loh AdrpAdrp	Lloh574, Lloh575
	.loh AdrpAdrp	Lloh572, Lloh573
	.loh AdrpAdrp	Lloh571, Lloh572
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
	.uleb128 Ltmp636-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp636
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp636-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp637-Ltmp636                ;   Call between Ltmp636 and Ltmp637
	.uleb128 Ltmp638-Lfunc_begin2           ;     jumps to Ltmp638
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp637-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp637             ;   Call between Ltmp637 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1277:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1277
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
Lloh593:
	adrp	x9, _gWebView@PAGE
Lloh594:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB10_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh595:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh596:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
	b	LBB10_12
LBB10_3:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh597:
	adrp	x9, _gWebView@PAGE
Lloh598:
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
Lloh599:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh600:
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
Lloh601:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh602:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh603:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh604:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.8:
	ldr	x22, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh605:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh606:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh607:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh608:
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
Lloh609:
	adrp	x8, l__unnamed_cfstring_.24@PAGE
Lloh610:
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
Lloh611:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh612:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp639:
	str	x19, [sp]
Lloh613:
	adrp	x2, l__unnamed_cfstring_.41@PAGE
Lloh614:
	add	x2, x2, l__unnamed_cfstring_.41@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp640:
; %bb.19:
	mov	x23, x0
Lloh615:
	adrp	x8, _gWebView@PAGE
Lloh616:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh618:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp641:
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp642:
; %bb.20:
	mov	x0, x23
	bl	_objc_release
	bl	_CACurrentMediaTime
	fsub	d0, d0, d8
Lloh619:
	adrp	x8, lCPI10_0@PAGE
Lloh620:
	ldr	d1, [x8, lCPI10_0@PAGEOFF]
	fmul	d0, d0, d1
Lloh621:
	adrp	x8, lCPI10_1@PAGE
Lloh622:
	ldr	d1, [x8, lCPI10_1@PAGEOFF]
	fcmp	d0, d1
	movi.2d	v1, #0000000000000000
	fccmp	d0, d1, #8, le
	fcsel	d8, d1, d0, lt
Lloh623:
	adrp	x8, _gLastSendMs@PAGE
	str	d8, [x8, _gLastSendMs@PAGEOFF]
	bl	_CACurrentMediaTime
	str	d0, [x27, _gLastSendAt@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh624:
	adrp	x8, lCPI10_2@PAGE
Lloh625:
	ldr	d1, [x8, lCPI10_2@PAGEOFF]
	fmul	d1, d8, d1
Lloh626:
	adrp	x8, lCPI10_3@PAGE
Lloh627:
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
Lloh628:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh629:
	adrp	x8, _gBackpressureDrops@PAGE
	ldr	x9, [x8, _gBackpressureDrops@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gBackpressureDrops@PAGEOFF]
Lloh630:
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
Lloh631:
	adrp	x9, l__unnamed_cfstring_.35@PAGE
Lloh632:
	add	x9, x9, l__unnamed_cfstring_.35@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh633:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh634:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh635:
	adrp	x2, l__unnamed_cfstring_.38@PAGE
Lloh636:
	add	x2, x2, l__unnamed_cfstring_.38@PAGEOFF
	b	LBB10_9
LBB10_25:
Ltmp643:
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
Ltmp644:
	str	x21, [sp]
Lloh637:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh638:
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp645:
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
Ltmp646:
	mov	x21, x0
	bl	_objc_end_catch
LBB10_33:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh593, Lloh594
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpLdr	Lloh597, Lloh598
	.loh AdrpLdr	Lloh599, Lloh600
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpAdrp	Lloh601, Lloh602
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpLdr	Lloh605, Lloh606
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpAdd	Lloh613, Lloh614
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpLdr	Lloh617, Lloh618
	.loh AdrpAdrp	Lloh615, Lloh617
	.loh AdrpLdr	Lloh615, Lloh616
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpAdrp	Lloh624, Lloh626
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpAdrp	Lloh621, Lloh623
	.loh AdrpLdr	Lloh621, Lloh622
	.loh AdrpAdrp	Lloh619, Lloh621
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdrp	Lloh629, Lloh630
	.loh AdrpAdrp	Lloh628, Lloh629
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpAdd	Lloh635, Lloh636
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpAdd	Lloh637, Lloh638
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
	.uleb128 Ltmp639-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp639
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp639-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp642-Ltmp639                ;   Call between Ltmp639 and Ltmp642
	.uleb128 Ltmp643-Lfunc_begin3           ;     jumps to Ltmp643
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp642-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp644-Ltmp642                ;   Call between Ltmp642 and Ltmp644
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp644-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp645-Ltmp644                ;   Call between Ltmp644 and Ltmp645
	.uleb128 Ltmp646-Lfunc_begin3           ;     jumps to Ltmp646
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp645-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Lfunc_end3-Ltmp645             ;   Call between Ltmp645 and Lfunc_end3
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
Ltmp1278:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1278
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
Lloh639:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh640:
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
Lloh641:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh642:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
	str	x8, [x20]
	b	LBB11_27
LBB11_7:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB11_9
; %bb.8:
Lloh643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB11_9:
	adrp	x23, _gCustomHTML@PAGE
	ldr	x8, [x23, _gCustomHTML@PAGEOFF]
	str	x0, [x23, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh645:
	adrp	x8, _gWebView@PAGE
Lloh646:
	ldr	x22, [x8, _gWebView@PAGEOFF]
	cbz	x22, LBB11_13
; %bb.10:
	ldr	x0, [x23, _gCustomHTML@PAGEOFF]
Ltmp647:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp648:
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
Ltmp649:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp650:
; %bb.15:
	mov	x23, x0
LBB11_16:
Lloh647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh648:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp651:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp652:
; %bb.17:
	cbnz	x21, LBB11_19
; %bb.18:
	mov	x0, x23
	bl	_objc_release
LBB11_19:
Ltmp653:
	bl	_CACurrentMediaTime
Ltmp654:
; %bb.20:
Lloh649:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh650:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh651:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh652:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh653:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh654:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh655:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh656:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh657:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh658:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh659:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh660:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh661:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh662:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh663:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh664:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh665:
	adrp	x8, _gLastBytes@PAGE
	mov	w21, #1                         ; =0x1
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	b	LBB11_27
LBB11_21:
Ltmp655:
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
Lloh666:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh667:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp656:
	str	x21, [sp]
Lloh668:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh669:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp657:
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
Ltmp658:
	mov	x21, x0
	bl	_objc_end_catch
LBB11_29:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh639, Lloh640
	.loh AdrpAdd	Lloh641, Lloh642
	.loh AdrpLdr	Lloh643, Lloh644
	.loh AdrpLdr	Lloh645, Lloh646
	.loh AdrpLdr	Lloh647, Lloh648
	.loh AdrpAdrp	Lloh664, Lloh665
	.loh AdrpAdrp	Lloh663, Lloh664
	.loh AdrpAdrp	Lloh662, Lloh663
	.loh AdrpAdrp	Lloh661, Lloh662
	.loh AdrpAdrp	Lloh659, Lloh660
	.loh AdrpAdrp	Lloh658, Lloh659
	.loh AdrpAdrp	Lloh657, Lloh658
	.loh AdrpAdrp	Lloh656, Lloh657
	.loh AdrpAdrp	Lloh655, Lloh656
	.loh AdrpAdrp	Lloh654, Lloh655
	.loh AdrpAdrp	Lloh653, Lloh654
	.loh AdrpAdrp	Lloh652, Lloh653
	.loh AdrpAdrp	Lloh650, Lloh651
	.loh AdrpAdrp	Lloh649, Lloh650
	.loh AdrpAdd	Lloh668, Lloh669
	.loh AdrpLdr	Lloh666, Lloh667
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
	.uleb128 Ltmp647-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp647
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp647-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp652-Ltmp647                ;   Call between Ltmp647 and Ltmp652
	.uleb128 Ltmp655-Lfunc_begin4           ;     jumps to Ltmp655
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp652-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp653-Ltmp652                ;   Call between Ltmp652 and Ltmp653
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp653-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp654-Ltmp653                ;   Call between Ltmp653 and Ltmp654
	.uleb128 Ltmp655-Lfunc_begin4           ;     jumps to Ltmp655
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp654-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp656-Ltmp654                ;   Call between Ltmp654 and Ltmp656
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp656-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp657-Ltmp656                ;   Call between Ltmp656 and Ltmp657
	.uleb128 Ltmp658-Lfunc_begin4           ;     jumps to Ltmp658
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp657-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Lfunc_end4-Ltmp657             ;   Call between Ltmp657 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1279:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1279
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
Lloh670:
	adrp	x9, _gWebView@PAGE
Lloh671:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB12_6
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh672:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh673:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
LBB12_3:
	str	x8, [x20]
	b	LBB12_13
LBB12_4:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh674:
	adrp	x9, _gWebView@PAGE
Lloh675:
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
Lloh676:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh677:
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
Lloh678:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh679:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	b	LBB12_3
LBB12_11:
Lloh680:
	adrp	x8, _gWebView@PAGE
Lloh681:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh682:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh683:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp659:
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp660:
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
Ltmp661:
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
Lloh684:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh685:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp662:
	str	x21, [sp]
Lloh686:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh687:
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp663:
; %bb.17:
	bl	_objc_autorelease
	str	x0, [x20]
LBB12_18:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB12_5
LBB12_19:
Ltmp664:
	mov	x21, x0
	bl	_objc_end_catch
LBB12_20:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpAdd	Lloh672, Lloh673
	.loh AdrpLdr	Lloh674, Lloh675
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpAdd	Lloh678, Lloh679
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpAdrp	Lloh680, Lloh682
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpAdd	Lloh686, Lloh687
	.loh AdrpLdr	Lloh684, Lloh685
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
	.uleb128 Ltmp659-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp659
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp659-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp660-Ltmp659                ;   Call between Ltmp659 and Ltmp660
	.uleb128 Ltmp661-Lfunc_begin5           ;     jumps to Ltmp661
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp660-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp662-Ltmp660                ;   Call between Ltmp660 and Ltmp662
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp662-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp663-Ltmp662                ;   Call between Ltmp662 and Ltmp663
	.uleb128 Ltmp664-Lfunc_begin5           ;     jumps to Ltmp664
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp663-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Lfunc_end5-Ltmp663             ;   Call between Ltmp663 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1280:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1280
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
Lloh688:
	adrp	x8, _gWebView@PAGE
Lloh689:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh690:
	adrp	x19, l__unnamed_cfstring_@PAGE
Lloh691:
	add	x19, x19, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB13_4
; %bb.1:
Lloh692:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh693:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp665:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp666:
; %bb.2:
	mov	x20, x0
LBB13_3:
Lloh694:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh695:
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
	tbz	x16, #62, Ltmp1281
	brk	#0xc471
Ltmp1281:
	b	_objc_autoreleaseReturnValue
LBB13_5:
Ltmp667:
	cmp	w1, #1
	b.ne	LBB13_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB13_3
LBB13_7:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh690, Lloh691
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpLdr	Lloh692, Lloh693
	.loh AdrpLdr	Lloh694, Lloh695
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
	.uleb128 Ltmp665-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp666-Ltmp665                ;   Call between Ltmp665 and Ltmp666
	.uleb128 Ltmp667-Lfunc_begin6           ;     jumps to Ltmp667
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp666-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Lfunc_end6-Ltmp666             ;   Call between Ltmp666 and Lfunc_end6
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
Ltmp1282:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1282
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
Lloh696:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh697:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh698:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_CACurrentMediaTime
	bl	_sc_detect_rotation
	mov	x26, x0
	stp	xzr, xzr, [sp, #16]
	add	x0, sp, #24
	add	x1, sp, #16
	bl	_sc_window_size
	ldp	d8, d9, [sp, #16]
Lloh699:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh700:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh701:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh702:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh703:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh704:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #128]
Lloh705:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh706:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh707:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh708:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #136]
Lloh709:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh710:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh711:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh712:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #144]
Lloh713:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh714:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh715:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh716:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #152]
Lloh717:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh718:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh719:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh720:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #160]
Lloh721:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh722:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh723:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh724:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	str	x0, [sp, #168]
	str	x8, [sp, #80]
Lloh725:
	adrp	x8, _gRotationSource@PAGE
Lloh726:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB14_2
; %bb.1:
Lloh727:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh728:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB14_3
LBB14_2:
Lloh729:
	adrp	x8, l__unnamed_cfstring_.575@PAGE
Lloh730:
	add	x8, x8, l__unnamed_cfstring_.575@PAGEOFF
LBB14_3:
	cmp	w26, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w26, w9, #4, ne
	fcvtzs	w9, d8
	csel	w28, w10, w9, eq
	csel	w19, w9, w10, eq
	str	x8, [sp, #176]
Lloh731:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh732:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh733:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh734:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #184]
Lloh735:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh736:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #96]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #192]
Lloh737:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh738:
	add	x8, x8, l__unnamed_cfstring_.94@PAGEOFF
	str	x8, [sp, #104]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #200]
Lloh739:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh740:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x8, [sp, #112]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #208]
Lloh741:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh742:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #120]
	ldr	x20, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	bl	_sc_device_max_fps
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #216]
Lloh743:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh744:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh746:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	add	x2, sp, #128
	add	x3, sp, #32
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh747:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh748:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh749:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB14_5
; %bb.4:
	mov	x0, x23
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #240]              ; 16-byte Folded Reload
	add	sp, sp, #352
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1283
	brk	#0xc471
Ltmp1283:
	b	_objc_autoreleaseReturnValue
LBB14_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpAdd	Lloh721, Lloh722
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdd	Lloh717, Lloh718
	.loh AdrpLdr	Lloh715, Lloh716
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpLdr	Lloh711, Lloh712
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpAdd	Lloh705, Lloh706
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpAdrp	Lloh701, Lloh703
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpLdrGotLdr	Lloh696, Lloh697, Lloh698
	.loh AdrpAdd	Lloh727, Lloh728
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpLdrGotLdr	Lloh747, Lloh748, Lloh749
	.loh AdrpLdr	Lloh745, Lloh746
	.loh AdrpAdrp	Lloh743, Lloh745
	.loh AdrpLdr	Lloh743, Lloh744
	.loh AdrpAdd	Lloh741, Lloh742
	.loh AdrpAdd	Lloh739, Lloh740
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpAdd	Lloh731, Lloh732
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
Lloh750:
	adrp	x8, _gLastRotation@PAGE
Lloh751:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB15_60
LBB15_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh752:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.544@PAGE
Lloh753:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.544@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGE
	tbnz	w9, #0, LBB15_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Ltmp668:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp669:
; %bb.4:
	mov	x20, x0
Lloh754:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh755:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp670:
	bl	_objc_msgSend
Ltmp671:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB15_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.542@PAGEOFF]
Ltmp673:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp674:
; %bb.7:
	mov	x19, x0
Lloh756:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.548@PAGE
Lloh757:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.548@PAGEOFF]
Ltmp675:
	bl	_objc_msgSend
Ltmp676:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB15_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Lloh758:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh759:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
Ltmp678:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp679:
; %bb.10:
	mov	x22, x0
Lloh760:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.550@PAGE
Lloh761:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.550@PAGEOFF]
Ltmp680:
	bl	_objc_msgSend
Ltmp681:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB15_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Ltmp683:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp684:
; %bb.13:
	mov	x22, x0
	cbz	x0, LBB15_18
; %bb.14:
Lloh762:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.552@PAGE
Lloh763:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.552@PAGEOFF]
Ltmp685:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp686:
; %bb.15:
	tbz	w0, #0, LBB15_18
; %bb.16:
Ltmp687:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp688:
; %bb.17:
	mov	x19, x0
	b	LBB15_19
LBB15_18:
	mov	w19, #0                         ; =0x0
LBB15_19:
	mov	x0, x22
	bl	_objc_release
LBB15_20:
Ltmp690:
Lloh764:
	adrp	x0, l__unnamed_cfstring_.555@PAGE
Lloh765:
	add	x0, x0, l__unnamed_cfstring_.555@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp691:
; %bb.21:
	cbz	x0, LBB15_36
; %bb.22:
Ltmp693:
	bl	_objc_alloc_init
Ltmp694:
; %bb.23:
	mov	x23, x0
	cbz	x0, LBB15_28
; %bb.24:
Lloh766:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.552@PAGE
Lloh767:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.552@PAGEOFF]
Ltmp695:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp696:
; %bb.25:
	tbz	w0, #0, LBB15_28
; %bb.26:
Ltmp697:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp698:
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
Ltmp672:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.31:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_6
LBB15_32:
Ltmp692:
	b	LBB15_34
LBB15_33:
Ltmp699:
LBB15_34:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.35:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB15_36:
	mov	w22, #0                         ; =0x0
LBB15_37:
Ltmp700:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp701:
; %bb.38:
	mov	x24, x0
	cbz	x0, LBB15_41
; %bb.39:
Lloh768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
Ltmp702:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp703:
; %bb.40:
	mov	x23, x0
	b	LBB15_42
LBB15_41:
	mov	w23, #0                         ; =0x0
LBB15_42:
	mov	x0, x24
	bl	_objc_release
LBB15_43:
Lloh770:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh771:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh772:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh773:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh774:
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
Ltmp704:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.86:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB15_43
LBB15_87:
Ltmp689:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.88:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB15_20
LBB15_89:
Ltmp682:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.90:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB15_12
LBB15_91:
Ltmp677:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.92:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB15_9
LBB15_93:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpLdr	Lloh752, Lloh753
	.loh AdrpLdr	Lloh754, Lloh755
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpLdr	Lloh758, Lloh759
	.loh AdrpLdr	Lloh760, Lloh761
	.loh AdrpLdr	Lloh762, Lloh763
	.loh AdrpAdd	Lloh764, Lloh765
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpAdrp	Lloh773, Lloh774
	.loh AdrpAdrp	Lloh772, Lloh773
	.loh AdrpAdrp	Lloh771, Lloh772
	.loh AdrpAdrp	Lloh770, Lloh771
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
	.uleb128 Ltmp668-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp671-Ltmp668                ;   Call between Ltmp668 and Ltmp671
	.uleb128 Ltmp672-Lfunc_begin7           ;     jumps to Ltmp672
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp671-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp673-Ltmp671                ;   Call between Ltmp671 and Ltmp673
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp673-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp676-Ltmp673                ;   Call between Ltmp673 and Ltmp676
	.uleb128 Ltmp677-Lfunc_begin7           ;     jumps to Ltmp677
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp676-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp678-Ltmp676                ;   Call between Ltmp676 and Ltmp678
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp678-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp681-Ltmp678                ;   Call between Ltmp678 and Ltmp681
	.uleb128 Ltmp682-Lfunc_begin7           ;     jumps to Ltmp682
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp681-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp683-Ltmp681                ;   Call between Ltmp681 and Ltmp683
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp683-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp688-Ltmp683                ;   Call between Ltmp683 and Ltmp688
	.uleb128 Ltmp689-Lfunc_begin7           ;     jumps to Ltmp689
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp688-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp690-Ltmp688                ;   Call between Ltmp688 and Ltmp690
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp690-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp691-Ltmp690                ;   Call between Ltmp690 and Ltmp691
	.uleb128 Ltmp692-Lfunc_begin7           ;     jumps to Ltmp692
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp693-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp698-Ltmp693                ;   Call between Ltmp693 and Ltmp698
	.uleb128 Ltmp699-Lfunc_begin7           ;     jumps to Ltmp699
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp698-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp700-Ltmp698                ;   Call between Ltmp698 and Ltmp700
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp700-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp703-Ltmp700                ;   Call between Ltmp700 and Ltmp703
	.uleb128 Ltmp704-Lfunc_begin7           ;     jumps to Ltmp704
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp703-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Lfunc_end7-Ltmp703             ;   Call between Ltmp703 and Lfunc_end7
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
Ltmp1284:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1284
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
Lloh775:
	adrp	x8, _gWin@PAGE
Lloh776:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh777:
	adrp	x9, _gBounds.2@PAGE
Lloh778:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh779:
	adrp	x9, _gBounds.3@PAGE
Lloh780:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB16_5
; %bb.1:
Lloh781:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh782:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh783:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh784:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp705:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp706:
; %bb.2:
	mov	x21, x0
Lloh785:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh786:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp707:
	bl	_objc_msgSend
Ltmp708:
; %bb.3:
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x21
	bl	_objc_release
LBB16_4:
	fmov	d0, #1.00000000
	fcmp	d9, d0
Lloh787:
	adrp	x8, lCPI16_1@PAGE
Lloh788:
	ldr	d1, [x8, lCPI16_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh789:
	adrp	x8, lCPI16_0@PAGE
Lloh790:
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
Ltmp709:
	cmp	w1, #1
	b.ne	LBB16_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh791:
	adrp	x8, lCPI16_0@PAGE
Lloh792:
	ldr	d8, [x8, lCPI16_0@PAGEOFF]
Lloh793:
	adrp	x8, lCPI16_1@PAGE
Lloh794:
	ldr	d9, [x8, lCPI16_1@PAGEOFF]
	b	LBB16_4
LBB16_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpAdrp	Lloh777, Lloh779
	.loh AdrpLdr	Lloh777, Lloh778
	.loh AdrpLdr	Lloh775, Lloh776
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpAdrp	Lloh781, Lloh783
	.loh AdrpLdr	Lloh781, Lloh782
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpLdr	Lloh789, Lloh790
	.loh AdrpAdrp	Lloh787, Lloh789
	.loh AdrpLdr	Lloh787, Lloh788
	.loh AdrpLdr	Lloh793, Lloh794
	.loh AdrpAdrp	Lloh791, Lloh793
	.loh AdrpLdr	Lloh791, Lloh792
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
	.uleb128 Ltmp705-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp708-Ltmp705                ;   Call between Ltmp705 and Ltmp708
	.uleb128 Ltmp709-Lfunc_begin8           ;     jumps to Ltmp709
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp708-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Lfunc_end8-Ltmp708             ;   Call between Ltmp708 and Lfunc_end8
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
Ltmp1285:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1285
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_device_max_fps
_sc_device_max_fps:                     ; @sc_device_max_fps
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
Lloh795:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh796:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh797:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh798:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp710:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp711:
; %bb.1:
	mov	x19, x0
Lloh799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.577@PAGE
Lloh800:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.577@PAGEOFF]
Ltmp712:
	bl	_objc_msgSend
Ltmp713:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	w0, #60                         ; =0x3c
	cmp	x20, #0
	b.le	LBB17_4
; %bb.3:
	cmp	w20, #0
	csel	w0, w20, w0, gt
LBB17_4:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB17_5:
Ltmp714:
	cmp	w1, #1
	b.ne	LBB17_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w0, #60                         ; =0x3c
	b	LBB17_4
LBB17_7:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh797, Lloh798
	.loh AdrpAdrp	Lloh795, Lloh797
	.loh AdrpLdr	Lloh795, Lloh796
	.loh AdrpLdr	Lloh799, Lloh800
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
	.uleb128 Ltmp710-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp713-Ltmp710                ;   Call between Ltmp710 and Ltmp713
	.uleb128 Ltmp714-Lfunc_begin9           ;     jumps to Ltmp714
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp713-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Lfunc_end9-Ltmp713             ;   Call between Ltmp713 and Lfunc_end9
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
Ltmp1286:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1286
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function script_canvas_status
lCPI18_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_status
	.p2align	2
_script_canvas_status:                  ; @script_canvas_status
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
	sub	sp, sp, #1552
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
Lloh801:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh802:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh803:
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
Lloh804:
	adrp	x8, _gWebView@PAGE
Lloh805:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB18_88
; %bb.1:
Lloh806:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh807:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp715:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp716:
; %bb.2:
	mov	x20, x0
Lloh808:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh809:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB18_87
; %bb.3:
Lloh810:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh811:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB18_87
; %bb.4:
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w8, [x8, _gTitleSeen@PAGEOFF]
	tbnz	w8, #0, LBB18_6
; %bb.5:
	mov	w8, #1                          ; =0x1
	adrp	x9, _gTitleSeen@PAGE
	strb	w8, [x9, _gTitleSeen@PAGEOFF]
	str	x20, [sp]
Lloh812:
	adrp	x0, l__unnamed_cfstring_.580@PAGE
Lloh813:
	add	x0, x0, l__unnamed_cfstring_.580@PAGEOFF
	bl	_rl_log
LBB18_6:
Lloh814:
	adrp	x8, _gTitleLast@PAGE
Lloh815:
	ldr	x2, [x8, _gTitleLast@PAGEOFF]
Lloh816:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
	cbz	x2, LBB18_8
; %bb.7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB18_87
LBB18_8:
	sub	x19, x29, #240
Lloh817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh818:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gTitleLast@PAGE
	ldr	x8, [x9, _gTitleLast@PAGEOFF]
	str	x0, [x9, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
Lloh819:
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19]
	stp	q0, q0, [x19, #32]
Lloh820:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.587@PAGE
Lloh821:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.587@PAGEOFF]
Lloh822:
	adrp	x2, l__unnamed_cfstring_.585@PAGE
Lloh823:
	add	x2, x2, l__unnamed_cfstring_.585@PAGEOFF
	str	x20, [sp, #336]                 ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh824:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh825:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp718:
	sub	x2, x29, #240
	add	x3, sp, #1296
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
	str	x1, [sp, #344]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp719:
; %bb.9:
	mov	x23, x0
	cbz	x0, LBB18_85
; %bb.10:
	ldur	x8, [x29, #-224]
	ldr	x27, [x8]
LBB18_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_12 Depth 2
	mov	x20, #0                         ; =0x0
Lloh826:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh827:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
Lloh828:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.534@PAGE
Lloh829:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.534@PAGEOFF]
Lloh830:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.593@PAGE
Lloh831:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.593@PAGEOFF]
Lloh832:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.595@PAGE
Lloh833:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.595@PAGEOFF]
	stp	x8, x9, [sp, #376]              ; 16-byte Folded Spill
Lloh834:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh835:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
Lloh836:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.602@PAGE
Lloh837:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.602@PAGEOFF]
Lloh838:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.613@PAGE
Lloh839:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.613@PAGEOFF]
	stp	x8, x9, [sp, #352]              ; 16-byte Folded Spill
Lloh840:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh841:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
	str	x8, [sp, #368]                  ; 8-byte Folded Spill
LBB18_12:                               ;   Parent Loop BB18_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldur	x8, [x29, #-224]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB18_14
; %bb.13:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp720:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp721:
LBB18_14:                               ;   in Loop: Header=BB18_12 Depth=2
	ldur	x8, [x29, #-232]
	add	x8, x8, x20, lsl #3
	ldr	x0, [x8]
Ltmp722:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
Lloh842:
	adrp	x2, l__unnamed_cfstring_.590@PAGE
Lloh843:
	add	x2, x2, l__unnamed_cfstring_.590@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp723:
; %bb.15:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp724:
	mov	x25, x0
	mov	x1, x19
	bl	_objc_msgSend
Ltmp725:
; %bb.16:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #2
	b.lo	LBB18_81
; %bb.17:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp726:
	mov	x0, x25
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp727:
; %bb.18:                               ;   in Loop: Header=BB18_12 Depth=2
	mov	x21, x0
Lloh844:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.591@PAGE
Lloh845:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.591@PAGEOFF]
Ltmp728:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp729:
; %bb.19:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp730:
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp731:
; %bb.20:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp732:
	mov	x24, x0
	mov	x0, x22
	bl	_objc_release
Ltmp733:
; %bb.21:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp734:
	mov	x0, x21
	bl	_objc_release
Ltmp735:
; %bb.22:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp736:
	mov	x0, x25
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp737:
; %bb.23:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp738:
	mov	x21, x0
	mov	x0, x24
	mov	x1, x26
Lloh846:
	adrp	x2, l__unnamed_cfstring_.598@PAGE
Lloh847:
	add	x2, x2, l__unnamed_cfstring_.598@PAGEOFF
	bl	_objc_msgSend
Ltmp739:
; %bb.24:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_27
; %bb.25:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp800:
	mov	x0, x21
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp801:
; %bb.26:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, _gTitleReady@PAGE
	strb	w8, [x9, _gTitleReady@PAGEOFF]
	b	LBB18_79
LBB18_27:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp740:
	mov	x0, x24
	mov	x1, x26
Lloh848:
	adrp	x2, l__unnamed_cfstring_.130@PAGE
Lloh849:
	add	x2, x2, l__unnamed_cfstring_.130@PAGEOFF
	bl	_objc_msgSend
Ltmp741:
; %bb.28:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_31
; %bb.29:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp798:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp799:
; %bb.30:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gFps@PAGE
	str	d0, [x8, _gFps@PAGEOFF]
	b	LBB18_79
LBB18_31:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp742:
	mov	x0, x24
	mov	x1, x26
Lloh850:
	adrp	x2, l__unnamed_cfstring_.605@PAGE
Lloh851:
	add	x2, x2, l__unnamed_cfstring_.605@PAGEOFF
	bl	_objc_msgSend
Ltmp743:
; %bb.32:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_35
; %bb.33:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp796:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp797:
; %bb.34:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDrawFps@PAGE
	str	d0, [x8, _gDrawFps@PAGEOFF]
	b	LBB18_79
LBB18_35:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp744:
	mov	x0, x24
	mov	x1, x26
Lloh852:
	adrp	x2, l__unnamed_cfstring_.608@PAGE
Lloh853:
	add	x2, x2, l__unnamed_cfstring_.608@PAGEOFF
	bl	_objc_msgSend
Ltmp745:
; %bb.36:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_39
; %bb.37:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp794:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp795:
; %bb.38:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gTargetFps@PAGE
	str	d0, [x8, _gTargetFps@PAGEOFF]
	b	LBB18_79
LBB18_39:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp746:
	mov	x0, x24
	mov	x1, x26
Lloh854:
	adrp	x2, l__unnamed_cfstring_.611@PAGE
Lloh855:
	add	x2, x2, l__unnamed_cfstring_.611@PAGEOFF
	bl	_objc_msgSend
Ltmp747:
; %bb.40:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_43
; %bb.41:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp792:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp793:
; %bb.42:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDrawMs@PAGE
	str	d0, [x8, _gDrawMs@PAGEOFF]
	b	LBB18_79
LBB18_43:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp748:
	mov	x0, x24
	mov	x1, x26
Lloh856:
	adrp	x2, l__unnamed_cfstring_.164@PAGE
Lloh857:
	add	x2, x2, l__unnamed_cfstring_.164@PAGEOFF
	bl	_objc_msgSend
Ltmp749:
; %bb.44:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_47
; %bb.45:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp790:
	mov	x0, x21
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp791:
; %bb.46:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOpsCount@PAGE
	str	w0, [x8, _gOpsCount@PAGEOFF]
	b	LBB18_79
LBB18_47:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp750:
	mov	x0, x24
	mov	x1, x26
Lloh858:
	adrp	x2, l__unnamed_cfstring_.616@PAGE
Lloh859:
	add	x2, x2, l__unnamed_cfstring_.616@PAGEOFF
	bl	_objc_msgSend
Ltmp751:
; %bb.48:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_51
; %bb.49:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp788:
	mov	x0, x21
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp789:
; %bb.50:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gRenderRot@PAGE
	str	w0, [x8, _gRenderRot@PAGEOFF]
	b	LBB18_79
LBB18_51:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp752:
	mov	x0, x24
	mov	x1, x26
Lloh860:
	adrp	x2, l__unnamed_cfstring_.619@PAGE
Lloh861:
	add	x2, x2, l__unnamed_cfstring_.619@PAGEOFF
	bl	_objc_msgSend
Ltmp753:
; %bb.52:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_55
; %bb.53:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp786:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp787:
; %bb.54:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gViewW@PAGE
	str	d0, [x8, _gViewW@PAGEOFF]
	b	LBB18_79
LBB18_55:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp754:
	mov	x0, x24
	mov	x1, x26
Lloh862:
	adrp	x2, l__unnamed_cfstring_.622@PAGE
Lloh863:
	add	x2, x2, l__unnamed_cfstring_.622@PAGEOFF
	bl	_objc_msgSend
Ltmp755:
; %bb.56:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_59
; %bb.57:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp784:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp785:
; %bb.58:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gViewH@PAGE
	str	d0, [x8, _gViewH@PAGEOFF]
	b	LBB18_79
LBB18_59:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp756:
	mov	x0, x24
	mov	x1, x26
Lloh864:
	adrp	x2, l__unnamed_cfstring_.179@PAGE
Lloh865:
	add	x2, x2, l__unnamed_cfstring_.179@PAGEOFF
	bl	_objc_msgSend
Ltmp757:
; %bb.60:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_63
; %bb.61:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp782:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp783:
; %bb.62:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDpr@PAGE
	str	d0, [x8, _gDpr@PAGEOFF]
	b	LBB18_79
LBB18_63:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp758:
	mov	x0, x24
	mov	x1, x26
Lloh866:
	adrp	x2, l__unnamed_cfstring_.625@PAGE
Lloh867:
	add	x2, x2, l__unnamed_cfstring_.625@PAGEOFF
	bl	_objc_msgSend
Ltmp759:
; %bb.64:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_75
; %bb.65:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp764:
	mov	x0, x21
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
Lloh868:
	adrp	x2, l__unnamed_cfstring_.628@PAGE
Lloh869:
	add	x2, x2, l__unnamed_cfstring_.628@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp765:
; %bb.66:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp766:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
Ltmp767:
; %bb.67:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #2
	b.lo	LBB18_74
; %bb.68:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp768:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp769:
; %bb.69:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp770:
	mov	x22, x0
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp771:
; %bb.70:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOffTop@PAGE
	str	d0, [x8, _gOffTop@PAGEOFF]
Ltmp772:
	mov	x0, x22
	bl	_objc_release
Ltmp773:
; %bb.71:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp774:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp775:
; %bb.72:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp776:
	mov	x22, x0
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp777:
; %bb.73:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOffLeft@PAGE
	str	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp778:
	mov	x0, x22
	bl	_objc_release
Ltmp779:
LBB18_74:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp780:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp781:
	b	LBB18_79
LBB18_75:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp760:
	mov	x0, x24
	mov	x1, x26
Lloh870:
	adrp	x2, l__unnamed_cfstring_.631@PAGE
Lloh871:
	add	x2, x2, l__unnamed_cfstring_.631@PAGEOFF
	bl	_objc_msgSend
Ltmp761:
; %bb.76:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_79
; %bb.77:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp762:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp763:
; %bb.78:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gVH@PAGE
	str	d0, [x8, _gVH@PAGEOFF]
LBB18_79:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp802:
	mov	x0, x21
	bl	_objc_release
Ltmp803:
; %bb.80:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp804:
	mov	x0, x24
	bl	_objc_release
Ltmp805:
LBB18_81:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp806:
	mov	x0, x25
	bl	_objc_release
Ltmp807:
; %bb.82:                               ;   in Loop: Header=BB18_12 Depth=2
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	LBB18_12
; %bb.83:                               ;   in Loop: Header=BB18_11 Depth=1
Ltmp808:
	sub	x2, x29, #240
	add	x3, sp, #1296
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #344]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp809:
; %bb.84:                               ;   in Loop: Header=BB18_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB18_11
LBB18_85:
Ltmp810:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp811:
; %bb.86:
	ldr	x20, [sp, #336]                 ; 8-byte Folded Reload
LBB18_87:
Ltmp812:
	mov	x0, x20
	bl	_objc_release
Ltmp813:
LBB18_88:
Ltmp814:
	bl	_CACurrentMediaTime
Ltmp815:
; %bb.89:
Ltmp816:
	mov.16b	v8, v0
	bl	_sc_detect_rotation
Ltmp817:
; %bb.90:
	mov	x26, x0
	stp	xzr, xzr, [sp, #408]
Ltmp818:
	add	x0, sp, #416
	add	x1, sp, #408
	bl	_sc_window_size
Ltmp819:
; %bb.91:
	cmp	w26, #90
	mov	w8, #270                        ; =0x10e
	ldp	d1, d0, [sp, #408]
	fcvtzs	w9, d1
	fcvtzs	w10, d0
	ccmp	w26, w8, #4, ne
	csel	w27, w9, w10, eq
	csel	w23, w10, w9, eq
Lloh872:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh873:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #784]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh874:
	adrp	x8, _gShown@PAGE
	ldrb	w2, [x8, _gShown@PAGEOFF]
Lloh875:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh876:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp820:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp821:
; %bb.92:
	ldr	x8, [sp, #392]                  ; 8-byte Folded Reload
	str	x8, [sp, #1040]
Lloh877:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh878:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
	str	x8, [sp, #792]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleReady@PAGE
	ldrb	w2, [x8, _gTitleReady@PAGEOFF]
Ltmp822:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp823:
; %bb.93:
	add	x19, sp, #1040
	ldr	x8, [sp, #384]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
Lloh879:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh880:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #800]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w2, [x8, _gTitleSeen@PAGEOFF]
Ltmp824:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp825:
; %bb.94:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh881:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh882:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #808]
Lloh883:
	adrp	x8, _gCustomHTML@PAGE
Lloh884:
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
Lloh885:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh886:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp826:
	bl	_objc_msgSend
Ltmp827:
; %bb.95:
Lloh887:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh888:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	add	x19, sp, #1040
Lloh889:
	adrp	x9, l__unnamed_cfstring_.118@PAGE
Lloh890:
	add	x9, x9, l__unnamed_cfstring_.118@PAGEOFF
Lloh891:
	adrp	x10, l__unnamed_cfstring_.121@PAGE
Lloh892:
	add	x10, x10, l__unnamed_cfstring_.121@PAGEOFF
	cmp	x0, #0
	csel	x9, x10, x9, eq
	stur	x9, [x19, #24]
Lloh893:
	adrp	x9, l__unnamed_cfstring_.124@PAGE
Lloh894:
	add	x9, x9, l__unnamed_cfstring_.124@PAGEOFF
Lloh895:
	adrp	x10, _gOwner@PAGE
Lloh896:
	ldr	x10, [x10, _gOwner@PAGEOFF]
Lloh897:
	adrp	x21, l__unnamed_cfstring_@PAGE
Lloh898:
	add	x21, x21, l__unnamed_cfstring_@PAGEOFF
	cmp	x10, #0
	csel	x10, x21, x10, eq
Lloh899:
	adrp	x11, l__unnamed_cfstring_.127@PAGE
Lloh900:
	add	x11, x11, l__unnamed_cfstring_.127@PAGEOFF
	str	x9, [sp, #816]
	str	x11, [sp, #824]
Lloh901:
	adrp	x9, _gTitleLast@PAGE
Lloh902:
	ldr	x9, [x9, _gTitleLast@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
	str	x10, [sp, #1072]
	str	x9, [sp, #1080]
	str	x8, [sp, #832]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh903:
	adrp	x8, _gFps@PAGE
Lloh904:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh905:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh906:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
Ltmp828:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp829:
; %bb.96:
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh907:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh908:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #840]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh909:
	adrp	x8, _gDrawFps@PAGE
Lloh910:
	ldr	d0, [x8, _gDrawFps@PAGEOFF]
Ltmp830:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp831:
; %bb.97:
	add	x19, sp, #1040
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh911:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh912:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #848]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh913:
	adrp	x8, _gTargetFps@PAGE
Lloh914:
	ldr	d0, [x8, _gTargetFps@PAGEOFF]
Ltmp832:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp833:
; %bb.98:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh915:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh916:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #856]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp834:
	bl	_sc_device_max_fps
Ltmp835:
; %bb.99:
Ltmp836:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp837:
; %bb.100:
	add	x8, sp, #1040
	ldr	x9, [sp, #344]                  ; 8-byte Folded Reload
	stur	x9, [x8, #72]
Lloh917:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh918:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #864]
Lloh919:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh920:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #704]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh921:
	adrp	x8, _gPrefFpsMin@PAGE
Lloh922:
	ldr	s0, [x8, _gPrefFpsMin@PAGEOFF]
Lloh923:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.144@PAGE
Lloh924:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.144@PAGEOFF]
Ltmp838:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp839:
; %bb.101:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #744]
Lloh925:
	adrp	x8, l__unnamed_cfstring_.147@PAGE
Lloh926:
	add	x8, x8, l__unnamed_cfstring_.147@PAGEOFF
	str	x8, [sp, #712]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh927:
	adrp	x8, _gPrefFpsMax@PAGE
Lloh928:
	ldr	s0, [x8, _gPrefFpsMax@PAGEOFF]
Ltmp840:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp841:
; %bb.102:
	add	x22, sp, #744
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	stur	x8, [x22, #8]
Lloh929:
	adrp	x8, l__unnamed_cfstring_.150@PAGE
Lloh930:
	add	x8, x8, l__unnamed_cfstring_.150@PAGEOFF
	str	x8, [sp, #720]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh931:
	adrp	x8, _gPrefFpsPreferred@PAGE
Lloh932:
	ldr	s0, [x8, _gPrefFpsPreferred@PAGEOFF]
Ltmp842:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp843:
; %bb.103:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	stur	x8, [x22, #16]
Lloh933:
	adrp	x8, l__unnamed_cfstring_.153@PAGE
Lloh934:
	add	x8, x8, l__unnamed_cfstring_.153@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gPrefFpsApplied@PAGE
	ldrb	w2, [x8, _gPrefFpsApplied@PAGEOFF]
Ltmp844:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp845:
; %bb.104:
	add	x19, sp, #744
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh935:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh936:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
	str	x8, [sp, #736]
Lloh937:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh938:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh939:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh940:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
Ltmp846:
Lloh941:
	adrp	x2, _gPrefFpsSelector@PAGE
Lloh942:
	add	x2, x2, _gPrefFpsSelector@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp847:
; %bb.105:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh943:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh944:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh945:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh946:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp848:
	add	x2, sp, #744
	add	x3, sp, #704
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp849:
; %bb.106:
	add	x8, sp, #1040
	ldr	x9, [sp, #296]                  ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh947:
	adrp	x8, l__unnamed_cfstring_.161@PAGE
Lloh948:
	add	x8, x8, l__unnamed_cfstring_.161@PAGEOFF
	str	x8, [sp, #872]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh949:
	adrp	x8, _gDrawMs@PAGE
Lloh950:
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Ltmp850:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp851:
; %bb.107:
Lloh951:
	adrp	x8, l__unnamed_cfstring_.164@PAGE
Lloh952:
	add	x8, x8, l__unnamed_cfstring_.164@PAGEOFF
	add	x19, sp, #1040
	ldr	x9, [sp, #288]                  ; 8-byte Folded Reload
	stur	x9, [x19, #88]
	str	x8, [sp, #880]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh953:
	adrp	x8, _gOpsCount@PAGE
Lloh954:
	ldr	w2, [x8, _gOpsCount@PAGEOFF]
Ltmp852:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp853:
; %bb.108:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	stur	x8, [x19, #96]
Lloh955:
	adrp	x8, l__unnamed_cfstring_.167@PAGE
Lloh956:
	add	x8, x8, l__unnamed_cfstring_.167@PAGEOFF
	str	x8, [sp, #888]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh957:
	adrp	x8, _gRenderRot@PAGE
Lloh958:
	ldr	w2, [x8, _gRenderRot@PAGEOFF]
Ltmp854:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp855:
; %bb.109:
	add	x19, sp, #1040
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	stur	x8, [x19, #104]
Lloh959:
	adrp	x8, l__unnamed_cfstring_.170@PAGE
Lloh960:
	add	x8, x8, l__unnamed_cfstring_.170@PAGEOFF
	str	x8, [sp, #896]
Lloh961:
	adrp	x8, l__unnamed_cfstring_.173@PAGE
Lloh962:
	add	x8, x8, l__unnamed_cfstring_.173@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh963:
	adrp	x8, _gViewW@PAGE
Lloh964:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp856:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp857:
; %bb.110:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #656]
Lloh965:
	adrp	x8, l__unnamed_cfstring_.176@PAGE
Lloh966:
	add	x8, x8, l__unnamed_cfstring_.176@PAGEOFF
	str	x8, [sp, #616]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh967:
	adrp	x8, _gViewH@PAGE
Lloh968:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp858:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp859:
; %bb.111:
Lloh969:
	adrp	x8, l__unnamed_cfstring_.179@PAGE
Lloh970:
	add	x8, x8, l__unnamed_cfstring_.179@PAGEOFF
	add	x22, sp, #656
	ldr	x9, [sp, #256]                  ; 8-byte Folded Reload
	stur	x9, [x22, #8]
	str	x8, [sp, #624]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh971:
	adrp	x8, _gDpr@PAGE
Lloh972:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp860:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp861:
; %bb.112:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	stur	x8, [x22, #16]
Lloh973:
	adrp	x8, l__unnamed_cfstring_.182@PAGE
Lloh974:
	add	x8, x8, l__unnamed_cfstring_.182@PAGEOFF
	str	x8, [sp, #632]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh975:
	adrp	x8, _gOffTop@PAGE
Lloh976:
	ldr	d0, [x8, _gOffTop@PAGEOFF]
Ltmp862:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp863:
; %bb.113:
	add	x22, sp, #656
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	stur	x8, [x22, #24]
Lloh977:
	adrp	x8, l__unnamed_cfstring_.185@PAGE
Lloh978:
	add	x8, x8, l__unnamed_cfstring_.185@PAGEOFF
	str	x8, [sp, #640]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh979:
	adrp	x8, _gOffLeft@PAGE
Lloh980:
	ldr	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp864:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp865:
; %bb.114:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	stur	x8, [x22, #32]
Lloh981:
	adrp	x8, l__unnamed_cfstring_.188@PAGE
Lloh982:
	add	x8, x8, l__unnamed_cfstring_.188@PAGEOFF
	str	x8, [sp, #648]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh983:
	adrp	x8, _gVH@PAGE
Lloh984:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp866:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp867:
; %bb.115:
	add	x8, sp, #656
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh985:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh986:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp868:
	add	x2, sp, #656
	add	x3, sp, #608
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp869:
; %bb.116:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	stur	x8, [x19, #112]
Lloh987:
	adrp	x8, l__unnamed_cfstring_.191@PAGE
Lloh988:
	add	x8, x8, l__unnamed_cfstring_.191@PAGEOFF
	str	x8, [sp, #904]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh989:
	adrp	x8, _gPushes@PAGE
Lloh990:
	ldr	x2, [x8, _gPushes@PAGEOFF]
Lloh991:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh992:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp870:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp871:
; %bb.117:
	add	x22, sp, #1040
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	stur	x8, [x22, #120]
Lloh993:
	adrp	x8, l__unnamed_cfstring_.196@PAGE
Lloh994:
	add	x8, x8, l__unnamed_cfstring_.196@PAGEOFF
	str	x8, [sp, #912]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh995:
	adrp	x8, _gDropped@PAGE
Lloh996:
	ldr	x2, [x8, _gDropped@PAGEOFF]
Ltmp872:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp873:
; %bb.118:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	stur	x8, [x22, #128]
Lloh997:
	adrp	x8, l__unnamed_cfstring_.199@PAGE
Lloh998:
	add	x8, x8, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #920]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh999:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh1000:
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Ltmp874:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp875:
; %bb.119:
	add	x22, sp, #1040
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	stur	x8, [x22, #136]
Lloh1001:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh1002:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
	str	x8, [sp, #928]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1003:
	adrp	x8, _gLastSendMs@PAGE
Lloh1004:
	ldr	d0, [x8, _gLastSendMs@PAGEOFF]
Ltmp876:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp877:
; %bb.120:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	stur	x8, [x22, #144]
Lloh1005:
	adrp	x8, l__unnamed_cfstring_.205@PAGE
Lloh1006:
	add	x8, x8, l__unnamed_cfstring_.205@PAGEOFF
	str	x8, [sp, #936]
Lloh1007:
	adrp	x8, _gLastSendAt@PAGE
Lloh1008:
	ldr	d9, [x8, _gLastSendAt@PAGEOFF]
	fcmp	d9, #0.0
	b.le	LBB18_122
; %bb.121:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d9
Lloh1009:
	adrp	x8, lCPI18_0@PAGE
Lloh1010:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp878:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp879:
	b	LBB18_123
LBB18_122:
Lloh1011:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1012:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_123:
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #1192]
Lloh1013:
	adrp	x8, l__unnamed_cfstring_.209@PAGE
Lloh1014:
	add	x8, x8, l__unnamed_cfstring_.209@PAGEOFF
	str	x8, [sp, #944]
Lloh1015:
	adrp	x8, _gLastDropAt@PAGE
Lloh1016:
	ldr	d10, [x8, _gLastDropAt@PAGEOFF]
	fcmp	d10, #0.0
	b.le	LBB18_125
; %bb.124:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d10
Lloh1017:
	adrp	x8, lCPI18_0@PAGE
Lloh1018:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp880:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp881:
	b	LBB18_126
LBB18_125:
Lloh1019:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1020:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_126:
Lloh1021:
	adrp	x8, l__unnamed_cfstring_.212@PAGE
Lloh1022:
	add	x8, x8, l__unnamed_cfstring_.212@PAGEOFF
Lloh1023:
	adrp	x9, _gLastDropReason@PAGE
Lloh1024:
	ldr	x9, [x9, _gLastDropReason@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
Lloh1025:
	adrp	x10, l__unnamed_cfstring_.215@PAGE
Lloh1026:
	add	x10, x10, l__unnamed_cfstring_.215@PAGEOFF
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #1200]
	str	x9, [sp, #1208]
	str	x8, [sp, #952]
	str	x10, [sp, #960]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gBackpressured@PAGE
	ldrb	w2, [x8, _gBackpressured@PAGEOFF]
Ltmp882:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp883:
; %bb.127:
	add	x22, sp, #1040
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	stur	x8, [x22, #176]
Lloh1027:
	adrp	x8, l__unnamed_cfstring_.218@PAGE
Lloh1028:
	add	x8, x8, l__unnamed_cfstring_.218@PAGEOFF
	str	x8, [sp, #968]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1029:
	adrp	x8, _gProbeSends@PAGE
Lloh1030:
	ldr	x2, [x8, _gProbeSends@PAGEOFF]
Ltmp884:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp885:
; %bb.128:
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	stur	x8, [x22, #184]
Lloh1031:
	adrp	x8, l__unnamed_cfstring_.221@PAGE
Lloh1032:
	add	x8, x8, l__unnamed_cfstring_.221@PAGEOFF
	str	x8, [sp, #976]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1033:
	adrp	x8, _gBackpressureDrops@PAGE
Lloh1034:
	ldr	x2, [x8, _gBackpressureDrops@PAGEOFF]
Ltmp886:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp887:
; %bb.129:
	add	x19, sp, #1040
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	stur	x8, [x19, #192]
Lloh1035:
	adrp	x8, l__unnamed_cfstring_.224@PAGE
Lloh1036:
	add	x8, x8, l__unnamed_cfstring_.224@PAGEOFF
Lloh1037:
	adrp	x9, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh1038:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_@PAGEOFF
Lloh1039:
	adrp	x10, l__unnamed_cfstring_.227@PAGE
Lloh1040:
	add	x10, x10, l__unnamed_cfstring_.227@PAGEOFF
	str	x8, [sp, #984]
	str	x10, [sp, #992]
Lloh1041:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.229@PAGE
Lloh1042:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.229@PAGEOFF
	str	x9, [sp, #1240]
	str	x8, [sp, #1248]
Lloh1043:
	adrp	x8, l__unnamed_cfstring_.232@PAGE
Lloh1044:
	add	x8, x8, l__unnamed_cfstring_.232@PAGEOFF
	str	x8, [sp, #1000]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1045:
	adrp	x8, _gLastBytes@PAGE
Lloh1046:
	ldr	x2, [x8, _gLastBytes@PAGEOFF]
Lloh1047:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh1048:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
Ltmp888:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp889:
; %bb.130:
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	stur	x8, [x19, #216]
Lloh1049:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh1050:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	str	x8, [sp, #1008]
Lloh1051:
	adrp	x8, _gLastTitleChange@PAGE
Lloh1052:
	ldr	d11, [x8, _gLastTitleChange@PAGEOFF]
	fcmp	d11, #0.0
	b.le	LBB18_132
; %bb.131:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d11
Lloh1053:
	adrp	x8, lCPI18_0@PAGE
Lloh1054:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp890:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp891:
	b	LBB18_133
LBB18_132:
Lloh1055:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1056:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_133:
Lloh1057:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh1058:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
Lloh1059:
	adrp	x9, _gLastError@PAGE
Lloh1060:
	ldr	x9, [x9, _gLastError@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #1264]
	str	x9, [sp, #1272]
Lloh1061:
	adrp	x9, l__unnamed_cfstring_.243@PAGE
Lloh1062:
	add	x9, x9, l__unnamed_cfstring_.243@PAGEOFF
	str	x8, [sp, #1016]
	str	x9, [sp, #1024]
Lloh1063:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh1064:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #432]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp892:
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp893:
; %bb.134:
Lloh1065:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh1066:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	ldr	x9, [sp, #144]                  ; 8-byte Folded Reload
	str	x9, [sp, #520]
	str	x8, [sp, #440]
Lloh1067:
	adrp	x8, _gRotationSource@PAGE
Lloh1068:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB18_136
; %bb.135:
Lloh1069:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh1070:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB18_137
LBB18_136:
Lloh1071:
	adrp	x8, l__unnamed_cfstring_.575@PAGE
Lloh1072:
	add	x8, x8, l__unnamed_cfstring_.575@PAGEOFF
LBB18_137:
	str	x8, [sp, #528]
Lloh1073:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh1074:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #448]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1075:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh1076:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp894:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp895:
; %bb.138:
	add	x19, sp, #520
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1077:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1078:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #456]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1079:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh1080:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp896:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp897:
; %bb.139:
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1081:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh1082:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #464]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1083:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh1084:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp898:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp899:
; %bb.140:
	add	x19, sp, #520
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh1085:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh1086:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #472]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1087:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh1088:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp900:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp901:
; %bb.141:
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	stur	x8, [x19, #40]
Lloh1089:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh1090:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #480]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1091:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh1092:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp902:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp903:
; %bb.142:
	add	x19, sp, #520
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh1093:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh1094:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #488]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #416]
Ltmp904:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp905:
; %bb.143:
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh1095:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh1096:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #496]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #408]
Ltmp906:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp907:
; %bb.144:
	add	x19, sp, #520
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh1097:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh1098:
	add	x8, x8, l__unnamed_cfstring_.94@PAGEOFF
	str	x8, [sp, #504]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp908:
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp909:
; %bb.145:
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh1099:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh1100:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x8, [sp, #512]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp910:
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp911:
; %bb.146:
	add	x8, sp, #520
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh1101:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1102:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp912:
	add	x2, sp, #520
	add	x3, sp, #432
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
Ltmp913:
; %bb.147:
Lloh1103:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh1104:
	add	x8, x8, l__unnamed_cfstring_.246@PAGEOFF
	ldr	x9, [sp, #64]                   ; 8-byte Folded Reload
	str	x9, [sp, #1280]
	str	x8, [sp, #1032]
	adrp	x21, _gWin@PAGE
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh1105:
	adrp	x26, ___NSDictionary0__struct@GOTPAGE
Lloh1106:
	ldr	x26, [x26, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB18_181
; %bb.148:
Lloh1107:
	adrp	x8, _gRoot@PAGE
Lloh1108:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB18_181
; %bb.149:
Ltmp914:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp915:
; %bb.150:
	ldr	x0, [x21, _gWin@PAGEOFF]
	str	xzr, [sp, #424]
Ltmp917:
	add	x1, sp, #424
	bl	_sc_probe_remote_hit_test
Ltmp918:
; %bb.151:
	mov	x27, x0
	ldr	x0, [sp, #424]
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_retain
	ldr	x19, [x21, _gWin@PAGEOFF]
	adrp	x22, _gBounds.0@PAGE
	ldr	d0, [x22, _gBounds.0@PAGEOFF]
	adrp	x26, _gBounds.1@PAGE
	ldr	d1, [x26, _gBounds.1@PAGEOFF]
	adrp	x23, _gBounds.2@PAGE
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
	adrp	x28, _gBounds.3@PAGE
	ldr	d3, [x28, _gBounds.3@PAGEOFF]
Ltmp920:
	bl	_CGRectGetMidX
Ltmp921:
; %bb.152:
	mov.16b	v8, v0
	ldr	d0, [x22, _gBounds.0@PAGEOFF]
	ldr	d1, [x26, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
	ldr	d3, [x28, _gBounds.3@PAGEOFF]
Ltmp922:
	bl	_CGRectGetMidY
Ltmp923:
; %bb.153:
	mov.16b	v1, v0
Lloh1109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh1110:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp924:
	mov	x0, x19
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp925:
; %bb.154:
	cmp	x0, #0
	cset	w28, eq
Ltmp927:
	bl	_objc_release
Ltmp928:
LBB18_155:
Lloh1111:
	adrp	x8, l__unnamed_cfstring_.634@PAGE
Lloh1112:
	add	x8, x8, l__unnamed_cfstring_.634@PAGEOFF
	stur	x8, [x29, #-240]
Lloh1113:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1114:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB18_157
; %bb.156:
Lloh1115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh1116:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp929:
	bl	_objc_msgSend
Ltmp930:
LBB18_157:
Lloh1117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh1118:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp931:
	str	x0, [sp]
Lloh1119:
	adrp	x2, l__unnamed_cfstring_.637@PAGE
Lloh1120:
	add	x2, x2, l__unnamed_cfstring_.637@PAGEOFF
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp932:
; %bb.158:
Lloh1121:
	adrp	x8, l__unnamed_cfstring_.640@PAGE
Lloh1122:
	add	x8, x8, l__unnamed_cfstring_.640@PAGEOFF
Lloh1123:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh1124:
	adrp	x9, l__unnamed_cfstring_.643@PAGE
Lloh1125:
	add	x9, x9, l__unnamed_cfstring_.643@PAGEOFF
Lloh1126:
	adrp	x10, l__unnamed_cfstring_.252@PAGE
Lloh1127:
	add	x10, x10, l__unnamed_cfstring_.252@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh1128:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh1129:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #24]                  ; 8-byte Folded Reload
	str	x10, [sp, #1296]
	str	x9, [sp, #1304]
Lloh1130:
	adrp	x9, l__unnamed_cfstring_.646@PAGE
Lloh1131:
	add	x9, x9, l__unnamed_cfstring_.646@PAGEOFF
	stp	x8, x9, [x29, #-232]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp933:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp934:
; %bb.159:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	str	x8, [sp, #1312]
Lloh1132:
	adrp	x8, l__unnamed_cfstring_.649@PAGE
Lloh1133:
	add	x8, x8, l__unnamed_cfstring_.649@PAGEOFF
	stur	x8, [x29, #-216]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp935:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp936:
; %bb.160:
	mov	x22, x0
	str	x0, [sp, #1320]
Lloh1134:
	adrp	x8, l__unnamed_cfstring_.652@PAGE
Lloh1135:
	add	x8, x8, l__unnamed_cfstring_.652@PAGEOFF
	stur	x8, [x29, #-208]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp937:
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp938:
; %bb.161:
	mov	x27, x0
	str	x0, [sp, #1328]
Lloh1136:
	adrp	x8, l__unnamed_cfstring_.655@PAGE
Lloh1137:
	add	x8, x8, l__unnamed_cfstring_.655@PAGEOFF
	stur	x8, [x29, #-200]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp939:
	mov	x1, x24
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp940:
; %bb.162:
	mov	x28, x0
Lloh1138:
	adrp	x8, l__unnamed_cfstring_.658@PAGE
Lloh1139:
	add	x8, x8, l__unnamed_cfstring_.658@PAGEOFF
Lloh1140:
	adrp	x9, l__unnamed_cfstring_.357@PAGE
Lloh1141:
	add	x9, x9, l__unnamed_cfstring_.357@PAGEOFF
	ldr	x10, [sp, #8]                   ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh1142:
	adrp	x10, l__unnamed_cfstring_.661@PAGE
Lloh1143:
	add	x10, x10, l__unnamed_cfstring_.661@PAGEOFF
	str	x0, [sp, #1336]
	str	x9, [sp, #1344]
	stp	x8, x10, [x29, #-192]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp941:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp942:
; %bb.163:
	mov	x24, x0
Lloh1144:
	adrp	x8, l__unnamed_cfstring_.664@PAGE
Lloh1145:
	add	x8, x8, l__unnamed_cfstring_.664@PAGEOFF
	str	x0, [sp, #1352]
	stur	x8, [x29, #-176]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh1146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh1147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp943:
	bl	_objc_msgSend
Ltmp944:
; %bb.164:
	mov	x2, x0
Lloh1148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.668@PAGE
Lloh1149:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.668@PAGEOFF]
Ltmp945:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp946:
; %bb.165:
	mov	x21, x0
	str	x0, [sp, #1360]
Lloh1150:
	adrp	x8, l__unnamed_cfstring_.671@PAGE
Lloh1151:
	add	x8, x8, l__unnamed_cfstring_.671@PAGEOFF
	stur	x8, [x29, #-168]
Lloh1152:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1153:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1154:
	adrp	x8, _gWebViewRemote@PAGE
Lloh1155:
	ldr	x8, [x8, _gWebViewRemote@PAGEOFF]
Ltmp947:
	str	x8, [sp]
Lloh1156:
	adrp	x2, l__unnamed_cfstring_.637@PAGE
Lloh1157:
	add	x2, x2, l__unnamed_cfstring_.637@PAGEOFF
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp948:
; %bb.166:
	mov	x19, x0
	str	x0, [sp, #1368]
Lloh1158:
	adrp	x8, l__unnamed_cfstring_.674@PAGE
Lloh1159:
	add	x8, x8, l__unnamed_cfstring_.674@PAGEOFF
	stur	x8, [x29, #-160]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [x23, _gBounds.2@PAGEOFF]
Ltmp949:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp950:
; %bb.167:
	mov	x23, x0
	str	x0, [sp, #1376]
Lloh1160:
	adrp	x8, l__unnamed_cfstring_.677@PAGE
Lloh1161:
	add	x8, x8, l__unnamed_cfstring_.677@PAGEOFF
	stur	x8, [x29, #-152]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1162:
	adrp	x8, _gBounds.3@PAGE
Lloh1163:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp951:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp952:
; %bb.168:
	mov	x25, x0
	str	x0, [sp, #1384]
Lloh1164:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1165:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp953:
	add	x2, sp, #1296
	sub	x3, x29, #240
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp954:
; %bb.169:
Ltmp956:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
Ltmp957:
; %bb.170:
Ltmp958:
	mov	x0, x23
	bl	_objc_release
Ltmp959:
; %bb.171:
Ltmp960:
	mov	x0, x19
	bl	_objc_release
Ltmp961:
; %bb.172:
Ltmp962:
	mov	x0, x21
	bl	_objc_release
Ltmp963:
; %bb.173:
Ltmp964:
	mov	x0, x24
	bl	_objc_release
Ltmp965:
; %bb.174:
Ltmp966:
	mov	x0, x28
	bl	_objc_release
Ltmp967:
; %bb.175:
Ltmp968:
	mov	x0, x27
	bl	_objc_release
Ltmp969:
; %bb.176:
Ltmp970:
	mov	x0, x22
	bl	_objc_release
Ltmp971:
; %bb.177:
Ltmp972:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp973:
; %bb.178:
Ltmp974:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp975:
; %bb.179:
Ltmp976:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp977:
; %bb.180:
Ltmp978:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp979:
LBB18_181:
	fcmp	d11, #0.0
	cset	w19, gt
	str	x26, [sp, #1288]
Lloh1166:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1167:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp980:
	add	x2, sp, #1040
	add	x3, sp, #784
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #32                         ; =0x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp981:
; %bb.182:
Ltmp982:
	mov	x20, x0
	mov	x0, x26
	bl	_objc_release
Ltmp983:
; %bb.183:
Ltmp984:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp985:
; %bb.184:
Ltmp986:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp987:
; %bb.185:
Ltmp988:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp989:
; %bb.186:
Ltmp990:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp991:
; %bb.187:
Ltmp992:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp993:
; %bb.188:
Ltmp994:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp995:
; %bb.189:
Ltmp996:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp997:
; %bb.190:
Ltmp998:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp999:
; %bb.191:
Ltmp1000:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1001:
; %bb.192:
Ltmp1002:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1003:
; %bb.193:
Ltmp1004:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1005:
; %bb.194:
	cbz	w19, LBB18_196
; %bb.195:
Ltmp1006:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1007:
LBB18_196:
	fcmp	d10, #0.0
	cset	w19, gt
Ltmp1008:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1009:
; %bb.197:
Ltmp1010:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1011:
; %bb.198:
Ltmp1012:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1013:
; %bb.199:
Ltmp1014:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1015:
; %bb.200:
	cbz	w19, LBB18_202
; %bb.201:
Ltmp1016:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1017:
LBB18_202:
	fcmp	d9, #0.0
	b.le	LBB18_204
; %bb.203:
Ltmp1018:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1019:
LBB18_204:
Ltmp1020:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1021:
; %bb.205:
Ltmp1022:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1023:
; %bb.206:
Ltmp1024:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1025:
; %bb.207:
Ltmp1026:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1027:
; %bb.208:
Ltmp1028:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1029:
; %bb.209:
Ltmp1030:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1031:
; %bb.210:
Ltmp1032:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1033:
; %bb.211:
Ltmp1034:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1035:
; %bb.212:
Ltmp1036:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1037:
; %bb.213:
Ltmp1038:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1039:
; %bb.214:
Ltmp1040:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1041:
; %bb.215:
Ltmp1042:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1043:
; %bb.216:
Ltmp1044:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1045:
; %bb.217:
Ltmp1046:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1047:
; %bb.218:
Ltmp1048:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1049:
; %bb.219:
Ltmp1050:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1051:
; %bb.220:
Ltmp1052:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1053:
; %bb.221:
Ltmp1054:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1055:
; %bb.222:
Ltmp1056:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1057:
; %bb.223:
Ltmp1058:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1059:
; %bb.224:
Ltmp1060:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1061:
; %bb.225:
Ltmp1062:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1063:
; %bb.226:
Ltmp1064:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1065:
; %bb.227:
Ltmp1066:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1067:
; %bb.228:
Ltmp1068:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1069:
; %bb.229:
Ltmp1070:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1071:
; %bb.230:
Ltmp1072:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1073:
; %bb.231:
	ldur	x8, [x29, #-136]
Lloh1168:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1169:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1170:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB18_233
; %bb.232:
	mov	x0, x20
	add	sp, sp, #1552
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
	tbz	x16, #62, Ltmp1287
	brk	#0xc471
Ltmp1287:
	b	_objc_autoreleaseReturnValue
LBB18_233:
	bl	___stack_chk_fail
LBB18_234:
Ltmp919:
	b	LBB18_241
LBB18_235:
Ltmp916:
	b	LBB18_241
LBB18_236:
Ltmp717:
	cmp	w1, #1
	b.ne	LBB18_244
; %bb.237:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB18_87
LBB18_238:
Ltmp926:
	cmp	w1, #1
	b.ne	LBB18_241
; %bb.239:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w28, #1                         ; =0x1
	b	LBB18_155
LBB18_240:
Ltmp955:
LBB18_241:
	cmp	w1, #1
	b.ne	LBB18_244
; %bb.242:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh1171:
	adrp	x26, ___NSDictionary0__struct@GOTPAGE
Lloh1172:
	ldr	x26, [x26, ___NSDictionary0__struct@GOTPAGEOFF]
	b	LBB18_181
LBB18_243:
Ltmp1074:
LBB18_244:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh804, Lloh805
	.loh AdrpLdrGotLdr	Lloh801, Lloh802, Lloh803
	.loh AdrpLdr	Lloh806, Lloh807
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpLdr	Lloh810, Lloh811
	.loh AdrpAdd	Lloh812, Lloh813
	.loh AdrpAdrp	Lloh814, Lloh816
	.loh AdrpLdr	Lloh814, Lloh815
	.loh AdrpLdr	Lloh824, Lloh825
	.loh AdrpAdd	Lloh822, Lloh823
	.loh AdrpLdr	Lloh820, Lloh821
	.loh AdrpAdrp	Lloh819, Lloh820
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpLdr	Lloh840, Lloh841
	.loh AdrpLdr	Lloh838, Lloh839
	.loh AdrpAdrp	Lloh836, Lloh838
	.loh AdrpLdr	Lloh836, Lloh837
	.loh AdrpAdrp	Lloh834, Lloh836
	.loh AdrpLdr	Lloh834, Lloh835
	.loh AdrpLdr	Lloh832, Lloh833
	.loh AdrpAdrp	Lloh830, Lloh832
	.loh AdrpLdr	Lloh830, Lloh831
	.loh AdrpAdrp	Lloh828, Lloh830
	.loh AdrpLdr	Lloh828, Lloh829
	.loh AdrpAdrp	Lloh826, Lloh828
	.loh AdrpLdr	Lloh826, Lloh827
	.loh AdrpAdd	Lloh842, Lloh843
	.loh AdrpLdr	Lloh844, Lloh845
	.loh AdrpAdd	Lloh846, Lloh847
	.loh AdrpAdd	Lloh848, Lloh849
	.loh AdrpAdd	Lloh850, Lloh851
	.loh AdrpAdd	Lloh852, Lloh853
	.loh AdrpAdd	Lloh854, Lloh855
	.loh AdrpAdd	Lloh856, Lloh857
	.loh AdrpAdd	Lloh858, Lloh859
	.loh AdrpAdd	Lloh860, Lloh861
	.loh AdrpAdd	Lloh862, Lloh863
	.loh AdrpAdd	Lloh864, Lloh865
	.loh AdrpAdd	Lloh866, Lloh867
	.loh AdrpAdd	Lloh868, Lloh869
	.loh AdrpAdd	Lloh870, Lloh871
	.loh AdrpLdr	Lloh875, Lloh876
	.loh AdrpAdrp	Lloh874, Lloh875
	.loh AdrpAdd	Lloh872, Lloh873
	.loh AdrpAdd	Lloh877, Lloh878
	.loh AdrpAdd	Lloh879, Lloh880
	.loh AdrpLdr	Lloh885, Lloh886
	.loh AdrpAdrp	Lloh883, Lloh885
	.loh AdrpLdr	Lloh883, Lloh884
	.loh AdrpAdd	Lloh881, Lloh882
	.loh AdrpLdr	Lloh905, Lloh906
	.loh AdrpAdrp	Lloh903, Lloh905
	.loh AdrpLdr	Lloh903, Lloh904
	.loh AdrpLdr	Lloh901, Lloh902
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpAdd	Lloh897, Lloh898
	.loh AdrpLdr	Lloh895, Lloh896
	.loh AdrpAdd	Lloh893, Lloh894
	.loh AdrpAdd	Lloh891, Lloh892
	.loh AdrpAdd	Lloh889, Lloh890
	.loh AdrpAdd	Lloh887, Lloh888
	.loh AdrpLdr	Lloh909, Lloh910
	.loh AdrpAdd	Lloh907, Lloh908
	.loh AdrpLdr	Lloh913, Lloh914
	.loh AdrpAdd	Lloh911, Lloh912
	.loh AdrpAdd	Lloh915, Lloh916
	.loh AdrpLdr	Lloh923, Lloh924
	.loh AdrpAdrp	Lloh921, Lloh923
	.loh AdrpLdr	Lloh921, Lloh922
	.loh AdrpAdd	Lloh919, Lloh920
	.loh AdrpAdd	Lloh917, Lloh918
	.loh AdrpLdr	Lloh927, Lloh928
	.loh AdrpAdd	Lloh925, Lloh926
	.loh AdrpLdr	Lloh931, Lloh932
	.loh AdrpAdd	Lloh929, Lloh930
	.loh AdrpAdd	Lloh933, Lloh934
	.loh AdrpAdd	Lloh941, Lloh942
	.loh AdrpLdr	Lloh939, Lloh940
	.loh AdrpAdrp	Lloh937, Lloh939
	.loh AdrpLdr	Lloh937, Lloh938
	.loh AdrpAdd	Lloh935, Lloh936
	.loh AdrpLdr	Lloh945, Lloh946
	.loh AdrpAdrp	Lloh943, Lloh945
	.loh AdrpLdr	Lloh943, Lloh944
	.loh AdrpLdr	Lloh949, Lloh950
	.loh AdrpAdd	Lloh947, Lloh948
	.loh AdrpLdr	Lloh953, Lloh954
	.loh AdrpAdd	Lloh951, Lloh952
	.loh AdrpLdr	Lloh957, Lloh958
	.loh AdrpAdd	Lloh955, Lloh956
	.loh AdrpLdr	Lloh963, Lloh964
	.loh AdrpAdd	Lloh961, Lloh962
	.loh AdrpAdd	Lloh959, Lloh960
	.loh AdrpLdr	Lloh967, Lloh968
	.loh AdrpAdd	Lloh965, Lloh966
	.loh AdrpLdr	Lloh971, Lloh972
	.loh AdrpAdd	Lloh969, Lloh970
	.loh AdrpLdr	Lloh975, Lloh976
	.loh AdrpAdd	Lloh973, Lloh974
	.loh AdrpLdr	Lloh979, Lloh980
	.loh AdrpAdd	Lloh977, Lloh978
	.loh AdrpLdr	Lloh983, Lloh984
	.loh AdrpAdd	Lloh981, Lloh982
	.loh AdrpLdr	Lloh985, Lloh986
	.loh AdrpLdr	Lloh991, Lloh992
	.loh AdrpAdrp	Lloh989, Lloh991
	.loh AdrpLdr	Lloh989, Lloh990
	.loh AdrpAdd	Lloh987, Lloh988
	.loh AdrpLdr	Lloh995, Lloh996
	.loh AdrpAdd	Lloh993, Lloh994
	.loh AdrpLdr	Lloh999, Lloh1000
	.loh AdrpAdd	Lloh997, Lloh998
	.loh AdrpLdr	Lloh1003, Lloh1004
	.loh AdrpAdd	Lloh1001, Lloh1002
	.loh AdrpLdr	Lloh1007, Lloh1008
	.loh AdrpAdd	Lloh1005, Lloh1006
	.loh AdrpLdr	Lloh1009, Lloh1010
	.loh AdrpAdd	Lloh1011, Lloh1012
	.loh AdrpLdr	Lloh1015, Lloh1016
	.loh AdrpAdd	Lloh1013, Lloh1014
	.loh AdrpLdr	Lloh1017, Lloh1018
	.loh AdrpAdd	Lloh1019, Lloh1020
	.loh AdrpAdd	Lloh1025, Lloh1026
	.loh AdrpLdr	Lloh1023, Lloh1024
	.loh AdrpAdd	Lloh1021, Lloh1022
	.loh AdrpLdr	Lloh1029, Lloh1030
	.loh AdrpAdd	Lloh1027, Lloh1028
	.loh AdrpLdr	Lloh1033, Lloh1034
	.loh AdrpAdd	Lloh1031, Lloh1032
	.loh AdrpLdr	Lloh1047, Lloh1048
	.loh AdrpAdrp	Lloh1045, Lloh1047
	.loh AdrpLdr	Lloh1045, Lloh1046
	.loh AdrpAdd	Lloh1043, Lloh1044
	.loh AdrpAdd	Lloh1041, Lloh1042
	.loh AdrpAdd	Lloh1039, Lloh1040
	.loh AdrpAdd	Lloh1037, Lloh1038
	.loh AdrpAdd	Lloh1035, Lloh1036
	.loh AdrpLdr	Lloh1051, Lloh1052
	.loh AdrpAdd	Lloh1049, Lloh1050
	.loh AdrpLdr	Lloh1053, Lloh1054
	.loh AdrpAdd	Lloh1055, Lloh1056
	.loh AdrpAdd	Lloh1063, Lloh1064
	.loh AdrpAdd	Lloh1061, Lloh1062
	.loh AdrpLdr	Lloh1059, Lloh1060
	.loh AdrpAdd	Lloh1057, Lloh1058
	.loh AdrpLdr	Lloh1067, Lloh1068
	.loh AdrpAdd	Lloh1065, Lloh1066
	.loh AdrpAdd	Lloh1069, Lloh1070
	.loh AdrpAdd	Lloh1071, Lloh1072
	.loh AdrpLdr	Lloh1075, Lloh1076
	.loh AdrpAdd	Lloh1073, Lloh1074
	.loh AdrpLdr	Lloh1079, Lloh1080
	.loh AdrpAdd	Lloh1077, Lloh1078
	.loh AdrpLdr	Lloh1083, Lloh1084
	.loh AdrpAdd	Lloh1081, Lloh1082
	.loh AdrpLdr	Lloh1087, Lloh1088
	.loh AdrpAdd	Lloh1085, Lloh1086
	.loh AdrpLdr	Lloh1091, Lloh1092
	.loh AdrpAdd	Lloh1089, Lloh1090
	.loh AdrpAdd	Lloh1093, Lloh1094
	.loh AdrpAdd	Lloh1095, Lloh1096
	.loh AdrpAdd	Lloh1097, Lloh1098
	.loh AdrpAdd	Lloh1099, Lloh1100
	.loh AdrpLdr	Lloh1101, Lloh1102
	.loh AdrpLdrGot	Lloh1105, Lloh1106
	.loh AdrpAdd	Lloh1103, Lloh1104
	.loh AdrpLdr	Lloh1107, Lloh1108
	.loh AdrpLdr	Lloh1109, Lloh1110
	.loh AdrpLdr	Lloh1113, Lloh1114
	.loh AdrpAdd	Lloh1111, Lloh1112
	.loh AdrpLdr	Lloh1115, Lloh1116
	.loh AdrpAdd	Lloh1119, Lloh1120
	.loh AdrpLdr	Lloh1117, Lloh1118
	.loh AdrpAdd	Lloh1130, Lloh1131
	.loh AdrpLdr	Lloh1128, Lloh1129
	.loh AdrpAdd	Lloh1126, Lloh1127
	.loh AdrpAdd	Lloh1124, Lloh1125
	.loh AdrpAdrp	Lloh1123, Lloh1124
	.loh AdrpAdd	Lloh1121, Lloh1122
	.loh AdrpAdd	Lloh1132, Lloh1133
	.loh AdrpAdd	Lloh1134, Lloh1135
	.loh AdrpAdd	Lloh1136, Lloh1137
	.loh AdrpAdd	Lloh1142, Lloh1143
	.loh AdrpAdd	Lloh1140, Lloh1141
	.loh AdrpAdd	Lloh1138, Lloh1139
	.loh AdrpLdr	Lloh1146, Lloh1147
	.loh AdrpAdd	Lloh1144, Lloh1145
	.loh AdrpLdr	Lloh1148, Lloh1149
	.loh AdrpAdd	Lloh1156, Lloh1157
	.loh AdrpLdr	Lloh1154, Lloh1155
	.loh AdrpAdrp	Lloh1152, Lloh1154
	.loh AdrpLdr	Lloh1152, Lloh1153
	.loh AdrpAdd	Lloh1150, Lloh1151
	.loh AdrpAdd	Lloh1158, Lloh1159
	.loh AdrpLdr	Lloh1162, Lloh1163
	.loh AdrpAdd	Lloh1160, Lloh1161
	.loh AdrpLdr	Lloh1164, Lloh1165
	.loh AdrpLdr	Lloh1166, Lloh1167
	.loh AdrpLdrGotLdr	Lloh1168, Lloh1169, Lloh1170
	.loh AdrpLdrGot	Lloh1171, Lloh1172
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Ltmp715-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp716-Ltmp715                ;   Call between Ltmp715 and Ltmp716
	.uleb128 Ltmp717-Lfunc_begin10          ;     jumps to Ltmp717
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp716-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp718-Ltmp716                ;   Call between Ltmp716 and Ltmp718
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp718-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp913-Ltmp718                ;   Call between Ltmp718 and Ltmp913
	.uleb128 Ltmp1074-Lfunc_begin10         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp914-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp915-Ltmp914                ;   Call between Ltmp914 and Ltmp915
	.uleb128 Ltmp916-Lfunc_begin10          ;     jumps to Ltmp916
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp917-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp918-Ltmp917                ;   Call between Ltmp917 and Ltmp918
	.uleb128 Ltmp919-Lfunc_begin10          ;     jumps to Ltmp919
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp918-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp920-Ltmp918                ;   Call between Ltmp918 and Ltmp920
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp920-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp925-Ltmp920                ;   Call between Ltmp920 and Ltmp925
	.uleb128 Ltmp926-Lfunc_begin10          ;     jumps to Ltmp926
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp927-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp928-Ltmp927                ;   Call between Ltmp927 and Ltmp928
	.uleb128 Ltmp1074-Lfunc_begin10         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp929-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp954-Ltmp929                ;   Call between Ltmp929 and Ltmp954
	.uleb128 Ltmp955-Lfunc_begin10          ;     jumps to Ltmp955
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp956-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp1073-Ltmp956               ;   Call between Ltmp956 and Ltmp1073
	.uleb128 Ltmp1074-Lfunc_begin10         ;     jumps to Ltmp1074
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1073-Lfunc_begin10         ; >> Call Site 11 <<
	.uleb128 Lfunc_end10-Ltmp1073           ;   Call between Ltmp1073 and Lfunc_end10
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
Ltmp1288:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1288
Lttbase10:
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
Lloh1173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1174:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh1175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh1176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB19_2
; %bb.1:
	str	x19, [sp]
Lloh1177:
	adrp	x0, l__unnamed_cfstring_.292@PAGE
Lloh1178:
	add	x0, x0, l__unnamed_cfstring_.292@PAGEOFF
	bl	_rl_log
LBB19_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1289
	brk	#0xc471
Ltmp1289:
	b	_objc_release
	.loh AdrpLdr	Lloh1175, Lloh1176
	.loh AdrpLdr	Lloh1173, Lloh1174
	.loh AdrpAdd	Lloh1177, Lloh1178
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_active_scene
_sc_active_scene:                       ; @sc_active_scene
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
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
Lloh1179:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1180:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1181:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh1182:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGE
Lloh1183:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Lloh1184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh1185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
Ltmp1075:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1076:
; %bb.1:
Ltmp1077:
	mov	x19, x0
Lloh1186:
	adrp	x0, l__unnamed_cfstring_.298@PAGE
Lloh1187:
	add	x0, x0, l__unnamed_cfstring_.298@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1078:
; %bb.2:
Ltmp1079:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1080:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.308@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB20_26
; %bb.4:
Ltmp1082:
Lloh1188:
	adrp	x0, l__unnamed_cfstring_.298@PAGE
Lloh1189:
	add	x0, x0, l__unnamed_cfstring_.298@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1083:
; %bb.5:
	mov	x2, x0
Lloh1190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh1191:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
Ltmp1084:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1085:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1087:
Lloh1192:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh1193:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1088:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB20_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh1194:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh1195:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.309@PAGE
LBB20_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB20_10:                               ;   Parent Loop BB20_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB20_12
; %bb.11:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1090:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1091:
LBB20_12:                               ;   in Loop: Header=BB20_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1093:
	bl	_NSSelectorFromString
Ltmp1094:
; %bb.13:                               ;   in Loop: Header=BB20_10 Depth=2
	cbz	x28, LBB20_21
; %bb.14:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1095:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1096:
; %bb.15:                               ;   in Loop: Header=BB20_10 Depth=2
	tbz	w0, #0, LBB20_21
; %bb.16:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1098:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1099:
; %bb.17:                               ;   in Loop: Header=BB20_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.309@PAGEOFF]
Ltmp1100:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1101:
; %bb.18:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1102:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1103:
; %bb.19:                               ;   in Loop: Header=BB20_10 Depth=2
	tbnz	w0, #0, LBB20_50
; %bb.20:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1105:
	mov	x0, x21
	bl	_objc_release
Ltmp1106:
LBB20_21:                               ;   in Loop: Header=BB20_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB20_10
; %bb.22:                               ;   in Loop: Header=BB20_9 Depth=1
Ltmp1107:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1108:
; %bb.23:                               ;   in Loop: Header=BB20_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB20_9
LBB20_24:
Ltmp1110:
	mov	x0, x28
	bl	_objc_release
Ltmp1111:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB20_26:
Ltmp1112:
Lloh1196:
	adrp	x0, l__unnamed_cfstring_.312@PAGE
Lloh1197:
	add	x0, x0, l__unnamed_cfstring_.312@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1113:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh1198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh1199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
Ltmp1115:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1116:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1117:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1118:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB20_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.309@PAGE
LBB20_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh1200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh1201:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
LBB20_32:                               ;   Parent Loop BB20_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB20_34
; %bb.33:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp1120:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1121:
LBB20_34:                               ;   in Loop: Header=BB20_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.309@PAGEOFF]
Ltmp1122:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1123:
; %bb.35:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp1124:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1125:
; %bb.36:                               ;   in Loop: Header=BB20_32 Depth=2
	tbz	w0, #0, LBB20_45
; %bb.37:                               ;   in Loop: Header=BB20_32 Depth=2
	cbz	x22, LBB20_40
; %bb.38:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp1127:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1128:
; %bb.39:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	x27, x0
	b	LBB20_41
LBB20_40:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB20_41:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp1129:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1130:
; %bb.42:                               ;   in Loop: Header=BB20_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB20_45
; %bb.43:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1132:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1133:
; %bb.44:                               ;   in Loop: Header=BB20_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB20_45:                               ;   in Loop: Header=BB20_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB20_32
; %bb.46:                               ;   in Loop: Header=BB20_31 Depth=1
Ltmp1134:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1135:
; %bb.47:                               ;   in Loop: Header=BB20_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB20_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB20_50
LBB20_49:
	mov	x21, #0                         ; =0x0
LBB20_50:
Ltmp1137:
	mov	x0, x28
	bl	_objc_release
Ltmp1138:
; %bb.51:
Ltmp1139:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1140:
LBB20_52:
	ldur	x8, [x29, #-96]
Lloh1202:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1203:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1204:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB20_54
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
	tbz	x16, #62, Ltmp1290
	brk	#0xc471
Ltmp1290:
	b	_objc_autoreleaseReturnValue
LBB20_54:
	bl	___stack_chk_fail
LBB20_55:
Ltmp1089:
	b	LBB20_69
LBB20_56:
Ltmp1114:
	b	LBB20_69
LBB20_57:
Ltmp1109:
	b	LBB20_69
LBB20_58:
Ltmp1086:
	b	LBB20_69
LBB20_59:
Ltmp1119:
	b	LBB20_69
LBB20_60:
Ltmp1081:
	b	LBB20_69
LBB20_61:
Ltmp1136:
	b	LBB20_69
LBB20_62:
Ltmp1092:
	b	LBB20_69
LBB20_63:
Ltmp1104:
	b	LBB20_69
LBB20_64:
Ltmp1097:
	b	LBB20_69
LBB20_65:
Ltmp1141:
LBB20_66:
	bl	__Unwind_Resume
LBB20_67:
Ltmp1131:
	b	LBB20_69
LBB20_68:
Ltmp1126:
LBB20_69:
	cmp	w1, #1
	b.ne	LBB20_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB20_52
	.loh AdrpLdr	Lloh1184, Lloh1185
	.loh AdrpAdrp	Lloh1182, Lloh1184
	.loh AdrpLdr	Lloh1182, Lloh1183
	.loh AdrpLdrGotLdr	Lloh1179, Lloh1180, Lloh1181
	.loh AdrpAdd	Lloh1186, Lloh1187
	.loh AdrpAdd	Lloh1188, Lloh1189
	.loh AdrpLdr	Lloh1190, Lloh1191
	.loh AdrpAdd	Lloh1192, Lloh1193
	.loh AdrpAdd	Lloh1194, Lloh1195
	.loh AdrpAdd	Lloh1196, Lloh1197
	.loh AdrpLdr	Lloh1198, Lloh1199
	.loh AdrpLdr	Lloh1200, Lloh1201
	.loh AdrpLdrGotLdr	Lloh1202, Lloh1203, Lloh1204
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
	.uleb128 Ltmp1075-Lfunc_begin11         ; >> Call Site 1 <<
	.uleb128 Ltmp1080-Ltmp1075              ;   Call between Ltmp1075 and Ltmp1080
	.uleb128 Ltmp1081-Lfunc_begin11         ;     jumps to Ltmp1081
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1082-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1085-Ltmp1082              ;   Call between Ltmp1082 and Ltmp1085
	.uleb128 Ltmp1086-Lfunc_begin11         ;     jumps to Ltmp1086
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1087-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1088-Ltmp1087              ;   Call between Ltmp1087 and Ltmp1088
	.uleb128 Ltmp1089-Lfunc_begin11         ;     jumps to Ltmp1089
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1090-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Ltmp1091-Ltmp1090              ;   Call between Ltmp1090 and Ltmp1091
	.uleb128 Ltmp1092-Lfunc_begin11         ;     jumps to Ltmp1092
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1093-Lfunc_begin11         ; >> Call Site 5 <<
	.uleb128 Ltmp1096-Ltmp1093              ;   Call between Ltmp1093 and Ltmp1096
	.uleb128 Ltmp1097-Lfunc_begin11         ;     jumps to Ltmp1097
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1098-Lfunc_begin11         ; >> Call Site 6 <<
	.uleb128 Ltmp1103-Ltmp1098              ;   Call between Ltmp1098 and Ltmp1103
	.uleb128 Ltmp1104-Lfunc_begin11         ;     jumps to Ltmp1104
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1105-Lfunc_begin11         ; >> Call Site 7 <<
	.uleb128 Ltmp1106-Ltmp1105              ;   Call between Ltmp1105 and Ltmp1106
	.uleb128 Ltmp1141-Lfunc_begin11         ;     jumps to Ltmp1141
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1107-Lfunc_begin11         ; >> Call Site 8 <<
	.uleb128 Ltmp1108-Ltmp1107              ;   Call between Ltmp1107 and Ltmp1108
	.uleb128 Ltmp1109-Lfunc_begin11         ;     jumps to Ltmp1109
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1110-Lfunc_begin11         ; >> Call Site 9 <<
	.uleb128 Ltmp1111-Ltmp1110              ;   Call between Ltmp1110 and Ltmp1111
	.uleb128 Ltmp1141-Lfunc_begin11         ;     jumps to Ltmp1141
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1112-Lfunc_begin11         ; >> Call Site 10 <<
	.uleb128 Ltmp1113-Ltmp1112              ;   Call between Ltmp1112 and Ltmp1113
	.uleb128 Ltmp1114-Lfunc_begin11         ;     jumps to Ltmp1114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1115-Lfunc_begin11         ; >> Call Site 11 <<
	.uleb128 Ltmp1118-Ltmp1115              ;   Call between Ltmp1115 and Ltmp1118
	.uleb128 Ltmp1119-Lfunc_begin11         ;     jumps to Ltmp1119
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1120-Lfunc_begin11         ; >> Call Site 12 <<
	.uleb128 Ltmp1125-Ltmp1120              ;   Call between Ltmp1120 and Ltmp1125
	.uleb128 Ltmp1126-Lfunc_begin11         ;     jumps to Ltmp1126
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1127-Lfunc_begin11         ; >> Call Site 13 <<
	.uleb128 Ltmp1130-Ltmp1127              ;   Call between Ltmp1127 and Ltmp1130
	.uleb128 Ltmp1131-Lfunc_begin11         ;     jumps to Ltmp1131
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1130-Lfunc_begin11         ; >> Call Site 14 <<
	.uleb128 Ltmp1132-Ltmp1130              ;   Call between Ltmp1130 and Ltmp1132
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1132-Lfunc_begin11         ; >> Call Site 15 <<
	.uleb128 Ltmp1133-Ltmp1132              ;   Call between Ltmp1132 and Ltmp1133
	.uleb128 Ltmp1141-Lfunc_begin11         ;     jumps to Ltmp1141
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1134-Lfunc_begin11         ; >> Call Site 16 <<
	.uleb128 Ltmp1135-Ltmp1134              ;   Call between Ltmp1134 and Ltmp1135
	.uleb128 Ltmp1136-Lfunc_begin11         ;     jumps to Ltmp1136
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1137-Lfunc_begin11         ; >> Call Site 17 <<
	.uleb128 Ltmp1140-Ltmp1137              ;   Call between Ltmp1137 and Ltmp1140
	.uleb128 Ltmp1141-Lfunc_begin11         ;     jumps to Ltmp1141
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1140-Lfunc_begin11         ; >> Call Site 18 <<
	.uleb128 Lfunc_end11-Ltmp1140           ;   Call between Ltmp1140 and Lfunc_end11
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
Ltmp1291:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1291
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_apply_frame_rate_range
_sc_apply_frame_rate_range:             ; @sc_apply_frame_rate_range
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
	sub	sp, sp, #896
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
Lloh1205:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1206:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1207:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_objc_retain
	str	x19, [sp, #40]                  ; 8-byte Folded Spill
	cbz	x19, LBB21_56
; %bb.1:
	bl	_sc_device_max_fps
	mov	x20, x0
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
	cmp	w0, #60
	mov	w8, #60                         ; =0x3c
	csel	w19, w0, w8, lo
	adrp	x21, _gFrameRateSetCandidate@PAGE
	ldr	x0, [x21, _gFrameRateSetCandidate@PAGEOFF]
	cbnz	x0, LBB21_4
; %bb.2:
Lloh1208:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh1209:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Lloh1210:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh1211:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp1142:
Lloh1212:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh1213:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	stp	x8, xzr, [sp]
Lloh1214:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh1215:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1143:
; %bb.3:
	ldr	x8, [x21, _gFrameRateSetCandidate@PAGEOFF]
	str	x0, [x21, _gFrameRateSetCandidate@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _gFrameRateSetCandidate@PAGEOFF]
LBB21_4:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
Lloh1216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1217:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1145:
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp1146:
; %bb.5:
	mov	x21, x0
Lloh1218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh1219:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1147:
	add	x2, sp, #112
	add	x3, sp, #304
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1148:
; %bb.6:
	mov	x23, x0
	str	x21, [sp, #32]                  ; 8-byte Folded Spill
	ucvtf	s8, w20
	ucvtf	s9, w19
	cbz	x0, LBB21_29
; %bb.7:
	ldr	x8, [sp, #128]
	ldr	x24, [x8]
	add	x19, sp, #656
LBB21_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_9 Depth 2
	mov	x22, #0                         ; =0x0
Lloh1220:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh1221:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
Lloh1222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh1223:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
LBB21_9:                                ;   Parent Loop BB21_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB21_11
; %bb.10:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1149:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1150:
LBB21_11:                               ;   in Loop: Header=BB21_9 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x22, lsl #3
	ldr	x28, [x8]
Ltmp1151:
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp1152:
; %bb.12:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1153:
	mov	x0, x28
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1154:
; %bb.13:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1155:
	mov	x20, x0
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1156:
; %bb.14:                               ;   in Loop: Header=BB21_9 Depth=2
	mov	x21, x0
	cbz	x0, LBB21_20
; %bb.15:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1157:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
Ltmp1158:
; %bb.16:                               ;   in Loop: Header=BB21_9 Depth=2
	mov	x25, x0
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	b.eq	LBB21_20
; %bb.17:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1159:
	mov	x0, x20
	bl	_rl_sel
Ltmp1160:
; %bb.18:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1161:
	str	x0, [sp]
	mov	x0, x25
Lloh1224:
	adrp	x1, l_.str.342@PAGE
Lloh1225:
	add	x1, x1, l_.str.342@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1162:
; %bb.19:                               ;   in Loop: Header=BB21_9 Depth=2
	tbnz	w0, #0, LBB21_22
LBB21_20:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1179:
	mov	x0, x21
	bl	_objc_release
Ltmp1180:
LBB21_21:                               ;   in Loop: Header=BB21_9 Depth=2
	add	x22, x22, #1
	cmp	x23, x22
	b.ne	LBB21_9
	b	LBB21_27
LBB21_22:                               ;   in Loop: Header=BB21_9 Depth=2
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19, #192]
	stp	q0, q0, [x19, #160]
	stp	q0, q0, [x19, #128]
	stp	q0, q0, [x19, #96]
	stp	q0, q0, [x19, #64]
	stp	q0, q0, [x19, #32]
	stur	q0, [x19, #16]
	stp	q0, q0, [sp, #432]
	stp	q0, q0, [sp, #464]
	stp	q0, q0, [sp, #496]
	stp	q0, q0, [sp, #528]
	stp	q0, q0, [sp, #560]
	stp	q0, q0, [sp, #592]
	stp	q0, q0, [sp, #624]
	str	x25, [sp, #656]
Ltmp1163:
	mov	x0, x20
	bl	_rl_sel
Ltmp1164:
; %bb.23:                               ;   in Loop: Header=BB21_9 Depth=2
	str	x0, [sp, #664]
	str	s9, [sp, #736]
	str	s8, [sp, #752]
	str	s8, [sp, #768]
Ltmp1165:
Lloh1226:
	adrp	x0, l_.str.346@PAGE
Lloh1227:
	add	x0, x0, l_.str.346@PAGEOFF
	bl	_pump_fn
Ltmp1166:
; %bb.24:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1167:
	add	x1, sp, #656
	add	x3, sp, #432
	mov	w2, #224                        ; =0xe0
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
Ltmp1168:
; %bb.25:                               ;   in Loop: Header=BB21_9 Depth=2
	cmp	w0, #0
	cset	w20, eq
Ltmp1170:
	mov	x0, x21
	bl	_objc_release
Ltmp1171:
; %bb.26:                               ;   in Loop: Header=BB21_9 Depth=2
	cbnz	w20, LBB21_53
	b	LBB21_21
LBB21_27:                               ;   in Loop: Header=BB21_8 Depth=1
Ltmp1181:
	add	x2, sp, #112
	add	x3, sp, #304
	ldp	x1, x0, [sp, #24]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1182:
; %bb.28:                               ;   in Loop: Header=BB21_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB21_8
LBB21_29:
Ltmp1184:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1185:
; %bb.30:
Ltmp1186:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1187:
; %bb.31:
	mov	x22, x0
	cbz	x0, LBB21_52
; %bb.32:
Lloh1228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh1229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp1189:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp1190:
; %bb.33:
	mov	x23, x0
	cbz	x0, LBB21_52
; %bb.34:
	adrp	x19, _gHighRefreshSetCandidate@PAGE
	ldr	x0, [x19, _gHighRefreshSetCandidate@PAGEOFF]
Lloh1230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh1231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
Ltmp1191:
	bl	_objc_msgSend
Ltmp1192:
; %bb.35:
	cbz	x0, LBB21_52
; %bb.36:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	ldr	x0, [x19, _gHighRefreshSetCandidate@PAGEOFF]
Ltmp1194:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1195:
; %bb.37:
Ltmp1196:
	mov	x21, x0
	add	x2, sp, #48
	add	x3, sp, #176
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1197:
; %bb.38:
	mov	x27, x0
	cbz	x0, LBB21_51
; %bb.39:
	ldr	x8, [sp, #64]
	ldr	x19, [x8]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh1232:
	adrp	x26, l_.str.342@PAGE
Lloh1233:
	add	x26, x26, l_.str.342@PAGEOFF
LBB21_40:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_41 Depth 2
	mov	x28, #0                         ; =0x0
	ldr	x24, [x20, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
LBB21_41:                               ;   Parent Loop BB21_40 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB21_43
; %bb.42:                               ;   in Loop: Header=BB21_41 Depth=2
Ltmp1198:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1199:
LBB21_43:                               ;   in Loop: Header=BB21_41 Depth=2
	ldr	x8, [sp, #56]
	add	x8, x8, x28, lsl #3
	ldr	x25, [x8]
Ltmp1200:
	mov	x0, x25
	bl	_objc_retainAutorelease
Ltmp1201:
; %bb.44:                               ;   in Loop: Header=BB21_41 Depth=2
Ltmp1202:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1203:
; %bb.45:                               ;   in Loop: Header=BB21_41 Depth=2
Ltmp1204:
	bl	_rl_sel
Ltmp1205:
; %bb.46:                               ;   in Loop: Header=BB21_41 Depth=2
Ltmp1206:
	str	x0, [sp]
	mov	x0, x23
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1207:
; %bb.47:                               ;   in Loop: Header=BB21_41 Depth=2
	tbnz	w0, #0, LBB21_59
; %bb.48:                               ;   in Loop: Header=BB21_41 Depth=2
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	LBB21_41
; %bb.49:                               ;   in Loop: Header=BB21_40 Depth=1
Ltmp1230:
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x21
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1231:
; %bb.50:                               ;   in Loop: Header=BB21_40 Depth=1
	mov	x27, x0
	cbnz	x0, LBB21_40
LBB21_51:
Ltmp1233:
	mov	x0, x21
	bl	_objc_release
Ltmp1234:
LBB21_52:
Ltmp1235:
	mov	x0, x22
	bl	_objc_release
Ltmp1236:
	b	LBB21_56
LBB21_53:
Lloh1234:
	adrp	x8, _gPrefFpsMin@PAGE
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1235:
	adrp	x8, _gPrefFpsMax@PAGE
	str	s8, [x8, _gPrefFpsMax@PAGEOFF]
Lloh1236:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	s8, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh1237:
	adrp	x8, _gPrefFpsApplied@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gPrefFpsApplied@PAGEOFF]
Ltmp1172:
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp1173:
; %bb.54:
Ltmp1174:
	mov	x0, x28
	mov	x1, x26
	bl	_objc_msgSend
	mov	x1, x0
Ltmp1175:
	ldr	x19, [sp, #32]                  ; 8-byte Folded Reload
; %bb.55:
Lloh1238:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh1239:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
Ltmp1177:
	mov	x0, x19
	bl	_objc_release
Ltmp1178:
LBB21_56:
Ltmp1237:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1238:
; %bb.57:
	ldur	x8, [x29, #-112]
Lloh1240:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1241:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1242:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB21_69
; %bb.58:
	add	sp, sp, #896
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB21_59:
Ltmp1209:
	mov	x0, x25
	bl	_objc_retainAutorelease
Ltmp1210:
; %bb.60:
Ltmp1211:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
	mov	x1, x0
Ltmp1212:
; %bb.61:
Ltmp1213:
	mov	w19, #1                         ; =0x1
	str	x19, [sp]
	mov	x0, x23
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1214:
; %bb.62:
Lloh1243:
	adrp	x8, _gPrefFpsMin@PAGE
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1244:
	adrp	x8, _gPrefFpsMax@PAGE
	str	s8, [x8, _gPrefFpsMax@PAGEOFF]
Lloh1245:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	s8, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh1246:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	w19, [x8, _gPrefFpsApplied@PAGEOFF]
Ltmp1215:
	mov	x0, x25
	bl	_objc_retainAutorelease
Ltmp1216:
; %bb.63:
Ltmp1217:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
	mov	x1, x0
Ltmp1218:
; %bb.64:
Lloh1247:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh1248:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
Ltmp1219:
	mov	x0, x25
	bl	_objc_retainAutorelease
Ltmp1220:
; %bb.65:
Ltmp1221:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1222:
; %bb.66:
Ltmp1223:
	str	x0, [sp]
Lloh1249:
	adrp	x0, l__unnamed_cfstring_.345@PAGE
Lloh1250:
	add	x0, x0, l__unnamed_cfstring_.345@PAGEOFF
	bl	_rl_log
Ltmp1224:
; %bb.67:
Ltmp1226:
	mov	x0, x21
	bl	_objc_release
Ltmp1227:
; %bb.68:
Ltmp1228:
	mov	x0, x22
	bl	_objc_release
Ltmp1229:
	b	LBB21_56
LBB21_69:
	bl	___stack_chk_fail
LBB21_70:
Ltmp1232:
	b	LBB21_81
LBB21_71:
Ltmp1144:
	b	LBB21_81
LBB21_72:
Ltmp1188:
	b	LBB21_81
LBB21_73:
Ltmp1193:
	b	LBB21_81
LBB21_74:
Ltmp1225:
	b	LBB21_81
LBB21_75:
Ltmp1176:
	b	LBB21_81
LBB21_76:
Ltmp1183:
	b	LBB21_81
LBB21_77:
Ltmp1208:
	b	LBB21_81
LBB21_78:
Ltmp1239:
LBB21_79:
	bl	__Unwind_Resume
LBB21_80:
Ltmp1169:
LBB21_81:
	cmp	w1, #1
	b.ne	LBB21_79
; %bb.82:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB21_56
	.loh AdrpLdrGotLdr	Lloh1205, Lloh1206, Lloh1207
	.loh AdrpAdd	Lloh1214, Lloh1215
	.loh AdrpAdd	Lloh1212, Lloh1213
	.loh AdrpAdrp	Lloh1210, Lloh1212
	.loh AdrpLdr	Lloh1210, Lloh1211
	.loh AdrpAdrp	Lloh1208, Lloh1210
	.loh AdrpLdr	Lloh1208, Lloh1209
	.loh AdrpLdr	Lloh1216, Lloh1217
	.loh AdrpLdr	Lloh1218, Lloh1219
	.loh AdrpLdr	Lloh1222, Lloh1223
	.loh AdrpAdrp	Lloh1220, Lloh1222
	.loh AdrpLdr	Lloh1220, Lloh1221
	.loh AdrpAdd	Lloh1224, Lloh1225
	.loh AdrpAdd	Lloh1226, Lloh1227
	.loh AdrpLdr	Lloh1228, Lloh1229
	.loh AdrpLdr	Lloh1230, Lloh1231
	.loh AdrpAdd	Lloh1232, Lloh1233
	.loh AdrpAdrp	Lloh1236, Lloh1237
	.loh AdrpAdrp	Lloh1235, Lloh1236
	.loh AdrpAdrp	Lloh1234, Lloh1235
	.loh AdrpAdd	Lloh1238, Lloh1239
	.loh AdrpLdrGotLdr	Lloh1240, Lloh1241, Lloh1242
	.loh AdrpAdrp	Lloh1245, Lloh1246
	.loh AdrpAdrp	Lloh1244, Lloh1245
	.loh AdrpAdrp	Lloh1243, Lloh1244
	.loh AdrpAdd	Lloh1247, Lloh1248
	.loh AdrpAdd	Lloh1249, Lloh1250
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
	.uleb128 Ltmp1142-Lfunc_begin12         ;   Call between Lfunc_begin12 and Ltmp1142
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1142-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1143-Ltmp1142              ;   Call between Ltmp1142 and Ltmp1143
	.uleb128 Ltmp1144-Lfunc_begin12         ;     jumps to Ltmp1144
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1143-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1145-Ltmp1143              ;   Call between Ltmp1143 and Ltmp1145
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1145-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1148-Ltmp1145              ;   Call between Ltmp1145 and Ltmp1148
	.uleb128 Ltmp1176-Lfunc_begin12         ;     jumps to Ltmp1176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1149-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1150-Ltmp1149              ;   Call between Ltmp1149 and Ltmp1150
	.uleb128 Ltmp1169-Lfunc_begin12         ;     jumps to Ltmp1169
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1151-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1152-Ltmp1151              ;   Call between Ltmp1151 and Ltmp1152
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1153-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1162-Ltmp1153              ;   Call between Ltmp1153 and Ltmp1162
	.uleb128 Ltmp1169-Lfunc_begin12         ;     jumps to Ltmp1169
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1179-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1180-Ltmp1179              ;   Call between Ltmp1179 and Ltmp1180
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1163-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1168-Ltmp1163              ;   Call between Ltmp1163 and Ltmp1168
	.uleb128 Ltmp1169-Lfunc_begin12         ;     jumps to Ltmp1169
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1170-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1171-Ltmp1170              ;   Call between Ltmp1170 and Ltmp1171
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1181-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Ltmp1182-Ltmp1181              ;   Call between Ltmp1181 and Ltmp1182
	.uleb128 Ltmp1183-Lfunc_begin12         ;     jumps to Ltmp1183
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1184-Lfunc_begin12         ; >> Call Site 12 <<
	.uleb128 Ltmp1185-Ltmp1184              ;   Call between Ltmp1184 and Ltmp1185
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1186-Lfunc_begin12         ; >> Call Site 13 <<
	.uleb128 Ltmp1187-Ltmp1186              ;   Call between Ltmp1186 and Ltmp1187
	.uleb128 Ltmp1188-Lfunc_begin12         ;     jumps to Ltmp1188
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1189-Lfunc_begin12         ; >> Call Site 14 <<
	.uleb128 Ltmp1192-Ltmp1189              ;   Call between Ltmp1189 and Ltmp1192
	.uleb128 Ltmp1193-Lfunc_begin12         ;     jumps to Ltmp1193
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1194-Lfunc_begin12         ; >> Call Site 15 <<
	.uleb128 Ltmp1197-Ltmp1194              ;   Call between Ltmp1194 and Ltmp1197
	.uleb128 Ltmp1225-Lfunc_begin12         ;     jumps to Ltmp1225
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1198-Lfunc_begin12         ; >> Call Site 16 <<
	.uleb128 Ltmp1199-Ltmp1198              ;   Call between Ltmp1198 and Ltmp1199
	.uleb128 Ltmp1208-Lfunc_begin12         ;     jumps to Ltmp1208
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1200-Lfunc_begin12         ; >> Call Site 17 <<
	.uleb128 Ltmp1201-Ltmp1200              ;   Call between Ltmp1200 and Ltmp1201
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1202-Lfunc_begin12         ; >> Call Site 18 <<
	.uleb128 Ltmp1207-Ltmp1202              ;   Call between Ltmp1202 and Ltmp1207
	.uleb128 Ltmp1208-Lfunc_begin12         ;     jumps to Ltmp1208
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1230-Lfunc_begin12         ; >> Call Site 19 <<
	.uleb128 Ltmp1231-Ltmp1230              ;   Call between Ltmp1230 and Ltmp1231
	.uleb128 Ltmp1232-Lfunc_begin12         ;     jumps to Ltmp1232
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1233-Lfunc_begin12         ; >> Call Site 20 <<
	.uleb128 Ltmp1173-Ltmp1233              ;   Call between Ltmp1233 and Ltmp1173
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1174-Lfunc_begin12         ; >> Call Site 21 <<
	.uleb128 Ltmp1175-Ltmp1174              ;   Call between Ltmp1174 and Ltmp1175
	.uleb128 Ltmp1176-Lfunc_begin12         ;     jumps to Ltmp1176
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1177-Lfunc_begin12         ; >> Call Site 22 <<
	.uleb128 Ltmp1210-Ltmp1177              ;   Call between Ltmp1177 and Ltmp1210
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1211-Lfunc_begin12         ; >> Call Site 23 <<
	.uleb128 Ltmp1214-Ltmp1211              ;   Call between Ltmp1211 and Ltmp1214
	.uleb128 Ltmp1225-Lfunc_begin12         ;     jumps to Ltmp1225
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1215-Lfunc_begin12         ; >> Call Site 24 <<
	.uleb128 Ltmp1216-Ltmp1215              ;   Call between Ltmp1215 and Ltmp1216
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1217-Lfunc_begin12         ; >> Call Site 25 <<
	.uleb128 Ltmp1218-Ltmp1217              ;   Call between Ltmp1217 and Ltmp1218
	.uleb128 Ltmp1225-Lfunc_begin12         ;     jumps to Ltmp1225
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1219-Lfunc_begin12         ; >> Call Site 26 <<
	.uleb128 Ltmp1220-Ltmp1219              ;   Call between Ltmp1219 and Ltmp1220
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1221-Lfunc_begin12         ; >> Call Site 27 <<
	.uleb128 Ltmp1224-Ltmp1221              ;   Call between Ltmp1221 and Ltmp1224
	.uleb128 Ltmp1225-Lfunc_begin12         ;     jumps to Ltmp1225
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1226-Lfunc_begin12         ; >> Call Site 28 <<
	.uleb128 Ltmp1229-Ltmp1226              ;   Call between Ltmp1226 and Ltmp1229
	.uleb128 Ltmp1239-Lfunc_begin12         ;     jumps to Ltmp1239
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1229-Lfunc_begin12         ; >> Call Site 29 <<
	.uleb128 Lfunc_end12-Ltmp1229           ;   Call between Ltmp1229 and Lfunc_end12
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
Ltmp1292:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1292
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_disable_interaction_recursive
_sc_disable_interaction_recursive:      ; @sc_disable_interaction_recursive
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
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
Lloh1251:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1252:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1253:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB22_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB22_17
; %bb.2:
Lloh1254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh1255:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
Ltmp1240:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1241:
LBB22_3:
Lloh1256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh1257:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
Ltmp1243:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1244:
; %bb.4:
	mov	x21, x0
LBB22_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh1258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh1259:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1246:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1247:
; %bb.6:
	mov	x23, x0
	cbz	x0, LBB22_15
; %bb.7:
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
LBB22_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB22_9 Depth 2
	mov	x25, #0                         ; =0x0
LBB22_9:                                ;   Parent Loop BB22_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB22_11
; %bb.10:                               ;   in Loop: Header=BB22_9 Depth=2
Ltmp1248:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1249:
LBB22_11:                               ;   in Loop: Header=BB22_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp1250:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp1251:
; %bb.12:                               ;   in Loop: Header=BB22_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB22_9
; %bb.13:                               ;   in Loop: Header=BB22_8 Depth=1
Ltmp1252:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1253:
; %bb.14:                               ;   in Loop: Header=BB22_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB22_8
LBB22_15:
Ltmp1254:
	mov	x0, x21
	bl	_objc_release
Ltmp1255:
; %bb.16:
Ltmp1256:
	mov	x0, x21
	bl	_objc_release
Ltmp1257:
LBB22_17:
Ltmp1258:
	mov	x0, x19
	bl	_objc_release
Ltmp1259:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh1260:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1261:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1262:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB22_20
; %bb.19:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
LBB22_20:
	bl	___stack_chk_fail
LBB22_21:
Ltmp1245:
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB22_5
LBB22_23:
Ltmp1242:
	cbz	w1, LBB22_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_3
LBB22_26:
Ltmp1260:
LBB22_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1251, Lloh1252, Lloh1253
	.loh AdrpLdr	Lloh1254, Lloh1255
	.loh AdrpLdr	Lloh1256, Lloh1257
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpLdrGotLdr	Lloh1260, Lloh1261, Lloh1262
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp1240-Lfunc_begin13         ;   Call between Lfunc_begin13 and Ltmp1240
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1240-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1241-Ltmp1240              ;   Call between Ltmp1240 and Ltmp1241
	.uleb128 Ltmp1242-Lfunc_begin13         ;     jumps to Ltmp1242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1243-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1244-Ltmp1243              ;   Call between Ltmp1243 and Ltmp1244
	.uleb128 Ltmp1245-Lfunc_begin13         ;     jumps to Ltmp1245
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1244-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1246-Ltmp1244              ;   Call between Ltmp1244 and Ltmp1246
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1246-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1259-Ltmp1246              ;   Call between Ltmp1246 and Ltmp1259
	.uleb128 Ltmp1260-Lfunc_begin13         ;     jumps to Ltmp1260
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1259-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Lfunc_end13-Ltmp1259           ;   Call between Ltmp1259 and Lfunc_end13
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
Ltmp1293:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1293
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_probe_remote_hit_test
lCPI23_0:
	.quad	0x4069200000000000              ; double 201
lCPI23_1:
	.quad	0x407b500000000000              ; double 437
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_probe_remote_hit_test:              ; @sc_probe_remote_hit_test
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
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
	cbz	x0, LBB23_5
; %bb.1:
Lloh1263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh1264:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB23_5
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
	b.le	LBB23_6
; %bb.3:
Lloh1265:
	adrp	x8, _gBounds.0@PAGE
Lloh1266:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1267:
	adrp	x8, _gBounds.1@PAGE
Lloh1268:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp1261:
	bl	_CGRectGetMidX
Ltmp1262:
; %bb.4:
	mov.16b	v8, v0
	b	LBB23_7
LBB23_5:
Lloh1269:
	adrp	x8, l__unnamed_cfstring_.363@PAGE
Lloh1270:
	add	x8, x8, l__unnamed_cfstring_.363@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB23_17
LBB23_6:
Lloh1271:
	adrp	x8, lCPI23_0@PAGE
Lloh1272:
	ldr	d8, [x8, lCPI23_0@PAGEOFF]
LBB23_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB23_10
; %bb.8:
Lloh1273:
	adrp	x8, _gBounds.0@PAGE
Lloh1274:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1275:
	adrp	x8, _gBounds.1@PAGE
Lloh1276:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp1264:
	bl	_CGRectGetMidY
Ltmp1265:
; %bb.9:
	mov.16b	v1, v0
	b	LBB23_11
LBB23_10:
Lloh1277:
	adrp	x8, lCPI23_1@PAGE
Lloh1278:
	ldr	d1, [x8, lCPI23_1@PAGEOFF]
LBB23_11:
Lloh1279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh1280:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp1266:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1267:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB23_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh1281:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1282:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1283:
	adrp	x9, l_.str.374@PAGE
Lloh1284:
	add	x9, x9, l_.str.374@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh1285:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh1286:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	str	x9, [sp]
Lloh1287:
	adrp	x2, l__unnamed_cfstring_.373@PAGE
Lloh1288:
	add	x2, x2, l__unnamed_cfstring_.373@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	mov	w21, #0                         ; =0x0
	b	LBB23_16
LBB23_14:
Lloh1289:
	adrp	x8, l__unnamed_cfstring_.370@PAGE
Lloh1290:
	add	x8, x8, l__unnamed_cfstring_.370@PAGEOFF
	str	x8, [x21]
LBB23_15:
	mov	w21, #1                         ; =0x1
LBB23_16:
	mov	x0, x22
	bl	_objc_release
LBB23_17:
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
LBB23_18:
Ltmp1263:
	b	LBB23_20
LBB23_19:
Ltmp1268:
LBB23_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB23_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh1291:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1292:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1293:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh1294:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp1269:
	str	x23, [sp]
Lloh1295:
	adrp	x2, l__unnamed_cfstring_.367@PAGE
Lloh1296:
	add	x2, x2, l__unnamed_cfstring_.367@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1270:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB23_15
LBB23_23:
Ltmp1271:
	mov	x23, x0
	bl	_objc_end_catch
LBB23_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1263, Lloh1264
	.loh AdrpLdr	Lloh1267, Lloh1268
	.loh AdrpAdrp	Lloh1265, Lloh1267
	.loh AdrpLdr	Lloh1265, Lloh1266
	.loh AdrpAdd	Lloh1269, Lloh1270
	.loh AdrpLdr	Lloh1271, Lloh1272
	.loh AdrpLdr	Lloh1275, Lloh1276
	.loh AdrpAdrp	Lloh1273, Lloh1275
	.loh AdrpLdr	Lloh1273, Lloh1274
	.loh AdrpLdr	Lloh1277, Lloh1278
	.loh AdrpLdr	Lloh1279, Lloh1280
	.loh AdrpAdd	Lloh1287, Lloh1288
	.loh AdrpLdr	Lloh1285, Lloh1286
	.loh AdrpAdd	Lloh1283, Lloh1284
	.loh AdrpLdr	Lloh1281, Lloh1282
	.loh AdrpAdd	Lloh1289, Lloh1290
	.loh AdrpAdd	Lloh1295, Lloh1296
	.loh AdrpLdr	Lloh1293, Lloh1294
	.loh AdrpAdrp	Lloh1291, Lloh1293
	.loh AdrpLdr	Lloh1291, Lloh1292
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table23:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Lfunc_begin14-Lfunc_begin14    ; >> Call Site 1 <<
	.uleb128 Ltmp1261-Lfunc_begin14         ;   Call between Lfunc_begin14 and Ltmp1261
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1261-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1262-Ltmp1261              ;   Call between Ltmp1261 and Ltmp1262
	.uleb128 Ltmp1263-Lfunc_begin14         ;     jumps to Ltmp1263
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1264-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1267-Ltmp1264              ;   Call between Ltmp1264 and Ltmp1267
	.uleb128 Ltmp1268-Lfunc_begin14         ;     jumps to Ltmp1268
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1267-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1269-Ltmp1267              ;   Call between Ltmp1267 and Ltmp1269
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1269-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1270-Ltmp1269              ;   Call between Ltmp1269 and Ltmp1270
	.uleb128 Ltmp1271-Lfunc_begin14         ;     jumps to Ltmp1271
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1270-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Lfunc_end14-Ltmp1270           ;   Call between Ltmp1270 and Lfunc_end14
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
Ltmp1294:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1294
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function script_canvas_show.cold.1
_script_canvas_show.cold.1:             ; @script_canvas_show.cold.1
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
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function script_canvas_show.cold.2
_script_canvas_show.cold.2:             ; @script_canvas_show.cold.2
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
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function script_canvas_show.cold.3
_script_canvas_show.cold.3:             ; @script_canvas_show.cold.3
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
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function script_canvas_show.cold.4
_script_canvas_show.cold.4:             ; @script_canvas_show.cold.4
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
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function script_canvas_show.cold.5
_script_canvas_show.cold.5:             ; @script_canvas_show.cold.5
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
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function script_canvas_show.cold.6
_script_canvas_show.cold.6:             ; @script_canvas_show.cold.6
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
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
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
.zerofill __DATA,__bss,_gTargetFps,8,3  ; @gTargetFps
.zerofill __DATA,__bss,_gDrawFps,8,3    ; @gDrawFps
.zerofill __DATA,__bss,_gPrefFpsPreferred,4,2 ; @gPrefFpsPreferred
.zerofill __DATA,__bss,_gPrefFpsMax,4,2 ; @gPrefFpsMax
.zerofill __DATA,__bss,_gPrefFpsMin,4,2 ; @gPrefFpsMin
.zerofill __DATA,__bss,_gPrefFpsApplied,1,0 ; @gPrefFpsApplied
.zerofill __DATA,__bss,_gPrefFpsSelector,64,0 ; @gPrefFpsSelector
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

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	22                              ; 0x16

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.101"
_OBJC_CLASSLIST_REFERENCES_$_.101:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__cstring,cstring_literals
l_.str.105:                             ; @.str.105
	.asciz	"shown"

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
	.asciz	"ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.109
l__unnamed_cfstring_.109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.108
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"titleSeen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"htmlMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"custom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.120:                             ; @.str.120
	.asciz	"default"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.121
l__unnamed_cfstring_.121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.120
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.123:                             ; @.str.123
	.asciz	"owner"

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
	.asciz	"title"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.127
l__unnamed_cfstring_.127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.126
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.132:                             ; @.str.132
	.asciz	"drawFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.133
l__unnamed_cfstring_.133:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.132
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"targetFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.asciz	"preferredFrameRateRange"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.139
l__unnamed_cfstring_.139:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.138
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.141:                             ; @.str.141
	.asciz	"min"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.143:              ; @OBJC_METH_VAR_NAME_.143
	.asciz	"numberWithFloat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.144
_OBJC_SELECTOR_REFERENCES_.144:
	.quad	l_OBJC_METH_VAR_NAME_.143

	.section	__TEXT,__cstring,cstring_literals
l_.str.146:                             ; @.str.146
	.asciz	"max"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.147
l__unnamed_cfstring_.147:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.146
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.149:                             ; @.str.149
	.asciz	"preferred"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.150
l__unnamed_cfstring_.150:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.149
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.152:                             ; @.str.152
	.asciz	"applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.153
l__unnamed_cfstring_.153:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.152
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.155:                             ; @.str.155
	.asciz	"selector"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.156
l__unnamed_cfstring_.156:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.155
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.157:              ; @OBJC_METH_VAR_NAME_.157
	.asciz	"stringWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.158
_OBJC_SELECTOR_REFERENCES_.158:
	.quad	l_OBJC_METH_VAR_NAME_.157

	.section	__TEXT,__cstring,cstring_literals
l_.str.160:                             ; @.str.160
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.161
l__unnamed_cfstring_.161:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.160
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.163:                             ; @.str.163
	.asciz	"ops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.164
l__unnamed_cfstring_.164:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.163
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.166:                             ; @.str.166
	.asciz	"renderRotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.167
l__unnamed_cfstring_.167:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.166
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.169:                             ; @.str.169
	.asciz	"viewport"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.170
l__unnamed_cfstring_.170:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.169
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.172:                             ; @.str.172
	.asciz	"innerWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.173
l__unnamed_cfstring_.173:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.172
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gViewW,8,3      ; @gViewW
	.section	__TEXT,__cstring,cstring_literals
l_.str.175:                             ; @.str.175
	.asciz	"innerHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.176
l__unnamed_cfstring_.176:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.175
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gViewH,8,3      ; @gViewH
	.section	__TEXT,__cstring,cstring_literals
l_.str.178:                             ; @.str.178
	.asciz	"dpr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.179
l__unnamed_cfstring_.179:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.178
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDpr,8,3        ; @gDpr
	.section	__TEXT,__cstring,cstring_literals
l_.str.181:                             ; @.str.181
	.asciz	"visualViewportOffsetTop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.182
l__unnamed_cfstring_.182:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.181
	.quad	23                              ; 0x17

.zerofill __DATA,__bss,_gOffTop,8,3     ; @gOffTop
	.section	__TEXT,__cstring,cstring_literals
l_.str.184:                             ; @.str.184
	.asciz	"visualViewportOffsetLeft"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.185
l__unnamed_cfstring_.185:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.184
	.quad	24                              ; 0x18

.zerofill __DATA,__bss,_gOffLeft,8,3    ; @gOffLeft
	.section	__TEXT,__cstring,cstring_literals
l_.str.187:                             ; @.str.187
	.asciz	"visualViewportHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.188
l__unnamed_cfstring_.188:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.187
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gVH,8,3         ; @gVH
	.section	__TEXT,__cstring,cstring_literals
l_.str.190:                             ; @.str.190
	.asciz	"pushes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.191
l__unnamed_cfstring_.191:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.190
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.201:                             ; @.str.201
	.asciz	"last_send_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.202
l__unnamed_cfstring_.202:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.201
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.204:                             ; @.str.204
	.asciz	"last_send_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.205
l__unnamed_cfstring_.205:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.204
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.206:                             ; @.str.206
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.206
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.208:                             ; @.str.208
	.asciz	"last_drop_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.209
l__unnamed_cfstring_.209:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.208
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.211:                             ; @.str.211
	.asciz	"last_drop_reason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.212
l__unnamed_cfstring_.212:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.211
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.214:                             ; @.str.214
	.asciz	"backpressured"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.215
l__unnamed_cfstring_.215:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.214
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.217:                             ; @.str.217
	.asciz	"probe_sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.218
l__unnamed_cfstring_.218:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.217
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.220:                             ; @.str.220
	.asciz	"backpressure_drops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.221
l__unnamed_cfstring_.221:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.220
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.223:                             ; @.str.223
	.asciz	"max_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.224
l__unnamed_cfstring_.224:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.223
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4054000000000000              ; double 80

	.section	__TEXT,__cstring,cstring_literals
l_.str.226:                             ; @.str.226
	.asciz	"probe_interval_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.227
l__unnamed_cfstring_.227:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.226
	.quad	17                              ; 0x11

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.229
l__unnamed_nsconstantdoublenumber_.229:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4087700000000000              ; double 750

	.section	__TEXT,__cstring,cstring_literals
l_.str.231:                             ; @.str.231
	.asciz	"last_scene_bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.232
l__unnamed_cfstring_.232:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.231
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.233:              ; @OBJC_METH_VAR_NAME_.233
	.asciz	"numberWithLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.234
_OBJC_SELECTOR_REFERENCES_.234:
	.quad	l_OBJC_METH_VAR_NAME_.233

	.section	__TEXT,__cstring,cstring_literals
l_.str.236:                             ; @.str.236
	.asciz	"title_age_ms"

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
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.242:                             ; @.str.242
	.asciz	"orientation"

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
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gWinRemoteClass,8,3 ; @gWinRemoteClass
.zerofill __DATA,__bss,_gWinHitTestTarget,8,3 ; @gWinHitTestTarget
.zerofill __DATA,__bss,_gFrameRateSetCandidate,8,3 ; @gFrameRateSetCandidate
.zerofill __DATA,__bss,_gHighRefreshSetCandidate,8,3 ; @gHighRefreshSetCandidate
.zerofill __DATA,__bss,_gWinIsPassive,1,0 ; @gWinIsPassive
.zerofill __DATA,__bss,_gWinForcedHitTestNil,1,0 ; @gWinForcedHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.251:                             ; @.str.251
	.asciz	"AXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.252
l__unnamed_cfstring_.252:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.251
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.253:              ; @OBJC_METH_VAR_NAME_.253
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.254
_OBJC_SELECTOR_REFERENCES_.254:
	.quad	l_OBJC_METH_VAR_NAME_.253

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.255:              ; @OBJC_METH_VAR_NAME_.255
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.256
_OBJC_SELECTOR_REFERENCES_.256:
	.quad	l_OBJC_METH_VAR_NAME_.255

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.257"
_OBJC_CLASSLIST_REFERENCES_$_.257:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.258:              ; @OBJC_METH_VAR_NAME_.258
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.259
_OBJC_SELECTOR_REFERENCES_.259:
	.quad	l_OBJC_METH_VAR_NAME_.258

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.260:              ; @OBJC_METH_VAR_NAME_.260
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.261
_OBJC_SELECTOR_REFERENCES_.261:
	.quad	l_OBJC_METH_VAR_NAME_.260

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.262:              ; @OBJC_METH_VAR_NAME_.262
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.263
_OBJC_SELECTOR_REFERENCES_.263:
	.quad	l_OBJC_METH_VAR_NAME_.262

	.section	__TEXT,__cstring,cstring_literals
l_.str.265:                             ; @.str.265
	.asciz	"[scriptcanvas] AXUIPassiveWindow creation failed: %@; using ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.266
l__unnamed_cfstring_.266:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.265
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.267"
_OBJC_CLASSLIST_REFERENCES_$_.267:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.268"
_OBJC_CLASSLIST_REFERENCES_$_.268:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.269:              ; @OBJC_METH_VAR_NAME_.269
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.270
_OBJC_SELECTOR_REFERENCES_.270:
	.quad	l_OBJC_METH_VAR_NAME_.269

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.271:              ; @OBJC_METH_VAR_NAME_.271
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.272
_OBJC_SELECTOR_REFERENCES_.272:
	.quad	l_OBJC_METH_VAR_NAME_.271

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.273:              ; @OBJC_METH_VAR_NAME_.273
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.274
_OBJC_SELECTOR_REFERENCES_.274:
	.quad	l_OBJC_METH_VAR_NAME_.273

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.275:              ; @OBJC_METH_VAR_NAME_.275
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.276
_OBJC_SELECTOR_REFERENCES_.276:
	.quad	l_OBJC_METH_VAR_NAME_.275

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.277:              ; @OBJC_METH_VAR_NAME_.277
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.278
_OBJC_SELECTOR_REFERENCES_.278:
	.quad	l_OBJC_METH_VAR_NAME_.277

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.279"
_OBJC_CLASSLIST_REFERENCES_$_.279:
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"overlay root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.283:              ; @OBJC_METH_VAR_NAME_.283
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.284
_OBJC_SELECTOR_REFERENCES_.284:
	.quad	l_OBJC_METH_VAR_NAME_.283

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.285:              ; @OBJC_METH_VAR_NAME_.285
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.286
_OBJC_SELECTOR_REFERENCES_.286:
	.quad	l_OBJC_METH_VAR_NAME_.285

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__TEXT,__cstring,cstring_literals
l_.str.288:                             ; @.str.288
	.asciz	"overlay window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.289
l__unnamed_cfstring_.289:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.288
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.291:                             ; @.str.291
	.asciz	"[scriptcanvas] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.292
l__unnamed_cfstring_.292:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.291
	.quad	24                              ; 0x18

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.293"
_OBJC_CLASSLIST_REFERENCES_$_.293:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.294:              ; @OBJC_METH_VAR_NAME_.294
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.295
_OBJC_SELECTOR_REFERENCES_.295:
	.quad	l_OBJC_METH_VAR_NAME_.294

	.section	__TEXT,__cstring,cstring_literals
l_.str.297:                             ; @.str.297
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.298
l__unnamed_cfstring_.298:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.297
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.299:              ; @OBJC_METH_VAR_NAME_.299
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.300
_OBJC_SELECTOR_REFERENCES_.300:
	.quad	l_OBJC_METH_VAR_NAME_.299

	.section	__TEXT,__cstring,cstring_literals
l_.str.302:                             ; @.str.302
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.303
l__unnamed_cfstring_.303:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.302
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.303
	.quad	l__unnamed_cfstring_.306

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.307:              ; @OBJC_METH_VAR_NAME_.307
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.308
_OBJC_SELECTOR_REFERENCES_.308:
	.quad	l_OBJC_METH_VAR_NAME_.307

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.309"
_OBJC_CLASSLIST_REFERENCES_$_.309:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.311:                             ; @.str.311
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.312
l__unnamed_cfstring_.312:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.311
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.313:              ; @OBJC_METH_VAR_NAME_.313
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.314
_OBJC_SELECTOR_REFERENCES_.314:
	.quad	l_OBJC_METH_VAR_NAME_.313

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.315:              ; @OBJC_METH_VAR_NAME_.315
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.316
_OBJC_SELECTOR_REFERENCES_.316:
	.quad	l_OBJC_METH_VAR_NAME_.315

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.317:              ; @OBJC_METH_VAR_NAME_.317
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.318
_OBJC_SELECTOR_REFERENCES_.318:
	.quad	l_OBJC_METH_VAR_NAME_.317

	.section	__TEXT,__cstring,cstring_literals
l_.str.319:                             ; @.str.319
	.asciz	"object_getClass"

l_.str.320:                             ; @.str.320
	.asciz	"sched_yield"

l_.str.321:                             ; @.str.321
	.asciz	"hitTest:withEvent:"

l_.str.322:                             ; @.str.322
	.asciz	"pointInside:withEvent:"

l_.str.323:                             ; @.str.323
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.324:                             ; @.str.324
	.asciz	"class_replaceMethod"

l_.str.325:                             ; @.str.325
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.327:                             ; @.str.327
	.asciz	"[scriptcanvas] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.328
l__unnamed_cfstring_.328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.327
	.quad	104                             ; 0x68

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gDeviceMaxFps
_gDeviceMaxFps:
	.long	60                              ; 0x3c

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.329"
_OBJC_CLASSLIST_REFERENCES_$_.329:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__cstring,cstring_literals
l_.str.331:                             ; @.str.331
	.asciz	"setPreferredFrameRateRange:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.332
l__unnamed_cfstring_.332:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.331
	.quad	27                              ; 0x1b

	.section	__TEXT,__cstring,cstring_literals
l_.str.334:                             ; @.str.334
	.asciz	"_setPreferredFrameRateRange:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.335
l__unnamed_cfstring_.335:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.334
	.quad	28                              ; 0x1c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"arrayWithObjects:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.337
_OBJC_SELECTOR_REFERENCES_.337:
	.quad	l_OBJC_METH_VAR_NAME_.336

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.338:              ; @OBJC_METH_VAR_NAME_.338
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.339
_OBJC_SELECTOR_REFERENCES_.339:
	.quad	l_OBJC_METH_VAR_NAME_.338

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.340:              ; @OBJC_METH_VAR_NAME_.340
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.341
_OBJC_SELECTOR_REFERENCES_.341:
	.quad	l_OBJC_METH_VAR_NAME_.340

	.section	__TEXT,__cstring,cstring_literals
l_.str.342:                             ; @.str.342
	.asciz	"respondsToSelector:"

l_.str.344:                             ; @.str.344
	.asciz	"[scriptcanvas] frame-rate bool setter %s applied to view"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.345
l__unnamed_cfstring_.345:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.344
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.346:                             ; @.str.346
	.asciz	"objc_msgSend"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.347:              ; @OBJC_METH_VAR_NAME_.347
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.348
_OBJC_SELECTOR_REFERENCES_.348:
	.quad	l_OBJC_METH_VAR_NAME_.347

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.349:                             ; @.str.349
	.asciz	"class_getName"

l_.str.350:                             ; @.str.350
	.asciz	"class_getInstanceMethod"

l_.str.351:                             ; @.str.351
	.asciz	"method_getImplementation"

l_.str.352:                             ; @.str.352
	.asciz	"UIWindow"

l_.str.353:                             ; @.str.353
	.asciz	"class_getInstanceVariable"

l_.str.354:                             ; @.str.354
	.asciz	"_ignoresHitTest"

l_.str.356:                             ; @.str.356
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.357
l__unnamed_cfstring_.357:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.356
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.359:                             ; @.str.359
	.asciz	"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.360
l__unnamed_cfstring_.360:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.359
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.362:                             ; @.str.362
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.363
l__unnamed_cfstring_.363:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.362
	.quad	9                               ; 0x9

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.364
_OBJC_SELECTOR_REFERENCES_.364:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.366:                             ; @.str.366
	.asciz	"probe-exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.367
l__unnamed_cfstring_.367:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.366
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.369:                             ; @.str.369
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.370
l__unnamed_cfstring_.370:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.369
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.372:                             ; @.str.372
	.asciz	"%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.373
l__unnamed_cfstring_.373:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.372
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.374:                             ; @.str.374
	.asciz	"?"

l_.str.376:                             ; @.str.376
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.377
l__unnamed_cfstring_.377:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.376
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.379:                             ; @.str.379
	.asciz	"WKWebView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.380
l__unnamed_cfstring_.380:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.379
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.382:                             ; @.str.382
	.asciz	"WKWebViewConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.383
l__unnamed_cfstring_.383:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.382
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.384:                             ; @.str.384
	.asciz	"dlopen"

l_.str.385:                             ; @.str.385
	.asciz	"/System/Library/Frameworks/WebKit.framework/WebKit"

l_.str.387:                             ; @.str.387
	.asciz	"[scriptcanvas] WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.388
l__unnamed_cfstring_.388:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.387
	.quad	105                             ; 0x69

	.section	__TEXT,__cstring,cstring_literals
l_.str.389:                             ; @.str.389
	.asciz	"yes"

l_.str.390:                             ; @.str.390
	.asciz	"no"

l_.str.392:                             ; @.str.392
	.asciz	"WKWebView is not available in SpringBoard (WebKit could not be loaded)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.393
l__unnamed_cfstring_.393:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.392
	.quad	70                              ; 0x46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.394:              ; @OBJC_METH_VAR_NAME_.394
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.395
_OBJC_SELECTOR_REFERENCES_.395:
	.quad	l_OBJC_METH_VAR_NAME_.394

	.section	__TEXT,__cstring,cstring_literals
l_.str.397:                             ; @.str.397
	.asciz	"WKWebViewConfiguration could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.398
l__unnamed_cfstring_.398:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.397
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.399:              ; @OBJC_METH_VAR_NAME_.399
	.asciz	"initWithFrame:configuration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.400
_OBJC_SELECTOR_REFERENCES_.400:
	.quad	l_OBJC_METH_VAR_NAME_.399

	.section	__TEXT,__cstring,cstring_literals
l_.str.402:                             ; @.str.402
	.asciz	"WKWebView -initWithFrame:configuration: returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.403
l__unnamed_cfstring_.403:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.402
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.404:              ; @OBJC_METH_VAR_NAME_.404
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.405
_OBJC_SELECTOR_REFERENCES_.405:
	.quad	l_OBJC_METH_VAR_NAME_.404

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.406:              ; @OBJC_METH_VAR_NAME_.406
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.407
_OBJC_SELECTOR_REFERENCES_.407:
	.quad	l_OBJC_METH_VAR_NAME_.406

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.408:              ; @OBJC_METH_VAR_NAME_.408
	.asciz	"setScrollEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.409
_OBJC_SELECTOR_REFERENCES_.409:
	.quad	l_OBJC_METH_VAR_NAME_.408

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.410:              ; @OBJC_METH_VAR_NAME_.410
	.asciz	"panGestureRecognizer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.411
_OBJC_SELECTOR_REFERENCES_.411:
	.quad	l_OBJC_METH_VAR_NAME_.410

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.412:              ; @OBJC_METH_VAR_NAME_.412
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.413
_OBJC_SELECTOR_REFERENCES_.413:
	.quad	l_OBJC_METH_VAR_NAME_.412

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.414:              ; @OBJC_METH_VAR_NAME_.414
	.asciz	"setBounces:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.415
_OBJC_SELECTOR_REFERENCES_.415:
	.quad	l_OBJC_METH_VAR_NAME_.414

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.416:              ; @OBJC_METH_VAR_NAME_.416
	.asciz	"setContentInsetAdjustmentBehavior:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.417
_OBJC_SELECTOR_REFERENCES_.417:
	.quad	l_OBJC_METH_VAR_NAME_.416

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.418:              ; @OBJC_METH_VAR_NAME_.418
	.asciz	"setContentInset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.419
_OBJC_SELECTOR_REFERENCES_.419:
	.quad	l_OBJC_METH_VAR_NAME_.418

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.420:              ; @OBJC_METH_VAR_NAME_.420
	.asciz	"setScrollIndicatorInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.421
_OBJC_SELECTOR_REFERENCES_.421:
	.quad	l_OBJC_METH_VAR_NAME_.420

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.422:              ; @OBJC_METH_VAR_NAME_.422
	.asciz	"setInsetsLayoutMarginsFromSafeArea:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.423
_OBJC_SELECTOR_REFERENCES_.423:
	.quad	l_OBJC_METH_VAR_NAME_.422

	.section	__TEXT,__cstring,cstring_literals
l_.str.425:                             ; @.str.425
	.asciz	"[scriptcanvas] scrollView setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.426
l__unnamed_cfstring_.426:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.425
	.quad	35                              ; 0x23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.427:              ; @OBJC_METH_VAR_NAME_.427
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.428
_OBJC_SELECTOR_REFERENCES_.428:
	.quad	l_OBJC_METH_VAR_NAME_.427

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.429:              ; @OBJC_METH_VAR_NAME_.429
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.430
_OBJC_SELECTOR_REFERENCES_.430:
	.quad	l_OBJC_METH_VAR_NAME_.429

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.431:              ; @OBJC_METH_VAR_NAME_.431
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.432
_OBJC_SELECTOR_REFERENCES_.432:
	.quad	l_OBJC_METH_VAR_NAME_.431

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.433"
_OBJC_CLASSLIST_REFERENCES_$_.433:
	.quad	_OBJC_CLASS_$_NSNull

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.434:              ; @OBJC_METH_VAR_NAME_.434
	.asciz	"null"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.435
_OBJC_SELECTOR_REFERENCES_.435:
	.quad	l_OBJC_METH_VAR_NAME_.434

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.436"
_OBJC_CLASSLIST_REFERENCES_$_.436:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.437:              ; @OBJC_METH_VAR_NAME_.437
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.438
_OBJC_SELECTOR_REFERENCES_.438:
	.quad	l_OBJC_METH_VAR_NAME_.437

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.439:              ; @OBJC_METH_VAR_NAME_.439
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.440
_OBJC_SELECTOR_REFERENCES_.440:
	.quad	l_OBJC_METH_VAR_NAME_.439

	.section	__TEXT,__cstring,cstring_literals
l_.str.442:                             ; @.str.442
	.asciz	"root"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.443
l__unnamed_cfstring_.443:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.442
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.445:                             ; @.str.445
	.asciz	"webview"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.446
l__unnamed_cfstring_.446:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.445
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.448:                             ; @.str.448
	.asciz	"scrollView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.449
l__unnamed_cfstring_.449:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.448
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.451:                             ; @.str.451
	.asciz	"layer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.452
l__unnamed_cfstring_.452:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.451
	.quad	5                               ; 0x5

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.454
__unnamed_array_storage.454:
	.quad	l__unnamed_cfstring_.246
	.quad	l__unnamed_cfstring_.443
	.quad	l__unnamed_cfstring_.446
	.quad	l__unnamed_cfstring_.449
	.quad	l__unnamed_cfstring_.452

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.455
l__unnamed_nsarray_.455:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	5                               ; 0x5
	.quad	__unnamed_array_storage.454

.zerofill __DATA,__bss,_gWebViewRemote,8,3 ; @gWebViewRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.457:                             ; @.str.457
	.asciz	"[scriptcanvas] WKWebView created id=0x%llx bounds=%.0fx%.0f html=%s chars; frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d selector=%s responders=[%@]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.458
l__unnamed_cfstring_.458:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.457
	.quad	176                             ; 0xb0

	.section	__TEXT,__cstring,cstring_literals
l_.str.459:                             ; @.str.459
	.asciz	"custom"

l_.str.460:                             ; @.str.460
	.asciz	"default"

l_.str.461:                             ; @.str.461
	.asciz	"-"

l_.str.463:                             ; @.str.463
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.464
l__unnamed_cfstring_.464:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.463
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_sc_probe_frame_rate_api.done,1,2 ; @sc_probe_frame_rate_api.done
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @sc_probe_frame_rate_api.needles
_sc_probe_frame_rate_api.needles:
	.quad	l_.str.465
	.quad	l_.str.466
	.quad	l_.str.467
	.quad	l_.str.468
	.quad	l_.str.469

	.section	__TEXT,__cstring,cstring_literals
l_.str.465:                             ; @.str.465
	.asciz	"framerat"

l_.str.466:                             ; @.str.466
	.asciz	"refreshrate"

l_.str.467:                             ; @.str.467
	.asciz	"highrefresh"

l_.str.468:                             ; @.str.468
	.asciz	"preferredframe"

l_.str.469:                             ; @.str.469
	.asciz	"framespersec"

l_.str.470:                             ; @.str.470
	.asciz	"UIView"

l_.str.471:                             ; @.str.471
	.asciz	"UIScrollView"

l_.str.472:                             ; @.str.472
	.asciz	"WKWebView"

l_.str.473:                             ; @.str.473
	.asciz	"CALayer"

l_.str.474:                             ; @.str.474
	.asciz	"UIScreen"

l_.str.475:                             ; @.str.475
	.asciz	"UIWindowScene"

l_.str.476:                             ; @.str.476
	.asciz	"UIScene"

l_.str.477:                             ; @.str.477
	.asciz	"WKContentView"

l_.str.478:                             ; @.str.478
	.asciz	"WKPreferences"

l_.str.479:                             ; @.str.479
	.asciz	"WKWebViewConfiguration"

l_.str.480:                             ; @.str.480
	.asciz	"CADisplayLink"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.sc_probe_frame_rate_api.classes
l___const.sc_probe_frame_rate_api.classes:
	.quad	l_.str.470
	.quad	l_.str.471
	.quad	l_.str.472
	.quad	l_.str.473
	.quad	l_.str.352
	.quad	l_.str.474
	.quad	l_.str.475
	.quad	l_.str.476
	.quad	l_.str.477
	.quad	l_.str.478
	.quad	l_.str.479
	.quad	l_.str.480

	.section	__TEXT,__cstring,cstring_literals
l_.str.481:                             ; @.str.481
	.asciz	"objc_getClass"

l_.str.482:                             ; @.str.482
	.asciz	"class_copyMethodList"

l_.str.483:                             ; @.str.483
	.asciz	"memcpy"

l_.str.484:                             ; @.str.484
	.asciz	"sel_getName"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.485:              ; @OBJC_METH_VAR_NAME_.485
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.486
_OBJC_SELECTOR_REFERENCES_.486:
	.quad	l_OBJC_METH_VAR_NAME_.485

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.487:              ; @OBJC_METH_VAR_NAME_.487
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.488
_OBJC_SELECTOR_REFERENCES_.488:
	.quad	l_OBJC_METH_VAR_NAME_.487

	.section	__TEXT,__cstring,cstring_literals
l_.str.489:                             ; @.str.489
	.asciz	"method_getTypeEncoding"

l_.str.491:                             ; @.str.491
	.asciz	"%@(%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.492
l__unnamed_cfstring_.492:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.491
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.494:                             ; @.str.494
	.asciz	"set"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.495
l__unnamed_cfstring_.495:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.494
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.496:              ; @OBJC_METH_VAR_NAME_.496
	.asciz	"hasPrefix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.497
_OBJC_SELECTOR_REFERENCES_.497:
	.quad	l_OBJC_METH_VAR_NAME_.496

	.section	__TEXT,__cstring,cstring_literals
l_.str.499:                             ; @.str.499
	.asciz	"framerat"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.500
l__unnamed_cfstring_.500:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.499
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.502:                             ; @.str.502
	.asciz	"fff"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.503
l__unnamed_cfstring_.503:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.502
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.504:              ; @OBJC_METH_VAR_NAME_.504
	.asciz	"rangeOfString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.505
_OBJC_SELECTOR_REFERENCES_.505:
	.quad	l_OBJC_METH_VAR_NAME_.504

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.506:              ; @OBJC_METH_VAR_NAME_.506
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.507
_OBJC_SELECTOR_REFERENCES_.507:
	.quad	l_OBJC_METH_VAR_NAME_.506

	.section	__TEXT,__cstring,cstring_literals
l_.str.509:                             ; @.str.509
	.asciz	"highrefresh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.510
l__unnamed_cfstring_.510:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.509
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.512:                             ; @.str.512
	.asciz	"B16"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.513
l__unnamed_cfstring_.513:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.512
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.514:              ; @OBJC_METH_VAR_NAME_.514
	.asciz	"hasSuffix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.515
_OBJC_SELECTOR_REFERENCES_.515:
	.quad	l_OBJC_METH_VAR_NAME_.514

	.section	__TEXT,__cstring,cstring_literals
l_.str.517:                             ; @.str.517
	.asciz	":8B"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.518
l__unnamed_cfstring_.518:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.517
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.520:                             ; @.str.520
	.asciz	"[scriptcanvas] frame-rate SPI probe %s: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.521
l__unnamed_cfstring_.521:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.520
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.523:                             ; @.str.523
	.asciz	", "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.523
	.quad	2                               ; 0x2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.525:              ; @OBJC_METH_VAR_NAME_.525
	.asciz	"componentsJoinedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.526
_OBJC_SELECTOR_REFERENCES_.526:
	.quad	l_OBJC_METH_VAR_NAME_.525

	.section	__TEXT,__cstring,cstring_literals
l_.str.527:                             ; @.str.527
	.asciz	"free"

l_.str.528:                             ; @.str.528
	.asciz	"configuration"

l_.str.529:                             ; @.str.529
	.asciz	"preferences"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.sc_apply_frame_rate_preferences.labels
l___const.sc_apply_frame_rate_preferences.labels:
	.quad	l_.str.528
	.quad	l_.str.529

	.section	__TEXT,__cstring,cstring_literals
l_.str.531:                             ; @.str.531
	.asciz	"[scriptcanvas] frame-rate bool setter %s applied to WKWebView %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.532
l__unnamed_cfstring_.532:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.531
	.quad	64                              ; 0x40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.533:              ; @OBJC_METH_VAR_NAME_.533
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.534
_OBJC_SELECTOR_REFERENCES_.534:
	.quad	l_OBJC_METH_VAR_NAME_.533

	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"setPreferredFrameRateRange:"

l_.str.536:                             ; @.str.536
	.asciz	"_setPreferredFrameRateRange:"

l_.str.538:                             ; @.str.538
	.asciz	"%@=%d/%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.540:              ; @OBJC_METH_VAR_NAME_.540
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.541
_OBJC_SELECTOR_REFERENCES_.541:
	.quad	l_OBJC_METH_VAR_NAME_.540

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.542"
_OBJC_CLASSLIST_REFERENCES_$_.542:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.543:              ; @OBJC_METH_VAR_NAME_.543
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.544
_OBJC_SELECTOR_REFERENCES_.544:
	.quad	l_OBJC_METH_VAR_NAME_.543

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.545:              ; @OBJC_METH_VAR_NAME_.545
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.546
_OBJC_SELECTOR_REFERENCES_.546:
	.quad	l_OBJC_METH_VAR_NAME_.545

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.547:              ; @OBJC_METH_VAR_NAME_.547
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.548
_OBJC_SELECTOR_REFERENCES_.548:
	.quad	l_OBJC_METH_VAR_NAME_.547

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.549:              ; @OBJC_METH_VAR_NAME_.549
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.550
_OBJC_SELECTOR_REFERENCES_.550:
	.quad	l_OBJC_METH_VAR_NAME_.549

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.551:              ; @OBJC_METH_VAR_NAME_.551
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.552
_OBJC_SELECTOR_REFERENCES_.552:
	.quad	l_OBJC_METH_VAR_NAME_.551

	.section	__TEXT,__cstring,cstring_literals
l_.str.554:                             ; @.str.554
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.555
l__unnamed_cfstring_.555:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.554
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.556:              ; @OBJC_METH_VAR_NAME_.556
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.557
_OBJC_SELECTOR_REFERENCES_.557:
	.quad	l_OBJC_METH_VAR_NAME_.556

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.559:                             ; @.str.559
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.560
l__unnamed_cfstring_.560:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.559
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.562:                             ; @.str.562
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.563
l__unnamed_cfstring_.563:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.562
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.565:                             ; @.str.565
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.566
l__unnamed_cfstring_.566:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.565
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.568:                             ; @.str.568
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.569
l__unnamed_cfstring_.569:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.568
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.571:                             ; @.str.571
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.572
l__unnamed_cfstring_.572:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.571
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.574:                             ; @.str.574
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.575
l__unnamed_cfstring_.575:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.574
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.576:              ; @OBJC_METH_VAR_NAME_.576
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.577
_OBJC_SELECTOR_REFERENCES_.577:
	.quad	l_OBJC_METH_VAR_NAME_.576

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"[scriptcanvas] WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.580
l__unnamed_cfstring_.580:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.579
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.581:              ; @OBJC_METH_VAR_NAME_.581
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.582
_OBJC_SELECTOR_REFERENCES_.582:
	.quad	l_OBJC_METH_VAR_NAME_.581

	.section	__TEXT,__cstring,cstring_literals
l_.str.584:                             ; @.str.584
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.585
l__unnamed_cfstring_.585:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.584
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.586:              ; @OBJC_METH_VAR_NAME_.586
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.587
_OBJC_SELECTOR_REFERENCES_.587:
	.quad	l_OBJC_METH_VAR_NAME_.586

	.section	__TEXT,__cstring,cstring_literals
l_.str.589:                             ; @.str.589
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.590
l__unnamed_cfstring_.590:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.589
	.quad	1                               ; 0x1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.591"
_OBJC_CLASSLIST_REFERENCES_$_.591:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.592:              ; @OBJC_METH_VAR_NAME_.592
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.593
_OBJC_SELECTOR_REFERENCES_.593:
	.quad	l_OBJC_METH_VAR_NAME_.592

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.594:              ; @OBJC_METH_VAR_NAME_.594
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.595
_OBJC_SELECTOR_REFERENCES_.595:
	.quad	l_OBJC_METH_VAR_NAME_.594

	.section	__TEXT,__cstring,cstring_literals
l_.str.597:                             ; @.str.597
	.asciz	"rdy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.598
l__unnamed_cfstring_.598:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.597
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.599:              ; @OBJC_METH_VAR_NAME_.599
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.600
_OBJC_SELECTOR_REFERENCES_.600:
	.quad	l_OBJC_METH_VAR_NAME_.599

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.601:              ; @OBJC_METH_VAR_NAME_.601
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.602
_OBJC_SELECTOR_REFERENCES_.602:
	.quad	l_OBJC_METH_VAR_NAME_.601

	.section	__TEXT,__cstring,cstring_literals
l_.str.604:                             ; @.str.604
	.asciz	"dfps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.605
l__unnamed_cfstring_.605:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.604
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.607:                             ; @.str.607
	.asciz	"tfps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.608
l__unnamed_cfstring_.608:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.607
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.610:                             ; @.str.610
	.asciz	"draw"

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
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.613
_OBJC_SELECTOR_REFERENCES_.613:
	.quad	l_OBJC_METH_VAR_NAME_.612

	.section	__TEXT,__cstring,cstring_literals
l_.str.615:                             ; @.str.615
	.asciz	"rot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.616
l__unnamed_cfstring_.616:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.615
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.618:                             ; @.str.618
	.asciz	"vw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.619
l__unnamed_cfstring_.619:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.618
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.621:                             ; @.str.621
	.asciz	"vh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.622
l__unnamed_cfstring_.622:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.621
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.624:                             ; @.str.624
	.asciz	"vvo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.625
l__unnamed_cfstring_.625:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.624
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.627:                             ; @.str.627
	.asciz	","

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
	.asciz	"vvh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.631
l__unnamed_cfstring_.631:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.630
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.633:                             ; @.str.633
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.634
l__unnamed_cfstring_.634:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.633
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.636:                             ; @.str.636
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.637
l__unnamed_cfstring_.637:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.636
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.639:                             ; @.str.639
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.640
l__unnamed_cfstring_.640:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.639
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.642:                             ; @.str.642
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.643
l__unnamed_cfstring_.643:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.642
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.645:                             ; @.str.645
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.646
l__unnamed_cfstring_.646:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.645
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.648:                             ; @.str.648
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.649
l__unnamed_cfstring_.649:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.648
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.651:                             ; @.str.651
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.652
l__unnamed_cfstring_.652:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.651
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.654:                             ; @.str.654
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.655
l__unnamed_cfstring_.655:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.654
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.657:                             ; @.str.657
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.658
l__unnamed_cfstring_.658:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.657
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.660:                             ; @.str.660
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.661
l__unnamed_cfstring_.661:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.660
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.663:                             ; @.str.663
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.664
l__unnamed_cfstring_.664:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.663
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.665:              ; @OBJC_METH_VAR_NAME_.665
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.666
_OBJC_SELECTOR_REFERENCES_.666:
	.quad	l_OBJC_METH_VAR_NAME_.665

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.667:              ; @OBJC_METH_VAR_NAME_.667
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.668
_OBJC_SELECTOR_REFERENCES_.668:
	.quad	l_OBJC_METH_VAR_NAME_.667

	.section	__TEXT,__cstring,cstring_literals
l_.str.670:                             ; @.str.670
	.asciz	"webviewId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.671
l__unnamed_cfstring_.671:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.670
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.673:                             ; @.str.673
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.674
l__unnamed_cfstring_.674:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.673
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.676:                             ; @.str.676
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.677
l__unnamed_cfstring_.677:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.676
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.560
	.quad	l__unnamed_cfstring_.563
	.quad	l__unnamed_cfstring_.566
	.quad	l__unnamed_cfstring_.569
	.quad	l__unnamed_cfstring_.572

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
