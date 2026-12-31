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
	tbz	x16, #62, Ltmp811
	brk	#0xc471
Ltmp811:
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
	tbz	x16, #62, Ltmp812
	brk	#0xc471
Ltmp812:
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
	adrp	x0, l__unnamed_cfstring_.247@PAGE
Lloh19:
	add	x0, x0, l__unnamed_cfstring_.247@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp4:
; %bb.7:
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.256@PAGE
	adrp	x19, _OBJC_SELECTOR_REFERENCES_.258@PAGE
	cbz	x0, LBB6_23
; %bb.8:
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.249@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.249@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.251@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.251@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.252@PAGE
Lloh27:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.252@PAGEOFF]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp9:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp10:
; %bb.14:
	mov	x23, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
Ltmp11:
	bl	_objc_msgSend
Ltmp12:
; %bb.15:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.258@PAGEOFF]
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
	adrp	x0, l__unnamed_cfstring_.261@PAGE
Lloh31:
	add	x0, x0, l__unnamed_cfstring_.261@PAGEOFF
	bl	_rl_log
Ltmp17:
; %bb.22:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB6_23:
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGE
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	cbz	x8, LBB6_27
; %bb.24:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGEOFF]
Ltmp19:
	bl	_objc_alloc
Ltmp20:
; %bb.25:
Lloh32:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.251@PAGE
Lloh33:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.251@PAGEOFF]
Ltmp21:
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp22:
; %bb.26:
	mov	x22, x0
	cbnz	x0, LBB6_32
LBB6_27:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGEOFF]
Ltmp23:
	bl	_objc_alloc
Ltmp24:
; %bb.28:
	mov	x20, x0
Lloh34:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.252@PAGE
Lloh35:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.252@PAGEOFF]
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh37:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp25:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp26:
; %bb.29:
	mov	x23, x0
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
Ltmp27:
	bl	_objc_msgSend
Ltmp28:
; %bb.30:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.258@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGE
Lloh39:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGEOFF]
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.265@PAGE
Lloh41:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.265@PAGEOFF]
Ltmp32:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.33:
	mov	x20, x0
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh43:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh45:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh50:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
Ltmp38:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp39:
; %bb.36:
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh52:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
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
	adrp	x0, l_.str.314@PAGE
Lloh58:
	add	x0, x0, l_.str.314@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp49:
; %bb.44:
Ltmp50:
Lloh59:
	adrp	x0, l_.str.315@PAGE
Lloh60:
	add	x0, x0, l_.str.315@PAGEOFF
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
	adrp	x0, l_.str.316@PAGE
Lloh62:
	add	x0, x0, l_.str.316@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp53:
; %bb.48:
Ltmp54:
Lloh63:
	adrp	x0, l_.str.317@PAGE
Lloh64:
	add	x0, x0, l_.str.317@PAGEOFF
	bl	_rl_sel
Ltmp55:
; %bb.49:
Ltmp56:
	mov	x21, x0
Lloh65:
	adrp	x0, l_.str.318@PAGE
Lloh66:
	add	x0, x0, l_.str.318@PAGEOFF
	bl	_rl_cstr
Ltmp57:
; %bb.50:
Ltmp58:
	stp	x20, x0, [sp, #16]
	ldp	x9, x8, [sp, #88]               ; 16-byte Folded Reload
	stp	x8, x9, [sp]
Lloh67:
	adrp	x0, l_.str.319@PAGE
Lloh68:
	add	x0, x0, l_.str.319@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp59:
; %bb.51:
Ltmp60:
Lloh69:
	adrp	x0, l_.str.320@PAGE
Lloh70:
	add	x0, x0, l_.str.320@PAGEOFF
	bl	_rl_cstr
Ltmp61:
; %bb.52:
Ltmp62:
	stp	x20, x0, [sp, #16]
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	stp	x8, x21, [sp]
Lloh71:
	adrp	x0, l_.str.319@PAGE
Lloh72:
	add	x0, x0, l_.str.319@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp63:
; %bb.53:
Ltmp64:
	ldp	x9, x8, [sp, #88]               ; 16-byte Folded Reload
	stp	x9, x0, [sp, #8]
	str	x8, [sp]
Lloh73:
	adrp	x0, l__unnamed_cfstring_.323@PAGE
Lloh74:
	add	x0, x0, l__unnamed_cfstring_.323@PAGEOFF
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.274@PAGE
Lloh76:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.274@PAGEOFF]
Ltmp66:
	bl	_objc_alloc
Ltmp67:
; %bb.58:
	mov	x20, x0
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.256@PAGE
Lloh78:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
Ltmp68:
	mov	x0, x22
	mov	x1, x28
	bl	_objc_msgSend
Ltmp69:
; %bb.59:
	ldr	x1, [x19, _OBJC_SELECTOR_REFERENCES_.258@PAGEOFF]
Ltmp70:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp71:
; %bb.60:
	mov	x23, x0
	cbz	x0, LBB6_105
; %bb.61:
Lloh79:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGE
Lloh80:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh82:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
Ltmp80:
	mov	x0, x23
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp81:
; %bb.66:
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.281@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.281@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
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
	adrp	x0, l_.str.314@PAGE
Lloh92:
	add	x0, x0, l_.str.314@PAGEOFF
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
	adrp	x0, l_.str.328@PAGE
Lloh94:
	add	x0, x0, l_.str.328@PAGEOFF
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
	adrp	x0, l_.str.316@PAGE
Lloh96:
	add	x0, x0, l_.str.316@PAGEOFF
	bl	_rl_sel
Ltmp104:
; %bb.80:
Ltmp105:
	mov	x20, x0
	stp	x25, x0, [sp]
Lloh97:
	adrp	x0, l_.str.329@PAGE
Lloh98:
	add	x0, x0, l_.str.329@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp106:
; %bb.81:
	cbz	x0, LBB6_83
; %bb.82:
Ltmp107:
	str	x0, [sp]
Lloh99:
	adrp	x0, l_.str.330@PAGE
Lloh100:
	add	x0, x0, l_.str.330@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp108:
LBB6_83:
Ltmp109:
Lloh101:
	adrp	x0, l_.str.331@PAGE
Lloh102:
	add	x0, x0, l_.str.331@PAGEOFF
	bl	_rl_class
Ltmp110:
; %bb.84:
	cbz	x0, LBB6_88
; %bb.85:
Ltmp111:
	stp	x0, x20, [sp]
Lloh103:
	adrp	x0, l_.str.329@PAGE
Lloh104:
	add	x0, x0, l_.str.329@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp112:
; %bb.86:
	cbz	x0, LBB6_88
; %bb.87:
Ltmp113:
	str	x0, [sp]
Lloh105:
	adrp	x0, l_.str.330@PAGE
Lloh106:
	add	x0, x0, l_.str.330@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp114:
LBB6_88:
Ltmp115:
Lloh107:
	adrp	x0, l_.str.333@PAGE
Lloh108:
	add	x0, x0, l_.str.333@PAGEOFF
	bl	_rl_cstr
Ltmp116:
; %bb.89:
Ltmp117:
	stp	x25, x0, [sp]
Lloh109:
	adrp	x0, l_.str.332@PAGE
Lloh110:
	add	x0, x0, l_.str.332@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp118:
; %bb.90:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB6_91:
Lloh111:
	adrp	x27, l__unnamed_cfstring_.336@PAGE
Lloh112:
	add	x27, x27, l__unnamed_cfstring_.336@PAGEOFF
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
	adrp	x0, l__unnamed_cfstring_.339@PAGE
Lloh114:
	add	x0, x0, l__unnamed_cfstring_.339@PAGEOFF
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
	adrp	x25, l__unnamed_cfstring_.356@PAGE
Lloh134:
	add	x25, x25, l__unnamed_cfstring_.356@PAGEOFF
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
	adrp	x0, l__unnamed_cfstring_.277@PAGE
Lloh140:
	add	x0, x0, l__unnamed_cfstring_.277@PAGEOFF
	bl	_sc_error
Ltmp124:
; %bb.106:
	mov	x0, x22
	bl	_objc_release
	b	LBB6_157
LBB6_107:
Ltmp134:
Lloh141:
	adrp	x0, l__unnamed_cfstring_.359@PAGE
Lloh142:
	add	x0, x0, l__unnamed_cfstring_.359@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp135:
; %bb.108:
Ltmp137:
	mov	x23, x0
Lloh143:
	adrp	x0, l__unnamed_cfstring_.362@PAGE
Lloh144:
	add	x0, x0, l__unnamed_cfstring_.362@PAGEOFF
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
	adrp	x0, l_.str.364@PAGE
Lloh146:
	add	x0, x0, l_.str.364@PAGEOFF
	bl	_rl_cstr
Ltmp141:
; %bb.112:
Ltmp142:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh147:
	adrp	x0, l_.str.363@PAGE
Lloh148:
	add	x0, x0, l_.str.363@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp143:
; %bb.113:
Ltmp144:
	mov	x21, x0
Lloh149:
	adrp	x0, l__unnamed_cfstring_.359@PAGE
Lloh150:
	add	x0, x0, l__unnamed_cfstring_.359@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp145:
; %bb.114:
Ltmp146:
	mov	x23, x0
Lloh151:
	adrp	x0, l__unnamed_cfstring_.362@PAGE
Lloh152:
	add	x0, x0, l__unnamed_cfstring_.362@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp147:
; %bb.115:
	mov	x20, x0
Lloh153:
	adrp	x8, l_.str.368@PAGE
Lloh154:
	add	x8, x8, l_.str.368@PAGEOFF
Lloh155:
	adrp	x9, l_.str.369@PAGE
Lloh156:
	add	x9, x9, l_.str.369@PAGEOFF
	cmp	x23, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp148:
	stp	x10, x8, [sp, #8]
	str	x21, [sp]
Lloh157:
	adrp	x0, l__unnamed_cfstring_.367@PAGE
Lloh158:
	add	x0, x0, l__unnamed_cfstring_.367@PAGEOFF
	bl	_rl_log
Ltmp149:
LBB6_116:
Lloh159:
	adrp	x25, l__unnamed_cfstring_.372@PAGE
Lloh160:
	add	x25, x25, l__unnamed_cfstring_.372@PAGEOFF
	cbz	x23, LBB6_100
; %bb.117:
	cbz	x20, LBB6_100
; %bb.118:
Lloh161:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.249@PAGE
Lloh162:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.249@PAGEOFF]
Ltmp151:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp152:
; %bb.119:
	mov	x20, x0
	bl	_objc_retain
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh164:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.379@PAGE
Lloh166:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.379@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.384@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.384@PAGEOFF]
Ltmp162:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp163:
; %bb.125:
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh178:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
Ltmp164:
	mov	x0, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp165:
; %bb.126:
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh180:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
Ltmp166:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp167:
; %bb.127:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGEOFF]
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.265@PAGE
Lloh182:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.265@PAGEOFF]
Ltmp168:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp169:
; %bb.128:
	mov	x25, x0
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh184:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh186:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
Ltmp172:
	mov	x0, x24
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp173:
; %bb.130:
Lloh187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.386@PAGE
Lloh188:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.386@PAGEOFF]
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
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh190:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.390@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.390@PAGEOFF]
Ltmp186:
	mov	x0, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp187:
; %bb.138:
	mov	x20, x0
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.392@PAGE
Lloh194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.392@PAGEOFF]
Ltmp188:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp189:
; %bb.139:
	mov	x0, x20
	bl	_objc_release
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.394@PAGE
Lloh196:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.394@PAGEOFF]
Ltmp190:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp191:
; %bb.140:
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.396@PAGE
Lloh198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.396@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh204:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.402@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.402@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.281@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.281@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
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
	adrp	x25, l__unnamed_cfstring_.377@PAGE
Lloh224:
	add	x25, x25, l__unnamed_cfstring_.377@PAGEOFF
	b	LBB6_192
LBB6_163:
Lloh225:
	adrp	x25, l__unnamed_cfstring_.382@PAGE
Lloh226:
	add	x25, x25, l__unnamed_cfstring_.382@PAGEOFF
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.390@PAGE
Lloh265:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.390@PAGEOFF]
Ltmp248:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp249:
; %bb.183:
	mov	x25, x0
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.392@PAGE
Lloh267:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.392@PAGEOFF]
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
	adrp	x8, l_.str.409@PAGE
Lloh277:
	add	x8, x8, l_.str.409@PAGEOFF
Lloh278:
	adrp	x9, l_.str.410@PAGE
Lloh279:
	add	x9, x9, l_.str.410@PAGEOFF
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
	adrp	x0, l__unnamed_cfstring_.408@PAGE
Lloh288:
	add	x0, x0, l__unnamed_cfstring_.408@PAGEOFF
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
	adrp	x0, l__unnamed_cfstring_.405@PAGE
Lloh290:
	add	x0, x0, l__unnamed_cfstring_.405@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.413@PAGE
Lloh296:
	add	x2, x2, l__unnamed_cfstring_.413@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.284@PAGE
Lloh302:
	add	x2, x2, l__unnamed_cfstring_.284@PAGEOFF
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
Ltmp813:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp813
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
Ltmp814:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp814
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.415@PAGE
Lloh320:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.415@PAGEOFF]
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
	tbz	x16, #62, Ltmp815
	brk	#0xc471
Ltmp815:
	b	_objc_release
LBB8_3:
Ltmp271:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_2
	.loh AdrpLdr	Lloh319, Lloh320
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
Ltmp816:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp816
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
Lloh342:
	adrp	x9, _gWebView@PAGE
Lloh343:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB10_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh344:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh345:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
	b	LBB10_12
LBB10_3:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh346:
	adrp	x9, _gWebView@PAGE
Lloh347:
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
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh349:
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
Lloh350:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh351:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh352:
	adrp	x9, l__unnamed_cfstring_.27@PAGE
Lloh353:
	add	x9, x9, l__unnamed_cfstring_.27@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.8:
	ldr	x22, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh356:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh357:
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
Lloh358:
	adrp	x8, l__unnamed_cfstring_.24@PAGE
Lloh359:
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
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh361:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp272:
	str	x19, [sp]
Lloh362:
	adrp	x2, l__unnamed_cfstring_.41@PAGE
Lloh363:
	add	x2, x2, l__unnamed_cfstring_.41@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp273:
; %bb.19:
	mov	x23, x0
Lloh364:
	adrp	x8, _gWebView@PAGE
Lloh365:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh367:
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
Lloh368:
	adrp	x8, lCPI10_0@PAGE
Lloh369:
	ldr	d1, [x8, lCPI10_0@PAGEOFF]
	fmul	d0, d0, d1
Lloh370:
	adrp	x8, lCPI10_1@PAGE
Lloh371:
	ldr	d1, [x8, lCPI10_1@PAGEOFF]
	fcmp	d0, d1
	movi.2d	v1, #0000000000000000
	fccmp	d0, d1, #8, le
	fcsel	d8, d1, d0, lt
