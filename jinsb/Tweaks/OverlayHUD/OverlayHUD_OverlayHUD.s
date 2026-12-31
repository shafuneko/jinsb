	.build_version ios, 15, 0	sdk_version 26, 5
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[OverlayHUDWindow hitTest:withEvent:]
"-[OverlayHUDWindow hitTest:withEvent:]": ; @"\01-[OverlayHUDWindow hitTest:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	x0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[OverlayHUDWindow pointInside:withEvent:]
"-[OverlayHUDWindow pointInside:withEvent:]": ; @"\01-[OverlayHUDWindow pointInside:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[OverlayHUDView hitTest:withEvent:]
"-[OverlayHUDView hitTest:withEvent:]": ; @"\01-[OverlayHUDView hitTest:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	x0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[OverlayHUDView pointInside:withEvent:]
"-[OverlayHUDView pointInside:withEvent:]": ; @"\01-[OverlayHUDView pointInside:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_show               ; -- Begin function overlay_hud_show
	.p2align	2
_overlay_hud_show:                      ; @overlay_hud_show
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
Lloh0:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh1:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh2:
	ldr	w8, [x8]
	cbz	w8, LBB4_3
; %bb.1:
	bl	_hud_ensure_window
	cbz	w0, LBB4_4
; %bb.2:
Lloh3:
	adrp	x8, _gHUDWindow@PAGE
Lloh4:
	ldr	x0, [x8, _gHUDWindow@PAGEOFF]
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh6:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp0:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1:
	mov	w0, #0                          ; =0x0
	b	LBB4_5
LBB4_3:
Lloh7:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh8:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_hud_fail
LBB4_4:
	mov	w0, #-1                         ; =0xffffffff
LBB4_5:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB4_6:
Ltmp2:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB4_11
; %bb.7:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh9:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh10:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh11:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh12:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp3:
	str	x19, [sp]
Lloh13:
	adrp	x2, l__unnamed_cfstring_.8@PAGE
Lloh14:
	add	x2, x2, l__unnamed_cfstring_.8@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp4:
; %bb.8:
Ltmp5:
	mov	x20, x0
	bl	_hud_fail
Ltmp6:
; %bb.9:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB4_4
LBB4_10:
Ltmp7:
	mov	x19, x0
	bl	_objc_end_catch
LBB4_11:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpAdrp	Lloh3, Lloh5
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpAdd	Lloh7, Lloh8
	.loh AdrpAdd	Lloh13, Lloh14
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpAdrp	Lloh9, Lloh11
	.loh AdrpLdr	Lloh9, Lloh10
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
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
	.uleb128 Ltmp3-Ltmp1                    ;   Call between Ltmp1 and Ltmp3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp6-Ltmp3                    ;   Call between Ltmp3 and Ltmp6
	.uleb128 Ltmp7-Lfunc_begin0             ;     jumps to Ltmp7
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Lfunc_end0-Ltmp6               ;   Call between Ltmp6 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp605:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp605
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function hud_fail
_hud_fail:                              ; @hud_fail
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
Lloh15:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.219@PAGE
Lloh16:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.219@PAGEOFF]
	bl	_objc_retain
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	str	x19, [sp]
Lloh17:
	adrp	x0, l__unnamed_cfstring_.222@PAGE
Lloh18:
	add	x0, x0, l__unnamed_cfstring_.222@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp606
	brk	#0xc471
Ltmp606:
	b	_objc_release
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpLdr	Lloh15, Lloh16
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function hud_ensure_window
_hud_ensure_window:                     ; @hud_ensure_window
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
Lloh19:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh20:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh21:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
Lloh22:
	adrp	x8, _gHUDWindow@PAGE
Lloh23:
	ldr	x8, [x8, _gHUDWindow@PAGEOFF]
Lloh24:
	adrp	x9, _gHUDRoot@PAGE
Lloh25:
	ldr	x9, [x9, _gHUDRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB6_49
; %bb.1:
Lloh26:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh27:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh28:
	ldr	w8, [x8]
	cbz	w8, LBB6_50
; %bb.2:
Lloh29:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.264@PAGE
Lloh30:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.264@PAGEOFF]
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.266@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.266@PAGEOFF]
Ltmp8:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp9:
; %bb.3:
Ltmp10:
Lloh33:
	adrp	x0, l__unnamed_cfstring_.269@PAGE
Lloh34:
	add	x0, x0, l__unnamed_cfstring_.269@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp11:
; %bb.4:
Ltmp12:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp13:
; %bb.5:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.14@PAGE
	tbz	w0, #0, LBB6_27
; %bb.6:
Ltmp15:
Lloh35:
	adrp	x0, l__unnamed_cfstring_.269@PAGE
Lloh36:
	add	x0, x0, l__unnamed_cfstring_.269@PAGEOFF
	bl	_NSSelectorFromString
Ltmp16:
; %bb.7:
	mov	x2, x0
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh38:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
Ltmp17:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp18:
; %bb.8:
	mov	x21, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp20:
Lloh39:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh40:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #128
	sub	x3, x29, #240
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp21:
; %bb.9:
	mov	x24, x0
	cbz	x0, LBB6_26
; %bb.10:
	ldr	x8, [sp, #144]
	ldr	x20, [x8]
Lloh41:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh42:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGE
LBB6_11:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_12 Depth 2
	mov	x28, #0                         ; =0x0
LBB6_12:                                ;   Parent Loop BB6_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB6_14
; %bb.13:                               ;   in Loop: Header=BB6_12 Depth=2
Ltmp23:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp24:
LBB6_14:                                ;   in Loop: Header=BB6_12 Depth=2
	ldr	x8, [sp, #136]
	add	x8, x8, x28, lsl #3
	ldr	x0, [x8]
Ltmp26:
	bl	_NSSelectorFromString
Ltmp27:
; %bb.15:                               ;   in Loop: Header=BB6_12 Depth=2
	cbz	x21, LBB6_23
; %bb.16:                               ;   in Loop: Header=BB6_12 Depth=2
Ltmp28:
	mov	x19, x0
	mov	x0, x21
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp29:
; %bb.17:                               ;   in Loop: Header=BB6_12 Depth=2
	tbz	w0, #0, LBB6_23
; %bb.18:                               ;   in Loop: Header=BB6_12 Depth=2
Ltmp31:
	mov	x0, x21
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp32:
; %bb.19:                               ;   in Loop: Header=BB6_12 Depth=2
	mov	x19, x0
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGEOFF]
Ltmp33:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp34:
; %bb.20:                               ;   in Loop: Header=BB6_12 Depth=2
Ltmp35:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp36:
; %bb.21:                               ;   in Loop: Header=BB6_12 Depth=2
	tbnz	w0, #0, LBB6_52
; %bb.22:                               ;   in Loop: Header=BB6_12 Depth=2
Ltmp38:
	mov	x0, x19
	bl	_objc_release
Ltmp39:
LBB6_23:                                ;   in Loop: Header=BB6_12 Depth=2
	add	x28, x28, #1
	cmp	x24, x28
	b.ne	LBB6_12
; %bb.24:                               ;   in Loop: Header=BB6_11 Depth=1
Ltmp40:
	add	x2, sp, #128
	sub	x3, x29, #240
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp41:
; %bb.25:                               ;   in Loop: Header=BB6_11 Depth=1
	mov	x24, x0
	cbnz	x0, LBB6_11
LBB6_26:
Ltmp43:
	mov	x0, x21
	bl	_objc_release
Ltmp44:
LBB6_27:
Ltmp45:
Lloh43:
	adrp	x0, l__unnamed_cfstring_.281@PAGE
Lloh44:
	add	x0, x0, l__unnamed_cfstring_.281@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp46:
; %bb.28:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.283@PAGE
Lloh46:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.283@PAGEOFF]
Ltmp48:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp49:
; %bb.29:
	mov	x21, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp50:
	add	x2, sp, #64
	add	x3, sp, #192
	str	x1, [sp, #48]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp51:
; %bb.30:
	mov	x24, x0
	cbz	x0, LBB6_53
; %bb.31:
	str	xzr, [sp, #56]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #80]
	ldr	x28, [x8]
	mov	x19, #-1                        ; =0xffffffffffffffff
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGE
LBB6_32:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_33 Depth 2
	mov	x23, #0                         ; =0x0
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh48:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
LBB6_33:                                ;   Parent Loop BB6_32 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB6_35
; %bb.34:                               ;   in Loop: Header=BB6_33 Depth=2
Ltmp53:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp54:
LBB6_35:                                ;   in Loop: Header=BB6_33 Depth=2
	ldr	x8, [sp, #72]
	add	x8, x8, x23, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.278@PAGEOFF]
Ltmp55:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp56:
; %bb.36:                               ;   in Loop: Header=BB6_33 Depth=2
Ltmp57:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp58:
; %bb.37:                               ;   in Loop: Header=BB6_33 Depth=2
	tbz	w0, #0, LBB6_46
; %bb.38:                               ;   in Loop: Header=BB6_33 Depth=2
	cbz	x22, LBB6_41
; %bb.39:                               ;   in Loop: Header=BB6_33 Depth=2
Ltmp60:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp61:
; %bb.40:                               ;   in Loop: Header=BB6_33 Depth=2
	mov	x27, x0
	b	LBB6_42
LBB6_41:                                ;   in Loop: Header=BB6_33 Depth=2
	mov	w27, #0                         ; =0x0
LBB6_42:                                ;   in Loop: Header=BB6_33 Depth=2
Ltmp62:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp63:
; %bb.43:                               ;   in Loop: Header=BB6_33 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x19
	b.le	LBB6_46
; %bb.44:                               ;   in Loop: Header=BB6_33 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp65:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp66:
; %bb.45:                               ;   in Loop: Header=BB6_33 Depth=2
	str	x26, [sp, #56]                  ; 8-byte Folded Spill
	mov	x19, x27
LBB6_46:                                ;   in Loop: Header=BB6_33 Depth=2
	add	x23, x23, #1
	cmp	x24, x23
	b.ne	LBB6_33
; %bb.47:                               ;   in Loop: Header=BB6_32 Depth=1
Ltmp67:
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x0, x21
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp68:
; %bb.48:                               ;   in Loop: Header=BB6_32 Depth=1
	mov	x24, x0
	cbnz	x0, LBB6_32
	b	LBB6_54
LBB6_49:
	mov	w21, #1                         ; =0x1
	b	LBB6_126
LBB6_50:
Lloh49:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh50:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_hud_fail
LBB6_51:
	mov	w21, #0                         ; =0x0
	b	LBB6_126
LBB6_52:
	str	x19, [sp, #56]                  ; 8-byte Folded Spill
	b	LBB6_54
LBB6_53:
	str	xzr, [sp, #56]                  ; 8-byte Folded Spill
LBB6_54:
Ltmp75:
	mov	x0, x21
	bl	_objc_release
Ltmp76:
; %bb.55:
Ltmp77:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp78:
; %bb.56:
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	cbz	x8, LBB6_76
; %bb.57:
Lloh51:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.223@PAGE
Lloh52:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.223@PAGEOFF]
Ltmp79:
	bl	_objc_alloc
Ltmp80:
; %bb.58:
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.225@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.225@PAGEOFF]
Ltmp81:
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp82:
; %bb.59:
	mov	x20, x0
	cbz	x0, LBB6_77
	b	LBB6_83
LBB6_60:
Ltmp22:
	b	LBB6_72
LBB6_61:
Ltmp47:
	b	LBB6_72
LBB6_62:
Ltmp42:
	b	LBB6_72
LBB6_63:
Ltmp19:
	b	LBB6_72
LBB6_64:
Ltmp52:
	b	LBB6_72
LBB6_65:
Ltmp14:
	b	LBB6_72
LBB6_66:
Ltmp69:
	b	LBB6_72
LBB6_67:
Ltmp25:
	b	LBB6_72
LBB6_68:
Ltmp37:
	b	LBB6_72
LBB6_69:
Ltmp30:
	b	LBB6_72
LBB6_70:
Ltmp64:
	b	LBB6_72
LBB6_71:
Ltmp59:
LBB6_72:
	mov	x23, x1
	mov	x19, x0
	cmp	w23, #1
	b.ne	LBB6_136
; %bb.73:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp70:
	str	x19, [sp]
Lloh55:
	adrp	x0, l__unnamed_cfstring_.288@PAGE
Lloh56:
	add	x0, x0, l__unnamed_cfstring_.288@PAGEOFF
	bl	_rl_log
Ltmp71:
; %bb.74:
Ltmp73:
	mov	x0, x19
	bl	_objc_release
Ltmp74:
; %bb.75:
	bl	_objc_end_catch
LBB6_76:
	str	xzr, [sp, #56]                  ; 8-byte Folded Spill
LBB6_77:
Lloh57:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.223@PAGE
Lloh58:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.223@PAGEOFF]
Ltmp83:
	bl	_objc_alloc
Ltmp84:
; %bb.78:
	mov	x20, x0
Lloh59:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGE
Lloh60:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGEOFF]
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
Ltmp85:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp86:
; %bb.79:
	mov	x21, x0
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh64:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
Ltmp87:
	bl	_objc_msgSend
Ltmp88:
; %bb.80:
Lloh65:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh66:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
Ltmp89:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp90:
; %bb.81:
Ltmp91:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp92:
; %bb.82:
	cbz	x20, LBB6_123
LBB6_83:
Lloh67:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.234@PAGE
Lloh68:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.234@PAGEOFF]
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.236@PAGE
Lloh70:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.236@PAGEOFF]
Ltmp93:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.84:
	adrp	x19, _gClearColor@PAGE
	ldr	x8, [x19, _gClearColor@PAGEOFF]
	str	x0, [x19, _gClearColor@PAGEOFF]
Ltmp95:
	mov	x0, x8
	bl	_objc_release
Ltmp96:
; %bb.85:
	ldr	x2, [x19, _gClearColor@PAGEOFF]
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.238@PAGE
Lloh72:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.238@PAGEOFF]
Ltmp97:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
Ltmp98:
; %bb.86:
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.240@PAGE
Lloh74:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.240@PAGEOFF]
Ltmp99:
	mov	x0, x20
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp100:
; %bb.87:
Lloh75:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh76:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh77:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh78:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.242@PAGE
Lloh79:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
Ltmp101:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp102:
; %bb.88:
Lloh80:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.244@PAGE
Lloh81:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.244@PAGEOFF]
Ltmp103:
	mov	x0, x20
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp104:
; %bb.89:
Lloh82:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh83:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp105:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp106:
; %bb.90:
Lloh84:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGE
Lloh85:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.245@PAGEOFF]
Ltmp107:
	bl	_objc_alloc
Ltmp108:
; %bb.91:
	mov	x21, x0
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh87:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
Ltmp109:
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
Ltmp110:
; %bb.92:
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh89:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
Ltmp111:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp112:
; %bb.93:
	mov	x22, x0
	cmp	x0, #0
	cset	w21, ne
	cbz	x0, LBB6_119
; %bb.94:
	ldr	x2, [x19, _gClearColor@PAGEOFF]
Ltmp117:
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
Ltmp118:
; %bb.95:
Ltmp119:
	mov	x0, x22
	mov	x1, x24
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp120:
; %bb.96:
Ltmp121:
	mov	x0, x22
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp122:
; %bb.97:
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.250@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
Ltmp123:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp124:
; %bb.98:
Lloh92:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh93:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
Ltmp125:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp126:
; %bb.99:
Ltmp127:
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
Ltmp128:
; %bb.100:
	adrp	x25, _gHUDBounds.0@PAGE
	str	d0, [x25, _gHUDBounds.0@PAGEOFF]
	adrp	x26, _gHUDBounds.1@PAGE
	str	d1, [x26, _gHUDBounds.1@PAGEOFF]
	adrp	x27, _gHUDBounds.2@PAGE
	str	d2, [x27, _gHUDBounds.2@PAGEOFF]
	adrp	x24, _gHUDBounds.3@PAGE
	str	d3, [x24, _gHUDBounds.3@PAGEOFF]
Lloh94:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGE
Lloh95:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.226@PAGEOFF]
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh97:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
Ltmp130:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp131:
; %bb.101:
	mov	x23, x0
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
Ltmp132:
	bl	_objc_msgSend
Ltmp133:
; %bb.102:
	adrp	x8, _gHUDScale@PAGE
	str	d0, [x8, _gHUDScale@PAGEOFF]
Ltmp135:
	mov	x0, x23
	bl	_objc_release
Ltmp136:
LBB6_103:
	adrp	x8, _gHUDScale@PAGE
	ldr	d0, [x8, _gHUDScale@PAGEOFF]
	fmov	d1, #1.00000000
	fcmp	d0, d1
	b.mi	LBB6_105
; %bb.104:
	fmov	d1, #5.00000000
	fcmp	d0, d1
	b.le	LBB6_106
LBB6_105:
	mov	x9, #4611686018427387904        ; =0x4000000000000000
	str	x9, [x8, _gHUDScale@PAGEOFF]
LBB6_106:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.255@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.255@PAGEOFF]
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh101:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
Ltmp137:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp138:
; %bb.107:
	adrp	x9, _gShapePool@PAGE
	ldr	x8, [x9, _gShapePool@PAGEOFF]
	str	x0, [x9, _gShapePool@PAGEOFF]
Ltmp139:
	mov	x0, x8
	bl	_objc_release
Ltmp140:
; %bb.108:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.255@PAGEOFF]
Ltmp141:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp142:
; %bb.109:
	adrp	x9, _gTextPool@PAGE
	ldr	x8, [x9, _gTextPool@PAGEOFF]
	str	x0, [x9, _gTextPool@PAGEOFF]
Ltmp143:
	mov	x0, x8
	bl	_objc_release
Ltmp144:
; %bb.110:
Lloh102:
	adrp	x8, _gShapeUsed@PAGE
	str	xzr, [x8, _gShapeUsed@PAGEOFF]
