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
	tbz	x16, #62, Ltmp827
	brk	#0xc471
Ltmp827:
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
	tbz	x16, #62, Ltmp828
	brk	#0xc471
Ltmp828:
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
	sub	sp, sp, #272
	stp	d11, d10, [sp, #144]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #160]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #176]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #192]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #208]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #224]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #240]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #256]            ; 16-byte Folded Spill
	add	x29, sp, #256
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
	b	LBB6_161
LBB6_3:
	ldr	w8, [x21]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB6_160
LBB6_4:
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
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
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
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
	adrp	x0, l__unnamed_cfstring_.252@PAGE
Lloh19:
	add	x0, x0, l__unnamed_cfstring_.252@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp4:
; %bb.7:
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.261@PAGE
	adrp	x19, _OBJC_SELECTOR_REFERENCES_.263@PAGE
	cbz	x0, LBB6_23
; %bb.8:
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp5:
	bl	_objc_msgSend
Ltmp6:
; %bb.9:
	mov	x20, x0
	bl	_objc_retain
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	cbz	x2, LBB6_13
; %bb.10:
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.256@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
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
	b	LBB6_94
LBB6_13:
Lloh26:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh27:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp9:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp10:
; %bb.14:
	mov	x23, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp11:
	bl	_objc_msgSend
Ltmp12:
; %bb.15:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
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
	b	LBB6_228
LBB6_20:
Ltmp15:
	mov	x20, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	cmp	w20, #1
	b.ne	LBB6_229
; %bb.21:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp16:
	str	x20, [sp]
Lloh30:
	adrp	x0, l__unnamed_cfstring_.266@PAGE
Lloh31:
	add	x0, x0, l__unnamed_cfstring_.266@PAGEOFF
	bl	_rl_log
Ltmp17:
; %bb.22:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB6_23:
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.267@PAGE
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	cbz	x8, LBB6_27
; %bb.24:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.267@PAGEOFF]
Ltmp19:
	bl	_objc_alloc
Ltmp20:
; %bb.25:
Lloh32:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.256@PAGE
Lloh33:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
Ltmp21:
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp22:
; %bb.26:
	mov	x22, x0
	cbnz	x0, LBB6_32
LBB6_27:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.267@PAGEOFF]
Ltmp23:
	bl	_objc_alloc
Ltmp24:
; %bb.28:
	mov	x20, x0
Lloh34:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh35:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh37:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp25:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp26:
; %bb.29:
	mov	x23, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp27:
	bl	_objc_msgSend
Ltmp28:
; %bb.30:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Ltmp29:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp30:
; %bb.31:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x22, LBB6_156
LBB6_32:
Lloh38:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGE
Lloh39:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh41:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp32:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.33:
	mov	x20, x0
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh43:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh45:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.276@PAGE
Lloh50:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.276@PAGEOFF]
Ltmp38:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp39:
; %bb.36:
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh52:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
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
	str	x1, [sp, #104]                  ; 8-byte Folded Spill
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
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
	adrp	x0, l_.str.319@PAGE
Lloh58:
	add	x0, x0, l_.str.319@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp49:
; %bb.44:
Ltmp50:
Lloh59:
	adrp	x0, l_.str.320@PAGE
Lloh60:
	add	x0, x0, l_.str.320@PAGEOFF
	bl	_rl_fn
Ltmp51:
; %bb.45:
	mov	x28, x21
	mov	w21, #0                         ; =0x0
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cbz	x8, LBB6_56
; %bb.46:
	mov	x20, x0
	cbz	x0, LBB6_56
; %bb.47:
Ltmp52:
Lloh61:
	adrp	x0, l_.str.321@PAGE
Lloh62:
	add	x0, x0, l_.str.321@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp53:
; %bb.48:
Ltmp54:
Lloh63:
	adrp	x0, l_.str.322@PAGE
Lloh64:
	add	x0, x0, l_.str.322@PAGEOFF
	bl	_rl_sel
Ltmp55:
; %bb.49:
Ltmp56:
	mov	x21, x0
Lloh65:
	adrp	x0, l_.str.323@PAGE
Lloh66:
	add	x0, x0, l_.str.323@PAGEOFF
	bl	_rl_cstr
Ltmp57:
; %bb.50:
Ltmp58:
	stp	x20, x0, [sp, #16]
	ldp	x9, x8, [sp, #88]               ; 16-byte Folded Reload
	stp	x8, x9, [sp]
Lloh67:
	adrp	x0, l_.str.324@PAGE
Lloh68:
	add	x0, x0, l_.str.324@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp59:
; %bb.51:
Ltmp60:
Lloh69:
	adrp	x0, l_.str.325@PAGE
Lloh70:
	add	x0, x0, l_.str.325@PAGEOFF
	bl	_rl_cstr
Ltmp61:
; %bb.52:
Ltmp62:
	stp	x20, x0, [sp, #16]
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	stp	x8, x21, [sp]
Lloh71:
	adrp	x0, l_.str.324@PAGE
Lloh72:
	add	x0, x0, l_.str.324@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp63:
; %bb.53:
Ltmp64:
	ldp	x9, x8, [sp, #88]               ; 16-byte Folded Reload
	stp	x9, x0, [sp, #8]
	str	x8, [sp]
Lloh73:
	adrp	x0, l__unnamed_cfstring_.328@PAGE
Lloh74:
	add	x0, x0, l__unnamed_cfstring_.328@PAGEOFF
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.279@PAGE
Lloh76:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.279@PAGEOFF]
Ltmp66:
	bl	_objc_alloc
Ltmp67:
; %bb.58:
	mov	x20, x0
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh78:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp68:
	mov	x0, x22
	mov	x1, x28
	bl	_objc_msgSend
Ltmp69:
; %bb.59:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Ltmp70:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp71:
; %bb.60:
	mov	x23, x0
	cbz	x0, LBB6_105
; %bb.61:
Lloh79:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGE
Lloh80:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh82:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp80:
	mov	x0, x23
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp81:
; %bb.66:
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.286@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.286@PAGEOFF]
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
	mov	x0, x22
	bl	_sc_apply_frame_rate_range
Ltmp88:
; %bb.69:
Ltmp89:
	mov	x0, x23
	bl	_sc_apply_frame_rate_range
Ltmp90:
; %bb.70:
Ltmp91:
	mov	x0, x23
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp92:
; %bb.71:
	mov	x0, x22
	bl	_objc_retain
	adrp	x19, _gWinRemoteClass@PAGE
	ldr	x0, [x19, _gWinRemoteClass@PAGEOFF]
	str	xzr, [x19, _gWinRemoteClass@PAGEOFF]
	bl	_objc_release
	adrp	x27, _gWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp93:
	mov	x0, x22
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.72:
	mov	x24, x0
	cbz	x0, LBB6_91
; %bb.73:
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp95:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp96:
; %bb.74:
	cbz	x0, LBB6_91
; %bb.75:
Ltmp97:
	str	x0, [sp]
Lloh91:
	adrp	x0, l_.str.319@PAGE
Lloh92:
	add	x0, x0, l_.str.319@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp98:
; %bb.76:
	mov	x25, x0
	cbz	x0, LBB6_91
; %bb.77:
Ltmp99:
	str	x25, [sp]
Lloh93:
	adrp	x0, l_.str.335@PAGE
Lloh94:
	add	x0, x0, l_.str.335@PAGEOFF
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
	ldr	x8, [x19, _gWinRemoteClass@PAGEOFF]
	str	x0, [x19, _gWinRemoteClass@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp103:
Lloh95:
	adrp	x0, l_.str.321@PAGE
Lloh96:
	add	x0, x0, l_.str.321@PAGEOFF
	bl	_rl_sel
Ltmp104:
; %bb.80:
Ltmp105:
	mov	x20, x0
	stp	x25, x0, [sp]
Lloh97:
	adrp	x0, l_.str.336@PAGE
Lloh98:
	add	x0, x0, l_.str.336@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp106:
; %bb.81:
	cbz	x0, LBB6_83
; %bb.82:
Ltmp107:
	str	x0, [sp]
Lloh99:
	adrp	x0, l_.str.337@PAGE
Lloh100:
	add	x0, x0, l_.str.337@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp108:
LBB6_83:
Ltmp109:
Lloh101:
	adrp	x0, l_.str.338@PAGE
Lloh102:
	add	x0, x0, l_.str.338@PAGEOFF
	bl	_rl_class
Ltmp110:
; %bb.84:
	cbz	x0, LBB6_88
; %bb.85:
Ltmp111:
	stp	x0, x20, [sp]
Lloh103:
	adrp	x0, l_.str.336@PAGE
Lloh104:
	add	x0, x0, l_.str.336@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp112:
; %bb.86:
	cbz	x0, LBB6_88
; %bb.87:
Ltmp113:
	str	x0, [sp]
Lloh105:
	adrp	x0, l_.str.337@PAGE
Lloh106:
	add	x0, x0, l_.str.337@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp114:
LBB6_88:
Ltmp115:
Lloh107:
	adrp	x0, l_.str.340@PAGE
Lloh108:
	add	x0, x0, l_.str.340@PAGEOFF
	bl	_rl_cstr
Ltmp116:
; %bb.89:
Ltmp117:
	stp	x25, x0, [sp]
Lloh109:
	adrp	x0, l_.str.339@PAGE
Lloh110:
	add	x0, x0, l_.str.339@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp118:
; %bb.90:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB6_91:
Lloh111:
	adrp	x27, l__unnamed_cfstring_.343@PAGE
Lloh112:
	add	x27, x27, l__unnamed_cfstring_.343@PAGEOFF
	str	x27, [sp, #128]
Ltmp119:
	add	x1, sp, #128
	mov	x0, x22
	bl	_sc_probe_remote_hit_test
Ltmp120:
; %bb.92:
	mov	x25, x0
	ldr	x20, [sp, #128]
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
Ltmp121:
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh113:
	adrp	x0, l__unnamed_cfstring_.346@PAGE
Lloh114:
	add	x0, x0, l__unnamed_cfstring_.346@PAGEOFF
	bl	_rl_log
Ltmp122:
; %bb.93:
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
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh115:
	adrp	x8, _gWin@PAGE
Lloh116:
	ldr	x0, [x8, _gWin@PAGEOFF]
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
LBB6_94:
	adrp	x22, _gShown@PAGE
	ldrb	w20, [x22, _gShown@PAGEOFF]
	mov	x27, x1
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	w8, #1                          ; =0x1
	strb	w8, [x22, _gShown@PAGEOFF]
	tbnz	w20, #0, LBB6_96
; %bb.95:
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
LBB6_96:
Lloh128:
	adrp	x8, _gWebView@PAGE
Lloh129:
	ldr	x8, [x8, _gWebView@PAGEOFF]
	cbz	x8, LBB6_98
LBB6_97:
	mov	w0, #1                          ; =0x1
	b	LBB6_161
LBB6_98:
	ldr	w8, [x21]
Lloh130:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh131:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh132:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_107
; %bb.99:
Lloh133:
	adrp	x25, l__unnamed_cfstring_.363@PAGE
Lloh134:
	add	x25, x25, l__unnamed_cfstring_.363@PAGEOFF
LBB6_100:
	mov	x0, x25
	bl	_objc_retain
LBB6_101:
	ldr	x9, [sp, #112]                  ; 8-byte Folded Reload
	cbz	x9, LBB6_103
; %bb.102:
Lloh135:
	adrp	x8, l__unnamed_cfstring_.16@PAGE
Lloh136:
	add	x8, x8, l__unnamed_cfstring_.16@PAGEOFF
	cmp	x25, #0
	mov	x19, x9
	csel	x0, x8, x25, eq
	bl	_objc_retainAutorelease
	str	x0, [x19]
LBB6_103:
	strb	wzr, [x22, _gShown@PAGEOFF]
Lloh137:
	adrp	x8, _gWin@PAGE
Lloh138:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp263:
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp264:
LBB6_104:
	mov	x0, x25
	bl	_objc_release
	b	LBB6_160
LBB6_105:
Ltmp123:
Lloh139:
	adrp	x0, l__unnamed_cfstring_.282@PAGE
Lloh140:
	add	x0, x0, l__unnamed_cfstring_.282@PAGEOFF
	bl	_sc_error
Ltmp124:
; %bb.106:
	mov	x0, x22
	bl	_objc_release
	b	LBB6_157
LBB6_107:
Ltmp134:
Lloh141:
	adrp	x0, l__unnamed_cfstring_.366@PAGE
Lloh142:
	add	x0, x0, l__unnamed_cfstring_.366@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp135:
; %bb.108:
Ltmp137:
	mov	x23, x0
Lloh143:
	adrp	x0, l__unnamed_cfstring_.369@PAGE
Lloh144:
	add	x0, x0, l__unnamed_cfstring_.369@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp138:
; %bb.109:
	cbz	x23, LBB6_111
; %bb.110:
	mov	x20, x0
	cbnz	x0, LBB6_116
LBB6_111:
Ltmp140:
Lloh145:
	adrp	x0, l_.str.371@PAGE
Lloh146:
	add	x0, x0, l_.str.371@PAGEOFF
	bl	_rl_cstr
Ltmp141:
; %bb.112:
Ltmp142:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh147:
	adrp	x0, l_.str.370@PAGE
Lloh148:
	add	x0, x0, l_.str.370@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp143:
; %bb.113:
Ltmp144:
	mov	x21, x0
Lloh149:
	adrp	x0, l__unnamed_cfstring_.366@PAGE
Lloh150:
	add	x0, x0, l__unnamed_cfstring_.366@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp145:
; %bb.114:
Ltmp146:
	mov	x23, x0
Lloh151:
	adrp	x0, l__unnamed_cfstring_.369@PAGE
Lloh152:
	add	x0, x0, l__unnamed_cfstring_.369@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp147:
; %bb.115:
	mov	x20, x0
Lloh153:
	adrp	x8, l_.str.375@PAGE
Lloh154:
	add	x8, x8, l_.str.375@PAGEOFF
Lloh155:
	adrp	x9, l_.str.376@PAGE
Lloh156:
	add	x9, x9, l_.str.376@PAGEOFF
	cmp	x23, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp148:
	stp	x10, x8, [sp, #8]
	str	x21, [sp]
Lloh157:
	adrp	x0, l__unnamed_cfstring_.374@PAGE
Lloh158:
	add	x0, x0, l__unnamed_cfstring_.374@PAGEOFF
	bl	_rl_log
Ltmp149:
LBB6_116:
Lloh159:
	adrp	x25, l__unnamed_cfstring_.379@PAGE
Lloh160:
	add	x25, x25, l__unnamed_cfstring_.379@PAGEOFF
	cbz	x23, LBB6_100
; %bb.117:
	cbz	x20, LBB6_100
; %bb.118:
Lloh161:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh162:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp151:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp152:
; %bb.119:
	mov	x20, x0
	bl	_objc_retain
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.381@PAGE
Lloh164:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.381@PAGEOFF]
Ltmp154:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp155:
; %bb.120:
	mov	x26, x0
	cbz	x0, LBB6_162
; %bb.121:
Ltmp157:
	str	x20, [sp, #120]                 ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp158:
; %bb.122:
	mov	x23, x0
	bl	_objc_retain
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.386@PAGE
Lloh166:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.386@PAGEOFF]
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
Ltmp160:
	stp	x23, x26, [sp, #96]             ; 16-byte Folded Spill
	mov	x0, x23
	mov	x2, x26
	bl	_objc_msgSend
Ltmp161:
; %bb.123:
	mov	x24, x0
	cmp	x0, #0
	cset	w23, ne
	cbz	x0, LBB6_163
; %bb.124:
	str	w23, [sp, #84]                  ; 4-byte Folded Spill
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.391@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.391@PAGEOFF]
Ltmp162:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp163:
; %bb.125:
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh178:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp164:
	mov	x0, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp165:
; %bb.126:
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.274@PAGE
Lloh180:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.274@PAGEOFF]
Ltmp166:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp167:
; %bb.127:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh182:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp168:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp169:
; %bb.128:
	mov	x25, x0
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh184:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
Ltmp170:
	mov	x0, x24
	mov	x1, x28
	mov	x2, x25
	bl	_objc_msgSend
Ltmp171:
; %bb.129:
	mov	x0, x25
	bl	_objc_release
Lloh185:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh186:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
Ltmp172:
	mov	x0, x24
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp173:
; %bb.130:
Lloh187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.393@PAGE
Lloh188:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.393@PAGEOFF]
Ltmp174:
	mov	x0, x24
	str	x1, [sp, #88]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp175:
; %bb.131:
	mov	x26, x0
	cbz	x0, LBB6_144
; %bb.132:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.268@PAGEOFF]
Ltmp176:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp177:
; %bb.133:
Ltmp178:
	mov	x20, x0
	mov	x0, x26
	mov	x1, x28
	mov	x2, x20
	bl	_objc_msgSend
Ltmp179:
; %bb.134:
	mov	x0, x20
	bl	_objc_release
Ltmp180:
	mov	x0, x26
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp181:
; %bb.135:
Lloh189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.395@PAGE
Lloh190:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.395@PAGEOFF]
Ltmp182:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp183:
; %bb.136:
Ltmp184:
	mov	x0, x26
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp185:
; %bb.137:
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.397@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.397@PAGEOFF]
Ltmp186:
	mov	x0, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp187:
; %bb.138:
	mov	x20, x0
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.399@PAGE
Lloh194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.399@PAGEOFF]
Ltmp188:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp189:
; %bb.139:
	mov	x0, x20
	bl	_objc_release
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.401@PAGE
Lloh196:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.401@PAGEOFF]
Ltmp190:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp191:
; %bb.140:
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.403@PAGE
Lloh198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.403@PAGEOFF]
Ltmp192:
	mov	x0, x26
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp193:
; %bb.141:
Lloh199:
	adrp	x8, _UIEdgeInsetsZero@GOTPAGE
Lloh200:
	ldr	x8, [x8, _UIEdgeInsetsZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.405@PAGE
Lloh202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.405@PAGEOFF]
Ltmp194:
	mov	x0, x26
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp195:
; %bb.142:
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.407@PAGE
Lloh204:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.407@PAGEOFF]
Ltmp196:
	mov	x0, x26
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp197:
; %bb.143:
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.409@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.409@PAGEOFF]
Ltmp198:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp199:
LBB6_144:
	mov	x0, x26
	bl	_objc_release
LBB6_145:
Lloh207:
	adrp	x8, _gRoot@PAGE
Lloh208:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.286@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.286@PAGEOFF]
Ltmp204:
	mov	x2, x24
	adrp	x20, _gWebView@PAGE
	bl	_objc_msgSend
