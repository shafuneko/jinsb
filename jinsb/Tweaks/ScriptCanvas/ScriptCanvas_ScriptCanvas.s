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
	tbz	x16, #62, Ltmp715
	brk	#0xc471
Ltmp715:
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
	tbz	x16, #62, Ltmp716
	brk	#0xc471
Ltmp716:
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
	mov	x19, x0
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
	str	xzr, [x19]
	ldr	w8, [x21]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_4
; %bb.2:
	mov	w0, #0                          ; =0x0
Lloh10:
	adrp	x8, l__unnamed_cfstring_.8@PAGE
Lloh11:
	add	x8, x8, l__unnamed_cfstring_.8@PAGEOFF
	str	x8, [x19]
	b	LBB6_218
LBB6_3:
	ldr	w8, [x21]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB6_217
LBB6_4:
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
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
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
	adrp	x0, l__unnamed_cfstring_.186@PAGE
Lloh19:
	add	x0, x0, l__unnamed_cfstring_.186@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp4:
; %bb.7:
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.197@PAGE
	cbz	x0, LBB6_23
; %bb.8:
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.188@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.188@PAGEOFF]
Ltmp5:
	bl	_objc_msgSend
Ltmp6:
; %bb.9:
	mov	x20, x0
	bl	_objc_retain
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	cbz	x2, LBB6_13
; %bb.10:
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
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
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	b	LBB6_92
LBB6_13:
Lloh26:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGE
Lloh27:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGEOFF]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp9:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp10:
; %bb.14:
	mov	x23, x0
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp11:
	bl	_objc_msgSend
Ltmp12:
; %bb.15:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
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
	b	LBB6_212
LBB6_20:
Ltmp15:
	mov	x20, x1
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	cmp	w20, #1
	b.ne	LBB6_213
; %bb.21:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp16:
	str	x20, [sp]
Lloh32:
	adrp	x0, l__unnamed_cfstring_.200@PAGE
Lloh33:
	add	x0, x0, l__unnamed_cfstring_.200@PAGEOFF
	bl	_rl_log
Ltmp17:
; %bb.22:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB6_23:
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.201@PAGE
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cbz	x8, LBB6_27
; %bb.24:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.201@PAGEOFF]
Ltmp19:
	bl	_objc_alloc
Ltmp20:
; %bb.25:
Lloh34:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh35:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp21:
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp22:
; %bb.26:
	mov	x22, x0
	cbnz	x0, LBB6_32
LBB6_27:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.201@PAGEOFF]
Ltmp23:
	bl	_objc_alloc
Ltmp24:
; %bb.28:
	mov	x20, x0
Lloh36:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGE
Lloh37:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGEOFF]
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh39:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp25:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp26:
; %bb.29:
	mov	x23, x0
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh41:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp27:
	bl	_objc_msgSend
Ltmp28:
; %bb.30:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp29:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp30:
; %bb.31:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x22, LBB6_144
LBB6_32:
Lloh42:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGE
Lloh43:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGEOFF]
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.204@PAGE
Lloh45:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.204@PAGEOFF]
Ltmp32:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.33:
	mov	x20, x0
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh47:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
Ltmp34:
	mov	x0, x22
	mov	x1, x25
	mov	x2, x20
	bl	_objc_msgSend
Ltmp35:
; %bb.34:
	mov	x0, x20
	bl	_objc_release
Lloh48:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh49:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp36:
	mov	x0, x22
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp37:
; %bb.35:
Lloh50:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh51:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh52:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.210@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.210@PAGEOFF]
Ltmp38:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp39:
; %bb.36:
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.212@PAGE
Lloh56:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.212@PAGEOFF]
Ltmp40:
	mov	x0, x22
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp41:
; %bb.37:
Lloh57:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh58:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp42:
	mov	x0, x22
	str	x1, [sp, #88]                   ; 8-byte Folded Spill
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
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh60:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Ltmp46:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp47:
; %bb.42:
	cbz	x0, LBB6_55
; %bb.43:
Ltmp48:
	str	x0, [sp]
Lloh61:
	adrp	x0, l_.str.253@PAGE
Lloh62:
	add	x0, x0, l_.str.253@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp49:
; %bb.44:
Ltmp50:
Lloh63:
	adrp	x0, l_.str.254@PAGE
Lloh64:
	add	x0, x0, l_.str.254@PAGEOFF
	bl	_rl_fn
Ltmp51:
; %bb.45:
	mov	x28, x21
	mov	w21, #0                         ; =0x0
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cbz	x8, LBB6_56
; %bb.46:
	mov	x20, x0
	cbz	x0, LBB6_56
; %bb.47:
Ltmp52:
Lloh65:
	adrp	x0, l_.str.255@PAGE
Lloh66:
	add	x0, x0, l_.str.255@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp53:
; %bb.48:
Ltmp54:
Lloh67:
	adrp	x0, l_.str.256@PAGE
Lloh68:
	add	x0, x0, l_.str.256@PAGEOFF
	bl	_rl_sel
Ltmp55:
; %bb.49:
Ltmp56:
	mov	x21, x0
Lloh69:
	adrp	x0, l_.str.257@PAGE
Lloh70:
	add	x0, x0, l_.str.257@PAGEOFF
	bl	_rl_cstr
Ltmp57:
; %bb.50:
Ltmp58:
	stp	x20, x0, [sp, #16]
	ldp	x9, x8, [sp, #72]               ; 16-byte Folded Reload
	stp	x8, x9, [sp]
Lloh71:
	adrp	x0, l_.str.258@PAGE
Lloh72:
	add	x0, x0, l_.str.258@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp59:
; %bb.51:
Ltmp60:
Lloh73:
	adrp	x0, l_.str.259@PAGE
Lloh74:
	add	x0, x0, l_.str.259@PAGEOFF
	bl	_rl_cstr
Ltmp61:
; %bb.52:
Ltmp62:
	stp	x20, x0, [sp, #16]
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	stp	x8, x21, [sp]
Lloh75:
	adrp	x0, l_.str.258@PAGE
Lloh76:
	add	x0, x0, l_.str.258@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp63:
; %bb.53:
Ltmp64:
	ldp	x9, x8, [sp, #72]               ; 16-byte Folded Reload
	stp	x9, x0, [sp, #8]
	str	x8, [sp]
Lloh77:
	adrp	x0, l__unnamed_cfstring_.262@PAGE
Lloh78:
	add	x0, x0, l__unnamed_cfstring_.262@PAGEOFF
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
Lloh79:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.213@PAGE
Lloh80:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.213@PAGEOFF]
Ltmp66:
	bl	_objc_alloc
Ltmp67:
; %bb.58:
	mov	x20, x0
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh82:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp68:
	mov	x0, x22
	mov	x1, x28
	bl	_objc_msgSend
Ltmp69:
; %bb.59:
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp70:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp71:
; %bb.60:
	mov	x23, x0
	cbz	x0, LBB6_100
; %bb.61:
Lloh85:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGE
Lloh86:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGEOFF]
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
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh88:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
Ltmp80:
	mov	x0, x23
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp81:
; %bb.66:
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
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
Lloh91:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh92:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh93:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh94:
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
	adrp	x20, _gWinRemoteClass@PAGE
	ldr	x0, [x20, _gWinRemoteClass@PAGEOFF]
	str	xzr, [x20, _gWinRemoteClass@PAGEOFF]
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
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh96:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Ltmp91:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp92:
; %bb.72:
	cbz	x0, LBB6_89
; %bb.73:
Ltmp93:
	str	x0, [sp]
Lloh97:
	adrp	x0, l_.str.253@PAGE
Lloh98:
	add	x0, x0, l_.str.253@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp94:
; %bb.74:
	mov	x25, x0
	cbz	x0, LBB6_89
; %bb.75:
Ltmp95:
	str	x25, [sp]
Lloh99:
	adrp	x0, l_.str.265@PAGE
Lloh100:
	add	x0, x0, l_.str.265@PAGEOFF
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
	ldr	x8, [x20, _gWinRemoteClass@PAGEOFF]
	str	x0, [x20, _gWinRemoteClass@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp99:
Lloh101:
	adrp	x0, l_.str.255@PAGE
Lloh102:
	add	x0, x0, l_.str.255@PAGEOFF
	bl	_rl_sel
Ltmp100:
; %bb.78:
Ltmp101:
	mov	x20, x0
	stp	x25, x0, [sp]
Lloh103:
	adrp	x0, l_.str.266@PAGE
Lloh104:
	add	x0, x0, l_.str.266@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp102:
; %bb.79:
	cbz	x0, LBB6_81
; %bb.80:
Ltmp103:
	str	x0, [sp]
Lloh105:
	adrp	x0, l_.str.267@PAGE
Lloh106:
	add	x0, x0, l_.str.267@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp104:
LBB6_81:
Ltmp105:
Lloh107:
	adrp	x0, l_.str.268@PAGE
Lloh108:
	add	x0, x0, l_.str.268@PAGEOFF
	bl	_rl_class
Ltmp106:
; %bb.82:
	cbz	x0, LBB6_86
; %bb.83:
Ltmp107:
	stp	x0, x20, [sp]
Lloh109:
	adrp	x0, l_.str.266@PAGE
Lloh110:
	add	x0, x0, l_.str.266@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp108:
; %bb.84:
	cbz	x0, LBB6_86
; %bb.85:
Ltmp109:
	str	x0, [sp]
Lloh111:
	adrp	x0, l_.str.267@PAGE
Lloh112:
	add	x0, x0, l_.str.267@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp110:
LBB6_86:
Ltmp111:
Lloh113:
	adrp	x0, l_.str.270@PAGE
Lloh114:
	add	x0, x0, l_.str.270@PAGEOFF
	bl	_rl_cstr
Ltmp112:
; %bb.87:
Ltmp113:
	stp	x25, x0, [sp]
Lloh115:
	adrp	x0, l_.str.269@PAGE
Lloh116:
	add	x0, x0, l_.str.269@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp114:
; %bb.88:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB6_89:
Lloh117:
	adrp	x27, l__unnamed_cfstring_.273@PAGE
Lloh118:
	add	x27, x27, l__unnamed_cfstring_.273@PAGEOFF
	str	x27, [sp, #104]
Ltmp115:
	add	x1, sp, #104
	mov	x0, x22
	bl	_sc_probe_remote_hit_test
Ltmp116:
; %bb.90:
	mov	x25, x0
	ldr	x20, [sp, #104]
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
Lloh119:
	adrp	x8, _gWinRemoteClass@PAGE
Lloh120:
	ldr	x8, [x8, _gWinRemoteClass@PAGEOFF]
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
Lloh121:
	adrp	x0, l__unnamed_cfstring_.276@PAGE
Lloh122:
	add	x0, x0, l__unnamed_cfstring_.276@PAGEOFF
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
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh123:
	adrp	x8, _gWin@PAGE
Lloh124:
	ldr	x0, [x8, _gWin@PAGEOFF]
	ldr	x20, [sp, #88]                  ; 8-byte Folded Reload
LBB6_92:
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	adrp	x22, _gShown@PAGE
	mov	w0, #1                          ; =0x1
	strb	w0, [x22, _gShown@PAGEOFF]
	adrp	x27, _gWebView@PAGE
	ldr	x8, [x27, _gWebView@PAGEOFF]
	cbnz	x8, LBB6_218
; %bb.93:
	str	x20, [sp, #88]                  ; 8-byte Folded Spill
	ldr	w8, [x21]
Lloh125:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh126:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh127:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB6_102
; %bb.94:
Lloh128:
	adrp	x25, l__unnamed_cfstring_.293@PAGE
Lloh129:
	add	x25, x25, l__unnamed_cfstring_.293@PAGEOFF
LBB6_95:
	mov	x0, x25
	bl	_objc_retain
LBB6_96:
	cbz	x19, LBB6_98
; %bb.97:
Lloh130:
	adrp	x8, l__unnamed_cfstring_.16@PAGE
Lloh131:
	add	x8, x8, l__unnamed_cfstring_.16@PAGEOFF
	cmp	x25, #0
	csel	x0, x8, x25, eq
	bl	_objc_retainAutorelease
	str	x0, [x19]
LBB6_98:
	strb	wzr, [x22, _gShown@PAGEOFF]
Lloh132:
	adrp	x8, _gWin@PAGE
Lloh133:
	ldr	x0, [x8, _gWin@PAGEOFF]
Ltmp246:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp247:
LBB6_99:
	mov	x0, x25
	bl	_objc_release
	b	LBB6_217
LBB6_100:
Ltmp119:
Lloh134:
	adrp	x0, l__unnamed_cfstring_.216@PAGE
Lloh135:
	add	x0, x0, l__unnamed_cfstring_.216@PAGEOFF
	bl	_sc_error
Ltmp120:
; %bb.101:
	mov	x0, x22
	bl	_objc_release
	b	LBB6_145
LBB6_102:
Ltmp130:
Lloh136:
	adrp	x0, l__unnamed_cfstring_.296@PAGE
Lloh137:
	add	x0, x0, l__unnamed_cfstring_.296@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp131:
; %bb.103:
Ltmp133:
	mov	x23, x0
Lloh138:
	adrp	x0, l__unnamed_cfstring_.299@PAGE
Lloh139:
	add	x0, x0, l__unnamed_cfstring_.299@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp134:
; %bb.104:
	cbz	x23, LBB6_106
; %bb.105:
	mov	x20, x0
	cbnz	x0, LBB6_111
LBB6_106:
Ltmp136:
Lloh140:
	adrp	x0, l_.str.301@PAGE
Lloh141:
	add	x0, x0, l_.str.301@PAGEOFF
	bl	_rl_cstr
Ltmp137:
; %bb.107:
Ltmp138:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh142:
	adrp	x0, l_.str.300@PAGE
Lloh143:
	add	x0, x0, l_.str.300@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp139:
; %bb.108:
Ltmp140:
	mov	x21, x0
Lloh144:
	adrp	x0, l__unnamed_cfstring_.296@PAGE
Lloh145:
	add	x0, x0, l__unnamed_cfstring_.296@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp141:
; %bb.109:
Ltmp142:
	mov	x23, x0
Lloh146:
	adrp	x0, l__unnamed_cfstring_.299@PAGE
Lloh147:
	add	x0, x0, l__unnamed_cfstring_.299@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp143:
; %bb.110:
	mov	x20, x0
Lloh148:
	adrp	x8, l_.str.305@PAGE
Lloh149:
	add	x8, x8, l_.str.305@PAGEOFF
Lloh150:
	adrp	x9, l_.str.306@PAGE
Lloh151:
	add	x9, x9, l_.str.306@PAGEOFF
	cmp	x23, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp144:
	stp	x10, x8, [sp, #8]
	str	x21, [sp]
Lloh152:
	adrp	x0, l__unnamed_cfstring_.304@PAGE
Lloh153:
	add	x0, x0, l__unnamed_cfstring_.304@PAGEOFF
	bl	_rl_log
Ltmp145:
LBB6_111:
Lloh154:
	adrp	x25, l__unnamed_cfstring_.309@PAGE
Lloh155:
	add	x25, x25, l__unnamed_cfstring_.309@PAGEOFF
	cbz	x23, LBB6_95
; %bb.112:
	cbz	x20, LBB6_95
; %bb.113:
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.188@PAGE
Lloh157:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.188@PAGEOFF]
Ltmp147:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
Ltmp148:
; %bb.114:
	mov	x20, x0
	bl	_objc_retain
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.311@PAGE
Lloh159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.311@PAGEOFF]
Ltmp150:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp151:
; %bb.115:
	mov	x26, x0
	cbz	x0, LBB6_147
; %bb.116:
Ltmp153:
	str	x20, [sp, #96]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp154:
; %bb.117:
	mov	x23, x0
	bl	_objc_retain
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.316@PAGE
Lloh161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.316@PAGEOFF]
	adrp	x20, _gBounds.0@PAGE
	ldr	d0, [x20, _gBounds.0@PAGEOFF]
	adrp	x21, _gBounds.1@PAGE
	ldr	d1, [x21, _gBounds.1@PAGEOFF]
Lloh162:
	adrp	x8, _gBounds.2@PAGE
Lloh163:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh164:
	adrp	x8, _gBounds.3@PAGE
Lloh165:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp156:
	stp	x23, x26, [sp, #72]             ; 16-byte Folded Spill
	mov	x0, x23
	mov	x2, x26
	bl	_objc_msgSend
Ltmp157:
; %bb.118:
	mov	x24, x0
	cmp	x0, #0
	cset	w23, ne
	cbz	x0, LBB6_148
; %bb.119:
	str	w23, [sp, #68]                  ; 4-byte Folded Spill
	ldr	d0, [x20, _gBounds.0@PAGEOFF]
	ldr	d1, [x21, _gBounds.1@PAGEOFF]
Lloh166:
	adrp	x8, _gBounds.2@PAGE
Lloh167:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh168:
	adrp	x8, _gBounds.3@PAGE
Lloh169:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.321@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.321@PAGEOFF]
Ltmp158:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp159:
; %bb.120:
Lloh172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
Ltmp160:
	mov	x0, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp161:
; %bb.121:
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh175:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp162:
	mov	x0, x24
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp163:
; %bb.122:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGEOFF]
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.204@PAGE
Lloh177:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.204@PAGEOFF]
Ltmp164:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp165:
; %bb.123:
	mov	x25, x0
Lloh178:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh179:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
Ltmp166:
	mov	x0, x24
	mov	x1, x28
	mov	x2, x25
	bl	_objc_msgSend
Ltmp167:
; %bb.124:
	mov	x0, x25
	bl	_objc_release
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.212@PAGE
Lloh181:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.212@PAGEOFF]
Ltmp168:
	mov	x0, x24
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp169:
; %bb.125:
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.323@PAGE
Lloh183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.323@PAGEOFF]
Ltmp170:
	mov	x0, x24
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp171:
; %bb.126:
	mov	x26, x0
	cbz	x0, LBB6_139
; %bb.127:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGEOFF]
Ltmp172:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp173:
; %bb.128:
Ltmp174:
	mov	x20, x0
	mov	x0, x26
	mov	x1, x28
	mov	x2, x20
	bl	_objc_msgSend
Ltmp175:
; %bb.129:
	mov	x0, x20
	bl	_objc_release
Ltmp176:
	mov	x0, x26
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp177:
; %bb.130:
Lloh184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.325@PAGE
Lloh185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.325@PAGEOFF]
Ltmp178:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp179:
; %bb.131:
Ltmp180:
	mov	x0, x26
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp181:
; %bb.132:
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.327@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.327@PAGEOFF]
Ltmp182:
	mov	x0, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp183:
; %bb.133:
	mov	x20, x0
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh189:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
Ltmp184:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp185:
; %bb.134:
	mov	x0, x20
	bl	_objc_release
Lloh190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh191:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
Ltmp186:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp187:
; %bb.135:
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.333@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.333@PAGEOFF]
Ltmp188:
	mov	x0, x26
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp189:
; %bb.136:
Lloh194:
	adrp	x8, _UIEdgeInsetsZero@GOTPAGE
Lloh195:
	ldr	x8, [x8, _UIEdgeInsetsZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
Lloh196:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.335@PAGE
Lloh197:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.335@PAGEOFF]
Ltmp190:
	mov	x0, x26
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp191:
; %bb.137:
Lloh198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
Ltmp192:
	mov	x0, x26
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp193:
; %bb.138:
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.339@PAGE
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.339@PAGEOFF]
Ltmp194:
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp195:
LBB6_139:
	mov	x0, x26
	bl	_objc_release
