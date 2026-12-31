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
	tbz	x16, #62, Ltmp1254
	brk	#0xc471
Ltmp1254:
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
	tbz	x16, #62, Ltmp1255
	brk	#0xc471
Ltmp1255:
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
Lloh9:
	adrp	x21, _g_rl_ready@GOTPAGE
Lloh10:
	ldr	x21, [x21, _g_rl_ready@GOTPAGEOFF]
Lloh11:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh12:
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
Lloh13:
	adrp	x8, l__unnamed_cfstring_.8@PAGE
Lloh14:
	add	x8, x8, l__unnamed_cfstring_.8@PAGEOFF
	str	x8, [x9]
	b	LBB6_269
LBB6_3:
	ldr	w8, [x21]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB6_268
LBB6_4:
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Lloh15:
	adrp	x8, _gWin@PAGE
Lloh16:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh17:
	adrp	x8, _gRoot@PAGE
Lloh18:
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
Lloh19:
	adrp	x8, _gWinIsPassive@PAGE
	strb	wzr, [x8, _gWinIsPassive@PAGEOFF]
Lloh20:
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	wzr, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp3:
Lloh21:
	adrp	x0, l__unnamed_cfstring_.252@PAGE
Lloh22:
	add	x0, x0, l__unnamed_cfstring_.252@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp4:
; %bb.7:
	cbz	x0, LBB6_23
; %bb.8:
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh24:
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
Lloh25:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.256@PAGE
Lloh26:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
Ltmp7:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp8:
; %bb.11:
	mov	x22, x0
	b	LBB6_17
LBB6_12:
Lloh27:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh28:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	b	LBB6_94
LBB6_13:
Lloh29:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh30:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp9:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp10:
; %bb.14:
	mov	x20, x0
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh34:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp11:
	bl	_objc_msgSend
Ltmp12:
; %bb.15:
Lloh35:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh36:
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
	adrp	x9, _gWinIsPassive@PAGE
	strb	w8, [x9, _gWinIsPassive@PAGEOFF]
	b	LBB6_32
LBB6_19:
Ltmp2:
	b	LBB6_484
LBB6_20:
Ltmp15:
	mov	x19, x1
	mov	x22, x0
	cmp	w19, #1
	b.ne	LBB6_485
; %bb.21:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp16:
	str	x19, [sp]
Lloh37:
	adrp	x0, l__unnamed_cfstring_.266@PAGE
Lloh38:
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
Lloh39:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.256@PAGE
Lloh40:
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
Lloh41:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh42:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh44:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp25:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp26:
; %bb.29:
	mov	x20, x0
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh46:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp27:
	bl	_objc_msgSend
Ltmp28:
; %bb.30:
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh48:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Ltmp29:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp30:
; %bb.31:
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x22, LBB6_264
LBB6_32:
Lloh49:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGE
Lloh50:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh52:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp32:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.33:
	mov	x19, x0
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh54:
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
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh56:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
Ltmp36:
	mov	x0, x22
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp37:
; %bb.35:
Lloh57:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh58:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh59:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.276@PAGE
Lloh61:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.276@PAGEOFF]
Ltmp38:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp39:
; %bb.36:
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh63:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
Ltmp40:
	mov	x0, x22
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp41:
; %bb.37:
Lloh64:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh65:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp42:
	mov	x0, x22
	str	x1, [sp, #304]                  ; 8-byte Folded Spill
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
	mov	x19, x0
	cbz	x0, LBB6_55
; %bb.41:
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh67:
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
Lloh68:
	adrp	x0, l_.str.319@PAGE
Lloh69:
	add	x0, x0, l_.str.319@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp49:
; %bb.44:
Ltmp50:
	mov	x26, x0
Lloh70:
	adrp	x0, l_.str.320@PAGE
Lloh71:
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
Lloh72:
	adrp	x0, l_.str.321@PAGE
Lloh73:
	add	x0, x0, l_.str.321@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp53:
; %bb.48:
Ltmp54:
Lloh74:
	adrp	x0, l_.str.322@PAGE
Lloh75:
	add	x0, x0, l_.str.322@PAGEOFF
	bl	_rl_sel
Ltmp55:
; %bb.49:
Ltmp56:
	mov	x28, x0
Lloh76:
	adrp	x0, l_.str.323@PAGE
Lloh77:
	add	x0, x0, l_.str.323@PAGEOFF
	bl	_rl_cstr
Ltmp57:
; %bb.50:
Ltmp58:
	stp	x27, x0, [sp, #16]
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	stp	x26, x8, [sp]
Lloh78:
	adrp	x0, l_.str.324@PAGE
Lloh79:
	add	x0, x0, l_.str.324@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp59:
; %bb.51:
Ltmp60:
Lloh80:
	adrp	x0, l_.str.325@PAGE
Lloh81:
	add	x0, x0, l_.str.325@PAGEOFF
	bl	_rl_cstr
Ltmp61:
; %bb.52:
Ltmp62:
	stp	x27, x0, [sp, #16]
	stp	x26, x28, [sp]
Lloh82:
	adrp	x0, l_.str.324@PAGE
Lloh83:
	add	x0, x0, l_.str.324@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp63:
; %bb.53:
Ltmp64:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	stp	x8, x0, [sp, #8]
	str	x26, [sp]
Lloh84:
	adrp	x0, l__unnamed_cfstring_.328@PAGE
Lloh85:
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
Lloh86:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.279@PAGE
Lloh87:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.279@PAGEOFF]
Ltmp66:
	bl	_objc_alloc
Ltmp67:
; %bb.58:
	mov	x19, x0
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh89:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp68:
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
Ltmp69:
; %bb.59:
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Ltmp70:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp71:
; %bb.60:
	mov	x19, x0
	cbz	x0, LBB6_106
; %bb.61:
Lloh92:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGE
Lloh93:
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
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp80:
	mov	x0, x19
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp81:
; %bb.66:
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.286@PAGE
Lloh97:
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
Lloh98:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh99:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh100:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh101:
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
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh103:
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
Lloh104:
	adrp	x0, l_.str.319@PAGE
Lloh105:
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
Lloh106:
	adrp	x0, l_.str.349@PAGE
Lloh107:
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
Lloh108:
	adrp	x0, l_.str.321@PAGE
Lloh109:
	add	x0, x0, l_.str.321@PAGEOFF
	bl	_rl_sel
Ltmp104:
; %bb.80:
Ltmp105:
	mov	x24, x0
	stp	x23, x0, [sp]
Lloh110:
	adrp	x0, l_.str.350@PAGE
Lloh111:
	add	x0, x0, l_.str.350@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp106:
; %bb.81:
	cbz	x0, LBB6_83
; %bb.82:
Ltmp107:
	str	x0, [sp]
Lloh112:
	adrp	x0, l_.str.351@PAGE
Lloh113:
	add	x0, x0, l_.str.351@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp108:
LBB6_83:
Ltmp109:
Lloh114:
	adrp	x0, l_.str.352@PAGE
Lloh115:
	add	x0, x0, l_.str.352@PAGEOFF
	bl	_rl_class
Ltmp110:
; %bb.84:
	cbz	x0, LBB6_88
; %bb.85:
Ltmp111:
	stp	x0, x24, [sp]
Lloh116:
	adrp	x0, l_.str.350@PAGE
Lloh117:
	add	x0, x0, l_.str.350@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp112:
; %bb.86:
	cbz	x0, LBB6_88
; %bb.87:
Ltmp113:
	str	x0, [sp]
Lloh118:
	adrp	x0, l_.str.351@PAGE
Lloh119:
	add	x0, x0, l_.str.351@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp114:
LBB6_88:
Ltmp115:
Lloh120:
	adrp	x0, l_.str.354@PAGE
Lloh121:
	add	x0, x0, l_.str.354@PAGEOFF
	bl	_rl_cstr
Ltmp116:
; %bb.89:
Ltmp117:
	stp	x23, x0, [sp]
Lloh122:
	adrp	x0, l_.str.353@PAGE
Lloh123:
	add	x0, x0, l_.str.353@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp118:
; %bb.90:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x26, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB6_91:
Lloh124:
	adrp	x26, l__unnamed_cfstring_.357@PAGE
Lloh125:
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
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w9, [x9, _gWinIsPassive@PAGEOFF]
	adrp	x10, _gWinForcedHitTestNil@PAGE
	ldrb	w10, [x10, _gWinForcedHitTestNil@PAGEOFF]
	ldrb	w11, [x27, _gWinRemoteHitTestNil@PAGEOFF]
	ldr	x12, [x28, _gWinHitTestTarget@PAGEOFF]
Ltmp121:
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh126:
	adrp	x0, l__unnamed_cfstring_.360@PAGE
Lloh127:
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
Lloh128:
	adrp	x8, _gWin@PAGE
Lloh129:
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
Lloh130:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh131:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh132:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh133:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh134:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh135:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh136:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh137:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh138:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh139:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh140:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
LBB6_96:
Lloh141:
	adrp	x8, _gWebView@PAGE
Lloh142:
	ldr	x8, [x8, _gWebView@PAGEOFF]
	cbz	x8, LBB6_98
LBB6_97:
	mov	w0, #1                          ; =0x1
	b	LBB6_269
LBB6_98:
	ldr	w8, [x21]
Lloh143:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh144:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh145:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_108
; %bb.99:
Lloh146:
	adrp	x19, l__unnamed_cfstring_.377@PAGE
Lloh147:
	add	x19, x19, l__unnamed_cfstring_.377@PAGEOFF
LBB6_100:
	mov	x0, x19
	bl	_objc_retain
LBB6_101:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	cbz	x8, LBB6_104
; %bb.102:
Lloh148:
	adrp	x8, l__unnamed_cfstring_.16@PAGE
Lloh149:
	add	x8, x8, l__unnamed_cfstring_.16@PAGEOFF
	cmp	x19, #0
	csel	x0, x8, x19, eq
Ltmp605:
	bl	_objc_retainAutorelease
Ltmp606:
; %bb.103:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	str	x0, [x8]
LBB6_104:
Lloh150:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh151:
	adrp	x8, _gWin@PAGE
Lloh152:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp607:
	ldr	x1, [sp, #304]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp608:
LBB6_105:
Ltmp612:
	mov	x0, x19
	bl	_objc_release
Ltmp613:
	b	LBB6_268
LBB6_106:
Ltmp123:
Lloh153:
	adrp	x0, l__unnamed_cfstring_.282@PAGE
Lloh154:
	add	x0, x0, l__unnamed_cfstring_.282@PAGEOFF
	bl	_sc_error
Ltmp124:
; %bb.107:
	mov	x0, x22
	bl	_objc_release
	b	LBB6_265
LBB6_108:
Ltmp134:
Lloh155:
	adrp	x0, l__unnamed_cfstring_.380@PAGE
Lloh156:
	add	x0, x0, l__unnamed_cfstring_.380@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp135:
; %bb.109:
Ltmp137:
	mov	x20, x0
Lloh157:
	adrp	x0, l__unnamed_cfstring_.383@PAGE
Lloh158:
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
Lloh159:
	adrp	x0, l_.str.385@PAGE
Lloh160:
	add	x0, x0, l_.str.385@PAGEOFF
	bl	_rl_cstr
Ltmp141:
; %bb.113:
Ltmp142:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh161:
	adrp	x0, l_.str.384@PAGE
Lloh162:
	add	x0, x0, l_.str.384@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp143:
; %bb.114:
Ltmp144:
	mov	x19, x0
Lloh163:
	adrp	x0, l__unnamed_cfstring_.380@PAGE
Lloh164:
	add	x0, x0, l__unnamed_cfstring_.380@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp145:
; %bb.115:
Ltmp146:
	mov	x20, x0
Lloh165:
	adrp	x0, l__unnamed_cfstring_.383@PAGE
Lloh166:
	add	x0, x0, l__unnamed_cfstring_.383@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp147:
; %bb.116:
	mov	x21, x0
Lloh167:
	adrp	x8, l_.str.389@PAGE
Lloh168:
	add	x8, x8, l_.str.389@PAGEOFF
Lloh169:
	adrp	x9, l_.str.390@PAGE
Lloh170:
	add	x9, x9, l_.str.390@PAGEOFF
	cmp	x20, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp148:
	stp	x10, x8, [sp, #8]
	str	x19, [sp]
Lloh171:
	adrp	x0, l__unnamed_cfstring_.388@PAGE
Lloh172:
	add	x0, x0, l__unnamed_cfstring_.388@PAGEOFF
	bl	_rl_log
Ltmp149:
LBB6_117:
Lloh173:
	adrp	x19, l__unnamed_cfstring_.393@PAGE
Lloh174:
	add	x19, x19, l__unnamed_cfstring_.393@PAGEOFF
	cbz	x20, LBB6_100
; %bb.118:
	cbz	x21, LBB6_100
; %bb.119:
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh176:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp151:
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
Ltmp152:
; %bb.120:
	mov	x21, x0
	bl	_objc_retain
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.395@PAGE
Lloh178:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.395@PAGEOFF]
Ltmp154:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp155:
; %bb.121:
	mov	x22, x0
	str	x21, [sp, #200]                 ; 8-byte Folded Spill
	cbz	x0, LBB6_271
; %bb.122:
Ltmp157:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
Ltmp158:
; %bb.123:
	mov	x21, x0
	bl	_objc_retain
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh180:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
	adrp	x19, _gBounds.0@PAGE
	ldr	d0, [x19, _gBounds.0@PAGEOFF]
	adrp	x20, _gBounds.1@PAGE
	ldr	d1, [x20, _gBounds.1@PAGEOFF]
Lloh181:
	adrp	x8, _gBounds.2@PAGE
Lloh182:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh183:
	adrp	x8, _gBounds.3@PAGE
Lloh184:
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
	cbz	x0, LBB6_272
; %bb.125:
	ldr	d0, [x19, _gBounds.0@PAGEOFF]
	ldr	d1, [x20, _gBounds.1@PAGEOFF]
Lloh185:
	adrp	x8, _gBounds.2@PAGE
Lloh186:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh187:
	adrp	x8, _gBounds.3@PAGE
Lloh188:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Lloh189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.405@PAGE
Lloh190:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.405@PAGEOFF]
Ltmp162:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp163:
; %bb.126:
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp164:
	mov	x0, x25
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp165:
; %bb.127:
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh194:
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
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh196:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp168:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp169:
; %bb.129:
	mov	x19, x0
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh198:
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
Lloh199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh200:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
Ltmp172:
	mov	x0, x25
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp173:
; %bb.131:
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.407@PAGE
Lloh202:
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
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.409@PAGE
Lloh204:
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
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.411@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.411@PAGEOFF]
Ltmp186:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp187:
; %bb.139:
	mov	x20, x0
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.413@PAGE
Lloh208:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.413@PAGEOFF]
Ltmp188:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp189:
; %bb.140:
	mov	x0, x20
	bl	_objc_release
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.415@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.415@PAGEOFF]
Ltmp190:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp191:
; %bb.141:
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.417@PAGE
Lloh212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.417@PAGEOFF]
Ltmp192:
	mov	x0, x19
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp193:
; %bb.142:
Lloh213:
	adrp	x8, _UIEdgeInsetsZero@GOTPAGE
Lloh214:
	ldr	x8, [x8, _UIEdgeInsetsZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.419@PAGE
Lloh216:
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
Lloh217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.421@PAGE
Lloh218:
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
Lloh219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.423@PAGE
Lloh220:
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
Lloh221:
	adrp	x8, _gRoot@PAGE
Lloh222:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.286@PAGE
Lloh224:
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
Lloh225:
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
Lloh226:
	adrp	x8, _sc_probe_frame_rate_api.done@PAGE
	ldrb	w9, [x8, _sc_probe_frame_rate_api.done@PAGEOFF]
	tbnz	w9, #0, LBB6_243
; %bb.149:
	mov	x20, #0                         ; =0x0
	mov	w9, #1                          ; =0x1
Lloh227:
	adrp	x22, l___const.sc_probe_frame_rate_api.classes@PAGE
Lloh228:
	add	x22, x22, l___const.sc_probe_frame_rate_api.classes@PAGEOFF
	strb	w9, [x8, _sc_probe_frame_rate_api.done@PAGEOFF]
Lloh229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.430@PAGE
Lloh230:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.430@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh231:
	adrp	x23, l_.str.475@PAGE
Lloh232:
	add	x23, x23, l_.str.475@PAGEOFF
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh234:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
Lloh235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.520@PAGE
Lloh236:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.520@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh237:
	adrp	x24, _sc_probe_frame_rate_api.needles@PAGE
Lloh238:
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
Lloh239:
	adrp	x0, l_.str.476@PAGE
Lloh240:
	add	x0, x0, l_.str.476@PAGEOFF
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
Lloh241:
	adrp	x0, l_.str.477@PAGE
Lloh242:
	add	x0, x0, l_.str.477@PAGEOFF
	mov	w1, #3                          ; =0x3
	bl	_rl_c
Ltmp219:
; %bb.161:                              ;   in Loop: Header=BB6_150 Depth=1
Lloh243:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh244:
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
Lloh245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh246:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.480@PAGE
Lloh248:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.480@PAGEOFF]
Lloh249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh250:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
Lloh251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh252:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
	stp	x8, x9, [sp, #240]              ; 16-byte Folded Spill
Lloh253:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh254:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Lloh255:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh256:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
	str	x8, [sp, #224]                  ; 8-byte Folded Spill
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh258:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
	stp	x9, x8, [sp, #208]              ; 16-byte Folded Spill
Lloh259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.499@PAGE
Lloh260:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.499@PAGEOFF]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
Lloh261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh262:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
Lloh263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.501@PAGE
Lloh264:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.501@PAGEOFF]
Lloh265:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.509@PAGE
Lloh266:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.509@PAGEOFF]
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
Lloh267:
	adrp	x0, l_.str.478@PAGE
Lloh268:
	add	x0, x0, l_.str.478@PAGEOFF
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
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.482@PAGE
Lloh270:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.482@PAGEOFF]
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
Lloh271:
	adrp	x0, l_.str.350@PAGE
Lloh272:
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
Lloh273:
	adrp	x0, l_.str.350@PAGE
Lloh274:
	add	x0, x0, l_.str.350@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp254:
; %bb.187:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp255:
	str	x0, [sp]
Lloh275:
	adrp	x0, l_.str.483@PAGE
Lloh276:
	add	x0, x0, l_.str.483@PAGEOFF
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
Lloh277:
	adrp	x2, l__unnamed_cfstring_.486@PAGE
Lloh278:
	add	x2, x2, l__unnamed_cfstring_.486@PAGEOFF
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
Lloh279:
	adrp	x2, l__unnamed_cfstring_.489@PAGE
Lloh280:
	add	x2, x2, l__unnamed_cfstring_.489@PAGEOFF
	bl	_objc_msgSend
Ltmp270:
; %bb.196:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	w0, LBB6_228
; %bb.197:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp271:
	mov	x0, x26
	mov	x1, x28
Lloh281:
	adrp	x2, l__unnamed_cfstring_.494@PAGE
Lloh282:
	add	x2, x2, l__unnamed_cfstring_.494@PAGEOFF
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
Lloh283:
	adrp	x2, l__unnamed_cfstring_.497@PAGE
Lloh284:
	add	x2, x2, l__unnamed_cfstring_.497@PAGEOFF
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
Lloh285:
	adrp	x2, l__unnamed_cfstring_.504@PAGE
Lloh286:
	add	x2, x2, l__unnamed_cfstring_.504@PAGEOFF
	bl	_objc_msgSend
Ltmp286:
; %bb.204:                              ;   in Loop: Header=BB6_163 Depth=2
	tbnz	w0, #0, LBB6_207
; %bb.205:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp287:
	mov	x0, x26
	mov	x1, x28
Lloh287:
	adrp	x2, l__unnamed_cfstring_.494@PAGE
Lloh288:
	add	x2, x2, l__unnamed_cfstring_.494@PAGEOFF
	bl	_objc_msgSend
Ltmp288:
; %bb.206:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	w0, LBB6_228
LBB6_207:                               ;   in Loop: Header=BB6_163 Depth=2
Ltmp289:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
Lloh289:
	adrp	x2, l__unnamed_cfstring_.507@PAGE
Lloh290:
	add	x2, x2, l__unnamed_cfstring_.507@PAGEOFF
	bl	_objc_msgSend
Ltmp290:
; %bb.208:                              ;   in Loop: Header=BB6_163 Depth=2
	tbnz	w0, #0, LBB6_211
; %bb.209:                              ;   in Loop: Header=BB6_163 Depth=2
Ltmp291:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	mov	x1, x28
Lloh291:
	adrp	x2, l__unnamed_cfstring_.512@PAGE
Lloh292:
	add	x2, x2, l__unnamed_cfstring_.512@PAGEOFF
	bl	_objc_msgSend
Ltmp292:
; %bb.210:                              ;   in Loop: Header=BB6_163 Depth=2
	cbz	w0, LBB6_228
LBB6_211:                               ;   in Loop: Header=BB6_163 Depth=2
Lloh293:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh294:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
	cbnz	x0, LBB6_215
; %bb.212:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh295:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh296:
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
Lloh297:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh298:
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
Lloh299:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh300:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
Ltmp299:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp300:
; %bb.218:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh301:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh302:
	add	x8, x8, _gHighRefreshSetCandidate@PAGEOFF
	cmp	x0, #7
	b.ls	LBB6_227
	b	LBB6_228
LBB6_219:                               ;   in Loop: Header=BB6_163 Depth=2
Lloh303:
	adrp	x8, _gFrameRateSetCandidate@PAGE
Lloh304:
	ldr	x0, [x8, _gFrameRateSetCandidate@PAGEOFF]
	cbnz	x0, LBB6_223
; %bb.220:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh305:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh306:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Ltmp277:
Lloh307:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh308:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	stp	x8, xzr, [sp]
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
Lloh309:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh310:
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
Lloh311:
	adrp	x8, _gFrameRateSetCandidate@PAGE
Lloh312:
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
Lloh313:
	adrp	x8, _gFrameRateSetCandidate@PAGE
Lloh314:
	ldr	x0, [x8, _gFrameRateSetCandidate@PAGEOFF]
Ltmp283:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp284:
; %bb.226:                              ;   in Loop: Header=BB6_163 Depth=2
Lloh315:
	adrp	x8, _gFrameRateSetCandidate@PAGE
Lloh316:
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
Lloh317:
	adrp	x2, l__unnamed_cfstring_.518@PAGE
Lloh318:
	add	x2, x2, l__unnamed_cfstring_.518@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp317:
; %bb.236:                              ;   in Loop: Header=BB6_150 Depth=1
Ltmp318:
	mov	x19, x0
	stp	x20, x0, [sp]
Lloh319:
	adrp	x0, l__unnamed_cfstring_.515@PAGE
Lloh320:
	add	x0, x0, l__unnamed_cfstring_.515@PAGEOFF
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
Lloh321:
	adrp	x22, l___const.sc_probe_frame_rate_api.classes@PAGE
Lloh322:
	add	x22, x22, l___const.sc_probe_frame_rate_api.classes@PAGEOFF
Lloh323:
	adrp	x23, l_.str.475@PAGE
Lloh324:
	add	x23, x23, l_.str.475@PAGEOFF
LBB6_240:                               ;   in Loop: Header=BB6_150 Depth=1
	cbz	x27, LBB6_242
; %bb.241:                              ;   in Loop: Header=BB6_150 Depth=1
Ltmp324:
	str	x27, [sp]
Lloh325:
	adrp	x0, l_.str.521@PAGE
Lloh326:
	add	x0, x0, l_.str.521@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp325:
LBB6_242:                               ;   in Loop: Header=BB6_150 Depth=1
	add	x20, x20, #1
	cmp	x20, #8
	b.ne	LBB6_150
LBB6_243:
Lloh327:
	adrp	x8, _gWin@PAGE
Lloh328:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp327:
	bl	_sc_apply_frame_rate_range
Ltmp328:
; %bb.244:
Lloh329:
	adrp	x8, _gRoot@PAGE
Lloh330:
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
Lloh331:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh332:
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
Lloh333:
	adrp	x8, _gWin@PAGE