Lloh372:
	adrp	x8, _gLastSendMs@PAGE
	str	d8, [x8, _gLastSendMs@PAGEOFF]
	bl	_CACurrentMediaTime
	str	d0, [x27, _gLastSendAt@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh373:
	adrp	x8, lCPI10_2@PAGE
Lloh374:
	ldr	d1, [x8, lCPI10_2@PAGEOFF]
	fmul	d1, d8, d1
Lloh375:
	adrp	x8, lCPI10_3@PAGE
Lloh376:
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
Lloh377:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh378:
	adrp	x8, _gBackpressureDrops@PAGE
	ldr	x9, [x8, _gBackpressureDrops@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gBackpressureDrops@PAGEOFF]
Lloh379:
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
Lloh380:
	adrp	x9, l__unnamed_cfstring_.35@PAGE
Lloh381:
	add	x9, x9, l__unnamed_cfstring_.35@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB10_30
; %bb.24:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	d0, [x25, _gSendEwmaMs@PAGEOFF]
Lloh382:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh383:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh384:
	adrp	x2, l__unnamed_cfstring_.38@PAGE
Lloh385:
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
Lloh386:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh387:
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
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpAdd	Lloh344, Lloh345
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpAdrp	Lloh350, Lloh351
	.loh AdrpAdd	Lloh356, Lloh357
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpAdd	Lloh358, Lloh359
	.loh AdrpAdd	Lloh362, Lloh363
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpAdrp	Lloh364, Lloh366
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpAdrp	Lloh373, Lloh375
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpAdrp	Lloh370, Lloh372
	.loh AdrpLdr	Lloh370, Lloh371
	.loh AdrpAdrp	Lloh368, Lloh370
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpAdrp	Lloh378, Lloh379
	.loh AdrpAdrp	Lloh377, Lloh378
	.loh AdrpAdd	Lloh380, Lloh381
	.loh AdrpAdd	Lloh384, Lloh385
	.loh AdrpLdr	Lloh382, Lloh383
	.loh AdrpAdd	Lloh386, Lloh387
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
Ltmp817:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp817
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
Lloh388:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh389:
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
Lloh390:
	adrp	x8, l__unnamed_cfstring_.49@PAGE
Lloh391:
	add	x8, x8, l__unnamed_cfstring_.49@PAGEOFF
	str	x8, [x20]
	b	LBB11_27
LBB11_7:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB11_9
; %bb.8:
Lloh392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh393:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB11_9:
	adrp	x23, _gCustomHTML@PAGE
	ldr	x8, [x23, _gCustomHTML@PAGEOFF]
	str	x0, [x23, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh394:
	adrp	x8, _gWebView@PAGE
Lloh395:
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
Lloh396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh397:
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
Lloh398:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh399:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh400:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh401:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh402:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh403:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh404:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh405:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh406:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh407:
	adrp	x8, _gLastDropAt@PAGE
	str	xzr, [x8, _gLastDropAt@PAGEOFF]
Lloh408:
	adrp	x8, _gBackpressured@PAGE
	strb	wzr, [x8, _gBackpressured@PAGEOFF]
Lloh409:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh410:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh411:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh412:
	adrp	x8, _gProbeSends@PAGE
	str	xzr, [x8, _gProbeSends@PAGEOFF]
Lloh413:
	adrp	x8, _gBackpressureDrops@PAGE
	str	xzr, [x8, _gBackpressureDrops@PAGEOFF]
Lloh414:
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
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh416:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp289:
	str	x21, [sp]
Lloh417:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh418:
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
	.loh AdrpLdr	Lloh388, Lloh389
	.loh AdrpAdd	Lloh390, Lloh391
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpAdrp	Lloh413, Lloh414
	.loh AdrpAdrp	Lloh412, Lloh413
	.loh AdrpAdrp	Lloh411, Lloh412
	.loh AdrpAdrp	Lloh410, Lloh411
	.loh AdrpAdrp	Lloh408, Lloh409
	.loh AdrpAdrp	Lloh407, Lloh408
	.loh AdrpAdrp	Lloh406, Lloh407
	.loh AdrpAdrp	Lloh405, Lloh406
	.loh AdrpAdrp	Lloh404, Lloh405
	.loh AdrpAdrp	Lloh403, Lloh404
	.loh AdrpAdrp	Lloh402, Lloh403
	.loh AdrpAdrp	Lloh401, Lloh402
	.loh AdrpAdrp	Lloh399, Lloh400
	.loh AdrpAdrp	Lloh398, Lloh399
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpLdr	Lloh415, Lloh416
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
Ltmp818:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp818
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
Lloh419:
	adrp	x9, _gWebView@PAGE
Lloh420:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB12_6
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh421:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh422:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
LBB12_3:
	str	x8, [x20]
	b	LBB12_13
LBB12_4:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh423:
	adrp	x9, _gWebView@PAGE
Lloh424:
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
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh426:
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
Lloh427:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh428:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	b	LBB12_3
LBB12_11:
Lloh429:
	adrp	x8, _gWebView@PAGE
Lloh430:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh431:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh432:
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
Lloh433:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh434:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp295:
	str	x21, [sp]
Lloh435:
	adrp	x2, l__unnamed_cfstring_.46@PAGE
Lloh436:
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
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdd	Lloh427, Lloh428
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpAdrp	Lloh429, Lloh431
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpAdd	Lloh435, Lloh436
	.loh AdrpLdr	Lloh433, Lloh434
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
Ltmp819:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp819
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
Lloh437:
	adrp	x8, _gWebView@PAGE
Lloh438:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh439:
	adrp	x19, l__unnamed_cfstring_@PAGE
Lloh440:
	add	x19, x19, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB13_4
; %bb.1:
Lloh441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp298:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp299:
; %bb.2:
	mov	x20, x0
LBB13_3:
Lloh443:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh444:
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
	tbz	x16, #62, Ltmp820
	brk	#0xc471
Ltmp820:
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
	.loh AdrpAdd	Lloh439, Lloh440
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpLdr	Lloh443, Lloh444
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
Ltmp821:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp821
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
Lloh445:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh446:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh447:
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
Lloh448:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh449:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh450:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh451:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh452:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh453:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #128]
Lloh454:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh455:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh456:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh457:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #136]
Lloh458:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh459:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh460:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh461:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #144]
Lloh462:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh463:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh464:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh465:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #152]
Lloh466:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh467:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh468:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh469:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #160]
Lloh470:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh471:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh472:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh473:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	str	x0, [sp, #168]
	str	x8, [sp, #80]
Lloh474:
	adrp	x8, _gRotationSource@PAGE
Lloh475:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB14_2
; %bb.1:
Lloh476:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh477:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB14_3
LBB14_2:
Lloh478:
	adrp	x8, l__unnamed_cfstring_.449@PAGE
Lloh479:
	add	x8, x8, l__unnamed_cfstring_.449@PAGEOFF
LBB14_3:
	cmp	w26, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w26, w9, #4, ne
	fcvtzs	w9, d8
	csel	w28, w10, w9, eq
	csel	w19, w9, w10, eq
	str	x8, [sp, #176]
Lloh480:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh481:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh483:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #184]
Lloh484:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh485:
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
Lloh486:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh487:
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
Lloh488:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh489:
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
Lloh490:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh491:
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
Lloh492:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh493:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh494:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh495:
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
Lloh496:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh497:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh498:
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
	tbz	x16, #62, Ltmp822
	brk	#0xc471
Ltmp822:
	b	_objc_autoreleaseReturnValue
LBB14_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh474, Lloh475
	.loh AdrpAdd	Lloh472, Lloh473
	.loh AdrpAdd	Lloh470, Lloh471
	.loh AdrpLdr	Lloh468, Lloh469
	.loh AdrpAdd	Lloh466, Lloh467
	.loh AdrpLdr	Lloh464, Lloh465
	.loh AdrpAdd	Lloh462, Lloh463
	.loh AdrpLdr	Lloh460, Lloh461
	.loh AdrpAdd	Lloh458, Lloh459
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpAdd	Lloh454, Lloh455
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpAdrp	Lloh450, Lloh452
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpAdd	Lloh448, Lloh449
	.loh AdrpLdrGotLdr	Lloh445, Lloh446, Lloh447
	.loh AdrpAdd	Lloh476, Lloh477
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpLdrGotLdr	Lloh496, Lloh497, Lloh498
	.loh AdrpLdr	Lloh494, Lloh495
	.loh AdrpAdrp	Lloh492, Lloh494
	.loh AdrpLdr	Lloh492, Lloh493
	.loh AdrpAdd	Lloh490, Lloh491
	.loh AdrpAdd	Lloh488, Lloh489
	.loh AdrpAdd	Lloh486, Lloh487
	.loh AdrpAdd	Lloh484, Lloh485
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpAdd	Lloh480, Lloh481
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
Lloh499:
	adrp	x8, _gLastRotation@PAGE
Lloh500:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB15_60
LBB15_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh501:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.418@PAGE
Lloh502:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.418@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGE
	tbnz	w9, #0, LBB15_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGEOFF]
Ltmp301:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp302:
; %bb.4:
	mov	x20, x0
Lloh503:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.420@PAGE
Lloh504:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.420@PAGEOFF]
Ltmp303:
	bl	_objc_msgSend
Ltmp304:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB15_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGEOFF]
Ltmp306:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp307:
; %bb.7:
	mov	x19, x0
Lloh505:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.422@PAGE
Lloh506:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.422@PAGEOFF]
Ltmp308:
	bl	_objc_msgSend
Ltmp309:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB15_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.288@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.288@PAGEOFF]
Lloh507:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.290@PAGE
Lloh508:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.290@PAGEOFF]
Ltmp311:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp312:
; %bb.10:
	mov	x22, x0
Lloh509:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.424@PAGE
Lloh510:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.424@PAGEOFF]
Ltmp313:
	bl	_objc_msgSend
Ltmp314:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB15_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.288@PAGEOFF]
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
Lloh511:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh512:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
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
Lloh513:
	adrp	x0, l__unnamed_cfstring_.429@PAGE
Lloh514:
	add	x0, x0, l__unnamed_cfstring_.429@PAGEOFF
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
Lloh515:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh516:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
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
Lloh517:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.431@PAGE
Lloh518:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.431@PAGEOFF]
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
Lloh519:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh520:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh521:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh522:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh523:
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
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpLdr	Lloh509, Lloh510
	.loh AdrpLdr	Lloh511, Lloh512
	.loh AdrpAdd	Lloh513, Lloh514
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpLdr	Lloh517, Lloh518
	.loh AdrpAdrp	Lloh522, Lloh523
	.loh AdrpAdrp	Lloh521, Lloh522
	.loh AdrpAdrp	Lloh520, Lloh521
	.loh AdrpAdrp	Lloh519, Lloh520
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
Ltmp823:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp823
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
Lloh524:
	adrp	x8, _gWin@PAGE
Lloh525:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh526:
	adrp	x9, _gBounds.2@PAGE
Lloh527:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh528:
	adrp	x9, _gBounds.3@PAGE
Lloh529:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB16_5
; %bb.1:
Lloh530:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.252@PAGE
Lloh531:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.252@PAGEOFF]
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp338:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp339:
; %bb.2:
	mov	x21, x0
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.256@PAGE
Lloh535:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.256@PAGEOFF]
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
Lloh536:
	adrp	x8, lCPI16_1@PAGE
Lloh537:
	ldr	d1, [x8, lCPI16_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh538:
	adrp	x8, lCPI16_0@PAGE
Lloh539:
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
Lloh540:
	adrp	x8, lCPI16_0@PAGE
Lloh541:
	ldr	d8, [x8, lCPI16_0@PAGEOFF]
Lloh542:
	adrp	x8, lCPI16_1@PAGE
Lloh543:
	ldr	d9, [x8, lCPI16_1@PAGEOFF]
	b	LBB16_4
LBB16_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpAdrp	Lloh526, Lloh528
	.loh AdrpLdr	Lloh526, Lloh527
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpAdrp	Lloh530, Lloh532
	.loh AdrpLdr	Lloh530, Lloh531
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpAdrp	Lloh536, Lloh538
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpAdrp	Lloh540, Lloh542
	.loh AdrpLdr	Lloh540, Lloh541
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
Ltmp824:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp824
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
Lloh544:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.252@PAGE
Lloh545:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.252@PAGEOFF]
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp343:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp344:
; %bb.1:
	mov	x19, x0
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh549:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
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
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpAdrp	Lloh544, Lloh546
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh548, Lloh549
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
Ltmp825:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp825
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
	sub	sp, sp, #1536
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
Lloh550:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh551:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh552:
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
Lloh553:
	adrp	x8, _gWebView@PAGE
Lloh554:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB18_88
; %bb.1:
Lloh555:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh556:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp348:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp349:
; %bb.2:
	mov	x20, x0
Lloh557:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh558:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB18_87
; %bb.3:
Lloh559:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh560:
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
Lloh561:
	adrp	x0, l__unnamed_cfstring_.454@PAGE
Lloh562:
	add	x0, x0, l__unnamed_cfstring_.454@PAGEOFF
	bl	_rl_log
LBB18_6:
Lloh563:
	adrp	x8, _gTitleLast@PAGE
Lloh564:
	ldr	x2, [x8, _gTitleLast@PAGEOFF]
Lloh565:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
	cbz	x2, LBB18_8
; %bb.7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB18_87
LBB18_8:
	sub	x19, x29, #240
Lloh566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh567:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gTitleLast@PAGE
	ldr	x8, [x9, _gTitleLast@PAGEOFF]
	str	x0, [x9, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
Lloh568:
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19]
	stp	q0, q0, [x19, #32]
Lloh569:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh570:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Lloh571:
	adrp	x2, l__unnamed_cfstring_.459@PAGE
Lloh572:
	add	x2, x2, l__unnamed_cfstring_.459@PAGEOFF
	str	x20, [sp, #336]                 ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh573:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.303@PAGE
Lloh574:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
Ltmp351:
	sub	x2, x29, #240
	add	x3, sp, #1280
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
Lloh575:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.466@PAGE
Lloh576:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.466@PAGEOFF]
Lloh577:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.468@PAGE
Lloh578:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.468@PAGEOFF]
Lloh579:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.471@PAGE
Lloh580:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.471@PAGEOFF]
Lloh581:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.473@PAGE
Lloh582:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.473@PAGEOFF]
	stp	x8, x9, [sp, #376]              ; 16-byte Folded Spill
Lloh583:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
Lloh584:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
Lloh585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.480@PAGE
Lloh586:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.480@PAGEOFF]
Lloh587:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh588:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
	stp	x8, x9, [sp, #352]              ; 16-byte Folded Spill
Lloh589:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.478@PAGE
Lloh590:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.478@PAGEOFF]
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
Lloh591:
	adrp	x2, l__unnamed_cfstring_.464@PAGE
Lloh592:
	add	x2, x2, l__unnamed_cfstring_.464@PAGEOFF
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
Lloh593:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.469@PAGE
Lloh594:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.469@PAGEOFF]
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
Lloh595:
	adrp	x2, l__unnamed_cfstring_.476@PAGE
Lloh596:
	add	x2, x2, l__unnamed_cfstring_.476@PAGEOFF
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
Lloh597:
	adrp	x2, l__unnamed_cfstring_.130@PAGE