Ltmp205:
	ldr	x21, [sp, #88]                  ; 8-byte Folded Reload
; %bb.146:
	mov	x0, x24
	bl	_objc_retain
	ldr	x0, [x20, _gWebView@PAGEOFF]
	str	x24, [x20, _gWebView@PAGEOFF]
	bl	_objc_release
Ltmp206:
	bl	_sc_device_max_fps
Ltmp207:
; %bb.147:
	adrp	x19, _gDeviceMaxFps@PAGE
	str	w0, [x19, _gDeviceMaxFps@PAGEOFF]
Lloh211:
	adrp	x8, _gWin@PAGE
Lloh212:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp208:
	bl	_sc_apply_frame_rate_range
Ltmp209:
; %bb.148:
Lloh213:
	adrp	x8, _gRoot@PAGE
Lloh214:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp210:
	bl	_sc_apply_frame_rate_range
Ltmp211:
; %bb.149:
Ltmp212:
	mov	x0, x24
	bl	_sc_apply_frame_rate_range
Ltmp213:
; %bb.150:
Ltmp215:
	mov	x0, x24
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp216:
; %bb.151:
Ltmp217:
	mov	x20, x0
	bl	_sc_apply_frame_rate_range
Ltmp218:
; %bb.152:
	mov	x0, x20
	bl	_objc_release
LBB6_153:
Ltmp220:
	mov	x0, x24
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp221:
; %bb.154:
	mov	x23, x0
	cbz	x0, LBB6_164
; %bb.155:
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp222:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp223:
	b	LBB6_165
LBB6_156:
Ltmp126:
Lloh217:
	adrp	x0, l__unnamed_cfstring_.11@PAGE
Lloh218:
	add	x0, x0, l__unnamed_cfstring_.11@PAGEOFF
	bl	_sc_error
Ltmp127:
LBB6_157:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB6_158:
	ldr	x10, [sp, #112]                 ; 8-byte Folded Reload
	cbz	x10, LBB6_160
; %bb.159:
Lloh219:
	adrp	x8, _gLastError@PAGE
Lloh220:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh221:
	adrp	x9, l__unnamed_cfstring_.11@PAGE
Lloh222:
	add	x9, x9, l__unnamed_cfstring_.11@PAGEOFF
	cmp	x8, #0
	csel	x20, x9, x8, eq
	mov	x19, x10
	mov	x0, x20
	bl	_objc_retainAutorelease
	mov	w0, #0                          ; =0x0
	str	x20, [x19]
	b	LBB6_161
LBB6_160:
	mov	w0, #0                          ; =0x0
LBB6_161:
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #272
	retab
LBB6_162:
	mov	w23, #0                         ; =0x0
Lloh223:
	adrp	x25, l__unnamed_cfstring_.384@PAGE
Lloh224:
	add	x25, x25, l__unnamed_cfstring_.384@PAGEOFF
	b	LBB6_192
LBB6_163:
Lloh225:
	adrp	x25, l__unnamed_cfstring_.389@PAGE
Lloh226:
	add	x25, x25, l__unnamed_cfstring_.389@PAGEOFF
	b	LBB6_191
LBB6_164:
	mov	x0, #0                          ; =0x0
LBB6_165:
	adrp	x20, _gWebViewRemote@PAGE
	str	x0, [x20, _gWebViewRemote@PAGEOFF]
Ltmp224:
	bl	_CACurrentMediaTime
Ltmp225:
; %bb.166:
Lloh227:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh228:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh229:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh230:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh231:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh232:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh233:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh234:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh235:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh236:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh237:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh238:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh239:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh240:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh241:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh242:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh243:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh244:
	adrp	x8, _gCustomHTML@PAGE
Lloh245:
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
Lloh246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh247:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp227:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp228:
; %bb.167:
	cbz	x0, LBB6_169
; %bb.168:
Lloh248:
	adrp	x8, _gCustomHTML@PAGE
Lloh249:
	ldr	x28, [x8, _gCustomHTML@PAGEOFF]
	mov	x0, x28
	bl	_objc_retain
	b	LBB6_171
LBB6_169:
Ltmp229:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp230:
; %bb.170:
	mov	x28, x0
LBB6_171:
Lloh250:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh251:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp231:
	mov	x0, x24
	mov	x2, x28
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp232:
; %bb.172:
Lloh252:
	adrp	x8, _gWin@PAGE
Lloh253:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB6_188
; %bb.173:
Lloh254:
	adrp	x8, _gRoot@PAGE
Lloh255:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB6_188
; %bb.174:
Ltmp233:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp234:
LBB6_175:
Lloh256:
	adrp	x8, _gRoot@PAGE
Lloh257:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp236:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp237:
LBB6_176:
Lloh258:
	adrp	x8, _gWebView@PAGE
Lloh259:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB6_187
; %bb.177:
Ltmp239:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp240:
LBB6_178:
Lloh260:
	adrp	x8, _gWebView@PAGE
Lloh261:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Ltmp242:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp243:
; %bb.179:
	mov	x20, x0
	cbz	x0, LBB6_185
; %bb.180:
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.395@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.395@PAGEOFF]
Ltmp244:
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp245:
; %bb.181:
Ltmp246:
	mov	x0, x20
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp247:
; %bb.182:
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.397@PAGE
Lloh265:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.397@PAGEOFF]
Ltmp248:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp249:
; %bb.183:
	mov	x25, x0
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.399@PAGE
Lloh267:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.399@PAGEOFF]
Ltmp250:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp251:
; %bb.184:
	mov	x0, x25
	bl	_objc_release
LBB6_185:
	mov	x0, x20
	bl	_objc_release
LBB6_186:
	adrp	x20, _gWebViewRemote@PAGE
LBB6_187:
Lloh268:
	adrp	x8, _gRoot@PAGE
Lloh269:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp253:
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp254:
LBB6_188:
	ldr	x20, [x20, _gWebViewRemote@PAGEOFF]
Lloh270:
	adrp	x8, _gBounds.2@PAGE
Lloh271:
	ldr	d8, [x8, _gBounds.2@PAGEOFF]
Lloh272:
	adrp	x8, _gBounds.3@PAGE
Lloh273:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
Lloh274:
	adrp	x8, _gCustomHTML@PAGE
Lloh275:
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
Ltmp255:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp256:
; %bb.189:
Lloh276:
	adrp	x8, l_.str.416@PAGE
Lloh277:
	add	x8, x8, l_.str.416@PAGEOFF
Lloh278:
	adrp	x9, l_.str.417@PAGE
Lloh279:
	add	x9, x9, l_.str.417@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
Lloh280:
	adrp	x9, _gPrefFpsMin@PAGE
Lloh281:
	ldr	s0, [x9, _gPrefFpsMin@PAGEOFF]
	fcvt	d0, s0
Lloh282:
	adrp	x9, _gPrefFpsMax@PAGE
Lloh283:
	ldr	s1, [x9, _gPrefFpsMax@PAGEOFF]
	fcvt	d1, s1
Lloh284:
	adrp	x9, _gPrefFpsPreferred@PAGE
Lloh285:
	ldr	s2, [x9, _gPrefFpsPreferred@PAGEOFF]
	fcvt	d2, s2
Lloh286:
	adrp	x9, _gPrefFpsApplied@PAGE
	ldrb	w9, [x9, _gPrefFpsApplied@PAGEOFF]
	ldr	w10, [x19, _gDeviceMaxFps@PAGEOFF]