Lloh103:
	adrp	x8, _gTextUsed@PAGE
	str	xzr, [x8, _gTextUsed@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
	adrp	x8, _gHUDWindow@PAGE
	ldr	x0, [x8, _gHUDWindow@PAGEOFF]
	str	x20, [x8, _gHUDWindow@PAGEOFF]
Ltmp145:
	bl	_objc_release
Ltmp146:
; %bb.111:
	mov	x0, x22
	bl	_objc_retain
	adrp	x8, _gHUDRoot@PAGE
	ldr	x0, [x8, _gHUDRoot@PAGEOFF]
	str	x22, [x8, _gHUDRoot@PAGEOFF]
Ltmp147:
	bl	_objc_release
Ltmp148:
; %bb.112:
Ltmp149:
	mov	x0, x20
	bl	_hud_remote_id
Ltmp150:
; %bb.113:
	mov	x23, x0
	ldr	d0, [x25, _gHUDBounds.0@PAGEOFF]
	ldr	d1, [x26, _gHUDBounds.1@PAGEOFF]
	ldr	d2, [x27, _gHUDBounds.2@PAGEOFF]
	ldr	d3, [x24, _gHUDBounds.3@PAGEOFF]
Lloh104:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh105:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp151:
	stp	d2, d3, [sp, #16]
	stp	d0, d1, [sp]
Lloh108:
	adrp	x2, l__unnamed_cfstring_.313@PAGE
Lloh109:
	add	x2, x2, l__unnamed_cfstring_.313@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp152:
; %bb.114:
	mov	x24, x0
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Ltmp153:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp154:
; %bb.115:
	mov.16b	v8, v0
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
Ltmp155:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp156:
; %bb.116:
	mov	x25, x0
Lloh114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.185@PAGE
Lloh115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.185@PAGEOFF]
Ltmp157:
	mov	x0, x20
	bl	_objc_msgSend
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp158:
; %bb.117:
Ltmp159:
	stp	x25, x0, [sp, #24]
	str	d8, [sp, #16]
	stp	x23, x24, [sp]
Lloh116:
	adrp	x0, l__unnamed_cfstring_.260@PAGE
Lloh117:
	add	x0, x0, l__unnamed_cfstring_.260@PAGEOFF
	bl	_rl_log
Ltmp160:
; %bb.118:
Ltmp162:
	mov	x0, x24
	bl	_objc_release
Ltmp163:
	b	LBB6_121
LBB6_119:
Ltmp113:
	mov	x0, x20
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp114:
; %bb.120:
Ltmp115:
Lloh118:
	adrp	x0, l__unnamed_cfstring_.248@PAGE
Lloh119:
	add	x0, x0, l__unnamed_cfstring_.248@PAGEOFF
	bl	_hud_fail
Ltmp116:
LBB6_121:
Ltmp164:
	mov	x0, x22
	bl	_objc_release
Ltmp165:
; %bb.122:
Ltmp166:
	mov	x0, x20
	bl	_objc_release
Ltmp167:
	b	LBB6_125
LBB6_123:
Ltmp168:
Lloh120:
	adrp	x0, l__unnamed_cfstring_.233@PAGE
Lloh121:
	add	x0, x0, l__unnamed_cfstring_.233@PAGEOFF
	bl	_hud_fail
Ltmp169:
; %bb.124:
	mov	w21, #0                         ; =0x0
LBB6_125:
Ltmp180:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp181:
LBB6_126:
	ldur	x8, [x29, #-112]
Lloh122:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh123:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh124:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB6_128
; %bb.127:
	mov	x0, x21
	add	sp, sp, #464
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB6_128:
	bl	___stack_chk_fail
LBB6_129:
Ltmp72:
	mov	x23, x1
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB6_136
LBB6_130:
Ltmp129:
	b	LBB6_135
LBB6_131:
Ltmp134:
	mov	x23, x1
	mov	x19, x0
	cmp	w23, #1
	b.ne	LBB6_136
; %bb.132:
	mov	x0, x19
	bl	_objc_begin_catch
	adrp	x8, _gHUDScale@PAGE
	mov	x9, #4611686018427387904        ; =0x4000000000000000
	str	x9, [x8, _gHUDScale@PAGEOFF]
	bl	_objc_end_catch
	b	LBB6_103
LBB6_133:
Ltmp170:
	b	LBB6_135
LBB6_134:
Ltmp161:
LBB6_135:
	mov	x23, x1
	mov	x19, x0
LBB6_136:
	cmp	w23, #1
	b.ne	LBB6_144
; %bb.137:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh125:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh126:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh128:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp171:
	str	x19, [sp]
Lloh129:
	adrp	x2, l__unnamed_cfstring_.263@PAGE
Lloh130:
	add	x2, x2, l__unnamed_cfstring_.263@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp172:
; %bb.138:
Ltmp173:
	mov	x20, x0
	bl	_hud_fail
Ltmp174:
; %bb.139:
Ltmp176:
	mov	x0, x20
	bl	_objc_release
Ltmp177:
; %bb.140:
Ltmp178:
	mov	x0, x19
	bl	_objc_release
Ltmp179:
; %bb.141:
	bl	_objc_end_catch
	b	LBB6_51
LBB6_142:
Ltmp175:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB6_144
LBB6_143:
Ltmp182:
	mov	x19, x0
LBB6_144:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdrGotLdr	Lloh19, Lloh20, Lloh21
	.loh AdrpLdrGotLdr	Lloh26, Lloh27, Lloh28
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdrp	Lloh29, Lloh31
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpAdd	Lloh35, Lloh36
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpAdd	Lloh39, Lloh40
	.loh AdrpAdd	Lloh41, Lloh42
	.loh AdrpAdd	Lloh43, Lloh44
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdd	Lloh49, Lloh50
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpAdrp	Lloh59, Lloh61
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpAdrp	Lloh67, Lloh69
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdrGotLdr	Lloh75, Lloh76, Lloh77
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpAdrp	Lloh94, Lloh96
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpAdrp	Lloh102, Lloh103
	.loh AdrpAdd	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpAdrp	Lloh104, Lloh106
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpAdd	Lloh116, Lloh117
	.loh AdrpAdd	Lloh118, Lloh119
	.loh AdrpAdd	Lloh120, Lloh121
	.loh AdrpLdrGotLdr	Lloh122, Lloh123, Lloh124
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpAdrp	Lloh125, Lloh127
	.loh AdrpLdr	Lloh125, Lloh126
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp8-Lfunc_begin1             ; >> Call Site 1 <<
	.uleb128 Ltmp13-Ltmp8                   ;   Call between Ltmp8 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin1            ;     jumps to Ltmp14
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp18-Ltmp15                  ;   Call between Ltmp15 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin1            ;     jumps to Ltmp19
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp20-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin1            ;     jumps to Ltmp22
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp23-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp24-Ltmp23                  ;   Call between Ltmp23 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin1            ;     jumps to Ltmp25
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp26-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp29-Ltmp26                  ;   Call between Ltmp26 and Ltmp29
	.uleb128 Ltmp30-Lfunc_begin1            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp31-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp36-Ltmp31                  ;   Call between Ltmp31 and Ltmp36
	.uleb128 Ltmp37-Lfunc_begin1            ;     jumps to Ltmp37
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp38-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp39-Ltmp38                  ;   Call between Ltmp38 and Ltmp39
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp41-Ltmp40                  ;   Call between Ltmp40 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin1            ;     jumps to Ltmp42
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp43-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp45-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp46-Ltmp45                  ;   Call between Ltmp45 and Ltmp46
	.uleb128 Ltmp47-Lfunc_begin1            ;     jumps to Ltmp47
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp48-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp51-Ltmp48                  ;   Call between Ltmp48 and Ltmp51
	.uleb128 Ltmp52-Lfunc_begin1            ;     jumps to Ltmp52
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp53-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp58-Ltmp53                  ;   Call between Ltmp53 and Ltmp58
	.uleb128 Ltmp59-Lfunc_begin1            ;     jumps to Ltmp59
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp60-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp63-Ltmp60                  ;   Call between Ltmp60 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin1            ;     jumps to Ltmp64
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp63-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp65-Ltmp63                  ;   Call between Ltmp63 and Ltmp65
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp65-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Ltmp66-Ltmp65                  ;   Call between Ltmp65 and Ltmp66
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp67-Lfunc_begin1            ; >> Call Site 16 <<
	.uleb128 Ltmp68-Ltmp67                  ;   Call between Ltmp67 and Ltmp68
	.uleb128 Ltmp69-Lfunc_begin1            ;     jumps to Ltmp69
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp68-Lfunc_begin1            ; >> Call Site 17 <<
	.uleb128 Ltmp75-Ltmp68                  ;   Call between Ltmp68 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin1            ; >> Call Site 18 <<
	.uleb128 Ltmp78-Ltmp75                  ;   Call between Ltmp75 and Ltmp78
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp79-Lfunc_begin1            ; >> Call Site 19 <<
	.uleb128 Ltmp82-Ltmp79                  ;   Call between Ltmp79 and Ltmp82
	.uleb128 Ltmp170-Lfunc_begin1           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp82-Lfunc_begin1            ; >> Call Site 20 <<
	.uleb128 Ltmp70-Ltmp82                  ;   Call between Ltmp82 and Ltmp70
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp70-Lfunc_begin1            ; >> Call Site 21 <<
	.uleb128 Ltmp71-Ltmp70                  ;   Call between Ltmp70 and Ltmp71
	.uleb128 Ltmp72-Lfunc_begin1            ;     jumps to Ltmp72
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp73-Lfunc_begin1            ; >> Call Site 22 <<
	.uleb128 Ltmp74-Ltmp73                  ;   Call between Ltmp73 and Ltmp74
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin1            ; >> Call Site 23 <<
	.uleb128 Ltmp83-Ltmp74                  ;   Call between Ltmp74 and Ltmp83
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp83-Lfunc_begin1            ; >> Call Site 24 <<
	.uleb128 Ltmp90-Ltmp83                  ;   Call between Ltmp83 and Ltmp90
	.uleb128 Ltmp170-Lfunc_begin1           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp91-Lfunc_begin1            ; >> Call Site 25 <<
	.uleb128 Ltmp92-Ltmp91                  ;   Call between Ltmp91 and Ltmp92
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp93-Lfunc_begin1            ; >> Call Site 26 <<
	.uleb128 Ltmp94-Ltmp93                  ;   Call between Ltmp93 and Ltmp94
	.uleb128 Ltmp170-Lfunc_begin1           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp95-Lfunc_begin1            ; >> Call Site 27 <<
	.uleb128 Ltmp96-Ltmp95                  ;   Call between Ltmp95 and Ltmp96
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp97-Lfunc_begin1            ; >> Call Site 28 <<
	.uleb128 Ltmp106-Ltmp97                 ;   Call between Ltmp97 and Ltmp106
	.uleb128 Ltmp170-Lfunc_begin1           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp107-Lfunc_begin1           ; >> Call Site 29 <<
	.uleb128 Ltmp126-Ltmp107                ;   Call between Ltmp107 and Ltmp126
	.uleb128 Ltmp161-Lfunc_begin1           ;     jumps to Ltmp161
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp127-Lfunc_begin1           ; >> Call Site 30 <<
	.uleb128 Ltmp128-Ltmp127                ;   Call between Ltmp127 and Ltmp128
	.uleb128 Ltmp129-Lfunc_begin1           ;     jumps to Ltmp129
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp130-Lfunc_begin1           ; >> Call Site 31 <<
	.uleb128 Ltmp133-Ltmp130                ;   Call between Ltmp130 and Ltmp133
	.uleb128 Ltmp134-Lfunc_begin1           ;     jumps to Ltmp134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin1           ; >> Call Site 32 <<
	.uleb128 Ltmp136-Ltmp135                ;   Call between Ltmp135 and Ltmp136
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp137-Lfunc_begin1           ; >> Call Site 33 <<
	.uleb128 Ltmp138-Ltmp137                ;   Call between Ltmp137 and Ltmp138
	.uleb128 Ltmp161-Lfunc_begin1           ;     jumps to Ltmp161
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp139-Lfunc_begin1           ; >> Call Site 34 <<
	.uleb128 Ltmp140-Ltmp139                ;   Call between Ltmp139 and Ltmp140
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp141-Lfunc_begin1           ; >> Call Site 35 <<
	.uleb128 Ltmp142-Ltmp141                ;   Call between Ltmp141 and Ltmp142
	.uleb128 Ltmp161-Lfunc_begin1           ;     jumps to Ltmp161
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp143-Lfunc_begin1           ; >> Call Site 36 <<
	.uleb128 Ltmp144-Ltmp143                ;   Call between Ltmp143 and Ltmp144
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp144-Lfunc_begin1           ; >> Call Site 37 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp145-Lfunc_begin1           ; >> Call Site 38 <<
	.uleb128 Ltmp146-Ltmp145                ;   Call between Ltmp145 and Ltmp146
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp146-Lfunc_begin1           ; >> Call Site 39 <<
	.uleb128 Ltmp147-Ltmp146                ;   Call between Ltmp146 and Ltmp147
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp147-Lfunc_begin1           ; >> Call Site 40 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp149-Lfunc_begin1           ; >> Call Site 41 <<
	.uleb128 Ltmp160-Ltmp149                ;   Call between Ltmp149 and Ltmp160
	.uleb128 Ltmp161-Lfunc_begin1           ;     jumps to Ltmp161
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp162-Lfunc_begin1           ; >> Call Site 42 <<
	.uleb128 Ltmp163-Ltmp162                ;   Call between Ltmp162 and Ltmp163
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp113-Lfunc_begin1           ; >> Call Site 43 <<
	.uleb128 Ltmp116-Ltmp113                ;   Call between Ltmp113 and Ltmp116
	.uleb128 Ltmp161-Lfunc_begin1           ;     jumps to Ltmp161
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp164-Lfunc_begin1           ; >> Call Site 44 <<
	.uleb128 Ltmp167-Ltmp164                ;   Call between Ltmp164 and Ltmp167
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp168-Lfunc_begin1           ; >> Call Site 45 <<
	.uleb128 Ltmp169-Ltmp168                ;   Call between Ltmp168 and Ltmp169
	.uleb128 Ltmp170-Lfunc_begin1           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp180-Lfunc_begin1           ; >> Call Site 46 <<
	.uleb128 Ltmp181-Ltmp180                ;   Call between Ltmp180 and Ltmp181
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp181-Lfunc_begin1           ; >> Call Site 47 <<
	.uleb128 Ltmp171-Ltmp181                ;   Call between Ltmp181 and Ltmp171
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp171-Lfunc_begin1           ; >> Call Site 48 <<
	.uleb128 Ltmp174-Ltmp171                ;   Call between Ltmp171 and Ltmp174
	.uleb128 Ltmp175-Lfunc_begin1           ;     jumps to Ltmp175
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp176-Lfunc_begin1           ; >> Call Site 49 <<
	.uleb128 Ltmp179-Ltmp176                ;   Call between Ltmp176 and Ltmp179
	.uleb128 Ltmp182-Lfunc_begin1           ;     jumps to Ltmp182
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp179-Lfunc_begin1           ; >> Call Site 50 <<
	.uleb128 Lfunc_end1-Ltmp179             ;   Call between Ltmp179 and Lfunc_end1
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
Ltmp607:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp607
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_overlay_hud_is_shown           ; -- Begin function overlay_hud_is_shown
	.p2align	2
_overlay_hud_is_shown:                  ; @overlay_hud_is_shown
	.cfi_startproc
; %bb.0:
Lloh131:
	adrp	x8, _gHUDWindow@PAGE
Lloh132:
	ldr	x8, [x8, _gHUDWindow@PAGEOFF]
	cmp	x8, #0
Lloh133:
	adrp	x8, _gHUDRoot@PAGE
Lloh134:
	ldr	x8, [x8, _gHUDRoot@PAGEOFF]
	ccmp	x8, #0, #4, ne
	cset	w0, ne
	ret
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpLdr	Lloh131, Lloh132
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_hide               ; -- Begin function overlay_hud_hide
	.p2align	2
_overlay_hud_hide:                      ; @overlay_hud_hide
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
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
Lloh135:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh136:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh137:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	adrp	x24, _gHUDWindow@PAGE
	ldr	x8, [x24, _gHUDWindow@PAGEOFF]
	adrp	x23, _gHUDRoot@PAGE
	ldr	x0, [x23, _gHUDRoot@PAGEOFF]
	orr	x9, x8, x0
	cbz	x9, LBB8_35
; %bb.1:
	cbz	x8, LBB8_4
; %bb.2:
Lloh138:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh139:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp183:
	mov	x0, x8
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp184:
; %bb.3:
	ldr	x0, [x23, _gHUDRoot@PAGEOFF]
LBB8_4:
	cbz	x0, LBB8_6
; %bb.5:
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh141:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
Ltmp185:
	bl	_objc_msgSend
Ltmp186:
LBB8_6:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Lloh142:
	adrp	x8, _gShapePool@PAGE
Lloh143:
	ldr	x20, [x8, _gShapePool@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh145:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp187:
	add	x2, sp, #80
	sub	x3, x29, #216
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp188:
; %bb.7:
	mov	x21, x0
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.16@PAGE
	cbz	x0, LBB8_16
; %bb.8:
	ldr	x8, [sp, #96]
	ldr	x26, [x8]
LBB8_9:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_10 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
LBB8_10:                                ;   Parent Loop BB8_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB8_12
; %bb.11:                               ;   in Loop: Header=BB8_10 Depth=2
Ltmp190:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp191:
LBB8_12:                                ;   in Loop: Header=BB8_10 Depth=2
	ldr	x8, [sp, #88]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp192:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp193:
; %bb.13:                               ;   in Loop: Header=BB8_10 Depth=2
	add	x27, x27, #1
	cmp	x21, x27
	b.ne	LBB8_10
; %bb.14:                               ;   in Loop: Header=BB8_9 Depth=1
Ltmp195:
	add	x2, sp, #80
	sub	x3, x29, #216
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp196:
; %bb.15:                               ;   in Loop: Header=BB8_9 Depth=1
	mov	x21, x0
	cbnz	x0, LBB8_9
LBB8_16:
Ltmp198:
	mov	x0, x20
	bl	_objc_release
Ltmp199:
; %bb.17:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh146:
	adrp	x8, _gTextPool@PAGE
Lloh147:
	ldr	x20, [x8, _gTextPool@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp200:
	add	x2, sp, #16
	add	x3, sp, #152
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp201:
; %bb.18:
	mov	x21, x0
	cbz	x0, LBB8_27
; %bb.19:
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
LBB8_20:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_21 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
LBB8_21:                                ;   Parent Loop BB8_20 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB8_23
; %bb.22:                               ;   in Loop: Header=BB8_21 Depth=2
Ltmp203:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp204:
LBB8_23:                                ;   in Loop: Header=BB8_21 Depth=2
	ldr	x8, [sp, #24]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp205:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp206:
; %bb.24:                               ;   in Loop: Header=BB8_21 Depth=2
	add	x27, x27, #1
	cmp	x21, x27
	b.ne	LBB8_21
; %bb.25:                               ;   in Loop: Header=BB8_20 Depth=1
Ltmp208:
	add	x2, sp, #16
	add	x3, sp, #152
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp209:
; %bb.26:                               ;   in Loop: Header=BB8_20 Depth=1
	mov	x21, x0
	cbnz	x0, LBB8_20
LBB8_27:
Ltmp211:
	mov	x0, x20
	bl	_objc_release
Ltmp212:
; %bb.28:
	ldr	x0, [x24, _gHUDWindow@PAGEOFF]
Ltmp213:
	bl	_hud_remote_id
Ltmp214:
; %bb.29:
Ltmp215:
	str	x0, [sp]
Lloh148:
	adrp	x0, l__unnamed_cfstring_.19@PAGE
Lloh149:
	add	x0, x0, l__unnamed_cfstring_.19@PAGEOFF
	bl	_rl_log
Ltmp216:
LBB8_30:
	ldr	x0, [x24, _gHUDWindow@PAGEOFF]
	str	xzr, [x24, _gHUDWindow@PAGEOFF]
Ltmp227:
	bl	_objc_release
Ltmp228:
; %bb.31:
	ldr	x0, [x23, _gHUDRoot@PAGEOFF]
	str	xzr, [x23, _gHUDRoot@PAGEOFF]
Ltmp229:
	bl	_objc_release
Ltmp230:
; %bb.32:
	adrp	x8, _gShapePool@PAGE
	ldr	x0, [x8, _gShapePool@PAGEOFF]
	str	xzr, [x8, _gShapePool@PAGEOFF]
Ltmp231:
	bl	_objc_release
Ltmp232:
; %bb.33:
	adrp	x8, _gTextPool@PAGE
	ldr	x0, [x8, _gTextPool@PAGEOFF]
	str	xzr, [x8, _gTextPool@PAGEOFF]
Ltmp233:
	bl	_objc_release
Ltmp234:
; %bb.34:
Lloh150:
	adrp	x8, _gShapeUsed@PAGE
	str	xzr, [x8, _gShapeUsed@PAGEOFF]
Lloh151:
	adrp	x8, _gTextUsed@PAGE
	str	xzr, [x8, _gTextUsed@PAGEOFF]
Lloh152:
	adrp	x8, _gLastRendered@PAGE
	str	wzr, [x8, _gLastRendered@PAGEOFF]
Lloh153:
	adrp	x8, _gLastTexts@PAGE
	str	wzr, [x8, _gLastTexts@PAGEOFF]
Lloh154:
	adrp	x8, _gLastCircles@PAGE
	str	wzr, [x8, _gLastCircles@PAGEOFF]
Lloh155:
	adrp	x8, _gLastLines@PAGE
	str	wzr, [x8, _gLastLines@PAGEOFF]
Lloh156:
	adrp	x8, _gLastBoxes@PAGE
	str	wzr, [x8, _gLastBoxes@PAGEOFF]
	b	LBB8_37
LBB8_35:
	adrp	x8, _gShapePool@PAGE
	ldr	x0, [x8, _gShapePool@PAGEOFF]
	adrp	x19, _gTextPool@PAGE
	ldr	x9, [x19, _gTextPool@PAGEOFF]
	orr	x9, x0, x9
	cbz	x9, LBB8_37
; %bb.36:
	str	xzr, [x8, _gShapePool@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x19, _gTextPool@PAGEOFF]
	str	xzr, [x19, _gTextPool@PAGEOFF]
	bl	_objc_release
Lloh157:
	adrp	x8, _gShapeUsed@PAGE
	str	xzr, [x8, _gShapeUsed@PAGEOFF]
Lloh158:
	adrp	x8, _gTextUsed@PAGE
	str	xzr, [x8, _gTextUsed@PAGEOFF]
LBB8_37:
	ldur	x8, [x29, #-88]
Lloh159:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh160:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh161:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_39
; %bb.38:
	mov	w0, #0                          ; =0x0
	add	sp, sp, #416
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB8_39:
	bl	___stack_chk_fail
LBB8_40:
Ltmp202:
	b	LBB8_47
LBB8_41:
Ltmp189:
	b	LBB8_47
LBB8_42:
Ltmp217:
	mov	x19, x0
	cbnz	w1, LBB8_48
	b	LBB8_56
LBB8_43:
Ltmp210:
	b	LBB8_47
LBB8_44:
Ltmp197:
	b	LBB8_47
LBB8_45:
Ltmp207:
	b	LBB8_47
LBB8_46:
Ltmp194:
LBB8_47:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB8_48:
	cmp	w1, #1
	b.ne	LBB8_56
; %bb.49:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh162:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh163:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh164:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh165:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp218:
	str	x19, [sp]
Lloh166:
	adrp	x2, l__unnamed_cfstring_.22@PAGE
Lloh167:
	add	x2, x2, l__unnamed_cfstring_.22@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp219:
; %bb.50:
Ltmp220:
	mov	x20, x0
	bl	_hud_fail
Ltmp221:
; %bb.51:
Ltmp223:
	mov	x0, x20
	bl	_objc_release
Ltmp224:
; %bb.52:
Ltmp225:
	mov	x0, x19
	bl	_objc_release
Ltmp226:
; %bb.53:
	bl	_objc_end_catch
	b	LBB8_30
LBB8_54:
Ltmp222:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB8_56
LBB8_55:
Ltmp235:
	mov	x19, x0
LBB8_56:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh135, Lloh136, Lloh137
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpAdd	Lloh148, Lloh149
	.loh AdrpAdrp	Lloh155, Lloh156
	.loh AdrpAdrp	Lloh154, Lloh155
	.loh AdrpAdrp	Lloh153, Lloh154
	.loh AdrpAdrp	Lloh152, Lloh153
	.loh AdrpAdrp	Lloh151, Lloh152
	.loh AdrpAdrp	Lloh150, Lloh151
	.loh AdrpAdrp	Lloh157, Lloh158
	.loh AdrpLdrGotLdr	Lloh159, Lloh160, Lloh161
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpAdrp	Lloh162, Lloh164
	.loh AdrpLdr	Lloh162, Lloh163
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
	.uleb128 Ltmp183-Lfunc_begin2           ; >> Call Site 1 <<
	.uleb128 Ltmp186-Ltmp183                ;   Call between Ltmp183 and Ltmp186
	.uleb128 Ltmp217-Lfunc_begin2           ;     jumps to Ltmp217
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp186-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp187-Ltmp186                ;   Call between Ltmp186 and Ltmp187
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp187-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp188-Ltmp187                ;   Call between Ltmp187 and Ltmp188
	.uleb128 Ltmp189-Lfunc_begin2           ;     jumps to Ltmp189
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp190-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp193-Ltmp190                ;   Call between Ltmp190 and Ltmp193
	.uleb128 Ltmp194-Lfunc_begin2           ;     jumps to Ltmp194
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp195-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Ltmp196-Ltmp195                ;   Call between Ltmp195 and Ltmp196
	.uleb128 Ltmp197-Lfunc_begin2           ;     jumps to Ltmp197
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp198-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Ltmp199-Ltmp198                ;   Call between Ltmp198 and Ltmp199
	.uleb128 Ltmp235-Lfunc_begin2           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp199-Lfunc_begin2           ; >> Call Site 7 <<
	.uleb128 Ltmp200-Ltmp199                ;   Call between Ltmp199 and Ltmp200
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp200-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp201-Ltmp200                ;   Call between Ltmp200 and Ltmp201
	.uleb128 Ltmp202-Lfunc_begin2           ;     jumps to Ltmp202
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp203-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Ltmp206-Ltmp203                ;   Call between Ltmp203 and Ltmp206
	.uleb128 Ltmp207-Lfunc_begin2           ;     jumps to Ltmp207
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp208-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp209-Ltmp208                ;   Call between Ltmp208 and Ltmp209
	.uleb128 Ltmp210-Lfunc_begin2           ;     jumps to Ltmp210
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp211-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp212-Ltmp211                ;   Call between Ltmp211 and Ltmp212
	.uleb128 Ltmp235-Lfunc_begin2           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp213-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Ltmp216-Ltmp213                ;   Call between Ltmp213 and Ltmp216
	.uleb128 Ltmp217-Lfunc_begin2           ;     jumps to Ltmp217
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp227-Lfunc_begin2           ; >> Call Site 13 <<
	.uleb128 Ltmp234-Ltmp227                ;   Call between Ltmp227 and Ltmp234
	.uleb128 Ltmp235-Lfunc_begin2           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp234-Lfunc_begin2           ; >> Call Site 14 <<
	.uleb128 Ltmp218-Ltmp234                ;   Call between Ltmp234 and Ltmp218
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp218-Lfunc_begin2           ; >> Call Site 15 <<
	.uleb128 Ltmp221-Ltmp218                ;   Call between Ltmp218 and Ltmp221
	.uleb128 Ltmp222-Lfunc_begin2           ;     jumps to Ltmp222
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp223-Lfunc_begin2           ; >> Call Site 16 <<
	.uleb128 Ltmp226-Ltmp223                ;   Call between Ltmp223 and Ltmp226
	.uleb128 Ltmp235-Lfunc_begin2           ;     jumps to Ltmp235
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp226-Lfunc_begin2           ; >> Call Site 17 <<
	.uleb128 Lfunc_end2-Ltmp226             ;   Call between Ltmp226 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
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
Ltmp608:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp608
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function hud_remote_id
_hud_remote_id:                         ; @hud_remote_id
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
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB9_2
; %bb.1:
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.290@PAGE
Lloh169:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.290@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	b	LBB9_3
LBB9_2:
	mov	x20, #0                         ; =0x0
LBB9_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh168, Lloh169
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_clear              ; -- Begin function overlay_hud_clear
	.p2align	2
_overlay_hud_clear:                     ; @overlay_hud_clear
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh170:
	adrp	x0, _gStage@PAGE
Lloh171:
	add	x0, x0, _gStage@PAGEOFF
	bl	_krehud_stage_reset
Lloh172:
	adrp	x8, _gHUDRoot@PAGE
Lloh173:
	ldr	x8, [x8, _gHUDRoot@PAGEOFF]
	cbz	x8, LBB10_16
; %bb.1:
	mov	x20, #0                         ; =0x0
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh175:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.26@PAGE
	ldr	x21, [x25, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_@PAGE
	ldr	x22, [x26, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	adrp	x27, _gShapePool@PAGE
	adrp	x24, _gShapeUsed@PAGE
LBB10_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x27, _gShapePool@PAGEOFF]
Ltmp236:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp237:
; %bb.3:                                ;   in Loop: Header=BB10_2 Depth=1
	cmp	x20, x0
	b.hs	LBB10_8
; %bb.4:                                ;   in Loop: Header=BB10_2 Depth=1
	ldr	x0, [x27, _gShapePool@PAGEOFF]
Ltmp247:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp248:
; %bb.5:                                ;   in Loop: Header=BB10_2 Depth=1
	mov	x23, x0
	ldr	x8, [x24, _gShapeUsed@PAGEOFF]
	cmp	x20, x8
	b.hs	LBB10_7
; %bb.6:                                ;   in Loop: Header=BB10_2 Depth=1
Ltmp249:
	mov	x0, x23
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp250:
LBB10_7:                                ;   in Loop: Header=BB10_2 Depth=1
	mov	x0, x23
	bl	_objc_release
	add	x20, x20, #1
	b	LBB10_2
LBB10_8:
	mov	x20, #0                         ; =0x0
	ldr	x21, [x25, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	ldr	x22, [x26, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	adrp	x26, _gTextPool@PAGE
	adrp	x25, _gTextUsed@PAGE
LBB10_9:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x26, _gTextPool@PAGEOFF]
Ltmp239:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp240:
; %bb.10:                               ;   in Loop: Header=BB10_9 Depth=1
	cmp	x20, x0
	b.hs	LBB10_15
; %bb.11:                               ;   in Loop: Header=BB10_9 Depth=1
	ldr	x0, [x26, _gTextPool@PAGEOFF]
Ltmp242:
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp243:
; %bb.12:                               ;   in Loop: Header=BB10_9 Depth=1
	mov	x23, x0
	ldr	x8, [x25, _gTextUsed@PAGEOFF]
	cmp	x20, x8
	b.hs	LBB10_14
; %bb.13:                               ;   in Loop: Header=BB10_9 Depth=1
Ltmp244:
	mov	x0, x23
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp245:
LBB10_14:                               ;   in Loop: Header=BB10_9 Depth=1
	mov	x0, x23
	bl	_objc_release
	add	x20, x20, #1
	b	LBB10_9
LBB10_15:
	mov	w0, #0                          ; =0x0
	str	xzr, [x24, _gShapeUsed@PAGEOFF]
	str	xzr, [x25, _gTextUsed@PAGEOFF]
Lloh176:
	adrp	x8, _gLastRendered@PAGE
	str	wzr, [x8, _gLastRendered@PAGEOFF]
Lloh177:
	adrp	x8, _gLastTexts@PAGE
	str	wzr, [x8, _gLastTexts@PAGEOFF]
Lloh178:
	adrp	x8, _gLastCircles@PAGE
	str	wzr, [x8, _gLastCircles@PAGEOFF]
Lloh179:
	adrp	x8, _gLastLines@PAGE
	str	wzr, [x8, _gLastLines@PAGEOFF]
Lloh180:
	adrp	x8, _gLastBoxes@PAGE
	str	wzr, [x8, _gLastBoxes@PAGEOFF]
	b	LBB10_17
LBB10_16:
	mov	w0, #0                          ; =0x0
LBB10_17:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB10_18:
Ltmp241:
	b	LBB10_22
LBB10_19:
Ltmp238:
	b	LBB10_22
LBB10_20:
Ltmp246:
	b	LBB10_22
LBB10_21:
Ltmp251:
LBB10_22:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB10_27
; %bb.23:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh181:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh182:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh184:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp252:
	str	x19, [sp]
Lloh185:
	adrp	x2, l__unnamed_cfstring_.29@PAGE
Lloh186:
	add	x2, x2, l__unnamed_cfstring_.29@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp253:
; %bb.24:
Ltmp254:
	mov	x20, x0
	bl	_hud_fail
Ltmp255:
; %bb.25:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	mov	w0, #-1                         ; =0xffffffff
	b	LBB10_17
LBB10_26:
Ltmp256:
	mov	x19, x0
	bl	_objc_end_catch
LBB10_27:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpAdd	Lloh170, Lloh171
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpAdrp	Lloh179, Lloh180
	.loh AdrpAdrp	Lloh178, Lloh179
	.loh AdrpAdrp	Lloh177, Lloh178
	.loh AdrpAdrp	Lloh176, Lloh177
	.loh AdrpAdd	Lloh185, Lloh186
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpAdrp	Lloh181, Lloh183
	.loh AdrpLdr	Lloh181, Lloh182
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
	.uleb128 Ltmp236-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp236
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp236-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp237-Ltmp236                ;   Call between Ltmp236 and Ltmp237
	.uleb128 Ltmp238-Lfunc_begin3           ;     jumps to Ltmp238
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp247-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp250-Ltmp247                ;   Call between Ltmp247 and Ltmp250
	.uleb128 Ltmp251-Lfunc_begin3           ;     jumps to Ltmp251
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp250-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp239-Ltmp250                ;   Call between Ltmp250 and Ltmp239
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp239-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp240-Ltmp239                ;   Call between Ltmp239 and Ltmp240
	.uleb128 Ltmp241-Lfunc_begin3           ;     jumps to Ltmp241
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp242-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp245-Ltmp242                ;   Call between Ltmp242 and Ltmp245
	.uleb128 Ltmp246-Lfunc_begin3           ;     jumps to Ltmp246
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp245-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp252-Ltmp245                ;   Call between Ltmp245 and Ltmp252
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp252-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp255-Ltmp252                ;   Call between Ltmp252 and Ltmp255
	.uleb128 Ltmp256-Lfunc_begin3           ;     jumps to Ltmp256
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp255-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Lfunc_end3-Ltmp255             ;   Call between Ltmp255 and Lfunc_end3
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
Ltmp609:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp609
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_overlay_hud_rect               ; -- Begin function overlay_hud_rect
	.p2align	2
_overlay_hud_rect:                      ; @overlay_hud_rect
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-96]!           ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov	x21, x2
	mov	x20, x1
	mov.16b	v10, v4
	mov	x19, x0
	mov.16b	v8, v3
	mov.16b	v9, v2
	mov.16b	v11, v1
	mov.16b	v12, v0
	bl	_hud_check_overlay
	tbnz	w0, #31, LBB11_3
; %bb.1:
Lloh187:
	adrp	x0, _gStage@PAGE
Lloh188:
	add	x0, x0, _gStage@PAGEOFF
	mov.16b	v0, v12
	mov.16b	v1, v11
	mov.16b	v2, v9
	mov.16b	v3, v8
	mov	x1, x19
	cbz	w21, LBB11_4
; %bb.2:
	mov	w2, #1                          ; =0x1
	bl	_krehud_stage_box_fill
	b	LBB11_5
LBB11_3:
	mov	w0, #-1                         ; =0xffffffff
	b	LBB11_6
LBB11_4:
	mov.16b	v4, v10
	mov	x2, x20
	bl	_krehud_stage_box
LBB11_5:
	cmp	w0, #0
	cset	w0, ne
LBB11_6:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #96             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh187, Lloh188
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function hud_check_overlay
_hud_check_overlay:                     ; @hud_check_overlay
	.cfi_startproc
; %bb.0:
Lloh189:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh190:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh191:
	ldr	w8, [x8]
	cbz	w8, LBB12_3
; %bb.1:
Lloh192:
	adrp	x8, _gHUDWindow@PAGE
Lloh193:
	ldr	x8, [x8, _gHUDWindow@PAGEOFF]
Lloh194:
	adrp	x9, _gHUDRoot@PAGE
Lloh195:
	ldr	x9, [x9, _gHUDRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB12_5
; %bb.2:
Lloh196:
	adrp	x0, l__unnamed_cfstring_.293@PAGE
Lloh197:
	add	x0, x0, l__unnamed_cfstring_.293@PAGEOFF
	b	LBB12_4
LBB12_3:
Lloh198:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh199:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
LBB12_4:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_hud_fail
	mov	w0, #-1                         ; =0xffffffff
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	ret
LBB12_5:
	mov	w0, #0                          ; =0x0
	ret
	.loh AdrpLdrGotLdr	Lloh189, Lloh190, Lloh191
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpAdd	Lloh198, Lloh199
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_line               ; -- Begin function overlay_hud_line
	.p2align	2
_overlay_hud_line:                      ; @overlay_hud_line
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-80]!           ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	.cfi_offset b12, -72
	.cfi_offset b13, -80
	mov	x19, x1
	mov.16b	v8, v4
	mov	x20, x0
	mov.16b	v9, v3
	mov.16b	v10, v2
	mov.16b	v11, v1
	mov.16b	v12, v0
	bl	_hud_check_overlay
	tbnz	w0, #31, LBB13_2
; %bb.1:
Lloh200:
	adrp	x0, _gStage@PAGE
Lloh201:
	add	x0, x0, _gStage@PAGEOFF
	mov.16b	v0, v12
	mov.16b	v1, v11
	mov.16b	v2, v10
	mov.16b	v3, v9
	mov	x1, x20
	mov.16b	v4, v8
	mov	x2, x19
	bl	_krehud_stage_line
	cmp	w0, #0
	cset	w0, ne
	b	LBB13_3
LBB13_2:
	mov	w0, #-1                         ; =0xffffffff
LBB13_3:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #80             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh200, Lloh201
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_circle             ; -- Begin function overlay_hud_circle
	.p2align	2
_overlay_hud_circle:                    ; @overlay_hud_circle
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-80]!           ; 16-byte Folded Spill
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
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	mov	x19, x2
	mov	x20, x1
	mov.16b	v8, v3
	mov	x21, x0
	mov.16b	v9, v2
	mov.16b	v10, v1
	mov.16b	v11, v0
	bl	_hud_check_overlay
	tbnz	w0, #31, LBB14_2
; %bb.1:
Lloh202:
	adrp	x0, _gStage@PAGE
Lloh203:
	add	x0, x0, _gStage@PAGEOFF
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov.16b	v2, v9
	mov	x1, x21
	mov.16b	v3, v8
	mov	x2, x20
	mov	x3, x19
	bl	_krehud_stage_circle
	cmp	w0, #0
	cset	w0, ne
	b	LBB14_3
LBB14_2:
	mov	w0, #-1                         ; =0xffffffff
LBB14_3:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #80             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh202, Lloh203
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_text               ; -- Begin function overlay_hud_text
	.p2align	2
_overlay_hud_text:                      ; @overlay_hud_text
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-80]!           ; 16-byte Folded Spill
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
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	mov	x19, x2
	mov.16b	v8, v2
	mov	x20, x1
	mov	x21, x0
	mov.16b	v9, v1
	mov.16b	v10, v0
	bl	_hud_check_overlay
	tbnz	w0, #31, LBB15_2
; %bb.1:
Lloh204:
	adrp	x0, _gStage@PAGE
Lloh205:
	add	x0, x0, _gStage@PAGEOFF
	mov.16b	v0, v10
	mov.16b	v1, v9
	mov	x1, x21
	mov	x2, x20
	mov.16b	v2, v8
	mov	x3, x19
	bl	_krehud_stage_text
	cmp	w0, #0
	cset	w0, ne
	b	LBB15_3
LBB15_2:
	mov	w0, #-1                         ; =0xffffffff
LBB15_3:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #80             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh204, Lloh205
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_commit             ; -- Begin function overlay_hud_commit
	.p2align	2
_overlay_hud_commit:                    ; @overlay_hud_commit
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	d11, d10, [sp, #176]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #192]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #208]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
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
Lloh206:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh207:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh208:
	ldr	w8, [x8]
	cbz	w8, LBB16_27
; %bb.1:
	bl	_hud_ensure_window
	cbz	w0, LBB16_124
; %bb.2:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp257:
	bl	_objc_msgSend
Ltmp258:
; %bb.3:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp259:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp260:
; %bb.4:
Lloh213:
	adrp	x8, _gStage@PAGE+10752
	adrp	x14, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh214:
	ldr	w8, [x8, _gStage@PAGEOFF+10752]
	adrp	x15, _OBJC_SELECTOR_REFERENCES_.41@PAGE
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.43@PAGE
	adrp	x13, _OBJC_SELECTOR_REFERENCES_.45@PAGE
	adrp	x12, _OBJC_SELECTOR_REFERENCES_.47@PAGE
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.49@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_@PAGE
	cbz	w8, LBB16_28
; %bb.5:
	mov	x21, #0                         ; =0x0
	mov	x25, #0                         ; =0x0
	stur	wzr, [x29, #-140]               ; 4-byte Folded Spill
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh216:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
	stp	x8, xzr, [x29, #-136]           ; 16-byte Folded Spill
	ldr	x8, [x14, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	str	x8, [sp, #136]                  ; 8-byte Folded Spill
	ldr	x8, [x15, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	str	x8, [sp, #128]                  ; 8-byte Folded Spill
	ldr	x22, [x10, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	ldr	x8, [x13, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
	ldr	x24, [x12, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	ldr	x20, [x11, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
Lloh217:
	adrp	x23, _gStage@PAGE+24
Lloh218:
	add	x23, x23, _gStage@PAGEOFF+24
	ldr	x26, [x9, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
LBB16_6:                                ; =>This Inner Loop Header: Depth=1
Ltmp262:
	bl	_hud_next_shape
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp263:
; %bb.7:                                ;   in Loop: Header=BB16_6 Depth=1
	mov	x27, x0
	cbz	x0, LBB16_17
; %bb.8:                                ;   in Loop: Header=BB16_6 Depth=1
Lloh219:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.35@PAGE
Lloh220:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.35@PAGEOFF]
	ldp	d0, d1, [x23, #-24]
	ldp	d2, d3, [x23, #-8]
Ltmp265:
	ldur	x1, [x29, #-136]                ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp266:
; %bb.9:                                ;   in Loop: Header=BB16_6 Depth=1
	mov	x28, x0
	ldr	w0, [x23, #8]
Ltmp268:
	bl	_hud_color
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp269:
; %bb.10:                               ;   in Loop: Header=BB16_6 Depth=1
	mov	x19, x0
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp270:
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp271:
; %bb.11:                               ;   in Loop: Header=BB16_6 Depth=1
Ltmp272:
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp273:
; %bb.12:                               ;   in Loop: Header=BB16_6 Depth=1
	ldr	w8, [x23, #24]
	cbz	w8, LBB16_18
; %bb.13:                               ;   in Loop: Header=BB16_6 Depth=1
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp274:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp275:
; %bb.14:                               ;   in Loop: Header=BB16_6 Depth=1
Ltmp276:
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp277:
; %bb.15:                               ;   in Loop: Header=BB16_6 Depth=1
Lloh221:
	adrp	x8, _gClearColor@PAGE
Lloh222:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp278:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp279:
; %bb.16:                               ;   in Loop: Header=BB16_6 Depth=1
	mov	x2, x0
	movi.2d	v8, #0000000000000000
Ltmp280:
	mov	x0, x27
	mov	x1, x24
	bl	_objc_msgSend
Ltmp281:
	b	LBB16_23
LBB16_17:                               ;   in Loop: Header=BB16_6 Depth=1
	ldur	x8, [x29, #-128]                ; 8-byte Folded Reload
	add	w8, w8, #1
	stur	x8, [x29, #-128]                ; 8-byte Folded Spill
	b	LBB16_26
LBB16_18:                               ;   in Loop: Header=BB16_6 Depth=1
Lloh223:
	adrp	x8, _gClearColor@PAGE
Lloh224:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp282:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp283:
; %bb.19:                               ;   in Loop: Header=BB16_6 Depth=1
Ltmp284:
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp285:
; %bb.20:                               ;   in Loop: Header=BB16_6 Depth=1
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp286:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp287:
; %bb.21:                               ;   in Loop: Header=BB16_6 Depth=1
Ltmp288:
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	bl	_objc_msgSend
Ltmp289:
; %bb.22:                               ;   in Loop: Header=BB16_6 Depth=1
	ldr	d8, [x23, #16]
LBB16_23:                               ;   in Loop: Header=BB16_6 Depth=1
Ltmp290:
	mov	x0, x27
	mov	x1, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp291:
; %bb.24:                               ;   in Loop: Header=BB16_6 Depth=1
Ltmp292:
	mov	x0, x27
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp293:
; %bb.25:                               ;   in Loop: Header=BB16_6 Depth=1
	add	x25, x25, #1
	ldur	w8, [x29, #-140]                ; 4-byte Folded Reload
	add	w8, w8, #1
	stur	w8, [x29, #-140]                ; 4-byte Folded Spill
	mov	x0, x19
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
LBB16_26:                               ;   in Loop: Header=BB16_6 Depth=1
	mov	x0, x27
	bl	_objc_release
	add	x21, x21, #1
Lloh225:
	adrp	x8, _gStage@PAGE+10752
Lloh226:
	ldr	w8, [x8, _gStage@PAGEOFF+10752]
	add	x23, x23, #56
	cmp	x21, x8
	b.hs	LBB16_29
	b	LBB16_6
LBB16_27:
Lloh227:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh228:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_hud_fail
	b	LBB16_124
LBB16_28:
	stur	xzr, [x29, #-128]               ; 8-byte Folded Spill
	stur	wzr, [x29, #-140]               ; 4-byte Folded Spill
	mov	x25, #0                         ; =0x0
LBB16_29:
Lloh229:
	adrp	x8, _gStage@PAGE+55824
Lloh230:
	ldr	w8, [x8, _gStage@PAGEOFF+55824]
	cbz	w8, LBB16_48
; %bb.30:
	mov	x23, #0                         ; =0x0
	str	wzr, [sp, #136]                 ; 4-byte Folded Spill
Lloh231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh232:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	stur	x8, [x29, #-136]                ; 8-byte Folded Spill
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh234:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
Lloh235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh236:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
	stp	x8, x9, [sp, #120]              ; 16-byte Folded Spill
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh238:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Lloh239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh240:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	stp	x8, x9, [sp, #104]              ; 16-byte Folded Spill
Lloh241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh242:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Lloh243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh244:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
Lloh245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh246:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh248:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
Lloh249:
	adrp	x22, _gStage@PAGE+49720
Lloh250:
	add	x22, x22, _gStage@PAGEOFF+49720
Lloh251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh252:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
LBB16_31:                               ; =>This Inner Loop Header: Depth=1
Ltmp295:
	bl	_hud_next_shape
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp296:
; %bb.32:                               ;   in Loop: Header=BB16_31 Depth=1
	mov	x19, x0
	cbz	x0, LBB16_46
; %bb.33:                               ;   in Loop: Header=BB16_31 Depth=1
Lloh253:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.35@PAGE
Lloh254:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.35@PAGEOFF]
Ltmp298:
	ldur	x1, [x29, #-136]                ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp299:
; %bb.34:                               ;   in Loop: Header=BB16_31 Depth=1
	mov	x20, x0
	ldp	d0, d1, [x22, #-40]
Ltmp300:
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp301:
; %bb.35:                               ;   in Loop: Header=BB16_31 Depth=1
	ldp	d0, d1, [x22, #-24]
Ltmp302:
	mov	x0, x20
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp303:
; %bb.36:                               ;   in Loop: Header=BB16_31 Depth=1
	ldur	w0, [x22, #-8]
Ltmp305:
	bl	_hud_color
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp306:
; %bb.37:                               ;   in Loop: Header=BB16_31 Depth=1
	mov	x21, x0
	mov	x0, x20
	bl	_objc_retainAutorelease
Ltmp307:
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp308:
; %bb.38:                               ;   in Loop: Header=BB16_31 Depth=1
Ltmp309:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp310:
; %bb.39:                               ;   in Loop: Header=BB16_31 Depth=1
Lloh255:
	adrp	x8, _gClearColor@PAGE
Lloh256:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp311:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp312:
; %bb.40:                               ;   in Loop: Header=BB16_31 Depth=1
Ltmp313:
	mov	x2, x0
	mov	x0, x19
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp314:
; %bb.41:                               ;   in Loop: Header=BB16_31 Depth=1
	mov	x0, x21
	bl	_objc_retainAutorelease
Ltmp315:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp316:
; %bb.42:                               ;   in Loop: Header=BB16_31 Depth=1
Ltmp317:
	mov	x2, x0
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
Ltmp318:
; %bb.43:                               ;   in Loop: Header=BB16_31 Depth=1
	ldr	d0, [x22]
Ltmp319:
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
Ltmp320:
; %bb.44:                               ;   in Loop: Header=BB16_31 Depth=1
Ltmp321:
	mov	x0, x19
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp322:
; %bb.45:                               ;   in Loop: Header=BB16_31 Depth=1
	add	x25, x25, #1
	ldr	w8, [sp, #136]                  ; 4-byte Folded Reload
	add	w8, w8, #1
	str	w8, [sp, #136]                  ; 4-byte Folded Spill
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	b	LBB16_47
LBB16_46:                               ;   in Loop: Header=BB16_31 Depth=1
	ldur	x8, [x29, #-128]                ; 8-byte Folded Reload
	add	w8, w8, #1
	stur	x8, [x29, #-128]                ; 8-byte Folded Spill
LBB16_47:                               ;   in Loop: Header=BB16_31 Depth=1
	mov	x0, x19
	bl	_objc_release
	add	x23, x23, #1
Lloh257:
	adrp	x8, _gStage@PAGE+55824
Lloh258:
	ldr	w8, [x8, _gStage@PAGEOFF+55824]
	add	x22, x22, #48
	cmp	x23, x8
	b.hs	LBB16_49
	b	LBB16_31
LBB16_48:
	str	wzr, [sp, #136]                 ; 4-byte Folded Spill
LBB16_49:
Lloh259:
	adrp	x8, _gStage@PAGE+61976
Lloh260:
	ldr	w8, [x8, _gStage@PAGEOFF+61976]
	cbz	w8, LBB16_72
; %bb.50:
	mov	x21, #0                         ; =0x0
	str	wzr, [sp, #128]                 ; 4-byte Folded Spill
Lloh261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh262:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
	stur	x8, [x29, #-136]                ; 8-byte Folded Spill
Lloh263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh264:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Lloh265:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh266:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	stp	x8, x9, [sp, #112]              ; 16-byte Folded Spill
Lloh267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh268:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh270:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	str	x8, [sp, #104]                  ; 8-byte Folded Spill
Lloh271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh272:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Lloh273:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh274:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
Lloh275:
	adrp	x23, _gStage@PAGE+55872
Lloh276:
	add	x23, x23, _gStage@PAGEOFF+55872
Lloh277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh278:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
LBB16_51:                               ; =>This Inner Loop Header: Depth=1
Ltmp324:
	bl	_hud_next_shape
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp325:
; %bb.52:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x27, x0
	cbz	x0, LBB16_62
; %bb.53:                               ;   in Loop: Header=BB16_51 Depth=1
Lloh279:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.35@PAGE
Lloh280:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.35@PAGEOFF]
	ldp	d1, d2, [x23, #-32]
	ldur	d0, [x23, #-40]
	fsub	d0, d0, d2
	fsub	d1, d1, d2
	fadd	d2, d2, d2
Ltmp327:
	ldur	x1, [x29, #-136]                ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp328:
; %bb.54:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x28, x0
	ldur	w0, [x23, #-16]
Ltmp330:
	bl	_hud_color
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp331:
; %bb.55:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x19, x0
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp332:
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp333:
; %bb.56:                               ;   in Loop: Header=BB16_51 Depth=1
Ltmp334:
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp335:
; %bb.57:                               ;   in Loop: Header=BB16_51 Depth=1
	ldr	w8, [x23]
	cbz	w8, LBB16_63
; %bb.58:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp336:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp337:
; %bb.59:                               ;   in Loop: Header=BB16_51 Depth=1
Ltmp338:
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp339:
; %bb.60:                               ;   in Loop: Header=BB16_51 Depth=1
Lloh281:
	adrp	x8, _gClearColor@PAGE
Lloh282:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp340:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp341:
; %bb.61:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x2, x0
	movi.2d	v8, #0000000000000000
Ltmp342:
	mov	x0, x27
	mov	x1, x24
	bl	_objc_msgSend
Ltmp343:
	b	LBB16_68
LBB16_62:                               ;   in Loop: Header=BB16_51 Depth=1
	ldur	x8, [x29, #-128]                ; 8-byte Folded Reload
	add	w8, w8, #1
	stur	x8, [x29, #-128]                ; 8-byte Folded Spill
	b	LBB16_71
LBB16_63:                               ;   in Loop: Header=BB16_51 Depth=1
Lloh283:
	adrp	x8, _gClearColor@PAGE
Lloh284:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp344:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp345:
; %bb.64:                               ;   in Loop: Header=BB16_51 Depth=1
Ltmp346:
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp347:
; %bb.65:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp348:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp349:
; %bb.66:                               ;   in Loop: Header=BB16_51 Depth=1
Ltmp350:
	mov	x2, x0
	mov	x0, x27
	mov	x1, x24
	bl	_objc_msgSend
Ltmp351:
; %bb.67:                               ;   in Loop: Header=BB16_51 Depth=1
	ldur	d8, [x23, #-8]
LBB16_68:                               ;   in Loop: Header=BB16_51 Depth=1
Ltmp352:
	mov	x0, x27
	mov	x1, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Ltmp353:
; %bb.69:                               ;   in Loop: Header=BB16_51 Depth=1
Ltmp354:
	mov	x0, x27
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp355:
; %bb.70:                               ;   in Loop: Header=BB16_51 Depth=1
	add	x25, x25, #1
	ldr	w8, [sp, #128]                  ; 4-byte Folded Reload
	add	w8, w8, #1
	str	w8, [sp, #128]                  ; 4-byte Folded Spill
	mov	x0, x19
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
LBB16_71:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x0, x27
	bl	_objc_release
	add	x21, x21, #1
Lloh285:
	adrp	x8, _gStage@PAGE+61976
Lloh286:
	ldr	w8, [x8, _gStage@PAGEOFF+61976]
	add	x23, x23, #48
	cmp	x21, x8
	b.hs	LBB16_73
	b	LBB16_51
LBB16_72:
	str	wzr, [sp, #128]                 ; 4-byte Folded Spill
LBB16_73:
Lloh287:
	adrp	x8, _gStage@PAGE+49672
Lloh288:
	ldr	w8, [x8, _gStage@PAGEOFF+49672]
Lloh289:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh290:
	ldr	x19, [x9, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	adrp	x13, _OBJC_SELECTOR_REFERENCES_.26@PAGE
	adrp	x26, _gTextPool@PAGE
	adrp	x28, _gTextUsed@PAGE
	cbz	w8, LBB16_105
; %bb.74:
	mov	x20, #0                         ; =0x0
	stur	xzr, [x29, #-136]               ; 8-byte Folded Spill
	str	wzr, [sp, #120]                 ; 4-byte Folded Spill
Lloh291:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh292:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
Lloh293:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.296@PAGE
Lloh294:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.296@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh295:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.305@PAGE
Lloh296:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.305@PAGEOFF]
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
Lloh297:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.310@PAGE
Lloh298:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
Lloh299:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh300:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh301:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh302:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh303:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
	stp	x8, x10, [sp, #16]              ; 16-byte Folded Spill
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh305:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh306:
	ldr	x9, [x9, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
	str	x9, [sp, #8]                    ; 8-byte Folded Spill
Lloh307:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh308:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh309:
	adrp	x12, _OBJC_SELECTOR_REFERENCES_.70@PAGE
	ldr	x13, [x13, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	stp	x13, x19, [sp, #48]             ; 16-byte Folded Spill
Lloh310:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
	str	x8, [sp, #104]                  ; 8-byte Folded Spill
Lloh311:
	adrp	x21, _gStage@PAGE+10760
Lloh312:
	add	x21, x21, _gStage@PAGEOFF+10760
Lloh313:
	ldr	x8, [x10, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	str	x8, [sp, #96]                   ; 8-byte Folded Spill
Lloh314:
	ldr	x10, [x9, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
	fmov	d9, #-4.00000000
	fmov	d10, #16.00000000
Lloh315:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh316:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	stp	x8, x10, [sp, #80]              ; 16-byte Folded Spill
	fmov	d11, #1.50000000
Lloh317:
	ldr	x9, [x11, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Lloh318:
	ldr	x8, [x12, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	stp	x8, x9, [sp, #64]               ; 16-byte Folded Spill
LBB16_75:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x26, _gTextPool@PAGEOFF]
	cbnz	x0, LBB16_78
; %bb.76:                               ;   in Loop: Header=BB16_75 Depth=1
Lloh319:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.255@PAGE
Lloh320:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.255@PAGEOFF]
Ltmp357:
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp358:
; %bb.77:                               ;   in Loop: Header=BB16_75 Depth=1
	ldr	x8, [x26, _gTextPool@PAGEOFF]
	str	x0, [x26, _gTextPool@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x26, _gTextPool@PAGEOFF]
LBB16_78:                               ;   in Loop: Header=BB16_75 Depth=1
	ldr	x22, [x28, _gTextUsed@PAGEOFF]
Ltmp359:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp360:
; %bb.79:                               ;   in Loop: Header=BB16_75 Depth=1
	cmp	x22, x0
	b.hs	LBB16_93
; %bb.80:                               ;   in Loop: Header=BB16_75 Depth=1
	ldr	x0, [x26, _gTextPool@PAGEOFF]
	ldr	x2, [x28, _gTextUsed@PAGEOFF]
	add	x8, x2, #1
	str	x8, [x28, _gTextUsed@PAGEOFF]
Ltmp375:
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp376:
; %bb.81:                               ;   in Loop: Header=BB16_75 Depth=1
Ltmp377:
	mov	x27, x0
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp378:
; %bb.82:                               ;   in Loop: Header=BB16_75 Depth=1
	cbz	x27, LBB16_103
LBB16_83:                               ;   in Loop: Header=BB16_75 Depth=1
	mov	x19, x26
	mov	x26, x23
	mov	x24, x25
	mov	x25, x28
	ldr	w0, [x21, #288]
Ltmp380:
	bl	_hud_color
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp381:
; %bb.84:                               ;   in Loop: Header=BB16_75 Depth=1
	mov	x28, x0
Lloh321:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh322:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp383:
	bl	_objc_alloc
Ltmp384:
; %bb.85:                               ;   in Loop: Header=BB16_75 Depth=1
Ltmp385:
	add	x2, x21, #16
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp386:
; %bb.86:                               ;   in Loop: Header=BB16_75 Depth=1
	mov	x23, x0
	cmp	x0, #0
Lloh323:
	adrp	x8, l__unnamed_cfstring_.62@PAGE
Lloh324:
	add	x8, x8, l__unnamed_cfstring_.62@PAGEOFF
	csel	x22, x8, x0, eq
	mov	x0, x22
	bl	_objc_retain
	mov	x0, x23
	bl	_objc_release
Lloh325:
	adrp	x8, _gHUDBounds.2@PAGE
Lloh326:
	ldr	d0, [x8, _gHUDBounds.2@PAGEOFF]
	ldr	d1, [x21]
	fsub	d0, d0, d1
	fadd	d0, d0, d9
	fcmp	d0, d10
	fcsel	d8, d10, d0, mi
Ltmp388:
	mov	x0, x27
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
Ltmp389:
; %bb.87:                               ;   in Loop: Header=BB16_75 Depth=1
	mov	x23, x26
	ldr	d0, [x21, #296]
Ltmp390:
	mov	x0, x27
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp391:
; %bb.88:                               ;   in Loop: Header=BB16_75 Depth=1
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp392:
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp393:
; %bb.89:                               ;   in Loop: Header=BB16_75 Depth=1
Ltmp394:
	mov	x2, x0
	mov	x0, x27
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp395:
; %bb.90:                               ;   in Loop: Header=BB16_75 Depth=1
	ldp	d0, d1, [x21]
	ldr	d2, [x21, #296]
	fmul	d3, d2, d11
Ltmp396:
	mov	x0, x27
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	mov.16b	v2, v8
	bl	_objc_msgSend
Ltmp397:
; %bb.91:                               ;   in Loop: Header=BB16_75 Depth=1
Ltmp398:
	mov	x0, x27
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp399:
; %bb.92:                               ;   in Loop: Header=BB16_75 Depth=1
	ldur	x8, [x29, #-136]                ; 8-byte Folded Reload
	add	x8, x8, #1
	stur	x8, [x29, #-136]                ; 8-byte Folded Spill
	ldr	w8, [sp, #120]                  ; 4-byte Folded Reload
	add	w8, w8, #1
	str	w8, [sp, #120]                  ; 4-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x28, x25
	mov	x25, x24
	mov	x26, x19
	ldr	x19, [sp, #56]                  ; 8-byte Folded Reload
	b	LBB16_104
LBB16_93:                               ;   in Loop: Header=BB16_75 Depth=1
Lloh327:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.303@PAGE
Lloh328:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.303@PAGEOFF]
Ltmp361:
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp362:
; %bb.94:                               ;   in Loop: Header=BB16_75 Depth=1
	mov	x27, x0
	cbz	x0, LBB16_102
; %bb.95:                               ;   in Loop: Header=BB16_75 Depth=1
Lloh329:
	adrp	x8, _gHUDScale@PAGE
Lloh330:
	ldr	d0, [x8, _gHUDScale@PAGEOFF]
Ltmp363:
	mov	x0, x27
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp364:
; %bb.96:                               ;   in Loop: Header=BB16_75 Depth=1
Ltmp365:
	mov	x0, x27
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
Lloh331:
	adrp	x2, l__unnamed_cfstring_.308@PAGE
Lloh332:
	add	x2, x2, l__unnamed_cfstring_.308@PAGEOFF
	bl	_objc_msgSend
Ltmp366:
; %bb.97:                               ;   in Loop: Header=BB16_75 Depth=1
Ltmp367:
	mov	x0, x27
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp368:
; %bb.98:                               ;   in Loop: Header=BB16_75 Depth=1
Lloh333:
	adrp	x8, _gHUDRoot@PAGE
Lloh334:
	ldr	x0, [x8, _gHUDRoot@PAGEOFF]
Ltmp369:
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp370:
; %bb.99:                               ;   in Loop: Header=BB16_75 Depth=1
Ltmp371:
	mov	x22, x0
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
Ltmp372:
; %bb.100:                              ;   in Loop: Header=BB16_75 Depth=1
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x26, _gTextPool@PAGEOFF]
Ltmp373:
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
Ltmp374:
; %bb.101:                              ;   in Loop: Header=BB16_75 Depth=1
	ldr	x8, [x28, _gTextUsed@PAGEOFF]
	add	x8, x8, #1
	str	x8, [x28, _gTextUsed@PAGEOFF]
	mov	x0, x27
	bl	_objc_retain
LBB16_102:                              ;   in Loop: Header=BB16_75 Depth=1
	mov	x0, x27
	bl	_objc_release
	cbnz	x27, LBB16_83
LBB16_103:                              ;   in Loop: Header=BB16_75 Depth=1
	ldur	x8, [x29, #-128]                ; 8-byte Folded Reload
	add	w8, w8, #1
	stur	x8, [x29, #-128]                ; 8-byte Folded Spill
LBB16_104:                              ;   in Loop: Header=BB16_75 Depth=1
	mov	x0, x27
	bl	_objc_release
	add	x20, x20, #1
Lloh335:
	adrp	x8, _gStage@PAGE+49672
Lloh336:
	ldr	w8, [x8, _gStage@PAGEOFF+49672]
	add	x21, x21, #304
	cmp	x20, x8
	b.lo	LBB16_75
	b	LBB16_106
LBB16_105:
	str	wzr, [sp, #120]                 ; 4-byte Folded Spill
	stur	xzr, [x29, #-136]               ; 8-byte Folded Spill
LBB16_106:
Lloh337:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh338:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Lloh339:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh340:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	adrp	x24, _gShapePool@PAGE
	mov	x22, x25
LBB16_107:                              ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x24, _gShapePool@PAGEOFF]
Ltmp401:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp402:
; %bb.108:                              ;   in Loop: Header=BB16_107 Depth=1
	cmp	x22, x0
	b.hs	LBB16_112
; %bb.109:                              ;   in Loop: Header=BB16_107 Depth=1
	ldr	x0, [x24, _gShapePool@PAGEOFF]
Ltmp422:
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp423:
; %bb.110:                              ;   in Loop: Header=BB16_107 Depth=1
Ltmp424:
	mov	x23, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp425:
; %bb.111:                              ;   in Loop: Header=BB16_107 Depth=1
	mov	x0, x23
	bl	_objc_release
	add	x22, x22, #1
	b	LBB16_107
LBB16_112:
Lloh341:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh342:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Lloh343:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh344:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	ldur	x22, [x29, #-136]               ; 8-byte Folded Reload
LBB16_113:                              ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x26, _gTextPool@PAGEOFF]
Ltmp404:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp405:
; %bb.114:                              ;   in Loop: Header=BB16_113 Depth=1
	cmp	x22, x0
	b.hs	LBB16_118
; %bb.115:                              ;   in Loop: Header=BB16_113 Depth=1
	ldr	x0, [x26, _gTextPool@PAGEOFF]
Ltmp417:
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp418:
; %bb.116:                              ;   in Loop: Header=BB16_113 Depth=1
Ltmp419:
	mov	x23, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp420:
; %bb.117:                              ;   in Loop: Header=BB16_113 Depth=1
	mov	x0, x23
	bl	_objc_release
	add	x22, x22, #1
	b	LBB16_113
LBB16_118:
	adrp	x8, _gShapeUsed@PAGE
	str	x25, [x8, _gShapeUsed@PAGEOFF]
	ldur	x8, [x29, #-136]                ; 8-byte Folded Reload
	str	x8, [x28, _gTextUsed@PAGEOFF]
Lloh345:
	adrp	x8, _gLastBoxes@PAGE
	ldur	w9, [x29, #-140]                ; 4-byte Folded Reload
	str	w9, [x8, _gLastBoxes@PAGEOFF]
Lloh346:
	adrp	x8, _gLastLines@PAGE
	ldr	w10, [sp, #136]                 ; 4-byte Folded Reload
	str	w10, [x8, _gLastLines@PAGEOFF]
Lloh347:
	adrp	x8, _gLastCircles@PAGE
	ldr	w11, [sp, #128]                 ; 4-byte Folded Reload
	str	w11, [x8, _gLastCircles@PAGEOFF]
Lloh348:
	adrp	x8, _gLastTexts@PAGE
	ldr	w12, [sp, #120]                 ; 4-byte Folded Reload
	str	w12, [x8, _gLastTexts@PAGEOFF]
	add	w8, w10, w9
	add	w9, w11, w12
	add	w8, w8, w9
	adrp	x20, _gLastRendered@PAGE
	str	w8, [x20, _gLastRendered@PAGEOFF]
Lloh349:
	adrp	x8, _gCommittedOnce@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCommittedOnce@PAGEOFF]
Lloh350:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	xzr, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
Lloh351:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh352:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp407:
	bl	_objc_msgSend
Ltmp408:
; %bb.119:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
Lloh353:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh354:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
Ltmp409:
	ldur	x19, [x29, #-128]               ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp410:
; %bb.120:
	cbz	w19, LBB16_128
LBB16_121:
Lloh355:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh356:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh358:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp412:
	str	x19, [sp]
Lloh359:
	adrp	x2, l__unnamed_cfstring_.77@PAGE
Lloh360:
	add	x2, x2, l__unnamed_cfstring_.77@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp413:
; %bb.122:
Ltmp414:
	mov	x19, x0
	bl	_hud_fail
Ltmp415:
; %bb.123:
	mov	x0, x19
	bl	_objc_release
LBB16_124:
	mov	w0, #-1                         ; =0xffffffff
LBB16_125:
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #192]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #176]            ; 16-byte Folded Reload
	add	sp, sp, #304
	retab
LBB16_126:
Ltmp411:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB16_150
; %bb.127:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGE
	ldur	x19, [x29, #-128]               ; 8-byte Folded Reload
	cbnz	w19, LBB16_121
LBB16_128:
	ldr	w0, [x20, _gLastRendered@PAGEOFF]
	b	LBB16_125
LBB16_129:
Ltmp261:
	b	LBB16_131
LBB16_130:
Ltmp416:
LBB16_131:
	mov	x19, x0
	b	LBB16_151
LBB16_132:
Ltmp382:
	b	LBB16_149
LBB16_133:
Ltmp329:
	b	LBB16_149
LBB16_134:
Ltmp267:
	b	LBB16_149
LBB16_135:
Ltmp326:
	b	LBB16_149
LBB16_136:
Ltmp297:
	b	LBB16_149
LBB16_137:
Ltmp264:
	b	LBB16_149
LBB16_138:
Ltmp387:
	b	LBB16_149
LBB16_139:
Ltmp406:
	b	LBB16_149
LBB16_140:
Ltmp403:
	b	LBB16_149
LBB16_141:
Ltmp304:
	b	LBB16_149
LBB16_142:
Ltmp421:
	b	LBB16_149
LBB16_143:
Ltmp426:
	b	LBB16_149
LBB16_144:
Ltmp400:
	b	LBB16_149
LBB16_145:
Ltmp379:
	b	LBB16_149
LBB16_146:
Ltmp356:
	b	LBB16_149
LBB16_147:
Ltmp323:
	b	LBB16_149
LBB16_148:
Ltmp294:
LBB16_149:
	mov	x19, x0
LBB16_150:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGE
LBB16_151:
	cmp	w1, #1
	b.ne	LBB16_160
; %bb.152:
	mov	w21, #1                         ; =0x1
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
Lloh361:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh362:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp427:
	bl	_objc_msgSend
Ltmp428:
LBB16_153:
Lloh363:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh364:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh365:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh366:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp430:
	str	x20, [sp]
Lloh367:
	adrp	x2, l__unnamed_cfstring_.80@PAGE
Lloh368:
	add	x2, x2, l__unnamed_cfstring_.80@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp431:
; %bb.154:
Ltmp432:
	mov	x19, x0
	bl	_hud_fail
Ltmp433:
; %bb.155:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB16_124
LBB16_156:
Ltmp429:
	mov	x19, x0
	cmp	w1, w21
	b.ne	LBB16_159
; %bb.157:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB16_153
LBB16_158:
Ltmp434:
	mov	x19, x0
LBB16_159:
	bl	_objc_end_catch
LBB16_160:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh206, Lloh207, Lloh208
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpAdd	Lloh227, Lloh228
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpAdd	Lloh249, Lloh250
	.loh AdrpAdrp	Lloh247, Lloh251
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpAdrp	Lloh245, Lloh247
	.loh AdrpLdr	Lloh245, Lloh246
	.loh AdrpLdr	Lloh243, Lloh244
	.loh AdrpAdrp	Lloh241, Lloh243
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpAdrp	Lloh237, Lloh239
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpAdrp	Lloh233, Lloh235
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpAdd	Lloh275, Lloh276
	.loh AdrpAdrp	Lloh273, Lloh277
	.loh AdrpLdr	Lloh273, Lloh274
	.loh AdrpAdrp	Lloh271, Lloh273
	.loh AdrpLdr	Lloh271, Lloh272
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpAdrp	Lloh267, Lloh269
	.loh AdrpLdr	Lloh267, Lloh268
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpAdrp	Lloh263, Lloh265
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpLdr	Lloh279, Lloh280
	.loh AdrpLdr	Lloh281, Lloh282
	.loh AdrpLdr	Lloh283, Lloh284
	.loh AdrpLdr	Lloh285, Lloh286
	.loh AdrpLdr	Lloh289, Lloh290
	.loh AdrpLdr	Lloh287, Lloh288
	.loh AdrpLdr	Lloh315, Lloh316
	.loh AdrpAdd	Lloh311, Lloh312
	.loh AdrpLdr	Lloh309, Lloh318
	.loh AdrpLdr	Lloh308, Lloh317
	.loh AdrpLdr	Lloh307, Lloh314
	.loh AdrpLdr	Lloh305, Lloh313
	.loh AdrpLdr	Lloh304, Lloh310
	.loh AdrpLdr	Lloh302, Lloh306
	.loh AdrpLdr	Lloh301, Lloh303
	.loh AdrpAdrp	Lloh299, Lloh301
	.loh AdrpLdr	Lloh299, Lloh300
	.loh AdrpAdrp	Lloh297, Lloh299
	.loh AdrpLdr	Lloh297, Lloh298
	.loh AdrpLdr	Lloh295, Lloh296
	.loh AdrpLdr	Lloh293, Lloh294
	.loh AdrpAdrp	Lloh291, Lloh293
	.loh AdrpLdr	Lloh291, Lloh292
	.loh AdrpLdr	Lloh319, Lloh320
	.loh AdrpLdr	Lloh321, Lloh322
	.loh AdrpLdr	Lloh325, Lloh326
	.loh AdrpAdd	Lloh323, Lloh324
	.loh AdrpLdr	Lloh327, Lloh328
	.loh AdrpLdr	Lloh329, Lloh330
	.loh AdrpAdd	Lloh331, Lloh332
	.loh AdrpLdr	Lloh333, Lloh334
	.loh AdrpLdr	Lloh335, Lloh336
	.loh AdrpLdr	Lloh339, Lloh340
	.loh AdrpAdrp	Lloh337, Lloh339
	.loh AdrpLdr	Lloh337, Lloh338
	.loh AdrpLdr	Lloh343, Lloh344
	.loh AdrpAdrp	Lloh341, Lloh343
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpLdr	Lloh351, Lloh352
	.loh AdrpAdrp	Lloh349, Lloh350
	.loh AdrpAdrp	Lloh347, Lloh348
	.loh AdrpAdrp	Lloh346, Lloh347
	.loh AdrpAdrp	Lloh345, Lloh346
	.loh AdrpLdr	Lloh353, Lloh354
	.loh AdrpAdd	Lloh359, Lloh360
	.loh AdrpLdr	Lloh357, Lloh358
	.loh AdrpAdrp	Lloh355, Lloh357
	.loh AdrpLdr	Lloh355, Lloh356
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpAdd	Lloh367, Lloh368
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpAdrp	Lloh363, Lloh365
	.loh AdrpLdr	Lloh363, Lloh364
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp257-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp257
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp257-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp260-Ltmp257                ;   Call between Ltmp257 and Ltmp260
	.uleb128 Ltmp261-Lfunc_begin4           ;     jumps to Ltmp261
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp262-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp263-Ltmp262                ;   Call between Ltmp262 and Ltmp263
	.uleb128 Ltmp264-Lfunc_begin4           ;     jumps to Ltmp264
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp265-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp266-Ltmp265                ;   Call between Ltmp265 and Ltmp266
	.uleb128 Ltmp267-Lfunc_begin4           ;     jumps to Ltmp267
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp268-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp269-Ltmp268                ;   Call between Ltmp268 and Ltmp269
	.uleb128 Ltmp294-Lfunc_begin4           ;     jumps to Ltmp294
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp269-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp270-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp273-Ltmp270                ;   Call between Ltmp270 and Ltmp273
	.uleb128 Ltmp294-Lfunc_begin4           ;     jumps to Ltmp294
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp273-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp274-Ltmp273                ;   Call between Ltmp273 and Ltmp274
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp274-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp285-Ltmp274                ;   Call between Ltmp274 and Ltmp285
	.uleb128 Ltmp294-Lfunc_begin4           ;     jumps to Ltmp294
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp285-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp286-Ltmp285                ;   Call between Ltmp285 and Ltmp286
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp286-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp293-Ltmp286                ;   Call between Ltmp286 and Ltmp293
	.uleb128 Ltmp294-Lfunc_begin4           ;     jumps to Ltmp294
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp293-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp295-Ltmp293                ;   Call between Ltmp293 and Ltmp295
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp295-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp296-Ltmp295                ;   Call between Ltmp295 and Ltmp296
	.uleb128 Ltmp297-Lfunc_begin4           ;     jumps to Ltmp297
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp298-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp303-Ltmp298                ;   Call between Ltmp298 and Ltmp303
	.uleb128 Ltmp304-Lfunc_begin4           ;     jumps to Ltmp304
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp305-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp306-Ltmp305                ;   Call between Ltmp305 and Ltmp306
	.uleb128 Ltmp323-Lfunc_begin4           ;     jumps to Ltmp323
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp306-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp307-Ltmp306                ;   Call between Ltmp306 and Ltmp307
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp307-Lfunc_begin4           ; >> Call Site 17 <<
	.uleb128 Ltmp314-Ltmp307                ;   Call between Ltmp307 and Ltmp314
	.uleb128 Ltmp323-Lfunc_begin4           ;     jumps to Ltmp323
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp314-Lfunc_begin4           ; >> Call Site 18 <<
	.uleb128 Ltmp315-Ltmp314                ;   Call between Ltmp314 and Ltmp315
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp315-Lfunc_begin4           ; >> Call Site 19 <<
	.uleb128 Ltmp322-Ltmp315                ;   Call between Ltmp315 and Ltmp322
	.uleb128 Ltmp323-Lfunc_begin4           ;     jumps to Ltmp323
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp322-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp324-Ltmp322                ;   Call between Ltmp322 and Ltmp324
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp324-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp325-Ltmp324                ;   Call between Ltmp324 and Ltmp325
	.uleb128 Ltmp326-Lfunc_begin4           ;     jumps to Ltmp326
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp327-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Ltmp328-Ltmp327                ;   Call between Ltmp327 and Ltmp328
	.uleb128 Ltmp329-Lfunc_begin4           ;     jumps to Ltmp329
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp330-Lfunc_begin4           ; >> Call Site 23 <<
	.uleb128 Ltmp331-Ltmp330                ;   Call between Ltmp330 and Ltmp331
	.uleb128 Ltmp356-Lfunc_begin4           ;     jumps to Ltmp356
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp331-Lfunc_begin4           ; >> Call Site 24 <<
	.uleb128 Ltmp332-Ltmp331                ;   Call between Ltmp331 and Ltmp332
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp332-Lfunc_begin4           ; >> Call Site 25 <<
	.uleb128 Ltmp335-Ltmp332                ;   Call between Ltmp332 and Ltmp335
	.uleb128 Ltmp356-Lfunc_begin4           ;     jumps to Ltmp356
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp335-Lfunc_begin4           ; >> Call Site 26 <<
	.uleb128 Ltmp336-Ltmp335                ;   Call between Ltmp335 and Ltmp336
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp336-Lfunc_begin4           ; >> Call Site 27 <<
	.uleb128 Ltmp347-Ltmp336                ;   Call between Ltmp336 and Ltmp347
	.uleb128 Ltmp356-Lfunc_begin4           ;     jumps to Ltmp356
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp347-Lfunc_begin4           ; >> Call Site 28 <<
	.uleb128 Ltmp348-Ltmp347                ;   Call between Ltmp347 and Ltmp348
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp348-Lfunc_begin4           ; >> Call Site 29 <<
	.uleb128 Ltmp355-Ltmp348                ;   Call between Ltmp348 and Ltmp355
	.uleb128 Ltmp356-Lfunc_begin4           ;     jumps to Ltmp356
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp355-Lfunc_begin4           ; >> Call Site 30 <<
	.uleb128 Ltmp357-Ltmp355                ;   Call between Ltmp355 and Ltmp357
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp357-Lfunc_begin4           ; >> Call Site 31 <<
	.uleb128 Ltmp358-Ltmp357                ;   Call between Ltmp357 and Ltmp358
	.uleb128 Ltmp379-Lfunc_begin4           ;     jumps to Ltmp379
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp358-Lfunc_begin4           ; >> Call Site 32 <<
	.uleb128 Ltmp359-Ltmp358                ;   Call between Ltmp358 and Ltmp359
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp359-Lfunc_begin4           ; >> Call Site 33 <<
	.uleb128 Ltmp378-Ltmp359                ;   Call between Ltmp359 and Ltmp378
	.uleb128 Ltmp379-Lfunc_begin4           ;     jumps to Ltmp379
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp380-Lfunc_begin4           ; >> Call Site 34 <<
	.uleb128 Ltmp381-Ltmp380                ;   Call between Ltmp380 and Ltmp381
	.uleb128 Ltmp382-Lfunc_begin4           ;     jumps to Ltmp382
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp383-Lfunc_begin4           ; >> Call Site 35 <<
	.uleb128 Ltmp386-Ltmp383                ;   Call between Ltmp383 and Ltmp386
	.uleb128 Ltmp387-Lfunc_begin4           ;     jumps to Ltmp387
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp386-Lfunc_begin4           ; >> Call Site 36 <<
	.uleb128 Ltmp388-Ltmp386                ;   Call between Ltmp386 and Ltmp388
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp388-Lfunc_begin4           ; >> Call Site 37 <<
	.uleb128 Ltmp391-Ltmp388                ;   Call between Ltmp388 and Ltmp391
	.uleb128 Ltmp400-Lfunc_begin4           ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp391-Lfunc_begin4           ; >> Call Site 38 <<
	.uleb128 Ltmp392-Ltmp391                ;   Call between Ltmp391 and Ltmp392
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp392-Lfunc_begin4           ; >> Call Site 39 <<
	.uleb128 Ltmp399-Ltmp392                ;   Call between Ltmp392 and Ltmp399
	.uleb128 Ltmp400-Lfunc_begin4           ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp399-Lfunc_begin4           ; >> Call Site 40 <<
	.uleb128 Ltmp361-Ltmp399                ;   Call between Ltmp399 and Ltmp361
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp361-Lfunc_begin4           ; >> Call Site 41 <<
	.uleb128 Ltmp372-Ltmp361                ;   Call between Ltmp361 and Ltmp372
	.uleb128 Ltmp379-Lfunc_begin4           ;     jumps to Ltmp379
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp372-Lfunc_begin4           ; >> Call Site 42 <<
	.uleb128 Ltmp373-Ltmp372                ;   Call between Ltmp372 and Ltmp373
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp373-Lfunc_begin4           ; >> Call Site 43 <<
	.uleb128 Ltmp374-Ltmp373                ;   Call between Ltmp373 and Ltmp374
	.uleb128 Ltmp379-Lfunc_begin4           ;     jumps to Ltmp379
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp374-Lfunc_begin4           ; >> Call Site 44 <<
	.uleb128 Ltmp401-Ltmp374                ;   Call between Ltmp374 and Ltmp401
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp401-Lfunc_begin4           ; >> Call Site 45 <<
	.uleb128 Ltmp402-Ltmp401                ;   Call between Ltmp401 and Ltmp402
	.uleb128 Ltmp403-Lfunc_begin4           ;     jumps to Ltmp403
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp422-Lfunc_begin4           ; >> Call Site 46 <<
	.uleb128 Ltmp425-Ltmp422                ;   Call between Ltmp422 and Ltmp425
	.uleb128 Ltmp426-Lfunc_begin4           ;     jumps to Ltmp426
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp425-Lfunc_begin4           ; >> Call Site 47 <<
	.uleb128 Ltmp404-Ltmp425                ;   Call between Ltmp425 and Ltmp404
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp404-Lfunc_begin4           ; >> Call Site 48 <<
	.uleb128 Ltmp405-Ltmp404                ;   Call between Ltmp404 and Ltmp405
	.uleb128 Ltmp406-Lfunc_begin4           ;     jumps to Ltmp406
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp417-Lfunc_begin4           ; >> Call Site 49 <<
	.uleb128 Ltmp420-Ltmp417                ;   Call between Ltmp417 and Ltmp420
	.uleb128 Ltmp421-Lfunc_begin4           ;     jumps to Ltmp421
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp420-Lfunc_begin4           ; >> Call Site 50 <<
	.uleb128 Ltmp407-Ltmp420                ;   Call between Ltmp420 and Ltmp407
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp407-Lfunc_begin4           ; >> Call Site 51 <<
	.uleb128 Ltmp408-Ltmp407                ;   Call between Ltmp407 and Ltmp408
	.uleb128 Ltmp416-Lfunc_begin4           ;     jumps to Ltmp416
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp409-Lfunc_begin4           ; >> Call Site 52 <<
	.uleb128 Ltmp410-Ltmp409                ;   Call between Ltmp409 and Ltmp410
	.uleb128 Ltmp411-Lfunc_begin4           ;     jumps to Ltmp411
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp412-Lfunc_begin4           ; >> Call Site 53 <<
	.uleb128 Ltmp415-Ltmp412                ;   Call between Ltmp412 and Ltmp415
	.uleb128 Ltmp416-Lfunc_begin4           ;     jumps to Ltmp416
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp415-Lfunc_begin4           ; >> Call Site 54 <<
	.uleb128 Ltmp427-Ltmp415                ;   Call between Ltmp415 and Ltmp427
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp427-Lfunc_begin4           ; >> Call Site 55 <<
	.uleb128 Ltmp428-Ltmp427                ;   Call between Ltmp427 and Ltmp428
	.uleb128 Ltmp429-Lfunc_begin4           ;     jumps to Ltmp429
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp430-Lfunc_begin4           ; >> Call Site 56 <<
	.uleb128 Ltmp433-Ltmp430                ;   Call between Ltmp430 and Ltmp433
	.uleb128 Ltmp434-Lfunc_begin4           ;     jumps to Ltmp434
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp433-Lfunc_begin4           ; >> Call Site 57 <<
	.uleb128 Lfunc_end4-Ltmp433             ;   Call between Ltmp433 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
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
Ltmp610:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp610
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function hud_next_shape
_hud_next_shape:                        ; @hud_next_shape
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
	adrp	x21, _gShapePool@PAGE
	ldr	x0, [x21, _gShapePool@PAGEOFF]
	cbnz	x0, LBB17_2
; %bb.1:
Lloh369:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.255@PAGE
Lloh370:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.255@PAGEOFF]
Lloh371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh372:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x21, _gShapePool@PAGEOFF]
	str	x0, [x21, _gShapePool@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _gShapePool@PAGEOFF]
LBB17_2:
	adrp	x22, _gShapeUsed@PAGE
	ldr	x19, [x22, _gShapeUsed@PAGEOFF]
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	bl	_objc_msgSend
	cmp	x19, x0
	b.hs	LBB17_4
; %bb.3:
	ldr	x0, [x21, _gShapePool@PAGEOFF]
	ldr	x2, [x22, _gShapeUsed@PAGEOFF]
	add	x8, x2, #1
	str	x8, [x22, _gShapeUsed@PAGEOFF]
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh376:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh378:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	b	LBB17_7
LBB17_4:
Lloh379:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.294@PAGE
Lloh380:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.294@PAGEOFF]
Lloh381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.296@PAGE
Lloh382:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.296@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB17_6
; %bb.5:
Lloh383:
	adrp	x8, _gHUDBounds.2@PAGE
Lloh384:
	ldr	d2, [x8, _gHUDBounds.2@PAGEOFF]
Lloh385:
	adrp	x8, _gHUDBounds.3@PAGE
Lloh386:
	ldr	d3, [x8, _gHUDBounds.3@PAGEOFF]
Lloh387:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh388:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh389:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh390:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh391:
	adrp	x8, _gHUDRoot@PAGE
Lloh392:
	ldr	x0, [x8, _gHUDRoot@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh394:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _gShapePool@PAGEOFF]
Lloh395:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh396:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x8, [x22, _gShapeUsed@PAGEOFF]
	add	x8, x8, #1
	str	x8, [x22, _gShapeUsed@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
LBB17_6:
	mov	x0, x19
	bl	_objc_release
LBB17_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp611
	brk	#0xc471
Ltmp611:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpAdrp	Lloh369, Lloh371
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpAdrp	Lloh379, Lloh381
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpLdr	Lloh387, Lloh388
	.loh AdrpAdrp	Lloh385, Lloh387
	.loh AdrpLdr	Lloh385, Lloh386
	.loh AdrpAdrp	Lloh383, Lloh385
	.loh AdrpLdr	Lloh383, Lloh384
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function hud_color
lCPI18_0:
	.quad	0x406fe00000000000              ; double 255
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_hud_color:                             ; @hud_color
	.cfi_startproc
; %bb.0:
Lloh397:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.234@PAGE
	lsr	w9, w0, #24
	ucvtf	d0, w9
Lloh398:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.234@PAGEOFF]
Lloh399:
	adrp	x9, lCPI18_0@PAGE
Lloh400:
	ldr	d3, [x9, lCPI18_0@PAGEOFF]
	ubfx	w9, w0, #16, #8
	ucvtf	d1, w9
	fdiv	d0, d0, d3
	fdiv	d1, d1, d3
	ubfx	w9, w0, #8, #8
	ucvtf	d2, w9
	fdiv	d2, d2, d3
	and	w9, w0, #0xff
	ucvtf	d4, w9
Lloh401:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.302@PAGE
Lloh402:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.302@PAGEOFF]
	fdiv	d3, d4, d3
	mov	x0, x8
	b	_objc_msgSend
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpLdr	Lloh397, Lloh398
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_stage_counts       ; -- Begin function overlay_hud_stage_counts
	.p2align	2
_overlay_hud_stage_counts:              ; @overlay_hud_stage_counts
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #192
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
Lloh403:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh404:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh405:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
Lloh406:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh407:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	str	x8, [sp, #8]
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh408:
	adrp	x25, _gStage@PAGE+10752
Lloh409:
	add	x25, x25, _gStage@PAGEOFF+10752
	ldr	w2, [x25]
Lloh410:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh411:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh412:
	adrp	x8, l__unnamed_cfstring_.89@PAGE
Lloh413:
	add	x8, x8, l__unnamed_cfstring_.89@PAGEOFF
	str	x0, [sp, #56]
	str	x8, [sp, #16]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
	mov	w8, #45072                      ; =0xb010
	add	x8, x25, x8
	ldr	w2, [x8]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh414:
	adrp	x8, l__unnamed_cfstring_.92@PAGE
Lloh415:
	add	x8, x8, l__unnamed_cfstring_.92@PAGEOFF
	str	x0, [sp, #64]
	str	x8, [sp, #24]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
	mov	w8, #51224                      ; =0xc818
	add	x8, x25, x8
	ldr	w2, [x8]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh416:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh417:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x0, [sp, #72]
	str	x8, [sp, #32]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
	mov	w8, #38920                      ; =0x9808
	add	x8, x25, x8
	ldr	w2, [x8]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh418:
	adrp	x8, l__unnamed_cfstring_.98@PAGE
Lloh419:
	add	x8, x8, l__unnamed_cfstring_.98@PAGEOFF
	str	x0, [sp, #80]
	str	x8, [sp, #40]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
	mov	w8, #51228                      ; =0xc81c
	add	x8, x25, x8
	ldr	w2, [x8]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh420:
	adrp	x8, l__unnamed_cfstring_.101@PAGE
Lloh421:
	add	x8, x8, l__unnamed_cfstring_.101@PAGEOFF
	str	x0, [sp, #88]
	str	x8, [sp, #48]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
	mov	w8, #51232                      ; =0xc820
	add	x8, x25, x8
	ldr	w2, [x8]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #96]
Lloh422:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
Lloh423:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Lloh424:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh425:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	add	x2, sp, #56
	add	x3, sp, #8
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-72]
Lloh426:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh427:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh428:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB19_2
; %bb.1:
	mov	x0, x21
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #192
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp612
	brk	#0xc471
Ltmp612:
	b	_objc_autoreleaseReturnValue
LBB19_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh426, Lloh427, Lloh428
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpAdrp	Lloh422, Lloh424
	.loh AdrpLdr	Lloh422, Lloh423
	.loh AdrpAdd	Lloh420, Lloh421
	.loh AdrpAdd	Lloh418, Lloh419
	.loh AdrpAdd	Lloh416, Lloh417
	.loh AdrpAdd	Lloh414, Lloh415
	.loh AdrpAdd	Lloh412, Lloh413
	.loh AdrpLdr	Lloh410, Lloh411
	.loh AdrpAdd	Lloh408, Lloh409
	.loh AdrpAdd	Lloh406, Lloh407
	.loh AdrpLdrGotLdr	Lloh403, Lloh404, Lloh405
	.cfi_endproc
                                        ; -- End function
	.globl	_overlay_hud_status             ; -- Begin function overlay_hud_status
	.p2align	2
_overlay_hud_status:                    ; @overlay_hud_status
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	sub	sp, sp, #352
	stp	d13, d12, [sp, #208]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #224]            ; 16-byte Folded Spill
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
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
Lloh429:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh430:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh431:
	ldr	x8, [x8]
	stur	x8, [x29, #-144]
Lloh432:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGE
Lloh433:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGEOFF]
Lloh434:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh435:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh436:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh437:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
Lloh438:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh439:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh440:
	adrp	x3, l__unnamed_cfstring_.110@PAGE
Lloh441:
	add	x3, x3, l__unnamed_cfstring_.110@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh442:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh443:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh444:
	ldr	w8, [x8]
	cmp	w8, #0
	cset	w2, ne
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh446:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh447:
	adrp	x3, l__unnamed_cfstring_.117@PAGE
Lloh448:
	add	x3, x3, l__unnamed_cfstring_.117@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh449:
	adrp	x8, _gHUDWindow@PAGE
Lloh450:
	ldr	x8, [x8, _gHUDWindow@PAGEOFF]
	cmp	x8, #0
Lloh451:
	adrp	x8, _gHUDRoot@PAGE
Lloh452:
	ldr	x8, [x8, _gHUDRoot@PAGEOFF]
	ccmp	x8, #0, #4, ne
	cset	w2, ne
	str	x22, [sp, #40]                  ; 8-byte Folded Spill
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh453:
	adrp	x3, l__unnamed_cfstring_.120@PAGE
Lloh454:
	add	x3, x3, l__unnamed_cfstring_.120@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	bl	_overlay_hud_stage_counts
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh455:
	adrp	x3, l__unnamed_cfstring_.123@PAGE
Lloh456:
	add	x3, x3, l__unnamed_cfstring_.123@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh457:
	adrp	x8, l__unnamed_cfstring_.83@PAGE
Lloh458:
	add	x8, x8, l__unnamed_cfstring_.83@PAGEOFF
	str	x8, [sp, #112]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh459:
	adrp	x8, _gLastBoxes@PAGE
Lloh460:
	ldr	w2, [x8, _gLastBoxes@PAGEOFF]
Lloh461:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh462:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #152]
Lloh463:
	adrp	x8, l__unnamed_cfstring_.89@PAGE
Lloh464:
	add	x8, x8, l__unnamed_cfstring_.89@PAGEOFF
	str	x8, [sp, #120]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh465:
	adrp	x8, _gLastLines@PAGE
Lloh466:
	ldr	w2, [x8, _gLastLines@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #160]
Lloh467:
	adrp	x8, l__unnamed_cfstring_.92@PAGE
Lloh468:
	add	x8, x8, l__unnamed_cfstring_.92@PAGEOFF
	str	x8, [sp, #128]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh469:
	adrp	x8, _gLastCircles@PAGE
Lloh470:
	ldr	w2, [x8, _gLastCircles@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #168]
Lloh471:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh472:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #136]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh473:
	adrp	x8, _gLastTexts@PAGE
Lloh474:
	ldr	w2, [x8, _gLastTexts@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #176]
Lloh475:
	adrp	x8, l__unnamed_cfstring_.126@PAGE
Lloh476:
	add	x8, x8, l__unnamed_cfstring_.126@PAGEOFF
	str	x8, [sp, #144]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh477:
	adrp	x8, _gLastRendered@PAGE
Lloh478:
	ldr	w2, [x8, _gLastRendered@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #184]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Lloh479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh480:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
Ltmp435:
	add	x2, sp, #152
	add	x3, sp, #112
	mov	x1, x23
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp436:
; %bb.1:
Ltmp437:
	mov	x21, x0
Lloh481:
	adrp	x3, l__unnamed_cfstring_.129@PAGE
Lloh482:
	add	x3, x3, l__unnamed_cfstring_.129@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp438:
; %bb.2:
Ltmp439:
	mov	x0, x21
	bl	_objc_release
Ltmp440:
; %bb.3:
Ltmp441:
	mov	x0, x28
	bl	_objc_release
Ltmp442:
; %bb.4:
Ltmp443:
	mov	x0, x27
	bl	_objc_release
Ltmp444:
; %bb.5:
Ltmp445:
	mov	x0, x26
	bl	_objc_release
Ltmp446:
; %bb.6:
Ltmp447:
	mov	x0, x25
	bl	_objc_release
Ltmp448:
; %bb.7:
Ltmp449:
	mov	x0, x24
	bl	_objc_release
Ltmp450:
; %bb.8:
Lloh483:
	adrp	x8, l__unnamed_cfstring_.132@PAGE
Lloh484:
	add	x8, x8, l__unnamed_cfstring_.132@PAGEOFF
	str	x8, [sp, #48]
Lloh485:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh486:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh487:
	adrp	x8, _gShapePool@PAGE
Lloh488:
	ldr	x0, [x8, _gShapePool@PAGEOFF]
Lloh489:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh490:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp451:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp452:
; %bb.9:
	mov	x2, x0
Lloh491:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh492:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
Ltmp453:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp454:
; %bb.10:
	mov	x24, x0
	str	x0, [sp, #80]
Lloh493:
	adrp	x8, l__unnamed_cfstring_.137@PAGE
Lloh494:
	add	x8, x8, l__unnamed_cfstring_.137@PAGEOFF
	str	x8, [sp, #56]
Lloh495:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh496:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh497:
	adrp	x8, _gShapeUsed@PAGE
Lloh498:
	ldr	x2, [x8, _gShapeUsed@PAGEOFF]
Ltmp455:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp456:
; %bb.11:
	mov	x25, x0
	add	x28, sp, #80
	stur	x0, [x28, #8]
Lloh499:
	adrp	x8, l__unnamed_cfstring_.140@PAGE
Lloh500:
	add	x8, x8, l__unnamed_cfstring_.140@PAGEOFF
	str	x8, [sp, #64]
Lloh501:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh502:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh503:
	adrp	x8, _gTextPool@PAGE
Lloh504:
	ldr	x0, [x8, _gTextPool@PAGEOFF]
Ltmp457:
	mov	x1, x26
	bl	_objc_msgSend
Ltmp458:
; %bb.12:
Ltmp459:
	mov	x2, x0
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp460:
; %bb.13:
	mov	x26, x0
	stur	x0, [x28, #16]
Lloh505:
	adrp	x8, l__unnamed_cfstring_.143@PAGE
Lloh506:
	add	x8, x8, l__unnamed_cfstring_.143@PAGEOFF
	str	x8, [sp, #72]
Lloh507:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh508:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh509:
	adrp	x8, _gTextUsed@PAGE
Lloh510:
	ldr	x2, [x8, _gTextUsed@PAGEOFF]
Ltmp461:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp462:
; %bb.14:
	mov	x27, x0
	add	x8, sp, #80
	stur	x0, [x8, #24]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Ltmp463:
	add	x2, sp, #80
	add	x3, sp, #48
	mov	x1, x23
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp464:
; %bb.15:
Ltmp465:
	mov	x21, x0
Lloh511:
	adrp	x3, l__unnamed_cfstring_.146@PAGE
Lloh512:
	add	x3, x3, l__unnamed_cfstring_.146@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp466:
; %bb.16:
Ltmp467:
	mov	x0, x21
	bl	_objc_release
Ltmp468:
; %bb.17:
Ltmp469:
	mov	x0, x27
	bl	_objc_release
Ltmp470:
; %bb.18:
Ltmp471:
	mov	x0, x26
	bl	_objc_release
Ltmp472:
; %bb.19:
Ltmp473:
	mov	x0, x25
	bl	_objc_release
Ltmp474:
; %bb.20:
Ltmp475:
	mov	x0, x24
	bl	_objc_release
Ltmp476:
; %bb.21:
Lloh513:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh514:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh515:
	adrp	x8, _gCommittedOnce@PAGE
	ldrb	w2, [x8, _gCommittedOnce@PAGEOFF]
Lloh516:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.148@PAGE
Lloh517:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.148@PAGEOFF]
Ltmp477:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp478:
; %bb.22:
Ltmp479:
	mov	x21, x0
Lloh518:
	adrp	x3, l__unnamed_cfstring_.151@PAGE
Lloh519:
	add	x3, x3, l__unnamed_cfstring_.151@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp480:
; %bb.23:
Ltmp481:
	mov	x0, x21
	bl	_objc_release
Ltmp482:
; %bb.24:
Lloh520:
	adrp	x8, _gLastError@PAGE
Lloh521:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh522:
	adrp	x9, l__unnamed_cfstring_.62@PAGE
Lloh523:
	add	x9, x9, l__unnamed_cfstring_.62@PAGEOFF
	cmp	x8, #0
	csel	x2, x9, x8, eq
Ltmp483:
Lloh524:
	adrp	x3, l__unnamed_cfstring_.154@PAGE
Lloh525:
	add	x3, x3, l__unnamed_cfstring_.154@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp484:
; %bb.25:
Lloh526:
	adrp	x8, _gHUDWindow@PAGE
Lloh527:
	ldr	x0, [x8, _gHUDWindow@PAGEOFF]
	cbz	x0, LBB20_76
; %bb.26:
Lloh528:
	adrp	x8, _gHUDRoot@PAGE
Lloh529:
	ldr	x8, [x8, _gHUDRoot@PAGEOFF]
	cbz	x8, LBB20_76
; %bb.27:
Lloh530:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh531:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
Ltmp487:
	bl	_objc_msgSend
Ltmp488:
; %bb.28:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh532:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGE
Lloh533:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGEOFF]
Ltmp490:
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp491:
; %bb.29:
	mov	x22, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x21, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh534:
	adrp	x8, _gHUDWindow@PAGE
Lloh535:
	ldr	x0, [x8, _gHUDWindow@PAGEOFF]
Ltmp492:
	bl	_hud_remote_id
Ltmp493:
; %bb.30:
Lloh536:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh537:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp494:
	str	x0, [sp]
Lloh538:
	adrp	x2, l__unnamed_cfstring_.159@PAGE
Lloh539:
	add	x2, x2, l__unnamed_cfstring_.159@PAGEOFF
	mov	x0, x21
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp495:
; %bb.31:
Ltmp496:
	mov	x21, x0
Lloh540:
	adrp	x3, l__unnamed_cfstring_.162@PAGE
Lloh541:
	add	x3, x3, l__unnamed_cfstring_.162@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp497:
; %bb.32:
Ltmp498:
	mov	x0, x21
	bl	_objc_release
Ltmp499:
; %bb.33:
Ltmp500:
Lloh542:
	adrp	x2, l__unnamed_cfstring_.165@PAGE
Lloh543:
	add	x2, x2, l__unnamed_cfstring_.165@PAGEOFF
Lloh544:
	adrp	x3, l__unnamed_cfstring_.168@PAGE
Lloh545:
	add	x3, x3, l__unnamed_cfstring_.168@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
Ltmp501:
; %bb.34:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp502:
	stp	d10, d11, [sp, #16]
	stp	d8, d9, [sp]
Lloh546:
	adrp	x2, l__unnamed_cfstring_.313@PAGE
Lloh547:
	add	x2, x2, l__unnamed_cfstring_.313@PAGEOFF
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp503:
; %bb.35:
Ltmp504:
	mov	x21, x0
Lloh548:
	adrp	x3, l__unnamed_cfstring_.171@PAGE
Lloh549:
	add	x3, x3, l__unnamed_cfstring_.171@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp505:
; %bb.36:
Ltmp506:
	mov	x0, x21
	bl	_objc_release
Ltmp507:
; %bb.37:
Lloh550:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh551:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh552:
	adrp	x8, _gHUDWindow@PAGE
Lloh553:
	ldr	x0, [x8, _gHUDWindow@PAGEOFF]
Lloh554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh555:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Ltmp508:
	bl	_objc_msgSend
Ltmp509:
; %bb.38:
Lloh556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh557:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp510:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp511:
; %bb.39:
Ltmp512:
	mov	x21, x0
Lloh558:
	adrp	x3, l__unnamed_cfstring_.178@PAGE
Lloh559:
	add	x3, x3, l__unnamed_cfstring_.178@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp513:
; %bb.40:
Ltmp514:
	mov	x0, x21
	bl	_objc_release
Ltmp515:
; %bb.41:
Lloh560:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh561:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh562:
	adrp	x8, _gHUDWindow@PAGE
Lloh563:
	ldr	x0, [x8, _gHUDWindow@PAGEOFF]
Lloh564:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh565:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
Ltmp516:
	bl	_objc_msgSend
Ltmp517:
; %bb.42:
Ltmp518:
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp519:
; %bb.43:
Ltmp520:
	mov	x21, x0
Lloh566:
	adrp	x3, l__unnamed_cfstring_.183@PAGE
Lloh567:
	add	x3, x3, l__unnamed_cfstring_.183@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp521:
; %bb.44:
Ltmp522:
	mov	x0, x21
	bl	_objc_release
Ltmp523:
; %bb.45:
Lloh568:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh569:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh570:
	adrp	x8, _gHUDWindow@PAGE
Lloh571:
	ldr	x0, [x8, _gHUDWindow@PAGEOFF]
Lloh572:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.185@PAGE
Lloh573:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.185@PAGEOFF]
Ltmp524:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp525:
; %bb.46:
Ltmp526:
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp527:
; %bb.47:
Ltmp528:
	mov	x21, x0
Lloh574:
	adrp	x3, l__unnamed_cfstring_.188@PAGE
Lloh575:
	add	x3, x3, l__unnamed_cfstring_.188@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp529:
; %bb.48:
Ltmp530:
	mov	x0, x21
	bl	_objc_release
Ltmp531:
; %bb.49:
Ltmp532:
Lloh576:
	adrp	x2, l__unnamed_cfstring_.191@PAGE
Lloh577:
	add	x2, x2, l__unnamed_cfstring_.191@PAGEOFF
Lloh578:
	adrp	x3, l__unnamed_cfstring_.194@PAGE
Lloh579:
	add	x3, x3, l__unnamed_cfstring_.194@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
Ltmp533:
; %bb.50:
Lloh580:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh581:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh582:
	adrp	x8, _gHUDRoot@PAGE
Lloh583:
	ldr	x0, [x8, _gHUDRoot@PAGEOFF]
Ltmp534:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp535:
; %bb.51:
Ltmp536:
	mov	x2, x0
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp537:
; %bb.52:
Ltmp538:
	mov	x21, x0
Lloh584:
	adrp	x3, l__unnamed_cfstring_.197@PAGE
Lloh585:
	add	x3, x3, l__unnamed_cfstring_.197@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp539:
; %bb.53:
Ltmp540:
	mov	x0, x21
	bl	_objc_release
Ltmp541:
; %bb.54:
Lloh586:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh587:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh588:
	adrp	x8, _gHUDWindow@PAGE
Lloh589:
	ldr	x25, [x8, _gHUDWindow@PAGEOFF]
Ltmp542:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_CGRectGetMidX
Ltmp543:
; %bb.55:
Ltmp544:
	mov.16b	v12, v0
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_CGRectGetMidY
Ltmp545:
; %bb.56:
	mov.16b	v1, v0
Lloh590:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh591:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
Ltmp546:
	mov	x0, x25
	mov	x1, x23
	mov.16b	v0, v12
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp547:
; %bb.57:
	mov	x25, x0
	cmp	x0, #0
	cset	w2, eq
Ltmp548:
	mov	x0, x24
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp549:
; %bb.58:
Ltmp550:
	mov	x21, x0
Lloh592:
	adrp	x3, l__unnamed_cfstring_.201@PAGE
Lloh593:
	add	x3, x3, l__unnamed_cfstring_.201@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp551:
; %bb.59:
Ltmp552:
	mov	x0, x21
	bl	_objc_release
Ltmp553:
; %bb.60:
Ltmp554:
	mov	x0, x25
	bl	_objc_release
Ltmp555:
; %bb.61:
Lloh594:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh595:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh596:
	adrp	x8, _gHUDRoot@PAGE
Lloh597:
	ldr	x25, [x8, _gHUDRoot@PAGEOFF]
Ltmp556:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_CGRectGetMidX
Ltmp557:
; %bb.62:
Ltmp558:
	mov.16b	v12, v0
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_CGRectGetMidY
Ltmp559:
; %bb.63:
Ltmp560:
	mov.16b	v1, v0
	mov	x0, x25
	mov	x1, x23
	mov.16b	v0, v12
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp561:
; %bb.64:
	mov	x23, x0
	cmp	x0, #0
	cset	w2, eq
Ltmp562:
	mov	x0, x24
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp563:
; %bb.65:
Ltmp564:
	mov	x21, x0
Lloh598:
	adrp	x3, l__unnamed_cfstring_.204@PAGE
Lloh599:
	add	x3, x3, l__unnamed_cfstring_.204@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp565:
; %bb.66:
Ltmp566:
	mov	x0, x21
	bl	_objc_release
Ltmp567:
; %bb.67:
Ltmp568:
	mov	x0, x23
	bl	_objc_release
Ltmp569:
; %bb.68:
Ltmp570:
Lloh600:
	adrp	x3, l__unnamed_cfstring_.207@PAGE
Lloh601:
	add	x3, x3, l__unnamed_cfstring_.207@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp571:
; %bb.69:
Lloh602:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh603:
	ldr	x25, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh604:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh605:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
Ltmp572:
Lloh606:
	adrp	x2, l__unnamed_cfstring_.201@PAGE
Lloh607:
	add	x2, x2, l__unnamed_cfstring_.201@PAGEOFF
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp573:
; %bb.70:
	mov	x23, x0
	cbz	x0, LBB20_77
; %bb.71:
Ltmp574:
Lloh608:
	adrp	x2, l__unnamed_cfstring_.204@PAGE
Lloh609:
	add	x2, x2, l__unnamed_cfstring_.204@PAGEOFF
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp575:
; %bb.72:
	mov	x24, x0
	cbz	x0, LBB20_78
; %bb.73:
Ltmp576:
Lloh610:
	adrp	x2, l__unnamed_cfstring_.188@PAGE
Lloh611:
	add	x2, x2, l__unnamed_cfstring_.188@PAGEOFF
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp577:
; %bb.74:
	mov	x26, x0
Lloh612:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh613:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
Ltmp578:
	bl	_objc_msgSend
Ltmp579:
; %bb.75:
	eor	w2, w0, #0x1
	mov	w27, #1                         ; =0x1
	b	LBB20_80
LBB20_76:
Ltmp485:
Lloh614:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh615:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh616:
	adrp	x3, l__unnamed_cfstring_.214@PAGE
Lloh617:
	add	x3, x3, l__unnamed_cfstring_.214@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp486:
	b	LBB20_89
LBB20_77:
	mov	w27, #0                         ; =0x0
	mov	w2, #0                          ; =0x0
                                        ; implicit-def: $x24
	b	LBB20_79
LBB20_78:
	mov	w27, #0                         ; =0x0
	mov	w2, #0                          ; =0x0
LBB20_79:
                                        ; implicit-def: $x26
LBB20_80:
Ltmp580:
	mov	x0, x25
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp581:
; %bb.81:
Ltmp582:
	mov	x21, x0
Lloh618:
	adrp	x3, l__unnamed_cfstring_.214@PAGE
Lloh619:
	add	x3, x3, l__unnamed_cfstring_.214@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp583:
; %bb.82:
Ltmp594:
	mov	x0, x21
	bl	_objc_release
Ltmp595:
; %bb.83:
	cbz	w27, LBB20_85
; %bb.84:
Ltmp596:
	mov	x0, x26
	bl	_objc_release
Ltmp597:
LBB20_85:
	cbz	x23, LBB20_87
; %bb.86:
Ltmp598:
	mov	x0, x24
	bl	_objc_release
Ltmp599:
LBB20_87:
Ltmp600:
	mov	x0, x23
	bl	_objc_release
Ltmp601:
; %bb.88:
Ltmp602:
	mov	x0, x22
	bl	_objc_release
Ltmp603:
LBB20_89:
	ldur	x8, [x29, #-144]
Lloh620:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh621:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh622:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB20_91
; %bb.90:
	mov	x0, x19
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #240]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #224]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #352
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp613
	brk	#0xc471
Ltmp613:
	b	_objc_autoreleaseReturnValue
LBB20_91:
	bl	___stack_chk_fail
LBB20_92:
Ltmp489:
	b	LBB20_94
LBB20_93:
Ltmp584:
LBB20_94:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB20_102
; %bb.95:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Lloh623:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh624:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh626:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp585:
	str	x21, [sp]
Lloh627:
	adrp	x2, l__unnamed_cfstring_.217@PAGE
Lloh628:
	add	x2, x2, l__unnamed_cfstring_.217@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp586:
; %bb.96:
Ltmp587:
	mov	x22, x0
Lloh629:
	adrp	x3, l__unnamed_cfstring_.154@PAGE
Lloh630:
	add	x3, x3, l__unnamed_cfstring_.154@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp588:
; %bb.97:
Ltmp590:
	mov	x0, x22
	bl	_objc_release
Ltmp591:
; %bb.98:
Ltmp592:
	mov	x0, x21
	bl	_objc_release
Ltmp593:
; %bb.99:
	bl	_objc_end_catch
	b	LBB20_89
LBB20_100:
Ltmp589:
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB20_102
LBB20_101:
Ltmp604:
	mov	x21, x0
LBB20_102:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpAdd	Lloh475, Lloh476
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpAdd	Lloh471, Lloh472
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdd	Lloh463, Lloh464
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpAdrp	Lloh459, Lloh461
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpAdd	Lloh457, Lloh458
	.loh AdrpAdd	Lloh455, Lloh456
	.loh AdrpAdd	Lloh453, Lloh454
	.loh AdrpLdr	Lloh451, Lloh452
	.loh AdrpLdr	Lloh449, Lloh450
	.loh AdrpAdd	Lloh447, Lloh448
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpLdrGotLdr	Lloh442, Lloh443, Lloh444
	.loh AdrpAdd	Lloh440, Lloh441
	.loh AdrpLdrGot	Lloh438, Lloh439
	.loh AdrpLdr	Lloh436, Lloh437
	.loh AdrpLdr	Lloh434, Lloh435
	.loh AdrpAdrp	Lloh432, Lloh434
	.loh AdrpLdr	Lloh432, Lloh433
	.loh AdrpLdrGotLdr	Lloh429, Lloh430, Lloh431
	.loh AdrpAdd	Lloh481, Lloh482
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdrp	Lloh487, Lloh489
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpAdrp	Lloh485, Lloh487
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpAdd	Lloh483, Lloh484
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpAdrp	Lloh495, Lloh497
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpAdd	Lloh493, Lloh494
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpAdrp	Lloh501, Lloh503
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpAdd	Lloh499, Lloh500
	.loh AdrpLdr	Lloh509, Lloh510
	.loh AdrpAdrp	Lloh507, Lloh509
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpAdd	Lloh505, Lloh506
	.loh AdrpAdd	Lloh511, Lloh512
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpAdrp	Lloh515, Lloh516
	.loh AdrpAdrp	Lloh513, Lloh515
	.loh AdrpLdr	Lloh513, Lloh514
	.loh AdrpAdd	Lloh518, Lloh519
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpLdr	Lloh526, Lloh527
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpLdr	Lloh530, Lloh531
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpAdd	Lloh538, Lloh539
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpAdd	Lloh540, Lloh541
	.loh AdrpAdd	Lloh544, Lloh545
	.loh AdrpAdd	Lloh542, Lloh543
	.loh AdrpAdd	Lloh546, Lloh547
	.loh AdrpAdd	Lloh548, Lloh549
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpAdrp	Lloh552, Lloh554
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpAdrp	Lloh550, Lloh552
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpAdd	Lloh558, Lloh559
	.loh AdrpLdr	Lloh564, Lloh565
	.loh AdrpAdrp	Lloh562, Lloh564
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpAdrp	Lloh560, Lloh562
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpAdd	Lloh566, Lloh567
	.loh AdrpLdr	Lloh572, Lloh573
	.loh AdrpAdrp	Lloh570, Lloh572
	.loh AdrpLdr	Lloh570, Lloh571
	.loh AdrpAdrp	Lloh568, Lloh570
	.loh AdrpLdr	Lloh568, Lloh569
	.loh AdrpAdd	Lloh574, Lloh575
	.loh AdrpAdd	Lloh578, Lloh579
	.loh AdrpAdd	Lloh576, Lloh577
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpAdrp	Lloh580, Lloh582
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpAdd	Lloh584, Lloh585
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpAdrp	Lloh586, Lloh588
	.loh AdrpLdr	Lloh586, Lloh587
	.loh AdrpLdr	Lloh590, Lloh591
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpLdr	Lloh596, Lloh597
	.loh AdrpAdrp	Lloh594, Lloh596
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpAdd	Lloh598, Lloh599
	.loh AdrpAdd	Lloh600, Lloh601
	.loh AdrpAdd	Lloh606, Lloh607
	.loh AdrpLdr	Lloh604, Lloh605
	.loh AdrpAdrp	Lloh602, Lloh604
	.loh AdrpLdr	Lloh602, Lloh603
	.loh AdrpAdd	Lloh608, Lloh609
	.loh AdrpAdd	Lloh610, Lloh611
	.loh AdrpLdr	Lloh612, Lloh613
	.loh AdrpAdd	Lloh616, Lloh617
	.loh AdrpLdrGot	Lloh614, Lloh615
	.loh AdrpAdd	Lloh618, Lloh619
	.loh AdrpLdrGotLdr	Lloh620, Lloh621, Lloh622
	.loh AdrpAdd	Lloh627, Lloh628
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpAdrp	Lloh623, Lloh625
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpAdd	Lloh629, Lloh630
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table20:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp435-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp435
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp435-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp484-Ltmp435                ;   Call between Ltmp435 and Ltmp484
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp487-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp488-Ltmp487                ;   Call between Ltmp487 and Ltmp488
	.uleb128 Ltmp489-Lfunc_begin5           ;     jumps to Ltmp489
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp490-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp497-Ltmp490                ;   Call between Ltmp490 and Ltmp497
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp498-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp499-Ltmp498                ;   Call between Ltmp498 and Ltmp499
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp500-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp505-Ltmp500                ;   Call between Ltmp500 and Ltmp505
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp506-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp507-Ltmp506                ;   Call between Ltmp506 and Ltmp507
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp508-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp513-Ltmp508                ;   Call between Ltmp508 and Ltmp513
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp514-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp515-Ltmp514                ;   Call between Ltmp514 and Ltmp515
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp516-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp521-Ltmp516                ;   Call between Ltmp516 and Ltmp521
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp522-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp523-Ltmp522                ;   Call between Ltmp522 and Ltmp523
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp524-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp529-Ltmp524                ;   Call between Ltmp524 and Ltmp529
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp530-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp531-Ltmp530                ;   Call between Ltmp530 and Ltmp531
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp532-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp539-Ltmp532                ;   Call between Ltmp532 and Ltmp539
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp540-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp541-Ltmp540                ;   Call between Ltmp540 and Ltmp541
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp542-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Ltmp551-Ltmp542                ;   Call between Ltmp542 and Ltmp551
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp552-Lfunc_begin5           ; >> Call Site 17 <<
	.uleb128 Ltmp555-Ltmp552                ;   Call between Ltmp552 and Ltmp555
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp556-Lfunc_begin5           ; >> Call Site 18 <<
	.uleb128 Ltmp565-Ltmp556                ;   Call between Ltmp556 and Ltmp565
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp566-Lfunc_begin5           ; >> Call Site 19 <<
	.uleb128 Ltmp569-Ltmp566                ;   Call between Ltmp566 and Ltmp569
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp570-Lfunc_begin5           ; >> Call Site 20 <<
	.uleb128 Ltmp579-Ltmp570                ;   Call between Ltmp570 and Ltmp579
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp485-Lfunc_begin5           ; >> Call Site 21 <<
	.uleb128 Ltmp486-Ltmp485                ;   Call between Ltmp485 and Ltmp486
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp580-Lfunc_begin5           ; >> Call Site 22 <<
	.uleb128 Ltmp583-Ltmp580                ;   Call between Ltmp580 and Ltmp583
	.uleb128 Ltmp584-Lfunc_begin5           ;     jumps to Ltmp584
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp594-Lfunc_begin5           ; >> Call Site 23 <<
	.uleb128 Ltmp603-Ltmp594                ;   Call between Ltmp594 and Ltmp603
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp603-Lfunc_begin5           ; >> Call Site 24 <<
	.uleb128 Ltmp585-Ltmp603                ;   Call between Ltmp603 and Ltmp585
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp585-Lfunc_begin5           ; >> Call Site 25 <<
	.uleb128 Ltmp588-Ltmp585                ;   Call between Ltmp585 and Ltmp588
	.uleb128 Ltmp589-Lfunc_begin5           ;     jumps to Ltmp589
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp590-Lfunc_begin5           ; >> Call Site 26 <<
	.uleb128 Ltmp593-Ltmp590                ;   Call between Ltmp590 and Ltmp593
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp593-Lfunc_begin5           ; >> Call Site 27 <<
	.uleb128 Lfunc_end5-Ltmp593             ;   Call between Ltmp593 and Lfunc_end5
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
Ltmp614:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp614
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_overlay_hud_last_error         ; -- Begin function overlay_hud_last_error
	.p2align	2
_overlay_hud_last_error:                ; @overlay_hud_last_error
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
Lloh631:
	adrp	x8, _gLastError@PAGE
Lloh632:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh633:
	adrp	x9, l__unnamed_cfstring_.62@PAGE
Lloh634:
	add	x9, x9, l__unnamed_cfstring_.62@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp615
	brk	#0xc471
Ltmp615:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh633, Lloh634
	.loh AdrpLdr	Lloh631, Lloh632
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"OverlayHUDWindow"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_OverlayHUDWindow"
__OBJC_METACLASS_RO_$_OverlayHUDWindow:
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
	.globl	_OBJC_METACLASS_$_OverlayHUDWindow ; @"OBJC_METACLASS_$_OverlayHUDWindow"
	.p2align	3, 0x0
_OBJC_METACLASS_$_OverlayHUDWindow:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_OverlayHUDWindow@AUTH(da,25080,addr)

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
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_OverlayHUDWindow"
__OBJC_$_INSTANCE_METHODS_OverlayHUDWindow:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[OverlayHUDWindow hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[OverlayHUDWindow pointInside:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_OverlayHUDWindow"
__OBJC_CLASS_RO_$_OverlayHUDWindow:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_OverlayHUDWindow@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_OverlayHUDWindow  ; @"OBJC_CLASS_$_OverlayHUDWindow"
	.p2align	3, 0x0
_OBJC_CLASS_$_OverlayHUDWindow:
	.quad	_OBJC_METACLASS_$_OverlayHUDWindow@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_OverlayHUDWindow@AUTH(da,25080,addr)

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.3:                   ; @OBJC_CLASS_NAME_.3
	.asciz	"OverlayHUDView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_OverlayHUDView"
__OBJC_METACLASS_RO_$_OverlayHUDView:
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
	.globl	_OBJC_METACLASS_$_OverlayHUDView ; @"OBJC_METACLASS_$_OverlayHUDView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_OverlayHUDView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_OverlayHUDView@AUTH(da,25080,addr)

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_OverlayHUDView"
__OBJC_$_INSTANCE_METHODS_OverlayHUDView:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[OverlayHUDView hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[OverlayHUDView pointInside:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_OverlayHUDView"
__OBJC_CLASS_RO_$_OverlayHUDView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.3
	.quad	__OBJC_$_INSTANCE_METHODS_OverlayHUDView@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_OverlayHUDView    ; @"OBJC_CLASS_$_OverlayHUDView"
	.p2align	3, 0x0
_OBJC_CLASS_$_OverlayHUDView:
	.quad	_OBJC_METACLASS_$_OverlayHUDView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_OverlayHUDView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"not injected: tap Inject on the Log tab first (or run_action inject)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	68                              ; 0x44

.zerofill __DATA,__bss,_gHUDWindow,8,3  ; @gHUDWindow
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.7:                               ; @.str.7
	.asciz	"overlay show: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.8
l__unnamed_cfstring_.8:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.7
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

.zerofill __DATA,__bss,_gHUDRoot,8,3    ; @gHUDRoot
.zerofill __DATA,__bss,_gShapePool,8,3  ; @gShapePool
.zerofill __DATA,__bss,_gTextPool,8,3   ; @gTextPool
.zerofill __DATA,__bss,_gShapeUsed,8,3  ; @gShapeUsed
.zerofill __DATA,__bss,_gTextUsed,8,3   ; @gTextUsed
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"removeFromSuperlayer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__TEXT,__cstring,cstring_literals
l_.str.18:                              ; @.str.18
	.asciz	"[mcp][hud] overlay hidden id=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.19
l__unnamed_cfstring_.19:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.18
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.21:                              ; @.str.21
	.asciz	"overlay hide: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.22
l__unnamed_cfstring_.22:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.21
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gLastRendered,4,2 ; @gLastRendered
.zerofill __DATA,__bss,_gLastTexts,4,2  ; @gLastTexts
.zerofill __DATA,__bss,_gLastCircles,4,2 ; @gLastCircles
.zerofill __DATA,__bss,_gLastLines,4,2  ; @gLastLines
.zerofill __DATA,__bss,_gLastBoxes,4,2  ; @gLastBoxes
.zerofill __DATA,__bss,_gStage,61992,3  ; @gStage
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__cstring,cstring_literals
l_.str.28:                              ; @.str.28
	.asciz	"hud clear: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.29
l__unnamed_cfstring_.29:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.28
	.quad	13                              ; 0xd

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.30"
_OBJC_CLASSLIST_REFERENCES_$_.30:
	.quad	_OBJC_CLASS_$_CATransaction

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"begin"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"setDisableActions:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.35"
_OBJC_CLASSLIST_REFERENCES_$_.35:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"bezierPathWithRect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

.zerofill __DATA,__bss,_gClearColor,8,3 ; @gClearColor
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"bezierPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.52:               ; @OBJC_METH_VAR_NAME_.52
	.asciz	"moveToPoint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.53
_OBJC_SELECTOR_REFERENCES_.53:
	.quad	l_OBJC_METH_VAR_NAME_.52

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"addLineToPoint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.55
_OBJC_SELECTOR_REFERENCES_.55:
	.quad	l_OBJC_METH_VAR_NAME_.54

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.56:               ; @OBJC_METH_VAR_NAME_.56
	.asciz	"bezierPathWithOvalInRect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.57
_OBJC_SELECTOR_REFERENCES_.57:
	.quad	l_OBJC_METH_VAR_NAME_.56

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.58:               ; @OBJC_METH_VAR_NAME_.58
	.asciz	"initWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.59
_OBJC_SELECTOR_REFERENCES_.59:
	.quad	l_OBJC_METH_VAR_NAME_.58

	.section	__TEXT,__cstring,cstring_literals
l_.str.61:                              ; @.str.61
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.62
l__unnamed_cfstring_.62:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.61
	.quad	0                               ; 0x0

.zerofill __DATA,__bss,_gHUDBounds.0,8,3 ; @gHUDBounds.0
.zerofill __DATA,__bss,_gHUDBounds.1,8,3 ; @gHUDBounds.1
.zerofill __DATA,__bss,_gHUDBounds.2,8,3 ; @gHUDBounds.2
.zerofill __DATA,__bss,_gHUDBounds.3,8,3 ; @gHUDBounds.3
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"setString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"setFontSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"setForegroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

.zerofill __DATA,__bss,_gCommittedOnce,1,0 ; @gCommittedOnce
.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"commit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.73:               ; @OBJC_METH_VAR_NAME_.73
	.asciz	"flush"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.74
_OBJC_SELECTOR_REFERENCES_.74:
	.quad	l_OBJC_METH_VAR_NAME_.73

	.section	__TEXT,__cstring,cstring_literals
l_.str.76:                              ; @.str.76
	.asciz	"%d primitive(s) could not be rendered"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.77
l__unnamed_cfstring_.77:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.76
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"hud commit: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.82:                              ; @.str.82
	.asciz	"boxes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.83
l__unnamed_cfstring_.83:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.82
	.quad	5                               ; 0x5

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.84"
_OBJC_CLASSLIST_REFERENCES_$_.84:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.85:               ; @OBJC_METH_VAR_NAME_.85
	.asciz	"numberWithUnsignedInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.86
_OBJC_SELECTOR_REFERENCES_.86:
	.quad	l_OBJC_METH_VAR_NAME_.85

	.section	__TEXT,__cstring,cstring_literals
l_.str.88:                              ; @.str.88
	.asciz	"lines"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.89
l__unnamed_cfstring_.89:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.88
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.91:                              ; @.str.91
	.asciz	"circles"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.92
l__unnamed_cfstring_.92:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.91
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.94:                              ; @.str.94
	.asciz	"texts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.95
l__unnamed_cfstring_.95:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.94
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.97:                              ; @.str.97
	.asciz	"accepted"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.98
l__unnamed_cfstring_.98:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.97
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.100:                             ; @.str.100
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.100
	.quad	7                               ; 0x7

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.102"
_OBJC_CLASSLIST_REFERENCES_$_.102:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.105"
_OBJC_CLASSLIST_REFERENCES_$_.105:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__cstring,cstring_literals
l_.str.109:                             ; @.str.109
	.asciz	"ok"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.110
l__unnamed_cfstring_.110:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.109
	.quad	2                               ; 0x2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.111:              ; @OBJC_METH_VAR_NAME_.111
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.112
_OBJC_SELECTOR_REFERENCES_.112:
	.quad	l_OBJC_METH_VAR_NAME_.111

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.114
_OBJC_SELECTOR_REFERENCES_.114:
	.quad	l_OBJC_METH_VAR_NAME_.113

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	"injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.117
l__unnamed_cfstring_.117:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.116
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"staged"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.125:                             ; @.str.125
	.asciz	"primitives"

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
	.asciz	"rendered"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.129
l__unnamed_cfstring_.129:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.128
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.131:                             ; @.str.131
	.asciz	"shapePool"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.132
l__unnamed_cfstring_.132:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.131
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.133:              ; @OBJC_METH_VAR_NAME_.133
	.asciz	"numberWithUnsignedInteger:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.134
_OBJC_SELECTOR_REFERENCES_.134:
	.quad	l_OBJC_METH_VAR_NAME_.133

	.section	__TEXT,__cstring,cstring_literals
l_.str.136:                             ; @.str.136
	.asciz	"shapeUsed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.137
l__unnamed_cfstring_.137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.136
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.139:                             ; @.str.139
	.asciz	"textPool"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.140
l__unnamed_cfstring_.140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.139
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.142:                             ; @.str.142
	.asciz	"textUsed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.143
l__unnamed_cfstring_.143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.142
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.145:                             ; @.str.145
	.asciz	"layers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.146
l__unnamed_cfstring_.146:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.145
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.147:              ; @OBJC_METH_VAR_NAME_.147
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.148
_OBJC_SELECTOR_REFERENCES_.148:
	.quad	l_OBJC_METH_VAR_NAME_.147

	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"committed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.159
l__unnamed_cfstring_.159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.158
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.161:                             ; @.str.161
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.162
l__unnamed_cfstring_.162:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.161
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"OverlayHUDWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.167:                             ; @.str.167
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.168
l__unnamed_cfstring_.168:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.167
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"frame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"windowLevel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"level"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.178
l__unnamed_cfstring_.178:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.177
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.179:              ; @OBJC_METH_VAR_NAME_.179
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.180
_OBJC_SELECTOR_REFERENCES_.180:
	.quad	l_OBJC_METH_VAR_NAME_.179

	.section	__TEXT,__cstring,cstring_literals
l_.str.182:                             ; @.str.182
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.183
l__unnamed_cfstring_.183:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.182
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.184:              ; @OBJC_METH_VAR_NAME_.184
	.asciz	"isUserInteractionEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.185
_OBJC_SELECTOR_REFERENCES_.185:
	.quad	l_OBJC_METH_VAR_NAME_.184

	.section	__TEXT,__cstring,cstring_literals
l_.str.187:                             ; @.str.187
	.asciz	"userInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.188
l__unnamed_cfstring_.188:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.187
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.190:                             ; @.str.190
	.asciz	"OverlayHUDView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.191
l__unnamed_cfstring_.191:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.190
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.193:                             ; @.str.193
	.asciz	"rootClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.194
l__unnamed_cfstring_.194:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.193
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.196:                             ; @.str.196
	.asciz	"rootUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.197
l__unnamed_cfstring_.197:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.196
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.198
_OBJC_SELECTOR_REFERENCES_.198:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.200:                             ; @.str.200
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.201
l__unnamed_cfstring_.201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.200
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"rootHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.203
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.206:                             ; @.str.206
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.207
l__unnamed_cfstring_.207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.206
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.208:              ; @OBJC_METH_VAR_NAME_.208
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.209
_OBJC_SELECTOR_REFERENCES_.209:
	.quad	l_OBJC_METH_VAR_NAME_.208

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.211
_OBJC_SELECTOR_REFERENCES_.211:
	.quad	l_OBJC_METH_VAR_NAME_.210

	.section	__TEXT,__cstring,cstring_literals
l_.str.213:                             ; @.str.213
	.asciz	"passthrough"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.214
l__unnamed_cfstring_.214:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.213
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.216:                             ; @.str.216
	.asciz	"status probe: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.217
l__unnamed_cfstring_.217:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.216
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.218:              ; @OBJC_METH_VAR_NAME_.218
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.219
_OBJC_SELECTOR_REFERENCES_.219:
	.quad	l_OBJC_METH_VAR_NAME_.218

	.section	__TEXT,__cstring,cstring_literals
l_.str.221:                             ; @.str.221
	.asciz	"[mcp][hud] %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.222
l__unnamed_cfstring_.222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.221
	.quad	13                              ; 0xd

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.223"
_OBJC_CLASSLIST_REFERENCES_$_.223:
	.quad	_OBJC_CLASS_$_OverlayHUDWindow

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
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.230
_OBJC_SELECTOR_REFERENCES_.230:
	.quad	l_OBJC_METH_VAR_NAME_.229

	.section	__TEXT,__cstring,cstring_literals
l_.str.232:                             ; @.str.232
	.asciz	"overlay window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.233
l__unnamed_cfstring_.233:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.232
	.quad	35                              ; 0x23

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.234"
_OBJC_CLASSLIST_REFERENCES_$_.234:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.235:              ; @OBJC_METH_VAR_NAME_.235
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.236
_OBJC_SELECTOR_REFERENCES_.236:
	.quad	l_OBJC_METH_VAR_NAME_.235

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.237:              ; @OBJC_METH_VAR_NAME_.237
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.238
_OBJC_SELECTOR_REFERENCES_.238:
	.quad	l_OBJC_METH_VAR_NAME_.237

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.240
_OBJC_SELECTOR_REFERENCES_.240:
	.quad	l_OBJC_METH_VAR_NAME_.239

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.242
_OBJC_SELECTOR_REFERENCES_.242:
	.quad	l_OBJC_METH_VAR_NAME_.241

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.243:              ; @OBJC_METH_VAR_NAME_.243
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.244
_OBJC_SELECTOR_REFERENCES_.244:
	.quad	l_OBJC_METH_VAR_NAME_.243

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.245"
_OBJC_CLASSLIST_REFERENCES_$_.245:
	.quad	_OBJC_CLASS_$_OverlayHUDView

	.section	__TEXT,__cstring,cstring_literals
l_.str.247:                             ; @.str.247
	.asciz	"overlay root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.248
l__unnamed_cfstring_.248:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.247
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.249:              ; @OBJC_METH_VAR_NAME_.249
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.250
_OBJC_SELECTOR_REFERENCES_.250:
	.quad	l_OBJC_METH_VAR_NAME_.249

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.251:              ; @OBJC_METH_VAR_NAME_.251
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.252
_OBJC_SELECTOR_REFERENCES_.252:
	.quad	l_OBJC_METH_VAR_NAME_.251

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.253:              ; @OBJC_METH_VAR_NAME_.253
	.asciz	"scale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.254
_OBJC_SELECTOR_REFERENCES_.254:
	.quad	l_OBJC_METH_VAR_NAME_.253

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gHUDScale
_gHUDScale:
	.quad	0x4000000000000000              ; double 2

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.255"
_OBJC_CLASSLIST_REFERENCES_$_.255:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.256:              ; @OBJC_METH_VAR_NAME_.256
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.257
_OBJC_SELECTOR_REFERENCES_.257:
	.quad	l_OBJC_METH_VAR_NAME_.256

	.section	__TEXT,__cstring,cstring_literals
l_.str.259:                             ; @.str.259
	.asciz	"[mcp][hud] overlay window created id=0x%llx frame=%@ level=%.0f hidden=%d passthrough=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.260
l__unnamed_cfstring_.260:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.259
	.quad	88                              ; 0x58

	.section	__TEXT,__cstring,cstring_literals
l_.str.262:                             ; @.str.262
	.asciz	"overlay window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.263
l__unnamed_cfstring_.263:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.262
	.quad	18                              ; 0x12

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.264"
_OBJC_CLASSLIST_REFERENCES_$_.264:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.265:              ; @OBJC_METH_VAR_NAME_.265
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.266
_OBJC_SELECTOR_REFERENCES_.266:
	.quad	l_OBJC_METH_VAR_NAME_.265

	.section	__TEXT,__cstring,cstring_literals
l_.str.268:                             ; @.str.268
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.269
l__unnamed_cfstring_.269:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.268
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.271
_OBJC_SELECTOR_REFERENCES_.271:
	.quad	l_OBJC_METH_VAR_NAME_.270

	.section	__TEXT,__cstring,cstring_literals
l_.str.273:                             ; @.str.273
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.274
l__unnamed_cfstring_.274:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.273
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.276:                             ; @.str.276
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.277
l__unnamed_cfstring_.277:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.276
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.274
	.quad	l__unnamed_cfstring_.277

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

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

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"[mcp][hud] active scene lookup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	44                              ; 0x2c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.289:              ; @OBJC_METH_VAR_NAME_.289
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.290
_OBJC_SELECTOR_REFERENCES_.290:
	.quad	l_OBJC_METH_VAR_NAME_.289

	.section	__TEXT,__cstring,cstring_literals
l_.str.292:                             ; @.str.292
	.asciz	"overlay is not shown (call overlay_show first)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.293
l__unnamed_cfstring_.293:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.292
	.quad	46                              ; 0x2e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.294"
_OBJC_CLASSLIST_REFERENCES_$_.294:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.295:              ; @OBJC_METH_VAR_NAME_.295
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.296
_OBJC_SELECTOR_REFERENCES_.296:
	.quad	l_OBJC_METH_VAR_NAME_.295

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.297:              ; @OBJC_METH_VAR_NAME_.297
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.298
_OBJC_SELECTOR_REFERENCES_.298:
	.quad	l_OBJC_METH_VAR_NAME_.297

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.299:              ; @OBJC_METH_VAR_NAME_.299
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.300
_OBJC_SELECTOR_REFERENCES_.300:
	.quad	l_OBJC_METH_VAR_NAME_.299

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.301:              ; @OBJC_METH_VAR_NAME_.301
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.302
_OBJC_SELECTOR_REFERENCES_.302:
	.quad	l_OBJC_METH_VAR_NAME_.301

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.303"
_OBJC_CLASSLIST_REFERENCES_$_.303:
	.quad	_OBJC_CLASS_$_CATextLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.304:              ; @OBJC_METH_VAR_NAME_.304
	.asciz	"setContentsScale:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.305
_OBJC_SELECTOR_REFERENCES_.305:
	.quad	l_OBJC_METH_VAR_NAME_.304

	.section	__TEXT,__cstring,cstring_literals
l_.str.307:                             ; @.str.307
	.asciz	"left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.308
l__unnamed_cfstring_.308:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.307
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.309:              ; @OBJC_METH_VAR_NAME_.309
	.asciz	"setAlignmentMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.310
_OBJC_SELECTOR_REFERENCES_.310:
	.quad	l_OBJC_METH_VAR_NAME_.309

	.section	__TEXT,__cstring,cstring_literals
l_.str.312:                             ; @.str.312
	.asciz	"{{%.1f,%.1f},{%.1f,%.1f}}"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.313
l__unnamed_cfstring_.313:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.312
	.quad	25                              ; 0x19

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_OverlayHUDWindow
	.quad	_OBJC_CLASS_$_OverlayHUDView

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
	.asciz	"OverlayHUDWindow"
l_rl_sn_0:
	.asciz	"UIWindow"
l_rl_cn_1:
	.asciz	"OverlayHUDView"
l_rl_sn_1:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_OverlayHUDWindow
	.quad	l_rl_cn_1
	.quad	l_rl_sn_1
	.quad	_OBJC_CLASS_$_OverlayHUDView
.subsections_via_symbols