Lloh598:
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
Lloh599:
	adrp	x2, l__unnamed_cfstring_.483@PAGE
Lloh600:
	add	x2, x2, l__unnamed_cfstring_.483@PAGEOFF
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
Lloh601:
	adrp	x2, l__unnamed_cfstring_.486@PAGE
Lloh602:
	add	x2, x2, l__unnamed_cfstring_.486@PAGEOFF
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
Lloh603:
	adrp	x2, l__unnamed_cfstring_.489@PAGE
Lloh604:
	add	x2, x2, l__unnamed_cfstring_.489@PAGEOFF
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
Lloh605:
	adrp	x2, l__unnamed_cfstring_.159@PAGE
Lloh606:
	add	x2, x2, l__unnamed_cfstring_.159@PAGEOFF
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
Lloh607:
	adrp	x2, l__unnamed_cfstring_.494@PAGE
Lloh608:
	add	x2, x2, l__unnamed_cfstring_.494@PAGEOFF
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
Lloh609:
	adrp	x2, l__unnamed_cfstring_.497@PAGE
Lloh610:
	add	x2, x2, l__unnamed_cfstring_.497@PAGEOFF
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
Lloh611:
	adrp	x2, l__unnamed_cfstring_.500@PAGE
Lloh612:
	add	x2, x2, l__unnamed_cfstring_.500@PAGEOFF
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
Lloh613:
	adrp	x2, l__unnamed_cfstring_.174@PAGE
Lloh614:
	add	x2, x2, l__unnamed_cfstring_.174@PAGEOFF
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
Lloh615:
	adrp	x2, l__unnamed_cfstring_.503@PAGE
Lloh616:
	add	x2, x2, l__unnamed_cfstring_.503@PAGEOFF
	bl	_objc_msgSend
Ltmp392:
; %bb.64:                               ;   in Loop: Header=BB18_12 Depth=2
	cbz	w0, LBB18_75
; %bb.65:                               ;   in Loop: Header=BB18_12 Depth=2
Ltmp397:
	mov	x0, x21
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
Lloh617:
	adrp	x2, l__unnamed_cfstring_.506@PAGE
Lloh618:
	add	x2, x2, l__unnamed_cfstring_.506@PAGEOFF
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
Lloh619:
	adrp	x2, l__unnamed_cfstring_.509@PAGE