LBB6_140:
Lloh202:
	adrp	x8, _gRoot@PAGE
Lloh203:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
Ltmp200:
	mov	x2, x24
	bl	_objc_msgSend
Ltmp201:
; %bb.141:
	mov	x0, x24
	bl	_objc_retain
	ldr	x0, [x27, _gWebView@PAGEOFF]
	str	x24, [x27, _gWebView@PAGEOFF]
	bl	_objc_release
Ltmp203:
	mov	x0, x24
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp204:
; %bb.142:
	mov	x23, x0
	cbz	x0, LBB6_149
; %bb.143:
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Ltmp205:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp206:
	b	LBB6_150
LBB6_144:
Ltmp122:
Lloh208:
	adrp	x0, l__unnamed_cfstring_.11@PAGE
Lloh209:
	add	x0, x0, l__unnamed_cfstring_.11@PAGEOFF
	bl	_sc_error
Ltmp123:
LBB6_145:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
	cbz	x19, LBB6_217
LBB6_146:
Lloh210:
	adrp	x8, _gLastError@PAGE
Lloh211:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh212:
	adrp	x9, l__unnamed_cfstring_.11@PAGE
Lloh213:
	add	x9, x9, l__unnamed_cfstring_.11@PAGEOFF
	cmp	x8, #0
	csel	x20, x9, x8, eq
	mov	x0, x20
	bl	_objc_retainAutorelease
	mov	w0, #0                          ; =0x0
	str	x20, [x19]
	b	LBB6_218
LBB6_147:
	mov	w23, #0                         ; =0x0
Lloh214:
	adrp	x25, l__unnamed_cfstring_.314@PAGE
Lloh215:
	add	x25, x25, l__unnamed_cfstring_.314@PAGEOFF
	b	LBB6_176
LBB6_148:
Lloh216:
	adrp	x25, l__unnamed_cfstring_.319@PAGE
Lloh217:
	add	x25, x25, l__unnamed_cfstring_.319@PAGEOFF
	b	LBB6_175
LBB6_149:
	mov	x0, #0                          ; =0x0
LBB6_150:
	adrp	x21, _gWebViewRemote@PAGE
	str	x0, [x21, _gWebViewRemote@PAGEOFF]
Ltmp207:
	bl	_CACurrentMediaTime
Ltmp208:
; %bb.151:
Lloh218:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh219:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh220:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh221:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
	adrp	x20, _gCustomHTML@PAGE
	ldr	x0, [x20, _gCustomHTML@PAGEOFF]
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh223:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp210:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp211:
; %bb.152:
	cbz	x0, LBB6_154
; %bb.153:
	ldr	x28, [x20, _gCustomHTML@PAGEOFF]
	mov	x0, x28
	bl	_objc_retain
	b	LBB6_156
LBB6_154:
Ltmp212:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp213:
; %bb.155:
	mov	x28, x0
LBB6_156:
Lloh224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh225:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
Ltmp214:
	mov	x0, x24
	mov	x2, x28
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp215:
; %bb.157:
Lloh226:
	adrp	x8, _gWin@PAGE
Lloh227:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB6_172
; %bb.158:
Lloh228:
	adrp	x8, _gRoot@PAGE
Lloh229:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB6_172
; %bb.159:
Ltmp216:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp217:
LBB6_160:
Lloh230:
	adrp	x8, _gRoot@PAGE
Lloh231:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp219:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp220:
LBB6_161:
	ldr	x0, [x27, _gWebView@PAGEOFF]
	cbz	x0, LBB6_171
; %bb.162:
Ltmp222:
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp223:
LBB6_163:
	ldr	x0, [x27, _gWebView@PAGEOFF]
Ltmp225:
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp226:
; %bb.164:
	mov	x20, x0
	cbz	x0, LBB6_170
; %bb.165:
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.325@PAGE
Lloh233:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.325@PAGEOFF]
Ltmp227:
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp228:
; %bb.166:
Ltmp229:
	mov	x0, x20
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp230:
; %bb.167:
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.327@PAGE
Lloh235:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.327@PAGEOFF]
Ltmp231:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp232:
; %bb.168:
	mov	x25, x0
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh237:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
Ltmp233:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp234:
; %bb.169:
	mov	x0, x25
	bl	_objc_release
LBB6_170:
	mov	x0, x20
	bl	_objc_release
	adrp	x20, _gCustomHTML@PAGE
LBB6_171:
Lloh238:
	adrp	x8, _gRoot@PAGE
Lloh239:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp236:
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp237:
LBB6_172:
	mov	x9, x20
	ldr	x20, [x21, _gWebViewRemote@PAGEOFF]
Lloh240:
	adrp	x8, _gBounds.2@PAGE
Lloh241:
	ldr	d8, [x8, _gBounds.2@PAGEOFF]
Lloh242:
	adrp	x8, _gBounds.3@PAGE
Lloh243:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x9, _gCustomHTML@PAGEOFF]
Ltmp238:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp239:
; %bb.173:
Lloh244:
	adrp	x8, l_.str.346@PAGE
Lloh245:
	add	x8, x8, l_.str.346@PAGEOFF
Lloh246:
	adrp	x9, l_.str.347@PAGE
Lloh247:
	add	x9, x9, l_.str.347@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp240:
	str	x8, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x20, [sp]
Lloh248:
	adrp	x0, l__unnamed_cfstring_.345@PAGE
Lloh249:
	add	x0, x0, l__unnamed_cfstring_.345@PAGEOFF
	bl	_rl_log