Lloh334:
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
	ldr	x19, [sp, #232]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh335:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh336:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
Lloh337:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh338:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
Ltmp360:
	mov	x1, x20
	bl	_objc_msgSend
Ltmp361:
; %bb.256:
	str	x20, [sp, #256]                 ; 8-byte Folded Spill
	cbz	x0, LBB6_306
; %bb.257:
Ltmp362:
	mov	x0, x19
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp363:
; %bb.258:
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
	cbz	x0, LBB6_304
; %bb.259:
Lloh339:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh340:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp364:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp365:
; %bb.260:
	cbz	x0, LBB6_304
; %bb.261:
Ltmp367:
Lloh341:
	adrp	x1, l_.str.522@PAGE
Lloh342:
	add	x1, x1, l_.str.522@PAGEOFF
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp368:
; %bb.262:
	mov	x20, x0
	cbz	x0, LBB6_273
; %bb.263:
Ltmp370:
Lloh343:
	adrp	x1, l_.str.523@PAGE
Lloh344:
	add	x1, x1, l_.str.523@PAGEOFF
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_rl_m
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp371:
	b	LBB6_274
LBB6_264:
Ltmp126:
Lloh345:
	adrp	x0, l__unnamed_cfstring_.11@PAGE
Lloh346:
	add	x0, x0, l__unnamed_cfstring_.11@PAGEOFF
	bl	_sc_error
Ltmp127:
LBB6_265:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB6_266:
	ldr	x10, [sp, #296]                 ; 8-byte Folded Reload
	cbz	x10, LBB6_268
; %bb.267:
Lloh347:
	adrp	x8, _gLastError@PAGE
Lloh348:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh349:
	adrp	x9, l__unnamed_cfstring_.11@PAGE
Lloh350:
	add	x9, x9, l__unnamed_cfstring_.11@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x20, x10
	mov	x0, x19
	bl	_objc_retainAutorelease
	mov	w0, #0                          ; =0x0
	str	x19, [x20]
	b	LBB6_269
LBB6_268:
	mov	w0, #0                          ; =0x0
LBB6_269:
	ldur	x8, [x29, #-128]
Lloh351:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh352:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh353:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB6_424
; %bb.270:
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
LBB6_271:
	str	wzr, [sp, #196]                 ; 4-byte Folded Spill
Lloh354:
	adrp	x19, l__unnamed_cfstring_.398@PAGE
Lloh355:
	add	x19, x19, l__unnamed_cfstring_.398@PAGEOFF
	b	LBB6_421
LBB6_272:
Lloh356:
	adrp	x19, l__unnamed_cfstring_.403@PAGE
Lloh357:
	add	x19, x19, l__unnamed_cfstring_.403@PAGEOFF
	b	LBB6_418
LBB6_273:
	str	xzr, [sp, #280]                 ; 8-byte Folded Spill
LBB6_274:
	mov	x21, #0                         ; =0x0
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh359:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
	mov	w23, #1                         ; =0x1
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh361:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
	str	x8, [sp, #312]                  ; 8-byte Folded Spill
Lloh362:
	adrp	x24, l_.str.342@PAGE
Lloh363:
	add	x24, x24, l_.str.342@PAGEOFF
	mov	w8, #1                          ; =0x1
LBB6_275:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_280 Depth 2
                                        ;       Child Loop BB6_281 Depth 3
	mov	x9, x8
	cbz	x20, LBB6_303
; %bb.276:                              ;   in Loop: Header=BB6_275 Depth=1
	str	w9, [sp, #288]                  ; 4-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
Lloh364:
	adrp	x8, _gHighRefreshSetCandidate@PAGE
Lloh365:
	ldr	x0, [x8, _gHighRefreshSetCandidate@PAGEOFF]
Ltmp373:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp374:
; %bb.277:                              ;   in Loop: Header=BB6_275 Depth=1
Ltmp375:
	mov	x28, x0
	add	x2, sp, #384
	sub	x3, x29, #256
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp376:
; %bb.278:                              ;   in Loop: Header=BB6_275 Depth=1
	mov	x25, x0
	cbz	x0, LBB6_301
; %bb.279:                              ;   in Loop: Header=BB6_275 Depth=1
	ldr	x8, [sp, #400]
	ldr	x26, [x8]
LBB6_280:                               ;   Parent Loop BB6_275 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB6_281 Depth 3
	mov	x27, #0                         ; =0x0
Lloh366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh367:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
LBB6_281:                               ;   Parent Loop BB6_275 Depth=1
                                        ;     Parent Loop BB6_280 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB6_283
; %bb.282:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp378:
	mov	x0, x28
	bl	_objc_enumerationMutation
Ltmp379:
LBB6_283:                               ;   in Loop: Header=BB6_281 Depth=3
	ldr	x8, [sp, #392]
	add	x8, x8, x27, lsl #3
	ldr	x22, [x8]
Ltmp380:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp381:
; %bb.284:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp382:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp383:
; %bb.285:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp384:
	bl	_rl_sel
Ltmp385:
; %bb.286:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp386:
	str	x0, [sp]
	mov	x0, x20
	mov	x1, x24
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp387:
; %bb.287:                              ;   in Loop: Header=BB6_281 Depth=3
	tbz	w0, #0, LBB6_298
; %bb.288:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp388:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp389:
; %bb.289:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp390:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
	mov	x1, x0
Ltmp391:
; %bb.290:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp392:
	str	x23, [sp]
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp393:
; %bb.291:                              ;   in Loop: Header=BB6_281 Depth=3
Lloh368:
	adrp	x8, _gDeviceMaxFps@PAGE
Lloh369:
	ldr	w8, [x8, _gDeviceMaxFps@PAGEOFF]
	cmp	w8, #60
	mov	w9, #60                         ; =0x3c
	csel	w9, w8, w9, lt
	scvtf	s0, w9
	adrp	x9, _gPrefFpsMin@PAGE
	str	s0, [x9, _gPrefFpsMin@PAGEOFF]
	scvtf	s0, w8
Lloh370:
	adrp	x8, _gPrefFpsMax@PAGE
	str	s0, [x8, _gPrefFpsMax@PAGEOFF]
Lloh371:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	s0, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh372:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	w23, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh373:
	adrp	x8, _gPrefFpsSelector@PAGE
	ldrb	w8, [x8, _gPrefFpsSelector@PAGEOFF]
	cbnz	w8, LBB6_295
; %bb.292:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp395:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp396:
; %bb.293:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp397:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
	mov	x1, x0
Ltmp398:
; %bb.294:                              ;   in Loop: Header=BB6_281 Depth=3
Lloh374:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh375:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
LBB6_295:                               ;   in Loop: Header=BB6_281 Depth=3
Ltmp399:
	mov	x0, x22
	bl	_objc_retainAutorelease
Ltmp400:
; %bb.296:                              ;   in Loop: Header=BB6_281 Depth=3
Ltmp401:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp402:
; %bb.297:                              ;   in Loop: Header=BB6_281 Depth=3
Lloh376:
	adrp	x8, l___const.sc_apply_frame_rate_preferences.labels@PAGE
Lloh377:
	add	x8, x8, l___const.sc_apply_frame_rate_preferences.labels@PAGEOFF
	ldr	x8, [x8, x21, lsl #3]
Ltmp403:
	stp	x0, x8, [sp]
Lloh378:
	adrp	x0, l__unnamed_cfstring_.526@PAGE
Lloh379:
	add	x0, x0, l__unnamed_cfstring_.526@PAGEOFF
	bl	_rl_log
Ltmp404:
LBB6_298:                               ;   in Loop: Header=BB6_281 Depth=3
	add	x27, x27, #1
	cmp	x25, x27
	b.ne	LBB6_281
; %bb.299:                              ;   in Loop: Header=BB6_280 Depth=2
Ltmp406:
	add	x2, sp, #384
	sub	x3, x29, #256
	mov	x0, x28
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp407:
; %bb.300:                              ;   in Loop: Header=BB6_280 Depth=2
	mov	x25, x0
	cbnz	x0, LBB6_280
LBB6_301:                               ;   in Loop: Header=BB6_275 Depth=1
Ltmp409:
	mov	x0, x28
	bl	_objc_release
Ltmp410:
; %bb.302:                              ;   in Loop: Header=BB6_275 Depth=1
	ldr	w9, [sp, #288]                  ; 4-byte Folded Reload
LBB6_303:                               ;   in Loop: Header=BB6_275 Depth=1
	mov	w8, #0                          ; =0x0
	ldr	x20, [sp, #280]                 ; 8-byte Folded Reload
	mov	w21, #1                         ; =0x1
	tbnz	w9, #0, LBB6_275
LBB6_304:
Ltmp411:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp412:
; %bb.305:
	ldr	x19, [sp, #232]                 ; 8-byte Folded Reload
LBB6_306:
Ltmp413:
	mov	x0, x19
	bl	_objc_release
Ltmp414:
; %bb.307:
Lloh380:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh381:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Lloh382:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.430@PAGE
Lloh383:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.430@PAGEOFF]
Ltmp415:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp416:
; %bb.308:
	mov	x27, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #352]
	stp	q0, q0, [sp, #320]
Lloh384:
	adrp	x8, _gWin@PAGE
Lloh385:
	ldr	x21, [x8, _gWin@PAGEOFF]
	mov	x23, x21
	cbnz	x21, LBB6_311
; %bb.309:
Lloh386:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGE
Lloh387:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGEOFF]
Lloh388:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh389:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp418:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp419:
; %bb.310:
	mov	x23, x0
LBB6_311:
	str	x23, [sp, #456]
Lloh390:
	adrp	x8, _gRoot@PAGE
Lloh391:
	ldr	x24, [x8, _gRoot@PAGEOFF]
	mov	x22, x24
	cbnz	x24, LBB6_314
; %bb.312:
Lloh392:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGE
Lloh393:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGEOFF]
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh395:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp420:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp421:
; %bb.313:
	mov	x22, x0
LBB6_314:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	stp	x22, x8, [sp, #464]
Lloh396:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.434@PAGE
Lloh397:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.434@PAGEOFF]
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
Lloh399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.436@PAGEOFF]
Ltmp422:
	add	x2, sp, #456
	mov	w3, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp423:
; %bb.315:
	mov	x19, x0
	cbnz	x24, LBB6_317
; %bb.316:
Ltmp424:
	mov	x0, x22
	bl	_objc_release
Ltmp425:
LBB6_317:
	cbnz	x21, LBB6_319
; %bb.318:
Ltmp426:
	mov	x0, x23
	bl	_objc_release
Ltmp427:
LBB6_319:
Lloh400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh401:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp428:
	add	x2, sp, #320
	add	x3, sp, #480
	mov	x0, x19
	mov	x1, x24
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp429:
; %bb.320:
	mov	x22, x0
	cbz	x0, LBB6_329
; %bb.321:
	ldr	x8, [sp, #336]
	ldr	x21, [x8]
LBB6_322:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_323 Depth 2
	mov	x25, #0                         ; =0x0
Lloh402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh403:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
LBB6_323:                               ;   Parent Loop BB6_322 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB6_325
; %bb.324:                              ;   in Loop: Header=BB6_323 Depth=2
Ltmp431:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp432:
LBB6_325:                               ;   in Loop: Header=BB6_323 Depth=2
	ldr	x8, [sp, #328]
	add	x8, x8, x25, lsl #3
	ldr	x2, [x8]
Ltmp433:
	mov	x0, x27
	mov	x1, x23
	bl	_objc_msgSend
Ltmp434:
; %bb.326:                              ;   in Loop: Header=BB6_323 Depth=2
	add	x25, x25, #1
	cmp	x22, x25
	b.ne	LBB6_323
; %bb.327:                              ;   in Loop: Header=BB6_322 Depth=1
Ltmp436:
	add	x2, sp, #320
	add	x3, sp, #480
	mov	x0, x19
	mov	x1, x24
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp437:
; %bb.328:                              ;   in Loop: Header=BB6_322 Depth=1
	mov	x22, x0
	cbnz	x0, LBB6_322
LBB6_329:
Ltmp439:
	mov	x0, x19
	bl	_objc_release
Ltmp440:
; %bb.330:
Ltmp441:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp442:
; %bb.331:
	mov	x23, x0
	mov	x22, x0
	cbnz	x0, LBB6_334
; %bb.332:
Lloh404:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGE
Lloh405:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGEOFF]
Lloh406:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh407:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp443:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp444:
; %bb.333:
	mov	x22, x0
LBB6_334:
Lloh408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh409:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
Ltmp445:
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp446:
; %bb.335:
	cbnz	x23, LBB6_337
; %bb.336:
Ltmp457:
	mov	x0, x22
	bl	_objc_release
Ltmp458:
LBB6_337:
Ltmp459:
	mov	x0, x23
	bl	_objc_release
Ltmp460:
LBB6_338:
Ltmp461:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp462:
; %bb.339:
	mov	x23, x0
	mov	x22, x0
	cbnz	x0, LBB6_342
; %bb.340:
Lloh410:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGE
Lloh411:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGEOFF]
Lloh412:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh413:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp463:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp464:
; %bb.341:
	mov	x22, x0
LBB6_342:
Ltmp465:
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp466:
; %bb.343:
	cbnz	x23, LBB6_345
; %bb.344:
Ltmp477:
	mov	x0, x22
	bl	_objc_release
Ltmp478:
LBB6_345:
Ltmp479:
	mov	x0, x23
	bl	_objc_release
Ltmp480:
LBB6_346:
	ldr	x21, [sp, #256]                 ; 8-byte Folded Reload
	mov	x0, x27
	bl	_objc_retain
Lloh414:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh415:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Ltmp481:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp482:
; %bb.347:
Ltmp483:
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
Ltmp484:
; %bb.348:
Ltmp485:
	mov	x19, x0
Lloh416:
	adrp	x0, l__unnamed_nsarray_.453@PAGE
Lloh417:
	add	x0, x0, l__unnamed_nsarray_.453@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp486:
; %bb.349:
	cmp	x19, x0
	csel	x8, x19, x0, lo
	str	x8, [sp, #288]                  ; 8-byte Folded Spill
	cbz	x8, LBB6_379
; %bb.350:
	mov	x19, #0                         ; =0x0
Lloh418:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.528@PAGE
Lloh419:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.528@PAGEOFF]
Lloh420:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh421:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Lloh422:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh423:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
	stp	x8, x9, [sp, #264]              ; 16-byte Folded Spill
Lloh424:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh425:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	str	x8, [sp, #280]                  ; 8-byte Folded Spill
Lloh426:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh427:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
LBB6_351:                               ; =>This Inner Loop Header: Depth=1
Ltmp487:
	mov	x0, x27
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp488:
; %bb.352:                              ;   in Loop: Header=BB6_351 Depth=1
	mov	x25, x0
	cbz	x0, LBB6_366
; %bb.353:                              ;   in Loop: Header=BB6_351 Depth=1
Lloh428:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGE
Lloh429:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGEOFF]
Ltmp489:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp490:
; %bb.354:                              ;   in Loop: Header=BB6_351 Depth=1
	mov	x22, x0
	cmp	x25, x0
	b.eq	LBB6_365
; %bb.355:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp491:
	mov	x0, x25
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp492:
; %bb.356:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp493:
	mov	x28, x0
	mov	x0, x22
	bl	_objc_release
Ltmp494:
; %bb.357:                              ;   in Loop: Header=BB6_351 Depth=1
	cbz	x28, LBB6_367
; %bb.358:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp495:
	mov	x0, x28
	ldr	x1, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp496:
; %bb.359:                              ;   in Loop: Header=BB6_351 Depth=1
	mov	x22, x0
	cbz	x0, LBB6_367
; %bb.360:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp497:
	mov	w21, #0                         ; =0x0
Lloh430:
	adrp	x0, l_.str.529@PAGE
Lloh431:
	add	x0, x0, l_.str.529@PAGEOFF
	bl	_rl_sel
Ltmp498:
; %bb.361:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp499:
	mov	w21, #0                         ; =0x0
	str	x0, [sp]
	mov	x0, x22
Lloh432:
	adrp	x1, l_.str.342@PAGE
Lloh433:
	add	x1, x1, l_.str.342@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp500:
; %bb.362:                              ;   in Loop: Header=BB6_351 Depth=1
	mov	x21, x0
Ltmp501:
Lloh434:
	adrp	x0, l_.str.530@PAGE
Lloh435:
	add	x0, x0, l_.str.530@PAGEOFF
	bl	_rl_sel
Ltmp502:
; %bb.363:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp503:
	str	x0, [sp]
	mov	x0, x22
Lloh436:
	adrp	x1, l_.str.342@PAGE
Lloh437:
	add	x1, x1, l_.str.342@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp504:
; %bb.364:                              ;   in Loop: Header=BB6_351 Depth=1
	and	w26, w0, #0x1
	b	LBB6_369
LBB6_365:                               ;   in Loop: Header=BB6_351 Depth=1
Ltmp506:
	mov	x0, x22
	bl	_objc_release
Ltmp507:
LBB6_366:                               ;   in Loop: Header=BB6_351 Depth=1
	mov	x28, #0                         ; =0x0
LBB6_367:                               ;   in Loop: Header=BB6_351 Depth=1
	mov	w21, #0                         ; =0x0
LBB6_368:                               ;   in Loop: Header=BB6_351 Depth=1
	mov	w26, #0                         ; =0x0
LBB6_369:                               ;   in Loop: Header=BB6_351 Depth=1
Lloh438:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh439:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp508:
Lloh440:
	adrp	x0, l__unnamed_nsarray_.453@PAGE
Lloh441:
	add	x0, x0, l__unnamed_nsarray_.453@PAGEOFF
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp509:
; %bb.370:                              ;   in Loop: Header=BB6_351 Depth=1
	mov	x22, x0
	and	w8, w21, #0x1
Ltmp510:
	stp	x8, x26, [sp, #8]
	str	x0, [sp]
	mov	x0, x24
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh442:
	adrp	x2, l__unnamed_cfstring_.533@PAGE
Lloh443:
	add	x2, x2, l__unnamed_cfstring_.533@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp511:
; %bb.371:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp512:
	mov	x24, x0
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
Ltmp513:
; %bb.372:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp515:
	mov	x0, x24
	bl	_objc_release
Ltmp516:
; %bb.373:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp517:
	mov	x0, x22
	bl	_objc_release
Ltmp518:
; %bb.374:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp519:
	mov	x0, x28
	bl	_objc_release
Ltmp520:
; %bb.375:                              ;   in Loop: Header=BB6_351 Depth=1
Ltmp521:
	mov	x0, x25
	bl	_objc_release
Ltmp522:
; %bb.376:                              ;   in Loop: Header=BB6_351 Depth=1
	add	x19, x19, #1
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	cmp	x8, x19
	b.ne	LBB6_351
	b	LBB6_379
LBB6_377:                               ;   in Loop: Header=BB6_351 Depth=1
Ltmp505:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.378:                              ;   in Loop: Header=BB6_351 Depth=1
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_368
LBB6_379:
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.520@PAGE
Lloh445:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.520@PAGEOFF]
Ltmp523:
Lloh446:
	adrp	x2, l__unnamed_cfstring_.518@PAGE
Lloh447:
	add	x2, x2, l__unnamed_cfstring_.518@PAGEOFF
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp524:
; %bb.380:
Ltmp526:
	mov	x19, x0
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp527:
; %bb.381:
Ltmp528:
	mov	x0, x27
	bl	_objc_release
Ltmp529:
; %bb.382:
Ltmp530:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp531:
; %bb.383:
	mov	x20, x0
	cbz	x0, LBB6_385
; %bb.384:
Lloh448:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh449:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp532:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp533:
	b	LBB6_386
LBB6_385:
	mov	x0, #0                          ; =0x0
LBB6_386:
	adrp	x26, _gWebViewRemote@PAGE
	str	x0, [x26, _gWebViewRemote@PAGEOFF]
Ltmp534:
	bl	_CACurrentMediaTime
Ltmp535:
; %bb.387:
Lloh450:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh451:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh452:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
Ltmp537:
	bl	_objc_release
Ltmp538:
; %bb.388:
Lloh453:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh454:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh455:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh456:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh457:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh458:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh459:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh460:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh461:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
Ltmp539:
	bl	_objc_release
Ltmp540:
; %bb.389:
Lloh462:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh463:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh464:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh465:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh466:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	adrp	x21, _gCustomHTML@PAGE
	ldr	x0, [x21, _gCustomHTML@PAGEOFF]
Lloh467:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh468:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp541:
	mov	x1, x25
	bl	_objc_msgSend
Ltmp542:
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
; %bb.390:
	cbz	x0, LBB6_392
; %bb.391:
	ldr	x23, [x21, _gCustomHTML@PAGEOFF]
	mov	x0, x23
	bl	_objc_retain
	b	LBB6_395
LBB6_392:
Ltmp543:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp544:
; %bb.393:
	mov	x23, x0
	bl	_objc_retain
Ltmp545:
	mov	x0, x23
	bl	_objc_release
Ltmp546:
; %bb.394:
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
LBB6_395:
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp547:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp548:
; %bb.396:
Lloh471:
	adrp	x8, _gWin@PAGE
Lloh472:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB6_411
; %bb.397:
Lloh473:
	adrp	x8, _gRoot@PAGE
Lloh474:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB6_411
; %bb.398:
Ltmp549:
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp550:
LBB6_399:
Lloh475:
	adrp	x8, _gRoot@PAGE
Lloh476:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp552:
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp553:
LBB6_400:
Lloh477:
	adrp	x8, _gWebView@PAGE
Lloh478:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB6_410
; %bb.401:
Ltmp555:
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp556:
LBB6_402:
Lloh479:
	adrp	x8, _gWebView@PAGE
Lloh480:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Ltmp558:
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp559:
; %bb.403:
	mov	x22, x0
	cbz	x0, LBB6_409
; %bb.404:
Lloh481:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.409@PAGE
Lloh482:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.409@PAGEOFF]
Ltmp560:
	mov	x0, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp561:
; %bb.405:
Ltmp562:
	mov	x0, x22
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp563:
; %bb.406:
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.411@PAGE
Lloh484:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.411@PAGEOFF]
Ltmp564:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp565:
; %bb.407:
	mov	x24, x0
Lloh485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.413@PAGE
Lloh486:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.413@PAGEOFF]
Ltmp566:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp567:
; %bb.408:
Ltmp569:
	mov	x0, x24
	bl	_objc_release
Ltmp570:
LBB6_409:
Ltmp571:
	mov	x0, x22
	bl	_objc_release
Ltmp572:
LBB6_410:
Lloh487:
	adrp	x8, _gRoot@PAGE
Lloh488:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp573:
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp574:
LBB6_411:
	ldr	x22, [x26, _gWebViewRemote@PAGEOFF]
Lloh489:
	adrp	x8, _gBounds.2@PAGE
Lloh490:
	ldr	d8, [x8, _gBounds.2@PAGEOFF]
Lloh491:
	adrp	x8, _gBounds.3@PAGE
Lloh492:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x21, _gCustomHTML@PAGEOFF]
Ltmp575:
	mov	x1, x25
	bl	_objc_msgSend
Ltmp576:
; %bb.412:
Lloh493:
	adrp	x8, _gPrefFpsSelector@PAGE
Lloh494:
	add	x8, x8, _gPrefFpsSelector@PAGEOFF
Lloh495:
	adrp	x9, l_.str.457@PAGE
Lloh496:
	add	x9, x9, l_.str.457@PAGEOFF
Lloh497:
	adrp	x10, l_.str.458@PAGE
Lloh498:
	add	x10, x10, l_.str.458@PAGEOFF
	cmp	x0, #0
	csel	x9, x10, x9, eq
Lloh499:
	adrp	x10, _gPrefFpsMin@PAGE
Lloh500:
	ldr	s0, [x10, _gPrefFpsMin@PAGEOFF]
	fcvt	d0, s0
Lloh501:
	adrp	x10, _gPrefFpsMax@PAGE
Lloh502:
	ldr	s1, [x10, _gPrefFpsMax@PAGEOFF]
	fcvt	d1, s1
Lloh503:
	adrp	x10, _gPrefFpsPreferred@PAGE
Lloh504:
	ldr	s2, [x10, _gPrefFpsPreferred@PAGEOFF]
	fcvt	d2, s2
Lloh505:
	adrp	x10, _gPrefFpsApplied@PAGE
	ldrb	w10, [x10, _gPrefFpsApplied@PAGEOFF]
	ldrb	w11, [x8]
Lloh506:
	adrp	x12, l_.str.459@PAGE
Lloh507:
	add	x12, x12, l_.str.459@PAGEOFF
	cmp	w11, #0
	csel	x8, x12, x8, eq
Lloh508:
	adrp	x11, _gDeviceMaxFps@PAGE
Lloh509:
	ldr	w11, [x11, _gDeviceMaxFps@PAGEOFF]
Ltmp577:
	stp	x8, x19, [sp, #72]
	str	x10, [sp, #64]
	stp	d1, d2, [sp, #48]
	str	d0, [sp, #40]
	stp	x9, x11, [sp, #24]
	stp	d8, d9, [sp, #8]
Lloh510:
	adrp	x0, l__unnamed_cfstring_.456@PAGE
Lloh511:
	add	x0, x0, l__unnamed_cfstring_.456@PAGEOFF
	str	x22, [sp]
	bl	_rl_log
Ltmp578:
; %bb.413:
Ltmp589:
	mov	x0, x23
	bl	_objc_release
Ltmp590:
; %bb.414:
Ltmp591:
	mov	x0, x20
	bl	_objc_release
Ltmp592:
; %bb.415:
Ltmp593:
	mov	x0, x19
	bl	_objc_release
Ltmp594:
; %bb.416:
Ltmp595:
	mov	x0, x27
	bl	_objc_release
Ltmp596:
; %bb.417:
	mov	x19, #0                         ; =0x0
	ldr	x25, [sp, #232]                 ; 8-byte Folded Reload
LBB6_418:
Ltmp597:
	mov	x0, x25
	bl	_objc_release
Ltmp598:
; %bb.419:
Ltmp599:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp600:
; %bb.420:
	ldr	x22, [sp, #128]                 ; 8-byte Folded Reload
LBB6_421:
Ltmp601:
	mov	x0, x22
	bl	_objc_release
Ltmp602:
; %bb.422:
Ltmp603:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp604:
; %bb.423:
	ldr	w8, [sp, #196]                  ; 4-byte Folded Reload
	tbnz	w8, #0, LBB6_97
	b	LBB6_101
LBB6_424:
	bl	___stack_chk_fail
LBB6_425:
Ltmp18:
	mov	x19, x1
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB6_485
LBB6_426:
Ltmp372:
	b	LBB6_496
LBB6_427:
Ltmp369:
	b	LBB6_496
LBB6_428:
Ltmp557:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.429:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
	b	LBB6_402
LBB6_430:
Ltmp554:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.431:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
	b	LBB6_400
LBB6_432:
Ltmp551:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.433:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x24, [sp, #104]                 ; 8-byte Folded Reload
	b	LBB6_399
LBB6_434:
Ltmp417:
	b	LBB6_493
LBB6_435:
Ltmp568:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.436:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_410
LBB6_437:
Ltmp159:
	b	LBB6_493
LBB6_438:
Ltmp355:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.439:
Ltmp356:
	mov	x0, x22
	bl	_script_canvas_show.cold.3
Ltmp357:
	b	LBB6_255
LBB6_440:
Ltmp346:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.441:
Ltmp347:
	mov	x0, x22
	bl	_script_canvas_show.cold.2
Ltmp348:
	b	LBB6_252
LBB6_442:
Ltmp337:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.443:
Ltmp338:
	mov	x0, x22
	bl	_script_canvas_show.cold.1
Ltmp339:
	b	LBB6_249
LBB6_444:
Ltmp467:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.445:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh512:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGE
Lloh513:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGEOFF]
Lloh514:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh515:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp468:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp469:
; %bb.446:
Ltmp470:
	mov	x22, x0
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp471:
; %bb.447:
Ltmp473:
	mov	x0, x22
	bl	_objc_release
Ltmp474:
; %bb.448:
Ltmp475:
	mov	x0, x23
	bl	_objc_release
Ltmp476:
; %bb.449:
	bl	_objc_end_catch
	b	LBB6_346
LBB6_450:
Ltmp472:
	b	LBB6_470
LBB6_451:
Ltmp447:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.452:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh516:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGE
Lloh517:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.431@PAGEOFF]
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp448:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp449:
; %bb.453:
	mov	x22, x0
Lloh520:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh521:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
Ltmp450:
	mov	x0, x27
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp451:
; %bb.454:
Ltmp453:
	mov	x0, x22
	bl	_objc_release
Ltmp454:
; %bb.455:
Ltmp455:
	mov	x0, x23
	bl	_objc_release
Ltmp456:
; %bb.456:
	bl	_objc_end_catch
	b	LBB6_338
LBB6_457:
Ltmp452:
	b	LBB6_470
LBB6_458:
Ltmp156:
	b	LBB6_493
LBB6_459:
Ltmp153:
	b	LBB6_493
LBB6_460:
Ltmp536:
	b	LBB6_493
LBB6_461:
Ltmp430:
	b	LBB6_493
LBB6_462:
Ltmp525:
	b	LBB6_493
LBB6_463:
Ltmp579:
	b	LBB6_493
LBB6_464:
Ltmp139:
	b	LBB6_493
LBB6_465:
Ltmp136:
	b	LBB6_493
LBB6_466:
Ltmp200:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.467:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp201:
	str	x19, [sp]
Lloh522:
	adrp	x0, l__unnamed_cfstring_.426@PAGE
Lloh523:
	add	x0, x0, l__unnamed_cfstring_.426@PAGEOFF
	bl	_rl_log
Ltmp202:
; %bb.468:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	ldr	x25, [sp, #232]                 ; 8-byte Folded Reload
	b	LBB6_146
LBB6_469:
Ltmp203:
LBB6_470:
	mov	x24, x1
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB6_498
LBB6_471:
Ltmp377:
	b	LBB6_496
LBB6_472:
Ltmp609:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB6_507
; %bb.473:
Ltmp610:
	mov	x0, x22
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_script_canvas_show.cold.4
Ltmp611:
	b	LBB6_105
LBB6_474:
Ltmp86:
	b	LBB6_484
LBB6_475:
Ltmp150:
	b	LBB6_493
LBB6_476:
Ltmp366:
	b	LBB6_493
LBB6_477:
Ltmp438:
	b	LBB6_493
LBB6_478:
Ltmp31:
	b	LBB6_484
LBB6_479:
Ltmp326:
	b	LBB6_493
LBB6_480:
Ltmp408:
	b	LBB6_496
LBB6_481:
Ltmp514:
	b	LBB6_493
LBB6_482:
Ltmp128:
	b	LBB6_484
LBB6_483:
Ltmp125:
LBB6_484:
	mov	x19, x1
	mov	x22, x0
LBB6_485:
	cmp	w19, #1
	b.ne	LBB6_507
; %bb.486:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh524:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh525:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh526:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh527:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp129:
	str	x19, [sp]
Lloh528:
	adrp	x2, l__unnamed_cfstring_.289@PAGE
Lloh529:
	add	x2, x2, l__unnamed_cfstring_.289@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp130:
; %bb.487:
Ltmp131:
	mov	x20, x0
	bl	_sc_error
Ltmp132:
; %bb.488:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB6_266
LBB6_489:
Ltmp133:
	b	LBB6_505
LBB6_490:
Ltmp303:
	b	LBB6_493
LBB6_491:
Ltmp435:
	b	LBB6_493
LBB6_492:
Ltmp238:
LBB6_493:
	mov	x24, x1
	mov	x22, x0
	b	LBB6_498
LBB6_494:
Ltmp405:
	b	LBB6_496
LBB6_495:
Ltmp394:
LBB6_496:
	mov	x24, x1
	mov	x22, x0
	cmp	w24, #1
	b.ne	LBB6_498
; %bb.497:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_304
LBB6_498:
	cmp	w24, #1
	b.ne	LBB6_507
; %bb.499:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh530:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh531:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp580:
	str	x20, [sp]
Lloh534:
	adrp	x2, l__unnamed_cfstring_.462@PAGE
Lloh535:
	add	x2, x2, l__unnamed_cfstring_.462@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp581:
; %bb.500:
Ltmp583:
	mov	x19, x0
	bl	_objc_autorelease
Ltmp584:
; %bb.501:
	adrp	x8, _gWebView@PAGE
	ldr	x0, [x8, _gWebView@PAGEOFF]
	str	xzr, [x8, _gWebView@PAGEOFF]
Ltmp585:
	bl	_objc_release
Ltmp586:
; %bb.502:
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
Ltmp587:
	mov	x0, x20
	bl	_objc_release
Ltmp588:
; %bb.503:
	bl	_objc_end_catch
	b	LBB6_100
LBB6_504:
Ltmp582:
LBB6_505:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB6_507
LBB6_506:
Ltmp614:
	mov	x22, x0
LBB6_507:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh11, Lloh12
	.loh AdrpLdrGot	Lloh9, Lloh10
	.loh AdrpLdrGotLdr	Lloh6, Lloh7, Lloh8
	.loh AdrpAdd	Lloh13, Lloh14
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpAdrp	Lloh15, Lloh17
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpAdrp	Lloh19, Lloh20
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdrp	Lloh29, Lloh31
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpAdd	Lloh37, Lloh38
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpAdrp	Lloh41, Lloh43
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpAdrp	Lloh49, Lloh51
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdrGotLdr	Lloh57, Lloh58, Lloh59
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpAdd	Lloh70, Lloh71
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpAdd	Lloh74, Lloh75
	.loh AdrpAdd	Lloh76, Lloh77
	.loh AdrpAdd	Lloh78, Lloh79
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpAdrp	Lloh100, Lloh101
	.loh AdrpAdrp	Lloh99, Lloh100
	.loh AdrpAdrp	Lloh98, Lloh99
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpAdd	Lloh104, Lloh105
	.loh AdrpAdd	Lloh106, Lloh107
	.loh AdrpAdd	Lloh108, Lloh109
	.loh AdrpAdd	Lloh110, Lloh111
	.loh AdrpAdd	Lloh112, Lloh113
	.loh AdrpAdd	Lloh114, Lloh115
	.loh AdrpAdd	Lloh116, Lloh117
	.loh AdrpAdd	Lloh118, Lloh119
	.loh AdrpAdd	Lloh120, Lloh121
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpAdd	Lloh126, Lloh127
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpAdrp	Lloh139, Lloh140
	.loh AdrpAdrp	Lloh138, Lloh139
	.loh AdrpAdrp	Lloh137, Lloh138
	.loh AdrpAdrp	Lloh136, Lloh137
	.loh AdrpAdrp	Lloh134, Lloh135
	.loh AdrpAdrp	Lloh133, Lloh134
	.loh AdrpAdrp	Lloh132, Lloh133
	.loh AdrpAdrp	Lloh131, Lloh132
	.loh AdrpAdrp	Lloh130, Lloh131
	.loh AdrpLdr	Lloh141, Lloh142
	.loh AdrpLdrGotLdr	Lloh143, Lloh144, Lloh145
	.loh AdrpAdd	Lloh146, Lloh147
	.loh AdrpAdd	Lloh148, Lloh149
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpAdrp	Lloh150, Lloh151
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpAdd	Lloh169, Lloh170
	.loh AdrpAdd	Lloh167, Lloh168
	.loh AdrpAdd	Lloh173, Lloh174
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpAdrp	Lloh181, Lloh183
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpAdrp	Lloh179, Lloh181
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpAdrp	Lloh187, Lloh189
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpAdrp	Lloh185, Lloh187
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpLdrGot	Lloh213, Lloh214
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpAdrp	Lloh221, Lloh223
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpAdrp	Lloh225, Lloh226
	.loh AdrpAdd	Lloh237, Lloh238
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpAdd	Lloh231, Lloh232
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpAdd	Lloh227, Lloh228
	.loh AdrpAdd	Lloh239, Lloh240
	.loh AdrpAdd	Lloh241, Lloh242
	.loh AdrpLdr	Lloh243, Lloh244
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpAdrp	Lloh263, Lloh265
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpAdrp	Lloh253, Lloh255
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpAdrp	Lloh249, Lloh251
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpAdrp	Lloh247, Lloh249
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpAdrp	Lloh245, Lloh247
	.loh AdrpLdr	Lloh245, Lloh246
	.loh AdrpAdd	Lloh267, Lloh268
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpAdd	Lloh271, Lloh272
	.loh AdrpAdd	Lloh273, Lloh274
	.loh AdrpAdd	Lloh275, Lloh276
	.loh AdrpAdd	Lloh277, Lloh278
	.loh AdrpAdd	Lloh279, Lloh280
	.loh AdrpAdd	Lloh281, Lloh282
	.loh AdrpAdd	Lloh283, Lloh284
	.loh AdrpAdd	Lloh285, Lloh286
	.loh AdrpAdd	Lloh287, Lloh288
	.loh AdrpAdd	Lloh289, Lloh290
	.loh AdrpAdd	Lloh291, Lloh292
	.loh AdrpLdr	Lloh293, Lloh294
	.loh AdrpLdr	Lloh295, Lloh296
	.loh AdrpLdr	Lloh297, Lloh298
	.loh AdrpLdr	Lloh299, Lloh300
	.loh AdrpAdd	Lloh301, Lloh302
	.loh AdrpLdr	Lloh303, Lloh304
	.loh AdrpAdd	Lloh309, Lloh310
	.loh AdrpAdd	Lloh307, Lloh308
	.loh AdrpAdrp	Lloh305, Lloh307
	.loh AdrpLdr	Lloh305, Lloh306
	.loh AdrpLdr	Lloh311, Lloh312
	.loh AdrpLdr	Lloh313, Lloh314
	.loh AdrpAdd	Lloh315, Lloh316
	.loh AdrpAdd	Lloh317, Lloh318
	.loh AdrpAdd	Lloh319, Lloh320
	.loh AdrpAdd	Lloh323, Lloh324
	.loh AdrpAdd	Lloh321, Lloh322
	.loh AdrpAdd	Lloh325, Lloh326
	.loh AdrpLdr	Lloh327, Lloh328
	.loh AdrpLdr	Lloh329, Lloh330
	.loh AdrpLdr	Lloh331, Lloh332
	.loh AdrpLdr	Lloh333, Lloh334
	.loh AdrpLdr	Lloh337, Lloh338
	.loh AdrpAdrp	Lloh335, Lloh337
	.loh AdrpLdr	Lloh335, Lloh336
	.loh AdrpLdr	Lloh339, Lloh340
	.loh AdrpAdd	Lloh341, Lloh342
	.loh AdrpAdd	Lloh343, Lloh344
	.loh AdrpAdd	Lloh345, Lloh346
	.loh AdrpAdd	Lloh349, Lloh350
	.loh AdrpLdr	Lloh347, Lloh348
	.loh AdrpLdrGotLdr	Lloh351, Lloh352, Lloh353
	.loh AdrpAdd	Lloh354, Lloh355
	.loh AdrpAdd	Lloh356, Lloh357
	.loh AdrpAdd	Lloh362, Lloh363
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpAdrp	Lloh372, Lloh373
	.loh AdrpAdrp	Lloh371, Lloh372
	.loh AdrpAdrp	Lloh370, Lloh371
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpAdd	Lloh374, Lloh375
	.loh AdrpAdd	Lloh378, Lloh379
	.loh AdrpAdd	Lloh376, Lloh377
	.loh AdrpLdr	Lloh382, Lloh383
	.loh AdrpAdrp	Lloh380, Lloh382
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpLdr	Lloh384, Lloh385
	.loh AdrpLdr	Lloh388, Lloh389
	.loh AdrpAdrp	Lloh386, Lloh388
	.loh AdrpLdr	Lloh386, Lloh387
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpAdrp	Lloh392, Lloh394
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpAdrp	Lloh396, Lloh398
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpAdrp	Lloh404, Lloh406
	.loh AdrpLdr	Lloh404, Lloh405
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpLdr	Lloh412, Lloh413
	.loh AdrpAdrp	Lloh410, Lloh412
	.loh AdrpLdr	Lloh410, Lloh411
	.loh AdrpLdr	Lloh414, Lloh415
	.loh AdrpAdd	Lloh416, Lloh417
	.loh AdrpLdr	Lloh426, Lloh427
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpLdr	Lloh422, Lloh423
	.loh AdrpAdrp	Lloh420, Lloh422
	.loh AdrpLdr	Lloh420, Lloh421
	.loh AdrpAdrp	Lloh418, Lloh420
	.loh AdrpLdr	Lloh418, Lloh419
	.loh AdrpLdr	Lloh428, Lloh429
	.loh AdrpAdd	Lloh430, Lloh431
	.loh AdrpAdd	Lloh432, Lloh433
	.loh AdrpAdd	Lloh434, Lloh435
	.loh AdrpAdd	Lloh436, Lloh437
	.loh AdrpAdd	Lloh440, Lloh441
	.loh AdrpLdr	Lloh438, Lloh439
	.loh AdrpAdd	Lloh442, Lloh443
	.loh AdrpAdd	Lloh446, Lloh447
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpLdr	Lloh448, Lloh449
	.loh AdrpAdrp	Lloh451, Lloh452
	.loh AdrpAdrp	Lloh450, Lloh451
	.loh AdrpAdrp	Lloh460, Lloh461
	.loh AdrpAdrp	Lloh459, Lloh460
	.loh AdrpAdrp	Lloh458, Lloh459
	.loh AdrpAdrp	Lloh457, Lloh458
	.loh AdrpAdrp	Lloh456, Lloh457
	.loh AdrpAdrp	Lloh455, Lloh456
	.loh AdrpAdrp	Lloh454, Lloh455
	.loh AdrpAdrp	Lloh453, Lloh454
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpAdrp	Lloh466, Lloh467
	.loh AdrpAdrp	Lloh465, Lloh466
	.loh AdrpAdrp	Lloh464, Lloh465
	.loh AdrpAdrp	Lloh463, Lloh464
	.loh AdrpAdrp	Lloh462, Lloh463
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpAdrp	Lloh489, Lloh491
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpAdrp	Lloh503, Lloh505
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpAdrp	Lloh501, Lloh503
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpAdrp	Lloh499, Lloh501
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpAdd	Lloh497, Lloh498
	.loh AdrpAdd	Lloh495, Lloh496
	.loh AdrpAdd	Lloh493, Lloh494
	.loh AdrpLdr	Lloh514, Lloh515
	.loh AdrpAdrp	Lloh512, Lloh514
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpAdrp	Lloh516, Lloh518
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpLdr	Lloh526, Lloh527
	.loh AdrpAdrp	Lloh524, Lloh526
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpAdd	Lloh534, Lloh535
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpAdrp	Lloh530, Lloh532
	.loh AdrpLdr	Lloh530, Lloh531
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
	.uleb128 Ltmp605-Ltmp122                ;   Call between Ltmp122 and Ltmp605
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp605-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp606-Ltmp605                ;   Call between Ltmp605 and Ltmp606
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp607-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp608-Ltmp607                ;   Call between Ltmp607 and Ltmp608
	.uleb128 Ltmp609-Lfunc_begin0           ;     jumps to Ltmp609
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp612-Lfunc_begin0           ; >> Call Site 30 <<
	.uleb128 Ltmp613-Ltmp612                ;   Call between Ltmp612 and Ltmp613
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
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
	.uleb128 Ltmp366-Lfunc_begin0           ;     jumps to Ltmp366
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp172-Ltmp171                ;   Call between Ltmp171 and Ltmp172
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp172-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp173-Ltmp172                ;   Call between Ltmp172 and Ltmp173
	.uleb128 Ltmp366-Lfunc_begin0           ;     jumps to Ltmp366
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
	.uleb128 Ltmp366-Lfunc_begin0           ;     jumps to Ltmp366
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp205-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp206-Ltmp205                ;   Call between Ltmp205 and Ltmp206
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp206-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp207-Ltmp206                ;   Call between Ltmp206 and Ltmp207
	.uleb128 Ltmp366-Lfunc_begin0           ;     jumps to Ltmp366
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
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp241-Lfunc_begin0           ; >> Call Site 57 <<
	.uleb128 Ltmp246-Ltmp241                ;   Call between Ltmp241 and Ltmp246
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp247-Lfunc_begin0           ; >> Call Site 58 <<
	.uleb128 Ltmp248-Ltmp247                ;   Call between Ltmp247 and Ltmp248
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin0           ; >> Call Site 59 <<
	.uleb128 Ltmp264-Ltmp249                ;   Call between Ltmp249 and Ltmp264
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp265-Lfunc_begin0           ; >> Call Site 60 <<
	.uleb128 Ltmp266-Ltmp265                ;   Call between Ltmp265 and Ltmp266
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp267-Lfunc_begin0           ; >> Call Site 61 <<
	.uleb128 Ltmp294-Ltmp267                ;   Call between Ltmp267 and Ltmp294
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp295-Lfunc_begin0           ; >> Call Site 62 <<
	.uleb128 Ltmp296-Ltmp295                ;   Call between Ltmp295 and Ltmp296
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp297-Lfunc_begin0           ; >> Call Site 63 <<
	.uleb128 Ltmp278-Ltmp297                ;   Call between Ltmp297 and Ltmp278
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp279-Lfunc_begin0           ; >> Call Site 64 <<
	.uleb128 Ltmp280-Ltmp279                ;   Call between Ltmp279 and Ltmp280
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp281-Lfunc_begin0           ; >> Call Site 65 <<
	.uleb128 Ltmp302-Ltmp281                ;   Call between Ltmp281 and Ltmp302
	.uleb128 Ltmp303-Lfunc_begin0           ;     jumps to Ltmp303
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp304-Lfunc_begin0           ; >> Call Site 66 <<
	.uleb128 Ltmp313-Ltmp304                ;   Call between Ltmp304 and Ltmp313
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp314-Lfunc_begin0           ; >> Call Site 67 <<
	.uleb128 Ltmp319-Ltmp314                ;   Call between Ltmp314 and Ltmp319
	.uleb128 Ltmp326-Lfunc_begin0           ;     jumps to Ltmp326
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp320-Lfunc_begin0           ; >> Call Site 68 <<
	.uleb128 Ltmp323-Ltmp320                ;   Call between Ltmp320 and Ltmp323
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp324-Lfunc_begin0           ; >> Call Site 69 <<
	.uleb128 Ltmp325-Ltmp324                ;   Call between Ltmp324 and Ltmp325
	.uleb128 Ltmp326-Lfunc_begin0           ;     jumps to Ltmp326
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp327-Lfunc_begin0           ; >> Call Site 70 <<
	.uleb128 Ltmp332-Ltmp327                ;   Call between Ltmp327 and Ltmp332
	.uleb128 Ltmp366-Lfunc_begin0           ;     jumps to Ltmp366
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp333-Lfunc_begin0           ; >> Call Site 71 <<
	.uleb128 Ltmp336-Ltmp333                ;   Call between Ltmp333 and Ltmp336
	.uleb128 Ltmp337-Lfunc_begin0           ;     jumps to Ltmp337
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp340-Lfunc_begin0           ; >> Call Site 72 <<
	.uleb128 Ltmp341-Ltmp340                ;   Call between Ltmp340 and Ltmp341
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp342-Lfunc_begin0           ; >> Call Site 73 <<
	.uleb128 Ltmp345-Ltmp342                ;   Call between Ltmp342 and Ltmp345
	.uleb128 Ltmp346-Lfunc_begin0           ;     jumps to Ltmp346
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp349-Lfunc_begin0           ; >> Call Site 74 <<
	.uleb128 Ltmp350-Ltmp349                ;   Call between Ltmp349 and Ltmp350
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin0           ; >> Call Site 75 <<
	.uleb128 Ltmp354-Ltmp351                ;   Call between Ltmp351 and Ltmp354
	.uleb128 Ltmp355-Lfunc_begin0           ;     jumps to Ltmp355
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp358-Lfunc_begin0           ; >> Call Site 76 <<
	.uleb128 Ltmp359-Ltmp358                ;   Call between Ltmp358 and Ltmp359
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp359-Lfunc_begin0           ; >> Call Site 77 <<
	.uleb128 Ltmp360-Ltmp359                ;   Call between Ltmp359 and Ltmp360
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp360-Lfunc_begin0           ; >> Call Site 78 <<
	.uleb128 Ltmp365-Ltmp360                ;   Call between Ltmp360 and Ltmp365
	.uleb128 Ltmp366-Lfunc_begin0           ;     jumps to Ltmp366
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp367-Lfunc_begin0           ; >> Call Site 79 <<
	.uleb128 Ltmp368-Ltmp367                ;   Call between Ltmp367 and Ltmp368
	.uleb128 Ltmp369-Lfunc_begin0           ;     jumps to Ltmp369
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp370-Lfunc_begin0           ; >> Call Site 80 <<
	.uleb128 Ltmp371-Ltmp370                ;   Call between Ltmp370 and Ltmp371
	.uleb128 Ltmp372-Lfunc_begin0           ;     jumps to Ltmp372
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp126-Lfunc_begin0           ; >> Call Site 81 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp128-Lfunc_begin0           ;     jumps to Ltmp128
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp127-Lfunc_begin0           ; >> Call Site 82 <<
	.uleb128 Ltmp373-Ltmp127                ;   Call between Ltmp127 and Ltmp373
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp373-Lfunc_begin0           ; >> Call Site 83 <<
	.uleb128 Ltmp376-Ltmp373                ;   Call between Ltmp373 and Ltmp376
	.uleb128 Ltmp377-Lfunc_begin0           ;     jumps to Ltmp377
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp378-Lfunc_begin0           ; >> Call Site 84 <<
	.uleb128 Ltmp379-Ltmp378                ;   Call between Ltmp378 and Ltmp379
	.uleb128 Ltmp394-Lfunc_begin0           ;     jumps to Ltmp394
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp380-Lfunc_begin0           ; >> Call Site 85 <<
	.uleb128 Ltmp381-Ltmp380                ;   Call between Ltmp380 and Ltmp381
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp382-Lfunc_begin0           ; >> Call Site 86 <<
	.uleb128 Ltmp387-Ltmp382                ;   Call between Ltmp382 and Ltmp387
	.uleb128 Ltmp394-Lfunc_begin0           ;     jumps to Ltmp394
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp388-Lfunc_begin0           ; >> Call Site 87 <<
	.uleb128 Ltmp389-Ltmp388                ;   Call between Ltmp388 and Ltmp389
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp390-Lfunc_begin0           ; >> Call Site 88 <<
	.uleb128 Ltmp393-Ltmp390                ;   Call between Ltmp390 and Ltmp393
	.uleb128 Ltmp394-Lfunc_begin0           ;     jumps to Ltmp394
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp395-Lfunc_begin0           ; >> Call Site 89 <<
	.uleb128 Ltmp396-Ltmp395                ;   Call between Ltmp395 and Ltmp396
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp397-Lfunc_begin0           ; >> Call Site 90 <<
	.uleb128 Ltmp398-Ltmp397                ;   Call between Ltmp397 and Ltmp398
	.uleb128 Ltmp405-Lfunc_begin0           ;     jumps to Ltmp405
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp399-Lfunc_begin0           ; >> Call Site 91 <<
	.uleb128 Ltmp400-Ltmp399                ;   Call between Ltmp399 and Ltmp400
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp401-Lfunc_begin0           ; >> Call Site 92 <<
	.uleb128 Ltmp404-Ltmp401                ;   Call between Ltmp401 and Ltmp404
	.uleb128 Ltmp405-Lfunc_begin0           ;     jumps to Ltmp405
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp406-Lfunc_begin0           ; >> Call Site 93 <<
	.uleb128 Ltmp407-Ltmp406                ;   Call between Ltmp406 and Ltmp407
	.uleb128 Ltmp408-Lfunc_begin0           ;     jumps to Ltmp408
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp409-Lfunc_begin0           ; >> Call Site 94 <<
	.uleb128 Ltmp414-Ltmp409                ;   Call between Ltmp409 and Ltmp414
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp415-Lfunc_begin0           ; >> Call Site 95 <<
	.uleb128 Ltmp416-Ltmp415                ;   Call between Ltmp415 and Ltmp416
	.uleb128 Ltmp417-Lfunc_begin0           ;     jumps to Ltmp417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp418-Lfunc_begin0           ; >> Call Site 96 <<
	.uleb128 Ltmp423-Ltmp418                ;   Call between Ltmp418 and Ltmp423
	.uleb128 Ltmp430-Lfunc_begin0           ;     jumps to Ltmp430
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp424-Lfunc_begin0           ; >> Call Site 97 <<
	.uleb128 Ltmp427-Ltmp424                ;   Call between Ltmp424 and Ltmp427
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp428-Lfunc_begin0           ; >> Call Site 98 <<
	.uleb128 Ltmp429-Ltmp428                ;   Call between Ltmp428 and Ltmp429
	.uleb128 Ltmp430-Lfunc_begin0           ;     jumps to Ltmp430
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp431-Lfunc_begin0           ; >> Call Site 99 <<
	.uleb128 Ltmp434-Ltmp431                ;   Call between Ltmp431 and Ltmp434
	.uleb128 Ltmp435-Lfunc_begin0           ;     jumps to Ltmp435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp436-Lfunc_begin0           ; >> Call Site 100 <<
	.uleb128 Ltmp437-Ltmp436                ;   Call between Ltmp436 and Ltmp437
	.uleb128 Ltmp438-Lfunc_begin0           ;     jumps to Ltmp438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp439-Lfunc_begin0           ; >> Call Site 101 <<
	.uleb128 Ltmp440-Ltmp439                ;   Call between Ltmp439 and Ltmp440
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp441-Lfunc_begin0           ; >> Call Site 102 <<
	.uleb128 Ltmp446-Ltmp441                ;   Call between Ltmp441 and Ltmp446
	.uleb128 Ltmp447-Lfunc_begin0           ;     jumps to Ltmp447
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp457-Lfunc_begin0           ; >> Call Site 103 <<
	.uleb128 Ltmp460-Ltmp457                ;   Call between Ltmp457 and Ltmp460
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp461-Lfunc_begin0           ; >> Call Site 104 <<
	.uleb128 Ltmp466-Ltmp461                ;   Call between Ltmp461 and Ltmp466
	.uleb128 Ltmp467-Lfunc_begin0           ;     jumps to Ltmp467
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp477-Lfunc_begin0           ; >> Call Site 105 <<
	.uleb128 Ltmp480-Ltmp477                ;   Call between Ltmp477 and Ltmp480
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp480-Lfunc_begin0           ; >> Call Site 106 <<
	.uleb128 Ltmp481-Ltmp480                ;   Call between Ltmp480 and Ltmp481
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp481-Lfunc_begin0           ; >> Call Site 107 <<
	.uleb128 Ltmp486-Ltmp481                ;   Call between Ltmp481 and Ltmp486
	.uleb128 Ltmp525-Lfunc_begin0           ;     jumps to Ltmp525
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp487-Lfunc_begin0           ; >> Call Site 108 <<
	.uleb128 Ltmp492-Ltmp487                ;   Call between Ltmp487 and Ltmp492
	.uleb128 Ltmp514-Lfunc_begin0           ;     jumps to Ltmp514
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp493-Lfunc_begin0           ; >> Call Site 109 <<
	.uleb128 Ltmp494-Ltmp493                ;   Call between Ltmp493 and Ltmp494
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp495-Lfunc_begin0           ; >> Call Site 110 <<
	.uleb128 Ltmp496-Ltmp495                ;   Call between Ltmp495 and Ltmp496
	.uleb128 Ltmp514-Lfunc_begin0           ;     jumps to Ltmp514
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp497-Lfunc_begin0           ; >> Call Site 111 <<
	.uleb128 Ltmp504-Ltmp497                ;   Call between Ltmp497 and Ltmp504
	.uleb128 Ltmp505-Lfunc_begin0           ;     jumps to Ltmp505
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp506-Lfunc_begin0           ; >> Call Site 112 <<
	.uleb128 Ltmp507-Ltmp506                ;   Call between Ltmp506 and Ltmp507
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp508-Lfunc_begin0           ; >> Call Site 113 <<
	.uleb128 Ltmp513-Ltmp508                ;   Call between Ltmp508 and Ltmp513
	.uleb128 Ltmp514-Lfunc_begin0           ;     jumps to Ltmp514
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp515-Lfunc_begin0           ; >> Call Site 114 <<
	.uleb128 Ltmp522-Ltmp515                ;   Call between Ltmp515 and Ltmp522
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp522-Lfunc_begin0           ; >> Call Site 115 <<
	.uleb128 Ltmp523-Ltmp522                ;   Call between Ltmp522 and Ltmp523
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp523-Lfunc_begin0           ; >> Call Site 116 <<
	.uleb128 Ltmp524-Ltmp523                ;   Call between Ltmp523 and Ltmp524
	.uleb128 Ltmp525-Lfunc_begin0           ;     jumps to Ltmp525
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp526-Lfunc_begin0           ; >> Call Site 117 <<
	.uleb128 Ltmp529-Ltmp526                ;   Call between Ltmp526 and Ltmp529
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp530-Lfunc_begin0           ; >> Call Site 118 <<
	.uleb128 Ltmp535-Ltmp530                ;   Call between Ltmp530 and Ltmp535
	.uleb128 Ltmp536-Lfunc_begin0           ;     jumps to Ltmp536
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp537-Lfunc_begin0           ; >> Call Site 119 <<
	.uleb128 Ltmp540-Ltmp537                ;   Call between Ltmp537 and Ltmp540
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp541-Lfunc_begin0           ; >> Call Site 120 <<
	.uleb128 Ltmp542-Ltmp541                ;   Call between Ltmp541 and Ltmp542
	.uleb128 Ltmp579-Lfunc_begin0           ;     jumps to Ltmp579
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp542-Lfunc_begin0           ; >> Call Site 121 <<
	.uleb128 Ltmp543-Ltmp542                ;   Call between Ltmp542 and Ltmp543
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp543-Lfunc_begin0           ; >> Call Site 122 <<
	.uleb128 Ltmp544-Ltmp543                ;   Call between Ltmp543 and Ltmp544
	.uleb128 Ltmp579-Lfunc_begin0           ;     jumps to Ltmp579
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp544-Lfunc_begin0           ; >> Call Site 123 <<
	.uleb128 Ltmp545-Ltmp544                ;   Call between Ltmp544 and Ltmp545
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp545-Lfunc_begin0           ; >> Call Site 124 <<
	.uleb128 Ltmp546-Ltmp545                ;   Call between Ltmp545 and Ltmp546
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp547-Lfunc_begin0           ; >> Call Site 125 <<
	.uleb128 Ltmp548-Ltmp547                ;   Call between Ltmp547 and Ltmp548
	.uleb128 Ltmp579-Lfunc_begin0           ;     jumps to Ltmp579
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp549-Lfunc_begin0           ; >> Call Site 126 <<
	.uleb128 Ltmp550-Ltmp549                ;   Call between Ltmp549 and Ltmp550
	.uleb128 Ltmp551-Lfunc_begin0           ;     jumps to Ltmp551
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp552-Lfunc_begin0           ; >> Call Site 127 <<
	.uleb128 Ltmp553-Ltmp552                ;   Call between Ltmp552 and Ltmp553
	.uleb128 Ltmp554-Lfunc_begin0           ;     jumps to Ltmp554
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp555-Lfunc_begin0           ; >> Call Site 128 <<
	.uleb128 Ltmp556-Ltmp555                ;   Call between Ltmp555 and Ltmp556
	.uleb128 Ltmp557-Lfunc_begin0           ;     jumps to Ltmp557
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp558-Lfunc_begin0           ; >> Call Site 129 <<
	.uleb128 Ltmp567-Ltmp558                ;   Call between Ltmp558 and Ltmp567
	.uleb128 Ltmp568-Lfunc_begin0           ;     jumps to Ltmp568
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp569-Lfunc_begin0           ; >> Call Site 130 <<
	.uleb128 Ltmp572-Ltmp569                ;   Call between Ltmp569 and Ltmp572
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp573-Lfunc_begin0           ; >> Call Site 131 <<
	.uleb128 Ltmp578-Ltmp573                ;   Call between Ltmp573 and Ltmp578
	.uleb128 Ltmp579-Lfunc_begin0           ;     jumps to Ltmp579
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp589-Lfunc_begin0           ; >> Call Site 132 <<
	.uleb128 Ltmp604-Ltmp589                ;   Call between Ltmp589 and Ltmp604
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp604-Lfunc_begin0           ; >> Call Site 133 <<
	.uleb128 Ltmp356-Ltmp604                ;   Call between Ltmp604 and Ltmp356
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp356-Lfunc_begin0           ; >> Call Site 134 <<
	.uleb128 Ltmp339-Ltmp356                ;   Call between Ltmp356 and Ltmp339
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp339-Lfunc_begin0           ; >> Call Site 135 <<
	.uleb128 Ltmp468-Ltmp339                ;   Call between Ltmp339 and Ltmp468
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp468-Lfunc_begin0           ; >> Call Site 136 <<
	.uleb128 Ltmp471-Ltmp468                ;   Call between Ltmp468 and Ltmp471
	.uleb128 Ltmp472-Lfunc_begin0           ;     jumps to Ltmp472
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp473-Lfunc_begin0           ; >> Call Site 137 <<
	.uleb128 Ltmp476-Ltmp473                ;   Call between Ltmp473 and Ltmp476
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp476-Lfunc_begin0           ; >> Call Site 138 <<
	.uleb128 Ltmp448-Ltmp476                ;   Call between Ltmp476 and Ltmp448
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp448-Lfunc_begin0           ; >> Call Site 139 <<
	.uleb128 Ltmp451-Ltmp448                ;   Call between Ltmp448 and Ltmp451
	.uleb128 Ltmp452-Lfunc_begin0           ;     jumps to Ltmp452
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp453-Lfunc_begin0           ; >> Call Site 140 <<
	.uleb128 Ltmp456-Ltmp453                ;   Call between Ltmp453 and Ltmp456
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp456-Lfunc_begin0           ; >> Call Site 141 <<
	.uleb128 Ltmp201-Ltmp456                ;   Call between Ltmp456 and Ltmp201
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp201-Lfunc_begin0           ; >> Call Site 142 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp203-Lfunc_begin0           ;     jumps to Ltmp203
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp202-Lfunc_begin0           ; >> Call Site 143 <<
	.uleb128 Ltmp610-Ltmp202                ;   Call between Ltmp202 and Ltmp610
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp610-Lfunc_begin0           ; >> Call Site 144 <<
	.uleb128 Ltmp611-Ltmp610                ;   Call between Ltmp610 and Ltmp611
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp611-Lfunc_begin0           ; >> Call Site 145 <<
	.uleb128 Ltmp129-Ltmp611                ;   Call between Ltmp611 and Ltmp129
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin0           ; >> Call Site 146 <<
	.uleb128 Ltmp132-Ltmp129                ;   Call between Ltmp129 and Ltmp132
	.uleb128 Ltmp133-Lfunc_begin0           ;     jumps to Ltmp133
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp132-Lfunc_begin0           ; >> Call Site 147 <<
	.uleb128 Ltmp580-Ltmp132                ;   Call between Ltmp132 and Ltmp580
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp580-Lfunc_begin0           ; >> Call Site 148 <<
	.uleb128 Ltmp581-Ltmp580                ;   Call between Ltmp580 and Ltmp581
	.uleb128 Ltmp582-Lfunc_begin0           ;     jumps to Ltmp582
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp583-Lfunc_begin0           ; >> Call Site 149 <<
	.uleb128 Ltmp588-Ltmp583                ;   Call between Ltmp583 and Ltmp588
	.uleb128 Ltmp614-Lfunc_begin0           ;     jumps to Ltmp614
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp588-Lfunc_begin0           ; >> Call Site 150 <<
	.uleb128 Lfunc_end0-Ltmp588             ;   Call between Ltmp588 and Lfunc_end0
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
Ltmp1256:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1256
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
Lloh536:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh537:
	adrp	x8, _gWin@PAGE
Lloh538:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB7_2
; %bb.1:
Lloh539:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh540:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp615:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp616:
LBB7_2:
Lloh541:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh542:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh543:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh544:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh545:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh546:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh547:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh548:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh549:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh550:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh551:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB7_3:
Ltmp617:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_2
	.loh AdrpLdr	Lloh537, Lloh538
	.loh AdrpAdrp	Lloh536, Lloh537
	.loh AdrpLdr	Lloh539, Lloh540
	.loh AdrpAdrp	Lloh550, Lloh551
	.loh AdrpAdrp	Lloh549, Lloh550
	.loh AdrpAdrp	Lloh548, Lloh549
	.loh AdrpAdrp	Lloh547, Lloh548
	.loh AdrpAdrp	Lloh545, Lloh546
	.loh AdrpAdrp	Lloh544, Lloh545
	.loh AdrpAdrp	Lloh543, Lloh544
	.loh AdrpAdrp	Lloh542, Lloh543
	.loh AdrpAdrp	Lloh541, Lloh542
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
	.uleb128 Ltmp615-Lfunc_begin1           ; >> Call Site 1 <<
	.uleb128 Ltmp616-Ltmp615                ;   Call between Ltmp615 and Ltmp616
	.uleb128 Ltmp617-Lfunc_begin1           ;     jumps to Ltmp617
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp616-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Lfunc_end1-Ltmp616             ;   Call between Ltmp616 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1257:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1257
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
Lloh552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.535@PAGE
Lloh553:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.535@PAGEOFF]
Ltmp618:
	bl	_objc_msgSend
Ltmp619:
LBB8_2:
	ldr	x0, [x19, _gWebView@PAGEOFF]
	str	xzr, [x19, _gWebView@PAGEOFF]
	bl	_objc_release
Lloh554:
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
Lloh555:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh556:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh557:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh558:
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
Lloh559:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh560:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh561:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh562:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh563:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh564:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh565:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh566:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh567:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh568:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh569:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh570:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh571:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh572:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh573:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh574:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Lloh575:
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
	tbz	x16, #62, Ltmp1258
	brk	#0xc471
Ltmp1258:
	b	_objc_release
LBB8_3:
Ltmp620:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_2
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpAdrp	Lloh574, Lloh575
	.loh AdrpAdrp	Lloh573, Lloh574
	.loh AdrpAdrp	Lloh572, Lloh573
	.loh AdrpAdrp	Lloh571, Lloh572
	.loh AdrpAdrp	Lloh570, Lloh571
	.loh AdrpAdrp	Lloh569, Lloh570
	.loh AdrpAdrp	Lloh568, Lloh569
	.loh AdrpAdrp	Lloh567, Lloh568
	.loh AdrpAdrp	Lloh566, Lloh567
	.loh AdrpAdrp	Lloh565, Lloh566
	.loh AdrpAdrp	Lloh564, Lloh565
	.loh AdrpAdrp	Lloh563, Lloh564
	.loh AdrpAdrp	Lloh562, Lloh563
	.loh AdrpAdrp	Lloh561, Lloh562
	.loh AdrpAdrp	Lloh560, Lloh561
	.loh AdrpAdrp	Lloh559, Lloh560
	.loh AdrpAdrp	Lloh557, Lloh558
	.loh AdrpAdrp	Lloh555, Lloh556
	.loh AdrpAdrp	Lloh554, Lloh555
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
	.uleb128 Ltmp618-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp618
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp618-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp619-Ltmp618                ;   Call between Ltmp618 and Ltmp619
	.uleb128 Ltmp620-Lfunc_begin2           ;     jumps to Ltmp620
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp619-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp619             ;   Call between Ltmp619 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1259:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1259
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
Lloh576:
	adrp	x9, _gWebView@PAGE
Lloh577:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB10_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh578:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh579:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
	b	LBB10_12
LBB10_3:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh580:
	adrp	x9, _gWebView@PAGE
Lloh581:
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
Lloh582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh583:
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
Lloh584:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh585:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh586:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh587:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.8:
	ldr	x22, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh589:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh590:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh591:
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
Lloh592:
	adrp	x8, l__unnamed_cfstring_.24@PAGE
Lloh593:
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
Lloh594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh595:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp621:
	str	x19, [sp]
Lloh596:
	adrp	x2, l__unnamed_cfstring_.41@PAGE
Lloh597:
	add	x2, x2, l__unnamed_cfstring_.41@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp622:
; %bb.19:
	mov	x23, x0
Lloh598:
	adrp	x8, _gWebView@PAGE
Lloh599:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh600:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh601:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp623:
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp624:
; %bb.20:
	mov	x0, x23
	bl	_objc_release
	bl	_CACurrentMediaTime
	fsub	d0, d0, d8
Lloh602:
	adrp	x8, lCPI10_0@PAGE
Lloh603:
	ldr	d1, [x8, lCPI10_0@PAGEOFF]
	fmul	d0, d0, d1
Lloh604:
	adrp	x8, lCPI10_1@PAGE
Lloh605:
	ldr	d1, [x8, lCPI10_1@PAGEOFF]
	fcmp	d0, d1
	movi.2d	v1, #0000000000000000
	fccmp	d0, d1, #8, le
	fcsel	d8, d1, d0, lt
Lloh606:
	adrp	x8, _gLastSendMs@PAGE
	str	d8, [x8, _gLastSendMs@PAGEOFF]
	bl	_CACurrentMediaTime
	str	d0, [x27, _gLastSendAt@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh607:
	adrp	x8, lCPI10_2@PAGE
Lloh608:
	ldr	d1, [x8, lCPI10_2@PAGEOFF]
	fmul	d1, d8, d1
Lloh609:
	adrp	x8, lCPI10_3@PAGE
Lloh610:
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
Lloh611:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh612:
	adrp	x8, _gBackpressureDrops@PAGE
	ldr	x9, [x8, _gBackpressureDrops@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gBackpressureDrops@PAGEOFF]
Lloh613:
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
Lloh614:
	adrp	x9, l__unnamed_cfstring_.35@PAGE
Lloh615:
	add	x9, x9, l__unnamed_cfstring_.35@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh616:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh617:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh618:
	adrp	x2, l__unnamed_cfstring_.38@PAGE
Lloh619:
	add	x2, x2, l__unnamed_cfstring_.38@PAGEOFF
	b	LBB10_9
LBB10_25:
Ltmp625:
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
Ltmp626:
	str	x21, [sp]
Lloh620:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh621:
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp627:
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
Ltmp628:
	mov	x21, x0
	bl	_objc_end_catch
LBB10_33:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpAdd	Lloh578, Lloh579
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpAdd	Lloh586, Lloh587
	.loh AdrpAdrp	Lloh584, Lloh585
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpAdd	Lloh596, Lloh597
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpAdrp	Lloh598, Lloh600
	.loh AdrpLdr	Lloh598, Lloh599
	.loh AdrpLdr	Lloh609, Lloh610
	.loh AdrpAdrp	Lloh607, Lloh609
	.loh AdrpLdr	Lloh607, Lloh608
	.loh AdrpAdrp	Lloh604, Lloh606
	.loh AdrpLdr	Lloh604, Lloh605
	.loh AdrpAdrp	Lloh602, Lloh604
	.loh AdrpLdr	Lloh602, Lloh603
	.loh AdrpAdrp	Lloh612, Lloh613
	.loh AdrpAdrp	Lloh611, Lloh612
	.loh AdrpAdd	Lloh614, Lloh615
	.loh AdrpAdd	Lloh618, Lloh619
	.loh AdrpLdr	Lloh616, Lloh617
	.loh AdrpAdd	Lloh620, Lloh621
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
	.uleb128 Ltmp621-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp621
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp621-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp624-Ltmp621                ;   Call between Ltmp621 and Ltmp624
	.uleb128 Ltmp625-Lfunc_begin3           ;     jumps to Ltmp625
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp624-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp626-Ltmp624                ;   Call between Ltmp624 and Ltmp626
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp626-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp627-Ltmp626                ;   Call between Ltmp626 and Ltmp627
	.uleb128 Ltmp628-Lfunc_begin3           ;     jumps to Ltmp628
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp627-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Lfunc_end3-Ltmp627             ;   Call between Ltmp627 and Lfunc_end3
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
Ltmp1260:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1260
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
Lloh622:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh623:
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
Lloh624:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh625:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
	str	x8, [x20]
	b	LBB11_27
LBB11_7:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB11_9
; %bb.8:
Lloh626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh627:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB11_9:
	adrp	x23, _gCustomHTML@PAGE
	ldr	x8, [x23, _gCustomHTML@PAGEOFF]
	str	x0, [x23, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh628:
	adrp	x8, _gWebView@PAGE
Lloh629:
	ldr	x22, [x8, _gWebView@PAGEOFF]
	cbz	x22, LBB11_13
; %bb.10:
	ldr	x0, [x23, _gCustomHTML@PAGEOFF]
Ltmp629:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp630:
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
Ltmp631:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp632:
; %bb.15:
	mov	x23, x0
LBB11_16:
Lloh630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh631:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp633:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp634:
; %bb.17:
	cbnz	x21, LBB11_19
; %bb.18:
	mov	x0, x23
	bl	_objc_release
LBB11_19:
Ltmp635:
	bl	_CACurrentMediaTime
Ltmp636:
; %bb.20:
Lloh632:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh633:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh634:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh635:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh636:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh637:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh638:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh639:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh640:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh641:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh642:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh643:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh644:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh645:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh646:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh647:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh648:
	adrp	x8, _gLastBytes@PAGE
	mov	w21, #1                         ; =0x1
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	b	LBB11_27
LBB11_21:
Ltmp637:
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
Lloh649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh650:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp638:
	str	x21, [sp]
Lloh651:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh652:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp639:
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
Ltmp640:
	mov	x21, x0
	bl	_objc_end_catch
LBB11_29:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh622, Lloh623
	.loh AdrpAdd	Lloh624, Lloh625
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpLdr	Lloh628, Lloh629
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpAdrp	Lloh647, Lloh648
	.loh AdrpAdrp	Lloh646, Lloh647
	.loh AdrpAdrp	Lloh645, Lloh646
	.loh AdrpAdrp	Lloh644, Lloh645
	.loh AdrpAdrp	Lloh642, Lloh643
	.loh AdrpAdrp	Lloh641, Lloh642
	.loh AdrpAdrp	Lloh640, Lloh641
	.loh AdrpAdrp	Lloh639, Lloh640
	.loh AdrpAdrp	Lloh638, Lloh639
	.loh AdrpAdrp	Lloh637, Lloh638
	.loh AdrpAdrp	Lloh636, Lloh637
	.loh AdrpAdrp	Lloh635, Lloh636
	.loh AdrpAdrp	Lloh633, Lloh634
	.loh AdrpAdrp	Lloh632, Lloh633
	.loh AdrpAdd	Lloh651, Lloh652
	.loh AdrpLdr	Lloh649, Lloh650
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
	.uleb128 Ltmp629-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp629
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp629-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp634-Ltmp629                ;   Call between Ltmp629 and Ltmp634
	.uleb128 Ltmp637-Lfunc_begin4           ;     jumps to Ltmp637
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp634-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp635-Ltmp634                ;   Call between Ltmp634 and Ltmp635
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp635-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp636-Ltmp635                ;   Call between Ltmp635 and Ltmp636
	.uleb128 Ltmp637-Lfunc_begin4           ;     jumps to Ltmp637
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp636-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp638-Ltmp636                ;   Call between Ltmp636 and Ltmp638
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp638-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp639-Ltmp638                ;   Call between Ltmp638 and Ltmp639
	.uleb128 Ltmp640-Lfunc_begin4           ;     jumps to Ltmp640
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp639-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Lfunc_end4-Ltmp639             ;   Call between Ltmp639 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1261:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1261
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
Lloh653:
	adrp	x9, _gWebView@PAGE
Lloh654:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB12_6
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh655:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh656:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
LBB12_3:
	str	x8, [x20]
	b	LBB12_13
LBB12_4:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh657:
	adrp	x9, _gWebView@PAGE
Lloh658:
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
Lloh659:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh660:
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
Lloh661:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh662:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	b	LBB12_3
LBB12_11:
Lloh663:
	adrp	x8, _gWebView@PAGE
Lloh664:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh666:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp641:
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp642:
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
Ltmp643:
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
Lloh667:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh668:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp644:
	str	x21, [sp]
Lloh669:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh670:
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp645:
; %bb.17:
	bl	_objc_autorelease
	str	x0, [x20]
LBB12_18:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB12_5
LBB12_19:
Ltmp646:
	mov	x21, x0
	bl	_objc_end_catch
LBB12_20:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpAdd	Lloh655, Lloh656
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpLdr	Lloh659, Lloh660
	.loh AdrpAdd	Lloh661, Lloh662
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpAdrp	Lloh663, Lloh665
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpLdr	Lloh667, Lloh668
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
	.uleb128 Ltmp641-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp641
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp641-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp642-Ltmp641                ;   Call between Ltmp641 and Ltmp642
	.uleb128 Ltmp643-Lfunc_begin5           ;     jumps to Ltmp643
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp642-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp644-Ltmp642                ;   Call between Ltmp642 and Ltmp644
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp644-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp645-Ltmp644                ;   Call between Ltmp644 and Ltmp645
	.uleb128 Ltmp646-Lfunc_begin5           ;     jumps to Ltmp646
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp645-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Lfunc_end5-Ltmp645             ;   Call between Ltmp645 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1262:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1262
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
Lloh671:
	adrp	x8, _gWebView@PAGE
Lloh672:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh673:
	adrp	x19, l__unnamed_cfstring_@PAGE
Lloh674:
	add	x19, x19, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB13_4
; %bb.1:
Lloh675:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh676:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp647:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp648:
; %bb.2:
	mov	x20, x0
LBB13_3:
Lloh677:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh678:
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
	tbz	x16, #62, Ltmp1263
	brk	#0xc471
Ltmp1263:
	b	_objc_autoreleaseReturnValue
LBB13_5:
Ltmp649:
	cmp	w1, #1
	b.ne	LBB13_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB13_3
LBB13_7:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh673, Lloh674
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpLdr	Lloh675, Lloh676
	.loh AdrpLdr	Lloh677, Lloh678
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
	.uleb128 Ltmp647-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp648-Ltmp647                ;   Call between Ltmp647 and Ltmp648
	.uleb128 Ltmp649-Lfunc_begin6           ;     jumps to Ltmp649
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp648-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Lfunc_end6-Ltmp648             ;   Call between Ltmp648 and Lfunc_end6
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
Ltmp1264:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1264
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
Lloh679:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh680:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh681:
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
Lloh682:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh683:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh684:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh685:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh686:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh687:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #128]
Lloh688:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh689:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh690:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh691:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #136]
Lloh692:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh693:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh694:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh695:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #144]
Lloh696:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh697:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh698:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh699:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #152]
Lloh700:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh701:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh702:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh703:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #160]
Lloh704:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh705:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh706:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh707:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	str	x0, [sp, #168]
	str	x8, [sp, #80]
Lloh708:
	adrp	x8, _gRotationSource@PAGE
Lloh709:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB14_2
; %bb.1:
Lloh710:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh711:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB14_3
LBB14_2:
Lloh712:
	adrp	x8, l__unnamed_cfstring_.569@PAGE
Lloh713:
	add	x8, x8, l__unnamed_cfstring_.569@PAGEOFF
LBB14_3:
	cmp	w26, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w26, w9, #4, ne
	fcvtzs	w9, d8
	csel	w28, w10, w9, eq
	csel	w19, w9, w10, eq
	str	x8, [sp, #176]
Lloh714:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh715:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh716:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh717:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #184]
Lloh718:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh719:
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
Lloh720:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh721:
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
Lloh722:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh723:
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
Lloh724:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh725:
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
Lloh726:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh727:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh728:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh729:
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
Lloh730:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh731:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh732:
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
	tbz	x16, #62, Ltmp1265
	brk	#0xc471
Ltmp1265:
	b	_objc_autoreleaseReturnValue
LBB14_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh708, Lloh709
	.loh AdrpAdd	Lloh706, Lloh707
	.loh AdrpAdd	Lloh704, Lloh705
	.loh AdrpLdr	Lloh702, Lloh703
	.loh AdrpAdd	Lloh700, Lloh701
	.loh AdrpLdr	Lloh698, Lloh699
	.loh AdrpAdd	Lloh696, Lloh697
	.loh AdrpLdr	Lloh694, Lloh695
	.loh AdrpAdd	Lloh692, Lloh693
	.loh AdrpLdr	Lloh690, Lloh691
	.loh AdrpAdd	Lloh688, Lloh689
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpAdrp	Lloh684, Lloh686
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpAdd	Lloh682, Lloh683
	.loh AdrpLdrGotLdr	Lloh679, Lloh680, Lloh681
	.loh AdrpAdd	Lloh710, Lloh711
	.loh AdrpAdd	Lloh712, Lloh713
	.loh AdrpLdrGotLdr	Lloh730, Lloh731, Lloh732
	.loh AdrpLdr	Lloh728, Lloh729
	.loh AdrpAdrp	Lloh726, Lloh728
	.loh AdrpLdr	Lloh726, Lloh727
	.loh AdrpAdd	Lloh724, Lloh725
	.loh AdrpAdd	Lloh722, Lloh723
	.loh AdrpAdd	Lloh720, Lloh721
	.loh AdrpAdd	Lloh718, Lloh719
	.loh AdrpLdr	Lloh716, Lloh717
	.loh AdrpAdd	Lloh714, Lloh715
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
Lloh733:
	adrp	x8, _gLastRotation@PAGE
Lloh734:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB15_60
LBB15_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh735:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.538@PAGE
Lloh736:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.538@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGE
	tbnz	w9, #0, LBB15_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGEOFF]
Ltmp650:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp651:
; %bb.4:
	mov	x20, x0
Lloh737:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.540@PAGE
Lloh738:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.540@PAGEOFF]
Ltmp652:
	bl	_objc_msgSend
Ltmp653:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB15_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.536@PAGEOFF]
Ltmp655:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp656:
; %bb.7:
	mov	x19, x0
Lloh739:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.542@PAGE
Lloh740:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.542@PAGEOFF]
Ltmp657:
	bl	_objc_msgSend
Ltmp658:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB15_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Lloh741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh742:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
Ltmp660:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp661:
; %bb.10:
	mov	x22, x0
Lloh743:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.544@PAGE
Lloh744:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.544@PAGEOFF]
Ltmp662:
	bl	_objc_msgSend
Ltmp663:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB15_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Ltmp665:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp666:
; %bb.13:
	mov	x22, x0
	cbz	x0, LBB15_18
; %bb.14:
Lloh745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh746:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp667:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp668:
; %bb.15:
	tbz	w0, #0, LBB15_18
; %bb.16:
Ltmp669:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp670:
; %bb.17:
	mov	x19, x0
	b	LBB15_19
LBB15_18:
	mov	w19, #0                         ; =0x0
LBB15_19:
	mov	x0, x22
	bl	_objc_release
LBB15_20:
Ltmp672:
Lloh747:
	adrp	x0, l__unnamed_cfstring_.549@PAGE
Lloh748:
	add	x0, x0, l__unnamed_cfstring_.549@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp673:
; %bb.21:
	cbz	x0, LBB15_36
; %bb.22:
Ltmp675:
	bl	_objc_alloc_init
Ltmp676:
; %bb.23:
	mov	x23, x0
	cbz	x0, LBB15_28
; %bb.24:
Lloh749:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh750:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp677:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp678:
; %bb.25:
	tbz	w0, #0, LBB15_28
; %bb.26:
Ltmp679:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp680:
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
Ltmp654:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.31:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_6
LBB15_32:
Ltmp674:
	b	LBB15_34
LBB15_33:
Ltmp681:
LBB15_34:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.35:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB15_36:
	mov	w22, #0                         ; =0x0
LBB15_37:
Ltmp682:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp683:
; %bb.38:
	mov	x24, x0
	cbz	x0, LBB15_41
; %bb.39:
Lloh751:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.551@PAGE
Lloh752:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.551@PAGEOFF]
Ltmp684:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp685:
; %bb.40:
	mov	x23, x0
	b	LBB15_42
LBB15_41:
	mov	w23, #0                         ; =0x0
LBB15_42:
	mov	x0, x24
	bl	_objc_release
LBB15_43:
Lloh753:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh754:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh755:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh756:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh757:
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
Ltmp686:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.86:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB15_43
LBB15_87:
Ltmp671:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.88:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB15_20
LBB15_89:
Ltmp664:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.90:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB15_12
LBB15_91:
Ltmp659:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.92:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB15_9
LBB15_93:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpLdr	Lloh735, Lloh736
	.loh AdrpLdr	Lloh737, Lloh738
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpLdr	Lloh741, Lloh742
	.loh AdrpLdr	Lloh743, Lloh744
	.loh AdrpLdr	Lloh745, Lloh746
	.loh AdrpAdd	Lloh747, Lloh748
	.loh AdrpLdr	Lloh749, Lloh750
	.loh AdrpLdr	Lloh751, Lloh752
	.loh AdrpAdrp	Lloh756, Lloh757
	.loh AdrpAdrp	Lloh755, Lloh756
	.loh AdrpAdrp	Lloh754, Lloh755
	.loh AdrpAdrp	Lloh753, Lloh754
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
	.uleb128 Ltmp650-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp653-Ltmp650                ;   Call between Ltmp650 and Ltmp653
	.uleb128 Ltmp654-Lfunc_begin7           ;     jumps to Ltmp654
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp653-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp655-Ltmp653                ;   Call between Ltmp653 and Ltmp655
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp655-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp658-Ltmp655                ;   Call between Ltmp655 and Ltmp658
	.uleb128 Ltmp659-Lfunc_begin7           ;     jumps to Ltmp659
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp658-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp660-Ltmp658                ;   Call between Ltmp658 and Ltmp660
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp660-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp663-Ltmp660                ;   Call between Ltmp660 and Ltmp663
	.uleb128 Ltmp664-Lfunc_begin7           ;     jumps to Ltmp664
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp663-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp665-Ltmp663                ;   Call between Ltmp663 and Ltmp665
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp665-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp670-Ltmp665                ;   Call between Ltmp665 and Ltmp670
	.uleb128 Ltmp671-Lfunc_begin7           ;     jumps to Ltmp671
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp670-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp672-Ltmp670                ;   Call between Ltmp670 and Ltmp672
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp672-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp673-Ltmp672                ;   Call between Ltmp672 and Ltmp673
	.uleb128 Ltmp674-Lfunc_begin7           ;     jumps to Ltmp674
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp675-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp680-Ltmp675                ;   Call between Ltmp675 and Ltmp680
	.uleb128 Ltmp681-Lfunc_begin7           ;     jumps to Ltmp681
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp680-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp682-Ltmp680                ;   Call between Ltmp680 and Ltmp682
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp682-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp685-Ltmp682                ;   Call between Ltmp682 and Ltmp685
	.uleb128 Ltmp686-Lfunc_begin7           ;     jumps to Ltmp686
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp685-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Lfunc_end7-Ltmp685             ;   Call between Ltmp685 and Lfunc_end7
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
Ltmp1266:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1266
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
Lloh758:
	adrp	x8, _gWin@PAGE
Lloh759:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh760:
	adrp	x9, _gBounds.2@PAGE
Lloh761:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh762:
	adrp	x9, _gBounds.3@PAGE
Lloh763:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB16_5
; %bb.1:
Lloh764:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh765:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh766:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh767:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp687:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp688:
; %bb.2:
	mov	x21, x0
Lloh768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp689:
	bl	_objc_msgSend
Ltmp690:
; %bb.3:
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x21
	bl	_objc_release
LBB16_4:
	fmov	d0, #1.00000000
	fcmp	d9, d0
Lloh770:
	adrp	x8, lCPI16_1@PAGE
Lloh771:
	ldr	d1, [x8, lCPI16_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh772:
	adrp	x8, lCPI16_0@PAGE
Lloh773:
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
Ltmp691:
	cmp	w1, #1
	b.ne	LBB16_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh774:
	adrp	x8, lCPI16_0@PAGE
Lloh775:
	ldr	d8, [x8, lCPI16_0@PAGEOFF]
Lloh776:
	adrp	x8, lCPI16_1@PAGE
Lloh777:
	ldr	d9, [x8, lCPI16_1@PAGEOFF]
	b	LBB16_4
LBB16_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh762, Lloh763
	.loh AdrpAdrp	Lloh760, Lloh762
	.loh AdrpLdr	Lloh760, Lloh761
	.loh AdrpLdr	Lloh758, Lloh759
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpAdrp	Lloh764, Lloh766
	.loh AdrpLdr	Lloh764, Lloh765
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpLdr	Lloh772, Lloh773
	.loh AdrpAdrp	Lloh770, Lloh772
	.loh AdrpLdr	Lloh770, Lloh771
	.loh AdrpLdr	Lloh776, Lloh777
	.loh AdrpAdrp	Lloh774, Lloh776
	.loh AdrpLdr	Lloh774, Lloh775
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
	.uleb128 Ltmp687-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp690-Ltmp687                ;   Call between Ltmp687 and Ltmp690
	.uleb128 Ltmp691-Lfunc_begin8           ;     jumps to Ltmp691
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp690-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Lfunc_end8-Ltmp690             ;   Call between Ltmp690 and Lfunc_end8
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
Ltmp1267:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1267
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
Lloh778:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh779:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh780:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh781:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp692:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp693:
; %bb.1:
	mov	x19, x0
Lloh782:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh783:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp694:
	bl	_objc_msgSend
Ltmp695:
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
Ltmp696:
	cmp	w1, #1
	b.ne	LBB17_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w0, #60                         ; =0x3c
	b	LBB17_4
LBB17_7:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh780, Lloh781
	.loh AdrpAdrp	Lloh778, Lloh780
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpLdr	Lloh782, Lloh783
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
	.uleb128 Ltmp692-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp695-Ltmp692                ;   Call between Ltmp692 and Ltmp695
	.uleb128 Ltmp696-Lfunc_begin9           ;     jumps to Ltmp696
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp695-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Lfunc_end9-Ltmp695             ;   Call between Ltmp695 and Lfunc_end9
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
Ltmp1268:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1268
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
Lloh784:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh785:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh786:
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
Lloh787:
	adrp	x8, _gWebView@PAGE
Lloh788:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB18_88
; %bb.1:
Lloh789:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh790:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp697:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp698:
; %bb.2:
	mov	x20, x0
Lloh791:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh792:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB18_87
; %bb.3:
Lloh793:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh794:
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
Lloh795:
	adrp	x0, l__unnamed_cfstring_.574@PAGE
Lloh796:
	add	x0, x0, l__unnamed_cfstring_.574@PAGEOFF
	bl	_rl_log
LBB18_6:
Lloh797:
	adrp	x8, _gTitleLast@PAGE
Lloh798:
	ldr	x2, [x8, _gTitleLast@PAGEOFF]
Lloh799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.576@PAGE
	cbz	x2, LBB18_8
; %bb.7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.576@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB18_87
LBB18_8:
	sub	x19, x29, #240
Lloh800:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh801:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gTitleLast@PAGE
	ldr	x8, [x9, _gTitleLast@PAGEOFF]
	str	x0, [x9, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
Lloh802:
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19]
	stp	q0, q0, [x19, #32]
Lloh803:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.581@PAGE
Lloh804:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.581@PAGEOFF]
Lloh805:
	adrp	x2, l__unnamed_cfstring_.579@PAGE
Lloh806:
	add	x2, x2, l__unnamed_cfstring_.579@PAGEOFF
	str	x20, [sp, #336]                 ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh807:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh808:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp700:
	sub	x2, x29, #240
	add	x3, sp, #1296
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
	str	x1, [sp, #344]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp701:
; %bb.9:
	mov	x23, x0
	cbz	x0, LBB18_85
; %bb.10:
	ldur	x8, [x29, #-224]
	ldr	x27, [x8]
LBB18_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_12 Depth 2
	mov	x20, #0                         ; =0x0
Lloh809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh810:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
Lloh811:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.528@PAGE
Lloh812:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.528@PAGEOFF]
Lloh813:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.587@PAGE
Lloh814:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.587@PAGEOFF]
Lloh815:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.589@PAGE
Lloh816:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.589@PAGEOFF]
	stp	x8, x9, [sp, #376]              ; 16-byte Folded Spill
Lloh817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.576@PAGE
Lloh818:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.576@PAGEOFF]
Lloh819:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.596@PAGE
Lloh820:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.596@PAGEOFF]
Lloh821:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.607@PAGE
Lloh822:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.607@PAGEOFF]
	stp	x8, x9, [sp, #352]              ; 16-byte Folded Spill
Lloh823:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.594@PAGE
Lloh824:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.594@PAGEOFF]
	str	x8, [sp, #368]                  ; 8-byte Folded Spill
LBB18_12:                               ;   Parent Loop BB18_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldur	x8, [x29, #-224]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB18_14
; %bb.13:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp702:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp703:
LBB18_14:                               ;   in Loop: Header=BB18_12 Depth=2
	ldur	x8, [x29, #-232]
	add	x8, x8, x20, lsl #3
	ldr	x0, [x8]
Ltmp704:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
Lloh825:
	adrp	x2, l__unnamed_cfstring_.584@PAGE
Lloh826:
	add	x2, x2, l__unnamed_cfstring_.584@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp705:
; %bb.15:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp706:
	mov	x25, x0
	mov	x1, x19
	bl	_objc_msgSend
Ltmp707:
; %bb.16:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #2
	b.lo	LBB18_81
; %bb.17:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp708:
	mov	x0, x25
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp709:
; %bb.18:                               ;   in Loop: Header=BB18_12 Depth=2
	mov	x21, x0
Lloh827:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.585@PAGE
Lloh828:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.585@PAGEOFF]
Ltmp710:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp711:
; %bb.19:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp712:
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp713:
; %bb.20:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp714:
	mov	x24, x0
	mov	x0, x22
	bl	_objc_release
Ltmp715:
; %bb.21:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp716:
	mov	x0, x21
	bl	_objc_release
Ltmp717:
; %bb.22:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp718:
	mov	x0, x25
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp719:
; %bb.23:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp720:
	mov	x21, x0
	mov	x0, x24
	mov	x1, x26
Lloh829:
	adrp	x2, l__unnamed_cfstring_.592@PAGE
Lloh830:
	add	x2, x2, l__unnamed_cfstring_.592@PAGEOFF
	bl	_objc_msgSend
Ltmp721:
; %bb.24:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_27
; %bb.25:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp782:
	mov	x0, x21
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp783:
; %bb.26:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, _gTitleReady@PAGE
	strb	w8, [x9, _gTitleReady@PAGEOFF]
	b	LBB18_79
LBB18_27:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp722:
	mov	x0, x24
	mov	x1, x26
Lloh831:
	adrp	x2, l__unnamed_cfstring_.130@PAGE
Lloh832:
	add	x2, x2, l__unnamed_cfstring_.130@PAGEOFF
	bl	_objc_msgSend
Ltmp723:
; %bb.28:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_31
; %bb.29:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp780:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp781:
; %bb.30:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gFps@PAGE
	str	d0, [x8, _gFps@PAGEOFF]
	b	LBB18_79
LBB18_31:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp724:
	mov	x0, x24
	mov	x1, x26
Lloh833:
	adrp	x2, l__unnamed_cfstring_.599@PAGE
Lloh834:
	add	x2, x2, l__unnamed_cfstring_.599@PAGEOFF
	bl	_objc_msgSend
Ltmp725:
; %bb.32:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_35
; %bb.33:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp778:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp779:
; %bb.34:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDrawFps@PAGE
	str	d0, [x8, _gDrawFps@PAGEOFF]
	b	LBB18_79
LBB18_35:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp726:
	mov	x0, x24
	mov	x1, x26
Lloh835:
	adrp	x2, l__unnamed_cfstring_.602@PAGE
Lloh836:
	add	x2, x2, l__unnamed_cfstring_.602@PAGEOFF
	bl	_objc_msgSend
Ltmp727:
; %bb.36:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_39
; %bb.37:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp776:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp777:
; %bb.38:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gTargetFps@PAGE
	str	d0, [x8, _gTargetFps@PAGEOFF]
	b	LBB18_79
LBB18_39:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp728:
	mov	x0, x24
	mov	x1, x26
Lloh837:
	adrp	x2, l__unnamed_cfstring_.605@PAGE
Lloh838:
	add	x2, x2, l__unnamed_cfstring_.605@PAGEOFF
	bl	_objc_msgSend
Ltmp729:
; %bb.40:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_43
; %bb.41:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp774:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp775:
; %bb.42:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDrawMs@PAGE
	str	d0, [x8, _gDrawMs@PAGEOFF]
	b	LBB18_79
LBB18_43:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp730:
	mov	x0, x24
	mov	x1, x26
Lloh839:
	adrp	x2, l__unnamed_cfstring_.164@PAGE
Lloh840:
	add	x2, x2, l__unnamed_cfstring_.164@PAGEOFF
	bl	_objc_msgSend
Ltmp731:
; %bb.44:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_47
; %bb.45:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp772:
	mov	x0, x21
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp773:
; %bb.46:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOpsCount@PAGE
	str	w0, [x8, _gOpsCount@PAGEOFF]
	b	LBB18_79
LBB18_47:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp732:
	mov	x0, x24
	mov	x1, x26
Lloh841:
	adrp	x2, l__unnamed_cfstring_.610@PAGE
Lloh842:
	add	x2, x2, l__unnamed_cfstring_.610@PAGEOFF
	bl	_objc_msgSend
Ltmp733:
; %bb.48:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_51
; %bb.49:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp770:
	mov	x0, x21
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp771:
; %bb.50:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gRenderRot@PAGE
	str	w0, [x8, _gRenderRot@PAGEOFF]
	b	LBB18_79
LBB18_51:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp734:
	mov	x0, x24
	mov	x1, x26
Lloh843:
	adrp	x2, l__unnamed_cfstring_.613@PAGE
Lloh844:
	add	x2, x2, l__unnamed_cfstring_.613@PAGEOFF
	bl	_objc_msgSend
Ltmp735:
; %bb.52:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_55
; %bb.53:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp768:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp769:
; %bb.54:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gViewW@PAGE
	str	d0, [x8, _gViewW@PAGEOFF]
	b	LBB18_79
LBB18_55:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp736:
	mov	x0, x24
	mov	x1, x26
Lloh845:
	adrp	x2, l__unnamed_cfstring_.616@PAGE
Lloh846:
	add	x2, x2, l__unnamed_cfstring_.616@PAGEOFF
	bl	_objc_msgSend
Ltmp737:
; %bb.56:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_59
; %bb.57:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp766:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp767:
; %bb.58:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gViewH@PAGE
	str	d0, [x8, _gViewH@PAGEOFF]
	b	LBB18_79
LBB18_59:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp738:
	mov	x0, x24
	mov	x1, x26
Lloh847:
	adrp	x2, l__unnamed_cfstring_.179@PAGE
Lloh848:
	add	x2, x2, l__unnamed_cfstring_.179@PAGEOFF
	bl	_objc_msgSend
Ltmp739:
; %bb.60:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_63
; %bb.61:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp764:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp765:
; %bb.62:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDpr@PAGE
	str	d0, [x8, _gDpr@PAGEOFF]
	b	LBB18_79
LBB18_63:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp740:
	mov	x0, x24
	mov	x1, x26
Lloh849:
	adrp	x2, l__unnamed_cfstring_.619@PAGE
Lloh850:
	add	x2, x2, l__unnamed_cfstring_.619@PAGEOFF
	bl	_objc_msgSend
Ltmp741:
; %bb.64:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_75
; %bb.65:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp746:
	mov	x0, x21
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
Lloh851:
	adrp	x2, l__unnamed_cfstring_.622@PAGE
Lloh852:
	add	x2, x2, l__unnamed_cfstring_.622@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp747:
; %bb.66:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp748:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
Ltmp749:
; %bb.67:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #2
	b.lo	LBB18_74
; %bb.68:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp750:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp751:
; %bb.69:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp752:
	mov	x22, x0
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp753:
; %bb.70:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOffTop@PAGE
	str	d0, [x8, _gOffTop@PAGEOFF]
Ltmp754:
	mov	x0, x22
	bl	_objc_release
Ltmp755:
; %bb.71:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp756:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp757:
; %bb.72:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp758:
	mov	x22, x0
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp759:
; %bb.73:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOffLeft@PAGE
	str	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp760:
	mov	x0, x22
	bl	_objc_release
Ltmp761:
LBB18_74:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp762:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp763:
	b	LBB18_79
LBB18_75:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp742:
	mov	x0, x24
	mov	x1, x26
Lloh853:
	adrp	x2, l__unnamed_cfstring_.625@PAGE
Lloh854:
	add	x2, x2, l__unnamed_cfstring_.625@PAGEOFF
	bl	_objc_msgSend
Ltmp743:
; %bb.76:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_79
; %bb.77:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp744:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp745:
; %bb.78:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gVH@PAGE
	str	d0, [x8, _gVH@PAGEOFF]
LBB18_79:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp784:
	mov	x0, x21
	bl	_objc_release
Ltmp785:
; %bb.80:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp786:
	mov	x0, x24
	bl	_objc_release
Ltmp787:
LBB18_81:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp788:
	mov	x0, x25
	bl	_objc_release
Ltmp789:
; %bb.82:                               ;   in Loop: Header=BB18_12 Depth=2
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	LBB18_12
; %bb.83:                               ;   in Loop: Header=BB18_11 Depth=1
Ltmp790:
	sub	x2, x29, #240
	add	x3, sp, #1296
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #344]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp791:
; %bb.84:                               ;   in Loop: Header=BB18_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB18_11
LBB18_85:
Ltmp792:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp793:
; %bb.86:
	ldr	x20, [sp, #336]                 ; 8-byte Folded Reload
LBB18_87:
Ltmp794:
	mov	x0, x20
	bl	_objc_release
Ltmp795:
LBB18_88:
Ltmp796:
	bl	_CACurrentMediaTime
Ltmp797:
; %bb.89:
Ltmp798:
	mov.16b	v8, v0
	bl	_sc_detect_rotation
Ltmp799:
; %bb.90:
	mov	x26, x0
	stp	xzr, xzr, [sp, #408]
Ltmp800:
	add	x0, sp, #416
	add	x1, sp, #408
	bl	_sc_window_size
Ltmp801:
; %bb.91:
	cmp	w26, #90
	mov	w8, #270                        ; =0x10e
	ldp	d1, d0, [sp, #408]
	fcvtzs	w9, d1
	fcvtzs	w10, d0
	ccmp	w26, w8, #4, ne
	csel	w27, w9, w10, eq
	csel	w23, w10, w9, eq
Lloh855:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh856:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #784]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh857:
	adrp	x8, _gShown@PAGE
	ldrb	w2, [x8, _gShown@PAGEOFF]
Lloh858:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh859:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp802:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp803:
; %bb.92:
	ldr	x8, [sp, #392]                  ; 8-byte Folded Reload
	str	x8, [sp, #1040]
Lloh860:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh861:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
	str	x8, [sp, #792]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleReady@PAGE
	ldrb	w2, [x8, _gTitleReady@PAGEOFF]
Ltmp804:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp805:
; %bb.93:
	add	x19, sp, #1040
	ldr	x8, [sp, #384]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
Lloh862:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh863:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #800]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w2, [x8, _gTitleSeen@PAGEOFF]
Ltmp806:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp807:
; %bb.94:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh864:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh865:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #808]
Lloh866:
	adrp	x8, _gCustomHTML@PAGE
Lloh867:
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
Lloh868:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh869:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp808:
	bl	_objc_msgSend
Ltmp809:
; %bb.95:
Lloh870:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh871:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	add	x19, sp, #1040
Lloh872:
	adrp	x9, l__unnamed_cfstring_.118@PAGE
Lloh873:
	add	x9, x9, l__unnamed_cfstring_.118@PAGEOFF
Lloh874:
	adrp	x10, l__unnamed_cfstring_.121@PAGE
Lloh875:
	add	x10, x10, l__unnamed_cfstring_.121@PAGEOFF
	cmp	x0, #0
	csel	x9, x10, x9, eq
	stur	x9, [x19, #24]
Lloh876:
	adrp	x9, l__unnamed_cfstring_.124@PAGE
Lloh877:
	add	x9, x9, l__unnamed_cfstring_.124@PAGEOFF
Lloh878:
	adrp	x10, _gOwner@PAGE
Lloh879:
	ldr	x10, [x10, _gOwner@PAGEOFF]
Lloh880:
	adrp	x21, l__unnamed_cfstring_@PAGE
Lloh881:
	add	x21, x21, l__unnamed_cfstring_@PAGEOFF
	cmp	x10, #0
	csel	x10, x21, x10, eq
Lloh882:
	adrp	x11, l__unnamed_cfstring_.127@PAGE
Lloh883:
	add	x11, x11, l__unnamed_cfstring_.127@PAGEOFF
	str	x9, [sp, #816]
	str	x11, [sp, #824]
Lloh884:
	adrp	x9, _gTitleLast@PAGE
Lloh885:
	ldr	x9, [x9, _gTitleLast@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
	str	x10, [sp, #1072]
	str	x9, [sp, #1080]
	str	x8, [sp, #832]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh886:
	adrp	x8, _gFps@PAGE
Lloh887:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh888:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh889:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
Ltmp810:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp811:
; %bb.96:
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh890:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh891:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #840]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh892:
	adrp	x8, _gDrawFps@PAGE
Lloh893:
	ldr	d0, [x8, _gDrawFps@PAGEOFF]
Ltmp812:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp813:
; %bb.97:
	add	x19, sp, #1040
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh894:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh895:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #848]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh896:
	adrp	x8, _gTargetFps@PAGE
Lloh897:
	ldr	d0, [x8, _gTargetFps@PAGEOFF]
Ltmp814:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp815:
; %bb.98:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh898:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh899:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #856]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp816:
	bl	_sc_device_max_fps
Ltmp817:
; %bb.99:
Ltmp818:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp819:
; %bb.100:
	add	x8, sp, #1040
	ldr	x9, [sp, #344]                  ; 8-byte Folded Reload
	stur	x9, [x8, #72]
Lloh900:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh901:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #864]
Lloh902:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh903:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #704]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh904:
	adrp	x8, _gPrefFpsMin@PAGE
Lloh905:
	ldr	s0, [x8, _gPrefFpsMin@PAGEOFF]
Lloh906:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.144@PAGE
Lloh907:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.144@PAGEOFF]
Ltmp820:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp821:
; %bb.101:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #744]
Lloh908:
	adrp	x8, l__unnamed_cfstring_.147@PAGE
Lloh909:
	add	x8, x8, l__unnamed_cfstring_.147@PAGEOFF
	str	x8, [sp, #712]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh910:
	adrp	x8, _gPrefFpsMax@PAGE
Lloh911:
	ldr	s0, [x8, _gPrefFpsMax@PAGEOFF]
Ltmp822:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp823:
; %bb.102:
	add	x22, sp, #744
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	stur	x8, [x22, #8]
Lloh912:
	adrp	x8, l__unnamed_cfstring_.150@PAGE
Lloh913:
	add	x8, x8, l__unnamed_cfstring_.150@PAGEOFF
	str	x8, [sp, #720]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh914:
	adrp	x8, _gPrefFpsPreferred@PAGE
Lloh915:
	ldr	s0, [x8, _gPrefFpsPreferred@PAGEOFF]
Ltmp824:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp825:
; %bb.103:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	stur	x8, [x22, #16]
Lloh916:
	adrp	x8, l__unnamed_cfstring_.153@PAGE
Lloh917:
	add	x8, x8, l__unnamed_cfstring_.153@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gPrefFpsApplied@PAGE
	ldrb	w2, [x8, _gPrefFpsApplied@PAGEOFF]
Ltmp826:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp827:
; %bb.104:
	add	x19, sp, #744
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh918:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh919:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
	str	x8, [sp, #736]
Lloh920:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh921:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh922:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh923:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
Ltmp828:
Lloh924:
	adrp	x2, _gPrefFpsSelector@PAGE
Lloh925:
	add	x2, x2, _gPrefFpsSelector@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp829:
; %bb.105:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh926:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh927:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh928:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh929:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp830:
	add	x2, sp, #744
	add	x3, sp, #704
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp831:
; %bb.106:
	add	x8, sp, #1040
	ldr	x9, [sp, #296]                  ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh930:
	adrp	x8, l__unnamed_cfstring_.161@PAGE
Lloh931:
	add	x8, x8, l__unnamed_cfstring_.161@PAGEOFF
	str	x8, [sp, #872]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh932:
	adrp	x8, _gDrawMs@PAGE
Lloh933:
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Ltmp832:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp833:
; %bb.107:
Lloh934:
	adrp	x8, l__unnamed_cfstring_.164@PAGE
Lloh935:
	add	x8, x8, l__unnamed_cfstring_.164@PAGEOFF
	add	x19, sp, #1040
	ldr	x9, [sp, #288]                  ; 8-byte Folded Reload
	stur	x9, [x19, #88]
	str	x8, [sp, #880]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh936:
	adrp	x8, _gOpsCount@PAGE
Lloh937:
	ldr	w2, [x8, _gOpsCount@PAGEOFF]
Ltmp834:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp835:
; %bb.108:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	stur	x8, [x19, #96]
Lloh938:
	adrp	x8, l__unnamed_cfstring_.167@PAGE
Lloh939:
	add	x8, x8, l__unnamed_cfstring_.167@PAGEOFF
	str	x8, [sp, #888]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh940:
	adrp	x8, _gRenderRot@PAGE
Lloh941:
	ldr	w2, [x8, _gRenderRot@PAGEOFF]
Ltmp836:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp837:
; %bb.109:
	add	x19, sp, #1040
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	stur	x8, [x19, #104]
Lloh942:
	adrp	x8, l__unnamed_cfstring_.170@PAGE
Lloh943:
	add	x8, x8, l__unnamed_cfstring_.170@PAGEOFF
	str	x8, [sp, #896]
Lloh944:
	adrp	x8, l__unnamed_cfstring_.173@PAGE
Lloh945:
	add	x8, x8, l__unnamed_cfstring_.173@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh946:
	adrp	x8, _gViewW@PAGE
Lloh947:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp838:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp839:
; %bb.110:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #656]
Lloh948:
	adrp	x8, l__unnamed_cfstring_.176@PAGE
Lloh949:
	add	x8, x8, l__unnamed_cfstring_.176@PAGEOFF
	str	x8, [sp, #616]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh950:
	adrp	x8, _gViewH@PAGE
Lloh951:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp840:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp841:
; %bb.111:
Lloh952:
	adrp	x8, l__unnamed_cfstring_.179@PAGE
Lloh953:
	add	x8, x8, l__unnamed_cfstring_.179@PAGEOFF
	add	x22, sp, #656
	ldr	x9, [sp, #256]                  ; 8-byte Folded Reload
	stur	x9, [x22, #8]
	str	x8, [sp, #624]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh954:
	adrp	x8, _gDpr@PAGE
Lloh955:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp842:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp843:
; %bb.112:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	stur	x8, [x22, #16]
Lloh956:
	adrp	x8, l__unnamed_cfstring_.182@PAGE
Lloh957:
	add	x8, x8, l__unnamed_cfstring_.182@PAGEOFF
	str	x8, [sp, #632]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh958:
	adrp	x8, _gOffTop@PAGE
Lloh959:
	ldr	d0, [x8, _gOffTop@PAGEOFF]
Ltmp844:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp845:
; %bb.113:
	add	x22, sp, #656
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	stur	x8, [x22, #24]
Lloh960:
	adrp	x8, l__unnamed_cfstring_.185@PAGE
Lloh961:
	add	x8, x8, l__unnamed_cfstring_.185@PAGEOFF
	str	x8, [sp, #640]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh962:
	adrp	x8, _gOffLeft@PAGE
Lloh963:
	ldr	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp846:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp847:
; %bb.114:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	stur	x8, [x22, #32]
Lloh964:
	adrp	x8, l__unnamed_cfstring_.188@PAGE
Lloh965:
	add	x8, x8, l__unnamed_cfstring_.188@PAGEOFF
	str	x8, [sp, #648]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh966:
	adrp	x8, _gVH@PAGE
Lloh967:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp848:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp849:
; %bb.115:
	add	x8, sp, #656
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh968:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh969:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp850:
	add	x2, sp, #656
	add	x3, sp, #608
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp851:
; %bb.116:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	stur	x8, [x19, #112]
Lloh970:
	adrp	x8, l__unnamed_cfstring_.191@PAGE
Lloh971:
	add	x8, x8, l__unnamed_cfstring_.191@PAGEOFF
	str	x8, [sp, #904]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh972:
	adrp	x8, _gPushes@PAGE
Lloh973:
	ldr	x2, [x8, _gPushes@PAGEOFF]
Lloh974:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh975:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp852:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp853:
; %bb.117:
	add	x22, sp, #1040
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	stur	x8, [x22, #120]
Lloh976:
	adrp	x8, l__unnamed_cfstring_.196@PAGE
Lloh977:
	add	x8, x8, l__unnamed_cfstring_.196@PAGEOFF
	str	x8, [sp, #912]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh978:
	adrp	x8, _gDropped@PAGE
Lloh979:
	ldr	x2, [x8, _gDropped@PAGEOFF]
Ltmp854:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp855:
; %bb.118:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	stur	x8, [x22, #128]
Lloh980:
	adrp	x8, l__unnamed_cfstring_.199@PAGE
Lloh981:
	add	x8, x8, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #920]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh982:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh983:
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Ltmp856:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp857:
; %bb.119:
	add	x22, sp, #1040
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	stur	x8, [x22, #136]
Lloh984:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh985:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
	str	x8, [sp, #928]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh986:
	adrp	x8, _gLastSendMs@PAGE
Lloh987:
	ldr	d0, [x8, _gLastSendMs@PAGEOFF]
Ltmp858:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp859:
; %bb.120:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	stur	x8, [x22, #144]
Lloh988:
	adrp	x8, l__unnamed_cfstring_.205@PAGE
Lloh989:
	add	x8, x8, l__unnamed_cfstring_.205@PAGEOFF
	str	x8, [sp, #936]
Lloh990:
	adrp	x8, _gLastSendAt@PAGE
Lloh991:
	ldr	d9, [x8, _gLastSendAt@PAGEOFF]
	fcmp	d9, #0.0
	b.le	LBB18_122
; %bb.121:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d9
Lloh992:
	adrp	x8, lCPI18_0@PAGE
Lloh993:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp860:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp861:
	b	LBB18_123
LBB18_122:
Lloh994:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh995:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_123:
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #1192]
Lloh996:
	adrp	x8, l__unnamed_cfstring_.209@PAGE
Lloh997:
	add	x8, x8, l__unnamed_cfstring_.209@PAGEOFF
	str	x8, [sp, #944]
Lloh998:
	adrp	x8, _gLastDropAt@PAGE
Lloh999:
	ldr	d10, [x8, _gLastDropAt@PAGEOFF]
	fcmp	d10, #0.0
	b.le	LBB18_125
; %bb.124:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d10
Lloh1000:
	adrp	x8, lCPI18_0@PAGE
Lloh1001:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp862:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp863:
	b	LBB18_126
LBB18_125:
Lloh1002:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1003:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_126:
Lloh1004:
	adrp	x8, l__unnamed_cfstring_.212@PAGE
Lloh1005:
	add	x8, x8, l__unnamed_cfstring_.212@PAGEOFF
Lloh1006:
	adrp	x9, _gLastDropReason@PAGE
Lloh1007:
	ldr	x9, [x9, _gLastDropReason@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
Lloh1008:
	adrp	x10, l__unnamed_cfstring_.215@PAGE
Lloh1009:
	add	x10, x10, l__unnamed_cfstring_.215@PAGEOFF
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #1200]
	str	x9, [sp, #1208]
	str	x8, [sp, #952]
	str	x10, [sp, #960]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gBackpressured@PAGE
	ldrb	w2, [x8, _gBackpressured@PAGEOFF]
Ltmp864:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp865:
; %bb.127:
	add	x22, sp, #1040
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	stur	x8, [x22, #176]
Lloh1010:
	adrp	x8, l__unnamed_cfstring_.218@PAGE
Lloh1011:
	add	x8, x8, l__unnamed_cfstring_.218@PAGEOFF
	str	x8, [sp, #968]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1012:
	adrp	x8, _gProbeSends@PAGE
Lloh1013:
	ldr	x2, [x8, _gProbeSends@PAGEOFF]
Ltmp866:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp867:
; %bb.128:
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	stur	x8, [x22, #184]
Lloh1014:
	adrp	x8, l__unnamed_cfstring_.221@PAGE
Lloh1015:
	add	x8, x8, l__unnamed_cfstring_.221@PAGEOFF
	str	x8, [sp, #976]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1016:
	adrp	x8, _gBackpressureDrops@PAGE
Lloh1017:
	ldr	x2, [x8, _gBackpressureDrops@PAGEOFF]
Ltmp868:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp869:
; %bb.129:
	add	x19, sp, #1040
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	stur	x8, [x19, #192]
Lloh1018:
	adrp	x8, l__unnamed_cfstring_.224@PAGE
Lloh1019:
	add	x8, x8, l__unnamed_cfstring_.224@PAGEOFF
Lloh1020:
	adrp	x9, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh1021:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_@PAGEOFF
Lloh1022:
	adrp	x10, l__unnamed_cfstring_.227@PAGE
Lloh1023:
	add	x10, x10, l__unnamed_cfstring_.227@PAGEOFF
	str	x8, [sp, #984]
	str	x10, [sp, #992]
Lloh1024:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.229@PAGE
Lloh1025:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.229@PAGEOFF
	str	x9, [sp, #1240]
	str	x8, [sp, #1248]
Lloh1026:
	adrp	x8, l__unnamed_cfstring_.232@PAGE
Lloh1027:
	add	x8, x8, l__unnamed_cfstring_.232@PAGEOFF
	str	x8, [sp, #1000]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1028:
	adrp	x8, _gLastBytes@PAGE
Lloh1029:
	ldr	x2, [x8, _gLastBytes@PAGEOFF]
Lloh1030:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh1031:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
Ltmp870:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp871:
; %bb.130:
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	stur	x8, [x19, #216]
Lloh1032:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh1033:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	str	x8, [sp, #1008]
Lloh1034:
	adrp	x8, _gLastTitleChange@PAGE
Lloh1035:
	ldr	d11, [x8, _gLastTitleChange@PAGEOFF]
	fcmp	d11, #0.0
	b.le	LBB18_132
; %bb.131:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d11
Lloh1036:
	adrp	x8, lCPI18_0@PAGE
Lloh1037:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp872:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp873:
	b	LBB18_133
LBB18_132:
Lloh1038:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1039:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_133:
Lloh1040:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh1041:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
Lloh1042:
	adrp	x9, _gLastError@PAGE
Lloh1043:
	ldr	x9, [x9, _gLastError@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #1264]
	str	x9, [sp, #1272]
Lloh1044:
	adrp	x9, l__unnamed_cfstring_.243@PAGE
Lloh1045:
	add	x9, x9, l__unnamed_cfstring_.243@PAGEOFF
	str	x8, [sp, #1016]
	str	x9, [sp, #1024]
Lloh1046:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh1047:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #432]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp874:
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp875:
; %bb.134:
Lloh1048:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh1049:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	ldr	x9, [sp, #144]                  ; 8-byte Folded Reload
	str	x9, [sp, #520]
	str	x8, [sp, #440]
Lloh1050:
	adrp	x8, _gRotationSource@PAGE
Lloh1051:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB18_136
; %bb.135:
Lloh1052:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh1053:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB18_137
LBB18_136:
Lloh1054:
	adrp	x8, l__unnamed_cfstring_.569@PAGE
Lloh1055:
	add	x8, x8, l__unnamed_cfstring_.569@PAGEOFF
LBB18_137:
	str	x8, [sp, #528]
Lloh1056:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh1057:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #448]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1058:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh1059:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp876:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp877:
; %bb.138:
	add	x19, sp, #520
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1060:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh1061:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #456]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1062:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh1063:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp878:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp879:
; %bb.139:
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1064:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh1065:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #464]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1066:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh1067:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp880:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp881:
; %bb.140:
	add	x19, sp, #520
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh1068:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh1069:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #472]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1070:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh1071:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp882:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp883:
; %bb.141:
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	stur	x8, [x19, #40]
Lloh1072:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh1073:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #480]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1074:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh1075:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp884:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp885:
; %bb.142:
	add	x19, sp, #520
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh1076:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh1077:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #488]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #416]
Ltmp886:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp887:
; %bb.143:
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh1078:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh1079:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #496]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #408]
Ltmp888:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp889:
; %bb.144:
	add	x19, sp, #520
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh1080:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh1081:
	add	x8, x8, l__unnamed_cfstring_.94@PAGEOFF
	str	x8, [sp, #504]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp890:
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp891:
; %bb.145:
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh1082:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh1083:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x8, [sp, #512]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp892:
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp893:
; %bb.146:
	add	x8, sp, #520
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh1084:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1085:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp894:
	add	x2, sp, #520
	add	x3, sp, #432
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
Ltmp895:
; %bb.147:
Lloh1086:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh1087:
	add	x8, x8, l__unnamed_cfstring_.246@PAGEOFF
	ldr	x9, [sp, #64]                   ; 8-byte Folded Reload
	str	x9, [sp, #1280]
	str	x8, [sp, #1032]
	adrp	x21, _gWin@PAGE
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh1088:
	adrp	x26, ___NSDictionary0__struct@GOTPAGE
Lloh1089:
	ldr	x26, [x26, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB18_181
; %bb.148:
Lloh1090:
	adrp	x8, _gRoot@PAGE
Lloh1091:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB18_181
; %bb.149:
Ltmp896:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp897:
; %bb.150:
	ldr	x0, [x21, _gWin@PAGEOFF]
	str	xzr, [sp, #424]
Ltmp899:
	add	x1, sp, #424
	bl	_sc_probe_remote_hit_test
Ltmp900:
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
Ltmp902:
	bl	_CGRectGetMidX
Ltmp903:
; %bb.152:
	mov.16b	v8, v0
	ldr	d0, [x22, _gBounds.0@PAGEOFF]
	ldr	d1, [x26, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
	ldr	d3, [x28, _gBounds.3@PAGEOFF]
Ltmp904:
	bl	_CGRectGetMidY
Ltmp905:
; %bb.153:
	mov.16b	v1, v0
Lloh1092:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh1093:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp906:
	mov	x0, x19
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp907:
; %bb.154:
	cmp	x0, #0
	cset	w28, eq
Ltmp909:
	bl	_objc_release
Ltmp910:
LBB18_155:
Lloh1094:
	adrp	x8, l__unnamed_cfstring_.628@PAGE
Lloh1095:
	add	x8, x8, l__unnamed_cfstring_.628@PAGEOFF
	stur	x8, [x29, #-240]
Lloh1096:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1097:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB18_157
; %bb.156:
Lloh1098:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh1099:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp911:
	bl	_objc_msgSend
Ltmp912:
LBB18_157:
Lloh1100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh1101:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp913:
	str	x0, [sp]
Lloh1102:
	adrp	x2, l__unnamed_cfstring_.631@PAGE
Lloh1103:
	add	x2, x2, l__unnamed_cfstring_.631@PAGEOFF
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp914:
; %bb.158:
Lloh1104:
	adrp	x8, l__unnamed_cfstring_.634@PAGE
Lloh1105:
	add	x8, x8, l__unnamed_cfstring_.634@PAGEOFF
Lloh1106:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh1107:
	adrp	x9, l__unnamed_cfstring_.637@PAGE
Lloh1108:
	add	x9, x9, l__unnamed_cfstring_.637@PAGEOFF
Lloh1109:
	adrp	x10, l__unnamed_cfstring_.252@PAGE
Lloh1110:
	add	x10, x10, l__unnamed_cfstring_.252@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh1111:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh1112:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #24]                  ; 8-byte Folded Reload
	str	x10, [sp, #1296]
	str	x9, [sp, #1304]
Lloh1113:
	adrp	x9, l__unnamed_cfstring_.640@PAGE
Lloh1114:
	add	x9, x9, l__unnamed_cfstring_.640@PAGEOFF
	stp	x8, x9, [x29, #-232]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp915:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp916:
; %bb.159:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	str	x8, [sp, #1312]
Lloh1115:
	adrp	x8, l__unnamed_cfstring_.643@PAGE
Lloh1116:
	add	x8, x8, l__unnamed_cfstring_.643@PAGEOFF
	stur	x8, [x29, #-216]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp917:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp918:
; %bb.160:
	mov	x22, x0
	str	x0, [sp, #1320]
Lloh1117:
	adrp	x8, l__unnamed_cfstring_.646@PAGE
Lloh1118:
	add	x8, x8, l__unnamed_cfstring_.646@PAGEOFF
	stur	x8, [x29, #-208]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp919:
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp920:
; %bb.161:
	mov	x27, x0
	str	x0, [sp, #1328]
Lloh1119:
	adrp	x8, l__unnamed_cfstring_.649@PAGE
Lloh1120:
	add	x8, x8, l__unnamed_cfstring_.649@PAGEOFF
	stur	x8, [x29, #-200]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp921:
	mov	x1, x24
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp922:
; %bb.162:
	mov	x28, x0
Lloh1121:
	adrp	x8, l__unnamed_cfstring_.652@PAGE
Lloh1122:
	add	x8, x8, l__unnamed_cfstring_.652@PAGEOFF
Lloh1123:
	adrp	x9, l__unnamed_cfstring_.357@PAGE
Lloh1124:
	add	x9, x9, l__unnamed_cfstring_.357@PAGEOFF
	ldr	x10, [sp, #8]                   ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh1125:
	adrp	x10, l__unnamed_cfstring_.655@PAGE
Lloh1126:
	add	x10, x10, l__unnamed_cfstring_.655@PAGEOFF
	str	x0, [sp, #1336]
	str	x9, [sp, #1344]
	stp	x8, x10, [x29, #-192]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp923:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp924:
; %bb.163:
	mov	x24, x0
Lloh1127:
	adrp	x8, l__unnamed_cfstring_.658@PAGE
Lloh1128:
	add	x8, x8, l__unnamed_cfstring_.658@PAGEOFF
	str	x0, [sp, #1352]
	stur	x8, [x29, #-176]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh1129:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh1130:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
Ltmp925:
	bl	_objc_msgSend
Ltmp926:
; %bb.164:
	mov	x2, x0
Lloh1131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.662@PAGE
Lloh1132:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.662@PAGEOFF]
Ltmp927:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp928:
; %bb.165:
	mov	x21, x0
	str	x0, [sp, #1360]
Lloh1133:
	adrp	x8, l__unnamed_cfstring_.665@PAGE
Lloh1134:
	add	x8, x8, l__unnamed_cfstring_.665@PAGEOFF
	stur	x8, [x29, #-168]
Lloh1135:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1136:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1137:
	adrp	x8, _gWebViewRemote@PAGE
Lloh1138:
	ldr	x8, [x8, _gWebViewRemote@PAGEOFF]
Ltmp929:
	str	x8, [sp]
Lloh1139:
	adrp	x2, l__unnamed_cfstring_.631@PAGE
Lloh1140:
	add	x2, x2, l__unnamed_cfstring_.631@PAGEOFF
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp930:
; %bb.166:
	mov	x19, x0
	str	x0, [sp, #1368]
Lloh1141:
	adrp	x8, l__unnamed_cfstring_.668@PAGE
Lloh1142:
	add	x8, x8, l__unnamed_cfstring_.668@PAGEOFF
	stur	x8, [x29, #-160]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [x23, _gBounds.2@PAGEOFF]
Ltmp931:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp932:
; %bb.167:
	mov	x23, x0
	str	x0, [sp, #1376]
Lloh1143:
	adrp	x8, l__unnamed_cfstring_.671@PAGE
Lloh1144:
	add	x8, x8, l__unnamed_cfstring_.671@PAGEOFF
	stur	x8, [x29, #-152]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh1145:
	adrp	x8, _gBounds.3@PAGE
Lloh1146:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp933:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp934:
; %bb.168:
	mov	x25, x0
	str	x0, [sp, #1384]
Lloh1147:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1148:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp935:
	add	x2, sp, #1296
	sub	x3, x29, #240
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp936:
; %bb.169:
Ltmp938:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
Ltmp939:
; %bb.170:
Ltmp940:
	mov	x0, x23
	bl	_objc_release
Ltmp941:
; %bb.171:
Ltmp942:
	mov	x0, x19
	bl	_objc_release
Ltmp943:
; %bb.172:
Ltmp944:
	mov	x0, x21
	bl	_objc_release
Ltmp945:
; %bb.173:
Ltmp946:
	mov	x0, x24
	bl	_objc_release
Ltmp947:
; %bb.174:
Ltmp948:
	mov	x0, x28
	bl	_objc_release
Ltmp949:
; %bb.175:
Ltmp950:
	mov	x0, x27
	bl	_objc_release
Ltmp951:
; %bb.176:
Ltmp952:
	mov	x0, x22
	bl	_objc_release
Ltmp953:
; %bb.177:
Ltmp954:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp955:
; %bb.178:
Ltmp956:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp957:
; %bb.179:
Ltmp958:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp959:
; %bb.180:
Ltmp960:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp961:
LBB18_181:
	fcmp	d11, #0.0
	cset	w19, gt
	str	x26, [sp, #1288]
Lloh1149:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh1150:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp962:
	add	x2, sp, #1040
	add	x3, sp, #784
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #32                         ; =0x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp963:
; %bb.182:
Ltmp964:
	mov	x20, x0
	mov	x0, x26
	bl	_objc_release
Ltmp965:
; %bb.183:
Ltmp966:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp967:
; %bb.184:
Ltmp968:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp969:
; %bb.185:
Ltmp970:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp971:
; %bb.186:
Ltmp972:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp973:
; %bb.187:
Ltmp974:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp975:
; %bb.188:
Ltmp976:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp977:
; %bb.189:
Ltmp978:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp979:
; %bb.190:
Ltmp980:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp981:
; %bb.191:
Ltmp982:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp983:
; %bb.192:
Ltmp984:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp985:
; %bb.193:
Ltmp986:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp987:
; %bb.194:
	cbz	w19, LBB18_196
; %bb.195:
Ltmp988:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp989:
LBB18_196:
	fcmp	d10, #0.0
	cset	w19, gt
Ltmp990:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp991:
; %bb.197:
Ltmp992:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp993:
; %bb.198:
Ltmp994:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp995:
; %bb.199:
Ltmp996:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp997:
; %bb.200:
	cbz	w19, LBB18_202
; %bb.201:
Ltmp998:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp999:
LBB18_202:
	fcmp	d9, #0.0
	b.le	LBB18_204
; %bb.203:
Ltmp1000:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1001:
LBB18_204:
Ltmp1002:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1003:
; %bb.205:
Ltmp1004:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1005:
; %bb.206:
Ltmp1006:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1007:
; %bb.207:
Ltmp1008:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1009:
; %bb.208:
Ltmp1010:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1011:
; %bb.209:
Ltmp1012:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1013:
; %bb.210:
Ltmp1014:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1015:
; %bb.211:
Ltmp1016:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1017:
; %bb.212:
Ltmp1018:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1019:
; %bb.213:
Ltmp1020:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1021:
; %bb.214:
Ltmp1022:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1023:
; %bb.215:
Ltmp1024:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1025:
; %bb.216:
Ltmp1026:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1027:
; %bb.217:
Ltmp1028:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1029:
; %bb.218:
Ltmp1030:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1031:
; %bb.219:
Ltmp1032:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1033:
; %bb.220:
Ltmp1034:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1035:
; %bb.221:
Ltmp1036:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1037:
; %bb.222:
Ltmp1038:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1039:
; %bb.223:
Ltmp1040:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1041:
; %bb.224:
Ltmp1042:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1043:
; %bb.225:
Ltmp1044:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1045:
; %bb.226:
Ltmp1046:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1047:
; %bb.227:
Ltmp1048:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1049:
; %bb.228:
Ltmp1050:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1051:
; %bb.229:
Ltmp1052:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1053:
; %bb.230:
Ltmp1054:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1055:
; %bb.231:
	ldur	x8, [x29, #-136]
Lloh1151:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1152:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1153:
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
	tbz	x16, #62, Ltmp1269
	brk	#0xc471
Ltmp1269:
	b	_objc_autoreleaseReturnValue
LBB18_233:
	bl	___stack_chk_fail
LBB18_234:
Ltmp901:
	b	LBB18_241
LBB18_235:
Ltmp898:
	b	LBB18_241
LBB18_236:
Ltmp699:
	cmp	w1, #1
	b.ne	LBB18_244
; %bb.237:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB18_87
LBB18_238:
Ltmp908:
	cmp	w1, #1
	b.ne	LBB18_241
; %bb.239:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w28, #1                         ; =0x1
	b	LBB18_155
LBB18_240:
Ltmp937:
LBB18_241:
	cmp	w1, #1
	b.ne	LBB18_244
; %bb.242:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh1154:
	adrp	x26, ___NSDictionary0__struct@GOTPAGE
Lloh1155:
	ldr	x26, [x26, ___NSDictionary0__struct@GOTPAGEOFF]
	b	LBB18_181
LBB18_243:
Ltmp1056:
LBB18_244:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh787, Lloh788
	.loh AdrpLdrGotLdr	Lloh784, Lloh785, Lloh786
	.loh AdrpLdr	Lloh789, Lloh790
	.loh AdrpLdr	Lloh791, Lloh792
	.loh AdrpLdr	Lloh793, Lloh794
	.loh AdrpAdd	Lloh795, Lloh796
	.loh AdrpAdrp	Lloh797, Lloh799
	.loh AdrpLdr	Lloh797, Lloh798
	.loh AdrpLdr	Lloh807, Lloh808
	.loh AdrpAdd	Lloh805, Lloh806
	.loh AdrpLdr	Lloh803, Lloh804
	.loh AdrpAdrp	Lloh802, Lloh803
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpLdr	Lloh823, Lloh824
	.loh AdrpLdr	Lloh821, Lloh822
	.loh AdrpAdrp	Lloh819, Lloh821
	.loh AdrpLdr	Lloh819, Lloh820
	.loh AdrpAdrp	Lloh817, Lloh819
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpLdr	Lloh815, Lloh816
	.loh AdrpAdrp	Lloh813, Lloh815
	.loh AdrpLdr	Lloh813, Lloh814
	.loh AdrpAdrp	Lloh811, Lloh813
	.loh AdrpLdr	Lloh811, Lloh812
	.loh AdrpAdrp	Lloh809, Lloh811
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpLdr	Lloh827, Lloh828
	.loh AdrpAdd	Lloh829, Lloh830
	.loh AdrpAdd	Lloh831, Lloh832
	.loh AdrpAdd	Lloh833, Lloh834
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpAdd	Lloh837, Lloh838
	.loh AdrpAdd	Lloh839, Lloh840
	.loh AdrpAdd	Lloh841, Lloh842
	.loh AdrpAdd	Lloh843, Lloh844
	.loh AdrpAdd	Lloh845, Lloh846
	.loh AdrpAdd	Lloh847, Lloh848
	.loh AdrpAdd	Lloh849, Lloh850
	.loh AdrpAdd	Lloh851, Lloh852
	.loh AdrpAdd	Lloh853, Lloh854
	.loh AdrpLdr	Lloh858, Lloh859
	.loh AdrpAdrp	Lloh857, Lloh858
	.loh AdrpAdd	Lloh855, Lloh856
	.loh AdrpAdd	Lloh860, Lloh861
	.loh AdrpAdd	Lloh862, Lloh863
	.loh AdrpLdr	Lloh868, Lloh869
	.loh AdrpAdrp	Lloh866, Lloh868
	.loh AdrpLdr	Lloh866, Lloh867
	.loh AdrpAdd	Lloh864, Lloh865
	.loh AdrpLdr	Lloh888, Lloh889
	.loh AdrpAdrp	Lloh886, Lloh888
	.loh AdrpLdr	Lloh886, Lloh887
	.loh AdrpLdr	Lloh884, Lloh885
	.loh AdrpAdd	Lloh882, Lloh883
	.loh AdrpAdd	Lloh880, Lloh881
	.loh AdrpLdr	Lloh878, Lloh879
	.loh AdrpAdd	Lloh876, Lloh877
	.loh AdrpAdd	Lloh874, Lloh875
	.loh AdrpAdd	Lloh872, Lloh873
	.loh AdrpAdd	Lloh870, Lloh871
	.loh AdrpLdr	Lloh892, Lloh893
	.loh AdrpAdd	Lloh890, Lloh891
	.loh AdrpLdr	Lloh896, Lloh897
	.loh AdrpAdd	Lloh894, Lloh895
	.loh AdrpAdd	Lloh898, Lloh899
	.loh AdrpLdr	Lloh906, Lloh907
	.loh AdrpAdrp	Lloh904, Lloh906
	.loh AdrpLdr	Lloh904, Lloh905
	.loh AdrpAdd	Lloh902, Lloh903
	.loh AdrpAdd	Lloh900, Lloh901
	.loh AdrpLdr	Lloh910, Lloh911
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpLdr	Lloh914, Lloh915
	.loh AdrpAdd	Lloh912, Lloh913
	.loh AdrpAdd	Lloh916, Lloh917
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpLdr	Lloh922, Lloh923
	.loh AdrpAdrp	Lloh920, Lloh922
	.loh AdrpLdr	Lloh920, Lloh921
	.loh AdrpAdd	Lloh918, Lloh919
	.loh AdrpLdr	Lloh928, Lloh929
	.loh AdrpAdrp	Lloh926, Lloh928
	.loh AdrpLdr	Lloh926, Lloh927
	.loh AdrpLdr	Lloh932, Lloh933
	.loh AdrpAdd	Lloh930, Lloh931
	.loh AdrpLdr	Lloh936, Lloh937
	.loh AdrpAdd	Lloh934, Lloh935
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpAdd	Lloh938, Lloh939
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpAdd	Lloh944, Lloh945
	.loh AdrpAdd	Lloh942, Lloh943
	.loh AdrpLdr	Lloh950, Lloh951
	.loh AdrpAdd	Lloh948, Lloh949
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpAdd	Lloh952, Lloh953
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpAdd	Lloh956, Lloh957
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpAdd	Lloh960, Lloh961
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpAdrp	Lloh972, Lloh974
	.loh AdrpLdr	Lloh972, Lloh973
	.loh AdrpAdd	Lloh970, Lloh971
	.loh AdrpLdr	Lloh978, Lloh979
	.loh AdrpAdd	Lloh976, Lloh977
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpAdd	Lloh980, Lloh981
	.loh AdrpLdr	Lloh986, Lloh987
	.loh AdrpAdd	Lloh984, Lloh985
	.loh AdrpLdr	Lloh990, Lloh991
	.loh AdrpAdd	Lloh988, Lloh989
	.loh AdrpLdr	Lloh992, Lloh993
	.loh AdrpAdd	Lloh994, Lloh995
	.loh AdrpLdr	Lloh998, Lloh999
	.loh AdrpAdd	Lloh996, Lloh997
	.loh AdrpLdr	Lloh1000, Lloh1001
	.loh AdrpAdd	Lloh1002, Lloh1003
	.loh AdrpAdd	Lloh1008, Lloh1009
	.loh AdrpLdr	Lloh1006, Lloh1007
	.loh AdrpAdd	Lloh1004, Lloh1005
	.loh AdrpLdr	Lloh1012, Lloh1013
	.loh AdrpAdd	Lloh1010, Lloh1011
	.loh AdrpLdr	Lloh1016, Lloh1017
	.loh AdrpAdd	Lloh1014, Lloh1015
	.loh AdrpLdr	Lloh1030, Lloh1031
	.loh AdrpAdrp	Lloh1028, Lloh1030
	.loh AdrpLdr	Lloh1028, Lloh1029
	.loh AdrpAdd	Lloh1026, Lloh1027
	.loh AdrpAdd	Lloh1024, Lloh1025
	.loh AdrpAdd	Lloh1022, Lloh1023
	.loh AdrpAdd	Lloh1020, Lloh1021
	.loh AdrpAdd	Lloh1018, Lloh1019
	.loh AdrpLdr	Lloh1034, Lloh1035
	.loh AdrpAdd	Lloh1032, Lloh1033
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpAdd	Lloh1038, Lloh1039
	.loh AdrpAdd	Lloh1046, Lloh1047
	.loh AdrpAdd	Lloh1044, Lloh1045
	.loh AdrpLdr	Lloh1042, Lloh1043
	.loh AdrpAdd	Lloh1040, Lloh1041
	.loh AdrpLdr	Lloh1050, Lloh1051
	.loh AdrpAdd	Lloh1048, Lloh1049
	.loh AdrpAdd	Lloh1052, Lloh1053
	.loh AdrpAdd	Lloh1054, Lloh1055
	.loh AdrpLdr	Lloh1058, Lloh1059
	.loh AdrpAdd	Lloh1056, Lloh1057
	.loh AdrpLdr	Lloh1062, Lloh1063
	.loh AdrpAdd	Lloh1060, Lloh1061
	.loh AdrpLdr	Lloh1066, Lloh1067
	.loh AdrpAdd	Lloh1064, Lloh1065
	.loh AdrpLdr	Lloh1070, Lloh1071
	.loh AdrpAdd	Lloh1068, Lloh1069
	.loh AdrpLdr	Lloh1074, Lloh1075
	.loh AdrpAdd	Lloh1072, Lloh1073
	.loh AdrpAdd	Lloh1076, Lloh1077
	.loh AdrpAdd	Lloh1078, Lloh1079
	.loh AdrpAdd	Lloh1080, Lloh1081
	.loh AdrpAdd	Lloh1082, Lloh1083
	.loh AdrpLdr	Lloh1084, Lloh1085
	.loh AdrpLdrGot	Lloh1088, Lloh1089
	.loh AdrpAdd	Lloh1086, Lloh1087
	.loh AdrpLdr	Lloh1090, Lloh1091
	.loh AdrpLdr	Lloh1092, Lloh1093
	.loh AdrpLdr	Lloh1096, Lloh1097
	.loh AdrpAdd	Lloh1094, Lloh1095
	.loh AdrpLdr	Lloh1098, Lloh1099
	.loh AdrpAdd	Lloh1102, Lloh1103
	.loh AdrpLdr	Lloh1100, Lloh1101
	.loh AdrpAdd	Lloh1113, Lloh1114
	.loh AdrpLdr	Lloh1111, Lloh1112
	.loh AdrpAdd	Lloh1109, Lloh1110
	.loh AdrpAdd	Lloh1107, Lloh1108
	.loh AdrpAdrp	Lloh1106, Lloh1107
	.loh AdrpAdd	Lloh1104, Lloh1105
	.loh AdrpAdd	Lloh1115, Lloh1116
	.loh AdrpAdd	Lloh1117, Lloh1118
	.loh AdrpAdd	Lloh1119, Lloh1120
	.loh AdrpAdd	Lloh1125, Lloh1126
	.loh AdrpAdd	Lloh1123, Lloh1124
	.loh AdrpAdd	Lloh1121, Lloh1122
	.loh AdrpLdr	Lloh1129, Lloh1130
	.loh AdrpAdd	Lloh1127, Lloh1128
	.loh AdrpLdr	Lloh1131, Lloh1132
	.loh AdrpAdd	Lloh1139, Lloh1140
	.loh AdrpLdr	Lloh1137, Lloh1138
	.loh AdrpAdrp	Lloh1135, Lloh1137
	.loh AdrpLdr	Lloh1135, Lloh1136
	.loh AdrpAdd	Lloh1133, Lloh1134
	.loh AdrpAdd	Lloh1141, Lloh1142
	.loh AdrpLdr	Lloh1145, Lloh1146
	.loh AdrpAdd	Lloh1143, Lloh1144
	.loh AdrpLdr	Lloh1147, Lloh1148
	.loh AdrpLdr	Lloh1149, Lloh1150
	.loh AdrpLdrGotLdr	Lloh1151, Lloh1152, Lloh1153
	.loh AdrpLdrGot	Lloh1154, Lloh1155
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
	.uleb128 Ltmp697-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp698-Ltmp697                ;   Call between Ltmp697 and Ltmp698
	.uleb128 Ltmp699-Lfunc_begin10          ;     jumps to Ltmp699
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp698-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp700-Ltmp698                ;   Call between Ltmp698 and Ltmp700
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp700-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp895-Ltmp700                ;   Call between Ltmp700 and Ltmp895
	.uleb128 Ltmp1056-Lfunc_begin10         ;     jumps to Ltmp1056
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp896-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp897-Ltmp896                ;   Call between Ltmp896 and Ltmp897
	.uleb128 Ltmp898-Lfunc_begin10          ;     jumps to Ltmp898
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp899-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp900-Ltmp899                ;   Call between Ltmp899 and Ltmp900
	.uleb128 Ltmp901-Lfunc_begin10          ;     jumps to Ltmp901
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp900-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp902-Ltmp900                ;   Call between Ltmp900 and Ltmp902
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp902-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp907-Ltmp902                ;   Call between Ltmp902 and Ltmp907
	.uleb128 Ltmp908-Lfunc_begin10          ;     jumps to Ltmp908
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp909-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp910-Ltmp909                ;   Call between Ltmp909 and Ltmp910
	.uleb128 Ltmp1056-Lfunc_begin10         ;     jumps to Ltmp1056
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp911-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp936-Ltmp911                ;   Call between Ltmp911 and Ltmp936
	.uleb128 Ltmp937-Lfunc_begin10          ;     jumps to Ltmp937
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp938-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp1055-Ltmp938               ;   Call between Ltmp938 and Ltmp1055
	.uleb128 Ltmp1056-Lfunc_begin10         ;     jumps to Ltmp1056
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1055-Lfunc_begin10         ; >> Call Site 11 <<
	.uleb128 Lfunc_end10-Ltmp1055           ;   Call between Ltmp1055 and Lfunc_end10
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
Ltmp1270:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1270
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
Lloh1156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh1158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh1159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB19_2
; %bb.1:
	str	x19, [sp]
Lloh1160:
	adrp	x0, l__unnamed_cfstring_.292@PAGE
Lloh1161:
	add	x0, x0, l__unnamed_cfstring_.292@PAGEOFF
	bl	_rl_log
LBB19_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1271
	brk	#0xc471
Ltmp1271:
	b	_objc_release
	.loh AdrpLdr	Lloh1158, Lloh1159
	.loh AdrpLdr	Lloh1156, Lloh1157
	.loh AdrpAdd	Lloh1160, Lloh1161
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
Lloh1162:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1163:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1164:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh1165:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGE
Lloh1166:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Lloh1167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh1168:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
Ltmp1057:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1058:
; %bb.1:
Ltmp1059:
	mov	x19, x0
Lloh1169:
	adrp	x0, l__unnamed_cfstring_.298@PAGE
Lloh1170:
	add	x0, x0, l__unnamed_cfstring_.298@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1060:
; %bb.2:
Ltmp1061:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1062:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.308@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB20_26
; %bb.4:
Ltmp1064:
Lloh1171:
	adrp	x0, l__unnamed_cfstring_.298@PAGE
Lloh1172:
	add	x0, x0, l__unnamed_cfstring_.298@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1065:
; %bb.5:
	mov	x2, x0
Lloh1173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh1174:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
Ltmp1066:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1067:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1069:
Lloh1175:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh1176:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1070:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB20_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh1177:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh1178:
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
Ltmp1072:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1073:
LBB20_12:                               ;   in Loop: Header=BB20_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1075:
	bl	_NSSelectorFromString
Ltmp1076:
; %bb.13:                               ;   in Loop: Header=BB20_10 Depth=2
	cbz	x28, LBB20_21
; %bb.14:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1077:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1078:
; %bb.15:                               ;   in Loop: Header=BB20_10 Depth=2
	tbz	w0, #0, LBB20_21
; %bb.16:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1080:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1081:
; %bb.17:                               ;   in Loop: Header=BB20_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.309@PAGEOFF]
Ltmp1082:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1083:
; %bb.18:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1084:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1085:
; %bb.19:                               ;   in Loop: Header=BB20_10 Depth=2
	tbnz	w0, #0, LBB20_50
; %bb.20:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp1087:
	mov	x0, x21
	bl	_objc_release
Ltmp1088:
LBB20_21:                               ;   in Loop: Header=BB20_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB20_10
; %bb.22:                               ;   in Loop: Header=BB20_9 Depth=1
Ltmp1089:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1090:
; %bb.23:                               ;   in Loop: Header=BB20_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB20_9
LBB20_24:
Ltmp1092:
	mov	x0, x28
	bl	_objc_release
Ltmp1093:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB20_26:
Ltmp1094:
Lloh1179:
	adrp	x0, l__unnamed_cfstring_.312@PAGE
Lloh1180:
	add	x0, x0, l__unnamed_cfstring_.312@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1095:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh1181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh1182:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
Ltmp1097:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1098:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1099:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1100:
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
Lloh1183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh1184:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
LBB20_32:                               ;   Parent Loop BB20_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB20_34
; %bb.33:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp1102:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1103:
LBB20_34:                               ;   in Loop: Header=BB20_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.309@PAGEOFF]
Ltmp1104:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1105:
; %bb.35:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp1106:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1107:
; %bb.36:                               ;   in Loop: Header=BB20_32 Depth=2
	tbz	w0, #0, LBB20_45
; %bb.37:                               ;   in Loop: Header=BB20_32 Depth=2
	cbz	x22, LBB20_40
; %bb.38:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp1109:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1110:
; %bb.39:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	x27, x0
	b	LBB20_41
LBB20_40:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB20_41:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp1111:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1112:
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
Ltmp1114:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1115:
; %bb.44:                               ;   in Loop: Header=BB20_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB20_45:                               ;   in Loop: Header=BB20_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB20_32
; %bb.46:                               ;   in Loop: Header=BB20_31 Depth=1
Ltmp1116:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1117:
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
Ltmp1119:
	mov	x0, x28
	bl	_objc_release
Ltmp1120:
; %bb.51:
Ltmp1121:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1122:
LBB20_52:
	ldur	x8, [x29, #-96]
Lloh1185:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1186:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1187:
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
	tbz	x16, #62, Ltmp1272
	brk	#0xc471
Ltmp1272:
	b	_objc_autoreleaseReturnValue
LBB20_54:
	bl	___stack_chk_fail
LBB20_55:
Ltmp1071:
	b	LBB20_69
LBB20_56:
Ltmp1096:
	b	LBB20_69
LBB20_57:
Ltmp1091:
	b	LBB20_69
LBB20_58:
Ltmp1068:
	b	LBB20_69
LBB20_59:
Ltmp1101:
	b	LBB20_69
LBB20_60:
Ltmp1063:
	b	LBB20_69
LBB20_61:
Ltmp1118:
	b	LBB20_69
LBB20_62:
Ltmp1074:
	b	LBB20_69
LBB20_63:
Ltmp1086:
	b	LBB20_69
LBB20_64:
Ltmp1079:
	b	LBB20_69
LBB20_65:
Ltmp1123:
LBB20_66:
	bl	__Unwind_Resume
LBB20_67:
Ltmp1113:
	b	LBB20_69
LBB20_68:
Ltmp1108:
LBB20_69:
	cmp	w1, #1
	b.ne	LBB20_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB20_52
	.loh AdrpLdr	Lloh1167, Lloh1168
	.loh AdrpAdrp	Lloh1165, Lloh1167
	.loh AdrpLdr	Lloh1165, Lloh1166
	.loh AdrpLdrGotLdr	Lloh1162, Lloh1163, Lloh1164
	.loh AdrpAdd	Lloh1169, Lloh1170
	.loh AdrpAdd	Lloh1171, Lloh1172
	.loh AdrpLdr	Lloh1173, Lloh1174
	.loh AdrpAdd	Lloh1175, Lloh1176
	.loh AdrpAdd	Lloh1177, Lloh1178
	.loh AdrpAdd	Lloh1179, Lloh1180
	.loh AdrpLdr	Lloh1181, Lloh1182
	.loh AdrpLdr	Lloh1183, Lloh1184
	.loh AdrpLdrGotLdr	Lloh1185, Lloh1186, Lloh1187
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
	.uleb128 Ltmp1057-Lfunc_begin11         ; >> Call Site 1 <<
	.uleb128 Ltmp1062-Ltmp1057              ;   Call between Ltmp1057 and Ltmp1062
	.uleb128 Ltmp1063-Lfunc_begin11         ;     jumps to Ltmp1063
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1064-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1067-Ltmp1064              ;   Call between Ltmp1064 and Ltmp1067
	.uleb128 Ltmp1068-Lfunc_begin11         ;     jumps to Ltmp1068
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1069-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1070-Ltmp1069              ;   Call between Ltmp1069 and Ltmp1070
	.uleb128 Ltmp1071-Lfunc_begin11         ;     jumps to Ltmp1071
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1072-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Ltmp1073-Ltmp1072              ;   Call between Ltmp1072 and Ltmp1073
	.uleb128 Ltmp1074-Lfunc_begin11         ;     jumps to Ltmp1074
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1075-Lfunc_begin11         ; >> Call Site 5 <<
	.uleb128 Ltmp1078-Ltmp1075              ;   Call between Ltmp1075 and Ltmp1078
	.uleb128 Ltmp1079-Lfunc_begin11         ;     jumps to Ltmp1079
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1080-Lfunc_begin11         ; >> Call Site 6 <<
	.uleb128 Ltmp1085-Ltmp1080              ;   Call between Ltmp1080 and Ltmp1085
	.uleb128 Ltmp1086-Lfunc_begin11         ;     jumps to Ltmp1086
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1087-Lfunc_begin11         ; >> Call Site 7 <<
	.uleb128 Ltmp1088-Ltmp1087              ;   Call between Ltmp1087 and Ltmp1088
	.uleb128 Ltmp1123-Lfunc_begin11         ;     jumps to Ltmp1123
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1089-Lfunc_begin11         ; >> Call Site 8 <<
	.uleb128 Ltmp1090-Ltmp1089              ;   Call between Ltmp1089 and Ltmp1090
	.uleb128 Ltmp1091-Lfunc_begin11         ;     jumps to Ltmp1091
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1092-Lfunc_begin11         ; >> Call Site 9 <<
	.uleb128 Ltmp1093-Ltmp1092              ;   Call between Ltmp1092 and Ltmp1093
	.uleb128 Ltmp1123-Lfunc_begin11         ;     jumps to Ltmp1123
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1094-Lfunc_begin11         ; >> Call Site 10 <<
	.uleb128 Ltmp1095-Ltmp1094              ;   Call between Ltmp1094 and Ltmp1095
	.uleb128 Ltmp1096-Lfunc_begin11         ;     jumps to Ltmp1096
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1097-Lfunc_begin11         ; >> Call Site 11 <<
	.uleb128 Ltmp1100-Ltmp1097              ;   Call between Ltmp1097 and Ltmp1100
	.uleb128 Ltmp1101-Lfunc_begin11         ;     jumps to Ltmp1101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1102-Lfunc_begin11         ; >> Call Site 12 <<
	.uleb128 Ltmp1107-Ltmp1102              ;   Call between Ltmp1102 and Ltmp1107
	.uleb128 Ltmp1108-Lfunc_begin11         ;     jumps to Ltmp1108
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1109-Lfunc_begin11         ; >> Call Site 13 <<
	.uleb128 Ltmp1112-Ltmp1109              ;   Call between Ltmp1109 and Ltmp1112
	.uleb128 Ltmp1113-Lfunc_begin11         ;     jumps to Ltmp1113
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1112-Lfunc_begin11         ; >> Call Site 14 <<
	.uleb128 Ltmp1114-Ltmp1112              ;   Call between Ltmp1112 and Ltmp1114
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1114-Lfunc_begin11         ; >> Call Site 15 <<
	.uleb128 Ltmp1115-Ltmp1114              ;   Call between Ltmp1114 and Ltmp1115
	.uleb128 Ltmp1123-Lfunc_begin11         ;     jumps to Ltmp1123
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1116-Lfunc_begin11         ; >> Call Site 16 <<
	.uleb128 Ltmp1117-Ltmp1116              ;   Call between Ltmp1116 and Ltmp1117
	.uleb128 Ltmp1118-Lfunc_begin11         ;     jumps to Ltmp1118
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1119-Lfunc_begin11         ; >> Call Site 17 <<
	.uleb128 Ltmp1122-Ltmp1119              ;   Call between Ltmp1119 and Ltmp1122
	.uleb128 Ltmp1123-Lfunc_begin11         ;     jumps to Ltmp1123
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1122-Lfunc_begin11         ; >> Call Site 18 <<
	.uleb128 Lfunc_end11-Ltmp1122           ;   Call between Ltmp1122 and Lfunc_end11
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
Ltmp1273:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1273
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
Lloh1188:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1189:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1190:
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
Lloh1191:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGE
Lloh1192:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.329@PAGEOFF]
Lloh1193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh1194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp1124:
Lloh1195:
	adrp	x8, l__unnamed_cfstring_.335@PAGE
Lloh1196:
	add	x8, x8, l__unnamed_cfstring_.335@PAGEOFF
	stp	x8, xzr, [sp]
Lloh1197:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh1198:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1125:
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
Lloh1199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1200:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp1127:
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp1128:
; %bb.5:
	mov	x21, x0
Lloh1201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh1202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1129:
	add	x2, sp, #112
	add	x3, sp, #304
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1130:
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
Lloh1203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh1204:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
Lloh1205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh1206:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
LBB21_9:                                ;   Parent Loop BB21_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB21_11
; %bb.10:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1131:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1132:
LBB21_11:                               ;   in Loop: Header=BB21_9 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x22, lsl #3
	ldr	x28, [x8]
Ltmp1133:
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp1134:
; %bb.12:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1135:
	mov	x0, x28
	mov	x1, x26
	bl	_objc_msgSend
Ltmp1136:
; %bb.13:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1137:
	mov	x20, x0
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1138:
; %bb.14:                               ;   in Loop: Header=BB21_9 Depth=2
	mov	x21, x0
	cbz	x0, LBB21_20
; %bb.15:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1139:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
Ltmp1140:
; %bb.16:                               ;   in Loop: Header=BB21_9 Depth=2
	mov	x25, x0
	cmp	x20, #0
	ccmp	x0, #0, #4, ne
	b.eq	LBB21_20
; %bb.17:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1141:
	mov	x0, x20
	bl	_rl_sel
Ltmp1142:
; %bb.18:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1143:
	str	x0, [sp]
	mov	x0, x25
Lloh1207:
	adrp	x1, l_.str.342@PAGE
Lloh1208:
	add	x1, x1, l_.str.342@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1144:
; %bb.19:                               ;   in Loop: Header=BB21_9 Depth=2
	tbnz	w0, #0, LBB21_22
LBB21_20:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1161:
	mov	x0, x21
	bl	_objc_release
Ltmp1162:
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
Ltmp1145:
	mov	x0, x20
	bl	_rl_sel
Ltmp1146:
; %bb.23:                               ;   in Loop: Header=BB21_9 Depth=2
	str	x0, [sp, #664]
	str	s9, [sp, #736]
	str	s8, [sp, #752]
	str	s8, [sp, #768]
Ltmp1147:
Lloh1209:
	adrp	x0, l_.str.346@PAGE
Lloh1210:
	add	x0, x0, l_.str.346@PAGEOFF
	bl	_pump_fn
Ltmp1148:
; %bb.24:                               ;   in Loop: Header=BB21_9 Depth=2
Ltmp1149:
	add	x1, sp, #656
	add	x3, sp, #432
	mov	w2, #224                        ; =0xe0
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
Ltmp1150:
; %bb.25:                               ;   in Loop: Header=BB21_9 Depth=2
	cmp	w0, #0
	cset	w20, eq
Ltmp1152:
	mov	x0, x21
	bl	_objc_release
Ltmp1153:
; %bb.26:                               ;   in Loop: Header=BB21_9 Depth=2
	cbnz	w20, LBB21_53
	b	LBB21_21
LBB21_27:                               ;   in Loop: Header=BB21_8 Depth=1
Ltmp1163:
	add	x2, sp, #112
	add	x3, sp, #304
	ldp	x1, x0, [sp, #24]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1164:
; %bb.28:                               ;   in Loop: Header=BB21_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB21_8
LBB21_29:
Ltmp1166:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1167:
; %bb.30:
Ltmp1168:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1169:
; %bb.31:
	mov	x22, x0
	cbz	x0, LBB21_52
; %bb.32:
Lloh1211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh1212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp1171:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp1172:
; %bb.33:
	mov	x23, x0
	cbz	x0, LBB21_52
; %bb.34:
	adrp	x19, _gHighRefreshSetCandidate@PAGE
	ldr	x0, [x19, _gHighRefreshSetCandidate@PAGEOFF]
Lloh1213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh1214:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
Ltmp1173:
	bl	_objc_msgSend
Ltmp1174:
; %bb.35:
	cbz	x0, LBB21_52
; %bb.36:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #80]
	stp	q0, q0, [sp, #48]
	ldr	x0, [x19, _gHighRefreshSetCandidate@PAGEOFF]
Ltmp1176:
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1177:
; %bb.37:
Ltmp1178:
	mov	x21, x0
	add	x2, sp, #48
	add	x3, sp, #176
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1179:
; %bb.38:
	mov	x27, x0
	cbz	x0, LBB21_51
; %bb.39:
	ldr	x8, [sp, #64]
	ldr	x19, [x8]
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh1215:
	adrp	x26, l_.str.342@PAGE
Lloh1216:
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
Ltmp1180:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1181:
LBB21_43:                               ;   in Loop: Header=BB21_41 Depth=2
	ldr	x8, [sp, #56]
	add	x8, x8, x28, lsl #3
	ldr	x25, [x8]
Ltmp1182:
	mov	x0, x25
	bl	_objc_retainAutorelease
Ltmp1183:
; %bb.44:                               ;   in Loop: Header=BB21_41 Depth=2
Ltmp1184:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1185:
; %bb.45:                               ;   in Loop: Header=BB21_41 Depth=2
Ltmp1186:
	bl	_rl_sel
Ltmp1187:
; %bb.46:                               ;   in Loop: Header=BB21_41 Depth=2
Ltmp1188:
	str	x0, [sp]
	mov	x0, x23
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1189:
; %bb.47:                               ;   in Loop: Header=BB21_41 Depth=2
	tbnz	w0, #0, LBB21_59
; %bb.48:                               ;   in Loop: Header=BB21_41 Depth=2
	add	x28, x28, #1
	cmp	x27, x28
	b.ne	LBB21_41
; %bb.49:                               ;   in Loop: Header=BB21_40 Depth=1
Ltmp1212:
	add	x2, sp, #48
	add	x3, sp, #176
	mov	x0, x21
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1213:
; %bb.50:                               ;   in Loop: Header=BB21_40 Depth=1
	mov	x27, x0
	cbnz	x0, LBB21_40
LBB21_51:
Ltmp1215:
	mov	x0, x21
	bl	_objc_release
Ltmp1216:
LBB21_52:
Ltmp1217:
	mov	x0, x22
	bl	_objc_release
Ltmp1218:
	b	LBB21_56
LBB21_53:
Lloh1217:
	adrp	x8, _gPrefFpsMin@PAGE
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1218:
	adrp	x8, _gPrefFpsMax@PAGE
	str	s8, [x8, _gPrefFpsMax@PAGEOFF]
Lloh1219:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	s8, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh1220:
	adrp	x8, _gPrefFpsApplied@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gPrefFpsApplied@PAGEOFF]
Ltmp1154:
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp1155:
; %bb.54:
Ltmp1156:
	mov	x0, x28
	mov	x1, x26
	bl	_objc_msgSend
	mov	x1, x0
Ltmp1157:
	ldr	x19, [sp, #32]                  ; 8-byte Folded Reload
; %bb.55:
Lloh1221:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh1222:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
Ltmp1159:
	mov	x0, x19
	bl	_objc_release
Ltmp1160:
LBB21_56:
Ltmp1219:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1220:
; %bb.57:
	ldur	x8, [x29, #-112]
Lloh1223:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1224:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1225:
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
Ltmp1191:
	mov	x0, x25
	bl	_objc_retainAutorelease
Ltmp1192:
; %bb.60:
Ltmp1193:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
	mov	x1, x0
Ltmp1194:
; %bb.61:
Ltmp1195:
	mov	w19, #1                         ; =0x1
	str	x19, [sp]
	mov	x0, x23
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1196:
; %bb.62:
Lloh1226:
	adrp	x8, _gPrefFpsMin@PAGE
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1227:
	adrp	x8, _gPrefFpsMax@PAGE
	str	s8, [x8, _gPrefFpsMax@PAGEOFF]
Lloh1228:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	s8, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh1229:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	w19, [x8, _gPrefFpsApplied@PAGEOFF]
Ltmp1197:
	mov	x0, x25
	bl	_objc_retainAutorelease
Ltmp1198:
; %bb.63:
Ltmp1199:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
	mov	x1, x0
Ltmp1200:
; %bb.64:
Lloh1230:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh1231:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
Ltmp1201:
	mov	x0, x25
	bl	_objc_retainAutorelease
Ltmp1202:
; %bb.65:
Ltmp1203:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
Ltmp1204:
; %bb.66:
Ltmp1205:
	str	x0, [sp]
Lloh1232:
	adrp	x0, l__unnamed_cfstring_.345@PAGE
Lloh1233:
	add	x0, x0, l__unnamed_cfstring_.345@PAGEOFF
	bl	_rl_log
Ltmp1206:
; %bb.67:
Ltmp1208:
	mov	x0, x21
	bl	_objc_release
Ltmp1209:
; %bb.68:
Ltmp1210:
	mov	x0, x22
	bl	_objc_release
Ltmp1211:
	b	LBB21_56
LBB21_69:
	bl	___stack_chk_fail
LBB21_70:
Ltmp1214:
	b	LBB21_81
LBB21_71:
Ltmp1126:
	b	LBB21_81
LBB21_72:
Ltmp1170:
	b	LBB21_81
LBB21_73:
Ltmp1175:
	b	LBB21_81
LBB21_74:
Ltmp1207:
	b	LBB21_81
LBB21_75:
Ltmp1158:
	b	LBB21_81
LBB21_76:
Ltmp1165:
	b	LBB21_81
LBB21_77:
Ltmp1190:
	b	LBB21_81
LBB21_78:
Ltmp1221:
LBB21_79:
	bl	__Unwind_Resume
LBB21_80:
Ltmp1151:
LBB21_81:
	cmp	w1, #1
	b.ne	LBB21_79
; %bb.82:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB21_56
	.loh AdrpLdrGotLdr	Lloh1188, Lloh1189, Lloh1190
	.loh AdrpAdd	Lloh1197, Lloh1198
	.loh AdrpAdd	Lloh1195, Lloh1196
	.loh AdrpAdrp	Lloh1193, Lloh1195
	.loh AdrpLdr	Lloh1193, Lloh1194
	.loh AdrpAdrp	Lloh1191, Lloh1193
	.loh AdrpLdr	Lloh1191, Lloh1192
	.loh AdrpLdr	Lloh1199, Lloh1200
	.loh AdrpLdr	Lloh1201, Lloh1202
	.loh AdrpLdr	Lloh1205, Lloh1206
	.loh AdrpAdrp	Lloh1203, Lloh1205
	.loh AdrpLdr	Lloh1203, Lloh1204
	.loh AdrpAdd	Lloh1207, Lloh1208
	.loh AdrpAdd	Lloh1209, Lloh1210
	.loh AdrpLdr	Lloh1211, Lloh1212
	.loh AdrpLdr	Lloh1213, Lloh1214
	.loh AdrpAdd	Lloh1215, Lloh1216
	.loh AdrpAdrp	Lloh1219, Lloh1220
	.loh AdrpAdrp	Lloh1218, Lloh1219
	.loh AdrpAdrp	Lloh1217, Lloh1218
	.loh AdrpAdd	Lloh1221, Lloh1222
	.loh AdrpLdrGotLdr	Lloh1223, Lloh1224, Lloh1225
	.loh AdrpAdrp	Lloh1228, Lloh1229
	.loh AdrpAdrp	Lloh1227, Lloh1228
	.loh AdrpAdrp	Lloh1226, Lloh1227
	.loh AdrpAdd	Lloh1230, Lloh1231
	.loh AdrpAdd	Lloh1232, Lloh1233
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
	.uleb128 Ltmp1124-Lfunc_begin12         ;   Call between Lfunc_begin12 and Ltmp1124
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1124-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1125-Ltmp1124              ;   Call between Ltmp1124 and Ltmp1125
	.uleb128 Ltmp1126-Lfunc_begin12         ;     jumps to Ltmp1126
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1125-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1127-Ltmp1125              ;   Call between Ltmp1125 and Ltmp1127
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1127-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1130-Ltmp1127              ;   Call between Ltmp1127 and Ltmp1130
	.uleb128 Ltmp1158-Lfunc_begin12         ;     jumps to Ltmp1158
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1131-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1132-Ltmp1131              ;   Call between Ltmp1131 and Ltmp1132
	.uleb128 Ltmp1151-Lfunc_begin12         ;     jumps to Ltmp1151
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1133-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1134-Ltmp1133              ;   Call between Ltmp1133 and Ltmp1134
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1135-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1144-Ltmp1135              ;   Call between Ltmp1135 and Ltmp1144
	.uleb128 Ltmp1151-Lfunc_begin12         ;     jumps to Ltmp1151
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1161-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1162-Ltmp1161              ;   Call between Ltmp1161 and Ltmp1162
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1145-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1150-Ltmp1145              ;   Call between Ltmp1145 and Ltmp1150
	.uleb128 Ltmp1151-Lfunc_begin12         ;     jumps to Ltmp1151
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1152-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1153-Ltmp1152              ;   Call between Ltmp1152 and Ltmp1153
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1163-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Ltmp1164-Ltmp1163              ;   Call between Ltmp1163 and Ltmp1164
	.uleb128 Ltmp1165-Lfunc_begin12         ;     jumps to Ltmp1165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1166-Lfunc_begin12         ; >> Call Site 12 <<
	.uleb128 Ltmp1167-Ltmp1166              ;   Call between Ltmp1166 and Ltmp1167
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1168-Lfunc_begin12         ; >> Call Site 13 <<
	.uleb128 Ltmp1169-Ltmp1168              ;   Call between Ltmp1168 and Ltmp1169
	.uleb128 Ltmp1170-Lfunc_begin12         ;     jumps to Ltmp1170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1171-Lfunc_begin12         ; >> Call Site 14 <<
	.uleb128 Ltmp1174-Ltmp1171              ;   Call between Ltmp1171 and Ltmp1174
	.uleb128 Ltmp1175-Lfunc_begin12         ;     jumps to Ltmp1175
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1176-Lfunc_begin12         ; >> Call Site 15 <<
	.uleb128 Ltmp1179-Ltmp1176              ;   Call between Ltmp1176 and Ltmp1179
	.uleb128 Ltmp1207-Lfunc_begin12         ;     jumps to Ltmp1207
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1180-Lfunc_begin12         ; >> Call Site 16 <<
	.uleb128 Ltmp1181-Ltmp1180              ;   Call between Ltmp1180 and Ltmp1181
	.uleb128 Ltmp1190-Lfunc_begin12         ;     jumps to Ltmp1190
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1182-Lfunc_begin12         ; >> Call Site 17 <<
	.uleb128 Ltmp1183-Ltmp1182              ;   Call between Ltmp1182 and Ltmp1183
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1184-Lfunc_begin12         ; >> Call Site 18 <<
	.uleb128 Ltmp1189-Ltmp1184              ;   Call between Ltmp1184 and Ltmp1189
	.uleb128 Ltmp1190-Lfunc_begin12         ;     jumps to Ltmp1190
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1212-Lfunc_begin12         ; >> Call Site 19 <<
	.uleb128 Ltmp1213-Ltmp1212              ;   Call between Ltmp1212 and Ltmp1213
	.uleb128 Ltmp1214-Lfunc_begin12         ;     jumps to Ltmp1214
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1215-Lfunc_begin12         ; >> Call Site 20 <<
	.uleb128 Ltmp1155-Ltmp1215              ;   Call between Ltmp1215 and Ltmp1155
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1156-Lfunc_begin12         ; >> Call Site 21 <<
	.uleb128 Ltmp1157-Ltmp1156              ;   Call between Ltmp1156 and Ltmp1157
	.uleb128 Ltmp1158-Lfunc_begin12         ;     jumps to Ltmp1158
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1159-Lfunc_begin12         ; >> Call Site 22 <<
	.uleb128 Ltmp1192-Ltmp1159              ;   Call between Ltmp1159 and Ltmp1192
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1193-Lfunc_begin12         ; >> Call Site 23 <<
	.uleb128 Ltmp1196-Ltmp1193              ;   Call between Ltmp1193 and Ltmp1196
	.uleb128 Ltmp1207-Lfunc_begin12         ;     jumps to Ltmp1207
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1197-Lfunc_begin12         ; >> Call Site 24 <<
	.uleb128 Ltmp1198-Ltmp1197              ;   Call between Ltmp1197 and Ltmp1198
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1199-Lfunc_begin12         ; >> Call Site 25 <<
	.uleb128 Ltmp1200-Ltmp1199              ;   Call between Ltmp1199 and Ltmp1200
	.uleb128 Ltmp1207-Lfunc_begin12         ;     jumps to Ltmp1207
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1201-Lfunc_begin12         ; >> Call Site 26 <<
	.uleb128 Ltmp1202-Ltmp1201              ;   Call between Ltmp1201 and Ltmp1202
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1203-Lfunc_begin12         ; >> Call Site 27 <<
	.uleb128 Ltmp1206-Ltmp1203              ;   Call between Ltmp1203 and Ltmp1206
	.uleb128 Ltmp1207-Lfunc_begin12         ;     jumps to Ltmp1207
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1208-Lfunc_begin12         ; >> Call Site 28 <<
	.uleb128 Ltmp1211-Ltmp1208              ;   Call between Ltmp1208 and Ltmp1211
	.uleb128 Ltmp1221-Lfunc_begin12         ;     jumps to Ltmp1221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1211-Lfunc_begin12         ; >> Call Site 29 <<
	.uleb128 Lfunc_end12-Ltmp1211           ;   Call between Ltmp1211 and Lfunc_end12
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
Ltmp1274:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1274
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
Lloh1234:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1235:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1236:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB22_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB22_17
; %bb.2:
Lloh1237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh1238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
Ltmp1222:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1223:
LBB22_3:
Lloh1239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh1240:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
Ltmp1225:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1226:
; %bb.4:
	mov	x21, x0
LBB22_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh1241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh1242:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1228:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1229:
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
Ltmp1230:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1231:
LBB22_11:                               ;   in Loop: Header=BB22_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp1232:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp1233:
; %bb.12:                               ;   in Loop: Header=BB22_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB22_9
; %bb.13:                               ;   in Loop: Header=BB22_8 Depth=1
Ltmp1234:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1235:
; %bb.14:                               ;   in Loop: Header=BB22_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB22_8
LBB22_15:
Ltmp1236:
	mov	x0, x21
	bl	_objc_release
Ltmp1237:
; %bb.16:
Ltmp1238:
	mov	x0, x21
	bl	_objc_release
Ltmp1239:
LBB22_17:
Ltmp1240:
	mov	x0, x19
	bl	_objc_release
Ltmp1241:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh1243:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1244:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1245:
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
Ltmp1227:
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB22_5
LBB22_23:
Ltmp1224:
	cbz	w1, LBB22_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_3
LBB22_26:
Ltmp1242:
LBB22_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1234, Lloh1235, Lloh1236
	.loh AdrpLdr	Lloh1237, Lloh1238
	.loh AdrpLdr	Lloh1239, Lloh1240
	.loh AdrpLdr	Lloh1241, Lloh1242
	.loh AdrpLdrGotLdr	Lloh1243, Lloh1244, Lloh1245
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
	.uleb128 Ltmp1222-Lfunc_begin13         ;   Call between Lfunc_begin13 and Ltmp1222
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1222-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1223-Ltmp1222              ;   Call between Ltmp1222 and Ltmp1223
	.uleb128 Ltmp1224-Lfunc_begin13         ;     jumps to Ltmp1224
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1225-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1226-Ltmp1225              ;   Call between Ltmp1225 and Ltmp1226
	.uleb128 Ltmp1227-Lfunc_begin13         ;     jumps to Ltmp1227
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1226-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1228-Ltmp1226              ;   Call between Ltmp1226 and Ltmp1228
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1228-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1241-Ltmp1228              ;   Call between Ltmp1228 and Ltmp1241
	.uleb128 Ltmp1242-Lfunc_begin13         ;     jumps to Ltmp1242
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1241-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Lfunc_end13-Ltmp1241           ;   Call between Ltmp1241 and Lfunc_end13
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
Ltmp1275:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1275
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
Lloh1246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh1247:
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
Lloh1248:
	adrp	x8, _gBounds.0@PAGE
Lloh1249:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1250:
	adrp	x8, _gBounds.1@PAGE
Lloh1251:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp1243:
	bl	_CGRectGetMidX
Ltmp1244:
; %bb.4:
	mov.16b	v8, v0
	b	LBB23_7
LBB23_5:
Lloh1252:
	adrp	x8, l__unnamed_cfstring_.363@PAGE
Lloh1253:
	add	x8, x8, l__unnamed_cfstring_.363@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB23_17
LBB23_6:
Lloh1254:
	adrp	x8, lCPI23_0@PAGE
Lloh1255:
	ldr	d8, [x8, lCPI23_0@PAGEOFF]
LBB23_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB23_10
; %bb.8:
Lloh1256:
	adrp	x8, _gBounds.0@PAGE
Lloh1257:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1258:
	adrp	x8, _gBounds.1@PAGE
Lloh1259:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp1246:
	bl	_CGRectGetMidY
Ltmp1247:
; %bb.9:
	mov.16b	v1, v0
	b	LBB23_11
LBB23_10:
Lloh1260:
	adrp	x8, lCPI23_1@PAGE
Lloh1261:
	ldr	d1, [x8, lCPI23_1@PAGEOFF]
LBB23_11:
Lloh1262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh1263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp1248:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1249:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB23_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh1264:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1265:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1266:
	adrp	x9, l_.str.374@PAGE
Lloh1267:
	add	x9, x9, l_.str.374@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh1268:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh1269:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	str	x9, [sp]
Lloh1270:
	adrp	x2, l__unnamed_cfstring_.373@PAGE
Lloh1271:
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
Lloh1272:
	adrp	x8, l__unnamed_cfstring_.370@PAGE
Lloh1273:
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
Ltmp1245:
	b	LBB23_20
LBB23_19:
Ltmp1250:
LBB23_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB23_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh1274:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1275:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1276:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh1277:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp1251:
	str	x23, [sp]
Lloh1278:
	adrp	x2, l__unnamed_cfstring_.367@PAGE
Lloh1279:
	add	x2, x2, l__unnamed_cfstring_.367@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1252:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB23_15
LBB23_23:
Ltmp1253:
	mov	x23, x0
	bl	_objc_end_catch
LBB23_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1246, Lloh1247
	.loh AdrpLdr	Lloh1250, Lloh1251
	.loh AdrpAdrp	Lloh1248, Lloh1250
	.loh AdrpLdr	Lloh1248, Lloh1249
	.loh AdrpAdd	Lloh1252, Lloh1253
	.loh AdrpLdr	Lloh1254, Lloh1255
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpAdrp	Lloh1256, Lloh1258
	.loh AdrpLdr	Lloh1256, Lloh1257
	.loh AdrpLdr	Lloh1260, Lloh1261
	.loh AdrpLdr	Lloh1262, Lloh1263
	.loh AdrpAdd	Lloh1270, Lloh1271
	.loh AdrpLdr	Lloh1268, Lloh1269
	.loh AdrpAdd	Lloh1266, Lloh1267
	.loh AdrpLdr	Lloh1264, Lloh1265
	.loh AdrpAdd	Lloh1272, Lloh1273
	.loh AdrpAdd	Lloh1278, Lloh1279
	.loh AdrpLdr	Lloh1276, Lloh1277
	.loh AdrpAdrp	Lloh1274, Lloh1276
	.loh AdrpLdr	Lloh1274, Lloh1275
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
	.uleb128 Ltmp1243-Lfunc_begin14         ;   Call between Lfunc_begin14 and Ltmp1243
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1243-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1244-Ltmp1243              ;   Call between Ltmp1243 and Ltmp1244
	.uleb128 Ltmp1245-Lfunc_begin14         ;     jumps to Ltmp1245
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1246-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1249-Ltmp1246              ;   Call between Ltmp1246 and Ltmp1249
	.uleb128 Ltmp1250-Lfunc_begin14         ;     jumps to Ltmp1250
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1249-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1251-Ltmp1249              ;   Call between Ltmp1249 and Ltmp1251
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1251-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1252-Ltmp1251              ;   Call between Ltmp1251 and Ltmp1252
	.uleb128 Ltmp1253-Lfunc_begin14         ;     jumps to Ltmp1253
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1252-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Lfunc_end14-Ltmp1252           ;   Call between Ltmp1252 and Lfunc_end14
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
Ltmp1276:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1276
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
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.430
_OBJC_SELECTOR_REFERENCES_.430:
	.quad	l_OBJC_METH_VAR_NAME_.429

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.431"
_OBJC_CLASSLIST_REFERENCES_$_.431:
	.quad	_OBJC_CLASS_$_NSNull

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.432:              ; @OBJC_METH_VAR_NAME_.432
	.asciz	"null"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.433
_OBJC_SELECTOR_REFERENCES_.433:
	.quad	l_OBJC_METH_VAR_NAME_.432

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.434"
_OBJC_CLASSLIST_REFERENCES_$_.434:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.435:              ; @OBJC_METH_VAR_NAME_.435
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.436
_OBJC_SELECTOR_REFERENCES_.436:
	.quad	l_OBJC_METH_VAR_NAME_.435

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.437:              ; @OBJC_METH_VAR_NAME_.437
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.438
_OBJC_SELECTOR_REFERENCES_.438:
	.quad	l_OBJC_METH_VAR_NAME_.437

	.section	__TEXT,__cstring,cstring_literals
l_.str.440:                             ; @.str.440
	.asciz	"root"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.441
l__unnamed_cfstring_.441:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.440
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.443:                             ; @.str.443
	.asciz	"webview"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.444
l__unnamed_cfstring_.444:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.443
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.446:                             ; @.str.446
	.asciz	"scrollView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.447
l__unnamed_cfstring_.447:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.446
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.449:                             ; @.str.449
	.asciz	"layer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.450
l__unnamed_cfstring_.450:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.449
	.quad	5                               ; 0x5

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.452
__unnamed_array_storage.452:
	.quad	l__unnamed_cfstring_.246
	.quad	l__unnamed_cfstring_.441
	.quad	l__unnamed_cfstring_.444
	.quad	l__unnamed_cfstring_.447
	.quad	l__unnamed_cfstring_.450

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.453
l__unnamed_nsarray_.453:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	5                               ; 0x5
	.quad	__unnamed_array_storage.452

.zerofill __DATA,__bss,_gWebViewRemote,8,3 ; @gWebViewRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.455:                             ; @.str.455
	.asciz	"[scriptcanvas] WKWebView created id=0x%llx bounds=%.0fx%.0f html=%s chars; frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d selector=%s responders=[%@]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.456
l__unnamed_cfstring_.456:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.455
	.quad	176                             ; 0xb0

	.section	__TEXT,__cstring,cstring_literals
l_.str.457:                             ; @.str.457
	.asciz	"custom"

l_.str.458:                             ; @.str.458
	.asciz	"default"

l_.str.459:                             ; @.str.459
	.asciz	"-"

l_.str.461:                             ; @.str.461
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.462
l__unnamed_cfstring_.462:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.461
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_sc_probe_frame_rate_api.done,1,2 ; @sc_probe_frame_rate_api.done
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @sc_probe_frame_rate_api.needles
_sc_probe_frame_rate_api.needles:
	.quad	l_.str.463
	.quad	l_.str.464
	.quad	l_.str.465
	.quad	l_.str.466
	.quad	l_.str.467

	.section	__TEXT,__cstring,cstring_literals
l_.str.463:                             ; @.str.463
	.asciz	"framerat"

l_.str.464:                             ; @.str.464
	.asciz	"refreshrate"

l_.str.465:                             ; @.str.465
	.asciz	"highrefresh"

l_.str.466:                             ; @.str.466
	.asciz	"preferredframe"

l_.str.467:                             ; @.str.467
	.asciz	"framespersec"

l_.str.468:                             ; @.str.468
	.asciz	"UIView"

l_.str.469:                             ; @.str.469
	.asciz	"UIScrollView"

l_.str.470:                             ; @.str.470
	.asciz	"WKWebView"

l_.str.471:                             ; @.str.471
	.asciz	"CALayer"

l_.str.472:                             ; @.str.472
	.asciz	"WKPreferences"

l_.str.473:                             ; @.str.473
	.asciz	"WKWebViewConfiguration"

l_.str.474:                             ; @.str.474
	.asciz	"CADisplayLink"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.sc_probe_frame_rate_api.classes
l___const.sc_probe_frame_rate_api.classes:
	.quad	l_.str.468
	.quad	l_.str.469
	.quad	l_.str.470
	.quad	l_.str.471
	.quad	l_.str.352
	.quad	l_.str.472
	.quad	l_.str.473
	.quad	l_.str.474

	.section	__TEXT,__cstring,cstring_literals
l_.str.475:                             ; @.str.475
	.asciz	"objc_getClass"

l_.str.476:                             ; @.str.476
	.asciz	"class_copyMethodList"

l_.str.477:                             ; @.str.477
	.asciz	"memcpy"

l_.str.478:                             ; @.str.478
	.asciz	"sel_getName"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.479:              ; @OBJC_METH_VAR_NAME_.479
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.480
_OBJC_SELECTOR_REFERENCES_.480:
	.quad	l_OBJC_METH_VAR_NAME_.479

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.481:              ; @OBJC_METH_VAR_NAME_.481
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.482
_OBJC_SELECTOR_REFERENCES_.482:
	.quad	l_OBJC_METH_VAR_NAME_.481

	.section	__TEXT,__cstring,cstring_literals
l_.str.483:                             ; @.str.483
	.asciz	"method_getTypeEncoding"

l_.str.485:                             ; @.str.485
	.asciz	"%@(%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.486
l__unnamed_cfstring_.486:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.485
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.488:                             ; @.str.488
	.asciz	"set"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.489
l__unnamed_cfstring_.489:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.488
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.490:              ; @OBJC_METH_VAR_NAME_.490
	.asciz	"hasPrefix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.491
_OBJC_SELECTOR_REFERENCES_.491:
	.quad	l_OBJC_METH_VAR_NAME_.490

	.section	__TEXT,__cstring,cstring_literals
l_.str.493:                             ; @.str.493
	.asciz	"framerat"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.494
l__unnamed_cfstring_.494:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.493
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.496:                             ; @.str.496
	.asciz	"fff"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.497
l__unnamed_cfstring_.497:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.496
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.498:              ; @OBJC_METH_VAR_NAME_.498
	.asciz	"rangeOfString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.499
_OBJC_SELECTOR_REFERENCES_.499:
	.quad	l_OBJC_METH_VAR_NAME_.498

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.500:              ; @OBJC_METH_VAR_NAME_.500
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.501
_OBJC_SELECTOR_REFERENCES_.501:
	.quad	l_OBJC_METH_VAR_NAME_.500

	.section	__TEXT,__cstring,cstring_literals
l_.str.503:                             ; @.str.503
	.asciz	"highrefresh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.504
l__unnamed_cfstring_.504:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.503
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.506:                             ; @.str.506
	.asciz	"B16"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.507
l__unnamed_cfstring_.507:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.506
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.508:              ; @OBJC_METH_VAR_NAME_.508
	.asciz	"hasSuffix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.509
_OBJC_SELECTOR_REFERENCES_.509:
	.quad	l_OBJC_METH_VAR_NAME_.508

	.section	__TEXT,__cstring,cstring_literals
l_.str.511:                             ; @.str.511
	.asciz	":8B"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.512
l__unnamed_cfstring_.512:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.511
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.514:                             ; @.str.514
	.asciz	"[scriptcanvas] frame-rate SPI probe %s: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.515
l__unnamed_cfstring_.515:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.514
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.517:                             ; @.str.517
	.asciz	", "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.518
l__unnamed_cfstring_.518:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.517
	.quad	2                               ; 0x2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.519:              ; @OBJC_METH_VAR_NAME_.519
	.asciz	"componentsJoinedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.520
_OBJC_SELECTOR_REFERENCES_.520:
	.quad	l_OBJC_METH_VAR_NAME_.519

	.section	__TEXT,__cstring,cstring_literals
l_.str.521:                             ; @.str.521
	.asciz	"free"

l_.str.522:                             ; @.str.522
	.asciz	"configuration"

l_.str.523:                             ; @.str.523
	.asciz	"preferences"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.sc_apply_frame_rate_preferences.labels
l___const.sc_apply_frame_rate_preferences.labels:
	.quad	l_.str.522
	.quad	l_.str.523

	.section	__TEXT,__cstring,cstring_literals
l_.str.525:                             ; @.str.525
	.asciz	"[scriptcanvas] frame-rate bool setter %s applied to WKWebView %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.526
l__unnamed_cfstring_.526:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.525
	.quad	64                              ; 0x40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.527:              ; @OBJC_METH_VAR_NAME_.527
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.528
_OBJC_SELECTOR_REFERENCES_.528:
	.quad	l_OBJC_METH_VAR_NAME_.527

	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"setPreferredFrameRateRange:"

l_.str.530:                             ; @.str.530
	.asciz	"_setPreferredFrameRateRange:"

l_.str.532:                             ; @.str.532
	.asciz	"%@=%d/%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.533
l__unnamed_cfstring_.533:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.532
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.534:              ; @OBJC_METH_VAR_NAME_.534
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.535
_OBJC_SELECTOR_REFERENCES_.535:
	.quad	l_OBJC_METH_VAR_NAME_.534

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.536"
_OBJC_CLASSLIST_REFERENCES_$_.536:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.537:              ; @OBJC_METH_VAR_NAME_.537
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.538
_OBJC_SELECTOR_REFERENCES_.538:
	.quad	l_OBJC_METH_VAR_NAME_.537

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.539:              ; @OBJC_METH_VAR_NAME_.539
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.540
_OBJC_SELECTOR_REFERENCES_.540:
	.quad	l_OBJC_METH_VAR_NAME_.539

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.541:              ; @OBJC_METH_VAR_NAME_.541
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.542
_OBJC_SELECTOR_REFERENCES_.542:
	.quad	l_OBJC_METH_VAR_NAME_.541

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.543:              ; @OBJC_METH_VAR_NAME_.543
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.544
_OBJC_SELECTOR_REFERENCES_.544:
	.quad	l_OBJC_METH_VAR_NAME_.543

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.545:              ; @OBJC_METH_VAR_NAME_.545
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.546
_OBJC_SELECTOR_REFERENCES_.546:
	.quad	l_OBJC_METH_VAR_NAME_.545

	.section	__TEXT,__cstring,cstring_literals
l_.str.548:                             ; @.str.548
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.549
l__unnamed_cfstring_.549:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.548
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.550:              ; @OBJC_METH_VAR_NAME_.550
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.551
_OBJC_SELECTOR_REFERENCES_.551:
	.quad	l_OBJC_METH_VAR_NAME_.550

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.553:                             ; @.str.553
	.asciz	"active"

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
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.557
l__unnamed_cfstring_.557:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.556
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.559:                             ; @.str.559
	.asciz	"device"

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
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.563
l__unnamed_cfstring_.563:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.562
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.565:                             ; @.str.565
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.566
l__unnamed_cfstring_.566:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.565
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.568:                             ; @.str.568
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.569
l__unnamed_cfstring_.569:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.568
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.570:              ; @OBJC_METH_VAR_NAME_.570
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.571
_OBJC_SELECTOR_REFERENCES_.571:
	.quad	l_OBJC_METH_VAR_NAME_.570

	.section	__TEXT,__cstring,cstring_literals
l_.str.573:                             ; @.str.573
	.asciz	"[scriptcanvas] WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.574
l__unnamed_cfstring_.574:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.573
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.575:              ; @OBJC_METH_VAR_NAME_.575
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.576
_OBJC_SELECTOR_REFERENCES_.576:
	.quad	l_OBJC_METH_VAR_NAME_.575

	.section	__TEXT,__cstring,cstring_literals
l_.str.578:                             ; @.str.578
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.579
l__unnamed_cfstring_.579:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.578
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.580:              ; @OBJC_METH_VAR_NAME_.580
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.581
_OBJC_SELECTOR_REFERENCES_.581:
	.quad	l_OBJC_METH_VAR_NAME_.580

	.section	__TEXT,__cstring,cstring_literals
l_.str.583:                             ; @.str.583
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.584
l__unnamed_cfstring_.584:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.583
	.quad	1                               ; 0x1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.585"
_OBJC_CLASSLIST_REFERENCES_$_.585:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.586:              ; @OBJC_METH_VAR_NAME_.586
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.587
_OBJC_SELECTOR_REFERENCES_.587:
	.quad	l_OBJC_METH_VAR_NAME_.586

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.588:              ; @OBJC_METH_VAR_NAME_.588
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.589
_OBJC_SELECTOR_REFERENCES_.589:
	.quad	l_OBJC_METH_VAR_NAME_.588

	.section	__TEXT,__cstring,cstring_literals
l_.str.591:                             ; @.str.591
	.asciz	"rdy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.592
l__unnamed_cfstring_.592:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.591
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.593:              ; @OBJC_METH_VAR_NAME_.593
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.594
_OBJC_SELECTOR_REFERENCES_.594:
	.quad	l_OBJC_METH_VAR_NAME_.593

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.595:              ; @OBJC_METH_VAR_NAME_.595
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.596
_OBJC_SELECTOR_REFERENCES_.596:
	.quad	l_OBJC_METH_VAR_NAME_.595

	.section	__TEXT,__cstring,cstring_literals
l_.str.598:                             ; @.str.598
	.asciz	"dfps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.599
l__unnamed_cfstring_.599:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.598
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.601:                             ; @.str.601
	.asciz	"tfps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.602
l__unnamed_cfstring_.602:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.601
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.604:                             ; @.str.604
	.asciz	"draw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.605
l__unnamed_cfstring_.605:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.604
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.606:              ; @OBJC_METH_VAR_NAME_.606
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.607
_OBJC_SELECTOR_REFERENCES_.607:
	.quad	l_OBJC_METH_VAR_NAME_.606

	.section	__TEXT,__cstring,cstring_literals
l_.str.609:                             ; @.str.609
	.asciz	"rot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.610
l__unnamed_cfstring_.610:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.609
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.612:                             ; @.str.612
	.asciz	"vw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.613
l__unnamed_cfstring_.613:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.612
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.615:                             ; @.str.615
	.asciz	"vh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.616
l__unnamed_cfstring_.616:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.615
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.618:                             ; @.str.618
	.asciz	"vvo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.619
l__unnamed_cfstring_.619:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.618
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.621:                             ; @.str.621
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.622
l__unnamed_cfstring_.622:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.621
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.624:                             ; @.str.624
	.asciz	"vvh"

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
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.628
l__unnamed_cfstring_.628:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.627
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.630:                             ; @.str.630
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.631
l__unnamed_cfstring_.631:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.630
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.633:                             ; @.str.633
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.634
l__unnamed_cfstring_.634:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.633
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.636:                             ; @.str.636
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.637
l__unnamed_cfstring_.637:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.636
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.639:                             ; @.str.639
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.640
l__unnamed_cfstring_.640:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.639
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.642:                             ; @.str.642
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.643
l__unnamed_cfstring_.643:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.642
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.645:                             ; @.str.645
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.646
l__unnamed_cfstring_.646:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.645
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.648:                             ; @.str.648
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.649
l__unnamed_cfstring_.649:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.648
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.651:                             ; @.str.651
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.652
l__unnamed_cfstring_.652:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.651
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.654:                             ; @.str.654
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.655
l__unnamed_cfstring_.655:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.654
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.657:                             ; @.str.657
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.658
l__unnamed_cfstring_.658:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.657
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.659:              ; @OBJC_METH_VAR_NAME_.659
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.660
_OBJC_SELECTOR_REFERENCES_.660:
	.quad	l_OBJC_METH_VAR_NAME_.659

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.661:              ; @OBJC_METH_VAR_NAME_.661
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.662
_OBJC_SELECTOR_REFERENCES_.662:
	.quad	l_OBJC_METH_VAR_NAME_.661

	.section	__TEXT,__cstring,cstring_literals
l_.str.664:                             ; @.str.664
	.asciz	"webviewId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.665
l__unnamed_cfstring_.665:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.664
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.667:                             ; @.str.667
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.668
l__unnamed_cfstring_.668:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.667
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.670:                             ; @.str.670
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.671
l__unnamed_cfstring_.671:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.670
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.554
	.quad	l__unnamed_cfstring_.557
	.quad	l__unnamed_cfstring_.560
	.quad	l__unnamed_cfstring_.563
	.quad	l__unnamed_cfstring_.566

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