Ltmp257:
	str	x9, [sp, #64]
	stp	d1, d2, [sp, #48]
	str	d0, [sp, #40]
	stp	x8, x10, [sp, #24]
	stp	d8, d9, [sp, #8]
Lloh287:
	adrp	x0, l__unnamed_cfstring_.415@PAGE
Lloh288:
	add	x0, x0, l__unnamed_cfstring_.415@PAGEOFF
	str	x20, [sp]
	bl	_rl_log
Ltmp258:
; %bb.190:
	mov	x0, x28
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x25, #0                         ; =0x0
	ldr	w23, [sp, #84]                  ; 4-byte Folded Reload
LBB6_191:
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x20, [sp, #120]                 ; 8-byte Folded Reload
	ldr	x26, [sp, #104]                 ; 8-byte Folded Reload
LBB6_192:
	mov	x0, x26
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	tbnz	w23, #0, LBB6_97
	b	LBB6_101
LBB6_193:
Ltmp18:
	mov	x20, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
	b	LBB6_229
LBB6_194:
Ltmp241:
	mov	x21, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	cmp	w21, #1
	b.ne	LBB6_221
; %bb.195:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x21, [sp, #88]                  ; 8-byte Folded Reload
	b	LBB6_178
LBB6_196:
Ltmp238:
	mov	x21, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	cmp	w21, #1
	b.ne	LBB6_221
; %bb.197:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x21, [sp, #88]                  ; 8-byte Folded Reload
	b	LBB6_176
LBB6_198:
Ltmp235:
	mov	x21, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	cmp	w21, #1
	b.ne	LBB6_221
; %bb.199:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x21, [sp, #88]                  ; 8-byte Folded Reload
	b	LBB6_175
LBB6_200:
Ltmp252:
	mov	x21, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	cmp	w21, #1
	b.ne	LBB6_221
; %bb.201:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_186
LBB6_202:
Ltmp159:
	b	LBB6_220
LBB6_203:
Ltmp219:
	mov	x21, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	cmp	w21, #1
	b.ne	LBB6_221
; %bb.204:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x21, [sp, #88]                  ; 8-byte Folded Reload
	b	LBB6_153
LBB6_205:
Ltmp156:
	b	LBB6_220
LBB6_206:
Ltmp153:
	b	LBB6_220
LBB6_207:
Ltmp226:
	b	LBB6_220
LBB6_208:
Ltmp259:
	b	LBB6_220
LBB6_209:
Ltmp139:
	b	LBB6_220
LBB6_210:
Ltmp136:
	b	LBB6_220
LBB6_211:
Ltmp200:
	mov	x21, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	cmp	w21, #1
	b.ne	LBB6_221
; %bb.212:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp201:
	str	x20, [sp]
Lloh289:
	adrp	x0, l__unnamed_cfstring_.412@PAGE
Lloh290:
	add	x0, x0, l__unnamed_cfstring_.412@PAGEOFF
	bl	_rl_log
Ltmp202:
; %bb.213:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB6_145
LBB6_214:
Ltmp203:
	mov	x21, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
	b	LBB6_221
LBB6_215:
Ltmp265:
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_235
; %bb.216:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_104
LBB6_217:
Ltmp86:
	b	LBB6_228
LBB6_218:
Ltmp214:
	b	LBB6_220
LBB6_219:
Ltmp150:
LBB6_220:
	mov	x21, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
LBB6_221:
	cmp	w21, #1
	b.ne	LBB6_235
; %bb.222:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh291:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh292:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh293:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh294:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp260:
	str	x20, [sp]
Lloh295:
	adrp	x2, l__unnamed_cfstring_.420@PAGE
Lloh296:
	add	x2, x2, l__unnamed_cfstring_.420@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp261:
; %bb.223:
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
	b	LBB6_100
LBB6_224:
Ltmp262:
	b	LBB6_234
LBB6_225:
Ltmp31:
	b	LBB6_228
LBB6_226:
Ltmp128:
	b	LBB6_228
LBB6_227:
Ltmp125:
LBB6_228:
	mov	x20, x1
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
LBB6_229:
	cmp	w20, #1
	b.ne	LBB6_235
; %bb.230:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh297:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh298:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh299:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh300:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp129:
	str	x20, [sp]
Lloh301:
	adrp	x2, l__unnamed_cfstring_.289@PAGE
Lloh302:
	add	x2, x2, l__unnamed_cfstring_.289@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp130:
; %bb.231:
Ltmp131:
	mov	x21, x0
	bl	_sc_error
Ltmp132:
; %bb.232:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB6_158
LBB6_233:
Ltmp133:
LBB6_234:
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
LBB6_235:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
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
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpAdd	Lloh221, Lloh222
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpAdd	Lloh223, Lloh224
	.loh AdrpAdd	Lloh225, Lloh226
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpAdrp	Lloh244, Lloh246
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpAdrp	Lloh243, Lloh244
	.loh AdrpAdrp	Lloh242, Lloh243
	.loh AdrpAdrp	Lloh241, Lloh242
	.loh AdrpAdrp	Lloh240, Lloh241
	.loh AdrpAdrp	Lloh239, Lloh240
	.loh AdrpAdrp	Lloh237, Lloh238
	.loh AdrpAdrp	Lloh236, Lloh237
	.loh AdrpAdrp	Lloh235, Lloh236
	.loh AdrpAdrp	Lloh234, Lloh235
	.loh AdrpAdrp	Lloh233, Lloh234
	.loh AdrpAdrp	Lloh232, Lloh233
	.loh AdrpAdrp	Lloh231, Lloh232
	.loh AdrpAdrp	Lloh230, Lloh231
	.loh AdrpAdrp	Lloh228, Lloh229
	.loh AdrpAdrp	Lloh227, Lloh228
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpAdrp	Lloh272, Lloh274
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpAdrp	Lloh270, Lloh272
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdd	Lloh287, Lloh288
	.loh AdrpAdrp	Lloh284, Lloh286
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdrp	Lloh282, Lloh284
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpAdrp	Lloh280, Lloh282
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpAdd	Lloh278, Lloh279
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpAdd	Lloh289, Lloh290
	.loh AdrpAdd	Lloh295, Lloh296
	.loh AdrpLdr	Lloh293, Lloh294
	.loh AdrpAdrp	Lloh291, Lloh293
	.loh AdrpLdr	Lloh291, Lloh292
	.loh AdrpAdd	Lloh301, Lloh302
	.loh AdrpLdr	Lloh299, Lloh300
	.loh AdrpAdrp	Lloh297, Lloh299
	.loh AdrpLdr	Lloh297, Lloh298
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
	.uleb128 Ltmp263-Ltmp122                ;   Call between Ltmp122 and Ltmp263
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp263-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp264-Ltmp263                ;   Call between Ltmp263 and Ltmp264
	.uleb128 Ltmp265-Lfunc_begin0           ;     jumps to Ltmp265
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp264-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp123-Ltmp264                ;   Call between Ltmp264 and Ltmp123
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin0           ; >> Call Site 30 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp124-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp134-Ltmp124                ;   Call between Ltmp124 and Ltmp134
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp134-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp135-Ltmp134                ;   Call between Ltmp134 and Ltmp135
	.uleb128 Ltmp136-Lfunc_begin0           ;     jumps to Ltmp136
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp137-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp138-Ltmp137                ;   Call between Ltmp137 and Ltmp138
	.uleb128 Ltmp139-Lfunc_begin0           ;     jumps to Ltmp139
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp140-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp149-Ltmp140                ;   Call between Ltmp140 and Ltmp149
	.uleb128 Ltmp150-Lfunc_begin0           ;     jumps to Ltmp150
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp151-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp152-Ltmp151                ;   Call between Ltmp151 and Ltmp152
	.uleb128 Ltmp153-Lfunc_begin0           ;     jumps to Ltmp153
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp152-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp154-Ltmp152                ;   Call between Ltmp152 and Ltmp154
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp154-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp155-Ltmp154                ;   Call between Ltmp154 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin0           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp157-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin0           ;     jumps to Ltmp159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp158-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp160-Ltmp158                ;   Call between Ltmp158 and Ltmp160
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp160-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp171-Ltmp160                ;   Call between Ltmp160 and Ltmp171
	.uleb128 Ltmp214-Lfunc_begin0           ;     jumps to Ltmp214
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp172-Ltmp171                ;   Call between Ltmp171 and Ltmp172
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp172-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp173-Ltmp172                ;   Call between Ltmp172 and Ltmp173
	.uleb128 Ltmp214-Lfunc_begin0           ;     jumps to Ltmp214
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp174-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp179-Ltmp174                ;   Call between Ltmp174 and Ltmp179
	.uleb128 Ltmp200-Lfunc_begin0           ;     jumps to Ltmp200
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp179-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp180-Ltmp179                ;   Call between Ltmp179 and Ltmp180
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp180-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp189-Ltmp180                ;   Call between Ltmp180 and Ltmp189
	.uleb128 Ltmp200-Lfunc_begin0           ;     jumps to Ltmp200
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp189-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp190-Ltmp189                ;   Call between Ltmp189 and Ltmp190
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp190-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp199-Ltmp190                ;   Call between Ltmp190 and Ltmp199
	.uleb128 Ltmp200-Lfunc_begin0           ;     jumps to Ltmp200
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp204-Ltmp199                ;   Call between Ltmp199 and Ltmp204
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp204-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp205-Ltmp204                ;   Call between Ltmp204 and Ltmp205
	.uleb128 Ltmp214-Lfunc_begin0           ;     jumps to Ltmp214
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp205-Lfunc_begin0           ; >> Call Site 50 <<
	.uleb128 Ltmp206-Ltmp205                ;   Call between Ltmp205 and Ltmp206
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp206-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp213-Ltmp206                ;   Call between Ltmp206 and Ltmp213
	.uleb128 Ltmp214-Lfunc_begin0           ;     jumps to Ltmp214
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp215-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp218-Ltmp215                ;   Call between Ltmp215 and Ltmp218
	.uleb128 Ltmp219-Lfunc_begin0           ;     jumps to Ltmp219
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp218-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp220-Ltmp218                ;   Call between Ltmp218 and Ltmp220
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp220-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp223-Ltmp220                ;   Call between Ltmp220 and Ltmp223
	.uleb128 Ltmp226-Lfunc_begin0           ;     jumps to Ltmp226
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp126-Lfunc_begin0           ; >> Call Site 55 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp128-Lfunc_begin0           ;     jumps to Ltmp128
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp127-Lfunc_begin0           ; >> Call Site 56 <<
	.uleb128 Ltmp224-Ltmp127                ;   Call between Ltmp127 and Ltmp224
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp224-Lfunc_begin0           ; >> Call Site 57 <<
	.uleb128 Ltmp225-Ltmp224                ;   Call between Ltmp224 and Ltmp225
	.uleb128 Ltmp226-Lfunc_begin0           ;     jumps to Ltmp226
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp225-Lfunc_begin0           ; >> Call Site 58 <<
	.uleb128 Ltmp227-Ltmp225                ;   Call between Ltmp225 and Ltmp227
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp227-Lfunc_begin0           ; >> Call Site 59 <<
	.uleb128 Ltmp228-Ltmp227                ;   Call between Ltmp227 and Ltmp228
	.uleb128 Ltmp259-Lfunc_begin0           ;     jumps to Ltmp259
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp228-Lfunc_begin0           ; >> Call Site 60 <<
	.uleb128 Ltmp229-Ltmp228                ;   Call between Ltmp228 and Ltmp229
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp229-Lfunc_begin0           ; >> Call Site 61 <<
	.uleb128 Ltmp232-Ltmp229                ;   Call between Ltmp229 and Ltmp232
	.uleb128 Ltmp259-Lfunc_begin0           ;     jumps to Ltmp259
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp233-Lfunc_begin0           ; >> Call Site 62 <<
	.uleb128 Ltmp234-Ltmp233                ;   Call between Ltmp233 and Ltmp234
	.uleb128 Ltmp235-Lfunc_begin0           ;     jumps to Ltmp235
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp236-Lfunc_begin0           ; >> Call Site 63 <<
	.uleb128 Ltmp237-Ltmp236                ;   Call between Ltmp236 and Ltmp237
	.uleb128 Ltmp238-Lfunc_begin0           ;     jumps to Ltmp238
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp239-Lfunc_begin0           ; >> Call Site 64 <<
	.uleb128 Ltmp240-Ltmp239                ;   Call between Ltmp239 and Ltmp240
	.uleb128 Ltmp241-Lfunc_begin0           ;     jumps to Ltmp241
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp242-Lfunc_begin0           ; >> Call Site 65 <<
	.uleb128 Ltmp251-Ltmp242                ;   Call between Ltmp242 and Ltmp251
	.uleb128 Ltmp252-Lfunc_begin0           ;     jumps to Ltmp252
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp251-Lfunc_begin0           ; >> Call Site 66 <<
	.uleb128 Ltmp253-Ltmp251                ;   Call between Ltmp251 and Ltmp253
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp253-Lfunc_begin0           ; >> Call Site 67 <<
	.uleb128 Ltmp258-Ltmp253                ;   Call between Ltmp253 and Ltmp258
	.uleb128 Ltmp259-Lfunc_begin0           ;     jumps to Ltmp259
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp258-Lfunc_begin0           ; >> Call Site 68 <<
	.uleb128 Ltmp201-Ltmp258                ;   Call between Ltmp258 and Ltmp201
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp201-Lfunc_begin0           ; >> Call Site 69 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp203-Lfunc_begin0           ;     jumps to Ltmp203
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp202-Lfunc_begin0           ; >> Call Site 70 <<
	.uleb128 Ltmp260-Ltmp202                ;   Call between Ltmp202 and Ltmp260
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp260-Lfunc_begin0           ; >> Call Site 71 <<
	.uleb128 Ltmp261-Ltmp260                ;   Call between Ltmp260 and Ltmp261
	.uleb128 Ltmp262-Lfunc_begin0           ;     jumps to Ltmp262
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin0           ; >> Call Site 72 <<
	.uleb128 Ltmp129-Ltmp261                ;   Call between Ltmp261 and Ltmp129
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin0           ; >> Call Site 73 <<
	.uleb128 Ltmp132-Ltmp129                ;   Call between Ltmp129 and Ltmp132
	.uleb128 Ltmp133-Lfunc_begin0           ;     jumps to Ltmp133
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp132-Lfunc_begin0           ; >> Call Site 74 <<
	.uleb128 Lfunc_end0-Ltmp132             ;   Call between Ltmp132 and Lfunc_end0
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
Ltmp829:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp829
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
Lloh303:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh304:
	adrp	x8, _gWin@PAGE
Lloh305:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB7_2
; %bb.1:
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh307:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp266:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp267:
LBB7_2:
Lloh308:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh309:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh310:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh311:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh312:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh313:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh314:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh315:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh316:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh317:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh318:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB7_3:
Ltmp268:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_2
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpAdrp	Lloh303, Lloh304
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdrp	Lloh317, Lloh318
	.loh AdrpAdrp	Lloh316, Lloh317
	.loh AdrpAdrp	Lloh315, Lloh316
	.loh AdrpAdrp	Lloh314, Lloh315
	.loh AdrpAdrp	Lloh312, Lloh313
	.loh AdrpAdrp	Lloh311, Lloh312
	.loh AdrpAdrp	Lloh310, Lloh311
	.loh AdrpAdrp	Lloh309, Lloh310
	.loh AdrpAdrp	Lloh308, Lloh309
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
	.uleb128 Ltmp266-Lfunc_begin1           ; >> Call Site 1 <<
	.uleb128 Ltmp267-Ltmp266                ;   Call between Ltmp266 and Ltmp267
	.uleb128 Ltmp268-Lfunc_begin1           ;     jumps to Ltmp268
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp267-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Lfunc_end1-Ltmp267             ;   Call between Ltmp267 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp830:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp830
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
Lloh319:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.422@PAGE
Lloh320:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.422@PAGEOFF]
Ltmp269:
	bl	_objc_msgSend
Ltmp270:
LBB8_2:
	ldr	x0, [x19, _gWebView@PAGEOFF]
	str	xzr, [x19, _gWebView@PAGEOFF]
	bl	_objc_release
Lloh321:
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
Lloh322:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh323:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh324:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh325:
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
Lloh326:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh327:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh328:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh329:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh330:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh331:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh332:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh333:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh334:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh335:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh336:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh337:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh338:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh339:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh340:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh341:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Lloh342:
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
	tbz	x16, #62, Ltmp831
	brk	#0xc471
Ltmp831:
	b	_objc_release
LBB8_3:
Ltmp271:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_2
	.loh AdrpLdr	Lloh319, Lloh320
	.loh AdrpAdrp	Lloh341, Lloh342
	.loh AdrpAdrp	Lloh340, Lloh341
	.loh AdrpAdrp	Lloh339, Lloh340
	.loh AdrpAdrp	Lloh338, Lloh339
	.loh AdrpAdrp	Lloh337, Lloh338
	.loh AdrpAdrp	Lloh336, Lloh337
	.loh AdrpAdrp	Lloh335, Lloh336
	.loh AdrpAdrp	Lloh334, Lloh335
	.loh AdrpAdrp	Lloh333, Lloh334
	.loh AdrpAdrp	Lloh332, Lloh333
	.loh AdrpAdrp	Lloh331, Lloh332
	.loh AdrpAdrp	Lloh330, Lloh331
	.loh AdrpAdrp	Lloh329, Lloh330
	.loh AdrpAdrp	Lloh328, Lloh329
	.loh AdrpAdrp	Lloh327, Lloh328
	.loh AdrpAdrp	Lloh326, Lloh327
	.loh AdrpAdrp	Lloh324, Lloh325
	.loh AdrpAdrp	Lloh322, Lloh323
	.loh AdrpAdrp	Lloh321, Lloh322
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
	.uleb128 Ltmp269-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp269
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp269-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.uleb128 Ltmp271-Lfunc_begin2           ;     jumps to Ltmp271
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp270-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp270             ;   Call between Ltmp270 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp832:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp832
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
Lloh343:
	adrp	x9, _gWebView@PAGE
Lloh344:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB10_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh345:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh346:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
	b	LBB10_12
LBB10_3:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh347:
	adrp	x9, _gWebView@PAGE
Lloh348:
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
Lloh349:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh350:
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
Lloh351:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh352:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh353:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh354:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.8:
	ldr	x22, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh355:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh356:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh357:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh358:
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
Lloh359:
	adrp	x8, l__unnamed_cfstring_.24@PAGE
Lloh360:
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
Lloh361:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh362:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp272:
	str	x19, [sp]
Lloh363:
	adrp	x2, l__unnamed_cfstring_.41@PAGE
Lloh364:
	add	x2, x2, l__unnamed_cfstring_.41@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp273:
; %bb.19:
	mov	x23, x0
Lloh365:
	adrp	x8, _gWebView@PAGE
Lloh366:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh367:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh368:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp274:
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp275:
; %bb.20:
	mov	x0, x23
	bl	_objc_release
	bl	_CACurrentMediaTime
	fsub	d0, d0, d8
Lloh369:
	adrp	x8, lCPI10_0@PAGE
Lloh370:
	ldr	d1, [x8, lCPI10_0@PAGEOFF]
	fmul	d0, d0, d1
Lloh371:
	adrp	x8, lCPI10_1@PAGE
Lloh372:
	ldr	d1, [x8, lCPI10_1@PAGEOFF]
	fcmp	d0, d1
	movi.2d	v1, #0000000000000000
	fccmp	d0, d1, #8, le
	fcsel	d8, d1, d0, lt
Lloh373:
	adrp	x8, _gLastSendMs@PAGE
	str	d8, [x8, _gLastSendMs@PAGEOFF]
	bl	_CACurrentMediaTime
	str	d0, [x27, _gLastSendAt@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh374:
	adrp	x8, lCPI10_2@PAGE
Lloh375:
	ldr	d1, [x8, lCPI10_2@PAGEOFF]
	fmul	d1, d8, d1
Lloh376:
	adrp	x8, lCPI10_3@PAGE
Lloh377:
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
Lloh378:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh379:
	adrp	x8, _gBackpressureDrops@PAGE
	ldr	x9, [x8, _gBackpressureDrops@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gBackpressureDrops@PAGEOFF]
Lloh380:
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
Lloh381:
	adrp	x9, l__unnamed_cfstring_.35@PAGE
Lloh382:
	add	x9, x9, l__unnamed_cfstring_.35@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh384:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh385:
	adrp	x2, l__unnamed_cfstring_.38@PAGE
Lloh386:
	add	x2, x2, l__unnamed_cfstring_.38@PAGEOFF
	b	LBB10_9
LBB10_25:
Ltmp276:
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
Ltmp277:
	str	x21, [sp]
Lloh387:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh388:
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp278:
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
Ltmp279:
	mov	x21, x0
	bl	_objc_end_catch
LBB10_33:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh343, Lloh344
	.loh AdrpAdd	Lloh345, Lloh346
	.loh AdrpLdr	Lloh347, Lloh348
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpAdd	Lloh353, Lloh354
	.loh AdrpAdrp	Lloh351, Lloh352
	.loh AdrpAdd	Lloh357, Lloh358
	.loh AdrpLdr	Lloh355, Lloh356
	.loh AdrpAdd	Lloh359, Lloh360
	.loh AdrpAdd	Lloh363, Lloh364
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpAdrp	Lloh365, Lloh367
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpAdrp	Lloh374, Lloh376
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpAdrp	Lloh371, Lloh373
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpAdrp	Lloh369, Lloh371
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpAdrp	Lloh379, Lloh380
	.loh AdrpAdrp	Lloh378, Lloh379
	.loh AdrpAdd	Lloh381, Lloh382
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpAdd	Lloh387, Lloh388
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
	.uleb128 Ltmp272-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp272
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp272-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp275-Ltmp272                ;   Call between Ltmp272 and Ltmp275
	.uleb128 Ltmp276-Lfunc_begin3           ;     jumps to Ltmp276
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp275-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp277-Ltmp275                ;   Call between Ltmp275 and Ltmp277
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp277-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp278-Ltmp277                ;   Call between Ltmp277 and Ltmp278
	.uleb128 Ltmp279-Lfunc_begin3           ;     jumps to Ltmp279
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp278-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Lfunc_end3-Ltmp278             ;   Call between Ltmp278 and Lfunc_end3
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
Ltmp833:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp833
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
Lloh389:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh390:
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
Lloh391:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh392:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
	str	x8, [x20]
	b	LBB11_27
LBB11_7:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB11_9
; %bb.8:
Lloh393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh394:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB11_9:
	adrp	x23, _gCustomHTML@PAGE
	ldr	x8, [x23, _gCustomHTML@PAGEOFF]
	str	x0, [x23, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh395:
	adrp	x8, _gWebView@PAGE
Lloh396:
	ldr	x22, [x8, _gWebView@PAGEOFF]
	cbz	x22, LBB11_13
; %bb.10:
	ldr	x0, [x23, _gCustomHTML@PAGEOFF]
Ltmp280:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp281:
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
Ltmp282:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp283:
; %bb.15:
	mov	x23, x0
LBB11_16:
Lloh397:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh398:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp284:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp285:
; %bb.17:
	cbnz	x21, LBB11_19
; %bb.18:
	mov	x0, x23
	bl	_objc_release
LBB11_19:
Ltmp286:
	bl	_CACurrentMediaTime
Ltmp287:
; %bb.20:
Lloh399:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh400:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh401:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh402:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh403:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh404:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh405:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh406:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh407:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh408:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh409:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh410:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh411:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh412:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh413:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh414:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh415:
	adrp	x8, _gLastBytes@PAGE
	mov	w21, #1                         ; =0x1
	str	xzr, [x8, _gLastBytes@PAGEOFF]
	b	LBB11_27
LBB11_21:
Ltmp288:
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
Lloh416:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh417:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp289:
	str	x21, [sp]
Lloh418:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh419:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp290:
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
Ltmp291:
	mov	x21, x0
	bl	_objc_end_catch
LBB11_29:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpAdd	Lloh391, Lloh392
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpAdrp	Lloh414, Lloh415
	.loh AdrpAdrp	Lloh413, Lloh414
	.loh AdrpAdrp	Lloh412, Lloh413
	.loh AdrpAdrp	Lloh411, Lloh412
	.loh AdrpAdrp	Lloh409, Lloh410
	.loh AdrpAdrp	Lloh408, Lloh409
	.loh AdrpAdrp	Lloh407, Lloh408
	.loh AdrpAdrp	Lloh406, Lloh407
	.loh AdrpAdrp	Lloh405, Lloh406
	.loh AdrpAdrp	Lloh404, Lloh405
	.loh AdrpAdrp	Lloh403, Lloh404
	.loh AdrpAdrp	Lloh402, Lloh403
	.loh AdrpAdrp	Lloh400, Lloh401
	.loh AdrpAdrp	Lloh399, Lloh400
	.loh AdrpAdd	Lloh418, Lloh419
	.loh AdrpLdr	Lloh416, Lloh417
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
	.uleb128 Ltmp280-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp280
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp280-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp285-Ltmp280                ;   Call between Ltmp280 and Ltmp285
	.uleb128 Ltmp288-Lfunc_begin4           ;     jumps to Ltmp288
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp285-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp286-Ltmp285                ;   Call between Ltmp285 and Ltmp286
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp286-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp287-Ltmp286                ;   Call between Ltmp286 and Ltmp287
	.uleb128 Ltmp288-Lfunc_begin4           ;     jumps to Ltmp288
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp287-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp289-Ltmp287                ;   Call between Ltmp287 and Ltmp289
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp290-Ltmp289                ;   Call between Ltmp289 and Ltmp290
	.uleb128 Ltmp291-Lfunc_begin4           ;     jumps to Ltmp291
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp290-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Lfunc_end4-Ltmp290             ;   Call between Ltmp290 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp834:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp834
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
Lloh420:
	adrp	x9, _gWebView@PAGE
Lloh421:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB12_6
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh422:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh423:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
LBB12_3:
	str	x8, [x20]
	b	LBB12_13
LBB12_4:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh424:
	adrp	x9, _gWebView@PAGE
Lloh425:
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
Lloh426:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh427:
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
Lloh428:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh429:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	b	LBB12_3
LBB12_11:
Lloh430:
	adrp	x8, _gWebView@PAGE
Lloh431:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh432:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh433:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Ltmp292:
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp293:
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
Ltmp294:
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
Lloh434:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh435:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp295:
	str	x21, [sp]
Lloh436:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh437:
	add	x2, x2, l__unnamed_cfstring_.46@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp296:
; %bb.17:
	bl	_objc_autorelease
	str	x0, [x20]
LBB12_18:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB12_5
LBB12_19:
Ltmp297:
	mov	x21, x0
	bl	_objc_end_catch
LBB12_20:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh420, Lloh421
	.loh AdrpAdd	Lloh422, Lloh423
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpLdr	Lloh426, Lloh427
	.loh AdrpAdd	Lloh428, Lloh429
	.loh AdrpLdr	Lloh432, Lloh433
	.loh AdrpAdrp	Lloh430, Lloh432
	.loh AdrpLdr	Lloh430, Lloh431
	.loh AdrpAdd	Lloh436, Lloh437
	.loh AdrpLdr	Lloh434, Lloh435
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
	.uleb128 Ltmp292-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp292
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp292-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp293-Ltmp292                ;   Call between Ltmp292 and Ltmp293
	.uleb128 Ltmp294-Lfunc_begin5           ;     jumps to Ltmp294
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp293-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp295-Ltmp293                ;   Call between Ltmp293 and Ltmp295
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp295-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp296-Ltmp295                ;   Call between Ltmp295 and Ltmp296
	.uleb128 Ltmp297-Lfunc_begin5           ;     jumps to Ltmp297
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp296-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Lfunc_end5-Ltmp296             ;   Call between Ltmp296 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp835:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp835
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
Lloh438:
	adrp	x8, _gWebView@PAGE
Lloh439:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh440:
	adrp	x19, l__unnamed_cfstring_@PAGE
Lloh441:
	add	x19, x19, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB13_4
; %bb.1:
Lloh442:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh443:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp298:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp299:
; %bb.2:
	mov	x20, x0
LBB13_3:
Lloh444:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh445:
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
	tbz	x16, #62, Ltmp836
	brk	#0xc471
Ltmp836:
	b	_objc_autoreleaseReturnValue
LBB13_5:
Ltmp300:
	cmp	w1, #1
	b.ne	LBB13_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB13_3
LBB13_7:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh440, Lloh441
	.loh AdrpLdr	Lloh438, Lloh439
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpLdr	Lloh444, Lloh445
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
	.uleb128 Ltmp298-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp299-Ltmp298                ;   Call between Ltmp298 and Ltmp299
	.uleb128 Ltmp300-Lfunc_begin6           ;     jumps to Ltmp300
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp299-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Lfunc_end6-Ltmp299             ;   Call between Ltmp299 and Lfunc_end6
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
Ltmp837:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp837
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
Lloh446:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh447:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh448:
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
Lloh449:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh450:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh451:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh452:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh453:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh454:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #128]
Lloh455:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh456:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh457:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh458:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #136]
Lloh459:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh460:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh461:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh462:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #144]
Lloh463:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh464:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh465:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh466:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #152]
Lloh467:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh468:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh469:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh470:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #160]
Lloh471:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh472:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh473:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh474:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	str	x0, [sp, #168]
	str	x8, [sp, #80]
Lloh475:
	adrp	x8, _gRotationSource@PAGE
Lloh476:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB14_2
; %bb.1:
Lloh477:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh478:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB14_3
LBB14_2:
Lloh479:
	adrp	x8, l__unnamed_cfstring_.456@PAGE
Lloh480:
	add	x8, x8, l__unnamed_cfstring_.456@PAGEOFF
LBB14_3:
	cmp	w26, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w26, w9, #4, ne
	fcvtzs	w9, d8
	csel	w28, w10, w9, eq
	csel	w19, w9, w10, eq
	str	x8, [sp, #176]
Lloh481:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh482:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh484:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #184]
Lloh485:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh486:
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
Lloh487:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh488:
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
Lloh489:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh490:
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
Lloh491:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh492:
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
Lloh493:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh494:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh496:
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
Lloh497:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh498:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh499:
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
	tbz	x16, #62, Ltmp838
	brk	#0xc471
Ltmp838:
	b	_objc_autoreleaseReturnValue
LBB14_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpAdd	Lloh473, Lloh474
	.loh AdrpAdd	Lloh471, Lloh472
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdd	Lloh463, Lloh464
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpAdd	Lloh459, Lloh460
	.loh AdrpLdr	Lloh457, Lloh458
	.loh AdrpAdd	Lloh455, Lloh456
	.loh AdrpLdr	Lloh453, Lloh454
	.loh AdrpAdrp	Lloh451, Lloh453
	.loh AdrpLdr	Lloh451, Lloh452
	.loh AdrpAdd	Lloh449, Lloh450
	.loh AdrpLdrGotLdr	Lloh446, Lloh447, Lloh448
	.loh AdrpAdd	Lloh477, Lloh478
	.loh AdrpAdd	Lloh479, Lloh480
	.loh AdrpLdrGotLdr	Lloh497, Lloh498, Lloh499
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpAdrp	Lloh493, Lloh495
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpAdd	Lloh491, Lloh492
	.loh AdrpAdd	Lloh489, Lloh490
	.loh AdrpAdd	Lloh487, Lloh488
	.loh AdrpAdd	Lloh485, Lloh486
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpAdd	Lloh481, Lloh482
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
Lloh500:
	adrp	x8, _gLastRotation@PAGE
Lloh501:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB15_60
LBB15_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh502:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.425@PAGE
Lloh503:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.425@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.423@PAGE
	tbnz	w9, #0, LBB15_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.423@PAGEOFF]
Ltmp301:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp302:
; %bb.4:
	mov	x20, x0
Lloh504:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.427@PAGE
Lloh505:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.427@PAGEOFF]
Ltmp303:
	bl	_objc_msgSend
Ltmp304:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB15_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.423@PAGEOFF]
Ltmp306:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp307:
; %bb.7:
	mov	x19, x0
Lloh506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.429@PAGE
Lloh507:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.429@PAGEOFF]
Ltmp308:
	bl	_objc_msgSend
Ltmp309:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB15_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Lloh508:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh509:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
Ltmp311:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp312:
; %bb.10:
	mov	x22, x0
Lloh510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.431@PAGE
Lloh511:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.431@PAGEOFF]
Ltmp313:
	bl	_objc_msgSend
Ltmp314:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB15_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Ltmp316:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp317:
; %bb.13:
	mov	x22, x0
	cbz	x0, LBB15_18
; %bb.14:
Lloh512:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh513:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp318:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp319:
; %bb.15:
	tbz	w0, #0, LBB15_18
; %bb.16:
Ltmp320:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp321:
; %bb.17:
	mov	x19, x0
	b	LBB15_19
LBB15_18:
	mov	w19, #0                         ; =0x0
LBB15_19:
	mov	x0, x22
	bl	_objc_release
LBB15_20:
Ltmp323:
Lloh514:
	adrp	x0, l__unnamed_cfstring_.436@PAGE
Lloh515:
	add	x0, x0, l__unnamed_cfstring_.436@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp324:
; %bb.21:
	cbz	x0, LBB15_36
; %bb.22:
Ltmp326:
	bl	_objc_alloc_init
Ltmp327:
; %bb.23:
	mov	x23, x0
	cbz	x0, LBB15_28
; %bb.24:
Lloh516:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.433@PAGE
Lloh517:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp328:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp329:
; %bb.25:
	tbz	w0, #0, LBB15_28
; %bb.26:
Ltmp330:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp331:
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
Ltmp305:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.31:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_6
LBB15_32:
Ltmp325:
	b	LBB15_34
LBB15_33:
Ltmp332:
LBB15_34:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.35:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB15_36:
	mov	w22, #0                         ; =0x0
LBB15_37:
Ltmp333:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp334:
; %bb.38:
	mov	x24, x0
	cbz	x0, LBB15_41
; %bb.39:
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.438@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.438@PAGEOFF]
Ltmp335:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp336:
; %bb.40:
	mov	x23, x0
	b	LBB15_42
LBB15_41:
	mov	w23, #0                         ; =0x0
LBB15_42:
	mov	x0, x24
	bl	_objc_release
LBB15_43:
Lloh520:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh521:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh522:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh523:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh524:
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
Ltmp337:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.86:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB15_43
LBB15_87:
Ltmp322:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.88:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB15_20
LBB15_89:
Ltmp315:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.90:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB15_12
LBB15_91:
Ltmp310:
	cmp	w1, #1
	b.ne	LBB15_93
; %bb.92:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB15_9
LBB15_93:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh500, Lloh501
	.loh AdrpLdr	Lloh502, Lloh503
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpLdr	Lloh506, Lloh507
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpLdr	Lloh510, Lloh511
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpAdrp	Lloh523, Lloh524
	.loh AdrpAdrp	Lloh522, Lloh523
	.loh AdrpAdrp	Lloh521, Lloh522
	.loh AdrpAdrp	Lloh520, Lloh521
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
	.uleb128 Ltmp301-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp304-Ltmp301                ;   Call between Ltmp301 and Ltmp304
	.uleb128 Ltmp305-Lfunc_begin7           ;     jumps to Ltmp305
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp304-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp306-Ltmp304                ;   Call between Ltmp304 and Ltmp306
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp309-Ltmp306                ;   Call between Ltmp306 and Ltmp309
	.uleb128 Ltmp310-Lfunc_begin7           ;     jumps to Ltmp310
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp309-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp311-Ltmp309                ;   Call between Ltmp309 and Ltmp311
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp311-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp314-Ltmp311                ;   Call between Ltmp311 and Ltmp314
	.uleb128 Ltmp315-Lfunc_begin7           ;     jumps to Ltmp315
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp314-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp316-Ltmp314                ;   Call between Ltmp314 and Ltmp316
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp316-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp321-Ltmp316                ;   Call between Ltmp316 and Ltmp321
	.uleb128 Ltmp322-Lfunc_begin7           ;     jumps to Ltmp322
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp321-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp323-Ltmp321                ;   Call between Ltmp321 and Ltmp323
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp323-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp324-Ltmp323                ;   Call between Ltmp323 and Ltmp324
	.uleb128 Ltmp325-Lfunc_begin7           ;     jumps to Ltmp325
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp326-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp331-Ltmp326                ;   Call between Ltmp326 and Ltmp331
	.uleb128 Ltmp332-Lfunc_begin7           ;     jumps to Ltmp332
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp331-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp333-Ltmp331                ;   Call between Ltmp331 and Ltmp333
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp333-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp336-Ltmp333                ;   Call between Ltmp333 and Ltmp336
	.uleb128 Ltmp337-Lfunc_begin7           ;     jumps to Ltmp337
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp336-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Lfunc_end7-Ltmp336             ;   Call between Ltmp336 and Lfunc_end7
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
Ltmp839:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp839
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
Lloh525:
	adrp	x8, _gWin@PAGE
Lloh526:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh527:
	adrp	x9, _gBounds.2@PAGE
Lloh528:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh529:
	adrp	x9, _gBounds.3@PAGE
Lloh530:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB16_5
; %bb.1:
Lloh531:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh532:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh533:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh534:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp338:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp339:
; %bb.2:
	mov	x21, x0
Lloh535:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh536:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Ltmp340:
	bl	_objc_msgSend
Ltmp341:
; %bb.3:
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x21
	bl	_objc_release
LBB16_4:
	fmov	d0, #1.00000000
	fcmp	d9, d0
Lloh537:
	adrp	x8, lCPI16_1@PAGE
Lloh538:
	ldr	d1, [x8, lCPI16_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh539:
	adrp	x8, lCPI16_0@PAGE
Lloh540:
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
Ltmp342:
	cmp	w1, #1
	b.ne	LBB16_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh541:
	adrp	x8, lCPI16_0@PAGE
Lloh542:
	ldr	d8, [x8, lCPI16_0@PAGEOFF]
Lloh543:
	adrp	x8, lCPI16_1@PAGE
Lloh544:
	ldr	d9, [x8, lCPI16_1@PAGEOFF]
	b	LBB16_4
LBB16_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh529, Lloh530
	.loh AdrpAdrp	Lloh527, Lloh529
	.loh AdrpLdr	Lloh527, Lloh528
	.loh AdrpLdr	Lloh525, Lloh526
	.loh AdrpLdr	Lloh533, Lloh534
	.loh AdrpAdrp	Lloh531, Lloh533
	.loh AdrpLdr	Lloh531, Lloh532
	.loh AdrpLdr	Lloh535, Lloh536
	.loh AdrpLdr	Lloh539, Lloh540
	.loh AdrpAdrp	Lloh537, Lloh539
	.loh AdrpLdr	Lloh537, Lloh538
	.loh AdrpLdr	Lloh543, Lloh544
	.loh AdrpAdrp	Lloh541, Lloh543
	.loh AdrpLdr	Lloh541, Lloh542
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
	.uleb128 Ltmp338-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp341-Ltmp338                ;   Call between Ltmp338 and Ltmp341
	.uleb128 Ltmp342-Lfunc_begin8           ;     jumps to Ltmp342
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp341-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Lfunc_end8-Ltmp341             ;   Call between Ltmp341 and Lfunc_end8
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
Ltmp840:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp840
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
Lloh545:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGE
Lloh546:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.257@PAGEOFF]
Lloh547:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh548:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Ltmp343:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp344:
; %bb.1:
	mov	x19, x0
Lloh549:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.458@PAGE
Lloh550:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.458@PAGEOFF]
Ltmp345:
	bl	_objc_msgSend
Ltmp346:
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
Ltmp347:
	cmp	w1, #1
	b.ne	LBB17_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w0, #60                         ; =0x3c
	b	LBB17_4
LBB17_7:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh547, Lloh548
	.loh AdrpAdrp	Lloh545, Lloh547
	.loh AdrpLdr	Lloh545, Lloh546
	.loh AdrpLdr	Lloh549, Lloh550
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
	.uleb128 Ltmp343-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp346-Ltmp343                ;   Call between Ltmp343 and Ltmp346
	.uleb128 Ltmp347-Lfunc_begin9           ;     jumps to Ltmp347
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp346-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Lfunc_end9-Ltmp346             ;   Call between Ltmp346 and Lfunc_end9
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
Ltmp841:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp841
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
Lloh551:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh552:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh553:
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
Lloh554:
	adrp	x8, _gWebView@PAGE
Lloh555:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB18_88
; %bb.1:
Lloh556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh557:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp348:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp349:
; %bb.2:
	mov	x20, x0
Lloh558:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh559:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB18_87
; %bb.3:
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh561:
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
Lloh562:
	adrp	x0, l__unnamed_cfstring_.461@PAGE
Lloh563:
	add	x0, x0, l__unnamed_cfstring_.461@PAGEOFF
	bl	_rl_log
LBB18_6:
Lloh564:
	adrp	x8, _gTitleLast@PAGE
Lloh565:
	ldr	x2, [x8, _gTitleLast@PAGEOFF]
Lloh566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
	cbz	x2, LBB18_8
; %bb.7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB18_87
LBB18_8:
	sub	x19, x29, #240
Lloh567:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh568:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gTitleLast@PAGE
	ldr	x8, [x9, _gTitleLast@PAGEOFF]
	str	x0, [x9, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
Lloh569:
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19]
	stp	q0, q0, [x19, #32]
Lloh570:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.468@PAGE
Lloh571:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.468@PAGEOFF]
Lloh572:
	adrp	x2, l__unnamed_cfstring_.466@PAGE
Lloh573:
	add	x2, x2, l__unnamed_cfstring_.466@PAGEOFF
	str	x20, [sp, #336]                 ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh574:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh575:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp351:
	sub	x2, x29, #240
	add	x3, sp, #1296
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
	str	x1, [sp, #344]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp352:
; %bb.9:
	mov	x23, x0
	cbz	x0, LBB18_85
; %bb.10:
	ldur	x8, [x29, #-224]
	ldr	x27, [x8]
LBB18_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_12 Depth 2
	mov	x20, #0                         ; =0x0
Lloh576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.473@PAGE
Lloh577:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.473@PAGEOFF]
Lloh578:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh579:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Lloh580:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh581:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
Lloh582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.480@PAGE
Lloh583:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.480@PAGEOFF]
	stp	x8, x9, [sp, #376]              ; 16-byte Folded Spill
Lloh584:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh585:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Lloh586:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.487@PAGE
Lloh587:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.487@PAGEOFF]
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.498@PAGE
Lloh589:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.498@PAGEOFF]
	stp	x8, x9, [sp, #352]              ; 16-byte Folded Spill
Lloh590:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.485@PAGE
Lloh591:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
	str	x8, [sp, #368]                  ; 8-byte Folded Spill
LBB18_12:                               ;   Parent Loop BB18_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldur	x8, [x29, #-224]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB18_14
; %bb.13:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp353:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp354:
LBB18_14:                               ;   in Loop: Header=BB18_12 Depth=2
	ldur	x8, [x29, #-232]
	add	x8, x8, x20, lsl #3
	ldr	x0, [x8]
Ltmp355:
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
Lloh592:
	adrp	x2, l__unnamed_cfstring_.471@PAGE
Lloh593:
	add	x2, x2, l__unnamed_cfstring_.471@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp356:
; %bb.15:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp357:
	mov	x25, x0
	mov	x1, x19
	bl	_objc_msgSend
Ltmp358:
; %bb.16:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #2
	b.lo	LBB18_81
; %bb.17:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp359:
	mov	x0, x25
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp360:
; %bb.18:                               ;   in Loop: Header=BB18_12 Depth=2
	mov	x21, x0
Lloh594:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.476@PAGE
Lloh595:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.476@PAGEOFF]
Ltmp361:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp362:
; %bb.19:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp363:
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp364:
; %bb.20:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp365:
	mov	x24, x0
	mov	x0, x22
	bl	_objc_release
Ltmp366:
; %bb.21:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp367:
	mov	x0, x21
	bl	_objc_release
Ltmp368:
; %bb.22:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp369:
	mov	x0, x25
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp370:
; %bb.23:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp371:
	mov	x21, x0
	mov	x0, x24
	mov	x1, x26
Lloh596:
	adrp	x2, l__unnamed_cfstring_.483@PAGE
Lloh597:
	add	x2, x2, l__unnamed_cfstring_.483@PAGEOFF
	bl	_objc_msgSend
Ltmp372:
; %bb.24:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_27
; %bb.25:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp433:
	mov	x0, x21
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp434:
; %bb.26:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, _gTitleReady@PAGE
	strb	w8, [x9, _gTitleReady@PAGEOFF]
	b	LBB18_79
LBB18_27:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp373:
	mov	x0, x24
	mov	x1, x26
Lloh598:
	adrp	x2, l__unnamed_cfstring_.130@PAGE
Lloh599:
	add	x2, x2, l__unnamed_cfstring_.130@PAGEOFF
	bl	_objc_msgSend
Ltmp374:
; %bb.28:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_31
; %bb.29:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp431:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp432:
; %bb.30:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gFps@PAGE
	str	d0, [x8, _gFps@PAGEOFF]
	b	LBB18_79
LBB18_31:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp375:
	mov	x0, x24
	mov	x1, x26
Lloh600:
	adrp	x2, l__unnamed_cfstring_.490@PAGE
Lloh601:
	add	x2, x2, l__unnamed_cfstring_.490@PAGEOFF
	bl	_objc_msgSend
Ltmp376:
; %bb.32:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_35
; %bb.33:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp429:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp430:
; %bb.34:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDrawFps@PAGE
	str	d0, [x8, _gDrawFps@PAGEOFF]
	b	LBB18_79
LBB18_35:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp377:
	mov	x0, x24
	mov	x1, x26
Lloh602:
	adrp	x2, l__unnamed_cfstring_.493@PAGE
Lloh603:
	add	x2, x2, l__unnamed_cfstring_.493@PAGEOFF
	bl	_objc_msgSend
Ltmp378:
; %bb.36:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_39
; %bb.37:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp427:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp428:
; %bb.38:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gTargetFps@PAGE
	str	d0, [x8, _gTargetFps@PAGEOFF]
	b	LBB18_79
LBB18_39:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp379:
	mov	x0, x24
	mov	x1, x26
Lloh604:
	adrp	x2, l__unnamed_cfstring_.496@PAGE
Lloh605:
	add	x2, x2, l__unnamed_cfstring_.496@PAGEOFF
	bl	_objc_msgSend
Ltmp380:
; %bb.40:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_43
; %bb.41:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp425:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp426:
; %bb.42:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDrawMs@PAGE
	str	d0, [x8, _gDrawMs@PAGEOFF]
	b	LBB18_79
LBB18_43:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp381:
	mov	x0, x24
	mov	x1, x26
Lloh606:
	adrp	x2, l__unnamed_cfstring_.164@PAGE
Lloh607:
	add	x2, x2, l__unnamed_cfstring_.164@PAGEOFF
	bl	_objc_msgSend
Ltmp382:
; %bb.44:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_47
; %bb.45:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp423:
	mov	x0, x21
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp424:
; %bb.46:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOpsCount@PAGE
	str	w0, [x8, _gOpsCount@PAGEOFF]
	b	LBB18_79
LBB18_47:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp383:
	mov	x0, x24
	mov	x1, x26
Lloh608:
	adrp	x2, l__unnamed_cfstring_.501@PAGE
Lloh609:
	add	x2, x2, l__unnamed_cfstring_.501@PAGEOFF
	bl	_objc_msgSend
Ltmp384:
; %bb.48:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_51
; %bb.49:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp421:
	mov	x0, x21
	ldr	x1, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp422:
; %bb.50:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gRenderRot@PAGE
	str	w0, [x8, _gRenderRot@PAGEOFF]
	b	LBB18_79
LBB18_51:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp385:
	mov	x0, x24
	mov	x1, x26
Lloh610:
	adrp	x2, l__unnamed_cfstring_.504@PAGE
Lloh611:
	add	x2, x2, l__unnamed_cfstring_.504@PAGEOFF
	bl	_objc_msgSend
Ltmp386:
; %bb.52:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_55
; %bb.53:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp419:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp420:
; %bb.54:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gViewW@PAGE
	str	d0, [x8, _gViewW@PAGEOFF]
	b	LBB18_79
LBB18_55:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp387:
	mov	x0, x24
	mov	x1, x26
Lloh612:
	adrp	x2, l__unnamed_cfstring_.507@PAGE
Lloh613:
	add	x2, x2, l__unnamed_cfstring_.507@PAGEOFF
	bl	_objc_msgSend
Ltmp388:
; %bb.56:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_59
; %bb.57:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp417:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp418:
; %bb.58:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gViewH@PAGE
	str	d0, [x8, _gViewH@PAGEOFF]
	b	LBB18_79
LBB18_59:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp389:
	mov	x0, x24
	mov	x1, x26
Lloh614:
	adrp	x2, l__unnamed_cfstring_.179@PAGE
Lloh615:
	add	x2, x2, l__unnamed_cfstring_.179@PAGEOFF
	bl	_objc_msgSend
Ltmp390:
; %bb.60:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_63
; %bb.61:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp415:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp416:
; %bb.62:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gDpr@PAGE
	str	d0, [x8, _gDpr@PAGEOFF]
	b	LBB18_79
LBB18_63:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp391:
	mov	x0, x24
	mov	x1, x26
Lloh616:
	adrp	x2, l__unnamed_cfstring_.510@PAGE
Lloh617:
	add	x2, x2, l__unnamed_cfstring_.510@PAGEOFF
	bl	_objc_msgSend
Ltmp392:
; %bb.64:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_75
; %bb.65:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp397:
	mov	x0, x21
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
Lloh618:
	adrp	x2, l__unnamed_cfstring_.513@PAGE
Lloh619:
	add	x2, x2, l__unnamed_cfstring_.513@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp398:
; %bb.66:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp399:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
Ltmp400:
; %bb.67:                               ;   in Loop: Header=BB18_12 Depth=2
	cmp	x0, #2
	b.lo	LBB18_74
; %bb.68:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp401:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp402:
; %bb.69:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp403:
	mov	x22, x0
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp404:
; %bb.70:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOffTop@PAGE
	str	d0, [x8, _gOffTop@PAGEOFF]
Ltmp405:
	mov	x0, x22
	bl	_objc_release
Ltmp406:
; %bb.71:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp407:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp408:
; %bb.72:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp409:
	mov	x22, x0
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp410:
; %bb.73:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gOffLeft@PAGE
	str	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp411:
	mov	x0, x22
	bl	_objc_release
Ltmp412:
LBB18_74:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp413:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp414:
	b	LBB18_79
LBB18_75:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp393:
	mov	x0, x24
	mov	x1, x26
Lloh620:
	adrp	x2, l__unnamed_cfstring_.516@PAGE
Lloh621:
	add	x2, x2, l__unnamed_cfstring_.516@PAGEOFF
	bl	_objc_msgSend
Ltmp394:
; %bb.76:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_79
; %bb.77:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp395:
	mov	x0, x21
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp396:
; %bb.78:                               ;   in Loop: Header=BB18_12 Depth=2
	adrp	x8, _gVH@PAGE
	str	d0, [x8, _gVH@PAGEOFF]
LBB18_79:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp435:
	mov	x0, x21
	bl	_objc_release
Ltmp436:
; %bb.80:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp437:
	mov	x0, x24
	bl	_objc_release
Ltmp438:
LBB18_81:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp439:
	mov	x0, x25
	bl	_objc_release
Ltmp440:
; %bb.82:                               ;   in Loop: Header=BB18_12 Depth=2
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	LBB18_12
; %bb.83:                               ;   in Loop: Header=BB18_11 Depth=1
Ltmp441:
	sub	x2, x29, #240
	add	x3, sp, #1296
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #344]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp442:
; %bb.84:                               ;   in Loop: Header=BB18_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB18_11
LBB18_85:
Ltmp443:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp444:
; %bb.86:
	ldr	x20, [sp, #336]                 ; 8-byte Folded Reload
LBB18_87:
Ltmp445:
	mov	x0, x20
	bl	_objc_release
Ltmp446:
LBB18_88:
Ltmp447:
	bl	_CACurrentMediaTime
Ltmp448:
; %bb.89:
Ltmp449:
	mov.16b	v8, v0
	bl	_sc_detect_rotation
Ltmp450:
; %bb.90:
	mov	x26, x0
	stp	xzr, xzr, [sp, #408]
Ltmp451:
	add	x0, sp, #416
	add	x1, sp, #408
	bl	_sc_window_size
Ltmp452:
; %bb.91:
	cmp	w26, #90
	mov	w8, #270                        ; =0x10e
	ldp	d1, d0, [sp, #408]
	fcvtzs	w9, d1
	fcvtzs	w10, d0
	ccmp	w26, w8, #4, ne
	csel	w27, w9, w10, eq
	csel	w23, w10, w9, eq
Lloh622:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh623:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #784]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh624:
	adrp	x8, _gShown@PAGE
	ldrb	w2, [x8, _gShown@PAGEOFF]
Lloh625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh626:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp453:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp454:
; %bb.92:
	ldr	x8, [sp, #392]                  ; 8-byte Folded Reload
	str	x8, [sp, #1040]
Lloh627:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh628:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
	str	x8, [sp, #792]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleReady@PAGE
	ldrb	w2, [x8, _gTitleReady@PAGEOFF]
Ltmp455:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp456:
; %bb.93:
	add	x19, sp, #1040
	ldr	x8, [sp, #384]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
Lloh629:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh630:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #800]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w2, [x8, _gTitleSeen@PAGEOFF]
Ltmp457:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp458:
; %bb.94:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh631:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh632:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #808]
Lloh633:
	adrp	x8, _gCustomHTML@PAGE
Lloh634:
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
Lloh635:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh636:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp459:
	bl	_objc_msgSend
Ltmp460:
; %bb.95:
Lloh637:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh638:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	add	x19, sp, #1040
Lloh639:
	adrp	x9, l__unnamed_cfstring_.118@PAGE
Lloh640:
	add	x9, x9, l__unnamed_cfstring_.118@PAGEOFF
Lloh641:
	adrp	x10, l__unnamed_cfstring_.121@PAGE
Lloh642:
	add	x10, x10, l__unnamed_cfstring_.121@PAGEOFF
	cmp	x0, #0
	csel	x9, x10, x9, eq
	stur	x9, [x19, #24]
Lloh643:
	adrp	x9, l__unnamed_cfstring_.124@PAGE
Lloh644:
	add	x9, x9, l__unnamed_cfstring_.124@PAGEOFF
Lloh645:
	adrp	x10, _gOwner@PAGE
Lloh646:
	ldr	x10, [x10, _gOwner@PAGEOFF]
Lloh647:
	adrp	x21, l__unnamed_cfstring_@PAGE
Lloh648:
	add	x21, x21, l__unnamed_cfstring_@PAGEOFF
	cmp	x10, #0
	csel	x10, x21, x10, eq
Lloh649:
	adrp	x11, l__unnamed_cfstring_.127@PAGE
Lloh650:
	add	x11, x11, l__unnamed_cfstring_.127@PAGEOFF
	str	x9, [sp, #816]
	str	x11, [sp, #824]
Lloh651:
	adrp	x9, _gTitleLast@PAGE
Lloh652:
	ldr	x9, [x9, _gTitleLast@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
	str	x10, [sp, #1072]
	str	x9, [sp, #1080]
	str	x8, [sp, #832]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh653:
	adrp	x8, _gFps@PAGE
Lloh654:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh655:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh656:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
Ltmp461:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp462:
; %bb.96:
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh657:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh658:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #840]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh659:
	adrp	x8, _gDrawFps@PAGE
Lloh660:
	ldr	d0, [x8, _gDrawFps@PAGEOFF]
Ltmp463:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp464:
; %bb.97:
	add	x19, sp, #1040
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh661:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh662:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #848]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh663:
	adrp	x8, _gTargetFps@PAGE
Lloh664:
	ldr	d0, [x8, _gTargetFps@PAGEOFF]
Ltmp465:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp466:
; %bb.98:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh665:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh666:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #856]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp467:
	bl	_sc_device_max_fps
Ltmp468:
; %bb.99:
Ltmp469:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp470:
; %bb.100:
	add	x8, sp, #1040
	ldr	x9, [sp, #344]                  ; 8-byte Folded Reload
	stur	x9, [x8, #72]
Lloh667:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh668:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #864]
Lloh669:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh670:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #704]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh671:
	adrp	x8, _gPrefFpsMin@PAGE
Lloh672:
	ldr	s0, [x8, _gPrefFpsMin@PAGEOFF]
Lloh673:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.144@PAGE
Lloh674:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.144@PAGEOFF]
Ltmp471:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp472:
; %bb.101:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [sp, #744]
Lloh675:
	adrp	x8, l__unnamed_cfstring_.147@PAGE
Lloh676:
	add	x8, x8, l__unnamed_cfstring_.147@PAGEOFF
	str	x8, [sp, #712]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh677:
	adrp	x8, _gPrefFpsMax@PAGE
Lloh678:
	ldr	s0, [x8, _gPrefFpsMax@PAGEOFF]
Ltmp473:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp474:
; %bb.102:
	add	x22, sp, #744
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	stur	x8, [x22, #8]
Lloh679:
	adrp	x8, l__unnamed_cfstring_.150@PAGE
Lloh680:
	add	x8, x8, l__unnamed_cfstring_.150@PAGEOFF
	str	x8, [sp, #720]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh681:
	adrp	x8, _gPrefFpsPreferred@PAGE
Lloh682:
	ldr	s0, [x8, _gPrefFpsPreferred@PAGEOFF]
Ltmp475:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp476:
; %bb.103:
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	stur	x8, [x22, #16]
Lloh683:
	adrp	x8, l__unnamed_cfstring_.153@PAGE
Lloh684:
	add	x8, x8, l__unnamed_cfstring_.153@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gPrefFpsApplied@PAGE
	ldrb	w2, [x8, _gPrefFpsApplied@PAGEOFF]
Ltmp477:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp478:
; %bb.104:
	add	x19, sp, #744
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh685:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh686:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
	str	x8, [sp, #736]
Lloh687:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh688:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh689:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh690:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
Ltmp479:
Lloh691:
	adrp	x2, _gPrefFpsSelector@PAGE
Lloh692:
	add	x2, x2, _gPrefFpsSelector@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp480:
; %bb.105:
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh693:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh694:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh695:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh696:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp481:
	add	x2, sp, #744
	add	x3, sp, #704
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp482:
; %bb.106:
	add	x8, sp, #1040
	ldr	x9, [sp, #296]                  ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh697:
	adrp	x8, l__unnamed_cfstring_.161@PAGE
Lloh698:
	add	x8, x8, l__unnamed_cfstring_.161@PAGEOFF
	str	x8, [sp, #872]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh699:
	adrp	x8, _gDrawMs@PAGE
Lloh700:
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Ltmp483:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp484:
; %bb.107:
Lloh701:
	adrp	x8, l__unnamed_cfstring_.164@PAGE
Lloh702:
	add	x8, x8, l__unnamed_cfstring_.164@PAGEOFF
	add	x19, sp, #1040
	ldr	x9, [sp, #288]                  ; 8-byte Folded Reload
	stur	x9, [x19, #88]
	str	x8, [sp, #880]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh703:
	adrp	x8, _gOpsCount@PAGE
Lloh704:
	ldr	w2, [x8, _gOpsCount@PAGEOFF]
Ltmp485:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp486:
; %bb.108:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	stur	x8, [x19, #96]
Lloh705:
	adrp	x8, l__unnamed_cfstring_.167@PAGE
Lloh706:
	add	x8, x8, l__unnamed_cfstring_.167@PAGEOFF
	str	x8, [sp, #888]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh707:
	adrp	x8, _gRenderRot@PAGE
Lloh708:
	ldr	w2, [x8, _gRenderRot@PAGEOFF]
Ltmp487:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp488:
; %bb.109:
	add	x19, sp, #1040
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	stur	x8, [x19, #104]
Lloh709:
	adrp	x8, l__unnamed_cfstring_.170@PAGE
Lloh710:
	add	x8, x8, l__unnamed_cfstring_.170@PAGEOFF
	str	x8, [sp, #896]
Lloh711:
	adrp	x8, l__unnamed_cfstring_.173@PAGE
Lloh712:
	add	x8, x8, l__unnamed_cfstring_.173@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh713:
	adrp	x8, _gViewW@PAGE
Lloh714:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp489:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp490:
; %bb.110:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	str	x8, [sp, #656]
Lloh715:
	adrp	x8, l__unnamed_cfstring_.176@PAGE
Lloh716:
	add	x8, x8, l__unnamed_cfstring_.176@PAGEOFF
	str	x8, [sp, #616]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh717:
	adrp	x8, _gViewH@PAGE
Lloh718:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp491:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp492:
; %bb.111:
Lloh719:
	adrp	x8, l__unnamed_cfstring_.179@PAGE
Lloh720:
	add	x8, x8, l__unnamed_cfstring_.179@PAGEOFF
	add	x22, sp, #656
	ldr	x9, [sp, #256]                  ; 8-byte Folded Reload
	stur	x9, [x22, #8]
	str	x8, [sp, #624]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh721:
	adrp	x8, _gDpr@PAGE
Lloh722:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp493:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp494:
; %bb.112:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	stur	x8, [x22, #16]
Lloh723:
	adrp	x8, l__unnamed_cfstring_.182@PAGE
Lloh724:
	add	x8, x8, l__unnamed_cfstring_.182@PAGEOFF
	str	x8, [sp, #632]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh725:
	adrp	x8, _gOffTop@PAGE
Lloh726:
	ldr	d0, [x8, _gOffTop@PAGEOFF]
Ltmp495:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp496:
; %bb.113:
	add	x22, sp, #656
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	stur	x8, [x22, #24]
Lloh727:
	adrp	x8, l__unnamed_cfstring_.185@PAGE
Lloh728:
	add	x8, x8, l__unnamed_cfstring_.185@PAGEOFF
	str	x8, [sp, #640]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh729:
	adrp	x8, _gOffLeft@PAGE
Lloh730:
	ldr	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp497:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp498:
; %bb.114:
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	stur	x8, [x22, #32]
Lloh731:
	adrp	x8, l__unnamed_cfstring_.188@PAGE
Lloh732:
	add	x8, x8, l__unnamed_cfstring_.188@PAGEOFF
	str	x8, [sp, #648]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh733:
	adrp	x8, _gVH@PAGE
Lloh734:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp499:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp500:
; %bb.115:
	add	x8, sp, #656
	ldr	x9, [sp, #224]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh735:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh736:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp501:
	add	x2, sp, #656
	add	x3, sp, #608
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp502:
; %bb.116:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	stur	x8, [x19, #112]
Lloh737:
	adrp	x8, l__unnamed_cfstring_.191@PAGE
Lloh738:
	add	x8, x8, l__unnamed_cfstring_.191@PAGEOFF
	str	x8, [sp, #904]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh739:
	adrp	x8, _gPushes@PAGE
Lloh740:
	ldr	x2, [x8, _gPushes@PAGEOFF]
Lloh741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh742:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp503:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp504:
; %bb.117:
	add	x22, sp, #1040
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	stur	x8, [x22, #120]
Lloh743:
	adrp	x8, l__unnamed_cfstring_.196@PAGE
Lloh744:
	add	x8, x8, l__unnamed_cfstring_.196@PAGEOFF
	str	x8, [sp, #912]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh745:
	adrp	x8, _gDropped@PAGE
Lloh746:
	ldr	x2, [x8, _gDropped@PAGEOFF]
Ltmp505:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp506:
; %bb.118:
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	stur	x8, [x22, #128]
Lloh747:
	adrp	x8, l__unnamed_cfstring_.199@PAGE
Lloh748:
	add	x8, x8, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #920]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh749:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh750:
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Ltmp507:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp508:
; %bb.119:
	add	x22, sp, #1040
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	stur	x8, [x22, #136]
Lloh751:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh752:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
	str	x8, [sp, #928]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh753:
	adrp	x8, _gLastSendMs@PAGE
Lloh754:
	ldr	d0, [x8, _gLastSendMs@PAGEOFF]
Ltmp509:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp510:
; %bb.120:
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	stur	x8, [x22, #144]
Lloh755:
	adrp	x8, l__unnamed_cfstring_.205@PAGE
Lloh756:
	add	x8, x8, l__unnamed_cfstring_.205@PAGEOFF
	str	x8, [sp, #936]
Lloh757:
	adrp	x8, _gLastSendAt@PAGE
Lloh758:
	ldr	d9, [x8, _gLastSendAt@PAGEOFF]
	fcmp	d9, #0.0
	b.le	LBB18_122
; %bb.121:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d9
Lloh759:
	adrp	x8, lCPI18_0@PAGE
Lloh760:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp511:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp512:
	b	LBB18_123
LBB18_122:
Lloh761:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh762:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_123:
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #1192]
Lloh763:
	adrp	x8, l__unnamed_cfstring_.209@PAGE
Lloh764:
	add	x8, x8, l__unnamed_cfstring_.209@PAGEOFF
	str	x8, [sp, #944]
Lloh765:
	adrp	x8, _gLastDropAt@PAGE
Lloh766:
	ldr	d10, [x8, _gLastDropAt@PAGEOFF]
	fcmp	d10, #0.0
	b.le	LBB18_125
; %bb.124:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d10
Lloh767:
	adrp	x8, lCPI18_0@PAGE
Lloh768:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp513:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp514:
	b	LBB18_126
LBB18_125:
Lloh769:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh770:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_126:
Lloh771:
	adrp	x8, l__unnamed_cfstring_.212@PAGE
Lloh772:
	add	x8, x8, l__unnamed_cfstring_.212@PAGEOFF
Lloh773:
	adrp	x9, _gLastDropReason@PAGE
Lloh774:
	ldr	x9, [x9, _gLastDropReason@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
Lloh775:
	adrp	x10, l__unnamed_cfstring_.215@PAGE
Lloh776:
	add	x10, x10, l__unnamed_cfstring_.215@PAGEOFF
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #1200]
	str	x9, [sp, #1208]
	str	x8, [sp, #952]
	str	x10, [sp, #960]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gBackpressured@PAGE
	ldrb	w2, [x8, _gBackpressured@PAGEOFF]
Ltmp515:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp516:
; %bb.127:
	add	x22, sp, #1040
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	stur	x8, [x22, #176]
Lloh777:
	adrp	x8, l__unnamed_cfstring_.218@PAGE
Lloh778:
	add	x8, x8, l__unnamed_cfstring_.218@PAGEOFF
	str	x8, [sp, #968]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh779:
	adrp	x8, _gProbeSends@PAGE
Lloh780:
	ldr	x2, [x8, _gProbeSends@PAGEOFF]
Ltmp517:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp518:
; %bb.128:
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	stur	x8, [x22, #184]
Lloh781:
	adrp	x8, l__unnamed_cfstring_.221@PAGE
Lloh782:
	add	x8, x8, l__unnamed_cfstring_.221@PAGEOFF
	str	x8, [sp, #976]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh783:
	adrp	x8, _gBackpressureDrops@PAGE
Lloh784:
	ldr	x2, [x8, _gBackpressureDrops@PAGEOFF]
Ltmp519:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp520:
; %bb.129:
	add	x19, sp, #1040
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	stur	x8, [x19, #192]
Lloh785:
	adrp	x8, l__unnamed_cfstring_.224@PAGE
Lloh786:
	add	x8, x8, l__unnamed_cfstring_.224@PAGEOFF
Lloh787:
	adrp	x9, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh788:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_@PAGEOFF
Lloh789:
	adrp	x10, l__unnamed_cfstring_.227@PAGE
Lloh790:
	add	x10, x10, l__unnamed_cfstring_.227@PAGEOFF
	str	x8, [sp, #984]
	str	x10, [sp, #992]
Lloh791:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.229@PAGE
Lloh792:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.229@PAGEOFF
	str	x9, [sp, #1240]
	str	x8, [sp, #1248]
Lloh793:
	adrp	x8, l__unnamed_cfstring_.232@PAGE
Lloh794:
	add	x8, x8, l__unnamed_cfstring_.232@PAGEOFF
	str	x8, [sp, #1000]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh795:
	adrp	x8, _gLastBytes@PAGE
Lloh796:
	ldr	x2, [x8, _gLastBytes@PAGEOFF]
Lloh797:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh798:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
Ltmp521:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp522:
; %bb.130:
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	stur	x8, [x19, #216]
Lloh799:
	adrp	x8, l__unnamed_cfstring_.237@PAGE
Lloh800:
	add	x8, x8, l__unnamed_cfstring_.237@PAGEOFF
	str	x8, [sp, #1008]
Lloh801:
	adrp	x8, _gLastTitleChange@PAGE
Lloh802:
	ldr	d11, [x8, _gLastTitleChange@PAGEOFF]
	fcmp	d11, #0.0
	b.le	LBB18_132
; %bb.131:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d11
Lloh803:
	adrp	x8, lCPI18_0@PAGE
Lloh804:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp523:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp524:
	b	LBB18_133
LBB18_132:
Lloh805:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh806:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_133:
Lloh807:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh808:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
Lloh809:
	adrp	x9, _gLastError@PAGE
Lloh810:
	ldr	x9, [x9, _gLastError@PAGEOFF]
	cmp	x9, #0
	csel	x9, x21, x9, eq
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #1264]
	str	x9, [sp, #1272]
Lloh811:
	adrp	x9, l__unnamed_cfstring_.243@PAGE
Lloh812:
	add	x9, x9, l__unnamed_cfstring_.243@PAGEOFF
	str	x8, [sp, #1016]
	str	x9, [sp, #1024]
Lloh813:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh814:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #432]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp525:
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp526:
; %bb.134:
Lloh815:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh816:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	ldr	x9, [sp, #144]                  ; 8-byte Folded Reload
	str	x9, [sp, #520]
	str	x8, [sp, #440]
Lloh817:
	adrp	x8, _gRotationSource@PAGE
Lloh818:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB18_136
; %bb.135:
Lloh819:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh820:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB18_137
LBB18_136:
Lloh821:
	adrp	x8, l__unnamed_cfstring_.456@PAGE
Lloh822:
	add	x8, x8, l__unnamed_cfstring_.456@PAGEOFF
LBB18_137:
	str	x8, [sp, #528]
Lloh823:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh824:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #448]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh825:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh826:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp527:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp528:
; %bb.138:
	add	x19, sp, #520
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh827:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh828:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #456]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh829:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh830:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp529:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp530:
; %bb.139:
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh831:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh832:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #464]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh833:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh834:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp531:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp532:
; %bb.140:
	add	x19, sp, #520
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh835:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh836:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #472]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh837:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh838:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp533:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp534:
; %bb.141:
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	stur	x8, [x19, #40]
Lloh839:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh840:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #480]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh841:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh842:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp535:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp536:
; %bb.142:
	add	x19, sp, #520
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh843:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh844:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #488]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #416]
Ltmp537:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp538:
; %bb.143:
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh845:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh846:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #496]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #408]
Ltmp539:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp540:
; %bb.144:
	add	x19, sp, #520
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh847:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh848:
	add	x8, x8, l__unnamed_cfstring_.94@PAGEOFF
	str	x8, [sp, #504]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp541:
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp542:
; %bb.145:
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh849:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh850:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x8, [sp, #512]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp543:
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp544:
; %bb.146:
	add	x8, sp, #520
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh851:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh852:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp545:
	add	x2, sp, #520
	add	x3, sp, #432
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
Ltmp546:
; %bb.147:
Lloh853:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh854:
	add	x8, x8, l__unnamed_cfstring_.246@PAGEOFF
	ldr	x9, [sp, #64]                   ; 8-byte Folded Reload
	str	x9, [sp, #1280]
	str	x8, [sp, #1032]
	adrp	x21, _gWin@PAGE
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh855:
	adrp	x26, ___NSDictionary0__struct@GOTPAGE
Lloh856:
	ldr	x26, [x26, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB18_181
; %bb.148:
Lloh857:
	adrp	x8, _gRoot@PAGE
Lloh858:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB18_181
; %bb.149:
Ltmp547:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp548:
; %bb.150:
	ldr	x0, [x21, _gWin@PAGEOFF]
	str	xzr, [sp, #424]
Ltmp550:
	add	x1, sp, #424
	bl	_sc_probe_remote_hit_test
Ltmp551:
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
Ltmp553:
	bl	_CGRectGetMidX
Ltmp554:
; %bb.152:
	mov.16b	v8, v0
	ldr	d0, [x22, _gBounds.0@PAGEOFF]
	ldr	d1, [x26, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
	ldr	d3, [x28, _gBounds.3@PAGEOFF]
Ltmp555:
	bl	_CGRectGetMidY
Ltmp556:
; %bb.153:
	mov.16b	v1, v0
Lloh859:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh860:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
Ltmp557:
	mov	x0, x19
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp558:
; %bb.154:
	cmp	x0, #0
	cset	w28, eq
Ltmp560:
	bl	_objc_release
Ltmp561:
LBB18_155:
Lloh861:
	adrp	x8, l__unnamed_cfstring_.519@PAGE
Lloh862:
	add	x8, x8, l__unnamed_cfstring_.519@PAGEOFF
	stur	x8, [x29, #-240]
Lloh863:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh864:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB18_157
; %bb.156:
Lloh865:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh866:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp562:
	bl	_objc_msgSend
Ltmp563:
LBB18_157:
Lloh867:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh868:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp564:
	str	x0, [sp]
Lloh869:
	adrp	x2, l__unnamed_cfstring_.522@PAGE
Lloh870:
	add	x2, x2, l__unnamed_cfstring_.522@PAGEOFF
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp565:
; %bb.158:
Lloh871:
	adrp	x8, l__unnamed_cfstring_.525@PAGE
Lloh872:
	add	x8, x8, l__unnamed_cfstring_.525@PAGEOFF
Lloh873:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh874:
	adrp	x9, l__unnamed_cfstring_.528@PAGE
Lloh875:
	add	x9, x9, l__unnamed_cfstring_.528@PAGEOFF
Lloh876:
	adrp	x10, l__unnamed_cfstring_.252@PAGE
Lloh877:
	add	x10, x10, l__unnamed_cfstring_.252@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh878:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh879:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #24]                  ; 8-byte Folded Reload
	str	x10, [sp, #1296]
	str	x9, [sp, #1304]
Lloh880:
	adrp	x9, l__unnamed_cfstring_.531@PAGE
Lloh881:
	add	x9, x9, l__unnamed_cfstring_.531@PAGEOFF
	stp	x8, x9, [x29, #-232]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp566:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp567:
; %bb.159:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	str	x8, [sp, #1312]
Lloh882:
	adrp	x8, l__unnamed_cfstring_.534@PAGE
Lloh883:
	add	x8, x8, l__unnamed_cfstring_.534@PAGEOFF
	stur	x8, [x29, #-216]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp568:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp569:
; %bb.160:
	mov	x22, x0
	str	x0, [sp, #1320]
Lloh884:
	adrp	x8, l__unnamed_cfstring_.537@PAGE
Lloh885:
	add	x8, x8, l__unnamed_cfstring_.537@PAGEOFF
	stur	x8, [x29, #-208]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp570:
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp571:
; %bb.161:
	mov	x27, x0
	str	x0, [sp, #1328]
Lloh886:
	adrp	x8, l__unnamed_cfstring_.540@PAGE
Lloh887:
	add	x8, x8, l__unnamed_cfstring_.540@PAGEOFF
	stur	x8, [x29, #-200]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp572:
	mov	x1, x24
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp573:
; %bb.162:
	mov	x28, x0
Lloh888:
	adrp	x8, l__unnamed_cfstring_.543@PAGE
Lloh889:
	add	x8, x8, l__unnamed_cfstring_.543@PAGEOFF
Lloh890:
	adrp	x9, l__unnamed_cfstring_.343@PAGE
Lloh891:
	add	x9, x9, l__unnamed_cfstring_.343@PAGEOFF
	ldr	x10, [sp, #8]                   ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh892:
	adrp	x10, l__unnamed_cfstring_.546@PAGE
Lloh893:
	add	x10, x10, l__unnamed_cfstring_.546@PAGEOFF
	str	x0, [sp, #1336]
	str	x9, [sp, #1344]
	stp	x8, x10, [x29, #-192]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp574:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp575:
; %bb.163:
	mov	x24, x0
Lloh894:
	adrp	x8, l__unnamed_cfstring_.549@PAGE
Lloh895:
	add	x8, x8, l__unnamed_cfstring_.549@PAGEOFF
	str	x0, [sp, #1352]
	stur	x8, [x29, #-176]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh896:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.551@PAGE
Lloh897:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.551@PAGEOFF]
Ltmp576:
	bl	_objc_msgSend
Ltmp577:
; %bb.164:
	mov	x2, x0
Lloh898:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.553@PAGE
Lloh899:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.553@PAGEOFF]
Ltmp578:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp579:
; %bb.165:
	mov	x21, x0
	str	x0, [sp, #1360]
Lloh900:
	adrp	x8, l__unnamed_cfstring_.556@PAGE
Lloh901:
	add	x8, x8, l__unnamed_cfstring_.556@PAGEOFF
	stur	x8, [x29, #-168]
Lloh902:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh903:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh904:
	adrp	x8, _gWebViewRemote@PAGE
Lloh905:
	ldr	x8, [x8, _gWebViewRemote@PAGEOFF]
Ltmp580:
	str	x8, [sp]
Lloh906:
	adrp	x2, l__unnamed_cfstring_.522@PAGE
Lloh907:
	add	x2, x2, l__unnamed_cfstring_.522@PAGEOFF
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp581:
; %bb.166:
	mov	x19, x0
	str	x0, [sp, #1368]
Lloh908:
	adrp	x8, l__unnamed_cfstring_.559@PAGE
Lloh909:
	add	x8, x8, l__unnamed_cfstring_.559@PAGEOFF
	stur	x8, [x29, #-160]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [x23, _gBounds.2@PAGEOFF]
Ltmp582:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp583:
; %bb.167:
	mov	x23, x0
	str	x0, [sp, #1376]
Lloh910:
	adrp	x8, l__unnamed_cfstring_.562@PAGE
Lloh911:
	add	x8, x8, l__unnamed_cfstring_.562@PAGEOFF
	stur	x8, [x29, #-152]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh912:
	adrp	x8, _gBounds.3@PAGE
Lloh913:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp584:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp585:
; %bb.168:
	mov	x25, x0
	str	x0, [sp, #1384]
Lloh914:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh915:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp586:
	add	x2, sp, #1296
	sub	x3, x29, #240
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp587:
; %bb.169:
Ltmp589:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
Ltmp590:
; %bb.170:
Ltmp591:
	mov	x0, x23
	bl	_objc_release
Ltmp592:
; %bb.171:
Ltmp593:
	mov	x0, x19
	bl	_objc_release
Ltmp594:
; %bb.172:
Ltmp595:
	mov	x0, x21
	bl	_objc_release
Ltmp596:
; %bb.173:
Ltmp597:
	mov	x0, x24
	bl	_objc_release
Ltmp598:
; %bb.174:
Ltmp599:
	mov	x0, x28
	bl	_objc_release
Ltmp600:
; %bb.175:
Ltmp601:
	mov	x0, x27
	bl	_objc_release
Ltmp602:
; %bb.176:
Ltmp603:
	mov	x0, x22
	bl	_objc_release
Ltmp604:
; %bb.177:
Ltmp605:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp606:
; %bb.178:
Ltmp607:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp608:
; %bb.179:
Ltmp609:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp610:
; %bb.180:
Ltmp611:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp612:
LBB18_181:
	fcmp	d11, #0.0
	cset	w19, gt
	str	x26, [sp, #1288]
Lloh916:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh917:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp613:
	add	x2, sp, #1040
	add	x3, sp, #784
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #32                         ; =0x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp614:
; %bb.182:
Ltmp615:
	mov	x20, x0
	mov	x0, x26
	bl	_objc_release
Ltmp616:
; %bb.183:
Ltmp617:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp618:
; %bb.184:
Ltmp619:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp620:
; %bb.185:
Ltmp621:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp622:
; %bb.186:
Ltmp623:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp624:
; %bb.187:
Ltmp625:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp626:
; %bb.188:
Ltmp627:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp628:
; %bb.189:
Ltmp629:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp630:
; %bb.190:
Ltmp631:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp632:
; %bb.191:
Ltmp633:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp634:
; %bb.192:
Ltmp635:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp636:
; %bb.193:
Ltmp637:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp638:
; %bb.194:
	cbz	w19, LBB18_196
; %bb.195:
Ltmp639:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp640:
LBB18_196:
	fcmp	d10, #0.0
	cset	w19, gt
Ltmp641:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp642:
; %bb.197:
Ltmp643:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp644:
; %bb.198:
Ltmp645:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp646:
; %bb.199:
Ltmp647:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp648:
; %bb.200:
	cbz	w19, LBB18_202
; %bb.201:
Ltmp649:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp650:
LBB18_202:
	fcmp	d9, #0.0
	b.le	LBB18_204
; %bb.203:
Ltmp651:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp652:
LBB18_204:
Ltmp653:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp654:
; %bb.205:
Ltmp655:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp656:
; %bb.206:
Ltmp657:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp658:
; %bb.207:
Ltmp659:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp660:
; %bb.208:
Ltmp661:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp662:
; %bb.209:
Ltmp663:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp664:
; %bb.210:
Ltmp665:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp666:
; %bb.211:
Ltmp667:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp668:
; %bb.212:
Ltmp669:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp670:
; %bb.213:
Ltmp671:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp672:
; %bb.214:
Ltmp673:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp674:
; %bb.215:
Ltmp675:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp676:
; %bb.216:
Ltmp677:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp678:
; %bb.217:
Ltmp679:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp680:
; %bb.218:
Ltmp681:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp682:
; %bb.219:
Ltmp683:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp684:
; %bb.220:
Ltmp685:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp686:
; %bb.221:
Ltmp687:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp688:
; %bb.222:
Ltmp689:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp690:
; %bb.223:
Ltmp691:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp692:
; %bb.224:
Ltmp693:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp694:
; %bb.225:
Ltmp695:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp696:
; %bb.226:
Ltmp697:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp698:
; %bb.227:
Ltmp699:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp700:
; %bb.228:
Ltmp701:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp702:
; %bb.229:
Ltmp703:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp704:
; %bb.230:
Ltmp705:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp706:
; %bb.231:
	ldur	x8, [x29, #-136]
Lloh918:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh919:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh920:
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
	tbz	x16, #62, Ltmp842
	brk	#0xc471
Ltmp842:
	b	_objc_autoreleaseReturnValue
LBB18_233:
	bl	___stack_chk_fail
LBB18_234:
Ltmp552:
	b	LBB18_241
LBB18_235:
Ltmp549:
	b	LBB18_241
LBB18_236:
Ltmp350:
	cmp	w1, #1
	b.ne	LBB18_244
; %bb.237:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB18_87
LBB18_238:
Ltmp559:
	cmp	w1, #1
	b.ne	LBB18_241
; %bb.239:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w28, #1                         ; =0x1
	b	LBB18_155
LBB18_240:
Ltmp588:
LBB18_241:
	cmp	w1, #1
	b.ne	LBB18_244
; %bb.242:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh921:
	adrp	x26, ___NSDictionary0__struct@GOTPAGE
Lloh922:
	ldr	x26, [x26, ___NSDictionary0__struct@GOTPAGEOFF]
	b	LBB18_181
LBB18_243:
Ltmp707:
LBB18_244:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpLdrGotLdr	Lloh551, Lloh552, Lloh553
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpAdd	Lloh562, Lloh563
	.loh AdrpAdrp	Lloh564, Lloh566
	.loh AdrpLdr	Lloh564, Lloh565
	.loh AdrpLdr	Lloh574, Lloh575
	.loh AdrpAdd	Lloh572, Lloh573
	.loh AdrpLdr	Lloh570, Lloh571
	.loh AdrpAdrp	Lloh569, Lloh570
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdr	Lloh590, Lloh591
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpAdrp	Lloh586, Lloh588
	.loh AdrpLdr	Lloh586, Lloh587
	.loh AdrpAdrp	Lloh584, Lloh586
	.loh AdrpLdr	Lloh584, Lloh585
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpAdrp	Lloh580, Lloh582
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpAdrp	Lloh578, Lloh580
	.loh AdrpLdr	Lloh578, Lloh579
	.loh AdrpAdrp	Lloh576, Lloh578
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpAdd	Lloh596, Lloh597
	.loh AdrpAdd	Lloh598, Lloh599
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
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpAdrp	Lloh624, Lloh625
	.loh AdrpAdd	Lloh622, Lloh623
	.loh AdrpAdd	Lloh627, Lloh628
	.loh AdrpAdd	Lloh629, Lloh630
	.loh AdrpLdr	Lloh635, Lloh636
	.loh AdrpAdrp	Lloh633, Lloh635
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpLdr	Lloh655, Lloh656
	.loh AdrpAdrp	Lloh653, Lloh655
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpLdr	Lloh651, Lloh652
	.loh AdrpAdd	Lloh649, Lloh650
	.loh AdrpAdd	Lloh647, Lloh648
	.loh AdrpLdr	Lloh645, Lloh646
	.loh AdrpAdd	Lloh643, Lloh644
	.loh AdrpAdd	Lloh641, Lloh642
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpAdd	Lloh637, Lloh638
	.loh AdrpLdr	Lloh659, Lloh660
	.loh AdrpAdd	Lloh657, Lloh658
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpAdd	Lloh661, Lloh662
	.loh AdrpAdd	Lloh665, Lloh666
	.loh AdrpLdr	Lloh673, Lloh674
	.loh AdrpAdrp	Lloh671, Lloh673
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpAdd	Lloh667, Lloh668
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpAdd	Lloh675, Lloh676
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpAdd	Lloh679, Lloh680
	.loh AdrpAdd	Lloh683, Lloh684
	.loh AdrpAdd	Lloh691, Lloh692
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpAdrp	Lloh687, Lloh689
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpAdd	Lloh685, Lloh686
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpAdrp	Lloh693, Lloh695
	.loh AdrpLdr	Lloh693, Lloh694
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpAdd	Lloh701, Lloh702
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpAdd	Lloh705, Lloh706
	.loh AdrpLdr	Lloh713, Lloh714
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpLdr	Lloh721, Lloh722
	.loh AdrpAdd	Lloh719, Lloh720
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpLdr	Lloh729, Lloh730
	.loh AdrpAdd	Lloh727, Lloh728
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpAdd	Lloh731, Lloh732
	.loh AdrpLdr	Lloh735, Lloh736
	.loh AdrpLdr	Lloh741, Lloh742
	.loh AdrpAdrp	Lloh739, Lloh741
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpLdr	Lloh745, Lloh746
	.loh AdrpAdd	Lloh743, Lloh744
	.loh AdrpLdr	Lloh749, Lloh750
	.loh AdrpAdd	Lloh747, Lloh748
	.loh AdrpLdr	Lloh753, Lloh754
	.loh AdrpAdd	Lloh751, Lloh752
	.loh AdrpLdr	Lloh757, Lloh758
	.loh AdrpAdd	Lloh755, Lloh756
	.loh AdrpLdr	Lloh759, Lloh760
	.loh AdrpAdd	Lloh761, Lloh762
	.loh AdrpLdr	Lloh765, Lloh766
	.loh AdrpAdd	Lloh763, Lloh764
	.loh AdrpLdr	Lloh767, Lloh768
	.loh AdrpAdd	Lloh769, Lloh770
	.loh AdrpAdd	Lloh775, Lloh776
	.loh AdrpLdr	Lloh773, Lloh774
	.loh AdrpAdd	Lloh771, Lloh772
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpAdd	Lloh777, Lloh778
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpAdd	Lloh781, Lloh782
	.loh AdrpLdr	Lloh797, Lloh798
	.loh AdrpAdrp	Lloh795, Lloh797
	.loh AdrpLdr	Lloh795, Lloh796
	.loh AdrpAdd	Lloh793, Lloh794
	.loh AdrpAdd	Lloh791, Lloh792
	.loh AdrpAdd	Lloh789, Lloh790
	.loh AdrpAdd	Lloh787, Lloh788
	.loh AdrpAdd	Lloh785, Lloh786
	.loh AdrpLdr	Lloh801, Lloh802
	.loh AdrpAdd	Lloh799, Lloh800
	.loh AdrpLdr	Lloh803, Lloh804
	.loh AdrpAdd	Lloh805, Lloh806
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpAdd	Lloh811, Lloh812
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpAdd	Lloh807, Lloh808
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpAdd	Lloh815, Lloh816
	.loh AdrpAdd	Lloh819, Lloh820
	.loh AdrpAdd	Lloh821, Lloh822
	.loh AdrpLdr	Lloh825, Lloh826
	.loh AdrpAdd	Lloh823, Lloh824
	.loh AdrpLdr	Lloh829, Lloh830
	.loh AdrpAdd	Lloh827, Lloh828
	.loh AdrpLdr	Lloh833, Lloh834
	.loh AdrpAdd	Lloh831, Lloh832
	.loh AdrpLdr	Lloh837, Lloh838
	.loh AdrpAdd	Lloh835, Lloh836
	.loh AdrpLdr	Lloh841, Lloh842
	.loh AdrpAdd	Lloh839, Lloh840
	.loh AdrpAdd	Lloh843, Lloh844
	.loh AdrpAdd	Lloh845, Lloh846
	.loh AdrpAdd	Lloh847, Lloh848
	.loh AdrpAdd	Lloh849, Lloh850
	.loh AdrpLdr	Lloh851, Lloh852
	.loh AdrpLdrGot	Lloh855, Lloh856
	.loh AdrpAdd	Lloh853, Lloh854
	.loh AdrpLdr	Lloh857, Lloh858
	.loh AdrpLdr	Lloh859, Lloh860
	.loh AdrpLdr	Lloh863, Lloh864
	.loh AdrpAdd	Lloh861, Lloh862
	.loh AdrpLdr	Lloh865, Lloh866
	.loh AdrpAdd	Lloh869, Lloh870
	.loh AdrpLdr	Lloh867, Lloh868
	.loh AdrpAdd	Lloh880, Lloh881
	.loh AdrpLdr	Lloh878, Lloh879
	.loh AdrpAdd	Lloh876, Lloh877
	.loh AdrpAdd	Lloh874, Lloh875
	.loh AdrpAdrp	Lloh873, Lloh874
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpAdd	Lloh882, Lloh883
	.loh AdrpAdd	Lloh884, Lloh885
	.loh AdrpAdd	Lloh886, Lloh887
	.loh AdrpAdd	Lloh892, Lloh893
	.loh AdrpAdd	Lloh890, Lloh891
	.loh AdrpAdd	Lloh888, Lloh889
	.loh AdrpLdr	Lloh896, Lloh897
	.loh AdrpAdd	Lloh894, Lloh895
	.loh AdrpLdr	Lloh898, Lloh899
	.loh AdrpAdd	Lloh906, Lloh907
	.loh AdrpLdr	Lloh904, Lloh905
	.loh AdrpAdrp	Lloh902, Lloh904
	.loh AdrpLdr	Lloh902, Lloh903
	.loh AdrpAdd	Lloh900, Lloh901
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpLdr	Lloh912, Lloh913
	.loh AdrpAdd	Lloh910, Lloh911
	.loh AdrpLdr	Lloh914, Lloh915
	.loh AdrpLdr	Lloh916, Lloh917
	.loh AdrpLdrGotLdr	Lloh918, Lloh919, Lloh920
	.loh AdrpLdrGot	Lloh921, Lloh922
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
	.uleb128 Ltmp348-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp349-Ltmp348                ;   Call between Ltmp348 and Ltmp349
	.uleb128 Ltmp350-Lfunc_begin10          ;     jumps to Ltmp350
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp349-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp351-Ltmp349                ;   Call between Ltmp349 and Ltmp351
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp546-Ltmp351                ;   Call between Ltmp351 and Ltmp546
	.uleb128 Ltmp707-Lfunc_begin10          ;     jumps to Ltmp707
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp547-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp548-Ltmp547                ;   Call between Ltmp547 and Ltmp548
	.uleb128 Ltmp549-Lfunc_begin10          ;     jumps to Ltmp549
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp550-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp551-Ltmp550                ;   Call between Ltmp550 and Ltmp551
	.uleb128 Ltmp552-Lfunc_begin10          ;     jumps to Ltmp552
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp551-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp553-Ltmp551                ;   Call between Ltmp551 and Ltmp553
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp553-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp558-Ltmp553                ;   Call between Ltmp553 and Ltmp558
	.uleb128 Ltmp559-Lfunc_begin10          ;     jumps to Ltmp559
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp560-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp561-Ltmp560                ;   Call between Ltmp560 and Ltmp561
	.uleb128 Ltmp707-Lfunc_begin10          ;     jumps to Ltmp707
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp562-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp587-Ltmp562                ;   Call between Ltmp562 and Ltmp587
	.uleb128 Ltmp588-Lfunc_begin10          ;     jumps to Ltmp588
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp589-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp706-Ltmp589                ;   Call between Ltmp589 and Ltmp706
	.uleb128 Ltmp707-Lfunc_begin10          ;     jumps to Ltmp707
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp706-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Lfunc_end10-Ltmp706            ;   Call between Ltmp706 and Lfunc_end10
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
Ltmp843:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp843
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
Lloh923:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh924:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh925:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh926:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB19_2
; %bb.1:
	str	x19, [sp]
Lloh927:
	adrp	x0, l__unnamed_cfstring_.292@PAGE
Lloh928:
	add	x0, x0, l__unnamed_cfstring_.292@PAGEOFF
	bl	_rl_log
LBB19_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp844
	brk	#0xc471
Ltmp844:
	b	_objc_release
	.loh AdrpLdr	Lloh925, Lloh926
	.loh AdrpLdr	Lloh923, Lloh924
	.loh AdrpAdd	Lloh927, Lloh928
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
Lloh929:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh930:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh931:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh932:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGE
Lloh933:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.293@PAGEOFF]
Lloh934:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh935:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
Ltmp708:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp709:
; %bb.1:
Ltmp710:
	mov	x19, x0
Lloh936:
	adrp	x0, l__unnamed_cfstring_.298@PAGE
Lloh937:
	add	x0, x0, l__unnamed_cfstring_.298@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp711:
; %bb.2:
Ltmp712:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp713:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.308@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB20_26
; %bb.4:
Ltmp715:
Lloh938:
	adrp	x0, l__unnamed_cfstring_.298@PAGE
Lloh939:
	add	x0, x0, l__unnamed_cfstring_.298@PAGEOFF
	bl	_NSSelectorFromString
Ltmp716:
; %bb.5:
	mov	x2, x0
Lloh940:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh941:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
Ltmp717:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp718:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp720:
Lloh942:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh943:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp721:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB20_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh944:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh945:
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
Ltmp723:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp724:
LBB20_12:                               ;   in Loop: Header=BB20_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp726:
	bl	_NSSelectorFromString
Ltmp727:
; %bb.13:                               ;   in Loop: Header=BB20_10 Depth=2
	cbz	x28, LBB20_21
; %bb.14:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp728:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp729:
; %bb.15:                               ;   in Loop: Header=BB20_10 Depth=2
	tbz	w0, #0, LBB20_21
; %bb.16:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp731:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp732:
; %bb.17:                               ;   in Loop: Header=BB20_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.309@PAGEOFF]
Ltmp733:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp734:
; %bb.18:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp735:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp736:
; %bb.19:                               ;   in Loop: Header=BB20_10 Depth=2
	tbnz	w0, #0, LBB20_50
; %bb.20:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp738:
	mov	x0, x21
	bl	_objc_release
Ltmp739:
LBB20_21:                               ;   in Loop: Header=BB20_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB20_10
; %bb.22:                               ;   in Loop: Header=BB20_9 Depth=1
Ltmp740:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp741:
; %bb.23:                               ;   in Loop: Header=BB20_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB20_9
LBB20_24:
Ltmp743:
	mov	x0, x28
	bl	_objc_release
Ltmp744:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB20_26:
Ltmp745:
Lloh946:
	adrp	x0, l__unnamed_cfstring_.312@PAGE
Lloh947:
	add	x0, x0, l__unnamed_cfstring_.312@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp746:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh948:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh949:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
Ltmp748:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp749:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp750:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp751:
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
Lloh950:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh951:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
LBB20_32:                               ;   Parent Loop BB20_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB20_34
; %bb.33:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp753:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp754:
LBB20_34:                               ;   in Loop: Header=BB20_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.309@PAGEOFF]
Ltmp755:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp756:
; %bb.35:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp757:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp758:
; %bb.36:                               ;   in Loop: Header=BB20_32 Depth=2
	tbz	w0, #0, LBB20_45
; %bb.37:                               ;   in Loop: Header=BB20_32 Depth=2
	cbz	x22, LBB20_40
; %bb.38:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp760:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp761:
; %bb.39:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	x27, x0
	b	LBB20_41
LBB20_40:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB20_41:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp762:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp763:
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
Ltmp765:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp766:
; %bb.44:                               ;   in Loop: Header=BB20_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB20_45:                               ;   in Loop: Header=BB20_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB20_32
; %bb.46:                               ;   in Loop: Header=BB20_31 Depth=1
Ltmp767:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp768:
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
Ltmp770:
	mov	x0, x28
	bl	_objc_release
Ltmp771:
; %bb.51:
Ltmp772:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp773:
LBB20_52:
	ldur	x8, [x29, #-96]
Lloh952:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh953:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh954:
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
	tbz	x16, #62, Ltmp845
	brk	#0xc471
Ltmp845:
	b	_objc_autoreleaseReturnValue
LBB20_54:
	bl	___stack_chk_fail
LBB20_55:
Ltmp722:
	b	LBB20_69
LBB20_56:
Ltmp747:
	b	LBB20_69
LBB20_57:
Ltmp742:
	b	LBB20_69
LBB20_58:
Ltmp719:
	b	LBB20_69
LBB20_59:
Ltmp752:
	b	LBB20_69
LBB20_60:
Ltmp714:
	b	LBB20_69
LBB20_61:
Ltmp769:
	b	LBB20_69
LBB20_62:
Ltmp725:
	b	LBB20_69
LBB20_63:
Ltmp737:
	b	LBB20_69
LBB20_64:
Ltmp730:
	b	LBB20_69
LBB20_65:
Ltmp774:
LBB20_66:
	bl	__Unwind_Resume
LBB20_67:
Ltmp764:
	b	LBB20_69
LBB20_68:
Ltmp759:
LBB20_69:
	cmp	w1, #1
	b.ne	LBB20_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB20_52
	.loh AdrpLdr	Lloh934, Lloh935
	.loh AdrpAdrp	Lloh932, Lloh934
	.loh AdrpLdr	Lloh932, Lloh933
	.loh AdrpLdrGotLdr	Lloh929, Lloh930, Lloh931
	.loh AdrpAdd	Lloh936, Lloh937
	.loh AdrpAdd	Lloh938, Lloh939
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpAdd	Lloh942, Lloh943
	.loh AdrpAdd	Lloh944, Lloh945
	.loh AdrpAdd	Lloh946, Lloh947
	.loh AdrpLdr	Lloh948, Lloh949
	.loh AdrpLdr	Lloh950, Lloh951
	.loh AdrpLdrGotLdr	Lloh952, Lloh953, Lloh954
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
	.uleb128 Ltmp708-Lfunc_begin11          ; >> Call Site 1 <<
	.uleb128 Ltmp713-Ltmp708                ;   Call between Ltmp708 and Ltmp713
	.uleb128 Ltmp714-Lfunc_begin11          ;     jumps to Ltmp714
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp715-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp718-Ltmp715                ;   Call between Ltmp715 and Ltmp718
	.uleb128 Ltmp719-Lfunc_begin11          ;     jumps to Ltmp719
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp720-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp721-Ltmp720                ;   Call between Ltmp720 and Ltmp721
	.uleb128 Ltmp722-Lfunc_begin11          ;     jumps to Ltmp722
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp723-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp724-Ltmp723                ;   Call between Ltmp723 and Ltmp724
	.uleb128 Ltmp725-Lfunc_begin11          ;     jumps to Ltmp725
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp726-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp729-Ltmp726                ;   Call between Ltmp726 and Ltmp729
	.uleb128 Ltmp730-Lfunc_begin11          ;     jumps to Ltmp730
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp731-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp736-Ltmp731                ;   Call between Ltmp731 and Ltmp736
	.uleb128 Ltmp737-Lfunc_begin11          ;     jumps to Ltmp737
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp738-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Ltmp739-Ltmp738                ;   Call between Ltmp738 and Ltmp739
	.uleb128 Ltmp774-Lfunc_begin11          ;     jumps to Ltmp774
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp740-Lfunc_begin11          ; >> Call Site 8 <<
	.uleb128 Ltmp741-Ltmp740                ;   Call between Ltmp740 and Ltmp741
	.uleb128 Ltmp742-Lfunc_begin11          ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp743-Lfunc_begin11          ; >> Call Site 9 <<
	.uleb128 Ltmp744-Ltmp743                ;   Call between Ltmp743 and Ltmp744
	.uleb128 Ltmp774-Lfunc_begin11          ;     jumps to Ltmp774
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp745-Lfunc_begin11          ; >> Call Site 10 <<
	.uleb128 Ltmp746-Ltmp745                ;   Call between Ltmp745 and Ltmp746
	.uleb128 Ltmp747-Lfunc_begin11          ;     jumps to Ltmp747
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp748-Lfunc_begin11          ; >> Call Site 11 <<
	.uleb128 Ltmp751-Ltmp748                ;   Call between Ltmp748 and Ltmp751
	.uleb128 Ltmp752-Lfunc_begin11          ;     jumps to Ltmp752
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp753-Lfunc_begin11          ; >> Call Site 12 <<
	.uleb128 Ltmp758-Ltmp753                ;   Call between Ltmp753 and Ltmp758
	.uleb128 Ltmp759-Lfunc_begin11          ;     jumps to Ltmp759
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp760-Lfunc_begin11          ; >> Call Site 13 <<
	.uleb128 Ltmp763-Ltmp760                ;   Call between Ltmp760 and Ltmp763
	.uleb128 Ltmp764-Lfunc_begin11          ;     jumps to Ltmp764
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp763-Lfunc_begin11          ; >> Call Site 14 <<
	.uleb128 Ltmp765-Ltmp763                ;   Call between Ltmp763 and Ltmp765
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp765-Lfunc_begin11          ; >> Call Site 15 <<
	.uleb128 Ltmp766-Ltmp765                ;   Call between Ltmp765 and Ltmp766
	.uleb128 Ltmp774-Lfunc_begin11          ;     jumps to Ltmp774
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp767-Lfunc_begin11          ; >> Call Site 16 <<
	.uleb128 Ltmp768-Ltmp767                ;   Call between Ltmp767 and Ltmp768
	.uleb128 Ltmp769-Lfunc_begin11          ;     jumps to Ltmp769
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp770-Lfunc_begin11          ; >> Call Site 17 <<
	.uleb128 Ltmp773-Ltmp770                ;   Call between Ltmp770 and Ltmp773
	.uleb128 Ltmp774-Lfunc_begin11          ;     jumps to Ltmp774
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp773-Lfunc_begin11          ; >> Call Site 18 <<
	.uleb128 Lfunc_end11-Ltmp773            ;   Call between Ltmp773 and Lfunc_end11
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
Ltmp846:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp846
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
	stp	d9, d8, [sp, #-80]!             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	sub	sp, sp, #464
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
	mov	x19, x0
Lloh955:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh956:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh957:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB21_15
; %bb.1:
	bl	_sc_device_max_fps
	mov	x21, x0
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
	cmp	w0, #60
	mov	w8, #60                         ; =0x3c
	csel	w23, w0, w8, lo
	mov	x0, x19
	bl	_objc_retain
Ltmp775:
	mov	x0, x19
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp776:
; %bb.2:
	mov	x20, x0
	cbz	x0, LBB21_14
; %bb.3:
Lloh958:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh959:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
Ltmp777:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp778:
; %bb.4:
	mov	x22, x0
	cbz	x0, LBB21_14
; %bb.5:
Lloh960:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh961:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
Ltmp779:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp780:
; %bb.6:
	tbz	w0, #0, LBB21_14
; %bb.7:
	add	x8, sp, #232
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #16]
	stp	q0, q0, [x8, #48]
	stp	q0, q0, [x8, #80]
	stp	q0, q0, [x8, #112]
	stp	q0, q0, [x8, #144]
	stp	q0, q0, [x8, #176]
	str	q0, [x8, #208]
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	str	x22, [sp, #232]
Ltmp781:
Lloh962:
	adrp	x0, l_.str.329@PAGE
Lloh963:
	add	x0, x0, l_.str.329@PAGEOFF
	bl	_rl_sel
Ltmp782:
; %bb.8:
	ucvtf	s8, w21
	ucvtf	s9, w23
	str	x0, [sp, #240]
	str	s9, [sp, #312]
	str	s8, [sp, #328]
	str	s8, [sp, #344]
Ltmp783:
Lloh964:
	adrp	x0, l_.str.332@PAGE
Lloh965:
	add	x0, x0, l_.str.332@PAGEOFF
	bl	_pump_fn
Ltmp784:
; %bb.9:
Ltmp785:
	add	x1, sp, #232
	mov	x3, sp
	mov	w2, #224                        ; =0xe0
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
Ltmp786:
; %bb.10:
	cmp	w0, #0
	cset	w21, eq
Ltmp788:
	mov	x0, x20
	bl	_objc_release
Ltmp789:
; %bb.11:
Ltmp790:
	mov	x0, x19
	bl	_objc_release
Ltmp791:
; %bb.12:
	tbz	w21, #0, LBB21_15
; %bb.13:
Lloh966:
	adrp	x8, _gPrefFpsMin@PAGE
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
Lloh967:
	adrp	x8, _gPrefFpsMax@PAGE
	str	s8, [x8, _gPrefFpsMax@PAGEOFF]
Lloh968:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	s8, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh969:
	adrp	x8, _gPrefFpsApplied@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh970:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh971:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
Lloh972:
	adrp	x1, l_.str.329@PAGE
Lloh973:
	add	x1, x1, l_.str.329@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
	b	LBB21_15
LBB21_14:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB21_15:
Ltmp792:
	mov	x0, x19
	bl	_objc_release
Ltmp793:
; %bb.16:
	ldur	x8, [x29, #-72]
Lloh974:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh975:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh976:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB21_18
; %bb.17:
	add	sp, sp, #464
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	retab
LBB21_18:
	bl	___stack_chk_fail
LBB21_19:
Ltmp794:
LBB21_20:
	bl	__Unwind_Resume
LBB21_21:
Ltmp787:
	cmp	w1, #1
	b.ne	LBB21_20
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB21_15
	.loh AdrpLdrGotLdr	Lloh955, Lloh956, Lloh957
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpLdr	Lloh960, Lloh961
	.loh AdrpAdd	Lloh962, Lloh963
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpAdd	Lloh972, Lloh973
	.loh AdrpAdd	Lloh970, Lloh971
	.loh AdrpAdrp	Lloh968, Lloh969
	.loh AdrpAdrp	Lloh967, Lloh968
	.loh AdrpAdrp	Lloh966, Lloh967
	.loh AdrpLdrGotLdr	Lloh974, Lloh975, Lloh976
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
	.uleb128 Ltmp775-Lfunc_begin12          ;   Call between Lfunc_begin12 and Ltmp775
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp775-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp786-Ltmp775                ;   Call between Ltmp775 and Ltmp786
	.uleb128 Ltmp787-Lfunc_begin12          ;     jumps to Ltmp787
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp788-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp791-Ltmp788                ;   Call between Ltmp788 and Ltmp791
	.uleb128 Ltmp794-Lfunc_begin12          ;     jumps to Ltmp794
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp791-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp792-Ltmp791                ;   Call between Ltmp791 and Ltmp792
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp792-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp793-Ltmp792                ;   Call between Ltmp792 and Ltmp793
	.uleb128 Ltmp794-Lfunc_begin12          ;     jumps to Ltmp794
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp793-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Lfunc_end12-Ltmp793            ;   Call between Ltmp793 and Lfunc_end12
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
Ltmp847:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp847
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
Lloh977:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh978:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh979:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB22_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB22_17
; %bb.2:
Lloh980:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.278@PAGE
Lloh981:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.278@PAGEOFF]
Ltmp795:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp796:
LBB22_3:
Lloh982:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.334@PAGE
Lloh983:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.334@PAGEOFF]
Ltmp798:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp799:
; %bb.4:
	mov	x21, x0
LBB22_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh984:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh985:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp801:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp802:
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
Ltmp803:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp804:
LBB22_11:                               ;   in Loop: Header=BB22_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp805:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp806:
; %bb.12:                               ;   in Loop: Header=BB22_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB22_9
; %bb.13:                               ;   in Loop: Header=BB22_8 Depth=1
Ltmp807:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp808:
; %bb.14:                               ;   in Loop: Header=BB22_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB22_8
LBB22_15:
Ltmp809:
	mov	x0, x21
	bl	_objc_release
Ltmp810:
; %bb.16:
Ltmp811:
	mov	x0, x21
	bl	_objc_release
Ltmp812:
LBB22_17:
Ltmp813:
	mov	x0, x19
	bl	_objc_release
Ltmp814:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh986:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh987:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh988:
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
Ltmp800:
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB22_5
LBB22_23:
Ltmp797:
	cbz	w1, LBB22_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_3
LBB22_26:
Ltmp815:
LBB22_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh977, Lloh978, Lloh979
	.loh AdrpLdr	Lloh980, Lloh981
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpLdrGotLdr	Lloh986, Lloh987, Lloh988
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
	.uleb128 Ltmp795-Lfunc_begin13          ;   Call between Lfunc_begin13 and Ltmp795
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp795-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp796-Ltmp795                ;   Call between Ltmp795 and Ltmp796
	.uleb128 Ltmp797-Lfunc_begin13          ;     jumps to Ltmp797
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp798-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp799-Ltmp798                ;   Call between Ltmp798 and Ltmp799
	.uleb128 Ltmp800-Lfunc_begin13          ;     jumps to Ltmp800
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp799-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp801-Ltmp799                ;   Call between Ltmp799 and Ltmp801
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp801-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp814-Ltmp801                ;   Call between Ltmp801 and Ltmp814
	.uleb128 Ltmp815-Lfunc_begin13          ;     jumps to Ltmp815
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp814-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Lfunc_end13-Ltmp814            ;   Call between Ltmp814 and Lfunc_end13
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
Ltmp848:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp848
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
Lloh989:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh990:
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
Lloh991:
	adrp	x8, _gBounds.0@PAGE
Lloh992:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh993:
	adrp	x8, _gBounds.1@PAGE
Lloh994:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp816:
	bl	_CGRectGetMidX
Ltmp817:
; %bb.4:
	mov.16b	v8, v0
	b	LBB23_7
LBB23_5:
Lloh995:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh996:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB23_17
LBB23_6:
Lloh997:
	adrp	x8, lCPI23_0@PAGE
Lloh998:
	ldr	d8, [x8, lCPI23_0@PAGEOFF]
LBB23_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB23_10
; %bb.8:
Lloh999:
	adrp	x8, _gBounds.0@PAGE
Lloh1000:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1001:
	adrp	x8, _gBounds.1@PAGE
Lloh1002:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp819:
	bl	_CGRectGetMidY
Ltmp820:
; %bb.9:
	mov.16b	v1, v0
	b	LBB23_11
LBB23_10:
Lloh1003:
	adrp	x8, lCPI23_1@PAGE
Lloh1004:
	ldr	d1, [x8, lCPI23_1@PAGEOFF]
LBB23_11:
Lloh1005:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh1006:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
Ltmp821:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp822:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB23_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh1007:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1008:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1009:
	adrp	x9, l_.str.360@PAGE
Lloh1010:
	add	x9, x9, l_.str.360@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh1011:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh1012:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	str	x9, [sp]
Lloh1013:
	adrp	x2, l__unnamed_cfstring_.359@PAGE
Lloh1014:
	add	x2, x2, l__unnamed_cfstring_.359@PAGEOFF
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
Lloh1015:
	adrp	x8, l__unnamed_cfstring_.356@PAGE
Lloh1016:
	add	x8, x8, l__unnamed_cfstring_.356@PAGEOFF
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
Ltmp818:
	b	LBB23_20
LBB23_19:
Ltmp823:
LBB23_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB23_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh1017:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1018:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1019:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh1020:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp824:
	str	x23, [sp]
Lloh1021:
	adrp	x2, l__unnamed_cfstring_.353@PAGE
Lloh1022:
	add	x2, x2, l__unnamed_cfstring_.353@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp825:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB23_15
LBB23_23:
Ltmp826:
	mov	x23, x0
	bl	_objc_end_catch
LBB23_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh989, Lloh990
	.loh AdrpLdr	Lloh993, Lloh994
	.loh AdrpAdrp	Lloh991, Lloh993
	.loh AdrpLdr	Lloh991, Lloh992
	.loh AdrpAdd	Lloh995, Lloh996
	.loh AdrpLdr	Lloh997, Lloh998
	.loh AdrpLdr	Lloh1001, Lloh1002
	.loh AdrpAdrp	Lloh999, Lloh1001
	.loh AdrpLdr	Lloh999, Lloh1000
	.loh AdrpLdr	Lloh1003, Lloh1004
	.loh AdrpLdr	Lloh1005, Lloh1006
	.loh AdrpAdd	Lloh1013, Lloh1014
	.loh AdrpLdr	Lloh1011, Lloh1012
	.loh AdrpAdd	Lloh1009, Lloh1010
	.loh AdrpLdr	Lloh1007, Lloh1008
	.loh AdrpAdd	Lloh1015, Lloh1016
	.loh AdrpAdd	Lloh1021, Lloh1022
	.loh AdrpLdr	Lloh1019, Lloh1020
	.loh AdrpAdrp	Lloh1017, Lloh1019
	.loh AdrpLdr	Lloh1017, Lloh1018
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
	.uleb128 Ltmp816-Lfunc_begin14          ;   Call between Lfunc_begin14 and Ltmp816
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp816-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp817-Ltmp816                ;   Call between Ltmp816 and Ltmp817
	.uleb128 Ltmp818-Lfunc_begin14          ;     jumps to Ltmp818
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp819-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp822-Ltmp819                ;   Call between Ltmp819 and Ltmp822
	.uleb128 Ltmp823-Lfunc_begin14          ;     jumps to Ltmp823
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp822-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp824-Ltmp822                ;   Call between Ltmp822 and Ltmp824
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp824-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp825-Ltmp824                ;   Call between Ltmp824 and Ltmp825
	.uleb128 Ltmp826-Lfunc_begin14          ;     jumps to Ltmp826
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp825-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Lfunc_end14-Ltmp825            ;   Call between Ltmp825 and Lfunc_end14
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
Ltmp849:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp849
Lttbase14:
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

	.section	__TEXT,__cstring,cstring_literals
l_.str.329:                             ; @.str.329
	.asciz	"setPreferredFrameRateRange:"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.330:              ; @OBJC_METH_VAR_NAME_.330
	.asciz	"setPreferredFrameRateRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.331
_OBJC_SELECTOR_REFERENCES_.331:
	.quad	l_OBJC_METH_VAR_NAME_.330

	.section	__TEXT,__cstring,cstring_literals
l_.str.332:                             ; @.str.332
	.asciz	"objc_msgSend"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.333:              ; @OBJC_METH_VAR_NAME_.333
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.334
_OBJC_SELECTOR_REFERENCES_.334:
	.quad	l_OBJC_METH_VAR_NAME_.333

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
	.asciz	"class_getName"

l_.str.336:                             ; @.str.336
	.asciz	"class_getInstanceMethod"

l_.str.337:                             ; @.str.337
	.asciz	"method_getImplementation"

l_.str.338:                             ; @.str.338
	.asciz	"UIWindow"

l_.str.339:                             ; @.str.339
	.asciz	"class_getInstanceVariable"

l_.str.340:                             ; @.str.340
	.asciz	"_ignoresHitTest"

l_.str.342:                             ; @.str.342
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.343
l__unnamed_cfstring_.343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.342
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.345:                             ; @.str.345
	.asciz	"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.346
l__unnamed_cfstring_.346:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.345
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.348:                             ; @.str.348
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.349
l__unnamed_cfstring_.349:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.348
	.quad	9                               ; 0x9

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.350
_OBJC_SELECTOR_REFERENCES_.350:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.352:                             ; @.str.352
	.asciz	"probe-exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.353
l__unnamed_cfstring_.353:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.352
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.355:                             ; @.str.355
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.356
l__unnamed_cfstring_.356:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.355
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.358:                             ; @.str.358
	.asciz	"%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.359
l__unnamed_cfstring_.359:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.358
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.360:                             ; @.str.360
	.asciz	"?"

l_.str.362:                             ; @.str.362
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.363
l__unnamed_cfstring_.363:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.362
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.365:                             ; @.str.365
	.asciz	"WKWebView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.366
l__unnamed_cfstring_.366:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.365
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.368:                             ; @.str.368
	.asciz	"WKWebViewConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.369
l__unnamed_cfstring_.369:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.368
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.370:                             ; @.str.370
	.asciz	"dlopen"

l_.str.371:                             ; @.str.371
	.asciz	"/System/Library/Frameworks/WebKit.framework/WebKit"

l_.str.373:                             ; @.str.373
	.asciz	"[scriptcanvas] WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.374
l__unnamed_cfstring_.374:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.373
	.quad	105                             ; 0x69

	.section	__TEXT,__cstring,cstring_literals
l_.str.375:                             ; @.str.375
	.asciz	"yes"

l_.str.376:                             ; @.str.376
	.asciz	"no"

l_.str.378:                             ; @.str.378
	.asciz	"WKWebView is not available in SpringBoard (WebKit could not be loaded)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.379
l__unnamed_cfstring_.379:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.378
	.quad	70                              ; 0x46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.380:              ; @OBJC_METH_VAR_NAME_.380
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.381
_OBJC_SELECTOR_REFERENCES_.381:
	.quad	l_OBJC_METH_VAR_NAME_.380

	.section	__TEXT,__cstring,cstring_literals
l_.str.383:                             ; @.str.383
	.asciz	"WKWebViewConfiguration could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.384
l__unnamed_cfstring_.384:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.383
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.385:              ; @OBJC_METH_VAR_NAME_.385
	.asciz	"initWithFrame:configuration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.386
_OBJC_SELECTOR_REFERENCES_.386:
	.quad	l_OBJC_METH_VAR_NAME_.385

	.section	__TEXT,__cstring,cstring_literals
l_.str.388:                             ; @.str.388
	.asciz	"WKWebView -initWithFrame:configuration: returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.389
l__unnamed_cfstring_.389:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.388
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.390:              ; @OBJC_METH_VAR_NAME_.390
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.391
_OBJC_SELECTOR_REFERENCES_.391:
	.quad	l_OBJC_METH_VAR_NAME_.390

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.392:              ; @OBJC_METH_VAR_NAME_.392
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.393
_OBJC_SELECTOR_REFERENCES_.393:
	.quad	l_OBJC_METH_VAR_NAME_.392

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.394:              ; @OBJC_METH_VAR_NAME_.394
	.asciz	"setScrollEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.395
_OBJC_SELECTOR_REFERENCES_.395:
	.quad	l_OBJC_METH_VAR_NAME_.394

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.396:              ; @OBJC_METH_VAR_NAME_.396
	.asciz	"panGestureRecognizer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.397
_OBJC_SELECTOR_REFERENCES_.397:
	.quad	l_OBJC_METH_VAR_NAME_.396

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.398:              ; @OBJC_METH_VAR_NAME_.398
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.399
_OBJC_SELECTOR_REFERENCES_.399:
	.quad	l_OBJC_METH_VAR_NAME_.398

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.400:              ; @OBJC_METH_VAR_NAME_.400
	.asciz	"setBounces:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.401
_OBJC_SELECTOR_REFERENCES_.401:
	.quad	l_OBJC_METH_VAR_NAME_.400

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.402:              ; @OBJC_METH_VAR_NAME_.402
	.asciz	"setContentInsetAdjustmentBehavior:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.403
_OBJC_SELECTOR_REFERENCES_.403:
	.quad	l_OBJC_METH_VAR_NAME_.402

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.404:              ; @OBJC_METH_VAR_NAME_.404
	.asciz	"setContentInset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.405
_OBJC_SELECTOR_REFERENCES_.405:
	.quad	l_OBJC_METH_VAR_NAME_.404

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.406:              ; @OBJC_METH_VAR_NAME_.406
	.asciz	"setScrollIndicatorInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.407
_OBJC_SELECTOR_REFERENCES_.407:
	.quad	l_OBJC_METH_VAR_NAME_.406

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.408:              ; @OBJC_METH_VAR_NAME_.408
	.asciz	"setInsetsLayoutMarginsFromSafeArea:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.409
_OBJC_SELECTOR_REFERENCES_.409:
	.quad	l_OBJC_METH_VAR_NAME_.408

	.section	__TEXT,__cstring,cstring_literals
l_.str.411:                             ; @.str.411
	.asciz	"[scriptcanvas] scrollView setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.412
l__unnamed_cfstring_.412:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.411
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gWebViewRemote,8,3 ; @gWebViewRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"[scriptcanvas] WKWebView created id=0x%llx bounds=%.0fx%.0f html=%s chars; frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	148                             ; 0x94

	.section	__TEXT,__cstring,cstring_literals
l_.str.416:                             ; @.str.416
	.asciz	"custom"

l_.str.417:                             ; @.str.417
	.asciz	"default"

l_.str.419:                             ; @.str.419
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.420
l__unnamed_cfstring_.420:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.419
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.421:              ; @OBJC_METH_VAR_NAME_.421
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.422
_OBJC_SELECTOR_REFERENCES_.422:
	.quad	l_OBJC_METH_VAR_NAME_.421

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.423"
_OBJC_CLASSLIST_REFERENCES_$_.423:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.424:              ; @OBJC_METH_VAR_NAME_.424
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.425
_OBJC_SELECTOR_REFERENCES_.425:
	.quad	l_OBJC_METH_VAR_NAME_.424

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.426:              ; @OBJC_METH_VAR_NAME_.426
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.427
_OBJC_SELECTOR_REFERENCES_.427:
	.quad	l_OBJC_METH_VAR_NAME_.426

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.428:              ; @OBJC_METH_VAR_NAME_.428
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.429
_OBJC_SELECTOR_REFERENCES_.429:
	.quad	l_OBJC_METH_VAR_NAME_.428

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.430:              ; @OBJC_METH_VAR_NAME_.430
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.431
_OBJC_SELECTOR_REFERENCES_.431:
	.quad	l_OBJC_METH_VAR_NAME_.430

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.432:              ; @OBJC_METH_VAR_NAME_.432
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.433
_OBJC_SELECTOR_REFERENCES_.433:
	.quad	l_OBJC_METH_VAR_NAME_.432

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.437:              ; @OBJC_METH_VAR_NAME_.437
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.438
_OBJC_SELECTOR_REFERENCES_.438:
	.quad	l_OBJC_METH_VAR_NAME_.437

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.440:                             ; @.str.440
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.441
l__unnamed_cfstring_.441:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.440
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.443:                             ; @.str.443
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.444
l__unnamed_cfstring_.444:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.443
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.446:                             ; @.str.446
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.447
l__unnamed_cfstring_.447:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.446
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.449:                             ; @.str.449
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.450
l__unnamed_cfstring_.450:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.449
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.452:                             ; @.str.452
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.453
l__unnamed_cfstring_.453:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.452
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.455:                             ; @.str.455
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.456
l__unnamed_cfstring_.456:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.455
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.457:              ; @OBJC_METH_VAR_NAME_.457
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.458
_OBJC_SELECTOR_REFERENCES_.458:
	.quad	l_OBJC_METH_VAR_NAME_.457

	.section	__TEXT,__cstring,cstring_literals
l_.str.460:                             ; @.str.460
	.asciz	"[scriptcanvas] WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.461
l__unnamed_cfstring_.461:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.460
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.462:              ; @OBJC_METH_VAR_NAME_.462
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.463
_OBJC_SELECTOR_REFERENCES_.463:
	.quad	l_OBJC_METH_VAR_NAME_.462

	.section	__TEXT,__cstring,cstring_literals
l_.str.465:                             ; @.str.465
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.466
l__unnamed_cfstring_.466:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.465
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.467:              ; @OBJC_METH_VAR_NAME_.467
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.468
_OBJC_SELECTOR_REFERENCES_.468:
	.quad	l_OBJC_METH_VAR_NAME_.467

	.section	__TEXT,__cstring,cstring_literals
l_.str.470:                             ; @.str.470
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.471
l__unnamed_cfstring_.471:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.470
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.472:              ; @OBJC_METH_VAR_NAME_.472
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.473
_OBJC_SELECTOR_REFERENCES_.473:
	.quad	l_OBJC_METH_VAR_NAME_.472

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.474:              ; @OBJC_METH_VAR_NAME_.474
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.475
_OBJC_SELECTOR_REFERENCES_.475:
	.quad	l_OBJC_METH_VAR_NAME_.474

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.476"
_OBJC_CLASSLIST_REFERENCES_$_.476:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.477:              ; @OBJC_METH_VAR_NAME_.477
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.478
_OBJC_SELECTOR_REFERENCES_.478:
	.quad	l_OBJC_METH_VAR_NAME_.477

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.479:              ; @OBJC_METH_VAR_NAME_.479
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.480
_OBJC_SELECTOR_REFERENCES_.480:
	.quad	l_OBJC_METH_VAR_NAME_.479

	.section	__TEXT,__cstring,cstring_literals
l_.str.482:                             ; @.str.482
	.asciz	"rdy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.483
l__unnamed_cfstring_.483:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.482
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.484:              ; @OBJC_METH_VAR_NAME_.484
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.485
_OBJC_SELECTOR_REFERENCES_.485:
	.quad	l_OBJC_METH_VAR_NAME_.484

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.486:              ; @OBJC_METH_VAR_NAME_.486
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.487
_OBJC_SELECTOR_REFERENCES_.487:
	.quad	l_OBJC_METH_VAR_NAME_.486

	.section	__TEXT,__cstring,cstring_literals
l_.str.489:                             ; @.str.489
	.asciz	"dfps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.490
l__unnamed_cfstring_.490:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.489
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.492:                             ; @.str.492
	.asciz	"tfps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.493
l__unnamed_cfstring_.493:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.492
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.495:                             ; @.str.495
	.asciz	"draw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.496
l__unnamed_cfstring_.496:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.495
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.497:              ; @OBJC_METH_VAR_NAME_.497
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.498
_OBJC_SELECTOR_REFERENCES_.498:
	.quad	l_OBJC_METH_VAR_NAME_.497

	.section	__TEXT,__cstring,cstring_literals
l_.str.500:                             ; @.str.500
	.asciz	"rot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.501
l__unnamed_cfstring_.501:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.500
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.503:                             ; @.str.503
	.asciz	"vw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.504
l__unnamed_cfstring_.504:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.503
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.506:                             ; @.str.506
	.asciz	"vh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.507
l__unnamed_cfstring_.507:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.506
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.509:                             ; @.str.509
	.asciz	"vvo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.510
l__unnamed_cfstring_.510:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.509
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.512:                             ; @.str.512
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.513
l__unnamed_cfstring_.513:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.512
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.515:                             ; @.str.515
	.asciz	"vvh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.516
l__unnamed_cfstring_.516:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.515
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.518:                             ; @.str.518
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.519
l__unnamed_cfstring_.519:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.518
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.521:                             ; @.str.521
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.522
l__unnamed_cfstring_.522:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.521
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.524:                             ; @.str.524
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.525
l__unnamed_cfstring_.525:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.524
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.527:                             ; @.str.527
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.528
l__unnamed_cfstring_.528:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.527
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.530:                             ; @.str.530
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.531
l__unnamed_cfstring_.531:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.530
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.533:                             ; @.str.533
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.534
l__unnamed_cfstring_.534:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.533
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.536:                             ; @.str.536
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.537
l__unnamed_cfstring_.537:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.536
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.539:                             ; @.str.539
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.540
l__unnamed_cfstring_.540:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.539
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.542:                             ; @.str.542
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.543
l__unnamed_cfstring_.543:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.542
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.545:                             ; @.str.545
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.546
l__unnamed_cfstring_.546:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.545
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.548:                             ; @.str.548
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.549
l__unnamed_cfstring_.549:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.548
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.550:              ; @OBJC_METH_VAR_NAME_.550
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.551
_OBJC_SELECTOR_REFERENCES_.551:
	.quad	l_OBJC_METH_VAR_NAME_.550

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.552:              ; @OBJC_METH_VAR_NAME_.552
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.553
_OBJC_SELECTOR_REFERENCES_.553:
	.quad	l_OBJC_METH_VAR_NAME_.552

	.section	__TEXT,__cstring,cstring_literals
l_.str.555:                             ; @.str.555
	.asciz	"webviewId"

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
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.559
l__unnamed_cfstring_.559:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.558
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.561:                             ; @.str.561
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.562
l__unnamed_cfstring_.562:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.561
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.441
	.quad	l__unnamed_cfstring_.444
	.quad	l__unnamed_cfstring_.447
	.quad	l__unnamed_cfstring_.450
	.quad	l__unnamed_cfstring_.453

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