Lloh620:
	add	x2, x2, l__unnamed_cfstring_.509@PAGEOFF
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
	add	x3, sp, #1280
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
	mov	x25, x0
	stp	xzr, xzr, [sp, #408]
Ltmp451:
	add	x0, sp, #416
	add	x1, sp, #408
	bl	_sc_window_size
Ltmp452:
; %bb.91:
	cmp	w25, #90
	mov	w8, #270                        ; =0x10e
	ldp	d1, d0, [sp, #408]
	fcvtzs	w9, d1
	fcvtzs	w10, d0
	ccmp	w25, w8, #4, ne
	csel	w27, w9, w10, eq
	csel	w26, w10, w9, eq
Lloh621:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh622:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #768]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh623:
	adrp	x8, _gShown@PAGE
	ldrb	w2, [x8, _gShown@PAGEOFF]
Lloh624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh625:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp453:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp454:
; %bb.92:
	ldr	x8, [sp, #392]                  ; 8-byte Folded Reload
	str	x8, [sp, #1024]
Lloh626:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh627:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
	str	x8, [sp, #776]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleReady@PAGE
	ldrb	w2, [x8, _gTitleReady@PAGEOFF]
Ltmp455:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp456:
; %bb.93:
	add	x19, sp, #1024
	ldr	x8, [sp, #384]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
Lloh628:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh629:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
	str	x8, [sp, #784]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w2, [x8, _gTitleSeen@PAGEOFF]
Ltmp457:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp458:
; %bb.94:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh630:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh631:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [sp, #792]
Lloh632:
	adrp	x8, _gCustomHTML@PAGE
Lloh633:
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
Lloh634:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh635:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp459:
	bl	_objc_msgSend
Ltmp460:
; %bb.95:
Lloh636:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh637:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	add	x19, sp, #1024
Lloh638:
	adrp	x9, l__unnamed_cfstring_.118@PAGE
Lloh639:
	add	x9, x9, l__unnamed_cfstring_.118@PAGEOFF
Lloh640:
	adrp	x10, l__unnamed_cfstring_.121@PAGE
Lloh641:
	add	x10, x10, l__unnamed_cfstring_.121@PAGEOFF
	cmp	x0, #0
	csel	x9, x10, x9, eq
	stur	x9, [x19, #24]
Lloh642:
	adrp	x9, l__unnamed_cfstring_.124@PAGE
Lloh643:
	add	x9, x9, l__unnamed_cfstring_.124@PAGEOFF
Lloh644:
	adrp	x10, _gOwner@PAGE
Lloh645:
	ldr	x10, [x10, _gOwner@PAGEOFF]
Lloh646:
	adrp	x20, l__unnamed_cfstring_@PAGE
Lloh647:
	add	x20, x20, l__unnamed_cfstring_@PAGEOFF
	cmp	x10, #0
	csel	x10, x20, x10, eq
Lloh648:
	adrp	x11, l__unnamed_cfstring_.127@PAGE
Lloh649:
	add	x11, x11, l__unnamed_cfstring_.127@PAGEOFF
	str	x9, [sp, #800]
	str	x11, [sp, #808]
Lloh650:
	adrp	x9, _gTitleLast@PAGE
Lloh651:
	ldr	x9, [x9, _gTitleLast@PAGEOFF]
	cmp	x9, #0
	csel	x9, x20, x9, eq
	str	x10, [sp, #1056]
	str	x9, [sp, #1064]
	str	x8, [sp, #816]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh652:
	adrp	x8, _gFps@PAGE
Lloh653:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh654:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh655:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
Ltmp461:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp462:
; %bb.96:
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh656:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh657:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #824]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh658:
	adrp	x8, _gDrawFps@PAGE
Lloh659:
	ldr	d0, [x8, _gDrawFps@PAGEOFF]
Ltmp463:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp464:
; %bb.97:
	add	x19, sp, #1024
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh660:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh661:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #832]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh662:
	adrp	x8, _gTargetFps@PAGE
Lloh663:
	ldr	d0, [x8, _gTargetFps@PAGEOFF]
Ltmp465:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp466:
; %bb.98:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh664:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh665:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #840]
	ldr	x19, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp467:
	bl	_sc_device_max_fps
Ltmp468:
; %bb.99:
Ltmp469:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp470:
; %bb.100:
	add	x8, sp, #1024
	ldr	x9, [sp, #344]                  ; 8-byte Folded Reload
	stur	x9, [x8, #72]
Lloh666:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh667:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #848]
Lloh668:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh669:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #704]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh670:
	adrp	x8, _gPrefFpsMin@PAGE
Lloh671:
	ldr	s0, [x8, _gPrefFpsMin@PAGEOFF]
Lloh672:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.144@PAGE
Lloh673:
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
	str	x8, [sp, #736]
Lloh674:
	adrp	x8, l__unnamed_cfstring_.147@PAGE
Lloh675:
	add	x8, x8, l__unnamed_cfstring_.147@PAGEOFF
	str	x8, [sp, #712]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh676:
	adrp	x8, _gPrefFpsMax@PAGE
Lloh677:
	ldr	s0, [x8, _gPrefFpsMax@PAGEOFF]
Ltmp473:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp474:
; %bb.102:
	add	x22, sp, #736
	ldr	x8, [sp, #328]                  ; 8-byte Folded Reload
	stur	x8, [x22, #8]
Lloh678:
	adrp	x8, l__unnamed_cfstring_.150@PAGE
Lloh679:
	add	x8, x8, l__unnamed_cfstring_.150@PAGEOFF
	str	x8, [sp, #720]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh680:
	adrp	x8, _gPrefFpsPreferred@PAGE
Lloh681:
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
Lloh682:
	adrp	x8, l__unnamed_cfstring_.153@PAGE
Lloh683:
	add	x8, x8, l__unnamed_cfstring_.153@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gPrefFpsApplied@PAGE
	ldrb	w2, [x8, _gPrefFpsApplied@PAGEOFF]
Ltmp477:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp478:
; %bb.104:
	add	x8, sp, #736
	ldr	x9, [sp, #312]                  ; 8-byte Folded Reload
	stur	x9, [x8, #24]
Lloh684:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh685:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Lloh686:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh687:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp479:
	add	x2, sp, #736
	add	x3, sp, #704
	str	x1, [sp, #400]                  ; 8-byte Folded Spill
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp480:
; %bb.105:
	add	x8, sp, #1024
	ldr	x9, [sp, #304]                  ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh688:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh689:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
	str	x8, [sp, #856]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh690:
	adrp	x8, _gDrawMs@PAGE
Lloh691:
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Ltmp481:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp482:
; %bb.106:
Lloh692:
	adrp	x8, l__unnamed_cfstring_.159@PAGE
Lloh693:
	add	x8, x8, l__unnamed_cfstring_.159@PAGEOFF
	add	x19, sp, #1024
	ldr	x9, [sp, #296]                  ; 8-byte Folded Reload
	stur	x9, [x19, #88]
	str	x8, [sp, #864]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh694:
	adrp	x8, _gOpsCount@PAGE
Lloh695:
	ldr	w2, [x8, _gOpsCount@PAGEOFF]
Ltmp483:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp484:
; %bb.107:
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	stur	x8, [x19, #96]
Lloh696:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh697:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
	str	x8, [sp, #872]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh698:
	adrp	x8, _gRenderRot@PAGE
Lloh699:
	ldr	w2, [x8, _gRenderRot@PAGEOFF]
Ltmp485:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp486:
; %bb.108:
	add	x19, sp, #1024
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	stur	x8, [x19, #104]
Lloh700:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh701:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #880]
Lloh702:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh703:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh704:
	adrp	x8, _gViewW@PAGE
Lloh705:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp487:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp488:
; %bb.109:
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	str	x8, [sp, #656]
Lloh706:
	adrp	x8, l__unnamed_cfstring_.171@PAGE
Lloh707:
	add	x8, x8, l__unnamed_cfstring_.171@PAGEOFF
	str	x8, [sp, #616]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh708:
	adrp	x8, _gViewH@PAGE
Lloh709:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp489:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp490:
; %bb.110:
Lloh710:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh711:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
	add	x22, sp, #656
	ldr	x9, [sp, #264]                  ; 8-byte Folded Reload
	stur	x9, [x22, #8]
	str	x8, [sp, #624]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh712:
	adrp	x8, _gDpr@PAGE
Lloh713:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp491:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp492:
; %bb.111:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	stur	x8, [x22, #16]
Lloh714:
	adrp	x8, l__unnamed_cfstring_.177@PAGE
Lloh715:
	add	x8, x8, l__unnamed_cfstring_.177@PAGEOFF
	str	x8, [sp, #632]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh716:
	adrp	x8, _gOffTop@PAGE
Lloh717:
	ldr	d0, [x8, _gOffTop@PAGEOFF]
Ltmp493:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp494:
; %bb.112:
	add	x22, sp, #656
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	stur	x8, [x22, #24]
Lloh718:
	adrp	x8, l__unnamed_cfstring_.180@PAGE
Lloh719:
	add	x8, x8, l__unnamed_cfstring_.180@PAGEOFF
	str	x8, [sp, #640]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh720:
	adrp	x8, _gOffLeft@PAGE
Lloh721:
	ldr	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp495:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp496:
; %bb.113:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	stur	x8, [x22, #32]
Lloh722:
	adrp	x8, l__unnamed_cfstring_.183@PAGE
Lloh723:
	add	x8, x8, l__unnamed_cfstring_.183@PAGEOFF
	str	x8, [sp, #648]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh724:
	adrp	x8, _gVH@PAGE
Lloh725:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp497:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp498:
; %bb.114:
	add	x8, sp, #656
	ldr	x9, [sp, #232]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh726:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh727:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp499:
	add	x2, sp, #656
	add	x3, sp, #608
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp500:
; %bb.115:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	stur	x8, [x19, #112]
Lloh728:
	adrp	x8, l__unnamed_cfstring_.186@PAGE
Lloh729:
	add	x8, x8, l__unnamed_cfstring_.186@PAGEOFF
	str	x8, [sp, #888]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh730:
	adrp	x8, _gPushes@PAGE
Lloh731:
	ldr	x2, [x8, _gPushes@PAGEOFF]
Lloh732:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.188@PAGE
Lloh733:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.188@PAGEOFF]
Ltmp501:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp502:
; %bb.116:
	add	x22, sp, #1024
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	stur	x8, [x22, #120]
Lloh734:
	adrp	x8, l__unnamed_cfstring_.191@PAGE
Lloh735:
	add	x8, x8, l__unnamed_cfstring_.191@PAGEOFF
	str	x8, [sp, #896]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh736:
	adrp	x8, _gDropped@PAGE
Lloh737:
	ldr	x2, [x8, _gDropped@PAGEOFF]
Ltmp503:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp504:
; %bb.117:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	stur	x8, [x22, #128]
Lloh738:
	adrp	x8, l__unnamed_cfstring_.194@PAGE
Lloh739:
	add	x8, x8, l__unnamed_cfstring_.194@PAGEOFF
	str	x8, [sp, #904]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh740:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh741:
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Ltmp505:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp506:
; %bb.118:
	add	x22, sp, #1024
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	stur	x8, [x22, #136]
Lloh742:
	adrp	x8, l__unnamed_cfstring_.197@PAGE
Lloh743:
	add	x8, x8, l__unnamed_cfstring_.197@PAGEOFF
	str	x8, [sp, #912]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh744:
	adrp	x8, _gLastSendMs@PAGE
Lloh745:
	ldr	d0, [x8, _gLastSendMs@PAGEOFF]
Ltmp507:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp508:
; %bb.119:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	stur	x8, [x22, #144]
Lloh746:
	adrp	x8, l__unnamed_cfstring_.200@PAGE
Lloh747:
	add	x8, x8, l__unnamed_cfstring_.200@PAGEOFF
	str	x8, [sp, #920]
Lloh748:
	adrp	x8, _gLastSendAt@PAGE
Lloh749:
	ldr	d9, [x8, _gLastSendAt@PAGEOFF]
	fcmp	d9, #0.0
	b.le	LBB18_121
; %bb.120:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d9
Lloh750:
	adrp	x8, lCPI18_0@PAGE
Lloh751:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp509:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp510:
	b	LBB18_122
LBB18_121:
Lloh752:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh753:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_122:
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	str	x0, [sp, #1176]
Lloh754:
	adrp	x8, l__unnamed_cfstring_.204@PAGE
Lloh755:
	add	x8, x8, l__unnamed_cfstring_.204@PAGEOFF
	str	x8, [sp, #928]
Lloh756:
	adrp	x8, _gLastDropAt@PAGE
Lloh757:
	ldr	d10, [x8, _gLastDropAt@PAGEOFF]
	fcmp	d10, #0.0
	b.le	LBB18_124
; %bb.123:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d10
Lloh758:
	adrp	x8, lCPI18_0@PAGE
Lloh759:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp511:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp512:
	b	LBB18_125
LBB18_124:
Lloh760:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh761:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_125:
Lloh762:
	adrp	x8, l__unnamed_cfstring_.207@PAGE
Lloh763:
	add	x8, x8, l__unnamed_cfstring_.207@PAGEOFF
Lloh764:
	adrp	x9, _gLastDropReason@PAGE
Lloh765:
	ldr	x9, [x9, _gLastDropReason@PAGEOFF]
	cmp	x9, #0
	csel	x9, x20, x9, eq
Lloh766:
	adrp	x10, l__unnamed_cfstring_.210@PAGE
Lloh767:
	add	x10, x10, l__unnamed_cfstring_.210@PAGEOFF
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #1184]
	str	x9, [sp, #1192]
	str	x8, [sp, #936]
	str	x10, [sp, #944]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gBackpressured@PAGE
	ldrb	w2, [x8, _gBackpressured@PAGEOFF]
Ltmp513:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp514:
; %bb.126:
	add	x22, sp, #1024
	ldr	x8, [sp, #184]                  ; 8-byte Folded Reload
	stur	x8, [x22, #176]
Lloh768:
	adrp	x8, l__unnamed_cfstring_.213@PAGE
Lloh769:
	add	x8, x8, l__unnamed_cfstring_.213@PAGEOFF
	str	x8, [sp, #952]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh770:
	adrp	x8, _gProbeSends@PAGE
Lloh771:
	ldr	x2, [x8, _gProbeSends@PAGEOFF]
Ltmp515:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp516:
; %bb.127:
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	stur	x8, [x22, #184]
Lloh772:
	adrp	x8, l__unnamed_cfstring_.216@PAGE
Lloh773:
	add	x8, x8, l__unnamed_cfstring_.216@PAGEOFF
	str	x8, [sp, #960]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh774:
	adrp	x8, _gBackpressureDrops@PAGE
Lloh775:
	ldr	x2, [x8, _gBackpressureDrops@PAGEOFF]
Ltmp517:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp518:
; %bb.128:
	add	x19, sp, #1024
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	stur	x8, [x19, #192]
Lloh776:
	adrp	x8, l__unnamed_cfstring_.219@PAGE
Lloh777:
	add	x8, x8, l__unnamed_cfstring_.219@PAGEOFF
Lloh778:
	adrp	x9, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh779:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_@PAGEOFF
Lloh780:
	adrp	x10, l__unnamed_cfstring_.222@PAGE
Lloh781:
	add	x10, x10, l__unnamed_cfstring_.222@PAGEOFF
	str	x8, [sp, #968]
	str	x10, [sp, #976]
Lloh782:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.224@PAGE
Lloh783:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.224@PAGEOFF
	str	x9, [sp, #1224]
	str	x8, [sp, #1232]
Lloh784:
	adrp	x8, l__unnamed_cfstring_.227@PAGE
Lloh785:
	add	x8, x8, l__unnamed_cfstring_.227@PAGEOFF
	str	x8, [sp, #984]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh786:
	adrp	x8, _gLastBytes@PAGE
Lloh787:
	ldr	x2, [x8, _gLastBytes@PAGEOFF]
Lloh788:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh789:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
Ltmp519:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp520:
; %bb.129:
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	stur	x8, [x19, #216]
Lloh790:
	adrp	x8, l__unnamed_cfstring_.232@PAGE
Lloh791:
	add	x8, x8, l__unnamed_cfstring_.232@PAGEOFF
	str	x8, [sp, #992]
Lloh792:
	adrp	x8, _gLastTitleChange@PAGE
Lloh793:
	ldr	d11, [x8, _gLastTitleChange@PAGEOFF]
	fcmp	d11, #0.0
	b.le	LBB18_131
; %bb.130:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	fsub	d0, d8, d11
Lloh794:
	adrp	x8, lCPI18_0@PAGE
Lloh795:
	ldr	d1, [x8, lCPI18_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp521:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp522:
	b	LBB18_132
LBB18_131:
Lloh796:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh797:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB18_132:
Lloh798:
	adrp	x8, l__unnamed_cfstring_.235@PAGE
Lloh799:
	add	x8, x8, l__unnamed_cfstring_.235@PAGEOFF
Lloh800:
	adrp	x9, _gLastError@PAGE
Lloh801:
	ldr	x9, [x9, _gLastError@PAGEOFF]
	cmp	x9, #0
	csel	x9, x20, x9, eq
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #1248]
	str	x9, [sp, #1256]
Lloh802:
	adrp	x9, l__unnamed_cfstring_.238@PAGE
Lloh803:
	add	x9, x9, l__unnamed_cfstring_.238@PAGEOFF
	str	x8, [sp, #1000]
	str	x9, [sp, #1008]
Lloh804:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh805:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #432]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp523:
	mov	x1, x23
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp524:
; %bb.133:
Lloh806:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh807:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	ldr	x9, [sp, #152]                  ; 8-byte Folded Reload
	str	x9, [sp, #520]
	str	x8, [sp, #440]
Lloh808:
	adrp	x8, _gRotationSource@PAGE
Lloh809:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB18_135
; %bb.134:
Lloh810:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh811:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB18_136
LBB18_135:
Lloh812:
	adrp	x8, l__unnamed_cfstring_.449@PAGE
Lloh813:
	add	x8, x8, l__unnamed_cfstring_.449@PAGEOFF
LBB18_136:
	str	x8, [sp, #528]
Lloh814:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh815:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #448]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh816:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh817:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp525:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp526:
; %bb.137:
	add	x19, sp, #520
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh818:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh819:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #456]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh820:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh821:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp527:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp528:
; %bb.138:
	ldr	x8, [sp, #136]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh822:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh823:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #464]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh824:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh825:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp529:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp530:
; %bb.139:
	add	x19, sp, #520
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh826:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh827:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #472]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh828:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh829:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp531:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp532:
; %bb.140:
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	stur	x8, [x19, #40]
Lloh830:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh831:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x8, [sp, #480]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh832:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh833:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp533:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp534:
; %bb.141:
	add	x19, sp, #520
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh834:
	adrp	x8, l__unnamed_cfstring_.86@PAGE
Lloh835:
	add	x8, x8, l__unnamed_cfstring_.86@PAGEOFF
	str	x8, [sp, #488]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #416]
Ltmp535:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp536:
; %bb.142:
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh836:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh837:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #496]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [sp, #408]
Ltmp537:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp538:
; %bb.143:
	add	x19, sp, #520
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh838:
	adrp	x8, l__unnamed_cfstring_.94@PAGE
Lloh839:
	add	x8, x8, l__unnamed_cfstring_.94@PAGEOFF
	str	x8, [sp, #504]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp539:
	mov	x1, x23
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp540:
; %bb.144:
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh840:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh841:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x8, [sp, #512]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp541:
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp542:
; %bb.145:
	add	x8, sp, #520
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh842:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh843:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp543:
	add	x2, sp, #520
	add	x3, sp, #432
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp544:
; %bb.146:
Lloh844:
	adrp	x8, l__unnamed_cfstring_.241@PAGE
Lloh845:
	add	x8, x8, l__unnamed_cfstring_.241@PAGEOFF
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	str	x9, [sp, #1264]
	str	x8, [sp, #1016]
	adrp	x28, _gWin@PAGE
	ldr	x0, [x28, _gWin@PAGEOFF]
Lloh846:
	adrp	x25, ___NSDictionary0__struct@GOTPAGE
Lloh847:
	ldr	x25, [x25, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB18_180
; %bb.147:
Lloh848:
	adrp	x8, _gRoot@PAGE
Lloh849:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB18_180
; %bb.148:
Ltmp545:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp546:
; %bb.149:
	ldr	x0, [x28, _gWin@PAGEOFF]
	str	xzr, [sp, #424]
Ltmp548:
	add	x1, sp, #424
	bl	_sc_probe_remote_hit_test
Ltmp549:
; %bb.150:
	mov	x26, x0
	ldr	x0, [sp, #424]
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_retain
	ldr	x20, [x28, _gWin@PAGEOFF]
	adrp	x19, _gBounds.0@PAGE
	ldr	d0, [x19, _gBounds.0@PAGEOFF]
	adrp	x25, _gBounds.1@PAGE
	ldr	d1, [x25, _gBounds.1@PAGEOFF]
	adrp	x22, _gBounds.2@PAGE
	ldr	d2, [x22, _gBounds.2@PAGEOFF]
	adrp	x27, _gBounds.3@PAGE
	ldr	d3, [x27, _gBounds.3@PAGEOFF]
Ltmp551:
	bl	_CGRectGetMidX
Ltmp552:
; %bb.151:
	mov.16b	v8, v0
	ldr	d0, [x19, _gBounds.0@PAGEOFF]
	ldr	d1, [x25, _gBounds.1@PAGEOFF]
	ldr	d2, [x22, _gBounds.2@PAGEOFF]
	ldr	d3, [x27, _gBounds.3@PAGEOFF]
Ltmp553:
	bl	_CGRectGetMidY
Ltmp554:
; %bb.152:
	mov.16b	v1, v0
Lloh850:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.343@PAGE
Lloh851:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.343@PAGEOFF]
Ltmp555:
	mov	x0, x20
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp556:
; %bb.153:
	cmp	x0, #0
	cset	w27, eq
Ltmp558:
	bl	_objc_release
Ltmp559:
LBB18_154:
Lloh852:
	adrp	x8, l__unnamed_cfstring_.512@PAGE
Lloh853:
	add	x8, x8, l__unnamed_cfstring_.512@PAGEOFF
	stur	x8, [x29, #-240]
Lloh854:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh855:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB18_156
; %bb.155:
Lloh856:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh857:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
Ltmp560:
	bl	_objc_msgSend
Ltmp561:
LBB18_156:
Lloh858:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh859:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp562:
	str	x0, [sp]
Lloh860:
	adrp	x2, l__unnamed_cfstring_.515@PAGE
Lloh861:
	add	x2, x2, l__unnamed_cfstring_.515@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp563:
; %bb.157:
Lloh862:
	adrp	x8, l__unnamed_cfstring_.518@PAGE
Lloh863:
	add	x8, x8, l__unnamed_cfstring_.518@PAGEOFF
Lloh864:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh865:
	adrp	x9, l__unnamed_cfstring_.521@PAGE
Lloh866:
	add	x9, x9, l__unnamed_cfstring_.521@PAGEOFF
Lloh867:
	adrp	x10, l__unnamed_cfstring_.247@PAGE
Lloh868:
	add	x10, x10, l__unnamed_cfstring_.247@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh869:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh870:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #32]                  ; 8-byte Folded Reload
	str	x10, [sp, #1280]
	str	x9, [sp, #1288]
Lloh871:
	adrp	x9, l__unnamed_cfstring_.524@PAGE
Lloh872:
	add	x9, x9, l__unnamed_cfstring_.524@PAGEOFF
	stp	x8, x9, [x29, #-232]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp564:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp565:
; %bb.158:
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	str	x8, [sp, #1296]
Lloh873:
	adrp	x8, l__unnamed_cfstring_.527@PAGE
Lloh874:
	add	x8, x8, l__unnamed_cfstring_.527@PAGEOFF
	stur	x8, [x29, #-216]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp566:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp567:
; %bb.159:
	mov	x19, x0
	str	x0, [sp, #1304]
Lloh875:
	adrp	x8, l__unnamed_cfstring_.530@PAGE
Lloh876:
	add	x8, x8, l__unnamed_cfstring_.530@PAGEOFF
	stur	x8, [x29, #-208]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp568:
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp569:
; %bb.160:
	mov	x26, x0
	str	x0, [sp, #1312]
Lloh877:
	adrp	x8, l__unnamed_cfstring_.533@PAGE
Lloh878:
	add	x8, x8, l__unnamed_cfstring_.533@PAGEOFF
	stur	x8, [x29, #-200]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Ltmp570:
	mov	x1, x23
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp571:
; %bb.161:
	mov	x27, x0
Lloh879:
	adrp	x8, l__unnamed_cfstring_.536@PAGE
Lloh880:
	add	x8, x8, l__unnamed_cfstring_.536@PAGEOFF
Lloh881:
	adrp	x9, l__unnamed_cfstring_.336@PAGE
Lloh882:
	add	x9, x9, l__unnamed_cfstring_.336@PAGEOFF
	ldr	x10, [sp, #16]                  ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh883:
	adrp	x10, l__unnamed_cfstring_.539@PAGE
Lloh884:
	add	x10, x10, l__unnamed_cfstring_.539@PAGEOFF
	str	x0, [sp, #1320]
	str	x9, [sp, #1328]
	stp	x8, x10, [x29, #-192]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp572:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp573:
; %bb.162:
	mov	x23, x0
Lloh885:
	adrp	x8, l__unnamed_cfstring_.542@PAGE
Lloh886:
	add	x8, x8, l__unnamed_cfstring_.542@PAGEOFF
	str	x0, [sp, #1336]
	stur	x8, [x29, #-176]
	ldr	x20, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	x0, [x28, _gWin@PAGEOFF]
Lloh887:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.544@PAGE
Lloh888:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.544@PAGEOFF]
Ltmp574:
	bl	_objc_msgSend
Ltmp575:
; %bb.163:
	mov	x2, x0
Lloh889:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.546@PAGE
Lloh890:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.546@PAGEOFF]
Ltmp576:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp577:
; %bb.164:
	mov	x20, x0
	str	x0, [sp, #1344]
Lloh891:
	adrp	x8, l__unnamed_cfstring_.549@PAGE
Lloh892:
	add	x8, x8, l__unnamed_cfstring_.549@PAGEOFF
	stur	x8, [x29, #-168]
Lloh893:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh894:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh895:
	adrp	x8, _gWebViewRemote@PAGE
Lloh896:
	ldr	x8, [x8, _gWebViewRemote@PAGEOFF]
Ltmp578:
	str	x8, [sp]
Lloh897:
	adrp	x2, l__unnamed_cfstring_.515@PAGE
Lloh898:
	add	x2, x2, l__unnamed_cfstring_.515@PAGEOFF
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp579:
; %bb.165:
	mov	x28, x0
	str	x0, [sp, #1352]
Lloh899:
	adrp	x8, l__unnamed_cfstring_.552@PAGE
Lloh900:
	add	x8, x8, l__unnamed_cfstring_.552@PAGEOFF
	stur	x8, [x29, #-160]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
	ldr	d0, [x22, _gBounds.2@PAGEOFF]
Ltmp580:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp581:
; %bb.166:
	mov	x22, x0
	str	x0, [sp, #1360]
Lloh901:
	adrp	x8, l__unnamed_cfstring_.555@PAGE
Lloh902:
	add	x8, x8, l__unnamed_cfstring_.555@PAGEOFF
	stur	x8, [x29, #-152]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh903:
	adrp	x8, _gBounds.3@PAGE
Lloh904:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp582:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp583:
; %bb.167:
	mov	x24, x0
	str	x0, [sp, #1368]
Lloh905:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh906:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp584:
	add	x2, sp, #1280
	sub	x3, x29, #240
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp585:
; %bb.168:
Ltmp587:
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
Ltmp588:
; %bb.169:
Ltmp589:
	mov	x0, x22
	bl	_objc_release
Ltmp590:
; %bb.170:
Ltmp591:
	mov	x0, x28
	bl	_objc_release
Ltmp592:
; %bb.171:
Ltmp593:
	mov	x0, x20
	bl	_objc_release
Ltmp594:
; %bb.172:
Ltmp595:
	mov	x0, x23
	bl	_objc_release
Ltmp596:
; %bb.173:
Ltmp597:
	mov	x0, x27
	bl	_objc_release
Ltmp598:
; %bb.174:
Ltmp599:
	mov	x0, x26
	bl	_objc_release
Ltmp600:
; %bb.175:
Ltmp601:
	mov	x0, x19
	bl	_objc_release
Ltmp602:
; %bb.176:
Ltmp603:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp604:
; %bb.177:
Ltmp605:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp606:
; %bb.178:
Ltmp607:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp608:
; %bb.179:
Ltmp609:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp610:
LBB18_180:
	fcmp	d11, #0.0
	cset	w20, gt
	str	x25, [sp, #1272]
Lloh907:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGE
Lloh908:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.101@PAGEOFF]
Ltmp611:
	add	x2, sp, #1024
	add	x3, sp, #768
	ldr	x1, [sp, #400]                  ; 8-byte Folded Reload
	mov	w4, #32                         ; =0x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp612:
; %bb.181:
Ltmp613:
	mov	x19, x0
	mov	x0, x25
	bl	_objc_release
Ltmp614:
; %bb.182:
Ltmp615:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp616:
; %bb.183:
Ltmp617:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp618:
; %bb.184:
Ltmp619:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp620:
; %bb.185:
Ltmp621:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp622:
; %bb.186:
Ltmp623:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp624:
; %bb.187:
Ltmp625:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp626:
; %bb.188:
Ltmp627:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp628:
; %bb.189:
Ltmp629:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp630:
; %bb.190:
Ltmp631:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp632:
; %bb.191:
Ltmp633:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp634:
; %bb.192:
Ltmp635:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp636:
; %bb.193:
	cbz	w20, LBB18_195
; %bb.194:
Ltmp637:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp638:
LBB18_195:
	fcmp	d10, #0.0
	cset	w20, gt
Ltmp639:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp640:
; %bb.196:
Ltmp641:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp642:
; %bb.197:
Ltmp643:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp644:
; %bb.198:
Ltmp645:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp646:
; %bb.199:
	cbz	w20, LBB18_201
; %bb.200:
Ltmp647:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp648:
LBB18_201:
	fcmp	d9, #0.0
	b.le	LBB18_203
; %bb.202:
Ltmp649:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp650:
LBB18_203:
Ltmp651:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp652:
; %bb.204:
Ltmp653:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp654:
; %bb.205:
Ltmp655:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp656:
; %bb.206:
Ltmp657:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp658:
; %bb.207:
Ltmp659:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp660:
; %bb.208:
Ltmp661:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp662:
; %bb.209:
Ltmp663:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp664:
; %bb.210:
Ltmp665:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp666:
; %bb.211:
Ltmp667:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp668:
; %bb.212:
Ltmp669:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp670:
; %bb.213:
Ltmp671:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp672:
; %bb.214:
Ltmp673:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp674:
; %bb.215:
Ltmp675:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp676:
; %bb.216:
Ltmp677:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp678:
; %bb.217:
Ltmp679:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp680:
; %bb.218:
Ltmp681:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp682:
; %bb.219:
Ltmp683:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp684:
; %bb.220:
Ltmp685:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp686:
; %bb.221:
Ltmp687:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp688:
; %bb.222:
Ltmp689:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp690:
; %bb.223:
Ltmp691:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp692:
; %bb.224:
Ltmp693:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp694:
; %bb.225:
Ltmp695:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp696:
; %bb.226:
Ltmp697:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp698:
; %bb.227:
Ltmp699:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp700:
; %bb.228:
Ltmp701:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp702:
; %bb.229:
	ldur	x8, [x29, #-136]
Lloh909:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh910:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh911:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB18_231
; %bb.230:
	mov	x0, x19
	add	sp, sp, #1536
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
	tbz	x16, #62, Ltmp826
	brk	#0xc471
Ltmp826:
	b	_objc_autoreleaseReturnValue
LBB18_231:
	bl	___stack_chk_fail
LBB18_232:
Ltmp550:
	b	LBB18_239
LBB18_233:
Ltmp547:
	b	LBB18_239
LBB18_234:
Ltmp350:
	cmp	w1, #1
	b.ne	LBB18_242
; %bb.235:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB18_87
LBB18_236:
Ltmp557:
	cmp	w1, #1
	b.ne	LBB18_239
; %bb.237:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w27, #1                         ; =0x1
	b	LBB18_154
LBB18_238:
Ltmp586:
LBB18_239:
	cmp	w1, #1
	b.ne	LBB18_242
; %bb.240:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh912:
	adrp	x25, ___NSDictionary0__struct@GOTPAGE
Lloh913:
	ldr	x25, [x25, ___NSDictionary0__struct@GOTPAGEOFF]
	b	LBB18_180
LBB18_241:
Ltmp703:
LBB18_242:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh553, Lloh554
	.loh AdrpLdrGotLdr	Lloh550, Lloh551, Lloh552
	.loh AdrpLdr	Lloh555, Lloh556
	.loh AdrpLdr	Lloh557, Lloh558
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpAdrp	Lloh563, Lloh565
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpLdr	Lloh569, Lloh570
	.loh AdrpAdrp	Lloh568, Lloh569
	.loh AdrpLdr	Lloh566, Lloh567
	.loh AdrpLdr	Lloh589, Lloh590
	.loh AdrpLdr	Lloh587, Lloh588
	.loh AdrpAdrp	Lloh585, Lloh587
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpAdrp	Lloh583, Lloh585
	.loh AdrpLdr	Lloh583, Lloh584
	.loh AdrpLdr	Lloh581, Lloh582
	.loh AdrpAdrp	Lloh579, Lloh581
	.loh AdrpLdr	Lloh579, Lloh580
	.loh AdrpAdrp	Lloh577, Lloh579
	.loh AdrpLdr	Lloh577, Lloh578
	.loh AdrpAdrp	Lloh575, Lloh577
	.loh AdrpLdr	Lloh575, Lloh576
	.loh AdrpAdd	Lloh591, Lloh592
	.loh AdrpLdr	Lloh593, Lloh594
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpAdd	Lloh597, Lloh598
	.loh AdrpAdd	Lloh599, Lloh600
	.loh AdrpAdd	Lloh601, Lloh602
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpAdd	Lloh611, Lloh612
	.loh AdrpAdd	Lloh613, Lloh614
	.loh AdrpAdd	Lloh615, Lloh616
	.loh AdrpAdd	Lloh617, Lloh618
	.loh AdrpAdd	Lloh619, Lloh620
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpAdrp	Lloh623, Lloh624
	.loh AdrpAdd	Lloh621, Lloh622
	.loh AdrpAdd	Lloh626, Lloh627
	.loh AdrpAdd	Lloh628, Lloh629
	.loh AdrpLdr	Lloh634, Lloh635
	.loh AdrpAdrp	Lloh632, Lloh634
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpAdd	Lloh630, Lloh631
	.loh AdrpLdr	Lloh654, Lloh655
	.loh AdrpAdrp	Lloh652, Lloh654
	.loh AdrpLdr	Lloh652, Lloh653
	.loh AdrpLdr	Lloh650, Lloh651
	.loh AdrpAdd	Lloh648, Lloh649
	.loh AdrpAdd	Lloh646, Lloh647
	.loh AdrpLdr	Lloh644, Lloh645
	.loh AdrpAdd	Lloh642, Lloh643
	.loh AdrpAdd	Lloh640, Lloh641
	.loh AdrpAdd	Lloh638, Lloh639
	.loh AdrpAdd	Lloh636, Lloh637
	.loh AdrpLdr	Lloh658, Lloh659
	.loh AdrpAdd	Lloh656, Lloh657
	.loh AdrpLdr	Lloh662, Lloh663
	.loh AdrpAdd	Lloh660, Lloh661
	.loh AdrpAdd	Lloh664, Lloh665
	.loh AdrpLdr	Lloh672, Lloh673
	.loh AdrpAdrp	Lloh670, Lloh672
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpAdd	Lloh668, Lloh669
	.loh AdrpAdd	Lloh666, Lloh667
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpAdd	Lloh674, Lloh675
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpAdd	Lloh678, Lloh679
	.loh AdrpAdd	Lloh682, Lloh683
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpAdrp	Lloh684, Lloh686
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpLdr	Lloh690, Lloh691
	.loh AdrpAdd	Lloh688, Lloh689
	.loh AdrpLdr	Lloh694, Lloh695
	.loh AdrpAdd	Lloh692, Lloh693
	.loh AdrpLdr	Lloh698, Lloh699
	.loh AdrpAdd	Lloh696, Lloh697
	.loh AdrpLdr	Lloh704, Lloh705
	.loh AdrpAdd	Lloh702, Lloh703
	.loh AdrpAdd	Lloh700, Lloh701
	.loh AdrpLdr	Lloh708, Lloh709
	.loh AdrpAdd	Lloh706, Lloh707
	.loh AdrpLdr	Lloh712, Lloh713
	.loh AdrpAdd	Lloh710, Lloh711
	.loh AdrpLdr	Lloh716, Lloh717
	.loh AdrpAdd	Lloh714, Lloh715
	.loh AdrpLdr	Lloh720, Lloh721
	.loh AdrpAdd	Lloh718, Lloh719
	.loh AdrpLdr	Lloh724, Lloh725
	.loh AdrpAdd	Lloh722, Lloh723
	.loh AdrpLdr	Lloh726, Lloh727
	.loh AdrpLdr	Lloh732, Lloh733
	.loh AdrpAdrp	Lloh730, Lloh732
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpAdd	Lloh728, Lloh729
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpAdd	Lloh734, Lloh735
	.loh AdrpLdr	Lloh740, Lloh741
	.loh AdrpAdd	Lloh738, Lloh739
	.loh AdrpLdr	Lloh744, Lloh745
	.loh AdrpAdd	Lloh742, Lloh743
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpAdd	Lloh746, Lloh747
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpAdd	Lloh752, Lloh753
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpAdd	Lloh754, Lloh755
	.loh AdrpLdr	Lloh758, Lloh759
	.loh AdrpAdd	Lloh760, Lloh761
	.loh AdrpAdd	Lloh766, Lloh767
	.loh AdrpLdr	Lloh764, Lloh765
	.loh AdrpAdd	Lloh762, Lloh763
	.loh AdrpLdr	Lloh770, Lloh771
	.loh AdrpAdd	Lloh768, Lloh769
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpAdd	Lloh772, Lloh773
	.loh AdrpLdr	Lloh788, Lloh789
	.loh AdrpAdrp	Lloh786, Lloh788
	.loh AdrpLdr	Lloh786, Lloh787
	.loh AdrpAdd	Lloh784, Lloh785
	.loh AdrpAdd	Lloh782, Lloh783
	.loh AdrpAdd	Lloh780, Lloh781
	.loh AdrpAdd	Lloh778, Lloh779
	.loh AdrpAdd	Lloh776, Lloh777
	.loh AdrpLdr	Lloh792, Lloh793
	.loh AdrpAdd	Lloh790, Lloh791
	.loh AdrpLdr	Lloh794, Lloh795
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpAdd	Lloh804, Lloh805
	.loh AdrpAdd	Lloh802, Lloh803
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpAdd	Lloh798, Lloh799
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpAdd	Lloh806, Lloh807
	.loh AdrpAdd	Lloh810, Lloh811
	.loh AdrpAdd	Lloh812, Lloh813
	.loh AdrpLdr	Lloh816, Lloh817
	.loh AdrpAdd	Lloh814, Lloh815
	.loh AdrpLdr	Lloh820, Lloh821
	.loh AdrpAdd	Lloh818, Lloh819
	.loh AdrpLdr	Lloh824, Lloh825
	.loh AdrpAdd	Lloh822, Lloh823
	.loh AdrpLdr	Lloh828, Lloh829
	.loh AdrpAdd	Lloh826, Lloh827
	.loh AdrpLdr	Lloh832, Lloh833
	.loh AdrpAdd	Lloh830, Lloh831
	.loh AdrpAdd	Lloh834, Lloh835
	.loh AdrpAdd	Lloh836, Lloh837
	.loh AdrpAdd	Lloh838, Lloh839
	.loh AdrpAdd	Lloh840, Lloh841
	.loh AdrpLdr	Lloh842, Lloh843
	.loh AdrpLdrGot	Lloh846, Lloh847
	.loh AdrpAdd	Lloh844, Lloh845
	.loh AdrpLdr	Lloh848, Lloh849
	.loh AdrpLdr	Lloh850, Lloh851
	.loh AdrpLdr	Lloh854, Lloh855
	.loh AdrpAdd	Lloh852, Lloh853
	.loh AdrpLdr	Lloh856, Lloh857
	.loh AdrpAdd	Lloh860, Lloh861
	.loh AdrpLdr	Lloh858, Lloh859
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpLdr	Lloh869, Lloh870
	.loh AdrpAdd	Lloh867, Lloh868
	.loh AdrpAdd	Lloh865, Lloh866
	.loh AdrpAdrp	Lloh864, Lloh865
	.loh AdrpAdd	Lloh862, Lloh863
	.loh AdrpAdd	Lloh873, Lloh874
	.loh AdrpAdd	Lloh875, Lloh876
	.loh AdrpAdd	Lloh877, Lloh878
	.loh AdrpAdd	Lloh883, Lloh884
	.loh AdrpAdd	Lloh881, Lloh882
	.loh AdrpAdd	Lloh879, Lloh880
	.loh AdrpLdr	Lloh887, Lloh888
	.loh AdrpAdd	Lloh885, Lloh886
	.loh AdrpLdr	Lloh889, Lloh890
	.loh AdrpAdd	Lloh897, Lloh898
	.loh AdrpLdr	Lloh895, Lloh896
	.loh AdrpAdrp	Lloh893, Lloh895
	.loh AdrpLdr	Lloh893, Lloh894
	.loh AdrpAdd	Lloh891, Lloh892
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpLdr	Lloh903, Lloh904
	.loh AdrpAdd	Lloh901, Lloh902
	.loh AdrpLdr	Lloh905, Lloh906
	.loh AdrpLdr	Lloh907, Lloh908
	.loh AdrpLdrGotLdr	Lloh909, Lloh910, Lloh911
	.loh AdrpLdrGot	Lloh912, Lloh913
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
	.uleb128 Ltmp544-Ltmp351                ;   Call between Ltmp351 and Ltmp544
	.uleb128 Ltmp703-Lfunc_begin10          ;     jumps to Ltmp703
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp545-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp546-Ltmp545                ;   Call between Ltmp545 and Ltmp546
	.uleb128 Ltmp547-Lfunc_begin10          ;     jumps to Ltmp547
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp548-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp549-Ltmp548                ;   Call between Ltmp548 and Ltmp549
	.uleb128 Ltmp550-Lfunc_begin10          ;     jumps to Ltmp550
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp549-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp551-Ltmp549                ;   Call between Ltmp549 and Ltmp551
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp551-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp556-Ltmp551                ;   Call between Ltmp551 and Ltmp556
	.uleb128 Ltmp557-Lfunc_begin10          ;     jumps to Ltmp557
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp558-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp559-Ltmp558                ;   Call between Ltmp558 and Ltmp559
	.uleb128 Ltmp703-Lfunc_begin10          ;     jumps to Ltmp703
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp560-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp585-Ltmp560                ;   Call between Ltmp560 and Ltmp585
	.uleb128 Ltmp586-Lfunc_begin10          ;     jumps to Ltmp586
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp587-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp702-Ltmp587                ;   Call between Ltmp587 and Ltmp702
	.uleb128 Ltmp703-Lfunc_begin10          ;     jumps to Ltmp703
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp702-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Lfunc_end10-Ltmp702            ;   Call between Ltmp702 and Lfunc_end10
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
Ltmp827:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp827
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
Lloh914:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh915:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh916:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh917:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB19_2
; %bb.1:
	str	x19, [sp]
Lloh918:
	adrp	x0, l__unnamed_cfstring_.287@PAGE
Lloh919:
	add	x0, x0, l__unnamed_cfstring_.287@PAGEOFF
	bl	_rl_log
LBB19_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp828
	brk	#0xc471
Ltmp828:
	b	_objc_release
	.loh AdrpLdr	Lloh916, Lloh917
	.loh AdrpLdr	Lloh914, Lloh915
	.loh AdrpAdd	Lloh918, Lloh919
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
Lloh920:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh921:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh922:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh923:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.288@PAGE
Lloh924:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.288@PAGEOFF]
Lloh925:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.290@PAGE
Lloh926:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.290@PAGEOFF]
Ltmp704:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp705:
; %bb.1:
Ltmp706:
	mov	x19, x0
Lloh927:
	adrp	x0, l__unnamed_cfstring_.293@PAGE
Lloh928:
	add	x0, x0, l__unnamed_cfstring_.293@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp707:
; %bb.2:
Ltmp708:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp709:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.303@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB20_26
; %bb.4:
Ltmp711:
Lloh929:
	adrp	x0, l__unnamed_cfstring_.293@PAGE
Lloh930:
	add	x0, x0, l__unnamed_cfstring_.293@PAGEOFF
	bl	_NSSelectorFromString
Ltmp712:
; %bb.5:
	mov	x2, x0
Lloh931:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.295@PAGE
Lloh932:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.295@PAGEOFF]
Ltmp713:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp714:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
Ltmp716:
Lloh933:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh934:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp717:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB20_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh935:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh936:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.304@PAGE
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
Ltmp719:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp720:
LBB20_12:                               ;   in Loop: Header=BB20_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp722:
	bl	_NSSelectorFromString
Ltmp723:
; %bb.13:                               ;   in Loop: Header=BB20_10 Depth=2
	cbz	x28, LBB20_21
; %bb.14:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp724:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp725:
; %bb.15:                               ;   in Loop: Header=BB20_10 Depth=2
	tbz	w0, #0, LBB20_21
; %bb.16:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp727:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp728:
; %bb.17:                               ;   in Loop: Header=BB20_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.304@PAGEOFF]
Ltmp729:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp730:
; %bb.18:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp731:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp732:
; %bb.19:                               ;   in Loop: Header=BB20_10 Depth=2
	tbnz	w0, #0, LBB20_50
; %bb.20:                               ;   in Loop: Header=BB20_10 Depth=2
Ltmp734:
	mov	x0, x21
	bl	_objc_release
Ltmp735:
LBB20_21:                               ;   in Loop: Header=BB20_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB20_10
; %bb.22:                               ;   in Loop: Header=BB20_9 Depth=1
Ltmp736:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp737:
; %bb.23:                               ;   in Loop: Header=BB20_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB20_9
LBB20_24:
Ltmp739:
	mov	x0, x28
	bl	_objc_release
Ltmp740:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB20_26:
Ltmp741:
Lloh937:
	adrp	x0, l__unnamed_cfstring_.307@PAGE
Lloh938:
	add	x0, x0, l__unnamed_cfstring_.307@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp742:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh939:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.309@PAGE
Lloh940:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.309@PAGEOFF]
Ltmp744:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp745:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
Ltmp746:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp747:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB20_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.304@PAGE
LBB20_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB20_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh941:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.311@PAGE
Lloh942:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.311@PAGEOFF]
LBB20_32:                               ;   Parent Loop BB20_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB20_34
; %bb.33:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp749:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp750:
LBB20_34:                               ;   in Loop: Header=BB20_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.304@PAGEOFF]
Ltmp751:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp752:
; %bb.35:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp753:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp754:
; %bb.36:                               ;   in Loop: Header=BB20_32 Depth=2
	tbz	w0, #0, LBB20_45
; %bb.37:                               ;   in Loop: Header=BB20_32 Depth=2
	cbz	x22, LBB20_40
; %bb.38:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp756:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp757:
; %bb.39:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	x27, x0
	b	LBB20_41
LBB20_40:                               ;   in Loop: Header=BB20_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB20_41:                               ;   in Loop: Header=BB20_32 Depth=2
Ltmp758:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp759:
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
Ltmp761:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp762:
; %bb.44:                               ;   in Loop: Header=BB20_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB20_45:                               ;   in Loop: Header=BB20_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB20_32
; %bb.46:                               ;   in Loop: Header=BB20_31 Depth=1
Ltmp763:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp764:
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
Ltmp766:
	mov	x0, x28
	bl	_objc_release
Ltmp767:
; %bb.51:
Ltmp768:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp769:
LBB20_52:
	ldur	x8, [x29, #-96]
Lloh943:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh944:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh945:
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
	tbz	x16, #62, Ltmp829
	brk	#0xc471
Ltmp829:
	b	_objc_autoreleaseReturnValue
LBB20_54:
	bl	___stack_chk_fail
LBB20_55:
Ltmp718:
	b	LBB20_69
LBB20_56:
Ltmp743:
	b	LBB20_69
LBB20_57:
Ltmp738:
	b	LBB20_69
LBB20_58:
Ltmp715:
	b	LBB20_69
LBB20_59:
Ltmp748:
	b	LBB20_69
LBB20_60:
Ltmp710:
	b	LBB20_69
LBB20_61:
Ltmp765:
	b	LBB20_69
LBB20_62:
Ltmp721:
	b	LBB20_69
LBB20_63:
Ltmp733:
	b	LBB20_69
LBB20_64:
Ltmp726:
	b	LBB20_69
LBB20_65:
Ltmp770:
LBB20_66:
	bl	__Unwind_Resume
LBB20_67:
Ltmp760:
	b	LBB20_69
LBB20_68:
Ltmp755:
LBB20_69:
	cmp	w1, #1
	b.ne	LBB20_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB20_52
	.loh AdrpLdr	Lloh925, Lloh926
	.loh AdrpAdrp	Lloh923, Lloh925
	.loh AdrpLdr	Lloh923, Lloh924
	.loh AdrpLdrGotLdr	Lloh920, Lloh921, Lloh922
	.loh AdrpAdd	Lloh927, Lloh928
	.loh AdrpAdd	Lloh929, Lloh930
	.loh AdrpLdr	Lloh931, Lloh932
	.loh AdrpAdd	Lloh933, Lloh934
	.loh AdrpAdd	Lloh935, Lloh936
	.loh AdrpAdd	Lloh937, Lloh938
	.loh AdrpLdr	Lloh939, Lloh940
	.loh AdrpLdr	Lloh941, Lloh942
	.loh AdrpLdrGotLdr	Lloh943, Lloh944, Lloh945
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
	.uleb128 Ltmp704-Lfunc_begin11          ; >> Call Site 1 <<
	.uleb128 Ltmp709-Ltmp704                ;   Call between Ltmp704 and Ltmp709
	.uleb128 Ltmp710-Lfunc_begin11          ;     jumps to Ltmp710
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp711-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp714-Ltmp711                ;   Call between Ltmp711 and Ltmp714
	.uleb128 Ltmp715-Lfunc_begin11          ;     jumps to Ltmp715
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp716-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp717-Ltmp716                ;   Call between Ltmp716 and Ltmp717
	.uleb128 Ltmp718-Lfunc_begin11          ;     jumps to Ltmp718
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp719-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp720-Ltmp719                ;   Call between Ltmp719 and Ltmp720
	.uleb128 Ltmp721-Lfunc_begin11          ;     jumps to Ltmp721
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp722-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp725-Ltmp722                ;   Call between Ltmp722 and Ltmp725
	.uleb128 Ltmp726-Lfunc_begin11          ;     jumps to Ltmp726
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp727-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp732-Ltmp727                ;   Call between Ltmp727 and Ltmp732
	.uleb128 Ltmp733-Lfunc_begin11          ;     jumps to Ltmp733
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp734-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Ltmp735-Ltmp734                ;   Call between Ltmp734 and Ltmp735
	.uleb128 Ltmp770-Lfunc_begin11          ;     jumps to Ltmp770
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp736-Lfunc_begin11          ; >> Call Site 8 <<
	.uleb128 Ltmp737-Ltmp736                ;   Call between Ltmp736 and Ltmp737
	.uleb128 Ltmp738-Lfunc_begin11          ;     jumps to Ltmp738
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp739-Lfunc_begin11          ; >> Call Site 9 <<
	.uleb128 Ltmp740-Ltmp739                ;   Call between Ltmp739 and Ltmp740
	.uleb128 Ltmp770-Lfunc_begin11          ;     jumps to Ltmp770
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp741-Lfunc_begin11          ; >> Call Site 10 <<
	.uleb128 Ltmp742-Ltmp741                ;   Call between Ltmp741 and Ltmp742
	.uleb128 Ltmp743-Lfunc_begin11          ;     jumps to Ltmp743
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp744-Lfunc_begin11          ; >> Call Site 11 <<
	.uleb128 Ltmp747-Ltmp744                ;   Call between Ltmp744 and Ltmp747
	.uleb128 Ltmp748-Lfunc_begin11          ;     jumps to Ltmp748
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp749-Lfunc_begin11          ; >> Call Site 12 <<
	.uleb128 Ltmp754-Ltmp749                ;   Call between Ltmp749 and Ltmp754
	.uleb128 Ltmp755-Lfunc_begin11          ;     jumps to Ltmp755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp756-Lfunc_begin11          ; >> Call Site 13 <<
	.uleb128 Ltmp759-Ltmp756                ;   Call between Ltmp756 and Ltmp759
	.uleb128 Ltmp760-Lfunc_begin11          ;     jumps to Ltmp760
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp759-Lfunc_begin11          ; >> Call Site 14 <<
	.uleb128 Ltmp761-Ltmp759                ;   Call between Ltmp759 and Ltmp761
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp761-Lfunc_begin11          ; >> Call Site 15 <<
	.uleb128 Ltmp762-Ltmp761                ;   Call between Ltmp761 and Ltmp762
	.uleb128 Ltmp770-Lfunc_begin11          ;     jumps to Ltmp770
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp763-Lfunc_begin11          ; >> Call Site 16 <<
	.uleb128 Ltmp764-Ltmp763                ;   Call between Ltmp763 and Ltmp764
	.uleb128 Ltmp765-Lfunc_begin11          ;     jumps to Ltmp765
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp766-Lfunc_begin11          ; >> Call Site 17 <<
	.uleb128 Ltmp769-Ltmp766                ;   Call between Ltmp766 and Ltmp769
	.uleb128 Ltmp770-Lfunc_begin11          ;     jumps to Ltmp770
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp769-Lfunc_begin11          ; >> Call Site 18 <<
	.uleb128 Lfunc_end11-Ltmp769            ;   Call between Ltmp769 and Lfunc_end11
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
Ltmp830:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp830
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
	mov	x19, x0
	bl	_objc_retain
	cbz	x19, LBB21_6
; %bb.1:
	bl	_sc_device_max_fps
	mov	x21, x0
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
	cmp	w0, #60
	mov	w8, #60                         ; =0x3c
	csel	w22, w0, w8, lo
Lloh946:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.325@PAGE
Lloh947:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.325@PAGEOFF]
Ltmp771:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp772:
; %bb.2:
	tbz	w0, #0, LBB21_6
; %bb.3:
	ucvtf	s8, w21
	ucvtf	s9, w22
	mov	x0, x19
	bl	_objc_retain
Ltmp774:
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov.16b	v2, v8
	bl	_CAFrameRateRangeMake
Ltmp775:
; %bb.4:
Ltmp776:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp777:
; %bb.5:
Lloh948:
	adrp	x8, _gPrefFpsMin@PAGE
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
Lloh949:
	adrp	x8, _gPrefFpsMax@PAGE
	str	s8, [x8, _gPrefFpsMax@PAGEOFF]
Lloh950:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	s8, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh951:
	adrp	x8, _gPrefFpsApplied@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gPrefFpsApplied@PAGEOFF]
	mov	x0, x19
	bl	_objc_release
LBB21_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp831
	brk	#0xc471
Ltmp831:
	b	_objc_release
LBB21_7:
Ltmp778:
	b	LBB21_9
LBB21_8:
Ltmp773:
LBB21_9:
	cmp	w1, #1
	b.ne	LBB21_11
; %bb.10:
	bl	_objc_begin_catch
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
	bl	_objc_end_catch
	b	LBB21_6
LBB21_11:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpAdrp	Lloh950, Lloh951
	.loh AdrpAdrp	Lloh949, Lloh950
	.loh AdrpAdrp	Lloh948, Lloh949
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
	.uleb128 Ltmp771-Lfunc_begin12          ;   Call between Lfunc_begin12 and Ltmp771
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp771-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp772-Ltmp771                ;   Call between Ltmp771 and Ltmp772
	.uleb128 Ltmp773-Lfunc_begin12          ;     jumps to Ltmp773
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp772-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp774-Ltmp772                ;   Call between Ltmp772 and Ltmp774
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp774-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp777-Ltmp774                ;   Call between Ltmp774 and Ltmp777
	.uleb128 Ltmp778-Lfunc_begin12          ;     jumps to Ltmp778
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp777-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Lfunc_end12-Ltmp777            ;   Call between Ltmp777 and Lfunc_end12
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
Ltmp832:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp832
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
Lloh952:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh953:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh954:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB22_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB22_17
; %bb.2:
Lloh955:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh956:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
Ltmp779:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp780:
LBB22_3:
Lloh957:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.327@PAGE
Lloh958:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.327@PAGEOFF]
Ltmp782:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp783:
; %bb.4:
	mov	x21, x0
LBB22_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh959:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.303@PAGE
Lloh960:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
Ltmp785:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp786:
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
Ltmp787:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp788:
LBB22_11:                               ;   in Loop: Header=BB22_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp789:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp790:
; %bb.12:                               ;   in Loop: Header=BB22_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB22_9
; %bb.13:                               ;   in Loop: Header=BB22_8 Depth=1
Ltmp791:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp792:
; %bb.14:                               ;   in Loop: Header=BB22_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB22_8
LBB22_15:
Ltmp793:
	mov	x0, x21
	bl	_objc_release
Ltmp794:
; %bb.16:
Ltmp795:
	mov	x0, x21
	bl	_objc_release
Ltmp796:
LBB22_17:
Ltmp797:
	mov	x0, x19
	bl	_objc_release
Ltmp798:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh961:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh962:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh963:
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
Ltmp784:
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB22_5
LBB22_23:
Ltmp781:
	cbz	w1, LBB22_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_3
LBB22_26:
Ltmp799:
LBB22_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh952, Lloh953, Lloh954
	.loh AdrpLdr	Lloh955, Lloh956
	.loh AdrpLdr	Lloh957, Lloh958
	.loh AdrpLdr	Lloh959, Lloh960
	.loh AdrpLdrGotLdr	Lloh961, Lloh962, Lloh963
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
	.uleb128 Ltmp779-Lfunc_begin13          ;   Call between Lfunc_begin13 and Ltmp779
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp779-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp780-Ltmp779                ;   Call between Ltmp779 and Ltmp780
	.uleb128 Ltmp781-Lfunc_begin13          ;     jumps to Ltmp781
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp782-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp783-Ltmp782                ;   Call between Ltmp782 and Ltmp783
	.uleb128 Ltmp784-Lfunc_begin13          ;     jumps to Ltmp784
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp783-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp785-Ltmp783                ;   Call between Ltmp783 and Ltmp785
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp785-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp798-Ltmp785                ;   Call between Ltmp785 and Ltmp798
	.uleb128 Ltmp799-Lfunc_begin13          ;     jumps to Ltmp799
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp798-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Lfunc_end13-Ltmp798            ;   Call between Ltmp798 and Lfunc_end13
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
Ltmp833:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp833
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
Lloh964:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh965:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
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
Lloh966:
	adrp	x8, _gBounds.0@PAGE
Lloh967:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh968:
	adrp	x8, _gBounds.1@PAGE
Lloh969:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp800:
	bl	_CGRectGetMidX
Ltmp801:
; %bb.4:
	mov.16b	v8, v0
	b	LBB23_7
LBB23_5:
Lloh970:
	adrp	x8, l__unnamed_cfstring_.342@PAGE
Lloh971:
	add	x8, x8, l__unnamed_cfstring_.342@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB23_17
LBB23_6:
Lloh972:
	adrp	x8, lCPI23_0@PAGE
Lloh973:
	ldr	d8, [x8, lCPI23_0@PAGEOFF]
LBB23_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB23_10
; %bb.8:
Lloh974:
	adrp	x8, _gBounds.0@PAGE
Lloh975:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh976:
	adrp	x8, _gBounds.1@PAGE
Lloh977:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp803:
	bl	_CGRectGetMidY
Ltmp804:
; %bb.9:
	mov.16b	v1, v0
	b	LBB23_11
LBB23_10:
Lloh978:
	adrp	x8, lCPI23_1@PAGE
Lloh979:
	ldr	d1, [x8, lCPI23_1@PAGEOFF]
LBB23_11:
Lloh980:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.343@PAGE
Lloh981:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.343@PAGEOFF]
Ltmp805:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp806:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB23_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh982:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh983:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh984:
	adrp	x9, l_.str.353@PAGE
Lloh985:
	add	x9, x9, l_.str.353@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh986:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh987:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	str	x9, [sp]
Lloh988:
	adrp	x2, l__unnamed_cfstring_.352@PAGE
Lloh989:
	add	x2, x2, l__unnamed_cfstring_.352@PAGEOFF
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
Lloh990:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh991:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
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
Ltmp802:
	b	LBB23_20
LBB23_19:
Ltmp807:
LBB23_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB23_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh992:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh993:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh994:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh995:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp808:
	str	x23, [sp]
Lloh996:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh997:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp809:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB23_15
LBB23_23:
Ltmp810:
	mov	x23, x0
	bl	_objc_end_catch
LBB23_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh964, Lloh965
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpAdrp	Lloh966, Lloh968
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpAdd	Lloh970, Lloh971
	.loh AdrpLdr	Lloh972, Lloh973
	.loh AdrpLdr	Lloh976, Lloh977
	.loh AdrpAdrp	Lloh974, Lloh976
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpLdr	Lloh978, Lloh979
	.loh AdrpLdr	Lloh980, Lloh981
	.loh AdrpAdd	Lloh988, Lloh989
	.loh AdrpLdr	Lloh986, Lloh987
	.loh AdrpAdd	Lloh984, Lloh985
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpAdd	Lloh990, Lloh991
	.loh AdrpAdd	Lloh996, Lloh997
	.loh AdrpLdr	Lloh994, Lloh995
	.loh AdrpAdrp	Lloh992, Lloh994
	.loh AdrpLdr	Lloh992, Lloh993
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
	.uleb128 Ltmp800-Lfunc_begin14          ;   Call between Lfunc_begin14 and Ltmp800
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp800-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp801-Ltmp800                ;   Call between Ltmp800 and Ltmp801
	.uleb128 Ltmp802-Lfunc_begin14          ;     jumps to Ltmp802
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp803-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp806-Ltmp803                ;   Call between Ltmp803 and Ltmp806
	.uleb128 Ltmp807-Lfunc_begin14          ;     jumps to Ltmp807
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp806-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp808-Ltmp806                ;   Call between Ltmp806 and Ltmp808
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp808-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp809-Ltmp808                ;   Call between Ltmp808 and Ltmp809
	.uleb128 Ltmp810-Lfunc_begin14          ;     jumps to Ltmp810
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp809-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Lfunc_end14-Ltmp809            ;   Call between Ltmp809 and Lfunc_end14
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
Ltmp834:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp834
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
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.156
l__unnamed_cfstring_.156:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.155
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"ops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.159
l__unnamed_cfstring_.159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.158
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.161:                             ; @.str.161
	.asciz	"renderRotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.162
l__unnamed_cfstring_.162:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.161
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"viewport"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.167:                             ; @.str.167
	.asciz	"innerWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.168
l__unnamed_cfstring_.168:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.167
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gViewW,8,3      ; @gViewW
	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"innerHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gViewH,8,3      ; @gViewH
	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"dpr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDpr,8,3        ; @gDpr
	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"visualViewportOffsetTop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.177
l__unnamed_cfstring_.177:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.176
	.quad	23                              ; 0x17

.zerofill __DATA,__bss,_gOffTop,8,3     ; @gOffTop
	.section	__TEXT,__cstring,cstring_literals
l_.str.179:                             ; @.str.179
	.asciz	"visualViewportOffsetLeft"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.180
l__unnamed_cfstring_.180:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.179
	.quad	24                              ; 0x18

.zerofill __DATA,__bss,_gOffLeft,8,3    ; @gOffLeft
	.section	__TEXT,__cstring,cstring_literals
l_.str.182:                             ; @.str.182
	.asciz	"visualViewportHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.183
l__unnamed_cfstring_.183:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.182
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gVH,8,3         ; @gVH
	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"pushes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.186
l__unnamed_cfstring_.186:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.185
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.187:              ; @OBJC_METH_VAR_NAME_.187
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.188
_OBJC_SELECTOR_REFERENCES_.188:
	.quad	l_OBJC_METH_VAR_NAME_.187

	.section	__TEXT,__cstring,cstring_literals
l_.str.190:                             ; @.str.190
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.191
l__unnamed_cfstring_.191:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.190
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.193:                             ; @.str.193
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.194
l__unnamed_cfstring_.194:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.193
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.196:                             ; @.str.196
	.asciz	"last_send_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.197
l__unnamed_cfstring_.197:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.196
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.199:                             ; @.str.199
	.asciz	"last_send_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.200
l__unnamed_cfstring_.200:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.199
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.201:                             ; @.str.201
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.201
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"last_drop_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.203
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.206:                             ; @.str.206
	.asciz	"last_drop_reason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.207
l__unnamed_cfstring_.207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.206
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.209:                             ; @.str.209
	.asciz	"backpressured"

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
	.asciz	"probe_sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.213
l__unnamed_cfstring_.213:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.212
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"backpressure_drops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.218:                             ; @.str.218
	.asciz	"max_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.219
l__unnamed_cfstring_.219:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.218
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4054000000000000              ; double 80

	.section	__TEXT,__cstring,cstring_literals
l_.str.221:                             ; @.str.221
	.asciz	"probe_interval_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.222
l__unnamed_cfstring_.222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.221
	.quad	17                              ; 0x11

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.224
l__unnamed_nsconstantdoublenumber_.224:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4087700000000000              ; double 750

	.section	__TEXT,__cstring,cstring_literals
l_.str.226:                             ; @.str.226
	.asciz	"last_scene_bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.227
l__unnamed_cfstring_.227:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.226
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.228:              ; @OBJC_METH_VAR_NAME_.228
	.asciz	"numberWithLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.229
_OBJC_SELECTOR_REFERENCES_.229:
	.quad	l_OBJC_METH_VAR_NAME_.228

	.section	__TEXT,__cstring,cstring_literals
l_.str.231:                             ; @.str.231
	.asciz	"title_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.232
l__unnamed_cfstring_.232:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.231
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.234:                             ; @.str.234
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.235
l__unnamed_cfstring_.235:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.234
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.237:                             ; @.str.237
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.238
l__unnamed_cfstring_.238:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.237
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.240:                             ; @.str.240
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.241
l__unnamed_cfstring_.241:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.240
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gWinRemoteClass,8,3 ; @gWinRemoteClass
.zerofill __DATA,__bss,_gWinHitTestTarget,8,3 ; @gWinHitTestTarget
.zerofill __DATA,__bss,_gWinIsPassive,1,0 ; @gWinIsPassive
.zerofill __DATA,__bss,_gWinForcedHitTestNil,1,0 ; @gWinForcedHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.246:                             ; @.str.246
	.asciz	"AXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.247
l__unnamed_cfstring_.247:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.246
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.248:              ; @OBJC_METH_VAR_NAME_.248
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.249
_OBJC_SELECTOR_REFERENCES_.249:
	.quad	l_OBJC_METH_VAR_NAME_.248

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.251
_OBJC_SELECTOR_REFERENCES_.251:
	.quad	l_OBJC_METH_VAR_NAME_.250

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.252"
_OBJC_CLASSLIST_REFERENCES_$_.252:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.253:              ; @OBJC_METH_VAR_NAME_.253
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.254
_OBJC_SELECTOR_REFERENCES_.254:
	.quad	l_OBJC_METH_VAR_NAME_.253

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.255:              ; @OBJC_METH_VAR_NAME_.255
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.256
_OBJC_SELECTOR_REFERENCES_.256:
	.quad	l_OBJC_METH_VAR_NAME_.255

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.257:              ; @OBJC_METH_VAR_NAME_.257
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.258
_OBJC_SELECTOR_REFERENCES_.258:
	.quad	l_OBJC_METH_VAR_NAME_.257

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"[scriptcanvas] AXUIPassiveWindow creation failed: %@; using ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.262"
_OBJC_CLASSLIST_REFERENCES_$_.262:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.263"
_OBJC_CLASSLIST_REFERENCES_$_.263:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.264:              ; @OBJC_METH_VAR_NAME_.264
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.265
_OBJC_SELECTOR_REFERENCES_.265:
	.quad	l_OBJC_METH_VAR_NAME_.264

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.266:              ; @OBJC_METH_VAR_NAME_.266
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.267
_OBJC_SELECTOR_REFERENCES_.267:
	.quad	l_OBJC_METH_VAR_NAME_.266

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.269
_OBJC_SELECTOR_REFERENCES_.269:
	.quad	l_OBJC_METH_VAR_NAME_.268

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.271
_OBJC_SELECTOR_REFERENCES_.271:
	.quad	l_OBJC_METH_VAR_NAME_.270

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.273
_OBJC_SELECTOR_REFERENCES_.273:
	.quad	l_OBJC_METH_VAR_NAME_.272

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.274"
_OBJC_CLASSLIST_REFERENCES_$_.274:
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.276:                             ; @.str.276
	.asciz	"overlay root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.277
l__unnamed_cfstring_.277:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.276
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.278:              ; @OBJC_METH_VAR_NAME_.278
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.279
_OBJC_SELECTOR_REFERENCES_.279:
	.quad	l_OBJC_METH_VAR_NAME_.278

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.280:              ; @OBJC_METH_VAR_NAME_.280
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.281
_OBJC_SELECTOR_REFERENCES_.281:
	.quad	l_OBJC_METH_VAR_NAME_.280

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__TEXT,__cstring,cstring_literals
l_.str.283:                             ; @.str.283
	.asciz	"overlay window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.284
l__unnamed_cfstring_.284:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.283
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.286:                             ; @.str.286
	.asciz	"[scriptcanvas] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.287
l__unnamed_cfstring_.287:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.286
	.quad	24                              ; 0x18

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.288"
_OBJC_CLASSLIST_REFERENCES_$_.288:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.289:              ; @OBJC_METH_VAR_NAME_.289
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.290
_OBJC_SELECTOR_REFERENCES_.290:
	.quad	l_OBJC_METH_VAR_NAME_.289

	.section	__TEXT,__cstring,cstring_literals
l_.str.292:                             ; @.str.292
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.293
l__unnamed_cfstring_.293:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.292
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.294:              ; @OBJC_METH_VAR_NAME_.294
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.295
_OBJC_SELECTOR_REFERENCES_.295:
	.quad	l_OBJC_METH_VAR_NAME_.294

	.section	__TEXT,__cstring,cstring_literals
l_.str.297:                             ; @.str.297
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.298
l__unnamed_cfstring_.298:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.297
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.300:                             ; @.str.300
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.301
l__unnamed_cfstring_.301:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.300
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.298
	.quad	l__unnamed_cfstring_.301

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.302:              ; @OBJC_METH_VAR_NAME_.302
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.303
_OBJC_SELECTOR_REFERENCES_.303:
	.quad	l_OBJC_METH_VAR_NAME_.302

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.304"
_OBJC_CLASSLIST_REFERENCES_$_.304:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.306:                             ; @.str.306
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.307
l__unnamed_cfstring_.307:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.306
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.308:              ; @OBJC_METH_VAR_NAME_.308
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.309
_OBJC_SELECTOR_REFERENCES_.309:
	.quad	l_OBJC_METH_VAR_NAME_.308

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.310:              ; @OBJC_METH_VAR_NAME_.310
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.311
_OBJC_SELECTOR_REFERENCES_.311:
	.quad	l_OBJC_METH_VAR_NAME_.310

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.312:              ; @OBJC_METH_VAR_NAME_.312
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.313
_OBJC_SELECTOR_REFERENCES_.313:
	.quad	l_OBJC_METH_VAR_NAME_.312

	.section	__TEXT,__cstring,cstring_literals
l_.str.314:                             ; @.str.314
	.asciz	"object_getClass"

l_.str.315:                             ; @.str.315
	.asciz	"sched_yield"

l_.str.316:                             ; @.str.316
	.asciz	"hitTest:withEvent:"

l_.str.317:                             ; @.str.317
	.asciz	"pointInside:withEvent:"

l_.str.318:                             ; @.str.318
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.319:                             ; @.str.319
	.asciz	"class_replaceMethod"

l_.str.320:                             ; @.str.320
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.322:                             ; @.str.322
	.asciz	"[scriptcanvas] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.323
l__unnamed_cfstring_.323:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.322
	.quad	104                             ; 0x68

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gDeviceMaxFps
_gDeviceMaxFps:
	.long	60                              ; 0x3c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.324:              ; @OBJC_METH_VAR_NAME_.324
	.asciz	"setPreferredFrameRateRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.325
_OBJC_SELECTOR_REFERENCES_.325:
	.quad	l_OBJC_METH_VAR_NAME_.324

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.326:              ; @OBJC_METH_VAR_NAME_.326
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.327
_OBJC_SELECTOR_REFERENCES_.327:
	.quad	l_OBJC_METH_VAR_NAME_.326

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.328:                             ; @.str.328
	.asciz	"class_getName"

l_.str.329:                             ; @.str.329
	.asciz	"class_getInstanceMethod"

l_.str.330:                             ; @.str.330
	.asciz	"method_getImplementation"

l_.str.331:                             ; @.str.331
	.asciz	"UIWindow"

l_.str.332:                             ; @.str.332
	.asciz	"class_getInstanceVariable"

l_.str.333:                             ; @.str.333
	.asciz	"_ignoresHitTest"

l_.str.335:                             ; @.str.335
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.336
l__unnamed_cfstring_.336:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.335
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.338:                             ; @.str.338
	.asciz	"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.339
l__unnamed_cfstring_.339:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.338
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.341:                             ; @.str.341
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.342
l__unnamed_cfstring_.342:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.341
	.quad	9                               ; 0x9

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.343
_OBJC_SELECTOR_REFERENCES_.343:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.345:                             ; @.str.345
	.asciz	"probe-exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.346
l__unnamed_cfstring_.346:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.345
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.348:                             ; @.str.348
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.349
l__unnamed_cfstring_.349:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.348
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.351:                             ; @.str.351
	.asciz	"%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.352
l__unnamed_cfstring_.352:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.351
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.353:                             ; @.str.353
	.asciz	"?"

l_.str.355:                             ; @.str.355
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.356
l__unnamed_cfstring_.356:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.355
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.358:                             ; @.str.358
	.asciz	"WKWebView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.359
l__unnamed_cfstring_.359:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.358
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.361:                             ; @.str.361
	.asciz	"WKWebViewConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.362
l__unnamed_cfstring_.362:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.361
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.363:                             ; @.str.363
	.asciz	"dlopen"

l_.str.364:                             ; @.str.364
	.asciz	"/System/Library/Frameworks/WebKit.framework/WebKit"

l_.str.366:                             ; @.str.366
	.asciz	"[scriptcanvas] WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.367
l__unnamed_cfstring_.367:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.366
	.quad	105                             ; 0x69

	.section	__TEXT,__cstring,cstring_literals
l_.str.368:                             ; @.str.368
	.asciz	"yes"

l_.str.369:                             ; @.str.369
	.asciz	"no"

l_.str.371:                             ; @.str.371
	.asciz	"WKWebView is not available in SpringBoard (WebKit could not be loaded)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.372
l__unnamed_cfstring_.372:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.371
	.quad	70                              ; 0x46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.373:              ; @OBJC_METH_VAR_NAME_.373
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.374
_OBJC_SELECTOR_REFERENCES_.374:
	.quad	l_OBJC_METH_VAR_NAME_.373

	.section	__TEXT,__cstring,cstring_literals
l_.str.376:                             ; @.str.376
	.asciz	"WKWebViewConfiguration could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.377
l__unnamed_cfstring_.377:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.376
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.378:              ; @OBJC_METH_VAR_NAME_.378
	.asciz	"initWithFrame:configuration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.379
_OBJC_SELECTOR_REFERENCES_.379:
	.quad	l_OBJC_METH_VAR_NAME_.378

	.section	__TEXT,__cstring,cstring_literals
l_.str.381:                             ; @.str.381
	.asciz	"WKWebView -initWithFrame:configuration: returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.382
l__unnamed_cfstring_.382:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.381
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.383:              ; @OBJC_METH_VAR_NAME_.383
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.384
_OBJC_SELECTOR_REFERENCES_.384:
	.quad	l_OBJC_METH_VAR_NAME_.383

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.385:              ; @OBJC_METH_VAR_NAME_.385
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.386
_OBJC_SELECTOR_REFERENCES_.386:
	.quad	l_OBJC_METH_VAR_NAME_.385

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.387:              ; @OBJC_METH_VAR_NAME_.387
	.asciz	"setScrollEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.388
_OBJC_SELECTOR_REFERENCES_.388:
	.quad	l_OBJC_METH_VAR_NAME_.387

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.389:              ; @OBJC_METH_VAR_NAME_.389
	.asciz	"panGestureRecognizer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.390
_OBJC_SELECTOR_REFERENCES_.390:
	.quad	l_OBJC_METH_VAR_NAME_.389

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.391:              ; @OBJC_METH_VAR_NAME_.391
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.392
_OBJC_SELECTOR_REFERENCES_.392:
	.quad	l_OBJC_METH_VAR_NAME_.391

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.393:              ; @OBJC_METH_VAR_NAME_.393
	.asciz	"setBounces:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.394
_OBJC_SELECTOR_REFERENCES_.394:
	.quad	l_OBJC_METH_VAR_NAME_.393

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.395:              ; @OBJC_METH_VAR_NAME_.395
	.asciz	"setContentInsetAdjustmentBehavior:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.396
_OBJC_SELECTOR_REFERENCES_.396:
	.quad	l_OBJC_METH_VAR_NAME_.395

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.397:              ; @OBJC_METH_VAR_NAME_.397
	.asciz	"setContentInset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.398
_OBJC_SELECTOR_REFERENCES_.398:
	.quad	l_OBJC_METH_VAR_NAME_.397

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.399:              ; @OBJC_METH_VAR_NAME_.399
	.asciz	"setScrollIndicatorInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.400
_OBJC_SELECTOR_REFERENCES_.400:
	.quad	l_OBJC_METH_VAR_NAME_.399

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.401:              ; @OBJC_METH_VAR_NAME_.401
	.asciz	"setInsetsLayoutMarginsFromSafeArea:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.402
_OBJC_SELECTOR_REFERENCES_.402:
	.quad	l_OBJC_METH_VAR_NAME_.401

	.section	__TEXT,__cstring,cstring_literals
l_.str.404:                             ; @.str.404
	.asciz	"[scriptcanvas] scrollView setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.405
l__unnamed_cfstring_.405:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.404
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gWebViewRemote,8,3 ; @gWebViewRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.407:                             ; @.str.407
	.asciz	"[scriptcanvas] WKWebView created id=0x%llx bounds=%.0fx%.0f html=%s chars; frame rate deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.408
l__unnamed_cfstring_.408:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.407
	.quad	148                             ; 0x94

	.section	__TEXT,__cstring,cstring_literals
l_.str.409:                             ; @.str.409
	.asciz	"custom"

l_.str.410:                             ; @.str.410
	.asciz	"default"

l_.str.412:                             ; @.str.412
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.413
l__unnamed_cfstring_.413:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.412
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.414:              ; @OBJC_METH_VAR_NAME_.414
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.415
_OBJC_SELECTOR_REFERENCES_.415:
	.quad	l_OBJC_METH_VAR_NAME_.414

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.416"
_OBJC_CLASSLIST_REFERENCES_$_.416:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.417:              ; @OBJC_METH_VAR_NAME_.417
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.418
_OBJC_SELECTOR_REFERENCES_.418:
	.quad	l_OBJC_METH_VAR_NAME_.417

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.419:              ; @OBJC_METH_VAR_NAME_.419
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.420
_OBJC_SELECTOR_REFERENCES_.420:
	.quad	l_OBJC_METH_VAR_NAME_.419

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.421:              ; @OBJC_METH_VAR_NAME_.421
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.422
_OBJC_SELECTOR_REFERENCES_.422:
	.quad	l_OBJC_METH_VAR_NAME_.421

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.423:              ; @OBJC_METH_VAR_NAME_.423
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.424
_OBJC_SELECTOR_REFERENCES_.424:
	.quad	l_OBJC_METH_VAR_NAME_.423

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.425:              ; @OBJC_METH_VAR_NAME_.425
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.426
_OBJC_SELECTOR_REFERENCES_.426:
	.quad	l_OBJC_METH_VAR_NAME_.425

	.section	__TEXT,__cstring,cstring_literals
l_.str.428:                             ; @.str.428
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.429
l__unnamed_cfstring_.429:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.428
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.430:              ; @OBJC_METH_VAR_NAME_.430
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.431
_OBJC_SELECTOR_REFERENCES_.431:
	.quad	l_OBJC_METH_VAR_NAME_.430

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.433:                             ; @.str.433
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.434
l__unnamed_cfstring_.434:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.433
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.436:                             ; @.str.436
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.437
l__unnamed_cfstring_.437:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.436
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.439:                             ; @.str.439
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.440
l__unnamed_cfstring_.440:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.439
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.442:                             ; @.str.442
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.443
l__unnamed_cfstring_.443:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.442
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.445:                             ; @.str.445
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.446
l__unnamed_cfstring_.446:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.445
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.448:                             ; @.str.448
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.449
l__unnamed_cfstring_.449:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.448
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.450:              ; @OBJC_METH_VAR_NAME_.450
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.451
_OBJC_SELECTOR_REFERENCES_.451:
	.quad	l_OBJC_METH_VAR_NAME_.450

	.section	__TEXT,__cstring,cstring_literals
l_.str.453:                             ; @.str.453
	.asciz	"[scriptcanvas] WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.454
l__unnamed_cfstring_.454:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.453
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.455:              ; @OBJC_METH_VAR_NAME_.455
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.456
_OBJC_SELECTOR_REFERENCES_.456:
	.quad	l_OBJC_METH_VAR_NAME_.455

	.section	__TEXT,__cstring,cstring_literals
l_.str.458:                             ; @.str.458
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.459
l__unnamed_cfstring_.459:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.458
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.460:              ; @OBJC_METH_VAR_NAME_.460
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.461
_OBJC_SELECTOR_REFERENCES_.461:
	.quad	l_OBJC_METH_VAR_NAME_.460

	.section	__TEXT,__cstring,cstring_literals
l_.str.463:                             ; @.str.463
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.464
l__unnamed_cfstring_.464:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.463
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.465:              ; @OBJC_METH_VAR_NAME_.465
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.466
_OBJC_SELECTOR_REFERENCES_.466:
	.quad	l_OBJC_METH_VAR_NAME_.465

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.467:              ; @OBJC_METH_VAR_NAME_.467
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.468
_OBJC_SELECTOR_REFERENCES_.468:
	.quad	l_OBJC_METH_VAR_NAME_.467

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.469"
_OBJC_CLASSLIST_REFERENCES_$_.469:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.470:              ; @OBJC_METH_VAR_NAME_.470
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.471
_OBJC_SELECTOR_REFERENCES_.471:
	.quad	l_OBJC_METH_VAR_NAME_.470

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.472:              ; @OBJC_METH_VAR_NAME_.472
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.473
_OBJC_SELECTOR_REFERENCES_.473:
	.quad	l_OBJC_METH_VAR_NAME_.472

	.section	__TEXT,__cstring,cstring_literals
l_.str.475:                             ; @.str.475
	.asciz	"rdy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.476
l__unnamed_cfstring_.476:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.475
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.477:              ; @OBJC_METH_VAR_NAME_.477
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.478
_OBJC_SELECTOR_REFERENCES_.478:
	.quad	l_OBJC_METH_VAR_NAME_.477

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.479:              ; @OBJC_METH_VAR_NAME_.479
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.480
_OBJC_SELECTOR_REFERENCES_.480:
	.quad	l_OBJC_METH_VAR_NAME_.479

	.section	__TEXT,__cstring,cstring_literals
l_.str.482:                             ; @.str.482
	.asciz	"dfps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.483
l__unnamed_cfstring_.483:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.482
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.485:                             ; @.str.485
	.asciz	"tfps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.486
l__unnamed_cfstring_.486:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.485
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.488:                             ; @.str.488
	.asciz	"draw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.489
l__unnamed_cfstring_.489:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.488
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.490:              ; @OBJC_METH_VAR_NAME_.490
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.491
_OBJC_SELECTOR_REFERENCES_.491:
	.quad	l_OBJC_METH_VAR_NAME_.490

	.section	__TEXT,__cstring,cstring_literals
l_.str.493:                             ; @.str.493
	.asciz	"rot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.494
l__unnamed_cfstring_.494:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.493
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.496:                             ; @.str.496
	.asciz	"vw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.497
l__unnamed_cfstring_.497:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.496
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.499:                             ; @.str.499
	.asciz	"vh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.500
l__unnamed_cfstring_.500:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.499
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.502:                             ; @.str.502
	.asciz	"vvo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.503
l__unnamed_cfstring_.503:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.502
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.505:                             ; @.str.505
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.506
l__unnamed_cfstring_.506:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.505
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.508:                             ; @.str.508
	.asciz	"vvh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.509
l__unnamed_cfstring_.509:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.508
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.511:                             ; @.str.511
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.512
l__unnamed_cfstring_.512:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.511
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.514:                             ; @.str.514
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.515
l__unnamed_cfstring_.515:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.514
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.517:                             ; @.str.517
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.518
l__unnamed_cfstring_.518:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.517
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.520:                             ; @.str.520
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.521
l__unnamed_cfstring_.521:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.520
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.523:                             ; @.str.523
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.523
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.526:                             ; @.str.526
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.527
l__unnamed_cfstring_.527:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.526
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.532:                             ; @.str.532
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.533
l__unnamed_cfstring_.533:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.532
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.536
l__unnamed_cfstring_.536:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.535
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.538:                             ; @.str.538
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.541:                             ; @.str.541
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.542
l__unnamed_cfstring_.542:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.541
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.543:              ; @OBJC_METH_VAR_NAME_.543
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.544
_OBJC_SELECTOR_REFERENCES_.544:
	.quad	l_OBJC_METH_VAR_NAME_.543

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.545:              ; @OBJC_METH_VAR_NAME_.545
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.546
_OBJC_SELECTOR_REFERENCES_.546:
	.quad	l_OBJC_METH_VAR_NAME_.545

	.section	__TEXT,__cstring,cstring_literals
l_.str.548:                             ; @.str.548
	.asciz	"webviewId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.549
l__unnamed_cfstring_.549:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.548
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.551:                             ; @.str.551
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.552
l__unnamed_cfstring_.552:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.551
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.554:                             ; @.str.554
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.555
l__unnamed_cfstring_.555:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.554
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.434
	.quad	l__unnamed_cfstring_.437
	.quad	l__unnamed_cfstring_.440
	.quad	l__unnamed_cfstring_.443
	.quad	l__unnamed_cfstring_.446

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