Ltmp241:
; %bb.174:
	mov	x0, x28
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x25, #0                         ; =0x0
	ldr	w23, [sp, #68]                  ; 4-byte Folded Reload
LBB6_175:
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x20, [sp, #96]                  ; 8-byte Folded Reload
	ldr	x26, [sp, #80]                  ; 8-byte Folded Reload
LBB6_176:
	mov	x0, x26
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	tbz	w23, #0, LBB6_96
; %bb.177:
	mov	w0, #1                          ; =0x1
	b	LBB6_218
LBB6_178:
Ltmp18:
	mov	x20, x1
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
	b	LBB6_213
LBB6_179:
Ltmp224:
	stp	x19, x0, [sp, #40]              ; 16-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_204
; %bb.180:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x19, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB6_163
LBB6_181:
Ltmp221:
	stp	x19, x0, [sp, #40]              ; 16-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_204
; %bb.182:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x19, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB6_161
LBB6_183:
Ltmp218:
	stp	x19, x0, [sp, #40]              ; 16-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_204
; %bb.184:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x19, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB6_160
LBB6_185:
Ltmp235:
	stp	x19, x0, [sp, #40]              ; 16-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_204
; %bb.186:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	adrp	x20, _gCustomHTML@PAGE
	ldr	x19, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB6_171
LBB6_187:
Ltmp155:
	b	LBB6_203
LBB6_188:
Ltmp152:
	b	LBB6_203
LBB6_189:
Ltmp149:
	b	LBB6_203
LBB6_190:
Ltmp209:
	b	LBB6_203
LBB6_191:
Ltmp242:
	b	LBB6_203
LBB6_192:
Ltmp135:
	b	LBB6_203
LBB6_193:
Ltmp132:
	b	LBB6_203
LBB6_194:
Ltmp196:
	stp	x19, x0, [sp, #40]              ; 16-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_204
; %bb.195:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp197:
	str	x20, [sp]
Lloh250:
	adrp	x0, l__unnamed_cfstring_.342@PAGE
Lloh251:
	add	x0, x0, l__unnamed_cfstring_.342@PAGEOFF
	bl	_rl_log
Ltmp198:
; %bb.196:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	ldr	x19, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB6_140
LBB6_197:
Ltmp199:
	mov	x19, x1
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
	b	LBB6_205
LBB6_198:
Ltmp202:
	b	LBB6_203
LBB6_199:
Ltmp248:
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB6_221
; %bb.200:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_99
LBB6_201:
Ltmp86:
	b	LBB6_212
LBB6_202:
Ltmp146:
LBB6_203:
	stp	x19, x0, [sp, #40]              ; 16-byte Folded Spill
LBB6_204:
	mov	x19, x1
LBB6_205:
	cmp	w19, #1
	b.ne	LBB6_221
; %bb.206:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh252:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh253:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh255:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp243:
	str	x20, [sp]
Lloh256:
	adrp	x2, l__unnamed_cfstring_.350@PAGE
Lloh257:
	add	x2, x2, l__unnamed_cfstring_.350@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.207:
	mov	x25, x0
	bl	_objc_autorelease
	ldr	x0, [x27, _gWebView@PAGEOFF]
	str	xzr, [x27, _gWebView@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	ldr	x19, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB6_95
LBB6_208:
Ltmp245:
	b	LBB6_220
LBB6_209:
Ltmp31:
	b	LBB6_212
LBB6_210:
Ltmp124:
	b	LBB6_212
LBB6_211:
Ltmp121:
LBB6_212:
	mov	x20, x1
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
LBB6_213:
	cmp	w20, #1
	b.ne	LBB6_221
; %bb.214:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh258:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh259:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh260:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh261:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp125:
	str	x20, [sp]
Lloh262:
	adrp	x2, l__unnamed_cfstring_.223@PAGE
Lloh263:
	add	x2, x2, l__unnamed_cfstring_.223@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp126:
; %bb.215:
Ltmp127:
	mov	x21, x0
	bl	_sc_error
Ltmp128:
; %bb.216:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	cbnz	x19, LBB6_146
LBB6_217:
	mov	w0, #0                          ; =0x0
LBB6_218:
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
LBB6_219:
Ltmp129:
LBB6_220:
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	bl	_objc_end_catch
LBB6_221:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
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
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpAdrp	Lloh36, Lloh38
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpAdrp	Lloh42, Lloh44
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdrGotLdr	Lloh50, Lloh51, Lloh52
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpAdd	Lloh63, Lloh64
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpAdd	Lloh69, Lloh70
	.loh AdrpAdd	Lloh71, Lloh72
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpAdd	Lloh75, Lloh76
	.loh AdrpAdd	Lloh77, Lloh78
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpAdrp	Lloh93, Lloh94
	.loh AdrpAdrp	Lloh92, Lloh93
	.loh AdrpAdrp	Lloh91, Lloh92
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpAdd	Lloh97, Lloh98
	.loh AdrpAdd	Lloh99, Lloh100
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh105, Lloh106
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdrGotLdr	Lloh125, Lloh126, Lloh127
	.loh AdrpAdd	Lloh128, Lloh129
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpAdd	Lloh136, Lloh137
	.loh AdrpAdd	Lloh138, Lloh139
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpAdd	Lloh142, Lloh143
	.loh AdrpAdd	Lloh144, Lloh145
	.loh AdrpAdd	Lloh146, Lloh147
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpAdd	Lloh150, Lloh151
	.loh AdrpAdd	Lloh148, Lloh149
	.loh AdrpAdd	Lloh154, Lloh155
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpAdrp	Lloh162, Lloh164
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpAdrp	Lloh160, Lloh162
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpAdrp	Lloh168, Lloh170
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpAdrp	Lloh166, Lloh168
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpLdrGot	Lloh194, Lloh195
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpAdrp	Lloh202, Lloh204
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpAdd	Lloh208, Lloh209
	.loh AdrpAdd	Lloh212, Lloh213
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpAdd	Lloh216, Lloh217
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpAdrp	Lloh221, Lloh222
	.loh AdrpAdrp	Lloh219, Lloh220
	.loh AdrpAdrp	Lloh218, Lloh219
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpAdrp	Lloh240, Lloh242
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpAdd	Lloh244, Lloh245
	.loh AdrpAdd	Lloh250, Lloh251
	.loh AdrpAdd	Lloh256, Lloh257
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpAdrp	Lloh252, Lloh254
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpAdd	Lloh262, Lloh263
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdrp	Lloh258, Lloh260
	.loh AdrpLdr	Lloh258, Lloh259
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
Ltmp717:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp717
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
Lloh264:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh265:
	adrp	x8, _gWin@PAGE
Lloh266:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB7_2
; %bb.1:
Lloh267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh268:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp249:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp250:
LBB7_2:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB7_3:
Ltmp251:
	bl	_objc_begin_catch
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp718
	brk	#0xc471
Ltmp718:
	b	_objc_end_catch
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpAdrp	Lloh264, Lloh265
	.loh AdrpLdr	Lloh267, Lloh268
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
Ltmp719:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp719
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
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	bl	_script_canvas_hide
	adrp	x19, _gWebView@PAGE
	ldr	x0, [x19, _gWebView@PAGEOFF]
	cbz	x0, LBB8_2
; %bb.1:
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh270:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Ltmp252:
	bl	_objc_msgSend
Ltmp253:
LBB8_2:
	ldr	x0, [x19, _gWebView@PAGEOFF]
	str	xzr, [x19, _gWebView@PAGEOFF]
	bl	_objc_release
Lloh271:
	adrp	x8, _gWebViewRemote@PAGE
	str	xzr, [x8, _gWebViewRemote@PAGEOFF]
Lloh272:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh273:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh274:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh275:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh276:
	adrp	x8, _gCustomHTML@PAGE
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
	str	xzr, [x8, _gCustomHTML@PAGEOFF]
	bl	_objc_release
Lloh277:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh278:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh279:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh280:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh281:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh282:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh283:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh284:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh285:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	xzr, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gOwner@PAGE
	ldr	x0, [x8, _gOwner@PAGEOFF]
	str	xzr, [x8, _gOwner@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp720
	brk	#0xc471
Ltmp720:
	b	_objc_release
LBB8_3:
Ltmp254:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_2
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpAdrp	Lloh284, Lloh285
	.loh AdrpAdrp	Lloh283, Lloh284
	.loh AdrpAdrp	Lloh282, Lloh283
	.loh AdrpAdrp	Lloh281, Lloh282
	.loh AdrpAdrp	Lloh280, Lloh281
	.loh AdrpAdrp	Lloh279, Lloh280
	.loh AdrpAdrp	Lloh278, Lloh279
	.loh AdrpAdrp	Lloh277, Lloh278
	.loh AdrpAdrp	Lloh275, Lloh276
	.loh AdrpAdrp	Lloh274, Lloh275
	.loh AdrpAdrp	Lloh272, Lloh273
	.loh AdrpAdrp	Lloh271, Lloh272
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
Ltmp721:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp721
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
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
lCPI10_2:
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
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
	cbz	x20, LBB10_3
; %bb.1:
	str	xzr, [x20]
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh286:
	adrp	x9, _gWebView@PAGE
Lloh287:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB10_4
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh288:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh289:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
	b	LBB10_11
LBB10_3:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh290:
	adrp	x9, _gWebView@PAGE
Lloh291:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.eq	LBB10_24
LBB10_4:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB10_9
; %bb.5:
Lloh292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh293:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB10_9
; %bb.6:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #16, lsl #12                ; =65536
	b.ls	LBB10_12
; %bb.7:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
	cbz	x20, LBB10_24
; %bb.8:
	ldr	x22, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh296:
	adrp	x2, l__unnamed_cfstring_.27@PAGE
Lloh297:
	add	x2, x2, l__unnamed_cfstring_.27@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w21, #0                         ; =0x0
	str	x0, [x20]
	b	LBB10_25
LBB10_9:
	cbz	x20, LBB10_24
; %bb.10:
	mov	w21, #0                         ; =0x0
Lloh298:
	adrp	x8, l__unnamed_cfstring_.24@PAGE
Lloh299:
	add	x8, x8, l__unnamed_cfstring_.24@PAGEOFF
LBB10_11:
	str	x8, [x20]
	b	LBB10_25
LBB10_12:
	adrp	x25, _gPushes@PAGE
	ldr	x8, [x25, _gPushes@PAGEOFF]
	adrp	x26, _gSendEwmaMs@PAGE
	cmp	x8, #6
	b.lo	LBB10_16
; %bb.13:
	ldr	d0, [x26, _gSendEwmaMs@PAGEOFF]
	fmov	d1, #12.00000000
	fcmp	d0, d1
	b.le	LBB10_16
; %bb.14:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
	cbz	x20, LBB10_24
; %bb.15:
	mov	w21, #0                         ; =0x0
Lloh300:
	adrp	x8, l__unnamed_cfstring_.32@PAGE
Lloh301:
	add	x8, x8, l__unnamed_cfstring_.32@PAGEOFF
	b	LBB10_11
LBB10_16:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh303:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp255:
	str	x19, [sp]
Lloh304:
	adrp	x2, l__unnamed_cfstring_.35@PAGE
Lloh305:
	add	x2, x2, l__unnamed_cfstring_.35@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp256:
; %bb.17:
	mov	x23, x0
Lloh306:
	adrp	x8, _gWebView@PAGE
Lloh307:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
Ltmp257:
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp258:
; %bb.18:
	mov	x0, x23
	bl	_objc_release
	bl	_CACurrentMediaTime
	fsub	d0, d0, d8
Lloh310:
	adrp	x8, lCPI10_0@PAGE
Lloh311:
	ldr	d1, [x8, lCPI10_0@PAGEOFF]
	fmul	d0, d0, d1
	ldr	d1, [x26, _gSendEwmaMs@PAGEOFF]
Lloh312:
	adrp	x8, lCPI10_1@PAGE
Lloh313:
	ldr	d2, [x8, lCPI10_1@PAGEOFF]
	fmul	d2, d0, d2
Lloh314:
	adrp	x8, lCPI10_2@PAGE
Lloh315:
	ldr	d3, [x8, lCPI10_2@PAGEOFF]
	fmadd	d2, d1, d3, d2
	fcmp	d1, #0.0
	fcsel	d0, d2, d0, gt
	str	d0, [x26, _gSendEwmaMs@PAGEOFF]
	ldr	x8, [x25, _gPushes@PAGEOFF]
	add	x8, x8, #1
	str	x8, [x25, _gPushes@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	adrp	x8, _gLastBytes@PAGE
	str	x0, [x8, _gLastBytes@PAGEOFF]
	mov	w21, #1                         ; =0x1
	b	LBB10_25
LBB10_19:
Ltmp259:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB10_27
; %bb.20:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
	cbz	x20, LBB10_23
; %bb.21:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp260:
	str	x21, [sp]
Lloh316:
	adrp	x2, l__unnamed_cfstring_.40@PAGE
Lloh317:
	add	x2, x2, l__unnamed_cfstring_.40@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp261:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x20]
LBB10_23:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
LBB10_24:
	mov	w21, #0                         ; =0x0
LBB10_25:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB10_26:
Ltmp262:
	mov	x21, x0
	bl	_objc_end_catch
LBB10_27:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpAdd	Lloh288, Lloh289
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpAdrp	Lloh306, Lloh308
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdrp	Lloh312, Lloh314
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdrp	Lloh310, Lloh312
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdd	Lloh316, Lloh317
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
Ltmp722:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp722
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
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh319:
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
Lloh320:
	adrp	x8, l__unnamed_cfstring_.43@PAGE
Lloh321:
	add	x8, x8, l__unnamed_cfstring_.43@PAGEOFF
	str	x8, [x20]
	b	LBB11_27
LBB11_7:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB11_9
; %bb.8:
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh323:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB11_9:
	adrp	x23, _gCustomHTML@PAGE
	ldr	x8, [x23, _gCustomHTML@PAGEOFF]
	str	x0, [x23, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh324:
	adrp	x8, _gWebView@PAGE
Lloh325:
	ldr	x22, [x8, _gWebView@PAGEOFF]
	cbz	x22, LBB11_20
; %bb.10:
	ldr	x0, [x23, _gCustomHTML@PAGEOFF]
Ltmp263:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp264:
; %bb.11:
	mov	x21, x0
	cbz	x0, LBB11_13
; %bb.12:
	ldr	x23, [x23, _gCustomHTML@PAGEOFF]
	b	LBB11_15
LBB11_13:
Ltmp265:
	bl	_script_canvas_html
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp266:
; %bb.14:
	mov	x23, x0
LBB11_15:
Lloh326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh327:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
Ltmp267:
	mov	x0, x22
	mov	x2, x23
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp268:
; %bb.16:
	cbnz	x21, LBB11_18
; %bb.17:
	mov	x0, x23
	bl	_objc_release
LBB11_18:
Ltmp269:
	bl	_CACurrentMediaTime
Ltmp270:
; %bb.19:
Lloh328:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh329:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
Lloh330:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
LBB11_20:
	mov	w21, #1                         ; =0x1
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
Lloh331:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh332:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp272:
	str	x21, [sp]
Lloh333:
	adrp	x2, l__unnamed_cfstring_.48@PAGE
Lloh334:
	add	x2, x2, l__unnamed_cfstring_.48@PAGEOFF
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
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdd	Lloh320, Lloh321
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpAdrp	Lloh329, Lloh330
	.loh AdrpAdrp	Lloh328, Lloh329
	.loh AdrpAdd	Lloh333, Lloh334
	.loh AdrpLdr	Lloh331, Lloh332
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
Ltmp723:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp723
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
Lloh335:
	adrp	x9, _gWebView@PAGE
Lloh336:
	ldr	x9, [x9, _gWebView@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB12_6
; %bb.2:
	mov	w21, #0                         ; =0x0
Lloh337:
	adrp	x8, l__unnamed_cfstring_.19@PAGE
Lloh338:
	add	x8, x8, l__unnamed_cfstring_.19@PAGEOFF
LBB12_3:
	str	x8, [x20]
	b	LBB12_13
LBB12_4:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
Lloh339:
	adrp	x9, _gWebView@PAGE
Lloh340:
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
Lloh341:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh342:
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
Lloh343:
	adrp	x8, l__unnamed_cfstring_.51@PAGE
Lloh344:
	add	x8, x8, l__unnamed_cfstring_.51@PAGEOFF
	b	LBB12_3
LBB12_11:
Lloh345:
	adrp	x8, _gWebView@PAGE
Lloh346:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh347:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh348:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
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
Lloh349:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh350:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp278:
	str	x21, [sp]
Lloh351:
	adrp	x2, l__unnamed_cfstring_.40@PAGE
Lloh352:
	add	x2, x2, l__unnamed_cfstring_.40@PAGEOFF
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
	.loh AdrpLdr	Lloh335, Lloh336
	.loh AdrpAdd	Lloh337, Lloh338
	.loh AdrpLdr	Lloh339, Lloh340
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpAdd	Lloh343, Lloh344
	.loh AdrpLdr	Lloh347, Lloh348
	.loh AdrpAdrp	Lloh345, Lloh347
	.loh AdrpLdr	Lloh345, Lloh346
	.loh AdrpAdd	Lloh351, Lloh352
	.loh AdrpLdr	Lloh349, Lloh350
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
Ltmp724:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp724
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
Lloh353:
	adrp	x8, _gWebView@PAGE
Lloh354:
	ldr	x0, [x8, _gWebView@PAGEOFF]
Lloh355:
	adrp	x19, l__unnamed_cfstring_@PAGE
Lloh356:
	add	x19, x19, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB13_4
; %bb.1:
Lloh357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh358:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp281:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp282:
; %bb.2:
	mov	x20, x0
LBB13_3:
Lloh359:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh360:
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
	tbz	x16, #62, Ltmp725
	brk	#0xc471
Ltmp725:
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
	.loh AdrpAdd	Lloh355, Lloh356
	.loh AdrpLdr	Lloh353, Lloh354
	.loh AdrpLdr	Lloh357, Lloh358
	.loh AdrpLdr	Lloh359, Lloh360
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
Ltmp726:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp726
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
Lloh361:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh362:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh363:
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
Lloh364:
	adrp	x8, l__unnamed_cfstring_.56@PAGE
Lloh365:
	add	x8, x8, l__unnamed_cfstring_.56@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh366:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh367:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh369:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #120]
Lloh370:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh371:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh372:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh373:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #128]
Lloh374:
	adrp	x8, l__unnamed_cfstring_.65@PAGE
Lloh375:
	add	x8, x8, l__unnamed_cfstring_.65@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh376:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh377:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #136]
Lloh378:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh379:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh380:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh381:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #144]
Lloh382:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh383:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh384:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh385:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #152]
Lloh386:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh387:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	mov	x1, x22
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh388:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh389:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	str	x0, [sp, #160]
	str	x8, [sp, #80]
Lloh390:
	adrp	x8, _gRotationSource@PAGE
Lloh391:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB14_2
; %bb.1:
Lloh392:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh393:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB14_3
LBB14_2:
Lloh394:
	adrp	x8, l__unnamed_cfstring_.386@PAGE
Lloh395:
	add	x8, x8, l__unnamed_cfstring_.386@PAGEOFF
LBB14_3:
	cmp	w25, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w25, w9, #4, ne
	fcvtzs	w9, d8
	csel	w27, w10, w9, eq
	csel	w28, w9, w10, eq
	str	x8, [sp, #168]
Lloh396:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh397:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh399:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	mov	x1, x19
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #176]
Lloh400:
	adrp	x8, l__unnamed_cfstring_.85@PAGE
Lloh401:
	add	x8, x8, l__unnamed_cfstring_.85@PAGEOFF
	str	x8, [sp, #96]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	mov	x1, x19
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #184]
Lloh402:
	adrp	x8, l__unnamed_cfstring_.88@PAGE
Lloh403:
	add	x8, x8, l__unnamed_cfstring_.88@PAGEOFF
	str	x8, [sp, #104]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #192]
Lloh404:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh405:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #112]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	mov	x1, x22
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #200]
Lloh406:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGE
Lloh407:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGEOFF]
Lloh408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh409:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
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
Lloh410:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh411:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh412:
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
	tbz	x16, #62, Ltmp727
	brk	#0xc471
Ltmp727:
	b	_objc_autoreleaseReturnValue
LBB14_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpAdd	Lloh388, Lloh389
	.loh AdrpAdd	Lloh386, Lloh387
	.loh AdrpLdr	Lloh384, Lloh385
	.loh AdrpAdd	Lloh382, Lloh383
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpAdd	Lloh378, Lloh379
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpAdd	Lloh374, Lloh375
	.loh AdrpLdr	Lloh372, Lloh373
	.loh AdrpAdd	Lloh370, Lloh371
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpAdrp	Lloh366, Lloh368
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpAdd	Lloh364, Lloh365
	.loh AdrpLdrGotLdr	Lloh361, Lloh362, Lloh363
	.loh AdrpAdd	Lloh392, Lloh393
	.loh AdrpAdd	Lloh394, Lloh395
	.loh AdrpLdrGotLdr	Lloh410, Lloh411, Lloh412
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpAdrp	Lloh406, Lloh408
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpAdd	Lloh404, Lloh405
	.loh AdrpAdd	Lloh402, Lloh403
	.loh AdrpAdd	Lloh400, Lloh401
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpAdd	Lloh396, Lloh397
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
Lloh413:
	adrp	x8, _gLastRotation@PAGE
Lloh414:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB15_60
LBB15_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh415:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.355@PAGE
Lloh416:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.355@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.353@PAGE
	tbnz	w9, #0, LBB15_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.353@PAGEOFF]
Ltmp284:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp285:
; %bb.4:
	mov	x20, x0
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.357@PAGE
Lloh418:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.357@PAGEOFF]
Ltmp286:
	bl	_objc_msgSend
Ltmp287:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB15_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.353@PAGEOFF]
Ltmp289:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp290:
; %bb.7:
	mov	x19, x0
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh420:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
Ltmp291:
	bl	_objc_msgSend
Ltmp292:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB15_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.227@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.227@PAGEOFF]
Lloh421:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh422:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
Ltmp294:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp295:
; %bb.10:
	mov	x22, x0
Lloh423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.361@PAGE
Lloh424:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.361@PAGEOFF]
Ltmp296:
	bl	_objc_msgSend
Ltmp297:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB15_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.227@PAGEOFF]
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
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.363@PAGE
Lloh426:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.363@PAGEOFF]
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
Lloh427:
	adrp	x0, l__unnamed_cfstring_.366@PAGE
Lloh428:
	add	x0, x0, l__unnamed_cfstring_.366@PAGEOFF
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
Lloh429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.363@PAGE
Lloh430:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.363@PAGEOFF]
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
Lloh431:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh432:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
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
Lloh433:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh434:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh435:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh436:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh437:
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
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdd	Lloh427, Lloh428
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpAdrp	Lloh436, Lloh437
	.loh AdrpAdrp	Lloh435, Lloh436
	.loh AdrpAdrp	Lloh434, Lloh435
	.loh AdrpAdrp	Lloh433, Lloh434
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
Ltmp728:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp728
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
Lloh438:
	adrp	x8, _gWin@PAGE
Lloh439:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh440:
	adrp	x9, _gBounds.2@PAGE
Lloh441:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh442:
	adrp	x9, _gBounds.3@PAGE
Lloh443:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB16_5
; %bb.1:
Lloh444:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGE
Lloh445:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.191@PAGEOFF]
Lloh446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh447:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
Ltmp321:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp322:
; %bb.2:
	mov	x21, x0
Lloh448:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh449:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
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
Lloh450:
	adrp	x8, lCPI16_1@PAGE
Lloh451:
	ldr	d1, [x8, lCPI16_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh452:
	adrp	x8, lCPI16_0@PAGE
Lloh453:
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
Lloh454:
	adrp	x8, lCPI16_0@PAGE
Lloh455:
	ldr	d8, [x8, lCPI16_0@PAGEOFF]
Lloh456:
	adrp	x8, lCPI16_1@PAGE
Lloh457:
	ldr	d9, [x8, lCPI16_1@PAGEOFF]
	b	LBB16_4
LBB16_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpAdrp	Lloh440, Lloh442
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpLdr	Lloh438, Lloh439
	.loh AdrpLdr	Lloh446, Lloh447
	.loh AdrpAdrp	Lloh444, Lloh446
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpLdr	Lloh448, Lloh449
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpAdrp	Lloh450, Lloh452
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpAdrp	Lloh454, Lloh456
	.loh AdrpLdr	Lloh454, Lloh455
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
Ltmp729:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp729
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
	stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	sub	sp, sp, #1152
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
Lloh458:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh459:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh460:
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
Lloh461:
	adrp	x8, _gWebView@PAGE
Lloh462:
	ldr	x0, [x8, _gWebView@PAGEOFF]
	cbz	x0, LBB17_80
; %bb.1:
Lloh463:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh464:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Ltmp326:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp327:
; %bb.2:
	mov	x20, x0
Lloh465:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh466:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB17_79
; %bb.3:
Lloh467:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh468:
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
Lloh469:
	adrp	x0, l__unnamed_cfstring_.389@PAGE
Lloh470:
	add	x0, x0, l__unnamed_cfstring_.389@PAGEOFF
	bl	_rl_log
LBB17_6:
Lloh471:
	adrp	x8, _gTitleLast@PAGE
Lloh472:
	ldr	x2, [x8, _gTitleLast@PAGEOFF]
Lloh473:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.391@PAGE
	cbz	x2, LBB17_8
; %bb.7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.391@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB17_79
LBB17_8:
	sub	x19, x29, #224
Lloh474:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh475:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	adrp	x9, _gTitleLast@PAGE
	ldr	x8, [x9, _gTitleLast@PAGEOFF]
	str	x0, [x9, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
Lloh476:
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x19]
	stp	q0, q0, [x19, #32]
Lloh477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.396@PAGE
Lloh478:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.396@PAGEOFF]
Lloh479:
	adrp	x2, l__unnamed_cfstring_.394@PAGE
Lloh480:
	add	x2, x2, l__unnamed_cfstring_.394@PAGEOFF
	str	x20, [sp, #216]                 ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #288]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh481:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.242@PAGE
Lloh482:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
Ltmp329:
	sub	x2, x29, #224
	add	x3, sp, #896
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
	str	x1, [sp, #232]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp330:
; %bb.9:
	mov	x23, x0
	cbz	x0, LBB17_77
; %bb.10:
	ldur	x8, [x29, #-208]
	ldr	x27, [x8]
LBB17_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB17_12 Depth 2
	mov	x20, #0                         ; =0x0
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.401@PAGE
Lloh484:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.401@PAGEOFF]
Lloh485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.403@PAGE
Lloh486:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.403@PAGEOFF]
Lloh487:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh488:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Lloh489:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.408@PAGE
Lloh490:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
	stp	x8, x9, [sp, #264]              ; 16-byte Folded Spill
Lloh491:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.391@PAGE
Lloh492:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.391@PAGEOFF]
Lloh493:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.415@PAGE
Lloh494:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.415@PAGEOFF]
Lloh495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.420@PAGE
Lloh496:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.420@PAGEOFF]
	stp	x8, x9, [sp, #240]              ; 16-byte Folded Spill
Lloh497:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.413@PAGE
Lloh498:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.413@PAGEOFF]
	str	x8, [sp, #256]                  ; 8-byte Folded Spill
LBB17_12:                               ;   Parent Loop BB17_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldur	x8, [x29, #-208]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB17_14
; %bb.13:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp331:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp332:
LBB17_14:                               ;   in Loop: Header=BB17_12 Depth=2
	ldur	x8, [x29, #-216]
	add	x8, x8, x20, lsl #3
	ldr	x0, [x8]
Ltmp333:
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
Lloh499:
	adrp	x2, l__unnamed_cfstring_.399@PAGE
Lloh500:
	add	x2, x2, l__unnamed_cfstring_.399@PAGEOFF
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
Lloh501:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGE
Lloh502:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGEOFF]
Ltmp339:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.19:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp341:
	mov	x22, x0
	mov	x0, x21
	ldr	x1, [sp, #264]                  ; 8-byte Folded Reload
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
Lloh503:
	adrp	x2, l__unnamed_cfstring_.411@PAGE
Lloh504:
	add	x2, x2, l__unnamed_cfstring_.411@PAGEOFF
	bl	_objc_msgSend
Ltmp350:
; %bb.24:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_27
; %bb.25:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp403:
	mov	x0, x21
	ldr	x1, [sp, #256]                  ; 8-byte Folded Reload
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
Lloh505:
	adrp	x2, l__unnamed_cfstring_.121@PAGE
Lloh506:
	add	x2, x2, l__unnamed_cfstring_.121@PAGEOFF
	bl	_objc_msgSend
Ltmp352:
; %bb.28:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_31
; %bb.29:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp401:
	mov	x0, x21
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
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
Lloh507:
	adrp	x2, l__unnamed_cfstring_.418@PAGE
Lloh508:
	add	x2, x2, l__unnamed_cfstring_.418@PAGEOFF
	bl	_objc_msgSend
Ltmp354:
; %bb.32:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_35
; %bb.33:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp399:
	mov	x0, x21
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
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
Lloh509:
	adrp	x2, l__unnamed_cfstring_.127@PAGE
Lloh510:
	add	x2, x2, l__unnamed_cfstring_.127@PAGEOFF
	bl	_objc_msgSend
Ltmp356:
; %bb.36:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_39
; %bb.37:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp397:
	mov	x0, x21
	ldr	x1, [sp, #240]                  ; 8-byte Folded Reload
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
Lloh511:
	adrp	x2, l__unnamed_cfstring_.423@PAGE
Lloh512:
	add	x2, x2, l__unnamed_cfstring_.423@PAGEOFF
	bl	_objc_msgSend
Ltmp358:
; %bb.40:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_43
; %bb.41:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp395:
	mov	x0, x21
	ldr	x1, [sp, #240]                  ; 8-byte Folded Reload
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
Lloh513:
	adrp	x2, l__unnamed_cfstring_.426@PAGE
Lloh514:
	add	x2, x2, l__unnamed_cfstring_.426@PAGEOFF
	bl	_objc_msgSend
Ltmp360:
; %bb.44:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_47
; %bb.45:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp393:
	mov	x0, x21
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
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
Lloh515:
	adrp	x2, l__unnamed_cfstring_.429@PAGE
Lloh516:
	add	x2, x2, l__unnamed_cfstring_.429@PAGEOFF
	bl	_objc_msgSend
Ltmp362:
; %bb.48:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_51
; %bb.49:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp391:
	mov	x0, x21
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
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
Lloh517:
	adrp	x2, l__unnamed_cfstring_.142@PAGE
Lloh518:
	add	x2, x2, l__unnamed_cfstring_.142@PAGEOFF
	bl	_objc_msgSend
Ltmp364:
; %bb.52:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_55
; %bb.53:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp389:
	mov	x0, x21
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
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
Lloh519:
	adrp	x2, l__unnamed_cfstring_.432@PAGE
Lloh520:
	add	x2, x2, l__unnamed_cfstring_.432@PAGEOFF
	bl	_objc_msgSend
Ltmp366:
; %bb.56:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_67
; %bb.57:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp371:
	mov	x0, x21
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
Lloh521:
	adrp	x2, l__unnamed_cfstring_.435@PAGE
Lloh522:
	add	x2, x2, l__unnamed_cfstring_.435@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp372:
; %bb.58:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp373:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
Ltmp374:
; %bb.59:                               ;   in Loop: Header=BB17_12 Depth=2
	cmp	x0, #2
	b.lo	LBB17_66
; %bb.60:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp375:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp376:
; %bb.61:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp377:
	mov	x22, x0
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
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
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp382:
; %bb.64:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp383:
	mov	x22, x0
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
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
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp388:
	b	LBB17_71
LBB17_67:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp367:
	mov	x0, x24
	mov	x1, x26
Lloh523:
	adrp	x2, l__unnamed_cfstring_.438@PAGE
Lloh524:
	add	x2, x2, l__unnamed_cfstring_.438@PAGEOFF
	bl	_objc_msgSend
Ltmp368:
; %bb.68:                               ;   in Loop: Header=BB17_12 Depth=2
	cbz	w0, LBB17_71
; %bb.69:                               ;   in Loop: Header=BB17_12 Depth=2
Ltmp369:
	mov	x0, x21
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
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
	sub	x2, x29, #224
	add	x3, sp, #896
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp412:
; %bb.76:                               ;   in Loop: Header=BB17_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB17_11
LBB17_77:
Ltmp413:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp414:
; %bb.78:
	ldr	x20, [sp, #216]                 ; 8-byte Folded Reload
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
	mov	x23, x0
	stp	xzr, xzr, [sp, #296]
Ltmp421:
	add	x0, sp, #304
	add	x1, sp, #296
	bl	_sc_window_size
Ltmp422:
; %bb.83:
	cmp	w23, #90
	mov	w8, #270                        ; =0x10e
	ldp	d1, d0, [sp, #296]
	fcvtzs	w9, d1
	fcvtzs	w10, d0
	ccmp	w23, w8, #4, ne
	csel	w21, w9, w10, eq
	csel	w22, w10, w9, eq
Lloh525:
	adrp	x8, l__unnamed_cfstring_.97@PAGE
Lloh526:
	add	x8, x8, l__unnamed_cfstring_.97@PAGEOFF
	str	x8, [sp, #592]
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh527:
	adrp	x8, _gShown@PAGE
	ldrb	w2, [x8, _gShown@PAGEOFF]
Lloh528:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh529:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp423:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp424:
; %bb.84:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	str	x8, [sp, #744]
Lloh530:
	adrp	x8, l__unnamed_cfstring_.100@PAGE
Lloh531:
	add	x8, x8, l__unnamed_cfstring_.100@PAGEOFF
	str	x8, [sp, #600]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	adrp	x8, _gTitleReady@PAGE
	ldrb	w2, [x8, _gTitleReady@PAGEOFF]
Ltmp425:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp426:
; %bb.85:
	add	x20, sp, #744
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	stur	x8, [x20, #8]
Lloh532:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh533:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w2, [x8, _gTitleSeen@PAGEOFF]
Ltmp427:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp428:
; %bb.86:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	stur	x8, [x20, #16]
Lloh534:
	adrp	x8, l__unnamed_cfstring_.106@PAGE
Lloh535:
	add	x8, x8, l__unnamed_cfstring_.106@PAGEOFF
	str	x8, [sp, #616]
Lloh536:
	adrp	x8, _gCustomHTML@PAGE
Lloh537:
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
Lloh538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Ltmp429:
	bl	_objc_msgSend
Ltmp430:
; %bb.87:
Lloh540:
	adrp	x8, l__unnamed_cfstring_.121@PAGE
Lloh541:
	add	x8, x8, l__unnamed_cfstring_.121@PAGEOFF
	add	x24, sp, #744
Lloh542:
	adrp	x9, l__unnamed_cfstring_.109@PAGE
Lloh543:
	add	x9, x9, l__unnamed_cfstring_.109@PAGEOFF
Lloh544:
	adrp	x10, l__unnamed_cfstring_.112@PAGE
Lloh545:
	add	x10, x10, l__unnamed_cfstring_.112@PAGEOFF
	cmp	x0, #0
	csel	x9, x10, x9, eq
	stur	x9, [x24, #24]
Lloh546:
	adrp	x9, l__unnamed_cfstring_.115@PAGE
Lloh547:
	add	x9, x9, l__unnamed_cfstring_.115@PAGEOFF
Lloh548:
	adrp	x10, _gOwner@PAGE
Lloh549:
	ldr	x10, [x10, _gOwner@PAGEOFF]
Lloh550:
	adrp	x25, l__unnamed_cfstring_@PAGE
Lloh551:
	add	x25, x25, l__unnamed_cfstring_@PAGEOFF
	cmp	x10, #0
	csel	x10, x25, x10, eq
Lloh552:
	adrp	x11, l__unnamed_cfstring_.118@PAGE
Lloh553:
	add	x11, x11, l__unnamed_cfstring_.118@PAGEOFF
	str	x9, [sp, #624]
	str	x11, [sp, #632]
Lloh554:
	adrp	x9, _gTitleLast@PAGE
Lloh555:
	ldr	x9, [x9, _gTitleLast@PAGEOFF]
	cmp	x9, #0
	csel	x9, x25, x9, eq
	str	x10, [sp, #776]
	str	x9, [sp, #784]
	str	x8, [sp, #640]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh556:
	adrp	x8, _gFps@PAGE
Lloh557:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh559:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp431:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp432:
; %bb.88:
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	stur	x8, [x24, #48]
Lloh560:
	adrp	x8, l__unnamed_cfstring_.124@PAGE
Lloh561:
	add	x8, x8, l__unnamed_cfstring_.124@PAGEOFF
	str	x8, [sp, #648]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh562:
	adrp	x8, _gDrawMs@PAGE
Lloh563:
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Ltmp433:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp434:
; %bb.89:
Lloh564:
	adrp	x8, l__unnamed_cfstring_.127@PAGE
Lloh565:
	add	x8, x8, l__unnamed_cfstring_.127@PAGEOFF
	add	x24, sp, #744
	ldr	x9, [sp, #248]                  ; 8-byte Folded Reload
	stur	x9, [x24, #56]
	str	x8, [sp, #656]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh566:
	adrp	x8, _gOpsCount@PAGE
Lloh567:
	ldr	w2, [x8, _gOpsCount@PAGEOFF]
Ltmp435:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp436:
; %bb.90:
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	stur	x8, [x24, #64]
Lloh568:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh569:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	str	x8, [sp, #664]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh570:
	adrp	x8, _gRenderRot@PAGE
Lloh571:
	ldr	w2, [x8, _gRenderRot@PAGEOFF]
Ltmp437:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp438:
; %bb.91:
	add	x24, sp, #744
	ldr	x8, [sp, #232]                  ; 8-byte Folded Reload
	stur	x8, [x24, #72]
Lloh572:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh573:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #672]
Lloh574:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh575:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #496]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh576:
	adrp	x8, _gViewW@PAGE
Lloh577:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp439:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp440:
; %bb.92:
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	str	x8, [sp, #544]
Lloh578:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh579:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #504]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh580:
	adrp	x8, _gViewH@PAGE
Lloh581:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp441:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp442:
; %bb.93:
Lloh582:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh583:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	add	x26, sp, #544
	ldr	x9, [sp, #216]                  ; 8-byte Folded Reload
	stur	x9, [x26, #8]
	str	x8, [sp, #512]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh584:
	adrp	x8, _gDpr@PAGE
Lloh585:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp443:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Ltmp444:
; %bb.94:
	ldr	x8, [sp, #208]                  ; 8-byte Folded Reload
	stur	x8, [x26, #16]
Lloh586:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh587:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #520]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh588:
	adrp	x8, _gOffTop@PAGE
Lloh589:
	ldr	d0, [x8, _gOffTop@PAGEOFF]
Ltmp445:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp446:
; %bb.95:
	add	x26, sp, #544
	ldr	x8, [sp, #200]                  ; 8-byte Folded Reload
	stur	x8, [x26, #24]
Lloh590:
	adrp	x8, l__unnamed_cfstring_.148@PAGE
Lloh591:
	add	x8, x8, l__unnamed_cfstring_.148@PAGEOFF
	str	x8, [sp, #528]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh592:
	adrp	x8, _gOffLeft@PAGE
Lloh593:
	ldr	d0, [x8, _gOffLeft@PAGEOFF]
Ltmp447:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
Ltmp448:
; %bb.96:
	ldr	x8, [sp, #192]                  ; 8-byte Folded Reload
	stur	x8, [x26, #32]
Lloh594:
	adrp	x8, l__unnamed_cfstring_.151@PAGE
Lloh595:
	add	x8, x8, l__unnamed_cfstring_.151@PAGEOFF
	str	x8, [sp, #536]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh596:
	adrp	x8, _gVH@PAGE
Lloh597:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp449:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Ltmp450:
; %bb.97:
	add	x8, sp, #544
	ldr	x9, [sp, #184]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh598:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGE
Lloh599:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGEOFF]
Lloh600:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh601:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
Ltmp451:
	add	x2, sp, #544
	add	x3, sp, #496
	str	x1, [sp, #288]                  ; 8-byte Folded Spill
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
Ltmp452:
; %bb.98:
	ldr	x8, [sp, #176]                  ; 8-byte Folded Reload
	stur	x8, [x24, #80]
Lloh602:
	adrp	x8, l__unnamed_cfstring_.154@PAGE
Lloh603:
	add	x8, x8, l__unnamed_cfstring_.154@PAGEOFF
	str	x8, [sp, #680]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh604:
	adrp	x8, _gPushes@PAGE
Lloh605:
	ldr	x2, [x8, _gPushes@PAGEOFF]
Lloh606:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh607:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
Ltmp453:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
Ltmp454:
; %bb.99:
	add	x26, sp, #744
	ldr	x8, [sp, #168]                  ; 8-byte Folded Reload
	stur	x8, [x26, #88]
Lloh608:
	adrp	x8, l__unnamed_cfstring_.159@PAGE
Lloh609:
	add	x8, x8, l__unnamed_cfstring_.159@PAGEOFF
	str	x8, [sp, #688]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh610:
	adrp	x8, _gDropped@PAGE
Lloh611:
	ldr	x2, [x8, _gDropped@PAGEOFF]
Ltmp455:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
Ltmp456:
; %bb.100:
	ldr	x8, [sp, #160]                  ; 8-byte Folded Reload
	stur	x8, [x26, #96]
Lloh612:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh613:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
	str	x8, [sp, #696]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh614:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh615:
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Ltmp457:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
Ltmp458:
; %bb.101:
	add	x24, sp, #744
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	stur	x8, [x24, #104]
Lloh616:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh617:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #704]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh618:
	adrp	x8, _gLastBytes@PAGE
Lloh619:
	ldr	x2, [x8, _gLastBytes@PAGEOFF]
Lloh620:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.167@PAGE
Lloh621:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.167@PAGEOFF]
Ltmp459:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp460:
; %bb.102:
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	stur	x8, [x24, #112]
Lloh622:
	adrp	x8, l__unnamed_cfstring_.170@PAGE
Lloh623:
	add	x8, x8, l__unnamed_cfstring_.170@PAGEOFF
	str	x8, [sp, #712]
Lloh624:
	adrp	x8, _gLastTitleChange@PAGE
Lloh625:
	ldr	d9, [x8, _gLastTitleChange@PAGEOFF]
	fcmp	d9, #0.0
	b.le	LBB17_104
; %bb.103:
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	fsub	d0, d8, d9
Lloh626:
	adrp	x8, lCPI17_0@PAGE
Lloh627:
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
Lloh628:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh629:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB17_105:
Lloh630:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh631:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
Lloh632:
	adrp	x9, _gLastError@PAGE
Lloh633:
	ldr	x9, [x9, _gLastError@PAGEOFF]
	cmp	x9, #0
	csel	x9, x25, x9, eq
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #864]
	str	x9, [sp, #872]
Lloh634:
	adrp	x9, l__unnamed_cfstring_.177@PAGE
Lloh635:
	add	x9, x9, l__unnamed_cfstring_.177@PAGEOFF
	str	x8, [sp, #720]
	str	x9, [sp, #728]
Lloh636:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh637:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	str	x8, [sp, #320]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Ltmp463:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Ltmp464:
; %bb.106:
Lloh638:
	adrp	x8, l__unnamed_cfstring_.77@PAGE
Lloh639:
	add	x8, x8, l__unnamed_cfstring_.77@PAGEOFF
	ldr	x9, [sp, #136]                  ; 8-byte Folded Reload
	str	x9, [sp, #408]
	str	x8, [sp, #328]
Lloh640:
	adrp	x8, _gRotationSource@PAGE
Lloh641:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB17_108
; %bb.107:
Lloh642:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh643:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB17_109
LBB17_108:
Lloh644:
	adrp	x8, l__unnamed_cfstring_.386@PAGE
Lloh645:
	add	x8, x8, l__unnamed_cfstring_.386@PAGEOFF
LBB17_109:
	str	x8, [sp, #416]
Lloh646:
	adrp	x8, l__unnamed_cfstring_.56@PAGE
Lloh647:
	add	x8, x8, l__unnamed_cfstring_.56@PAGEOFF
	str	x8, [sp, #336]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh648:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh649:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp465:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp466:
; %bb.110:
	add	x23, sp, #408
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	stur	x8, [x23, #16]
Lloh650:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh651:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	str	x8, [sp, #344]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh652:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh653:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp467:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp468:
; %bb.111:
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	stur	x8, [x23, #24]
Lloh654:
	adrp	x8, l__unnamed_cfstring_.65@PAGE
Lloh655:
	add	x8, x8, l__unnamed_cfstring_.65@PAGEOFF
	str	x8, [sp, #352]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh656:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh657:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp469:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp470:
; %bb.112:
	add	x23, sp, #408
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	stur	x8, [x23, #32]
Lloh658:
	adrp	x8, l__unnamed_cfstring_.68@PAGE
Lloh659:
	add	x8, x8, l__unnamed_cfstring_.68@PAGEOFF
	str	x8, [sp, #360]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh660:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh661:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp471:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp472:
; %bb.113:
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	stur	x8, [x23, #40]
Lloh662:
	adrp	x8, l__unnamed_cfstring_.71@PAGE
Lloh663:
	add	x8, x8, l__unnamed_cfstring_.71@PAGEOFF
	str	x8, [sp, #368]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh664:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh665:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp473:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp474:
; %bb.114:
	add	x23, sp, #408
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	stur	x8, [x23, #48]
Lloh666:
	adrp	x8, l__unnamed_cfstring_.80@PAGE
Lloh667:
	add	x8, x8, l__unnamed_cfstring_.80@PAGEOFF
	str	x8, [sp, #376]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	ldr	d0, [sp, #304]
Ltmp475:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp476:
; %bb.115:
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stur	x8, [x23, #56]
Lloh668:
	adrp	x8, l__unnamed_cfstring_.85@PAGE
Lloh669:
	add	x8, x8, l__unnamed_cfstring_.85@PAGEOFF
	str	x8, [sp, #384]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	ldr	d0, [sp, #296]
Ltmp477:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp478:
; %bb.116:
	add	x23, sp, #408
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	stur	x8, [x23, #64]
Lloh670:
	adrp	x8, l__unnamed_cfstring_.88@PAGE
Lloh671:
	add	x8, x8, l__unnamed_cfstring_.88@PAGEOFF
	str	x8, [sp, #392]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Ltmp479:
	mov	x1, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp480:
; %bb.117:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	stur	x8, [x23, #72]
Lloh672:
	adrp	x8, l__unnamed_cfstring_.91@PAGE
Lloh673:
	add	x8, x8, l__unnamed_cfstring_.91@PAGEOFF
	str	x8, [sp, #400]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Ltmp481:
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
Ltmp482:
; %bb.118:
	add	x8, sp, #408
	ldr	x9, [sp, #64]                   ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh674:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGE
Lloh675:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGEOFF]
Ltmp483:
	add	x2, sp, #408
	add	x3, sp, #320
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp484:
; %bb.119:
Lloh676:
	adrp	x8, l__unnamed_cfstring_.180@PAGE
Lloh677:
	add	x8, x8, l__unnamed_cfstring_.180@PAGEOFF
	ldr	x9, [sp, #56]                   ; 8-byte Folded Reload
	str	x9, [sp, #880]
	str	x8, [sp, #736]
	adrp	x27, _gWin@PAGE
	ldr	x0, [x27, _gWin@PAGEOFF]
Lloh678:
	adrp	x25, ___NSDictionary0__struct@GOTPAGE
Lloh679:
	ldr	x25, [x25, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB17_153
; %bb.120:
Lloh680:
	adrp	x8, _gRoot@PAGE
Lloh681:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB17_153
; %bb.121:
Ltmp485:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp486:
; %bb.122:
	ldr	x0, [x27, _gWin@PAGEOFF]
	str	xzr, [sp, #312]
Ltmp488:
	add	x1, sp, #312
	bl	_sc_probe_remote_hit_test
Ltmp489:
; %bb.123:
	mov	x21, x0
	ldr	x0, [sp, #312]
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_objc_retain
	ldr	x22, [x27, _gWin@PAGEOFF]
	adrp	x23, _gBounds.0@PAGE
	ldr	d0, [x23, _gBounds.0@PAGEOFF]
	adrp	x24, _gBounds.1@PAGE
	ldr	d1, [x24, _gBounds.1@PAGEOFF]
	adrp	x26, _gBounds.2@PAGE
	ldr	d2, [x26, _gBounds.2@PAGEOFF]
	adrp	x25, _gBounds.3@PAGE
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
Ltmp491:
	bl	_CGRectGetMidX
Ltmp492:
; %bb.124:
	mov.16b	v8, v0
	ldr	d0, [x23, _gBounds.0@PAGEOFF]
	ldr	d1, [x24, _gBounds.1@PAGEOFF]
	ldr	d2, [x26, _gBounds.2@PAGEOFF]
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
Ltmp493:
	bl	_CGRectGetMidY
Ltmp494:
; %bb.125:
	mov.16b	v1, v0
Lloh682:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.280@PAGE
Lloh683:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.280@PAGEOFF]
Ltmp495:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp496:
; %bb.126:
	cmp	x0, #0
	cset	w22, eq
Ltmp498:
	bl	_objc_release
Ltmp499:
LBB17_127:
Lloh684:
	adrp	x8, l__unnamed_cfstring_.441@PAGE
Lloh685:
	add	x8, x8, l__unnamed_cfstring_.441@PAGEOFF
	stur	x8, [x29, #-224]
Lloh686:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh687:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB17_129
; %bb.128:
Lloh688:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh689:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Ltmp500:
	bl	_objc_msgSend
Ltmp501:
LBB17_129:
Lloh690:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh691:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp502:
	str	x0, [sp]
Lloh692:
	adrp	x2, l__unnamed_cfstring_.444@PAGE
Lloh693:
	add	x2, x2, l__unnamed_cfstring_.444@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp503:
; %bb.130:
Lloh694:
	adrp	x8, l__unnamed_cfstring_.447@PAGE
Lloh695:
	add	x8, x8, l__unnamed_cfstring_.447@PAGEOFF
Lloh696:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh697:
	adrp	x9, l__unnamed_cfstring_.450@PAGE
Lloh698:
	add	x9, x9, l__unnamed_cfstring_.450@PAGEOFF
Lloh699:
	adrp	x10, l__unnamed_cfstring_.186@PAGE
Lloh700:
	add	x10, x10, l__unnamed_cfstring_.186@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh701:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh702:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #32]                  ; 8-byte Folded Reload
	str	x10, [sp, #896]
	str	x9, [sp, #904]
Lloh703:
	adrp	x9, l__unnamed_cfstring_.453@PAGE
Lloh704:
	add	x9, x9, l__unnamed_cfstring_.453@PAGEOFF
	stp	x8, x9, [x29, #-216]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Ltmp504:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp505:
; %bb.131:
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	str	x8, [sp, #912]
Lloh705:
	adrp	x8, l__unnamed_cfstring_.456@PAGE
Lloh706:
	add	x8, x8, l__unnamed_cfstring_.456@PAGEOFF
	stur	x8, [x29, #-200]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp506:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp507:
; %bb.132:
	mov	x24, x0
	str	x0, [sp, #920]
Lloh707:
	adrp	x8, l__unnamed_cfstring_.459@PAGE
Lloh708:
	add	x8, x8, l__unnamed_cfstring_.459@PAGEOFF
	stur	x8, [x29, #-192]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Ltmp508:
	mov	x1, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp509:
; %bb.133:
	mov	x21, x0
	str	x0, [sp, #928]
Lloh709:
	adrp	x8, l__unnamed_cfstring_.462@PAGE
Lloh710:
	add	x8, x8, l__unnamed_cfstring_.462@PAGEOFF
	stur	x8, [x29, #-184]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Ltmp510:
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp511:
; %bb.134:
	mov	x22, x0
Lloh711:
	adrp	x8, l__unnamed_cfstring_.465@PAGE
Lloh712:
	add	x8, x8, l__unnamed_cfstring_.465@PAGEOFF
Lloh713:
	adrp	x9, l__unnamed_cfstring_.273@PAGE
Lloh714:
	add	x9, x9, l__unnamed_cfstring_.273@PAGEOFF
	ldr	x10, [sp, #16]                  ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh715:
	adrp	x10, l__unnamed_cfstring_.468@PAGE
Lloh716:
	add	x10, x10, l__unnamed_cfstring_.468@PAGEOFF
	str	x0, [sp, #936]
	str	x9, [sp, #944]
	stp	x8, x10, [x29, #-176]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp512:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp513:
; %bb.135:
	mov	x19, x0
Lloh717:
	adrp	x8, l__unnamed_cfstring_.471@PAGE
Lloh718:
	add	x8, x8, l__unnamed_cfstring_.471@PAGEOFF
	str	x0, [sp, #952]
	stur	x8, [x29, #-160]
	ldr	x23, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	ldr	x0, [x27, _gWin@PAGEOFF]
Lloh719:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.473@PAGE
Lloh720:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.473@PAGEOFF]
Ltmp514:
	bl	_objc_msgSend
Ltmp515:
; %bb.136:
	mov	x2, x0
Lloh721:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh722:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Ltmp516:
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp517:
; %bb.137:
	mov	x27, x0
	str	x0, [sp, #960]
Lloh723:
	adrp	x8, l__unnamed_cfstring_.478@PAGE
Lloh724:
	add	x8, x8, l__unnamed_cfstring_.478@PAGEOFF
	stur	x8, [x29, #-152]
Lloh725:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh726:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh727:
	adrp	x8, _gWebViewRemote@PAGE
Lloh728:
	ldr	x8, [x8, _gWebViewRemote@PAGEOFF]
Ltmp518:
	str	x8, [sp]
Lloh729:
	adrp	x2, l__unnamed_cfstring_.444@PAGE
Lloh730:
	add	x2, x2, l__unnamed_cfstring_.444@PAGEOFF
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp519:
; %bb.138:
	mov	x23, x0
	str	x0, [sp, #968]
Lloh731:
	adrp	x8, l__unnamed_cfstring_.481@PAGE
Lloh732:
	add	x8, x8, l__unnamed_cfstring_.481@PAGEOFF
	stur	x8, [x29, #-144]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	ldr	d0, [x26, _gBounds.2@PAGEOFF]
Ltmp520:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp521:
; %bb.139:
	mov	x26, x0
	str	x0, [sp, #976]
Lloh733:
	adrp	x8, l__unnamed_cfstring_.484@PAGE
Lloh734:
	add	x8, x8, l__unnamed_cfstring_.484@PAGEOFF
	stur	x8, [x29, #-136]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh735:
	adrp	x8, _gBounds.3@PAGE
Lloh736:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp522:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp523:
; %bb.140:
	mov	x20, x0
	str	x0, [sp, #984]
Lloh737:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGE
Lloh738:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGEOFF]
Ltmp524:
	add	x2, sp, #896
	sub	x3, x29, #224
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov	w4, #12                         ; =0xc
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp525:
; %bb.141:
Ltmp527:
	mov	x25, x0
	mov	x0, x20
	bl	_objc_release
Ltmp528:
; %bb.142:
Ltmp529:
	mov	x0, x26
	bl	_objc_release
Ltmp530:
; %bb.143:
Ltmp531:
	mov	x0, x23
	bl	_objc_release
Ltmp532:
; %bb.144:
Ltmp533:
	mov	x0, x27
	bl	_objc_release
Ltmp534:
; %bb.145:
Ltmp535:
	mov	x0, x19
	bl	_objc_release
Ltmp536:
; %bb.146:
Ltmp537:
	mov	x0, x22
	bl	_objc_release
Ltmp538:
; %bb.147:
Ltmp539:
	mov	x0, x21
	bl	_objc_release
Ltmp540:
; %bb.148:
Ltmp541:
	mov	x0, x24
	bl	_objc_release
Ltmp542:
; %bb.149:
Ltmp543:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp544:
; %bb.150:
Ltmp545:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp546:
; %bb.151:
Ltmp547:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp548:
; %bb.152:
Ltmp549:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp550:
LBB17_153:
	fcmp	d9, #0.0
	cset	w20, gt
	str	x25, [sp, #888]
Lloh739:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGE
Lloh740:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.92@PAGEOFF]
Ltmp551:
	add	x2, sp, #744
	add	x3, sp, #592
	ldr	x1, [sp, #288]                  ; 8-byte Folded Reload
	mov	w4, #19                         ; =0x13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp552:
; %bb.154:
Ltmp553:
	mov	x19, x0
	mov	x0, x25
	bl	_objc_release
Ltmp554:
; %bb.155:
Ltmp555:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp556:
; %bb.156:
Ltmp557:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp558:
; %bb.157:
Ltmp559:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp560:
; %bb.158:
Ltmp561:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp562:
; %bb.159:
Ltmp563:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp564:
; %bb.160:
Ltmp565:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp566:
; %bb.161:
Ltmp567:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp568:
; %bb.162:
Ltmp569:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp570:
; %bb.163:
Ltmp571:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp572:
; %bb.164:
Ltmp573:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp574:
; %bb.165:
Ltmp575:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp576:
; %bb.166:
	cbz	w20, LBB17_168
; %bb.167:
Ltmp577:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp578:
LBB17_168:
Ltmp579:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp580:
; %bb.169:
Ltmp581:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp582:
; %bb.170:
Ltmp583:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp584:
; %bb.171:
Ltmp585:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp586:
; %bb.172:
Ltmp587:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp588:
; %bb.173:
Ltmp589:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp590:
; %bb.174:
Ltmp591:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp592:
; %bb.175:
Ltmp593:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp594:
; %bb.176:
Ltmp595:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp596:
; %bb.177:
Ltmp597:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp598:
; %bb.178:
Ltmp599:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp600:
; %bb.179:
Ltmp601:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp602:
; %bb.180:
Ltmp603:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp604:
; %bb.181:
Ltmp605:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp606:
; %bb.182:
Ltmp607:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp608:
; %bb.183:
Ltmp609:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp610:
; %bb.184:
Ltmp611:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp612:
; %bb.185:
Ltmp613:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp614:
; %bb.186:
	ldur	x8, [x29, #-120]
Lloh741:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh742:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh743:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB17_188
; %bb.187:
	mov	x0, x19
	add	sp, sp, #1152
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp730
	brk	#0xc471
Ltmp730:
	b	_objc_autoreleaseReturnValue
LBB17_188:
	bl	___stack_chk_fail
LBB17_189:
Ltmp490:
	b	LBB17_196
LBB17_190:
Ltmp487:
	b	LBB17_196
LBB17_191:
Ltmp328:
	cmp	w1, #1
	b.ne	LBB17_199
; %bb.192:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB17_79
LBB17_193:
Ltmp497:
	cmp	w1, #1
	b.ne	LBB17_196
; %bb.194:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w22, #1                         ; =0x1
	b	LBB17_127
LBB17_195:
Ltmp526:
LBB17_196:
	cmp	w1, #1
	b.ne	LBB17_199
; %bb.197:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh744:
	adrp	x25, ___NSDictionary0__struct@GOTPAGE
Lloh745:
	ldr	x25, [x25, ___NSDictionary0__struct@GOTPAGEOFF]
	b	LBB17_153
LBB17_198:
Ltmp615:
LBB17_199:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpLdrGotLdr	Lloh458, Lloh459, Lloh460
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpAdd	Lloh469, Lloh470
	.loh AdrpAdrp	Lloh471, Lloh473
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpAdd	Lloh479, Lloh480
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpAdrp	Lloh476, Lloh477
	.loh AdrpLdr	Lloh474, Lloh475
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpAdrp	Lloh493, Lloh495
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpAdrp	Lloh491, Lloh493
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdrp	Lloh487, Lloh489
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpAdrp	Lloh485, Lloh487
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpAdrp	Lloh483, Lloh485
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpAdd	Lloh499, Lloh500
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpAdd	Lloh503, Lloh504
	.loh AdrpAdd	Lloh505, Lloh506
	.loh AdrpAdd	Lloh507, Lloh508
	.loh AdrpAdd	Lloh509, Lloh510
	.loh AdrpAdd	Lloh511, Lloh512
	.loh AdrpAdd	Lloh513, Lloh514
	.loh AdrpAdd	Lloh515, Lloh516
	.loh AdrpAdd	Lloh517, Lloh518
	.loh AdrpAdd	Lloh519, Lloh520
	.loh AdrpAdd	Lloh521, Lloh522
	.loh AdrpAdd	Lloh523, Lloh524
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpAdrp	Lloh527, Lloh528
	.loh AdrpAdd	Lloh525, Lloh526
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpAdd	Lloh532, Lloh533
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpAdrp	Lloh536, Lloh538
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpAdd	Lloh534, Lloh535
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpAdrp	Lloh556, Lloh558
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpAdd	Lloh550, Lloh551
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpAdd	Lloh546, Lloh547
	.loh AdrpAdd	Lloh544, Lloh545
	.loh AdrpAdd	Lloh542, Lloh543
	.loh AdrpAdd	Lloh540, Lloh541
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpAdd	Lloh560, Lloh561
	.loh AdrpLdr	Lloh566, Lloh567
	.loh AdrpAdd	Lloh564, Lloh565
	.loh AdrpLdr	Lloh570, Lloh571
	.loh AdrpAdd	Lloh568, Lloh569
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpAdd	Lloh574, Lloh575
	.loh AdrpAdd	Lloh572, Lloh573
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpAdd	Lloh578, Lloh579
	.loh AdrpLdr	Lloh584, Lloh585
	.loh AdrpAdd	Lloh582, Lloh583
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpAdd	Lloh586, Lloh587
	.loh AdrpLdr	Lloh592, Lloh593
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpLdr	Lloh596, Lloh597
	.loh AdrpAdd	Lloh594, Lloh595
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpAdrp	Lloh598, Lloh600
	.loh AdrpLdr	Lloh598, Lloh599
	.loh AdrpLdr	Lloh606, Lloh607
	.loh AdrpAdrp	Lloh604, Lloh606
	.loh AdrpLdr	Lloh604, Lloh605
	.loh AdrpAdd	Lloh602, Lloh603
	.loh AdrpLdr	Lloh610, Lloh611
	.loh AdrpAdd	Lloh608, Lloh609
	.loh AdrpLdr	Lloh614, Lloh615
	.loh AdrpAdd	Lloh612, Lloh613
	.loh AdrpLdr	Lloh620, Lloh621
	.loh AdrpAdrp	Lloh618, Lloh620
	.loh AdrpLdr	Lloh618, Lloh619
	.loh AdrpAdd	Lloh616, Lloh617
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpAdd	Lloh622, Lloh623
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpAdd	Lloh628, Lloh629
	.loh AdrpAdd	Lloh636, Lloh637
	.loh AdrpAdd	Lloh634, Lloh635
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpAdd	Lloh630, Lloh631
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpAdd	Lloh638, Lloh639
	.loh AdrpAdd	Lloh642, Lloh643
	.loh AdrpAdd	Lloh644, Lloh645
	.loh AdrpLdr	Lloh648, Lloh649
	.loh AdrpAdd	Lloh646, Lloh647
	.loh AdrpLdr	Lloh652, Lloh653
	.loh AdrpAdd	Lloh650, Lloh651
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpAdd	Lloh654, Lloh655
	.loh AdrpLdr	Lloh660, Lloh661
	.loh AdrpAdd	Lloh658, Lloh659
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpAdd	Lloh662, Lloh663
	.loh AdrpAdd	Lloh666, Lloh667
	.loh AdrpAdd	Lloh668, Lloh669
	.loh AdrpAdd	Lloh670, Lloh671
	.loh AdrpAdd	Lloh672, Lloh673
	.loh AdrpLdr	Lloh674, Lloh675
	.loh AdrpLdrGot	Lloh678, Lloh679
	.loh AdrpAdd	Lloh676, Lloh677
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpAdd	Lloh684, Lloh685
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpAdd	Lloh692, Lloh693
	.loh AdrpLdr	Lloh690, Lloh691
	.loh AdrpAdd	Lloh703, Lloh704
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpAdrp	Lloh696, Lloh697
	.loh AdrpAdd	Lloh694, Lloh695
	.loh AdrpAdd	Lloh705, Lloh706
	.loh AdrpAdd	Lloh707, Lloh708
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdd	Lloh717, Lloh718
	.loh AdrpLdr	Lloh721, Lloh722
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpLdr	Lloh727, Lloh728
	.loh AdrpAdrp	Lloh725, Lloh727
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpAdd	Lloh731, Lloh732
	.loh AdrpLdr	Lloh735, Lloh736
	.loh AdrpAdd	Lloh733, Lloh734
	.loh AdrpLdr	Lloh737, Lloh738
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpLdrGotLdr	Lloh741, Lloh742, Lloh743
	.loh AdrpLdrGot	Lloh744, Lloh745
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
	.uleb128 Ltmp484-Ltmp329                ;   Call between Ltmp329 and Ltmp484
	.uleb128 Ltmp615-Lfunc_begin9           ;     jumps to Ltmp615
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp485-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp486-Ltmp485                ;   Call between Ltmp485 and Ltmp486
	.uleb128 Ltmp487-Lfunc_begin9           ;     jumps to Ltmp487
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp488-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp489-Ltmp488                ;   Call between Ltmp488 and Ltmp489
	.uleb128 Ltmp490-Lfunc_begin9           ;     jumps to Ltmp490
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp489-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp491-Ltmp489                ;   Call between Ltmp489 and Ltmp491
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp491-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp496-Ltmp491                ;   Call between Ltmp491 and Ltmp496
	.uleb128 Ltmp497-Lfunc_begin9           ;     jumps to Ltmp497
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp498-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp499-Ltmp498                ;   Call between Ltmp498 and Ltmp499
	.uleb128 Ltmp615-Lfunc_begin9           ;     jumps to Ltmp615
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp500-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp525-Ltmp500                ;   Call between Ltmp500 and Ltmp525
	.uleb128 Ltmp526-Lfunc_begin9           ;     jumps to Ltmp526
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp527-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Ltmp614-Ltmp527                ;   Call between Ltmp527 and Ltmp614
	.uleb128 Ltmp615-Lfunc_begin9           ;     jumps to Ltmp615
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp614-Lfunc_begin9           ; >> Call Site 11 <<
	.uleb128 Lfunc_end9-Ltmp614             ;   Call between Ltmp614 and Lfunc_end9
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
Ltmp731:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp731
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
Lloh746:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh747:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh749:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB18_2
; %bb.1:
	str	x19, [sp]
Lloh750:
	adrp	x0, l__unnamed_cfstring_.226@PAGE
Lloh751:
	add	x0, x0, l__unnamed_cfstring_.226@PAGEOFF
	bl	_rl_log
LBB18_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp732
	brk	#0xc471
Ltmp732:
	b	_objc_release
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpLdr	Lloh746, Lloh747
	.loh AdrpAdd	Lloh750, Lloh751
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
Lloh752:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh753:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh754:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh755:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.227@PAGE
Lloh756:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.227@PAGEOFF]
Lloh757:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh758:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
Ltmp616:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp617:
; %bb.1:
Ltmp618:
	mov	x19, x0
Lloh759:
	adrp	x0, l__unnamed_cfstring_.232@PAGE
Lloh760:
	add	x0, x0, l__unnamed_cfstring_.232@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp619:
; %bb.2:
Ltmp620:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp621:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.242@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB19_26
; %bb.4:
Ltmp623:
Lloh761:
	adrp	x0, l__unnamed_cfstring_.232@PAGE
Lloh762:
	add	x0, x0, l__unnamed_cfstring_.232@PAGEOFF
	bl	_NSSelectorFromString
Ltmp624:
; %bb.5:
	mov	x2, x0
Lloh763:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh764:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
Ltmp625:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp626:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
Ltmp628:
Lloh765:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh766:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp629:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB19_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh767:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh768:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.243@PAGE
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
Ltmp631:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp632:
LBB19_12:                               ;   in Loop: Header=BB19_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp634:
	bl	_NSSelectorFromString
Ltmp635:
; %bb.13:                               ;   in Loop: Header=BB19_10 Depth=2
	cbz	x28, LBB19_21
; %bb.14:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp636:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp637:
; %bb.15:                               ;   in Loop: Header=BB19_10 Depth=2
	tbz	w0, #0, LBB19_21
; %bb.16:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp639:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp640:
; %bb.17:                               ;   in Loop: Header=BB19_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.243@PAGEOFF]
Ltmp641:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp642:
; %bb.18:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp643:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp644:
; %bb.19:                               ;   in Loop: Header=BB19_10 Depth=2
	tbnz	w0, #0, LBB19_50
; %bb.20:                               ;   in Loop: Header=BB19_10 Depth=2
Ltmp646:
	mov	x0, x21
	bl	_objc_release
Ltmp647:
LBB19_21:                               ;   in Loop: Header=BB19_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB19_10
; %bb.22:                               ;   in Loop: Header=BB19_9 Depth=1
Ltmp648:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp649:
; %bb.23:                               ;   in Loop: Header=BB19_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB19_9
LBB19_24:
Ltmp651:
	mov	x0, x28
	bl	_objc_release
Ltmp652:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB19_26:
Ltmp653:
Lloh769:
	adrp	x0, l__unnamed_cfstring_.246@PAGE
Lloh770:
	add	x0, x0, l__unnamed_cfstring_.246@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp654:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh771:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.248@PAGE
Lloh772:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.248@PAGEOFF]
Ltmp656:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp657:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
Ltmp658:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp659:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB19_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.243@PAGE
LBB19_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB19_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh773:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.250@PAGE
Lloh774:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
LBB19_32:                               ;   Parent Loop BB19_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB19_34
; %bb.33:                               ;   in Loop: Header=BB19_32 Depth=2
Ltmp661:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp662:
LBB19_34:                               ;   in Loop: Header=BB19_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.243@PAGEOFF]
Ltmp663:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp664:
; %bb.35:                               ;   in Loop: Header=BB19_32 Depth=2
Ltmp665:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp666:
; %bb.36:                               ;   in Loop: Header=BB19_32 Depth=2
	tbz	w0, #0, LBB19_45
; %bb.37:                               ;   in Loop: Header=BB19_32 Depth=2
	cbz	x22, LBB19_40
; %bb.38:                               ;   in Loop: Header=BB19_32 Depth=2
Ltmp668:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp669:
; %bb.39:                               ;   in Loop: Header=BB19_32 Depth=2
	mov	x27, x0
	b	LBB19_41
LBB19_40:                               ;   in Loop: Header=BB19_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB19_41:                               ;   in Loop: Header=BB19_32 Depth=2
Ltmp670:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp671:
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
Ltmp673:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp674:
; %bb.44:                               ;   in Loop: Header=BB19_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB19_45:                               ;   in Loop: Header=BB19_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB19_32
; %bb.46:                               ;   in Loop: Header=BB19_31 Depth=1
Ltmp675:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp676:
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
Ltmp678:
	mov	x0, x28
	bl	_objc_release
Ltmp679:
; %bb.51:
Ltmp680:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp681:
LBB19_52:
	ldur	x8, [x29, #-96]
Lloh775:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh776:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh777:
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
	tbz	x16, #62, Ltmp733
	brk	#0xc471
Ltmp733:
	b	_objc_autoreleaseReturnValue
LBB19_54:
	bl	___stack_chk_fail
LBB19_55:
Ltmp630:
	b	LBB19_69
LBB19_56:
Ltmp655:
	b	LBB19_69
LBB19_57:
Ltmp650:
	b	LBB19_69
LBB19_58:
Ltmp627:
	b	LBB19_69
LBB19_59:
Ltmp660:
	b	LBB19_69
LBB19_60:
Ltmp622:
	b	LBB19_69
LBB19_61:
Ltmp677:
	b	LBB19_69
LBB19_62:
Ltmp633:
	b	LBB19_69
LBB19_63:
Ltmp645:
	b	LBB19_69
LBB19_64:
Ltmp638:
	b	LBB19_69
LBB19_65:
Ltmp682:
LBB19_66:
	bl	__Unwind_Resume
LBB19_67:
Ltmp672:
	b	LBB19_69
LBB19_68:
Ltmp667:
LBB19_69:
	cmp	w1, #1
	b.ne	LBB19_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB19_52
	.loh AdrpLdr	Lloh757, Lloh758
	.loh AdrpAdrp	Lloh755, Lloh757
	.loh AdrpLdr	Lloh755, Lloh756
	.loh AdrpLdrGotLdr	Lloh752, Lloh753, Lloh754
	.loh AdrpAdd	Lloh759, Lloh760
	.loh AdrpAdd	Lloh761, Lloh762
	.loh AdrpLdr	Lloh763, Lloh764
	.loh AdrpAdd	Lloh765, Lloh766
	.loh AdrpAdd	Lloh767, Lloh768
	.loh AdrpAdd	Lloh769, Lloh770
	.loh AdrpLdr	Lloh771, Lloh772
	.loh AdrpLdr	Lloh773, Lloh774
	.loh AdrpLdrGotLdr	Lloh775, Lloh776, Lloh777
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
	.uleb128 Ltmp616-Lfunc_begin10          ; >> Call Site 1 <<
	.uleb128 Ltmp621-Ltmp616                ;   Call between Ltmp616 and Ltmp621
	.uleb128 Ltmp622-Lfunc_begin10          ;     jumps to Ltmp622
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp623-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp626-Ltmp623                ;   Call between Ltmp623 and Ltmp626
	.uleb128 Ltmp627-Lfunc_begin10          ;     jumps to Ltmp627
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp628-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp629-Ltmp628                ;   Call between Ltmp628 and Ltmp629
	.uleb128 Ltmp630-Lfunc_begin10          ;     jumps to Ltmp630
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp631-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp632-Ltmp631                ;   Call between Ltmp631 and Ltmp632
	.uleb128 Ltmp633-Lfunc_begin10          ;     jumps to Ltmp633
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp634-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp637-Ltmp634                ;   Call between Ltmp634 and Ltmp637
	.uleb128 Ltmp638-Lfunc_begin10          ;     jumps to Ltmp638
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp639-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp644-Ltmp639                ;   Call between Ltmp639 and Ltmp644
	.uleb128 Ltmp645-Lfunc_begin10          ;     jumps to Ltmp645
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp646-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp647-Ltmp646                ;   Call between Ltmp646 and Ltmp647
	.uleb128 Ltmp682-Lfunc_begin10          ;     jumps to Ltmp682
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp648-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp649-Ltmp648                ;   Call between Ltmp648 and Ltmp649
	.uleb128 Ltmp650-Lfunc_begin10          ;     jumps to Ltmp650
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp651-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp652-Ltmp651                ;   Call between Ltmp651 and Ltmp652
	.uleb128 Ltmp682-Lfunc_begin10          ;     jumps to Ltmp682
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp653-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp654-Ltmp653                ;   Call between Ltmp653 and Ltmp654
	.uleb128 Ltmp655-Lfunc_begin10          ;     jumps to Ltmp655
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp656-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp659-Ltmp656                ;   Call between Ltmp656 and Ltmp659
	.uleb128 Ltmp660-Lfunc_begin10          ;     jumps to Ltmp660
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp661-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Ltmp666-Ltmp661                ;   Call between Ltmp661 and Ltmp666
	.uleb128 Ltmp667-Lfunc_begin10          ;     jumps to Ltmp667
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp668-Lfunc_begin10          ; >> Call Site 13 <<
	.uleb128 Ltmp671-Ltmp668                ;   Call between Ltmp668 and Ltmp671
	.uleb128 Ltmp672-Lfunc_begin10          ;     jumps to Ltmp672
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp671-Lfunc_begin10          ; >> Call Site 14 <<
	.uleb128 Ltmp673-Ltmp671                ;   Call between Ltmp671 and Ltmp673
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp673-Lfunc_begin10          ; >> Call Site 15 <<
	.uleb128 Ltmp674-Ltmp673                ;   Call between Ltmp673 and Ltmp674
	.uleb128 Ltmp682-Lfunc_begin10          ;     jumps to Ltmp682
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp675-Lfunc_begin10          ; >> Call Site 16 <<
	.uleb128 Ltmp676-Ltmp675                ;   Call between Ltmp675 and Ltmp676
	.uleb128 Ltmp677-Lfunc_begin10          ;     jumps to Ltmp677
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp678-Lfunc_begin10          ; >> Call Site 17 <<
	.uleb128 Ltmp681-Ltmp678                ;   Call between Ltmp678 and Ltmp681
	.uleb128 Ltmp682-Lfunc_begin10          ;     jumps to Ltmp682
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp681-Lfunc_begin10          ; >> Call Site 18 <<
	.uleb128 Lfunc_end10-Ltmp681            ;   Call between Ltmp681 and Lfunc_end10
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
Ltmp734:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp734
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
Lloh778:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh779:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh780:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB20_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB20_17
; %bb.2:
Lloh781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.212@PAGE
Lloh782:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.212@PAGEOFF]
Ltmp683:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp684:
LBB20_3:
Lloh783:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.264@PAGE
Lloh784:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.264@PAGEOFF]
Ltmp686:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp687:
; %bb.4:
	mov	x21, x0
LBB20_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh785:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.242@PAGE
Lloh786:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
Ltmp689:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp690:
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
Ltmp691:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp692:
LBB20_11:                               ;   in Loop: Header=BB20_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp693:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp694:
; %bb.12:                               ;   in Loop: Header=BB20_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB20_9
; %bb.13:                               ;   in Loop: Header=BB20_8 Depth=1
Ltmp695:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp696:
; %bb.14:                               ;   in Loop: Header=BB20_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB20_8
LBB20_15:
Ltmp697:
	mov	x0, x21
	bl	_objc_release
Ltmp698:
; %bb.16:
Ltmp699:
	mov	x0, x21
	bl	_objc_release
Ltmp700:
LBB20_17:
Ltmp701:
	mov	x0, x19
	bl	_objc_release
Ltmp702:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh787:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh788:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh789:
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
Ltmp688:
	cmp	w1, #1
	b.ne	LBB20_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB20_5
LBB20_23:
Ltmp685:
	cbz	w1, LBB20_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB20_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB20_3
LBB20_26:
Ltmp703:
LBB20_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh778, Lloh779, Lloh780
	.loh AdrpLdr	Lloh781, Lloh782
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpLdrGotLdr	Lloh787, Lloh788, Lloh789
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
	.uleb128 Ltmp683-Lfunc_begin11          ;   Call between Lfunc_begin11 and Ltmp683
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp683-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp684-Ltmp683                ;   Call between Ltmp683 and Ltmp684
	.uleb128 Ltmp685-Lfunc_begin11          ;     jumps to Ltmp685
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp686-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp687-Ltmp686                ;   Call between Ltmp686 and Ltmp687
	.uleb128 Ltmp688-Lfunc_begin11          ;     jumps to Ltmp688
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp687-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp689-Ltmp687                ;   Call between Ltmp687 and Ltmp689
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp689-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp702-Ltmp689                ;   Call between Ltmp689 and Ltmp702
	.uleb128 Ltmp703-Lfunc_begin11          ;     jumps to Ltmp703
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp702-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Lfunc_end11-Ltmp702            ;   Call between Ltmp702 and Lfunc_end11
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
Ltmp735:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp735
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
Lloh790:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh791:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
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
Lloh792:
	adrp	x8, _gBounds.0@PAGE
Lloh793:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh794:
	adrp	x8, _gBounds.1@PAGE
Lloh795:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp704:
	bl	_CGRectGetMidX
Ltmp705:
; %bb.4:
	mov.16b	v8, v0
	b	LBB21_7
LBB21_5:
Lloh796:
	adrp	x8, l__unnamed_cfstring_.279@PAGE
Lloh797:
	add	x8, x8, l__unnamed_cfstring_.279@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB21_17
LBB21_6:
Lloh798:
	adrp	x8, lCPI21_0@PAGE
Lloh799:
	ldr	d8, [x8, lCPI21_0@PAGEOFF]
LBB21_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB21_10
; %bb.8:
Lloh800:
	adrp	x8, _gBounds.0@PAGE
Lloh801:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh802:
	adrp	x8, _gBounds.1@PAGE
Lloh803:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp707:
	bl	_CGRectGetMidY
Ltmp708:
; %bb.9:
	mov.16b	v1, v0
	b	LBB21_11
LBB21_10:
Lloh804:
	adrp	x8, lCPI21_1@PAGE
Lloh805:
	ldr	d1, [x8, lCPI21_1@PAGEOFF]
LBB21_11:
Lloh806:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.280@PAGE
Lloh807:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.280@PAGEOFF]
Ltmp709:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp710:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB21_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh808:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh809:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh810:
	adrp	x9, l_.str.290@PAGE
Lloh811:
	add	x9, x9, l_.str.290@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh812:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh813:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	str	x9, [sp]
Lloh814:
	adrp	x2, l__unnamed_cfstring_.289@PAGE
Lloh815:
	add	x2, x2, l__unnamed_cfstring_.289@PAGEOFF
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
Lloh816:
	adrp	x8, l__unnamed_cfstring_.286@PAGE
Lloh817:
	add	x8, x8, l__unnamed_cfstring_.286@PAGEOFF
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
Ltmp706:
	b	LBB21_20
LBB21_19:
Ltmp711:
LBB21_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB21_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh818:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh819:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh820:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh821:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
Ltmp712:
	str	x23, [sp]
Lloh822:
	adrp	x2, l__unnamed_cfstring_.283@PAGE
Lloh823:
	add	x2, x2, l__unnamed_cfstring_.283@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp713:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB21_15
LBB21_23:
Ltmp714:
	mov	x23, x0
	bl	_objc_end_catch
LBB21_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh790, Lloh791
	.loh AdrpLdr	Lloh794, Lloh795
	.loh AdrpAdrp	Lloh792, Lloh794
	.loh AdrpLdr	Lloh792, Lloh793
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpLdr	Lloh802, Lloh803
	.loh AdrpAdrp	Lloh800, Lloh802
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpLdr	Lloh804, Lloh805
	.loh AdrpLdr	Lloh806, Lloh807
	.loh AdrpAdd	Lloh814, Lloh815
	.loh AdrpLdr	Lloh812, Lloh813
	.loh AdrpAdd	Lloh810, Lloh811
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpAdd	Lloh816, Lloh817
	.loh AdrpAdd	Lloh822, Lloh823
	.loh AdrpLdr	Lloh820, Lloh821
	.loh AdrpAdrp	Lloh818, Lloh820
	.loh AdrpLdr	Lloh818, Lloh819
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
	.uleb128 Ltmp704-Lfunc_begin12          ;   Call between Lfunc_begin12 and Ltmp704
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp704-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp705-Ltmp704                ;   Call between Ltmp704 and Ltmp705
	.uleb128 Ltmp706-Lfunc_begin12          ;     jumps to Ltmp706
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp707-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp710-Ltmp707                ;   Call between Ltmp707 and Ltmp710
	.uleb128 Ltmp711-Lfunc_begin12          ;     jumps to Ltmp711
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp710-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp712-Ltmp710                ;   Call between Ltmp710 and Ltmp712
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp712-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp713-Ltmp712                ;   Call between Ltmp712 and Ltmp713
	.uleb128 Ltmp714-Lfunc_begin12          ;     jumps to Ltmp714
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp713-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Lfunc_end12-Ltmp713            ;   Call between Ltmp713 and Lfunc_end12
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
Ltmp736:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp736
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

.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

.zerofill __DATA,__bss,_gShown,1,0      ; @gShown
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
.zerofill __DATA,__bss,_gPushes,8,3     ; @gPushes
.zerofill __DATA,__bss,_gDropped,8,3    ; @gDropped
.zerofill __DATA,__bss,_gSendEwmaMs,8,3 ; @gSendEwmaMs
.zerofill __DATA,__bss,_gLastBytes,8,3  ; @gLastBytes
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

	.section	__TEXT,__cstring,cstring_literals
l_.str.26:                              ; @.str.26
	.asciz	"scene too large (%lu bytes > %u)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.27
l__unnamed_cfstring_.27:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.26
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__TEXT,__cstring,cstring_literals
l_.str.31:                              ; @.str.31
	.asciz	"dropped: renderer backpressure"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.32
l__unnamed_cfstring_.32:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.31
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.34:                              ; @.str.34
	.asciz	"window.__frame(%@);"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.35
l__unnamed_cfstring_.35:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.34
	.quad	19                              ; 0x13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"evaluateJavaScript:completionHandler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

	.section	__TEXT,__cstring,cstring_literals
l_.str.39:                              ; @.str.39
	.asciz	"evaluateJavaScript: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.40
l__unnamed_cfstring_.40:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.39
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.42:                              ; @.str.42
	.asciz	"HTML too large (max 512 KiB)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.43
l__unnamed_cfstring_.43:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.42
	.quad	28                              ; 0x1c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"loadHTMLString:baseURL:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

.zerofill __DATA,__bss,_gTitleSeen,1,0  ; @gTitleSeen
.zerofill __DATA,__bss,_gTitleReady,1,0 ; @gTitleReady
.zerofill __DATA,__bss,_gTitleLast,8,3  ; @gTitleLast
.zerofill __DATA,__bss,_gLastTitleChange,8,3 ; @gLastTitleChange
	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"loadHTMLString: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.48
l__unnamed_cfstring_.48:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.47
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.asciz	"script too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.51
l__unnamed_cfstring_.51:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.50
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.52:               ; @OBJC_METH_VAR_NAME_.52
	.asciz	"title"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.53
_OBJC_SELECTOR_REFERENCES_.53:
	.quad	l_OBJC_METH_VAR_NAME_.52

	.section	__TEXT,__cstring,cstring_literals
l_.str.55:                              ; @.str.55
	.asciz	"deviceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.56
l__unnamed_cfstring_.56:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.55
	.quad	17                              ; 0x11

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.57"
_OBJC_CLASSLIST_REFERENCES_$_.57:
	.quad	_OBJC_CLASS_$_NSNumber

.zerofill __DATA,__bss,_gDevOrientRaw,4,2 ; @gDevOrientRaw
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.58:               ; @OBJC_METH_VAR_NAME_.58
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.59
_OBJC_SELECTOR_REFERENCES_.59:
	.quad	l_OBJC_METH_VAR_NAME_.58

	.section	__TEXT,__cstring,cstring_literals
l_.str.61:                              ; @.str.61
	.asciz	"statusBarOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.62
l__unnamed_cfstring_.62:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.61
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gStatusBarOrientRaw,4,2 ; @gStatusBarOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.64:                              ; @.str.64
	.asciz	"sceneOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.65
l__unnamed_cfstring_.65:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.64
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gSceneOrientRaw,4,2 ; @gSceneOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.67:                              ; @.str.67
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.68
l__unnamed_cfstring_.68:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.67
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_gActiveOrientRaw,4,2 ; @gActiveOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.70:                              ; @.str.70
	.asciz	"fbsOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.71
l__unnamed_cfstring_.71:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.70
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gFbsOrientRaw,4,2 ; @gFbsOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.73:                              ; @.str.73
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.74
l__unnamed_cfstring_.74:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.73
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.76:                              ; @.str.76
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.77
l__unnamed_cfstring_.77:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.76
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__cstring,cstring_literals
l_.str.84:                              ; @.str.84
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.85
l__unnamed_cfstring_.85:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.84
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.87:                              ; @.str.87
	.asciz	"logicalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.88
l__unnamed_cfstring_.88:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.87
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.90:                              ; @.str.90
	.asciz	"logicalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.91
l__unnamed_cfstring_.91:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.90
	.quad	13                              ; 0xd

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.92"
_OBJC_CLASSLIST_REFERENCES_$_.92:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.93:               ; @OBJC_METH_VAR_NAME_.93
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.94
_OBJC_SELECTOR_REFERENCES_.94:
	.quad	l_OBJC_METH_VAR_NAME_.93

	.section	__TEXT,__cstring,cstring_literals
l_.str.96:                              ; @.str.96
	.asciz	"shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.97
l__unnamed_cfstring_.97:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.96
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.102:                             ; @.str.102
	.asciz	"titleSeen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.103
l__unnamed_cfstring_.103:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.102
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.105:                             ; @.str.105
	.asciz	"htmlMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.106
l__unnamed_cfstring_.106:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.105
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.108:                             ; @.str.108
	.asciz	"custom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.109
l__unnamed_cfstring_.109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.108
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"default"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"title"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.120:                             ; @.str.120
	.asciz	"fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.121
l__unnamed_cfstring_.121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.120
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.123:                             ; @.str.123
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.124
l__unnamed_cfstring_.124:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.123
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.126:                             ; @.str.126
	.asciz	"ops"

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
	.asciz	"renderRotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.132:                             ; @.str.132
	.asciz	"viewport"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.133
l__unnamed_cfstring_.133:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.132
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"innerWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gViewW,8,3      ; @gViewW
	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.asciz	"innerHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.139
l__unnamed_cfstring_.139:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.138
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gViewH,8,3      ; @gViewH
	.section	__TEXT,__cstring,cstring_literals
l_.str.141:                             ; @.str.141
	.asciz	"dpr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDpr,8,3        ; @gDpr
	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"visualViewportOffsetTop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	23                              ; 0x17

.zerofill __DATA,__bss,_gOffTop,8,3     ; @gOffTop
	.section	__TEXT,__cstring,cstring_literals
l_.str.147:                             ; @.str.147
	.asciz	"visualViewportOffsetLeft"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.148
l__unnamed_cfstring_.148:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.147
	.quad	24                              ; 0x18

.zerofill __DATA,__bss,_gOffLeft,8,3    ; @gOffLeft
	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"visualViewportHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gVH,8,3         ; @gVH
	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"pushes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.159
l__unnamed_cfstring_.159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.158
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.161:                             ; @.str.161
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.162
l__unnamed_cfstring_.162:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.161
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"last_scene_bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.166:              ; @OBJC_METH_VAR_NAME_.166
	.asciz	"numberWithLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.167
_OBJC_SELECTOR_REFERENCES_.167:
	.quad	l_OBJC_METH_VAR_NAME_.166

	.section	__TEXT,__cstring,cstring_literals
l_.str.169:                             ; @.str.169
	.asciz	"title_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.170
l__unnamed_cfstring_.170:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.169
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.171:                             ; @.str.171
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.171
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.177
l__unnamed_cfstring_.177:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.176
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.179:                             ; @.str.179
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.180
l__unnamed_cfstring_.180:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.179
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gWinRemoteClass,8,3 ; @gWinRemoteClass
.zerofill __DATA,__bss,_gWinHitTestTarget,8,3 ; @gWinHitTestTarget
.zerofill __DATA,__bss,_gWinIsPassive,1,0 ; @gWinIsPassive
.zerofill __DATA,__bss,_gWinForcedHitTestNil,1,0 ; @gWinForcedHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"AXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.186
l__unnamed_cfstring_.186:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.185
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.187:              ; @OBJC_METH_VAR_NAME_.187
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.188
_OBJC_SELECTOR_REFERENCES_.188:
	.quad	l_OBJC_METH_VAR_NAME_.187

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.189:              ; @OBJC_METH_VAR_NAME_.189
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.190
_OBJC_SELECTOR_REFERENCES_.190:
	.quad	l_OBJC_METH_VAR_NAME_.189

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.191"
_OBJC_CLASSLIST_REFERENCES_$_.191:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.195
_OBJC_SELECTOR_REFERENCES_.195:
	.quad	l_OBJC_METH_VAR_NAME_.194

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.197
_OBJC_SELECTOR_REFERENCES_.197:
	.quad	l_OBJC_METH_VAR_NAME_.196

	.section	__TEXT,__cstring,cstring_literals
l_.str.199:                             ; @.str.199
	.asciz	"[scriptcanvas] AXUIPassiveWindow creation failed: %@; using ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.200
l__unnamed_cfstring_.200:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.199
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.201"
_OBJC_CLASSLIST_REFERENCES_$_.201:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.202"
_OBJC_CLASSLIST_REFERENCES_$_.202:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.203:              ; @OBJC_METH_VAR_NAME_.203
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.204
_OBJC_SELECTOR_REFERENCES_.204:
	.quad	l_OBJC_METH_VAR_NAME_.203

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.205:              ; @OBJC_METH_VAR_NAME_.205
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.206
_OBJC_SELECTOR_REFERENCES_.206:
	.quad	l_OBJC_METH_VAR_NAME_.205

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.207:              ; @OBJC_METH_VAR_NAME_.207
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.208
_OBJC_SELECTOR_REFERENCES_.208:
	.quad	l_OBJC_METH_VAR_NAME_.207

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.209:              ; @OBJC_METH_VAR_NAME_.209
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.210
_OBJC_SELECTOR_REFERENCES_.210:
	.quad	l_OBJC_METH_VAR_NAME_.209

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.211:              ; @OBJC_METH_VAR_NAME_.211
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.212
_OBJC_SELECTOR_REFERENCES_.212:
	.quad	l_OBJC_METH_VAR_NAME_.211

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.213"
_OBJC_CLASSLIST_REFERENCES_$_.213:
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"overlay root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.218
_OBJC_SELECTOR_REFERENCES_.218:
	.quad	l_OBJC_METH_VAR_NAME_.217

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.220
_OBJC_SELECTOR_REFERENCES_.220:
	.quad	l_OBJC_METH_VAR_NAME_.219

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__TEXT,__cstring,cstring_literals
l_.str.222:                             ; @.str.222
	.asciz	"overlay window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.223
l__unnamed_cfstring_.223:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.222
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.225:                             ; @.str.225
	.asciz	"[scriptcanvas] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.226
l__unnamed_cfstring_.226:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.225
	.quad	24                              ; 0x18

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.227"
_OBJC_CLASSLIST_REFERENCES_$_.227:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.228:              ; @OBJC_METH_VAR_NAME_.228
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.229
_OBJC_SELECTOR_REFERENCES_.229:
	.quad	l_OBJC_METH_VAR_NAME_.228

	.section	__TEXT,__cstring,cstring_literals
l_.str.231:                             ; @.str.231
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.232
l__unnamed_cfstring_.232:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.231
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.233:              ; @OBJC_METH_VAR_NAME_.233
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.234
_OBJC_SELECTOR_REFERENCES_.234:
	.quad	l_OBJC_METH_VAR_NAME_.233

	.section	__TEXT,__cstring,cstring_literals
l_.str.236:                             ; @.str.236
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.237
l__unnamed_cfstring_.237:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.236
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.237
	.quad	l__unnamed_cfstring_.240

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.242
_OBJC_SELECTOR_REFERENCES_.242:
	.quad	l_OBJC_METH_VAR_NAME_.241

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.243"
_OBJC_CLASSLIST_REFERENCES_$_.243:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.245:                             ; @.str.245
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.247:              ; @OBJC_METH_VAR_NAME_.247
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.248
_OBJC_SELECTOR_REFERENCES_.248:
	.quad	l_OBJC_METH_VAR_NAME_.247

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.249:              ; @OBJC_METH_VAR_NAME_.249
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.250
_OBJC_SELECTOR_REFERENCES_.250:
	.quad	l_OBJC_METH_VAR_NAME_.249

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.251:              ; @OBJC_METH_VAR_NAME_.251
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.252
_OBJC_SELECTOR_REFERENCES_.252:
	.quad	l_OBJC_METH_VAR_NAME_.251

	.section	__TEXT,__cstring,cstring_literals
l_.str.253:                             ; @.str.253
	.asciz	"object_getClass"

l_.str.254:                             ; @.str.254
	.asciz	"sched_yield"

l_.str.255:                             ; @.str.255
	.asciz	"hitTest:withEvent:"

l_.str.256:                             ; @.str.256
	.asciz	"pointInside:withEvent:"

l_.str.257:                             ; @.str.257
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.258:                             ; @.str.258
	.asciz	"class_replaceMethod"

l_.str.259:                             ; @.str.259
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.261:                             ; @.str.261
	.asciz	"[scriptcanvas] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.262
l__unnamed_cfstring_.262:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.261
	.quad	104                             ; 0x68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.263:              ; @OBJC_METH_VAR_NAME_.263
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.264
_OBJC_SELECTOR_REFERENCES_.264:
	.quad	l_OBJC_METH_VAR_NAME_.263

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.265:                             ; @.str.265
	.asciz	"class_getName"

l_.str.266:                             ; @.str.266
	.asciz	"class_getInstanceMethod"

l_.str.267:                             ; @.str.267
	.asciz	"method_getImplementation"

l_.str.268:                             ; @.str.268
	.asciz	"UIWindow"

l_.str.269:                             ; @.str.269
	.asciz	"class_getInstanceVariable"

l_.str.270:                             ; @.str.270
	.asciz	"_ignoresHitTest"

l_.str.272:                             ; @.str.272
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.273
l__unnamed_cfstring_.273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.272
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.276
l__unnamed_cfstring_.276:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.275
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	9                               ; 0x9

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.280
_OBJC_SELECTOR_REFERENCES_.280:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.282:                             ; @.str.282
	.asciz	"probe-exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.283
l__unnamed_cfstring_.283:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.282
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.285:                             ; @.str.285
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.286
l__unnamed_cfstring_.286:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.285
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.288:                             ; @.str.288
	.asciz	"%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.289
l__unnamed_cfstring_.289:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.288
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"?"

l_.str.292:                             ; @.str.292
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.293
l__unnamed_cfstring_.293:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.292
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.295:                             ; @.str.295
	.asciz	"WKWebView"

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
	.asciz	"WKWebViewConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.299
l__unnamed_cfstring_.299:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.298
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.300:                             ; @.str.300
	.asciz	"dlopen"

l_.str.301:                             ; @.str.301
	.asciz	"/System/Library/Frameworks/WebKit.framework/WebKit"

l_.str.303:                             ; @.str.303
	.asciz	"[scriptcanvas] WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.304
l__unnamed_cfstring_.304:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.303
	.quad	105                             ; 0x69

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"yes"

l_.str.306:                             ; @.str.306
	.asciz	"no"

l_.str.308:                             ; @.str.308
	.asciz	"WKWebView is not available in SpringBoard (WebKit could not be loaded)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	70                              ; 0x46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.310:              ; @OBJC_METH_VAR_NAME_.310
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.311
_OBJC_SELECTOR_REFERENCES_.311:
	.quad	l_OBJC_METH_VAR_NAME_.310

	.section	__TEXT,__cstring,cstring_literals
l_.str.313:                             ; @.str.313
	.asciz	"WKWebViewConfiguration could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.314
l__unnamed_cfstring_.314:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.313
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.315:              ; @OBJC_METH_VAR_NAME_.315
	.asciz	"initWithFrame:configuration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.316
_OBJC_SELECTOR_REFERENCES_.316:
	.quad	l_OBJC_METH_VAR_NAME_.315

	.section	__TEXT,__cstring,cstring_literals
l_.str.318:                             ; @.str.318
	.asciz	"WKWebView -initWithFrame:configuration: returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.319
l__unnamed_cfstring_.319:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.318
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.320:              ; @OBJC_METH_VAR_NAME_.320
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.321
_OBJC_SELECTOR_REFERENCES_.321:
	.quad	l_OBJC_METH_VAR_NAME_.320

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.322:              ; @OBJC_METH_VAR_NAME_.322
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.323
_OBJC_SELECTOR_REFERENCES_.323:
	.quad	l_OBJC_METH_VAR_NAME_.322

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.324:              ; @OBJC_METH_VAR_NAME_.324
	.asciz	"setScrollEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.325
_OBJC_SELECTOR_REFERENCES_.325:
	.quad	l_OBJC_METH_VAR_NAME_.324

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.326:              ; @OBJC_METH_VAR_NAME_.326
	.asciz	"panGestureRecognizer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.327
_OBJC_SELECTOR_REFERENCES_.327:
	.quad	l_OBJC_METH_VAR_NAME_.326

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.328:              ; @OBJC_METH_VAR_NAME_.328
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.329
_OBJC_SELECTOR_REFERENCES_.329:
	.quad	l_OBJC_METH_VAR_NAME_.328

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.330:              ; @OBJC_METH_VAR_NAME_.330
	.asciz	"setBounces:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.331
_OBJC_SELECTOR_REFERENCES_.331:
	.quad	l_OBJC_METH_VAR_NAME_.330

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.332:              ; @OBJC_METH_VAR_NAME_.332
	.asciz	"setContentInsetAdjustmentBehavior:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.333
_OBJC_SELECTOR_REFERENCES_.333:
	.quad	l_OBJC_METH_VAR_NAME_.332

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.334:              ; @OBJC_METH_VAR_NAME_.334
	.asciz	"setContentInset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.335
_OBJC_SELECTOR_REFERENCES_.335:
	.quad	l_OBJC_METH_VAR_NAME_.334

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"setScrollIndicatorInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.337
_OBJC_SELECTOR_REFERENCES_.337:
	.quad	l_OBJC_METH_VAR_NAME_.336

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.338:              ; @OBJC_METH_VAR_NAME_.338
	.asciz	"setInsetsLayoutMarginsFromSafeArea:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.339
_OBJC_SELECTOR_REFERENCES_.339:
	.quad	l_OBJC_METH_VAR_NAME_.338

	.section	__TEXT,__cstring,cstring_literals
l_.str.341:                             ; @.str.341
	.asciz	"[scriptcanvas] scrollView setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.342
l__unnamed_cfstring_.342:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.341
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gWebViewRemote,8,3 ; @gWebViewRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.344:                             ; @.str.344
	.asciz	"[scriptcanvas] WKWebView created id=0x%llx bounds=%.0fx%.0f html=%s chars"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.345
l__unnamed_cfstring_.345:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.344
	.quad	73                              ; 0x49

	.section	__TEXT,__cstring,cstring_literals
l_.str.346:                             ; @.str.346
	.asciz	"custom"

l_.str.347:                             ; @.str.347
	.asciz	"default"

l_.str.349:                             ; @.str.349
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.350
l__unnamed_cfstring_.350:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.349
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.352
_OBJC_SELECTOR_REFERENCES_.352:
	.quad	l_OBJC_METH_VAR_NAME_.351

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.353"
_OBJC_CLASSLIST_REFERENCES_$_.353:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.354:              ; @OBJC_METH_VAR_NAME_.354
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.355
_OBJC_SELECTOR_REFERENCES_.355:
	.quad	l_OBJC_METH_VAR_NAME_.354

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.357
_OBJC_SELECTOR_REFERENCES_.357:
	.quad	l_OBJC_METH_VAR_NAME_.356

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.358:              ; @OBJC_METH_VAR_NAME_.358
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.359
_OBJC_SELECTOR_REFERENCES_.359:
	.quad	l_OBJC_METH_VAR_NAME_.358

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.360:              ; @OBJC_METH_VAR_NAME_.360
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.361
_OBJC_SELECTOR_REFERENCES_.361:
	.quad	l_OBJC_METH_VAR_NAME_.360

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.362:              ; @OBJC_METH_VAR_NAME_.362
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.363
_OBJC_SELECTOR_REFERENCES_.363:
	.quad	l_OBJC_METH_VAR_NAME_.362

	.section	__TEXT,__cstring,cstring_literals
l_.str.365:                             ; @.str.365
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.366
l__unnamed_cfstring_.366:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.365
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.370:                             ; @.str.370
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.371
l__unnamed_cfstring_.371:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.370
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.373:                             ; @.str.373
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.374
l__unnamed_cfstring_.374:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.373
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.376:                             ; @.str.376
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.377
l__unnamed_cfstring_.377:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.376
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.379:                             ; @.str.379
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.380
l__unnamed_cfstring_.380:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.379
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.382:                             ; @.str.382
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.383
l__unnamed_cfstring_.383:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.382
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.385:                             ; @.str.385
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.386
l__unnamed_cfstring_.386:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.385
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.388:                             ; @.str.388
	.asciz	"[scriptcanvas] WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.389
l__unnamed_cfstring_.389:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.388
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.390:              ; @OBJC_METH_VAR_NAME_.390
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.391
_OBJC_SELECTOR_REFERENCES_.391:
	.quad	l_OBJC_METH_VAR_NAME_.390

	.section	__TEXT,__cstring,cstring_literals
l_.str.393:                             ; @.str.393
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.394
l__unnamed_cfstring_.394:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.393
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.395:              ; @OBJC_METH_VAR_NAME_.395
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.396
_OBJC_SELECTOR_REFERENCES_.396:
	.quad	l_OBJC_METH_VAR_NAME_.395

	.section	__TEXT,__cstring,cstring_literals
l_.str.398:                             ; @.str.398
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.399
l__unnamed_cfstring_.399:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.398
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.400:              ; @OBJC_METH_VAR_NAME_.400
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.401
_OBJC_SELECTOR_REFERENCES_.401:
	.quad	l_OBJC_METH_VAR_NAME_.400

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.402:              ; @OBJC_METH_VAR_NAME_.402
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.403
_OBJC_SELECTOR_REFERENCES_.403:
	.quad	l_OBJC_METH_VAR_NAME_.402

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.404"
_OBJC_CLASSLIST_REFERENCES_$_.404:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.405:              ; @OBJC_METH_VAR_NAME_.405
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.406
_OBJC_SELECTOR_REFERENCES_.406:
	.quad	l_OBJC_METH_VAR_NAME_.405

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.407:              ; @OBJC_METH_VAR_NAME_.407
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.408
_OBJC_SELECTOR_REFERENCES_.408:
	.quad	l_OBJC_METH_VAR_NAME_.407

	.section	__TEXT,__cstring,cstring_literals
l_.str.410:                             ; @.str.410
	.asciz	"rdy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.411
l__unnamed_cfstring_.411:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.410
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.412:              ; @OBJC_METH_VAR_NAME_.412
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.413
_OBJC_SELECTOR_REFERENCES_.413:
	.quad	l_OBJC_METH_VAR_NAME_.412

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.414:              ; @OBJC_METH_VAR_NAME_.414
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.415
_OBJC_SELECTOR_REFERENCES_.415:
	.quad	l_OBJC_METH_VAR_NAME_.414

	.section	__TEXT,__cstring,cstring_literals
l_.str.417:                             ; @.str.417
	.asciz	"draw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.418
l__unnamed_cfstring_.418:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.417
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.419:              ; @OBJC_METH_VAR_NAME_.419
	.asciz	"intValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.420
_OBJC_SELECTOR_REFERENCES_.420:
	.quad	l_OBJC_METH_VAR_NAME_.419

	.section	__TEXT,__cstring,cstring_literals
l_.str.422:                             ; @.str.422
	.asciz	"rot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.423
l__unnamed_cfstring_.423:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.422
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.425:                             ; @.str.425
	.asciz	"vw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.426
l__unnamed_cfstring_.426:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.425
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.428:                             ; @.str.428
	.asciz	"vh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.429
l__unnamed_cfstring_.429:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.428
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.431:                             ; @.str.431
	.asciz	"vvo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.432
l__unnamed_cfstring_.432:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.431
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.434:                             ; @.str.434
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.435
l__unnamed_cfstring_.435:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.434
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.437:                             ; @.str.437
	.asciz	"vvh"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.438
l__unnamed_cfstring_.438:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.437
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.440:                             ; @.str.440
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.441
l__unnamed_cfstring_.441:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.440
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.443:                             ; @.str.443
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.444
l__unnamed_cfstring_.444:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.443
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.446:                             ; @.str.446
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.447
l__unnamed_cfstring_.447:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.446
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.449:                             ; @.str.449
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.450
l__unnamed_cfstring_.450:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.449
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.452:                             ; @.str.452
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.453
l__unnamed_cfstring_.453:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.452
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.455:                             ; @.str.455
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.456
l__unnamed_cfstring_.456:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.455
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.458:                             ; @.str.458
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.459
l__unnamed_cfstring_.459:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.458
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.461:                             ; @.str.461
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.462
l__unnamed_cfstring_.462:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.461
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.464:                             ; @.str.464
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.465
l__unnamed_cfstring_.465:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.464
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.467:                             ; @.str.467
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.468
l__unnamed_cfstring_.468:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.467
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.470:                             ; @.str.470
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.471
l__unnamed_cfstring_.471:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.470
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.472:              ; @OBJC_METH_VAR_NAME_.472
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.473
_OBJC_SELECTOR_REFERENCES_.473:
	.quad	l_OBJC_METH_VAR_NAME_.472

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.474:              ; @OBJC_METH_VAR_NAME_.474
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.475
_OBJC_SELECTOR_REFERENCES_.475:
	.quad	l_OBJC_METH_VAR_NAME_.474

	.section	__TEXT,__cstring,cstring_literals
l_.str.477:                             ; @.str.477
	.asciz	"webviewId"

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
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.481
l__unnamed_cfstring_.481:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.480
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.483:                             ; @.str.483
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.484
l__unnamed_cfstring_.484:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.483
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.371
	.quad	l__unnamed_cfstring_.374
	.quad	l__unnamed_cfstring_.377
	.quad	l__unnamed_cfstring_.380
	.quad	l__unnamed_cfstring_.383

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
