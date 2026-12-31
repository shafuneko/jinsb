	.build_version ios, 15, 0	sdk_version 26, 5
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[EspDemoWindow hitTest:withEvent:]
"-[EspDemoWindow hitTest:withEvent:]":  ; @"\01-[EspDemoWindow hitTest:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	x0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[EspDemoWindow pointInside:withEvent:]
"-[EspDemoWindow pointInside:withEvent:]": ; @"\01-[EspDemoWindow pointInside:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[EspDemoRootView hitTest:withEvent:]
"-[EspDemoRootView hitTest:withEvent:]": ; @"\01-[EspDemoRootView hitTest:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	x0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[EspDemoRootView pointInside:withEvent:]
"-[EspDemoRootView pointInside:withEvent:]": ; @"\01-[EspDemoRootView pointInside:withEvent:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	_esp_demo_status                ; -- Begin function esp_demo_status
	.p2align	2
_esp_demo_status:                       ; @esp_demo_status
	.cfi_startproc
; %bb.0:
Lloh0:
	adrp	x8, _esp_init_defaults.once@PAGE
Lloh1:
	ldr	x8, [x8, _esp_init_defaults.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB4_2
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1055
	brk	#0xc471
Ltmp1055:
	b	_esp_status_dict
LBB4_2:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_esp_demo_status.cold.1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1056
	brk	#0xc471
Ltmp1056:
	b	_esp_status_dict
	.loh AdrpLdr	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_status_dict
_esp_status_dict:                       ; @esp_status_dict
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	sub	sp, sp, #272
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
Lloh2:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh3:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh4:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
Lloh5:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.120@PAGE
Lloh6:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.120@PAGEOFF]
Lloh7:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.122@PAGE
Lloh8:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.122@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh9:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh10:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh11:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh12:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh13:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh14:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh15:
	adrp	x8, _gRunning@PAGE
	ldrb	w2, [x8, _gRunning@PAGEOFF]
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh17:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh18:
	adrp	x3, l__unnamed_cfstring_.37@PAGE
Lloh19:
	add	x3, x3, l__unnamed_cfstring_.37@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh20:
	adrp	x8, _gMode@PAGE
Lloh21:
	ldr	x8, [x8, _gMode@PAGEOFF]
Lloh22:
	adrp	x25, l__unnamed_cfstring_.74@PAGE
Lloh23:
	add	x25, x25, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x2, x25, x8, eq
Lloh24:
	adrp	x3, l__unnamed_cfstring_.48@PAGE
Lloh25:
	add	x3, x3, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh26:
	adrp	x8, _gRequestedMode@PAGE
Lloh27:
	ldr	x8, [x8, _gRequestedMode@PAGEOFF]
	cmp	x8, #0
	csel	x2, x25, x8, eq
Lloh28:
	adrp	x3, l__unnamed_cfstring_.71@PAGE
Lloh29:
	add	x3, x3, l__unnamed_cfstring_.71@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh30:
	adrp	x8, _gEntities@PAGE
Lloh31:
	ldr	w2, [x8, _gEntities@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh32:
	adrp	x3, l__unnamed_cfstring_.93@PAGE
Lloh33:
	add	x3, x3, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh34:
	adrp	x8, _gTargetFPS@PAGE
Lloh35:
	ldr	w2, [x8, _gTargetFPS@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh36:
	adrp	x3, l__unnamed_cfstring_.125@PAGE
Lloh37:
	add	x3, x3, l__unnamed_cfstring_.125@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	adrp	x8, _gShowStats@PAGE
	ldrb	w2, [x8, _gShowStats@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh38:
	adrp	x3, l__unnamed_cfstring_.99@PAGE
Lloh39:
	add	x3, x3, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh40:
	adrp	x8, _gFPS@PAGE
Lloh41:
	ldr	d0, [x8, _gFPS@PAGEOFF]
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh43:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh44:
	adrp	x3, l__unnamed_cfstring_.96@PAGE
Lloh45:
	add	x3, x3, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh46:
	adrp	x8, _gFrameMs@PAGE
Lloh47:
	ldr	d0, [x8, _gFrameMs@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh48:
	adrp	x3, l__unnamed_cfstring_.130@PAGE
Lloh49:
	add	x3, x3, l__unnamed_cfstring_.130@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh50:
	adrp	x8, _gDrawMs@PAGE
Lloh51:
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh52:
	adrp	x3, l__unnamed_cfstring_.133@PAGE
Lloh53:
	add	x3, x3, l__unnamed_cfstring_.133@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh54:
	adrp	x8, _gLoopFps@PAGE
Lloh55:
	ldr	d0, [x8, _gLoopFps@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh56:
	adrp	x3, l__unnamed_cfstring_.136@PAGE
Lloh57:
	add	x3, x3, l__unnamed_cfstring_.136@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh58:
	adrp	x8, _gRenderMs@PAGE
Lloh59:
	ldr	d0, [x8, _gRenderMs@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh60:
	adrp	x3, l__unnamed_cfstring_.139@PAGE
Lloh61:
	add	x3, x3, l__unnamed_cfstring_.139@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh62:
	adrp	x8, _gEncodeMs@PAGE
Lloh63:
	ldr	d0, [x8, _gEncodeMs@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh64:
	adrp	x3, l__unnamed_cfstring_.142@PAGE
Lloh65:
	add	x3, x3, l__unnamed_cfstring_.142@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh66:
	adrp	x8, _gXferMs@PAGE
Lloh67:
	ldr	d0, [x8, _gXferMs@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh68:
	adrp	x3, l__unnamed_cfstring_.145@PAGE
Lloh69:
	add	x3, x3, l__unnamed_cfstring_.145@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh70:
	adrp	x8, _gSendMs@PAGE
Lloh71:
	ldr	d0, [x8, _gSendMs@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh72:
	adrp	x3, l__unnamed_cfstring_.148@PAGE
Lloh73:
	add	x3, x3, l__unnamed_cfstring_.148@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh74:
	adrp	x8, _gJsFps@PAGE
Lloh75:
	ldr	d0, [x8, _gJsFps@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh76:
	adrp	x3, l__unnamed_cfstring_.151@PAGE
Lloh77:
	add	x3, x3, l__unnamed_cfstring_.151@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh78:
	adrp	x8, _gJsDrawMs@PAGE
Lloh79:
	ldr	d0, [x8, _gJsDrawMs@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh80:
	adrp	x3, l__unnamed_cfstring_.154@PAGE
Lloh81:
	add	x3, x3, l__unnamed_cfstring_.154@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh82:
	adrp	x8, _gJsN@PAGE
Lloh83:
	ldr	w2, [x8, _gJsN@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh84:
	adrp	x3, l__unnamed_cfstring_.157@PAGE
Lloh85:
	add	x3, x3, l__unnamed_cfstring_.157@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh86:
	adrp	x8, _gLastPNGBytes@PAGE
Lloh87:
	ldr	x2, [x8, _gLastPNGBytes@PAGEOFF]
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh89:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh90:
	adrp	x3, l__unnamed_cfstring_.162@PAGE
Lloh91:
	add	x3, x3, l__unnamed_cfstring_.162@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh92:
	adrp	x8, _gImageScale@PAGE
Lloh93:
	ldr	d0, [x8, _gImageScale@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh94:
	adrp	x3, l__unnamed_cfstring_.165@PAGE
Lloh95:
	add	x3, x3, l__unnamed_cfstring_.165@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	adrp	x8, _gCanvasReady@PAGE
	ldrb	w2, [x8, _gCanvasReady@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh96:
	adrp	x3, l__unnamed_cfstring_.168@PAGE
Lloh97:
	add	x3, x3, l__unnamed_cfstring_.168@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
Lloh98:
	adrp	x8, _gCanvasError@PAGE
Lloh99:
	ldr	x8, [x8, _gCanvasError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x25, x8, eq
Lloh100:
	adrp	x3, l__unnamed_cfstring_.171@PAGE
Lloh101:
	add	x3, x3, l__unnamed_cfstring_.171@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh102:
	adrp	x8, _gFallbackNote@PAGE
Lloh103:
	ldr	x8, [x8, _gFallbackNote@PAGEOFF]
	cmp	x8, #0
	csel	x2, x25, x8, eq
Lloh104:
	adrp	x3, l__unnamed_cfstring_.174@PAGE
Lloh105:
	add	x3, x3, l__unnamed_cfstring_.174@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh106:
	adrp	x8, _gLastError@PAGE
Lloh107:
	ldr	x8, [x8, _gLastError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x25, x8, eq
Lloh108:
	adrp	x3, l__unnamed_cfstring_.177@PAGE
Lloh109:
	add	x3, x3, l__unnamed_cfstring_.177@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh110:
	adrp	x8, _gFrames@PAGE
Lloh111:
	ldr	x2, [x8, _gFrames@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh112:
	adrp	x3, l__unnamed_cfstring_.180@PAGE
Lloh113:
	add	x3, x3, l__unnamed_cfstring_.180@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	adrp	x23, _gWin@PAGE
	ldr	x0, [x23, _gWin@PAGEOFF]
	cbz	x0, LBB5_26
; %bb.1:
Lloh114:
	adrp	x8, _gRoot@PAGE
Lloh115:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB5_26
; %bb.2:
Ltmp0:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp1:
; %bb.3:
Lloh116:
	adrp	x8, l__unnamed_cfstring_.183@PAGE
Lloh117:
	add	x8, x8, l__unnamed_cfstring_.183@PAGEOFF
	str	x8, [sp, #48]
Lloh118:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh119:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB5_5
; %bb.4:
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.188@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.188@PAGEOFF]
Ltmp2:
	bl	_objc_msgSend
Ltmp3:
LBB5_5:
Lloh122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp4:
	str	x0, [sp]
Lloh124:
	adrp	x2, l__unnamed_cfstring_.186@PAGE
Lloh125:
	add	x2, x2, l__unnamed_cfstring_.186@PAGEOFF
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp5:
; %bb.6:
Lloh126:
	adrp	x8, l__unnamed_cfstring_.193@PAGE
Lloh127:
	add	x8, x8, l__unnamed_cfstring_.193@PAGEOFF
Lloh128:
	adrp	x9, l__unnamed_cfstring_.196@PAGE
Lloh129:
	add	x9, x9, l__unnamed_cfstring_.196@PAGEOFF
	ldr	x10, [sp, #32]                  ; 8-byte Folded Reload
	stp	x10, x9, [sp, #96]
Lloh130:
	adrp	x9, l__unnamed_cfstring_.199@PAGE
Lloh131:
	add	x9, x9, l__unnamed_cfstring_.199@PAGEOFF
	stp	x8, x9, [sp, #56]
	ldr	x25, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x23, _gWin@PAGEOFF]
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
Ltmp6:
	bl	_objc_msgSend
Ltmp7:
; %bb.7:
Ltmp8:
	mov	x0, x25
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp9:
; %bb.8:
Lloh134:
	adrp	x8, l__unnamed_cfstring_.204@PAGE
Lloh135:
	add	x8, x8, l__unnamed_cfstring_.204@PAGEOFF
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	str	x9, [sp, #112]
	str	x8, [sp, #72]
	ldr	x25, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x23, _gWin@PAGEOFF]
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh137:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
Ltmp10:
	bl	_objc_msgSend
Ltmp11:
; %bb.9:
	mov	x2, x0
Lloh138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh139:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp12:
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp13:
; %bb.10:
Lloh140:
	adrp	x8, l__unnamed_cfstring_.211@PAGE
Lloh141:
	add	x8, x8, l__unnamed_cfstring_.211@PAGEOFF
	ldr	x9, [sp, #16]                   ; 8-byte Folded Reload
	str	x9, [sp, #120]
	str	x8, [sp, #80]
	ldr	x27, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x23, _gWin@PAGEOFF]
Lloh142:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.213@PAGE
Lloh143:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.213@PAGEOFF]
Ltmp14:
	bl	_objc_msgSend
Ltmp15:
; %bb.11:
Ltmp16:
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp17:
; %bb.12:
	mov	x26, x0
Lloh144:
	adrp	x8, l__unnamed_cfstring_.216@PAGE
Lloh145:
	add	x8, x8, l__unnamed_cfstring_.216@PAGEOFF
	str	x0, [sp, #128]
	str	x8, [sp, #88]
	ldr	x28, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x27, [x23, _gWin@PAGEOFF]
	adrp	x23, _gBounds.0@PAGE
	ldr	d0, [x23, _gBounds.0@PAGEOFF]
	adrp	x24, _gBounds.1@PAGE
	ldr	d1, [x24, _gBounds.1@PAGEOFF]
	adrp	x22, _gBounds.2@PAGE
	ldr	d2, [x22, _gBounds.2@PAGEOFF]
	adrp	x25, _gBounds.3@PAGE
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
Ltmp18:
	bl	_CGRectGetMidX
Ltmp19:
; %bb.13:
	mov.16b	v8, v0
	ldr	d0, [x23, _gBounds.0@PAGEOFF]
	ldr	d1, [x24, _gBounds.1@PAGEOFF]
	ldr	d2, [x22, _gBounds.2@PAGEOFF]
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
Ltmp20:
	bl	_CGRectGetMidY
Ltmp21:
; %bb.14:
	mov.16b	v1, v0
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
Ltmp22:
	mov	x0, x27
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp23:
; %bb.15:
	mov	x27, x0
	cmp	x0, #0
	cset	w2, eq
Ltmp24:
	mov	x0, x28
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp25:
; %bb.16:
	mov	x21, x0
	str	x0, [sp, #136]
Lloh148:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh149:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh151:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
Ltmp26:
	add	x2, sp, #96
	add	x3, sp, #48
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp27:
; %bb.17:
Ltmp28:
	mov	x28, x0
Lloh152:
	adrp	x3, l__unnamed_cfstring_.220@PAGE
Lloh153:
	add	x3, x3, l__unnamed_cfstring_.220@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x28
	bl	_objc_msgSend
Ltmp29:
; %bb.18:
Ltmp36:
	mov	x0, x28
	bl	_objc_release
Ltmp37:
; %bb.19:
Ltmp38:
	mov	x0, x21
	bl	_objc_release
Ltmp39:
; %bb.20:
Ltmp40:
	mov	x0, x27
	bl	_objc_release
Ltmp41:
; %bb.21:
Ltmp42:
	mov	x0, x26
	bl	_objc_release
Ltmp43:
; %bb.22:
Ltmp44:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp45:
; %bb.23:
Ltmp46:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp47:
; %bb.24:
Ltmp48:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp49:
; %bb.25:
Ltmp50:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp51:
	b	LBB5_27
LBB5_26:
Lloh154:
	adrp	x2, ___NSDictionary0__struct@GOTPAGE
Lloh155:
	ldr	x2, [x2, ___NSDictionary0__struct@GOTPAGEOFF]
Lloh156:
	adrp	x3, l__unnamed_cfstring_.220@PAGE
Lloh157:
	add	x3, x3, l__unnamed_cfstring_.220@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
LBB5_27:
Ltmp52:
Lloh158:
	adrp	x2, l__unnamed_nsarray_@PAGE
Lloh159:
	add	x2, x2, l__unnamed_nsarray_@PAGEOFF
Lloh160:
	adrp	x3, l__unnamed_cfstring_.261@PAGE
Lloh161:
	add	x3, x3, l__unnamed_cfstring_.261@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp53:
; %bb.28:
	ldur	x8, [x29, #-112]
Lloh162:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh163:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh164:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_30
; %bb.29:
	mov	x0, x19
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	add	sp, sp, #272
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1057
	brk	#0xc471
Ltmp1057:
	b	_objc_autoreleaseReturnValue
LBB5_30:
	bl	___stack_chk_fail
LBB5_31:
Ltmp30:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB5_37
; %bb.32:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp31:
Lloh165:
	adrp	x2, ___NSDictionary0__struct@GOTPAGE
Lloh166:
	ldr	x2, [x2, ___NSDictionary0__struct@GOTPAGEOFF]
Lloh167:
	adrp	x3, l__unnamed_cfstring_.220@PAGE
Lloh168:
	add	x3, x3, l__unnamed_cfstring_.220@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp32:
; %bb.33:
Ltmp34:
	mov	x0, x21
	bl	_objc_release
Ltmp35:
; %bb.34:
	bl	_objc_end_catch
	b	LBB5_27
LBB5_35:
Ltmp33:
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB5_37
LBB5_36:
Ltmp54:
	mov	x21, x0
LBB5_37:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpAdd	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpAdd	Lloh104, Lloh105
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpAdd	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpAdd	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpAdd	Lloh90, Lloh91
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdrp	Lloh86, Lloh88
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpAdd	Lloh76, Lloh77
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpAdd	Lloh64, Lloh65
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpAdd	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpAdd	Lloh56, Lloh57
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpAdd	Lloh52, Lloh53
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpAdd	Lloh48, Lloh49
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpAdd	Lloh44, Lloh45
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpAdrp	Lloh40, Lloh42
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpAdd	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpAdrp	Lloh15, Lloh16
	.loh AdrpAdd	Lloh13, Lloh14
	.loh AdrpLdrGot	Lloh11, Lloh12
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpAdrp	Lloh5, Lloh7
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdrGotLdr	Lloh2, Lloh3, Lloh4
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpAdd	Lloh116, Lloh117
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpAdd	Lloh128, Lloh129
	.loh AdrpAdd	Lloh126, Lloh127
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpAdd	Lloh144, Lloh145
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpAdrp	Lloh148, Lloh150
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpAdd	Lloh156, Lloh157
	.loh AdrpLdrGot	Lloh154, Lloh155
	.loh AdrpAdd	Lloh160, Lloh161
	.loh AdrpAdd	Lloh158, Lloh159
	.loh AdrpLdrGotLdr	Lloh162, Lloh163, Lloh164
	.loh AdrpAdd	Lloh167, Lloh168
	.loh AdrpLdrGot	Lloh165, Lloh166
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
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
	.uleb128 Ltmp29-Ltmp0                   ;   Call between Ltmp0 and Ltmp29
	.uleb128 Ltmp30-Lfunc_begin0            ;     jumps to Ltmp30
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 3 <<
	.uleb128 Ltmp51-Ltmp36                  ;   Call between Ltmp36 and Ltmp51
	.uleb128 Ltmp54-Lfunc_begin0            ;     jumps to Ltmp54
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp51-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp52-Ltmp51                  ;   Call between Ltmp51 and Ltmp52
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp52-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp53-Ltmp52                  ;   Call between Ltmp52 and Ltmp53
	.uleb128 Ltmp54-Lfunc_begin0            ;     jumps to Ltmp54
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp53-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp31-Ltmp53                  ;   Call between Ltmp53 and Ltmp31
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp32-Ltmp31                  ;   Call between Ltmp31 and Ltmp32
	.uleb128 Ltmp33-Lfunc_begin0            ;     jumps to Ltmp33
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp35-Ltmp34                  ;   Call between Ltmp34 and Ltmp35
	.uleb128 Ltmp54-Lfunc_begin0            ;     jumps to Ltmp54
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp35-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Lfunc_end0-Ltmp35              ;   Call between Ltmp35 and Lfunc_end0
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
Ltmp1058:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1058
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function espdemo_ctor
_espdemo_ctor:                          ; @espdemo_ctor
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
Lloh169:
	adrp	x8, _esp_init_defaults.once@PAGE
Lloh170:
	ldr	x8, [x8, _esp_init_defaults.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB6_10
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB6_2:
Lloh171:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh172:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh173:
	ldr	w8, [x8]
	str	x8, [sp]
Lloh174:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh175:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp55:
Lloh176:
	adrp	x0, l_.str.5@PAGE
Lloh177:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh178:
	adrp	x1, ___block_literal_global@PAGE
Lloh179:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp56:
; %bb.3:
Ltmp57:
Lloh180:
	adrp	x0, l_.str.5@PAGE
Lloh181:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh182:
	adrp	x1, l_.str.7@PAGE
Lloh183:
	add	x1, x1, l_.str.7@PAGEOFF
	bl	_rl_pref_bool
Ltmp58:
; %bb.4:
	cbz	w0, LBB6_9
; %bb.5:
Ltmp59:
Lloh184:
	adrp	x0, l__unnamed_cfstring_.10@PAGE
Lloh185:
	add	x0, x0, l__unnamed_cfstring_.10@PAGEOFF
	bl	_rl_log
Ltmp60:
; %bb.6:
Ltmp61:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp62:
; %bb.7:
Ltmp63:
	mov	x19, x0
Lloh186:
	adrp	x0, ___block_literal_global.12@PAGE
Lloh187:
	add	x0, x0, ___block_literal_global.12@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp64:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1059
	brk	#0xc471
Ltmp1059:
	b	_objc_release
LBB6_9:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
LBB6_10:
	bl	_espdemo_ctor.cold.1
	b	LBB6_2
LBB6_11:
Ltmp65:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB6_15
; %bb.12:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp66:
	str	x19, [sp]
Lloh188:
	adrp	x0, l__unnamed_cfstring_.18@PAGE
Lloh189:
	add	x0, x0, l__unnamed_cfstring_.18@PAGEOFF
	bl	_rl_log
Ltmp67:
; %bb.13:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1060
	brk	#0xc471
Ltmp1060:
	b	_objc_end_catch
LBB6_14:
Ltmp68:
	mov	x19, x0
	bl	_objc_end_catch
LBB6_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpAdd	Lloh174, Lloh175
	.loh AdrpLdrGotLdr	Lloh171, Lloh172, Lloh173
	.loh AdrpAdd	Lloh182, Lloh183
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpAdd	Lloh188, Lloh189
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
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp55-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp55
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp55-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp64-Ltmp55                  ;   Call between Ltmp55 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin1            ;     jumps to Ltmp65
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp64-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp66-Ltmp64                  ;   Call between Ltmp64 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp67-Ltmp66                  ;   Call between Ltmp66 and Ltmp67
	.uleb128 Ltmp68-Lfunc_begin1            ;     jumps to Ltmp68
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp67-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Lfunc_end1-Ltmp67              ;   Call between Ltmp67 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1061:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1061
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __espdemo_ctor_block_invoke
___espdemo_ctor_block_invoke:           ; @__espdemo_ctor_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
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
Lloh190:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh191:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh192:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x8, _gRunning@PAGE
	ldrb	w8, [x8, _gRunning@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB7_5
; %bb.1:
Lloh193:
	adrp	x0, l_.str.5@PAGE
Lloh194:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh195:
	adrp	x1, l_.str.262@PAGE
Lloh196:
	add	x1, x1, l_.str.262@PAGEOFF
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh197:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh198:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB7_3
; %bb.2:
Lloh199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh200:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbnz	x0, LBB7_4
LBB7_3:
Lloh201:
	adrp	x8, _gRequestedMode@PAGE
Lloh202:
	ldr	x8, [x8, _gRequestedMode@PAGEOFF]
Lloh203:
	adrp	x9, l__unnamed_cfstring_.54@PAGE
Lloh204:
	add	x9, x9, l__unnamed_cfstring_.54@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_release
	mov	x20, x19
LBB7_4:
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh207:
	adrp	x20, l_.str.5@PAGE
Lloh208:
	add	x20, x20, l_.str.5@PAGEOFF
Lloh209:
	adrp	x1, l_.str.263@PAGE
Lloh210:
	add	x1, x1, l_.str.263@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_double
	fcvtzs	w8, d0
Lloh211:
	adrp	x9, _gEntities@PAGE
Lloh212:
	ldr	w9, [x9, _gEntities@PAGEOFF]
	cmp	w8, #1
	csel	w21, w9, w8, lt
Lloh213:
	adrp	x1, l_.str.264@PAGE
Lloh214:
	add	x1, x1, l_.str.264@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_double
	fcvtzs	w8, d0
Lloh215:
	adrp	x9, _gTargetFPS@PAGE
Lloh216:
	ldr	w9, [x9, _gTargetFPS@PAGEOFF]
	cmp	w8, #1
	csel	w22, w9, w8, lt
Lloh217:
	adrp	x1, l_.str.265@PAGE
Lloh218:
	add	x1, x1, l_.str.265@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_bool
	mov	x20, x0
Lloh219:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh220:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
Lloh221:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh222:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh223:
	adrp	x10, l__unnamed_cfstring_.48@PAGE
Lloh224:
	add	x10, x10, l__unnamed_cfstring_.48@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh225:
	adrp	x8, l__unnamed_cfstring_.93@PAGE
Lloh226:
	add	x8, x8, l__unnamed_cfstring_.93@PAGEOFF
	stp	x9, x19, [sp, #48]
	str	x8, [sp, #24]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh228:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #64]
Lloh229:
	adrp	x8, l__unnamed_cfstring_.96@PAGE
Lloh230:
	add	x8, x8, l__unnamed_cfstring_.96@PAGEOFF
	str	x8, [sp, #32]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #72]
Lloh231:
	adrp	x8, l__unnamed_cfstring_.99@PAGE
Lloh232:
	add	x8, x8, l__unnamed_cfstring_.99@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh234:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #80]
Lloh235:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh236:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	add	x2, sp, #48
	add	x3, sp, #8
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x23
	bl	_esp_demo_handle
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
	mov	x0, x23
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB7_5:
	ldur	x8, [x29, #-56]
Lloh239:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh240:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh241:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB7_7
; %bb.6:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB7_7:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh190, Lloh191, Lloh192
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpAdd	Lloh193, Lloh194
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpAdd	Lloh203, Lloh204
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpAdrp	Lloh235, Lloh237
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpAdd	Lloh231, Lloh232
	.loh AdrpAdd	Lloh229, Lloh230
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpAdd	Lloh225, Lloh226
	.loh AdrpAdd	Lloh223, Lloh224
	.loh AdrpLdrGot	Lloh221, Lloh222
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpAdd	Lloh209, Lloh210
	.loh AdrpAdd	Lloh207, Lloh208
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdrGotLdr	Lloh239, Lloh240, Lloh241
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __espdemo_ctor_block_invoke_2
___espdemo_ctor_block_invoke_2:         ; @__espdemo_ctor_block_invoke_2
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	sub	sp, sp, #160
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
Lloh242:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh243:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh244:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
Ltmp69:
Lloh245:
	adrp	x0, l_.str.5@PAGE
Lloh246:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh247:
	adrp	x1, l_.str.262@PAGE
Lloh248:
	add	x1, x1, l_.str.262@PAGEOFF
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp70:
; %bb.1:
	mov	x20, x0
Lloh249:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh250:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Ltmp71:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp72:
; %bb.2:
Ltmp73:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp74:
; %bb.3:
	tbz	w0, #0, LBB8_6
; %bb.4:
Lloh251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh252:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
Ltmp75:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp76:
; %bb.5:
	cbnz	x0, LBB8_7
LBB8_6:
	mov	x0, x20
	bl	_objc_release
Lloh253:
	adrp	x20, l__unnamed_cfstring_.54@PAGE
Lloh254:
	add	x20, x20, l__unnamed_cfstring_.54@PAGEOFF
LBB8_7:
Lloh255:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh256:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp77:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp78:
; %bb.8:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Ltmp79:
Lloh257:
	adrp	x0, l_.str.5@PAGE
Lloh258:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh259:
	adrp	x1, l_.str.263@PAGE
Lloh260:
	add	x1, x1, l_.str.263@PAGEOFF
	bl	_rl_pref_double
Ltmp80:
; %bb.9:
	fcvtzs	w8, d0
	cmp	w8, #1
	mov	w9, #50                         ; =0x32
	csel	w20, w9, w8, lt
Ltmp81:
Lloh261:
	adrp	x0, l_.str.5@PAGE
Lloh262:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh263:
	adrp	x1, l_.str.264@PAGE
Lloh264:
	add	x1, x1, l_.str.264@PAGEOFF
	bl	_rl_pref_double
Ltmp82:
; %bb.10:
	fcvtzs	w8, d0
	cmp	w8, #1
	mov	w9, #60                         ; =0x3c
	csel	w22, w9, w8, lt
Ltmp83:
Lloh265:
	adrp	x0, l_.str.5@PAGE
Lloh266:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh267:
	adrp	x1, l_.str.265@PAGE
Lloh268:
	add	x1, x1, l_.str.265@PAGEOFF
	bl	_rl_pref_bool
Ltmp84:
; %bb.11:
	mov	x21, x0
Lloh269:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh270:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
Lloh271:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh272:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh273:
	adrp	x10, l__unnamed_cfstring_.48@PAGE
Lloh274:
	add	x10, x10, l__unnamed_cfstring_.48@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh275:
	adrp	x8, l__unnamed_cfstring_.93@PAGE
Lloh276:
	add	x8, x8, l__unnamed_cfstring_.93@PAGEOFF
	stp	x9, x19, [sp, #48]
	str	x8, [sp, #24]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh278:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Ltmp85:
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp86:
; %bb.12:
	mov	x20, x0
	str	x0, [sp, #64]
Lloh279:
	adrp	x8, l__unnamed_cfstring_.96@PAGE
Lloh280:
	add	x8, x8, l__unnamed_cfstring_.96@PAGEOFF
	str	x8, [sp, #32]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp87:
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp88:
; %bb.13:
	mov	x22, x0
	str	x0, [sp, #72]
Lloh281:
	adrp	x8, l__unnamed_cfstring_.99@PAGE
Lloh282:
	add	x8, x8, l__unnamed_cfstring_.99@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh284:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp89:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp90:
; %bb.14:
	mov	x23, x0
	str	x0, [sp, #80]
Lloh285:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh286:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh288:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
Ltmp91:
	add	x2, sp, #48
	add	x3, sp, #8
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp92:
; %bb.15:
Ltmp93:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp94:
; %bb.16:
Ltmp95:
	mov	x0, x22
	bl	_objc_release
Ltmp96:
; %bb.17:
Ltmp97:
	mov	x0, x20
	bl	_objc_release
Ltmp98:
; %bb.18:
Ltmp99:
	mov	x0, x21
	bl	_esp_demo_handle
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp100:
; %bb.19:
Ltmp107:
	mov	x0, x21
	bl	_objc_release
Ltmp108:
; %bb.20:
Ltmp109:
	mov	x0, x19
	bl	_objc_release
Ltmp110:
LBB8_21:
	ldur	x8, [x29, #-56]
Lloh289:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh290:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh291:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_23
; %bb.22:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB8_23:
	bl	___stack_chk_fail
LBB8_24:
Ltmp101:
	mov	x19, x0
	cbz	w1, LBB8_31
; %bb.25:
	cmp	w1, #1
	b.ne	LBB8_31
; %bb.26:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp102:
	str	x19, [sp]
Lloh292:
	adrp	x0, l__unnamed_cfstring_.15@PAGE
Lloh293:
	add	x0, x0, l__unnamed_cfstring_.15@PAGEOFF
	bl	_rl_log
Ltmp103:
; %bb.27:
Ltmp105:
	mov	x0, x19
	bl	_objc_release
Ltmp106:
; %bb.28:
	bl	_objc_end_catch
	b	LBB8_21
LBB8_29:
Ltmp104:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB8_31
LBB8_30:
Ltmp111:
	mov	x19, x0
LBB8_31:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh247, Lloh248
	.loh AdrpAdd	Lloh245, Lloh246
	.loh AdrpLdrGotLdr	Lloh242, Lloh243, Lloh244
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpAdd	Lloh253, Lloh254
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpAdd	Lloh259, Lloh260
	.loh AdrpAdd	Lloh257, Lloh258
	.loh AdrpAdd	Lloh263, Lloh264
	.loh AdrpAdd	Lloh261, Lloh262
	.loh AdrpAdd	Lloh267, Lloh268
	.loh AdrpAdd	Lloh265, Lloh266
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpAdd	Lloh275, Lloh276
	.loh AdrpAdd	Lloh273, Lloh274
	.loh AdrpLdrGot	Lloh271, Lloh272
	.loh AdrpAdd	Lloh269, Lloh270
	.loh AdrpAdd	Lloh279, Lloh280
	.loh AdrpLdr	Lloh283, Lloh284
	.loh AdrpAdd	Lloh281, Lloh282
	.loh AdrpLdr	Lloh287, Lloh288
	.loh AdrpAdrp	Lloh285, Lloh287
	.loh AdrpLdr	Lloh285, Lloh286
	.loh AdrpLdrGotLdr	Lloh289, Lloh290, Lloh291
	.loh AdrpAdd	Lloh292, Lloh293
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
	.uleb128 Ltmp69-Lfunc_begin2            ; >> Call Site 1 <<
	.uleb128 Ltmp76-Ltmp69                  ;   Call between Ltmp69 and Ltmp76
	.uleb128 Ltmp101-Lfunc_begin2           ;     jumps to Ltmp101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp76-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp77-Ltmp76                  ;   Call between Ltmp76 and Ltmp77
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp77-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp78-Ltmp77                  ;   Call between Ltmp77 and Ltmp78
	.uleb128 Ltmp101-Lfunc_begin2           ;     jumps to Ltmp101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp78-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp79-Ltmp78                  ;   Call between Ltmp78 and Ltmp79
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp79-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp92-Ltmp79                  ;   Call between Ltmp79 and Ltmp92
	.uleb128 Ltmp101-Lfunc_begin2           ;     jumps to Ltmp101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp93-Lfunc_begin2            ; >> Call Site 6 <<
	.uleb128 Ltmp98-Ltmp93                  ;   Call between Ltmp93 and Ltmp98
	.uleb128 Ltmp111-Lfunc_begin2           ;     jumps to Ltmp111
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp99-Lfunc_begin2            ; >> Call Site 7 <<
	.uleb128 Ltmp100-Ltmp99                 ;   Call between Ltmp99 and Ltmp100
	.uleb128 Ltmp101-Lfunc_begin2           ;     jumps to Ltmp101
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp107-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp110-Ltmp107                ;   Call between Ltmp107 and Ltmp110
	.uleb128 Ltmp111-Lfunc_begin2           ;     jumps to Ltmp111
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp110-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Ltmp102-Ltmp110                ;   Call between Ltmp110 and Ltmp102
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp102-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp103-Ltmp102                ;   Call between Ltmp102 and Ltmp103
	.uleb128 Ltmp104-Lfunc_begin2           ;     jumps to Ltmp104
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp105-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp106-Ltmp105                ;   Call between Ltmp105 and Ltmp106
	.uleb128 Ltmp111-Lfunc_begin2           ;     jumps to Ltmp111
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Lfunc_end2-Ltmp106             ;   Call between Ltmp106 and Lfunc_end2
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
Ltmp1062:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1062
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_esp_demo_start                 ; -- Begin function esp_demo_start
	.p2align	2
_esp_demo_start:                        ; @esp_demo_start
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
Lloh294:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh295:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh296:
	ldr	w8, [x8]
	cbz	w8, LBB9_2
; %bb.1:
Lloh297:
	adrp	x0, l__unnamed_nsdictionary_@PAGE
Lloh298:
	add	x0, x0, l__unnamed_nsdictionary_@PAGEOFF
	bl	_esp_demo_handle
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh299:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh300:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh301:
	adrp	x2, l__unnamed_cfstring_.25@PAGE
Lloh302:
	add	x2, x2, l__unnamed_cfstring_.25@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh303:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh304:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	sub	w19, w0, #1
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	b	LBB9_3
LBB9_2:
	mov	w19, #-1                        ; =0xffffffff
LBB9_3:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdrGotLdr	Lloh294, Lloh295, Lloh296
	.loh AdrpLdr	Lloh303, Lloh304
	.loh AdrpAdd	Lloh301, Lloh302
	.loh AdrpLdr	Lloh299, Lloh300
	.loh AdrpAdd	Lloh297, Lloh298
	.cfi_endproc
                                        ; -- End function
	.globl	_esp_demo_handle                ; -- Begin function esp_demo_handle
	.p2align	2
_esp_demo_handle:                       ; @esp_demo_handle
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #336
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
	mov	x19, x0
Lloh305:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh306:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh307:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
Lloh308:
	adrp	x8, _esp_init_defaults.once@PAGE
Lloh309:
	ldr	x8, [x8, _esp_init_defaults.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB10_104
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB10_2:
Lloh310:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh311:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh312:
	ldr	w8, [x8]
Lloh313:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh314:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh315:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB10_4
; %bb.3:
Lloh316:
	adrp	x8, l__unnamed_cfstring_.25@PAGE
Lloh317:
	add	x8, x8, l__unnamed_cfstring_.25@PAGEOFF
Lloh318:
	adrp	x21, ___kCFBooleanFalse@GOTPAGE
Lloh319:
	ldr	x21, [x21, ___kCFBooleanFalse@GOTPAGEOFF]
	sub	x22, x29, #128
Lloh320:
	adrp	x9, l__unnamed_cfstring_.31@PAGE
Lloh321:
	add	x9, x9, l__unnamed_cfstring_.31@PAGEOFF
Lloh322:
	adrp	x10, l__unnamed_cfstring_.34@PAGE
Lloh323:
	add	x10, x10, l__unnamed_cfstring_.34@PAGEOFF
	stp	x8, x9, [sp, #160]
	stp	x21, x10, [x29, #-128]
Lloh324:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh325:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	str	x8, [sp, #176]
Lloh326:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh327:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh328:
	adrp	x8, _gRunning@PAGE
	ldrb	w2, [x8, _gRunning@PAGEOFF]
Lloh329:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh330:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh331:
	adrp	x8, l__unnamed_cfstring_.42@PAGE
Lloh332:
	add	x8, x8, l__unnamed_cfstring_.42@PAGEOFF
	str	x8, [sp, #184]
	stp	x0, x21, [x22, #16]
Lloh333:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh334:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh335:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh336:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	sub	x2, x29, #128
	add	x3, sp, #160
	mov	w4, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	b	LBB10_100
LBB10_4:
	cbz	x19, LBB10_6
; %bb.5:
Lloh337:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh338:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB10_7
LBB10_6:
	mov	x0, x19
	bl	_objc_release
Lloh339:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh340:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
LBB10_7:
	adrp	x24, _gLastError@PAGE
	ldr	x0, [x24, _gLastError@PAGEOFF]
	str	xzr, [x24, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh341:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh342:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh343:
	adrp	x2, l__unnamed_cfstring_.48@PAGE
Lloh344:
	add	x2, x2, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh345:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh346:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x20, #0                         ; =0x0
	tbz	w21, #0, LBB10_14
; %bb.8:
Lloh347:
	adrp	x21, l__unnamed_cfstring_.48@PAGE
Lloh348:
	add	x21, x21, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh349:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh350:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
Lloh351:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh352:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh353:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh354:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.9:
Lloh355:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh356:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.10:
Lloh357:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh358:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.11:
Lloh359:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh360:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB10_102
LBB10_12:
Lloh361:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh362:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	cbz	w0, LBB10_14
; %bb.13:
	ldr	x0, [x24, _gLastError@PAGEOFF]
Lloh363:
	adrp	x22, l__unnamed_cfstring_.77@PAGE
Lloh364:
	add	x22, x22, l__unnamed_cfstring_.77@PAGEOFF
	str	x22, [x24, _gLastError@PAGEOFF]
	bl	_objc_release
	str	x22, [sp]
Lloh365:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh366:
	add	x0, x0, l__unnamed_cfstring_.80@PAGEOFF
	bl	_rl_log
	bl	_esp_status_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh367:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh368:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Lloh369:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh370:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh371:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh372:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh373:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh374:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Lloh375:
	adrp	x3, l__unnamed_cfstring_.31@PAGE
Lloh376:
	add	x3, x3, l__unnamed_cfstring_.31@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Lloh377:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh378:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
Lloh379:
	adrp	x3, l__unnamed_cfstring_.71@PAGE
Lloh380:
	add	x3, x3, l__unnamed_cfstring_.71@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Lloh381:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh382:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh383:
	adrp	x3, l__unnamed_cfstring_.87@PAGE
Lloh384:
	add	x3, x3, l__unnamed_cfstring_.87@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	b	LBB10_51
LBB10_14:
Lloh385:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh386:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB10_16
; %bb.15:
Lloh387:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh388:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh389:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh390:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
	eor	w24, w0, #0x1
	mov	x0, x23
	bl	_objc_release
	b	LBB10_17
LBB10_16:
	mov	w24, #0                         ; =0x0
LBB10_17:
	mov	x0, x21
	bl	_objc_release
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh392:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	cbz	x0, LBB10_19
; %bb.18:
	mov	w21, #1                         ; =0x1
	b	LBB10_36
LBB10_19:
Lloh393:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh394:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB10_22
; %bb.20:
Lloh395:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh396:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh397:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh398:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x28
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB10_23
; %bb.21:
	mov	w21, #1                         ; =0x1
	b	LBB10_34
LBB10_22:
                                        ; implicit-def: $x28
LBB10_23:
Lloh399:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh400:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, LBB10_26
; %bb.24:
Lloh401:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh402:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh403:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh404:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB10_29
; %bb.25:
	str	x27, [sp, #64]                  ; 8-byte Folded Spill
	b	LBB10_27
LBB10_26:
	str	x27, [sp, #64]                  ; 8-byte Folded Spill
                                        ; implicit-def: $x26
LBB10_27:
Lloh405:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh406:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_30
; %bb.28:
	mov	x27, x0
Lloh407:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh408:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x26, [sp, #56]                  ; 8-byte Folded Spill
	mov	x26, x28
	mov	x28, x0
Lloh409:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh410:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x28
	bl	_objc_opt_isKindOfClass
	eor	w21, w0, #0x1
	mov	x0, x28
	mov	x28, x26
	ldr	x26, [sp, #56]                  ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	b	LBB10_31
LBB10_29:
	mov	w21, #1                         ; =0x1
	b	LBB10_32
LBB10_30:
	mov	w21, #0                         ; =0x0
LBB10_31:
	ldr	x27, [sp, #64]                  ; 8-byte Folded Reload
	cbz	x25, LBB10_33
LBB10_32:
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
LBB10_33:
	cbz	x23, LBB10_35
LBB10_34:
	mov	x0, x28
	bl	_objc_release
LBB10_35:
	mov	x0, x23
	bl	_objc_release
LBB10_36:
	adrp	x26, _gRunning@PAGE
	ldrb	w23, [x26, _gRunning@PAGEOFF]
	tbz	w24, #0, LBB10_40
; %bb.37:
Lloh411:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh412:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	_esp_bool_arg
	mov	x23, x0
	mov	x0, x24
	bl	_objc_release
	tbnz	w23, #0, LBB10_41
; %bb.38:
	ldrb	w8, [x26, _gRunning@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB10_50
; %bb.39:
	bl	_esp_stop_internal
	b	LBB10_50
LBB10_40:
	orr	w8, w23, w21
	tbz	w8, #0, LBB10_50
LBB10_41:
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	adrp	x28, _gRequestedMode@PAGE
	cbz	x0, LBB10_43
; %bb.42:
	mov	x0, x20
	bl	_objc_retain
	ldr	x0, [x28, _gRequestedMode@PAGEOFF]
	str	x20, [x28, _gRequestedMode@PAGEOFF]
	bl	_objc_release
LBB10_43:
	ldr	x0, [x28, _gRequestedMode@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	cbnz	x0, LBB10_45
; %bb.44:
	ldr	x0, [x28, _gRequestedMode@PAGEOFF]
Lloh413:
	adrp	x8, l__unnamed_cfstring_.54@PAGE
Lloh414:
	add	x8, x8, l__unnamed_cfstring_.54@PAGEOFF
	str	x8, [x28, _gRequestedMode@PAGEOFF]
	bl	_objc_release
LBB10_45:
Lloh415:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh416:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x21, _gEntities@PAGE
	cbz	x0, LBB10_47
; %bb.46:
	mov	x23, x0
Lloh417:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh418:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh419:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh420:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	tbz	w25, #0, LBB10_52
LBB10_47:
	mov	w9, #0                          ; =0x0
LBB10_48:
	ldr	w8, [x21, _gEntities@PAGEOFF]
	cmp	w8, #0
	str	w9, [sp, #56]                   ; 4-byte Folded Spill
	b.gt	LBB10_54
; %bb.49:
	mov	w8, #50                         ; =0x32
	str	w8, [x21, _gEntities@PAGEOFF]
	b	LBB10_54
LBB10_50:
	bl	_esp_status_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh421:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh422:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh424:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh425:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh426:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh427:
	adrp	x3, l__unnamed_cfstring_.102@PAGE
Lloh428:
	add	x3, x3, l__unnamed_cfstring_.102@PAGEOFF
	mov	x0, x21
LBB10_51:
	bl	_objc_msgSend
	b	LBB10_100
LBB10_52:
Lloh429:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh430:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldrsw	x1, [x21, _gEntities@PAGEOFF]
	bl	_esp_int_arg
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	cmp	w24, #1
	csinc	w8, w24, wzr, gt
	cmp	w8, #200
	mov	w9, #200                        ; =0xc8
	csel	w1, w8, w9, lt
	ldr	w0, [x21, _gEntities@PAGEOFF]
	cmp	w1, w0
	b.ne	LBB10_60
; %bb.53:
	str	wzr, [sp, #56]                  ; 4-byte Folded Spill
LBB10_54:
Lloh431:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh432:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_56
; %bb.55:
	mov	x23, x0
Lloh433:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh434:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh435:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh436:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	tbz	w25, #0, LBB10_58
LBB10_56:
	str	wzr, [sp, #64]                  ; 4-byte Folded Spill
Lloh437:
	adrp	x8, _gTargetFPS@PAGE
Lloh438:
	ldr	w8, [x8, _gTargetFPS@PAGEOFF]
	cmp	w8, #0
	b.gt	LBB10_66
; %bb.57:
	mov	w8, #60                         ; =0x3c
	b	LBB10_65
LBB10_58:
Lloh439:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh440:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	adrp	x25, _gTargetFPS@PAGE
	ldrsw	x1, [x25, _gTargetFPS@PAGEOFF]
	bl	_esp_int_arg
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	cmp	w24, #5
	mov	w8, #5                          ; =0x5
	csel	w8, w24, w8, gt
	cmp	w8, #120
	mov	w9, #120                        ; =0x78
	csel	w8, w8, w9, lt
	ldr	w9, [x25, _gTargetFPS@PAGEOFF]
	cmp	w8, w9
	b.ne	LBB10_64
; %bb.59:
	str	wzr, [sp, #64]                  ; 4-byte Folded Spill
	b	LBB10_66
LBB10_60:
	str	w1, [x21, _gEntities@PAGEOFF]
	mov	w9, #1                          ; =0x1
	cmp	w1, w0
	b.le	LBB10_48
; %bb.61:
	ldrb	w8, [x26, _gRunning@PAGEOFF]
	cbz	w8, LBB10_48
; %bb.62:
	adrp	x8, _gEntsReady@PAGE
	ldrb	w8, [x8, _gEntsReady@PAGEOFF]
	cbz	w8, LBB10_48
; %bb.63:
	bl	_esp_init_entities_range
	mov	w9, #1                          ; =0x1
	b	LBB10_48
LBB10_64:
	mov	w9, #1                          ; =0x1
	str	w9, [sp, #64]                   ; 4-byte Folded Spill
LBB10_65:
	adrp	x9, _gTargetFPS@PAGE
	str	w8, [x9, _gTargetFPS@PAGEOFF]
LBB10_66:
Lloh441:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh442:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_69
; %bb.67:
	mov	x23, x0
Lloh443:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh444:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh445:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh446:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	tbnz	w25, #0, LBB10_69
; %bb.68:
Lloh447:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh448:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x23, x21
	adrp	x21, _gShowStats@PAGE
	ldrb	w1, [x21, _gShowStats@PAGEOFF]
	bl	_esp_bool_arg
	strb	w0, [x21, _gShowStats@PAGEOFF]
	mov	x21, x23
	mov	x0, x22
	bl	_objc_release
LBB10_69:
	ldrb	w8, [x26, _gRunning@PAGEOFF]
	tbz	w8, #0, LBB10_75
; %bb.70:
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	adrp	x25, _gLastError@PAGE
	cbz	x0, LBB10_72
; %bb.71:
	adrp	x24, _gMode@PAGE
	ldr	x8, [x24, _gMode@PAGEOFF]
Lloh449:
	adrp	x23, l__unnamed_cfstring_.74@PAGE
Lloh450:
	add	x23, x23, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x2, x23, x8, eq
Lloh451:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh452:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	tbz	w0, #0, LBB10_86
LBB10_72:
	ldr	w8, [sp, #56]                   ; 4-byte Folded Reload
	cbz	w8, LBB10_93
; %bb.73:
Lloh453:
	adrp	x8, _gMode@PAGE
Lloh454:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh455:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh456:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh457:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh458:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	bl	_objc_msgSend
	cbz	w0, LBB10_93
; %bb.74:
	bl	_esp_layers_apply_count
	b	LBB10_93
LBB10_75:
	ldr	x22, [x28, _gRequestedMode@PAGEOFF]
	mov	x0, x22
	bl	_objc_retain
Lloh459:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh460:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh461:
	ldr	w8, [x8]
	cbz	w8, LBB10_83
; %bb.76:
Lloh462:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh463:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh464:
	ldr	w8, [x8]
	cbz	w8, LBB10_83
; %bb.77:
	mov	x28, x21
	adrp	x21, _gMode@PAGE
	ldr	x8, [x21, _gMode@PAGEOFF]
	cbnz	x8, LBB10_82
; %bb.78:
	add	x1, sp, #79
	mov	x0, x22
	bl	_esp_mode_start
	adrp	x23, _gLastError@PAGE
	cbz	w0, LBB10_84
; %bb.79:
	ldr	w1, [x28, _gEntities@PAGEOFF]
	mov	w0, #0                          ; =0x0
	bl	_esp_init_entities_range
	ldr	x0, [x21, _gMode@PAGEOFF]
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh467:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh468:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	bl	_objc_msgSend
	cbz	w0, LBB10_81
; %bb.80:
	bl	_esp_layers_apply_count
LBB10_81:
	mov	w8, #1                          ; =0x1
	strb	w8, [x26, _gRunning@PAGEOFF]
	bl	_esp_reset_stats
	bl	_esp_schedule_timer
	ldr	x8, [x21, _gMode@PAGEOFF]
Lloh469:
	adrp	x9, l__unnamed_cfstring_.114@PAGE
Lloh470:
	add	x9, x9, l__unnamed_cfstring_.114@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
	cmp	x22, #0
	csel	x23, x9, x22, eq
Lloh471:
	adrp	x8, _gShowStats@PAGE
	ldrb	w24, [x8, _gShowStats@PAGEOFF]
	adrp	x25, _gFallbackNote@PAGE
	ldr	x0, [x25, _gFallbackNote@PAGEOFF]
	ldr	w21, [x28, _gEntities@PAGEOFF]
Lloh472:
	adrp	x8, _gTargetFPS@PAGE
Lloh473:
	ldr	w28, [x8, _gTargetFPS@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
Lloh474:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh475:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
Lloh476:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh477:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	ldr	x10, [x25, _gFallbackNote@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	stp	x8, x9, [sp, #40]
	stp	x28, x24, [sp, #24]
	stp	x23, x21, [sp, #8]
Lloh478:
	adrp	x0, l__unnamed_cfstring_.299@PAGE
Lloh479:
	add	x0, x0, l__unnamed_cfstring_.299@PAGEOFF
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	str	x8, [sp]
	bl	_rl_log
LBB10_82:
	mov	x0, x22
	bl	_objc_release
	b	LBB10_95
LBB10_83:
Lloh480:
	adrp	x0, l__unnamed_cfstring_.34@PAGE
Lloh481:
	add	x0, x0, l__unnamed_cfstring_.34@PAGEOFF
	bl	_esp_set_error
	adrp	x23, _gLastError@PAGE
LBB10_84:
	mov	x0, x22
	bl	_objc_release
	bl	_esp_status_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh483:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh485:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh486:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh487:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh488:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh489:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	ldr	x8, [x23, _gLastError@PAGEOFF]
Lloh490:
	adrp	x9, l__unnamed_cfstring_.105@PAGE
Lloh491:
	add	x9, x9, l__unnamed_cfstring_.105@PAGEOFF
LBB10_85:
	cmp	x8, #0
	csel	x2, x9, x8, eq
Lloh492:
	adrp	x3, l__unnamed_cfstring_.31@PAGE
Lloh493:
	add	x3, x3, l__unnamed_cfstring_.31@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	b	LBB10_98
LBB10_86:
	ldr	x0, [x24, _gMode@PAGEOFF]
Lloh494:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh495:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB10_89
; %bb.87:
Lloh496:
	adrp	x8, _gFallbackNote@PAGE
Lloh497:
	ldr	x0, [x8, _gFallbackNote@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	cbz	x0, LBB10_89
; %bb.88:
Lloh498:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh499:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_72
LBB10_89:
	bl	_esp_mode_cleanup
	add	x1, sp, #79
	mov	x0, x20
	bl	_esp_mode_start
	cbz	w0, LBB10_103
; %bb.90:
	ldr	x0, [x24, _gMode@PAGEOFF]
Lloh500:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh501:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB10_92
; %bb.91:
	bl	_esp_layers_apply_count
LBB10_92:
	bl	_esp_reset_stats
	ldr	x8, [x24, _gMode@PAGEOFF]
Lloh502:
	adrp	x9, l__unnamed_cfstring_.114@PAGE
Lloh503:
	add	x9, x9, l__unnamed_cfstring_.114@PAGEOFF
	cmp	x8, #0
	csel	x21, x9, x8, eq
	adrp	x22, _gFallbackNote@PAGE
	ldr	x0, [x22, _gFallbackNote@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
Lloh504:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh505:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
	cmp	x0, #0
	csel	x8, x23, x8, eq
	ldr	x9, [x22, _gFallbackNote@PAGEOFF]
	cmp	x9, #0
	csel	x9, x23, x9, eq
	stp	x8, x9, [sp, #16]
	stp	x20, x21, [sp]
Lloh506:
	adrp	x0, l__unnamed_cfstring_.111@PAGE
Lloh507:
	add	x0, x0, l__unnamed_cfstring_.111@PAGEOFF
	bl	_rl_log
LBB10_93:
	ldr	w8, [sp, #64]                   ; 4-byte Folded Reload
	cbz	w8, LBB10_95
; %bb.94:
	bl	_esp_schedule_timer
LBB10_95:
	ldrb	w8, [x26, _gRunning@PAGEOFF]
	tbnz	w8, #0, LBB10_97
; %bb.96:
	mov	w8, #1                          ; =0x1
	strb	w8, [x26, _gRunning@PAGEOFF]
LBB10_97:
	bl	_esp_status_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh508:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh509:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB10_98:
	mov	x0, x21
	bl	_objc_retain
	mov	x0, x21
LBB10_99:
	bl	_objc_release
LBB10_100:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-96]
Lloh510:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh511:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh512:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB10_105
; %bb.101:
	mov	x0, x21
	ldp	x29, x30, [sp, #320]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #304]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #288]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #272]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #256]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #240]            ; 16-byte Folded Reload
	add	sp, sp, #336
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1063
	brk	#0xc471
Ltmp1063:
	b	_objc_autoreleaseReturnValue
LBB10_102:
Lloh513:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh514:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh515:
	adrp	x9, l__unnamed_cfstring_.25@PAGE
Lloh516:
	add	x9, x9, l__unnamed_cfstring_.25@PAGEOFF
Lloh517:
	adrp	x10, l__unnamed_cfstring_.31@PAGE
Lloh518:
	add	x10, x10, l__unnamed_cfstring_.31@PAGEOFF
	stp	x9, x10, [sp, #80]
Lloh519:
	adrp	x9, l__unnamed_cfstring_.68@PAGE
Lloh520:
	add	x9, x9, l__unnamed_cfstring_.68@PAGEOFF
Lloh521:
	adrp	x10, l__unnamed_cfstring_.71@PAGE
Lloh522:
	add	x10, x10, l__unnamed_cfstring_.71@PAGEOFF
	stp	x8, x9, [sp, #120]
	str	x20, [sp, #136]
Lloh523:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh524:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	stp	x10, x8, [sp, #96]
Lloh525:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh526:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh527:
	adrp	x8, _gRunning@PAGE
	ldrb	w2, [x8, _gRunning@PAGEOFF]
Lloh528:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh529:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x21, [sp, #112]
Lloh530:
	adrp	x8, _gMode@PAGE
Lloh531:
	ldr	x8, [x8, _gMode@PAGEOFF]
Lloh532:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh533:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
	stp	x0, x8, [sp, #144]
Lloh534:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh535:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh536:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh537:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	add	x2, sp, #120
	add	x3, sp, #80
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	b	LBB10_99
LBB10_103:
	strb	wzr, [x26, _gRunning@PAGEOFF]
	bl	_esp_status_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh541:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh542:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh543:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh544:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh545:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	ldr	x8, [x25, _gLastError@PAGEOFF]
Lloh546:
	adrp	x9, l__unnamed_cfstring_.108@PAGE
Lloh547:
	add	x9, x9, l__unnamed_cfstring_.108@PAGEOFF
	b	LBB10_85
LBB10_104:
	bl	_esp_demo_handle.cold.1
	b	LBB10_2
LBB10_105:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdrGotLdr	Lloh305, Lloh306, Lloh307
	.loh AdrpLdrGotLdr	Lloh313, Lloh314, Lloh315
	.loh AdrpLdrGotLdr	Lloh310, Lloh311, Lloh312
	.loh AdrpLdr	Lloh335, Lloh336
	.loh AdrpAdrp	Lloh333, Lloh335
	.loh AdrpLdr	Lloh333, Lloh334
	.loh AdrpAdd	Lloh331, Lloh332
	.loh AdrpLdr	Lloh329, Lloh330
	.loh AdrpAdrp	Lloh328, Lloh329
	.loh AdrpAdrp	Lloh326, Lloh328
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpAdd	Lloh322, Lloh323
	.loh AdrpAdd	Lloh320, Lloh321
	.loh AdrpLdrGot	Lloh318, Lloh319
	.loh AdrpAdd	Lloh316, Lloh317
	.loh AdrpLdr	Lloh337, Lloh338
	.loh AdrpLdrGot	Lloh339, Lloh340
	.loh AdrpLdr	Lloh345, Lloh346
	.loh AdrpAdd	Lloh343, Lloh344
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpAdd	Lloh353, Lloh354
	.loh AdrpLdr	Lloh351, Lloh352
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpAdd	Lloh347, Lloh348
	.loh AdrpAdd	Lloh355, Lloh356
	.loh AdrpAdd	Lloh357, Lloh358
	.loh AdrpAdd	Lloh359, Lloh360
	.loh AdrpAdd	Lloh361, Lloh362
	.loh AdrpAdd	Lloh383, Lloh384
	.loh AdrpLdrGot	Lloh381, Lloh382
	.loh AdrpAdd	Lloh379, Lloh380
	.loh AdrpAdd	Lloh377, Lloh378
	.loh AdrpAdd	Lloh375, Lloh376
	.loh AdrpAdd	Lloh373, Lloh374
	.loh AdrpLdrGot	Lloh371, Lloh372
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpAdd	Lloh365, Lloh366
	.loh AdrpAdd	Lloh363, Lloh364
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpAdd	Lloh387, Lloh388
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpAdd	Lloh393, Lloh394
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpAdd	Lloh395, Lloh396
	.loh AdrpAdd	Lloh399, Lloh400
	.loh AdrpLdr	Lloh403, Lloh404
	.loh AdrpAdd	Lloh401, Lloh402
	.loh AdrpAdd	Lloh405, Lloh406
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpAdd	Lloh407, Lloh408
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpAdd	Lloh413, Lloh414
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpAdd	Lloh427, Lloh428
	.loh AdrpLdrGot	Lloh425, Lloh426
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpAdd	Lloh431, Lloh432
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpAdd	Lloh433, Lloh434
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpAdd	Lloh439, Lloh440
	.loh AdrpAdd	Lloh441, Lloh442
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpAdd	Lloh443, Lloh444
	.loh AdrpAdd	Lloh447, Lloh448
	.loh AdrpLdr	Lloh451, Lloh452
	.loh AdrpAdd	Lloh449, Lloh450
	.loh AdrpAdd	Lloh457, Lloh458
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpAdrp	Lloh453, Lloh455
	.loh AdrpLdr	Lloh453, Lloh454
	.loh AdrpLdrGotLdr	Lloh459, Lloh460, Lloh461
	.loh AdrpLdrGotLdr	Lloh462, Lloh463, Lloh464
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpAdd	Lloh476, Lloh477
	.loh AdrpAdd	Lloh474, Lloh475
	.loh AdrpLdr	Lloh472, Lloh473
	.loh AdrpAdrp	Lloh471, Lloh472
	.loh AdrpAdd	Lloh469, Lloh470
	.loh AdrpAdd	Lloh480, Lloh481
	.loh AdrpAdd	Lloh490, Lloh491
	.loh AdrpAdd	Lloh488, Lloh489
	.loh AdrpLdrGot	Lloh486, Lloh487
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpAdd	Lloh492, Lloh493
	.loh AdrpAdd	Lloh494, Lloh495
	.loh AdrpLdr	Lloh496, Lloh497
	.loh AdrpAdd	Lloh498, Lloh499
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpAdd	Lloh504, Lloh505
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpLdrGotLdr	Lloh510, Lloh511, Lloh512
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpAdrp	Lloh534, Lloh536
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpAdd	Lloh532, Lloh533
	.loh AdrpLdr	Lloh530, Lloh531
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpAdrp	Lloh527, Lloh528
	.loh AdrpAdrp	Lloh525, Lloh527
	.loh AdrpLdr	Lloh525, Lloh526
	.loh AdrpAdd	Lloh523, Lloh524
	.loh AdrpAdd	Lloh521, Lloh522
	.loh AdrpAdd	Lloh519, Lloh520
	.loh AdrpAdd	Lloh517, Lloh518
	.loh AdrpAdd	Lloh515, Lloh516
	.loh AdrpLdrGot	Lloh513, Lloh514
	.loh AdrpAdd	Lloh546, Lloh547
	.loh AdrpAdd	Lloh544, Lloh545
	.loh AdrpLdrGot	Lloh542, Lloh543
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpLdr	Lloh538, Lloh539
	.cfi_endproc
                                        ; -- End function
	.globl	_esp_demo_stop                  ; -- Begin function esp_demo_stop
	.p2align	2
_esp_demo_stop:                         ; @esp_demo_stop
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_esp_stop_internal
	mov	w0, #0                          ; =0x0
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_stop_internal
_esp_stop_internal:                     ; @esp_stop_internal
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_esp_cancel_timer
	bl	_esp_mode_cleanup
Lloh548:
	adrp	x8, _gWin@PAGE
Lloh549:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB12_2
; %bb.1:
Lloh550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh551:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Ltmp112:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp113:
LBB12_2:
Lloh552:
	adrp	x8, _gRunning@PAGE
	strb	wzr, [x8, _gRunning@PAGEOFF]
Lloh553:
	adrp	x8, _gFPS@PAGE
	str	xzr, [x8, _gFPS@PAGEOFF]
Lloh554:
	adrp	x8, _gFrameMs@PAGE
	str	xzr, [x8, _gFrameMs@PAGEOFF]
Lloh555:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh556:
	adrp	x8, _gLoopFps@PAGE
	str	xzr, [x8, _gLoopFps@PAGEOFF]
Lloh557:
	adrp	x0, l__unnamed_cfstring_.270@PAGE
Lloh558:
	add	x0, x0, l__unnamed_cfstring_.270@PAGEOFF
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1064
	brk	#0xc471
Ltmp1064:
	b	_rl_log
LBB12_3:
Ltmp114:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB12_2
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpAdrp	Lloh555, Lloh556
	.loh AdrpAdrp	Lloh554, Lloh555
	.loh AdrpAdrp	Lloh553, Lloh554
	.loh AdrpAdrp	Lloh552, Lloh553
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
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
Ltmp1065:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1065
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function esp_bool_arg
_esp_bool_arg:                          ; @esp_bool_arg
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
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
Lloh559:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh560:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB13_2
; %bb.1:
Lloh561:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh562:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	b	LBB13_9
LBB13_2:
Lloh563:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh564:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB13_9
; %bb.3:
Lloh565:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh566:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh567:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh568:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh569:
	adrp	x2, l__unnamed_cfstring_.273@PAGE
Lloh570:
	add	x2, x2, l__unnamed_cfstring_.273@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.4:
Lloh571:
	adrp	x2, l__unnamed_cfstring_.276@PAGE
Lloh572:
	add	x2, x2, l__unnamed_cfstring_.276@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.5:
Lloh573:
	adrp	x2, l__unnamed_cfstring_.279@PAGE
Lloh574:
	add	x2, x2, l__unnamed_cfstring_.279@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.6:
Lloh575:
	adrp	x2, l__unnamed_cfstring_.282@PAGE
Lloh576:
	add	x2, x2, l__unnamed_cfstring_.282@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbz	w0, #0, LBB13_10
LBB13_7:
	mov	w20, #1                         ; =0x1
LBB13_8:
	mov	x0, x21
	bl	_objc_release
LBB13_9:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB13_10:
Lloh577:
	adrp	x2, l__unnamed_cfstring_.285@PAGE
Lloh578:
	add	x2, x2, l__unnamed_cfstring_.285@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_13
; %bb.11:
Lloh579:
	adrp	x2, l__unnamed_cfstring_.288@PAGE
Lloh580:
	add	x2, x2, l__unnamed_cfstring_.288@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_13
; %bb.12:
Lloh581:
	adrp	x2, l__unnamed_cfstring_.291@PAGE
Lloh582:
	add	x2, x2, l__unnamed_cfstring_.291@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB13_14
LBB13_13:
	mov	w20, #0                         ; =0x0
	b	LBB13_8
LBB13_14:
Lloh583:
	adrp	x2, l__unnamed_cfstring_.294@PAGE
Lloh584:
	add	x2, x2, l__unnamed_cfstring_.294@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB13_9
; %bb.15:
	mov	w20, #0                         ; =0x0
	b	LBB13_9
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpLdr	Lloh561, Lloh562
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpAdd	Lloh569, Lloh570
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdr	Lloh565, Lloh566
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpAdd	Lloh573, Lloh574
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpAdd	Lloh579, Lloh580
	.loh AdrpAdd	Lloh581, Lloh582
	.loh AdrpAdd	Lloh583, Lloh584
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_int_arg
_esp_int_arg:                           ; @esp_int_arg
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
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
Lloh585:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh586:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB14_2
; %bb.1:
Lloh587:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh588:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB14_3
LBB14_2:
Lloh589:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.296@PAGE
Lloh590:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.296@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
LBB14_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpLdr	Lloh587, Lloh588
	.loh AdrpLdr	Lloh589, Lloh590
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function esp_init_entities_range
lCPI15_0:
	.quad	0x4079200000000000              ; double 402
lCPI15_1:
	.quad	0x408b500000000000              ; double 874
lCPI15_2:
	.quad	0x4062c00000000000              ; double 150
lCPI15_3:
	.quad	0x40c3880000000000              ; double 1.0E+4
lCPI15_4:
	.quad	0x4041800000000000              ; double 35
lCPI15_5:
	.quad	0x408f400000000000              ; double 1000
lCPI15_7:
	.quad	0x401921fb53c8d4f1              ; double 6.2831853000000004
	.section	__TEXT,__literal16,16byte_literals
	.p2align	3, 0x0
lCPI15_6:
	.quad	0x3fb47ae147ae147b              ; double 0.080000000000000002
	.quad	0xbfb47ae147ae147b              ; double -0.080000000000000002
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_esp_init_entities_range:               ; @esp_init_entities_range
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #224
	stp	d15, d14, [sp, #64]             ; 16-byte Folded Spill
	stp	d13, d12, [sp, #80]             ; 16-byte Folded Spill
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
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
	bic	w19, w0, w0, asr #31
	cmp	w1, #200
	mov	w8, #200                        ; =0xc8
	csel	w20, w1, w8, lt
	cmp	w19, w20
	b.ge	LBB15_3
; %bb.1:
	mov	w8, #88                         ; =0x58
Lloh591:
	adrp	x9, _gEnts@PAGE
Lloh592:
	add	x9, x9, _gEnts@PAGEOFF
	umaddl	x8, w19, w8, x9
	add	x21, x8, #40
	adrp	x22, _gBounds.2@PAGE
Lloh593:
	adrp	x8, lCPI15_0@PAGE
Lloh594:
	ldr	d0, [x8, lCPI15_0@PAGEOFF]
	str	d0, [sp, #56]                   ; 8-byte Folded Spill
	adrp	x23, _gBounds.3@PAGE
Lloh595:
	adrp	x8, lCPI15_1@PAGE
Lloh596:
	ldr	d0, [x8, lCPI15_1@PAGEOFF]
	str	d0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x9, #4629700416936869888        ; =0x4040000000000000
	mov	x8, #4633078116657397760        ; =0x404c000000000000
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
	mov	x8, #-4585227370616586240       ; =0xc05e000000000000
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
Lloh597:
	adrp	x8, lCPI15_2@PAGE
Lloh598:
	ldr	d13, [x8, lCPI15_2@PAGEOFF]
Lloh599:
	adrp	x8, lCPI15_3@PAGE
Lloh600:
	ldr	d8, [x8, lCPI15_3@PAGEOFF]
	mov	x9, #-4588042120383692800       ; =0xc054000000000000
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	fmov	d10, x8
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	stp	x8, x9, [sp, #8]                ; 16-byte Folded Spill
Lloh601:
	adrp	x8, lCPI15_4@PAGE
Lloh602:
	ldr	d11, [x8, lCPI15_4@PAGEOFF]
Lloh603:
	adrp	x8, lCPI15_5@PAGE
Lloh604:
	ldr	d12, [x8, lCPI15_5@PAGEOFF]
	mov	w24, #8                         ; =0x8
Lloh605:
	adrp	x8, lCPI15_7@PAGE
Lloh606:
	ldr	d15, [x8, lCPI15_7@PAGEOFF]
	mov	w25, #171                       ; =0xab
	mov	w26, #6                         ; =0x6
Lloh607:
	adrp	x27, lCPI15_6@PAGE
Lloh608:
	add	x27, x27, lCPI15_6@PAGEOFF
LBB15_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	d0, [x22, _gBounds.2@PAGEOFF]
	fmov	d1, #1.00000000
	fcmp	d0, d1
	ldr	d2, [sp, #56]                   ; 8-byte Folded Reload
	fcsel	d9, d0, d2, gt
	ldr	d0, [x23, _gBounds.3@PAGEOFF]
	movi.2d	v2, #0000000000000000
	stur	q2, [x21, #-40]
	fcmp	d0, d1
	ldr	d1, [sp, #48]                   ; 8-byte Folded Reload
	fcsel	d14, d0, d1, gt
	stur	q2, [x21, #-24]
	stur	q2, [x21, #-8]
	stur	q2, [x21, #8]
	stur	q2, [x21, #24]
	str	xzr, [x21, #40]
	mov	w0, #28                         ; =0x1c
	bl	_arc4random_uniform
	ucvtf	d0, w0
	ldr	d1, [sp, #40]                   ; 8-byte Folded Reload
	fadd	d0, d0, d1
	stur	d0, [x21, #-24]
	mov	w0, #54                         ; =0x36
	bl	_arc4random_uniform
	ucvtf	d0, w0
	ldr	d1, [sp, #32]                   ; 8-byte Folded Reload
	fadd	d0, d0, d1
	stur	d0, [x21, #-16]
	ldur	d1, [x21, #-24]
	fsub	d1, d9, d1
	fmov	d2, #-20.00000000
	fadd	d1, d1, d2
	fmov	d2, #20.00000000
	fcmp	d1, d2
	fcsel	d9, d2, d1, mi
	fsub	d0, d14, d0
	ldr	d1, [sp, #24]                   ; 8-byte Folded Reload
	fadd	d0, d0, d1
	fcmp	d0, d13
	fcsel	d14, d13, d0, mi
	mov	w0, #10000                      ; =0x2710
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d8
	fmov	d1, #10.00000000
	fmadd	d0, d0, d9, d1
	stur	d0, [x21, #-40]
	mov	w0, #10000                      ; =0x2710
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d8
	ldp	d2, d1, [sp, #8]                ; 16-byte Folded Reload
	fadd	d1, d14, d1
	fcmp	d14, d10
	fcsel	d1, d1, d2, gt
	fmadd	d0, d0, d1, d10
	stur	d0, [x21, #-32]
	mov	w0, #70                         ; =0x46
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fadd	d9, d0, d11
	mov	w0, #45                         ; =0x2d
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fmov	d1, #22.00000000
	fadd	d14, d0, d1
	mov	w0, #2                          ; =0x2
	bl	_arc4random_uniform
	fneg	d0, d9
	cmp	w0, #0
	fcsel	d0, d0, d9, eq
	stur	d0, [x21, #-8]
	mov	w0, #2                          ; =0x2
	bl	_arc4random_uniform
	fneg	d0, d14
	cmp	w0, #0
	fcsel	d0, d0, d14, eq
	str	d0, [x21]
	mov	w0, #1000                       ; =0x3e8
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d12
	fmov	d1, #0.25000000
	fmov	d2, #0.75000000
	fmadd	d0, d0, d2, d1
	str	d0, [x21, #8]
	mov	w0, #2                          ; =0x2
	bl	_arc4random_uniform
	cmp	w0, #0
	csel	x8, x24, xzr, eq
	add	x8, x27, x8
	ldr	d0, [x8]
	str	d0, [x21, #16]
	mov	w0, #1000                       ; =0x3e8
	bl	_arc4random_uniform
	ucvtf	d0, w0
	fdiv	d0, d0, d12
	fmul	d0, d0, d15
	str	d0, [x21, #24]
	and	w8, w19, #0xff
	mul	w8, w8, w25
	lsr	w8, w8, #10
	msub	w8, w8, w26, w19
	and	w8, w8, #0xff
	str	w8, [x21, #32]
	movi.2d	v0, #0xffffffffffffffff
	stur	d0, [x21, #36]
	add	x19, x19, #1
	add	x21, x21, #88
	cmp	x20, x19
	b.ne	LBB15_2
LBB15_3:
	adrp	x8, _gEntsReady@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gEntsReady@PAGEOFF]
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #144]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #96]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #80]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
	.loh AdrpAdd	Lloh607, Lloh608
	.loh AdrpLdr	Lloh605, Lloh606
	.loh AdrpAdrp	Lloh603, Lloh605
	.loh AdrpLdr	Lloh603, Lloh604
	.loh AdrpAdrp	Lloh601, Lloh603
	.loh AdrpLdr	Lloh601, Lloh602
	.loh AdrpLdr	Lloh599, Lloh600
	.loh AdrpAdrp	Lloh597, Lloh599
	.loh AdrpLdr	Lloh597, Lloh598
	.loh AdrpLdr	Lloh595, Lloh596
	.loh AdrpAdrp	Lloh593, Lloh595
	.loh AdrpLdr	Lloh593, Lloh594
	.loh AdrpAdd	Lloh591, Lloh592
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_mode_cleanup
_esp_mode_cleanup:                      ; @esp_mode_cleanup
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #992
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
Lloh609:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh610:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh611:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x23, _gMode@PAGE
	ldr	x0, [x23, _gMode@PAGEOFF]
Lloh612:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh613:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh614:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh615:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x1, x19
	bl	_objc_msgSend
	cbz	w0, LBB16_64
; %bb.1:
	adrp	x19, _gLayerStatsLabel@PAGE
	adrp	x28, _gLayerBoxes@PAGE
	ldr	x0, [x19, _gLayerStatsLabel@PAGEOFF]
	adrp	x27, _gLayerSnaps@PAGE
	cbz	x0, LBB16_4
; %bb.2:
Lloh616:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.306@PAGE
Lloh617:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
Ltmp129:
	bl	_objc_msgSend
Ltmp130:
; %bb.3:
	ldr	x0, [x19, _gLayerStatsLabel@PAGEOFF]
	str	xzr, [x19, _gLayerStatsLabel@PAGEOFF]
	bl	_objc_release
LBB16_4:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #272]
	ldr	x20, [x28, _gLayerBoxes@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Lloh618:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh619:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp132:
	add	x2, sp, #272
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp133:
; %bb.5:
	mov	x21, x0
	cbz	x0, LBB16_14
; %bb.6:
	ldr	x8, [sp, #288]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.306@PAGE
LBB16_7:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_8 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
LBB16_8:                                ;   Parent Loop BB16_7 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_10
; %bb.9:                                ;   in Loop: Header=BB16_8 Depth=2
Ltmp135:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp136:
LBB16_10:                               ;   in Loop: Header=BB16_8 Depth=2
	ldr	x8, [sp, #280]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp137:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp138:
; %bb.11:                               ;   in Loop: Header=BB16_8 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_8
; %bb.12:                               ;   in Loop: Header=BB16_7 Depth=1
Ltmp140:
	add	x2, sp, #272
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp141:
; %bb.13:                               ;   in Loop: Header=BB16_7 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_7
LBB16_14:
Ltmp143:
	mov	x0, x20
	bl	_objc_release
Ltmp144:
; %bb.15:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x20, [x27, _gLayerSnaps@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp145:
	add	x2, sp, #208
	add	x3, sp, #720
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp146:
; %bb.16:
	mov	x21, x0
	cbz	x0, LBB16_25
; %bb.17:
	ldr	x8, [sp, #224]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.310@PAGE
LBB16_18:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_19 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
LBB16_19:                               ;   Parent Loop BB16_18 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_21
; %bb.20:                               ;   in Loop: Header=BB16_19 Depth=2
Ltmp148:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp149:
LBB16_21:                               ;   in Loop: Header=BB16_19 Depth=2
	ldr	x8, [sp, #216]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp150:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp151:
; %bb.22:                               ;   in Loop: Header=BB16_19 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_19
; %bb.23:                               ;   in Loop: Header=BB16_18 Depth=1
Ltmp153:
	add	x2, sp, #208
	add	x3, sp, #720
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp154:
; %bb.24:                               ;   in Loop: Header=BB16_18 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_18
LBB16_25:
Ltmp156:
	mov	x0, x20
	bl	_objc_release
Ltmp157:
; %bb.26:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
Lloh620:
	adrp	x8, _gLayerNames@PAGE
Lloh621:
	ldr	x20, [x8, _gLayerNames@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp158:
	add	x2, sp, #144
	add	x3, sp, #592
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp159:
; %bb.27:
	mov	x21, x0
	cbz	x0, LBB16_36
; %bb.28:
	ldr	x8, [sp, #160]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.306@PAGE
LBB16_29:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_30 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
LBB16_30:                               ;   Parent Loop BB16_29 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_32
; %bb.31:                               ;   in Loop: Header=BB16_30 Depth=2
Ltmp161:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp162:
LBB16_32:                               ;   in Loop: Header=BB16_30 Depth=2
	ldr	x8, [sp, #152]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp163:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp164:
; %bb.33:                               ;   in Loop: Header=BB16_30 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_30
; %bb.34:                               ;   in Loop: Header=BB16_29 Depth=1
Ltmp166:
	add	x2, sp, #144
	add	x3, sp, #592
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp167:
; %bb.35:                               ;   in Loop: Header=BB16_29 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_29
LBB16_36:
Ltmp169:
	mov	x0, x20
	bl	_objc_release
Ltmp170:
; %bb.37:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Lloh622:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh623:
	ldr	x20, [x8, _gLayerHpBgs@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp171:
	add	x2, sp, #80
	add	x3, sp, #464
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp172:
; %bb.38:
	mov	x21, x0
	cbz	x0, LBB16_47
; %bb.39:
	ldr	x8, [sp, #96]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.306@PAGE
LBB16_40:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_41 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
LBB16_41:                               ;   Parent Loop BB16_40 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_43
; %bb.42:                               ;   in Loop: Header=BB16_41 Depth=2
Ltmp174:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp175:
LBB16_43:                               ;   in Loop: Header=BB16_41 Depth=2
	ldr	x8, [sp, #88]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp176:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp177:
; %bb.44:                               ;   in Loop: Header=BB16_41 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_41
; %bb.45:                               ;   in Loop: Header=BB16_40 Depth=1
Ltmp179:
	add	x2, sp, #80
	add	x3, sp, #464
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp180:
; %bb.46:                               ;   in Loop: Header=BB16_40 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_40
LBB16_47:
Ltmp182:
	mov	x0, x20
	bl	_objc_release
Ltmp183:
; %bb.48:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh624:
	adrp	x8, _gLayerHpFills@PAGE
Lloh625:
	ldr	x20, [x8, _gLayerHpFills@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp184:
	add	x2, sp, #16
	add	x3, sp, #336
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp185:
; %bb.49:
	mov	x21, x0
	cbz	x0, LBB16_58
; %bb.50:
	ldr	x8, [sp, #32]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.306@PAGE
LBB16_51:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_52 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
LBB16_52:                               ;   Parent Loop BB16_51 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_54
; %bb.53:                               ;   in Loop: Header=BB16_52 Depth=2
Ltmp187:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp188:
LBB16_54:                               ;   in Loop: Header=BB16_52 Depth=2
	ldr	x8, [sp, #24]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp189:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp190:
; %bb.55:                               ;   in Loop: Header=BB16_52 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_52
; %bb.56:                               ;   in Loop: Header=BB16_51 Depth=1
Ltmp192:
	add	x2, sp, #16
	add	x3, sp, #336
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp193:
; %bb.57:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_51
LBB16_58:
Ltmp200:
	mov	x0, x20
	bl	_objc_release
Ltmp201:
LBB16_59:
	ldr	x0, [x28, _gLayerBoxes@PAGEOFF]
	str	xzr, [x28, _gLayerBoxes@PAGEOFF]
Ltmp202:
	bl	_objc_release
Ltmp203:
; %bb.60:
	ldr	x0, [x27, _gLayerSnaps@PAGEOFF]
	str	xzr, [x27, _gLayerSnaps@PAGEOFF]
Ltmp204:
	bl	_objc_release
Ltmp205:
; %bb.61:
	adrp	x8, _gLayerNames@PAGE
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
	str	xzr, [x8, _gLayerNames@PAGEOFF]
Ltmp206:
	bl	_objc_release
Ltmp207:
; %bb.62:
	adrp	x8, _gLayerHpBgs@PAGE
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
	str	xzr, [x8, _gLayerHpBgs@PAGEOFF]
Ltmp208:
	bl	_objc_release
Ltmp209:
; %bb.63:
	adrp	x8, _gLayerHpFills@PAGE
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
	str	xzr, [x8, _gLayerHpFills@PAGEOFF]
Ltmp210:
	bl	_objc_release
Ltmp211:
	b	LBB16_76
LBB16_64:
	ldr	x0, [x23, _gMode@PAGEOFF]
Lloh626:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh627:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	mov	x1, x19
	bl	_objc_msgSend
	cbz	w0, LBB16_72
; %bb.65:
	adrp	x20, _gImageLayerRemote@PAGE
	ldr	x0, [x20, _gImageLayerRemote@PAGEOFF]
	cbz	x0, LBB16_67
; %bb.66:
Ltmp121:
	str	xzr, [sp]
Lloh628:
	adrp	x1, l_.str.314@PAGE
Lloh629:
	add	x1, x1, l_.str.314@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp122:
LBB16_67:
	adrp	x21, _gImageLayer@PAGE
	ldr	x0, [x21, _gImageLayer@PAGEOFF]
	cbz	x0, LBB16_71
; %bb.68:
Lloh630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh631:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Ltmp124:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp125:
; %bb.69:
	ldr	x0, [x21, _gImageLayer@PAGEOFF]
Lloh632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.310@PAGE
Lloh633:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.310@PAGEOFF]
Ltmp126:
	bl	_objc_msgSend
Ltmp127:
LBB16_70:
	ldr	x0, [x21, _gImageLayer@PAGEOFF]
	str	xzr, [x21, _gImageLayer@PAGEOFF]
	bl	_objc_release
LBB16_71:
	str	xzr, [x20, _gImageLayerRemote@PAGEOFF]
	b	LBB16_76
LBB16_72:
	ldr	x0, [x23, _gMode@PAGEOFF]
Lloh634:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh635:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x19
	bl	_objc_msgSend
	cbz	w0, LBB16_76
; %bb.73:
	adrp	x20, _gCanvasWebView@PAGE
	ldr	x0, [x20, _gCanvasWebView@PAGEOFF]
	cbz	x0, LBB16_75
; %bb.74:
Lloh636:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.306@PAGE
Lloh637:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.306@PAGEOFF]
Ltmp115:
	bl	_objc_msgSend
Ltmp116:
LBB16_75:
	ldr	x0, [x20, _gCanvasWebView@PAGEOFF]
	str	xzr, [x20, _gCanvasWebView@PAGEOFF]
	bl	_objc_release
Lloh638:
	adrp	x8, _gCanvasWebViewRemote@PAGE
	str	xzr, [x8, _gCanvasWebViewRemote@PAGEOFF]
Lloh639:
	adrp	x8, _gCanvasHTML@PAGE
	ldr	x0, [x8, _gCanvasHTML@PAGEOFF]
	str	xzr, [x8, _gCanvasHTML@PAGEOFF]
	bl	_objc_release
Lloh640:
	adrp	x8, _gCanvasReady@PAGE
	strb	wzr, [x8, _gCanvasReady@PAGEOFF]
Lloh641:
	adrp	x8, _gCanvasTitleSeen@PAGE
	strb	wzr, [x8, _gCanvasTitleSeen@PAGEOFF]
Lloh642:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
LBB16_76:
	ldr	x0, [x23, _gMode@PAGEOFF]
	str	xzr, [x23, _gMode@PAGEOFF]
Ltmp212:
	bl	_objc_release
Ltmp213:
; %bb.77:
	ldur	x8, [x29, #-96]
Lloh643:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh644:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh645:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB16_79
; %bb.78:
	add	sp, sp, #992
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB16_79:
	bl	___stack_chk_fail
LBB16_80:
Ltmp117:
	mov	x19, x0
	cbz	w1, LBB16_115
; %bb.81:
	cmp	w1, #1
	b.ne	LBB16_115
; %bb.82:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp118:
	str	x19, [sp]
Lloh646:
	adrp	x0, l__unnamed_cfstring_.317@PAGE
Lloh647:
	add	x0, x0, l__unnamed_cfstring_.317@PAGEOFF
	bl	_rl_log
Ltmp119:
; %bb.83:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB16_75
LBB16_84:
Ltmp120:
	b	LBB16_113
LBB16_85:
Ltmp123:
	mov	x19, x0
	cbz	w1, LBB16_115
; %bb.86:
	cmp	w1, #1
	b.ne	LBB16_115
; %bb.87:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB16_67
LBB16_88:
Ltmp128:
	mov	x19, x0
	cbz	w1, LBB16_115
; %bb.89:
	cmp	w1, #1
	b.ne	LBB16_115
; %bb.90:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB16_70
LBB16_91:
Ltmp131:
	mov	x19, x0
	cbnz	w1, LBB16_108
	b	LBB16_115
LBB16_92:
Ltmp186:
	b	LBB16_107
LBB16_93:
Ltmp173:
	b	LBB16_107
LBB16_94:
Ltmp160:
	b	LBB16_107
LBB16_95:
Ltmp147:
	b	LBB16_107
LBB16_96:
Ltmp134:
	b	LBB16_107
LBB16_97:
Ltmp194:
	b	LBB16_107
LBB16_98:
Ltmp181:
	b	LBB16_107
LBB16_99:
Ltmp168:
	b	LBB16_107
LBB16_100:
Ltmp155:
	b	LBB16_107
LBB16_101:
Ltmp142:
	b	LBB16_107
LBB16_102:
Ltmp191:
	b	LBB16_107
LBB16_103:
Ltmp178:
	b	LBB16_107
LBB16_104:
Ltmp165:
	b	LBB16_107
LBB16_105:
Ltmp152:
	b	LBB16_107
LBB16_106:
Ltmp139:
LBB16_107:
	mov	x19, x0
                                        ; kill: def $w1 killed $w1 killed $x1 def $x1
LBB16_108:
	cmp	w1, #1
	b.ne	LBB16_115
; %bb.109:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp195:
	str	x19, [sp]
Lloh648:
	adrp	x0, l__unnamed_cfstring_.313@PAGE
Lloh649:
	add	x0, x0, l__unnamed_cfstring_.313@PAGEOFF
	bl	_rl_log
Ltmp196:
; %bb.110:
Ltmp198:
	mov	x0, x19
	bl	_objc_release
Ltmp199:
; %bb.111:
	bl	_objc_end_catch
	b	LBB16_59
LBB16_112:
Ltmp197:
LBB16_113:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB16_115
LBB16_114:
Ltmp214:
	mov	x19, x0
LBB16_115:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh614, Lloh615
	.loh AdrpLdr	Lloh612, Lloh613
	.loh AdrpLdrGotLdr	Lloh609, Lloh610, Lloh611
	.loh AdrpLdr	Lloh616, Lloh617
	.loh AdrpLdr	Lloh618, Lloh619
	.loh AdrpLdr	Lloh620, Lloh621
	.loh AdrpLdr	Lloh622, Lloh623
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpAdd	Lloh626, Lloh627
	.loh AdrpAdd	Lloh628, Lloh629
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpAdd	Lloh634, Lloh635
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpAdrp	Lloh641, Lloh642
	.loh AdrpAdrp	Lloh640, Lloh641
	.loh AdrpAdrp	Lloh638, Lloh639
	.loh AdrpLdrGotLdr	Lloh643, Lloh644, Lloh645
	.loh AdrpAdd	Lloh646, Lloh647
	.loh AdrpAdd	Lloh648, Lloh649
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
	.uleb128 Ltmp129-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp129
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp130-Ltmp129                ;   Call between Ltmp129 and Ltmp130
	.uleb128 Ltmp131-Lfunc_begin4           ;     jumps to Ltmp131
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp130-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp132-Ltmp130                ;   Call between Ltmp130 and Ltmp132
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp132-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.uleb128 Ltmp134-Lfunc_begin4           ;     jumps to Ltmp134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp138-Ltmp135                ;   Call between Ltmp135 and Ltmp138
	.uleb128 Ltmp139-Lfunc_begin4           ;     jumps to Ltmp139
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp140-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp141-Ltmp140                ;   Call between Ltmp140 and Ltmp141
	.uleb128 Ltmp142-Lfunc_begin4           ;     jumps to Ltmp142
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp143-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp144-Ltmp143                ;   Call between Ltmp143 and Ltmp144
	.uleb128 Ltmp214-Lfunc_begin4           ;     jumps to Ltmp214
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp144-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp145-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp146-Ltmp145                ;   Call between Ltmp145 and Ltmp146
	.uleb128 Ltmp147-Lfunc_begin4           ;     jumps to Ltmp147
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp148-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp151-Ltmp148                ;   Call between Ltmp148 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin4           ;     jumps to Ltmp152
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp153-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp154-Ltmp153                ;   Call between Ltmp153 and Ltmp154
	.uleb128 Ltmp155-Lfunc_begin4           ;     jumps to Ltmp155
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp156-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp157-Ltmp156                ;   Call between Ltmp156 and Ltmp157
	.uleb128 Ltmp214-Lfunc_begin4           ;     jumps to Ltmp214
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp157-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp158-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp159-Ltmp158                ;   Call between Ltmp158 and Ltmp159
	.uleb128 Ltmp160-Lfunc_begin4           ;     jumps to Ltmp160
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp161-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp164-Ltmp161                ;   Call between Ltmp161 and Ltmp164
	.uleb128 Ltmp165-Lfunc_begin4           ;     jumps to Ltmp165
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp166-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp167-Ltmp166                ;   Call between Ltmp166 and Ltmp167
	.uleb128 Ltmp168-Lfunc_begin4           ;     jumps to Ltmp168
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp169-Lfunc_begin4           ; >> Call Site 17 <<
	.uleb128 Ltmp170-Ltmp169                ;   Call between Ltmp169 and Ltmp170
	.uleb128 Ltmp214-Lfunc_begin4           ;     jumps to Ltmp214
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp170-Lfunc_begin4           ; >> Call Site 18 <<
	.uleb128 Ltmp171-Ltmp170                ;   Call between Ltmp170 and Ltmp171
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp171-Lfunc_begin4           ; >> Call Site 19 <<
	.uleb128 Ltmp172-Ltmp171                ;   Call between Ltmp171 and Ltmp172
	.uleb128 Ltmp173-Lfunc_begin4           ;     jumps to Ltmp173
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp174-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp177-Ltmp174                ;   Call between Ltmp174 and Ltmp177
	.uleb128 Ltmp178-Lfunc_begin4           ;     jumps to Ltmp178
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp179-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp180-Ltmp179                ;   Call between Ltmp179 and Ltmp180
	.uleb128 Ltmp181-Lfunc_begin4           ;     jumps to Ltmp181
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp182-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Ltmp183-Ltmp182                ;   Call between Ltmp182 and Ltmp183
	.uleb128 Ltmp214-Lfunc_begin4           ;     jumps to Ltmp214
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp183-Lfunc_begin4           ; >> Call Site 23 <<
	.uleb128 Ltmp184-Ltmp183                ;   Call between Ltmp183 and Ltmp184
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp184-Lfunc_begin4           ; >> Call Site 24 <<
	.uleb128 Ltmp185-Ltmp184                ;   Call between Ltmp184 and Ltmp185
	.uleb128 Ltmp186-Lfunc_begin4           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp187-Lfunc_begin4           ; >> Call Site 25 <<
	.uleb128 Ltmp190-Ltmp187                ;   Call between Ltmp187 and Ltmp190
	.uleb128 Ltmp191-Lfunc_begin4           ;     jumps to Ltmp191
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp192-Lfunc_begin4           ; >> Call Site 26 <<
	.uleb128 Ltmp193-Ltmp192                ;   Call between Ltmp192 and Ltmp193
	.uleb128 Ltmp194-Lfunc_begin4           ;     jumps to Ltmp194
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp200-Lfunc_begin4           ; >> Call Site 27 <<
	.uleb128 Ltmp211-Ltmp200                ;   Call between Ltmp200 and Ltmp211
	.uleb128 Ltmp214-Lfunc_begin4           ;     jumps to Ltmp214
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin4           ; >> Call Site 28 <<
	.uleb128 Ltmp121-Ltmp211                ;   Call between Ltmp211 and Ltmp121
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin4           ; >> Call Site 29 <<
	.uleb128 Ltmp122-Ltmp121                ;   Call between Ltmp121 and Ltmp122
	.uleb128 Ltmp123-Lfunc_begin4           ;     jumps to Ltmp123
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp124-Lfunc_begin4           ; >> Call Site 30 <<
	.uleb128 Ltmp127-Ltmp124                ;   Call between Ltmp124 and Ltmp127
	.uleb128 Ltmp128-Lfunc_begin4           ;     jumps to Ltmp128
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp127-Lfunc_begin4           ; >> Call Site 31 <<
	.uleb128 Ltmp115-Ltmp127                ;   Call between Ltmp127 and Ltmp115
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp115-Lfunc_begin4           ; >> Call Site 32 <<
	.uleb128 Ltmp116-Ltmp115                ;   Call between Ltmp115 and Ltmp116
	.uleb128 Ltmp117-Lfunc_begin4           ;     jumps to Ltmp117
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp116-Lfunc_begin4           ; >> Call Site 33 <<
	.uleb128 Ltmp212-Ltmp116                ;   Call between Ltmp116 and Ltmp212
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp212-Lfunc_begin4           ; >> Call Site 34 <<
	.uleb128 Ltmp213-Ltmp212                ;   Call between Ltmp212 and Ltmp213
	.uleb128 Ltmp214-Lfunc_begin4           ;     jumps to Ltmp214
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp213-Lfunc_begin4           ; >> Call Site 35 <<
	.uleb128 Ltmp118-Ltmp213                ;   Call between Ltmp213 and Ltmp118
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin4           ; >> Call Site 36 <<
	.uleb128 Ltmp119-Ltmp118                ;   Call between Ltmp118 and Ltmp119
	.uleb128 Ltmp120-Lfunc_begin4           ;     jumps to Ltmp120
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp119-Lfunc_begin4           ; >> Call Site 37 <<
	.uleb128 Ltmp195-Ltmp119                ;   Call between Ltmp119 and Ltmp195
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp195-Lfunc_begin4           ; >> Call Site 38 <<
	.uleb128 Ltmp196-Ltmp195                ;   Call between Ltmp195 and Ltmp196
	.uleb128 Ltmp197-Lfunc_begin4           ;     jumps to Ltmp197
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp198-Lfunc_begin4           ; >> Call Site 39 <<
	.uleb128 Ltmp199-Ltmp198                ;   Call between Ltmp198 and Ltmp199
	.uleb128 Ltmp214-Lfunc_begin4           ;     jumps to Ltmp214
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp199-Lfunc_begin4           ; >> Call Site 40 <<
	.uleb128 Lfunc_end4-Ltmp199             ;   Call between Ltmp199 and Lfunc_end4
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1066:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1066
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function esp_mode_start
lCPI17_0:
	.quad	0x3fdccccccccccccd              ; double 0.45000000000000001
lCPI17_1:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI17_2:
	.quad	0x3fc851eb851eb852              ; double 0.19
lCPI17_3:
	.quad	0x3fea3d70a3d70a3d              ; double 0.81999999999999995
lCPI17_4:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
lCPI17_5:
	.quad	0x3feae147ae147ae1              ; double 0.83999999999999997
lCPI17_6:
	.quad	0x3fa47ae147ae147b              ; double 0.040000000000000001
lCPI17_7:
	.quad	0x3fd147ae147ae148              ; double 0.27000000000000002
lCPI17_8:
	.quad	0x3fcd70a3d70a3d71              ; double 0.23000000000000001
lCPI17_9:
	.quad	0x4074a00000000000              ; double 330
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_esp_mode_start:                        ; @esp_mode_start
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
	sub	sp, sp, #480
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
Lloh650:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh651:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh652:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_objc_retain
	str	x20, [sp, #48]                  ; 8-byte Folded Spill
	strb	wzr, [x20]
	adrp	x8, _gFallbackNote@PAGE
	ldr	x0, [x8, _gFallbackNote@PAGEOFF]
	str	xzr, [x8, _gFallbackNote@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gCanvasError@PAGE
	ldr	x0, [x8, _gCanvasError@PAGEOFF]
	str	xzr, [x8, _gCanvasError@PAGEOFF]
	bl	_objc_release
Lloh653:
	adrp	x8, _gWin@PAGE
Lloh654:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh655:
	adrp	x8, _gRoot@PAGE
Lloh656:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB17_4
; %bb.1:
Lloh657:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh658:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh659:
	ldr	w8, [x8]
Lloh660:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh661:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh662:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB17_50
; %bb.2:
Lloh663:
	adrp	x0, l__unnamed_cfstring_.34@PAGE
Lloh664:
	add	x0, x0, l__unnamed_cfstring_.34@PAGEOFF
	bl	_esp_set_error
LBB17_3:
	mov	w21, #0                         ; =0x0
	b	LBB17_277
LBB17_4:
Lloh665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh666:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
LBB17_5:
Ltmp364:
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp365:
; %bb.6:
Lloh667:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh668:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
Ltmp376:
	str	x19, [sp, #56]                  ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
Ltmp377:
; %bb.7:
Lloh669:
	adrp	x25, l__unnamed_cfstring_.54@PAGE
Lloh670:
	add	x25, x25, l__unnamed_cfstring_.54@PAGEOFF
	cmp	x0, #0
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	csel	x20, x25, x8, eq
	mov	x0, x20
	bl	_objc_retain
Lloh671:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh672:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp378:
	mov	x0, x20
	mov	x1, x23
	mov	x2, x25
	bl	_objc_msgSend
Ltmp379:
; %bb.8:
	cbz	w0, LBB17_193
; %bb.9:
	adrp	x8, _gCanvasError@PAGE
	ldr	x0, [x8, _gCanvasError@PAGEOFF]
	str	xzr, [x8, _gCanvasError@PAGEOFF]
Ltmp380:
	bl	_objc_release
Ltmp381:
; %bb.10:
Lloh673:
	adrp	x8, _gCanvasReady@PAGE
	strb	wzr, [x8, _gCanvasReady@PAGEOFF]
Lloh674:
	adrp	x8, _gCanvasTitleSeen@PAGE
	strb	wzr, [x8, _gCanvasTitleSeen@PAGEOFF]
Lloh675:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
Ltmp382:
	bl	_objc_release
Ltmp383:
; %bb.11:
Lloh676:
	adrp	x8, _gJsFps@PAGE
	str	xzr, [x8, _gJsFps@PAGEOFF]
Lloh677:
	adrp	x8, _gJsDrawMs@PAGE
	str	xzr, [x8, _gJsDrawMs@PAGEOFF]
Lloh678:
	adrp	x8, _gJsN@PAGE
	str	wzr, [x8, _gJsN@PAGEOFF]
Lloh679:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh680:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh681:
	ldr	w8, [x8]
	cbz	w8, LBB17_99
; %bb.12:
Lloh682:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh683:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh684:
	ldr	w8, [x8]
	cbz	w8, LBB17_99
; %bb.13:
Ltmp384:
Lloh685:
	adrp	x0, l__unnamed_cfstring_.401@PAGE
Lloh686:
	add	x0, x0, l__unnamed_cfstring_.401@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp385:
; %bb.14:
Ltmp387:
	mov	x27, x0
Lloh687:
	adrp	x0, l__unnamed_cfstring_.404@PAGE
Lloh688:
	add	x0, x0, l__unnamed_cfstring_.404@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp388:
; %bb.15:
	cbz	x27, LBB17_17
; %bb.16:
	mov	x26, x0
	cbnz	x0, LBB17_22
LBB17_17:
Ltmp390:
Lloh689:
	adrp	x0, l_.str.406@PAGE
Lloh690:
	add	x0, x0, l_.str.406@PAGEOFF
	bl	_rl_cstr
Ltmp391:
; %bb.18:
Ltmp392:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh691:
	adrp	x0, l_.str.405@PAGE
Lloh692:
	add	x0, x0, l_.str.405@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp393:
; %bb.19:
Ltmp394:
	mov	x28, x0
Lloh693:
	adrp	x0, l__unnamed_cfstring_.401@PAGE
Lloh694:
	add	x0, x0, l__unnamed_cfstring_.401@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp395:
; %bb.20:
Ltmp396:
	mov	x27, x0
Lloh695:
	adrp	x0, l__unnamed_cfstring_.404@PAGE
Lloh696:
	add	x0, x0, l__unnamed_cfstring_.404@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp397:
; %bb.21:
	mov	x26, x0
Lloh697:
	adrp	x8, l_.str.410@PAGE
Lloh698:
	add	x8, x8, l_.str.410@PAGEOFF
Lloh699:
	adrp	x9, l_.str.411@PAGE
Lloh700:
	add	x9, x9, l_.str.411@PAGEOFF
	cmp	x27, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp398:
	stp	x10, x8, [sp, #8]
	str	x28, [sp]
Lloh701:
	adrp	x0, l__unnamed_cfstring_.409@PAGE
Lloh702:
	add	x0, x0, l__unnamed_cfstring_.409@PAGEOFF
	bl	_rl_log
Ltmp399:
LBB17_22:
	cbz	x27, LBB17_100
; %bb.23:
	cbz	x26, LBB17_100
; %bb.24:
Lloh703:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.416@PAGE
Lloh704:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.416@PAGEOFF]
Ltmp403:
	mov	x0, x26
	mov	x1, x28
	bl	_objc_msgSend
Ltmp404:
; %bb.25:
	mov	x19, x0
	bl	_objc_retain
Lloh705:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.418@PAGE
Lloh706:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.418@PAGEOFF]
Ltmp406:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp407:
; %bb.26:
	cbz	x0, LBB17_145
; %bb.27:
Ltmp409:
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	str	x19, [sp, #40]                  ; 8-byte Folded Spill
	mov	x0, x27
	mov	x1, x28
	bl	_objc_msgSend
Ltmp410:
; %bb.28:
	mov	x19, x0
	bl	_objc_retain
Lloh707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.423@PAGE
Lloh708:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.423@PAGEOFF]
	adrp	x26, _gBounds.0@PAGE
	ldr	d0, [x26, _gBounds.0@PAGEOFF]
	adrp	x27, _gBounds.1@PAGE
	ldr	d1, [x27, _gBounds.1@PAGEOFF]
Lloh709:
	adrp	x8, _gBounds.2@PAGE
Lloh710:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh711:
	adrp	x8, _gBounds.3@PAGE
Lloh712:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp412:
	str	x19, [sp, #64]                  ; 8-byte Folded Spill
	mov	x0, x19
	ldr	x2, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp413:
; %bb.29:
	mov	x28, x0
	cbz	x0, LBB17_147
; %bb.30:
Lloh713:
	adrp	x8, _gClearColor@PAGE
Lloh714:
	ldr	x8, [x8, _gClearColor@PAGEOFF]
	cbnz	x8, LBB17_33
; %bb.31:
Lloh715:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGE
Lloh716:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
Lloh717:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh718:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
Ltmp414:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp415:
; %bb.32:
	adrp	x9, _gClearColor@PAGE
	ldr	x8, [x9, _gClearColor@PAGEOFF]
	str	x0, [x9, _gClearColor@PAGEOFF]
Ltmp416:
	mov	x0, x8
	bl	_objc_release
Ltmp417:
LBB17_33:
	ldr	d0, [x26, _gBounds.0@PAGEOFF]
	ldr	d1, [x27, _gBounds.1@PAGEOFF]
Lloh719:
	adrp	x8, _gBounds.2@PAGE
Lloh720:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh721:
	adrp	x8, _gBounds.3@PAGE
Lloh722:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Lloh723:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh724:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
Ltmp418:
	mov	x0, x28
	bl	_objc_msgSend
Ltmp419:
; %bb.34:
Lloh725:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.362@PAGE
Lloh726:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.362@PAGEOFF]
Ltmp420:
	mov	x0, x28
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp421:
; %bb.35:
Lloh727:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh728:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Ltmp422:
	mov	x0, x28
	mov	x21, x1
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp423:
; %bb.36:
Lloh729:
	adrp	x8, _gClearColor@PAGE
Lloh730:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
Lloh731:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh732:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
Ltmp424:
	mov	x0, x28
	mov	x1, x26
	bl	_objc_msgSend
Ltmp425:
; %bb.37:
Lloh733:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh734:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
Ltmp426:
	mov	x0, x28
	mov	x19, x1
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp427:
; %bb.38:
Lloh735:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.430@PAGE
Lloh736:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.430@PAGEOFF]
Ltmp428:
	mov	x0, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp429:
; %bb.39:
	mov	x27, x0
	cbz	x0, LBB17_44
; %bb.40:
Lloh737:
	adrp	x8, _gClearColor@PAGE
Lloh738:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
Ltmp430:
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
Ltmp431:
; %bb.41:
Ltmp432:
	mov	x0, x27
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp433:
; %bb.42:
Lloh739:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh740:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
Ltmp434:
	mov	x0, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp435:
; %bb.43:
Ltmp436:
	mov	x0, x27
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp437:
LBB17_44:
Ltmp444:
	mov	x0, x27
	bl	_objc_release
Ltmp445:
LBB17_45:
Lloh741:
	adrp	x8, _gRoot@PAGE
Lloh742:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh743:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh744:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp446:
	mov	x2, x28
	bl	_objc_msgSend
Ltmp447:
; %bb.46:
	mov	x0, x28
	bl	_objc_retain
	adrp	x8, _gCanvasWebView@PAGE
	ldr	x0, [x8, _gCanvasWebView@PAGEOFF]
	str	x28, [x8, _gCanvasWebView@PAGEOFF]
Ltmp449:
	bl	_objc_release
Ltmp450:
; %bb.47:
Ltmp451:
	mov	x0, x28
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp452:
; %bb.48:
	mov	x27, x0
	cbz	x0, LBB17_148
; %bb.49:
Lloh745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.188@PAGE
Lloh746:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.188@PAGEOFF]
Ltmp453:
	mov	x0, x27
	bl	_objc_msgSend
Ltmp454:
	b	LBB17_149
LBB17_50:
Lloh747:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.368@PAGE
Lloh748:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.368@PAGEOFF]
Lloh749:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh750:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Ltmp215:
	str	x19, [sp, #56]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp216:
; %bb.51:
Ltmp217:
	mov	x20, x0
Lloh751:
	adrp	x0, l__unnamed_cfstring_.373@PAGE
Lloh752:
	add	x0, x0, l__unnamed_cfstring_.373@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp218:
; %bb.52:
Ltmp219:
	mov	x0, x20
	bl	_objc_opt_respondsToSelector
Ltmp220:
; %bb.53:
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.308@PAGE
	str	x20, [sp, #40]                  ; 8-byte Folded Spill
	tbz	w0, #0, LBB17_76
; %bb.54:
Ltmp222:
Lloh753:
	adrp	x0, l__unnamed_cfstring_.373@PAGE
Lloh754:
	add	x0, x0, l__unnamed_cfstring_.373@PAGEOFF
	bl	_NSSelectorFromString
Ltmp223:
; %bb.55:
	mov	x2, x0
Lloh755:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.375@PAGE
Lloh756:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.375@PAGEOFF]
Ltmp224:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp225:
; %bb.56:
	mov	x23, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	ldr	x25, [x21, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp227:
Lloh757:
	adrp	x0, l__unnamed_nsarray_.384@PAGE
Lloh758:
	add	x0, x0, l__unnamed_nsarray_.384@PAGEOFF
	add	x2, sp, #144
	sub	x3, x29, #240
	mov	x1, x25
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp228:
; %bb.57:
	mov	x26, x0
	cbz	x0, LBB17_74
; %bb.58:
	ldr	x8, [sp, #160]
	ldr	x19, [x8]
Lloh759:
	adrp	x27, l__unnamed_nsarray_.384@PAGE
Lloh760:
	add	x27, x27, l__unnamed_nsarray_.384@PAGEOFF
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.385@PAGE
LBB17_59:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB17_60 Depth 2
	mov	x28, #0                         ; =0x0
LBB17_60:                               ;   Parent Loop BB17_59 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB17_62
; %bb.61:                               ;   in Loop: Header=BB17_60 Depth=2
Ltmp230:
	mov	x0, x27
	bl	_objc_enumerationMutation
Ltmp231:
LBB17_62:                               ;   in Loop: Header=BB17_60 Depth=2
	ldr	x8, [sp, #152]
	add	x8, x8, x28, lsl #3
	ldr	x0, [x8]
Ltmp233:
	bl	_NSSelectorFromString
Ltmp234:
; %bb.63:                               ;   in Loop: Header=BB17_60 Depth=2
	cbz	x23, LBB17_71
; %bb.64:                               ;   in Loop: Header=BB17_60 Depth=2
Ltmp235:
	mov	x20, x0
	mov	x0, x23
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp236:
; %bb.65:                               ;   in Loop: Header=BB17_60 Depth=2
	tbz	w0, #0, LBB17_71
; %bb.66:                               ;   in Loop: Header=BB17_60 Depth=2
Ltmp238:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp239:
; %bb.67:                               ;   in Loop: Header=BB17_60 Depth=2
	mov	x20, x0
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.385@PAGEOFF]
Ltmp240:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp241:
; %bb.68:                               ;   in Loop: Header=BB17_60 Depth=2
Ltmp242:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp243:
; %bb.69:                               ;   in Loop: Header=BB17_60 Depth=2
	tbnz	w0, #0, LBB17_102
; %bb.70:                               ;   in Loop: Header=BB17_60 Depth=2
Ltmp245:
	mov	x0, x20
	bl	_objc_release
Ltmp246:
LBB17_71:                               ;   in Loop: Header=BB17_60 Depth=2
	add	x28, x28, #1
	cmp	x26, x28
	b.ne	LBB17_60
; %bb.72:                               ;   in Loop: Header=BB17_59 Depth=1
Ltmp247:
	add	x2, sp, #144
	sub	x3, x29, #240
	mov	x0, x27
	mov	x1, x25
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp248:
; %bb.73:                               ;   in Loop: Header=BB17_59 Depth=1
	mov	x26, x0
	cbnz	x0, LBB17_59
LBB17_74:
Ltmp250:
	mov	x0, x23
	bl	_objc_release
Ltmp251:
; %bb.75:
	ldr	x20, [sp, #40]                  ; 8-byte Folded Reload
LBB17_76:
Ltmp252:
Lloh761:
	adrp	x0, l__unnamed_cfstring_.388@PAGE
Lloh762:
	add	x0, x0, l__unnamed_cfstring_.388@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp253:
; %bb.77:
	mov	x24, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Lloh763:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.390@PAGE
Lloh764:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.390@PAGEOFF]
Ltmp255:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp256:
; %bb.78:
	mov	x23, x0
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp257:
	add	x2, sp, #80
	add	x3, sp, #208
	str	x1, [sp, #64]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp258:
; %bb.79:
	mov	x26, x0
	cbz	x0, LBB17_101
; %bb.80:
	str	xzr, [sp, #72]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #96]
	ldr	x19, [x8]
	mov	x20, #-1                        ; =0xffffffffffffffff
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.385@PAGE
LBB17_81:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB17_82 Depth 2
	mov	x25, #0                         ; =0x0
Lloh765:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.392@PAGE
Lloh766:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.392@PAGEOFF]
LBB17_82:                               ;   Parent Loop BB17_81 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB17_84
; %bb.83:                               ;   in Loop: Header=BB17_82 Depth=2
Ltmp260:
	mov	x0, x23
	bl	_objc_enumerationMutation
Ltmp261:
LBB17_84:                               ;   in Loop: Header=BB17_82 Depth=2
	ldr	x8, [sp, #88]
	add	x8, x8, x25, lsl #3
	ldr	x28, [x8]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.385@PAGEOFF]
Ltmp262:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp263:
; %bb.85:                               ;   in Loop: Header=BB17_82 Depth=2
Ltmp264:
	mov	x0, x28
	bl	_objc_opt_isKindOfClass
Ltmp265:
; %bb.86:                               ;   in Loop: Header=BB17_82 Depth=2
	tbz	w0, #0, LBB17_95
; %bb.87:                               ;   in Loop: Header=BB17_82 Depth=2
	cbz	x24, LBB17_90
; %bb.88:                               ;   in Loop: Header=BB17_82 Depth=2
Ltmp267:
	mov	x0, x28
	mov	x1, x24
	bl	_objc_opt_isKindOfClass
Ltmp268:
; %bb.89:                               ;   in Loop: Header=BB17_82 Depth=2
	mov	x21, x0
	b	LBB17_91
LBB17_90:                               ;   in Loop: Header=BB17_82 Depth=2
	mov	w21, #0                         ; =0x0
LBB17_91:                               ;   in Loop: Header=BB17_82 Depth=2
Ltmp269:
	mov	x0, x28
	mov	x1, x27
	bl	_objc_msgSend
Ltmp270:
; %bb.92:                               ;   in Loop: Header=BB17_82 Depth=2
	tst	w21, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x21, x8, eq
	cmp	x21, x20
	b.le	LBB17_95
; %bb.93:                               ;   in Loop: Header=BB17_82 Depth=2
	mov	x0, x28
	bl	_objc_retain
Ltmp272:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp273:
; %bb.94:                               ;   in Loop: Header=BB17_82 Depth=2
	str	x28, [sp, #72]                  ; 8-byte Folded Spill
	mov	x20, x21
LBB17_95:                               ;   in Loop: Header=BB17_82 Depth=2
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	LBB17_82
; %bb.96:                               ;   in Loop: Header=BB17_81 Depth=1
Ltmp274:
	add	x2, sp, #80
	add	x3, sp, #208
	mov	x0, x23
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp275:
; %bb.97:                               ;   in Loop: Header=BB17_81 Depth=1
	mov	x26, x0
	cbnz	x0, LBB17_81
; %bb.98:
	ldr	x20, [sp, #72]                  ; 8-byte Folded Reload
	b	LBB17_102
LBB17_99:
	adrp	x9, _gCanvasError@PAGE
	ldr	x0, [x9, _gCanvasError@PAGEOFF]
Lloh767:
	adrp	x8, l__unnamed_cfstring_.398@PAGE
Lloh768:
	add	x8, x8, l__unnamed_cfstring_.398@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
Ltmp491:
	bl	_objc_release
Ltmp492:
	b	LBB17_187
LBB17_100:
	adrp	x9, _gCanvasError@PAGE
	ldr	x0, [x9, _gCanvasError@PAGEOFF]
Lloh769:
	adrp	x8, l__unnamed_cfstring_.414@PAGE
Lloh770:
	add	x8, x8, l__unnamed_cfstring_.414@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
Ltmp401:
	bl	_objc_release
Ltmp402:
	b	LBB17_187
LBB17_101:
	mov	x20, #0                         ; =0x0
LBB17_102:
Ltmp282:
	mov	x0, x23
	bl	_objc_release
Ltmp283:
; %bb.103:
Ltmp284:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp285:
; %bb.104:
	cbz	x20, LBB17_108
; %bb.105:
Lloh771:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.333@PAGE
Lloh772:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.333@PAGEOFF]
Ltmp286:
	bl	_objc_alloc
Ltmp287:
; %bb.106:
Lloh773:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.335@PAGE
Lloh774:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.335@PAGEOFF]
Ltmp288:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp289:
; %bb.107:
	mov	x23, x0
	cbnz	x0, LBB17_114
LBB17_108:
Lloh775:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.333@PAGE
Lloh776:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.333@PAGEOFF]
Ltmp290:
	bl	_objc_alloc
Ltmp291:
; %bb.109:
	mov	x22, x0
Lloh777:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.336@PAGE
Lloh778:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.336@PAGEOFF]
Lloh779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.338@PAGE
Lloh780:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.338@PAGEOFF]
Ltmp292:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp293:
; %bb.110:
	mov	x24, x0
Lloh781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh782:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
Ltmp294:
	bl	_objc_msgSend
Ltmp295:
; %bb.111:
Lloh783:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh784:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
Ltmp296:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp297:
; %bb.112:
Ltmp298:
	mov	x23, x0
	mov	x0, x24
	bl	_objc_release
Ltmp299:
; %bb.113:
	cbz	x23, LBB17_142
LBB17_114:
	adrp	x19, _gClearColor@PAGE
	ldr	x2, [x19, _gClearColor@PAGEOFF]
	cbnz	x2, LBB17_118
; %bb.115:
Lloh785:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGE
Lloh786:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
Lloh787:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh788:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
Ltmp300:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp301:
; %bb.116:
	ldr	x8, [x19, _gClearColor@PAGEOFF]
	str	x0, [x19, _gClearColor@PAGEOFF]
Ltmp302:
	mov	x0, x8
	bl	_objc_release
Ltmp303:
; %bb.117:
	ldr	x2, [x19, _gClearColor@PAGEOFF]
LBB17_118:
Lloh789:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh790:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
Ltmp304:
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
Ltmp305:
; %bb.119:
Lloh791:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh792:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Ltmp306:
	mov	x0, x23
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp307:
; %bb.120:
Lloh793:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh794:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh795:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh796:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.354@PAGE
Lloh797:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.354@PAGEOFF]
Ltmp308:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp309:
; %bb.121:
Lloh798:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh799:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
Ltmp310:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp311:
; %bb.122:
Lloh800:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh801:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Ltmp312:
	mov	x0, x23
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp313:
; %bb.123:
Lloh802:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.357@PAGE
Lloh803:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.357@PAGEOFF]
Ltmp314:
	bl	_objc_alloc
Ltmp315:
; %bb.124:
	mov	x25, x0
Lloh804:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh805:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
Ltmp316:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp317:
; %bb.125:
Lloh806:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh807:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
Ltmp318:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp319:
; %bb.126:
	mov	x25, x0
	cbz	x0, LBB17_139
; %bb.127:
	ldr	x2, [x19, _gClearColor@PAGEOFF]
Ltmp320:
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
Ltmp321:
; %bb.128:
Ltmp322:
	mov	x0, x25
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp323:
; %bb.129:
Ltmp324:
	mov	x0, x25
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp325:
; %bb.130:
Lloh808:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.362@PAGE
Lloh809:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.362@PAGEOFF]
Ltmp326:
	mov	x0, x25
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp327:
; %bb.131:
Lloh810:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh811:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp328:
	mov	x0, x23
	mov	x2, x25
	bl	_objc_msgSend
Ltmp329:
; %bb.132:
	mov	x0, x23
	bl	_objc_retain
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	x23, [x8, _gWin@PAGEOFF]
Ltmp330:
	bl	_objc_release
Ltmp331:
; %bb.133:
	mov	x0, x25
	bl	_objc_retain
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	x25, [x8, _gRoot@PAGEOFF]
Ltmp332:
	bl	_objc_release
Ltmp333:
; %bb.134:
Ltmp334:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp335:
; %bb.135:
Lloh812:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh813:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh814:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh815:
	adrp	x8, _gBounds.3@PAGE
	str	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp337:
	mov	x0, x25
	bl	_objc_release
Ltmp338:
; %bb.136:
Ltmp339:
	mov	x0, x23
	bl	_objc_release
Ltmp340:
; %bb.137:
Ltmp341:
	mov	x0, x20
	bl	_objc_release
Ltmp342:
; %bb.138:
Lloh816:
	adrp	x8, _gWin@PAGE
Lloh817:
	ldr	x0, [x8, _gWin@PAGEOFF]
	ldr	x19, [sp, #56]                  ; 8-byte Folded Reload
	b	LBB17_5
LBB17_139:
Ltmp343:
Lloh818:
	adrp	x0, l__unnamed_cfstring_.360@PAGE
Lloh819:
	add	x0, x0, l__unnamed_cfstring_.360@PAGEOFF
	bl	_esp_set_error
Ltmp344:
; %bb.140:
Ltmp346:
	mov	x0, x23
	bl	_objc_release
Ltmp347:
; %bb.141:
Ltmp348:
	mov	x0, x20
	bl	_objc_release
Ltmp349:
	b	LBB17_144
LBB17_142:
Ltmp350:
Lloh820:
	adrp	x0, l__unnamed_cfstring_.345@PAGE
Lloh821:
	add	x0, x0, l__unnamed_cfstring_.345@PAGEOFF
	bl	_esp_set_error
Ltmp351:
; %bb.143:
Ltmp362:
	mov	x0, x20
	bl	_objc_release
Ltmp363:
LBB17_144:
	mov	w21, #0                         ; =0x0
	b	LBB17_276
LBB17_145:
	adrp	x9, _gCanvasError@PAGE
	ldr	x0, [x9, _gCanvasError@PAGEOFF]
Lloh822:
	adrp	x8, l__unnamed_cfstring_.421@PAGE
Lloh823:
	add	x8, x8, l__unnamed_cfstring_.421@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
Ltmp487:
	bl	_objc_release
Ltmp488:
; %bb.146:
Ltmp489:
	mov	x0, x19
	bl	_objc_release
Ltmp490:
	b	LBB17_187
LBB17_147:
	adrp	x9, _gCanvasError@PAGE
	ldr	x27, [x9, _gCanvasError@PAGEOFF]
Lloh824:
	adrp	x8, l__unnamed_cfstring_.426@PAGE
Lloh825:
	add	x8, x8, l__unnamed_cfstring_.426@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
	b	LBB17_154
LBB17_148:
	mov	x0, #0                          ; =0x0
LBB17_149:
	adrp	x26, _gCanvasWebViewRemote@PAGE
	str	x0, [x26, _gCanvasWebViewRemote@PAGEOFF]
	adrp	x19, _gCanvasHTML@PAGE
	ldr	x0, [x19, _gCanvasHTML@PAGEOFF]
Lloh826:
	adrp	x8, l__unnamed_cfstring_.446@PAGE
Lloh827:
	add	x8, x8, l__unnamed_cfstring_.446@PAGEOFF
	str	x8, [x19, _gCanvasHTML@PAGEOFF]
Ltmp455:
	bl	_objc_release
Ltmp456:
; %bb.150:
Ltmp457:
	bl	_CACurrentMediaTime
Ltmp458:
; %bb.151:
Lloh828:
	adrp	x8, _gCanvasStartTime@PAGE
	str	d0, [x8, _gCanvasStartTime@PAGEOFF]
Lloh829:
	adrp	x8, _gLastTitlePoll@PAGE
	str	xzr, [x8, _gLastTitlePoll@PAGEOFF]
	ldr	x2, [x19, _gCanvasHTML@PAGEOFF]
Lloh830:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.437@PAGE
Lloh831:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.437@PAGEOFF]
Ltmp459:
	mov	x0, x28
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp460:
; %bb.152:
	ldr	x26, [x26, _gCanvasWebViewRemote@PAGEOFF]
Lloh832:
	adrp	x8, _gBounds.2@PAGE
Lloh833:
	ldr	d8, [x8, _gBounds.2@PAGEOFF]
Lloh834:
	adrp	x8, _gBounds.3@PAGE
Lloh835:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x19, _gCanvasHTML@PAGEOFF]
Ltmp461:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp462:
; %bb.153:
Ltmp463:
	str	x0, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x26, [sp]
Lloh836:
	adrp	x0, l__unnamed_cfstring_.440@PAGE
Lloh837:
	add	x0, x0, l__unnamed_cfstring_.440@PAGEOFF
	bl	_rl_log
Ltmp464:
LBB17_154:
	cmp	x28, #0
	cset	w19, eq
Ltmp475:
	mov	x0, x27
	bl	_objc_release
Ltmp476:
; %bb.155:
Ltmp477:
	mov	x0, x28
	bl	_objc_release
Ltmp478:
; %bb.156:
Ltmp479:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp480:
; %bb.157:
Ltmp481:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp482:
; %bb.158:
Ltmp483:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp484:
; %bb.159:
	tbnz	w19, #0, LBB17_187
; %bb.160:
	adrp	x8, _gMode@PAGE
	ldr	x0, [x8, _gMode@PAGEOFF]
	str	x25, [x8, _gMode@PAGEOFF]
Ltmp485:
	bl	_objc_release
Ltmp486:
	b	LBB17_274
LBB17_161:
Ltmp411:
	b	LBB17_180
LBB17_162:
Ltmp408:
	b	LBB17_180
LBB17_163:
Ltmp405:
	b	LBB17_180
LBB17_164:
Ltmp438:
	mov	x27, x1
	mov	x26, x0
	cmp	w27, #1
	b.ne	LBB17_181
; %bb.165:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x26, x0
	bl	_objc_retain
Ltmp439:
	str	x26, [sp]
Lloh838:
	adrp	x0, l__unnamed_cfstring_.435@PAGE
Lloh839:
	add	x0, x0, l__unnamed_cfstring_.435@PAGEOFF
	bl	_rl_log
Ltmp440:
; %bb.166:
Ltmp442:
	mov	x0, x26
	bl	_objc_release
Ltmp443:
; %bb.167:
	bl	_objc_end_catch
	b	LBB17_45
LBB17_168:
Ltmp441:
	mov	x27, x1
	mov	x26, x0
	bl	_objc_end_catch
	b	LBB17_181
LBB17_169:
Ltmp336:
	b	LBB17_293
LBB17_170:
Ltmp229:
	b	LBB17_315
LBB17_171:
Ltmp389:
	b	LBB17_180
LBB17_172:
Ltmp386:
	b	LBB17_180
LBB17_173:
Ltmp465:
	b	LBB17_180
LBB17_174:
Ltmp254:
	b	LBB17_315
LBB17_175:
Ltmp249:
	b	LBB17_315
LBB17_176:
Ltmp448:
	b	LBB17_180
LBB17_177:
Ltmp226:
	b	LBB17_315
LBB17_178:
Ltmp259:
	b	LBB17_315
LBB17_179:
Ltmp400:
LBB17_180:
	mov	x27, x1
	mov	x26, x0
LBB17_181:
	cmp	w27, #1
	b.ne	LBB17_329
; %bb.182:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x25, x0
	bl	_objc_retain
Lloh840:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh841:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh842:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh843:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp466:
	str	x25, [sp]
Lloh844:
	adrp	x2, l__unnamed_cfstring_.443@PAGE
Lloh845:
	add	x2, x2, l__unnamed_cfstring_.443@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp467:
; %bb.183:
	adrp	x9, _gCanvasError@PAGE
	ldr	x8, [x9, _gCanvasError@PAGEOFF]
	str	x0, [x9, _gCanvasError@PAGEOFF]
Ltmp469:
	mov	x0, x8
	bl	_objc_release
Ltmp470:
; %bb.184:
	adrp	x8, _gCanvasWebView@PAGE
	ldr	x0, [x8, _gCanvasWebView@PAGEOFF]
	str	xzr, [x8, _gCanvasWebView@PAGEOFF]
Ltmp471:
	bl	_objc_release
Ltmp472:
; %bb.185:
	adrp	x8, _gCanvasWebViewRemote@PAGE
	str	xzr, [x8, _gCanvasWebViewRemote@PAGEOFF]
Ltmp473:
	mov	x0, x25
	bl	_objc_release
Ltmp474:
; %bb.186:
	bl	_objc_end_catch
LBB17_187:
Lloh846:
	adrp	x8, _gCanvasError@PAGE
Lloh847:
	ldr	x0, [x8, _gCanvasError@PAGEOFF]
Ltmp493:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp494:
; %bb.188:
Lloh848:
	adrp	x8, _gCanvasError@PAGE
Lloh849:
	ldr	x8, [x8, _gCanvasError@PAGEOFF]
Lloh850:
	adrp	x9, l__unnamed_cfstring_.323@PAGE
Lloh851:
	add	x9, x9, l__unnamed_cfstring_.323@PAGEOFF
	cmp	x0, #0
	csel	x24, x9, x8, eq
	mov	x0, x24
	bl	_objc_retain
Ltmp495:
	str	x24, [sp]
Lloh852:
	adrp	x0, l__unnamed_cfstring_.326@PAGE
Lloh853:
	add	x0, x0, l__unnamed_cfstring_.326@PAGEOFF
	bl	_rl_log
Ltmp496:
; %bb.189:
	mov	x0, x24
	bl	_objc_retain
	adrp	x8, _gFallbackNote@PAGE
	ldr	x0, [x8, _gFallbackNote@PAGEOFF]
	str	x24, [x8, _gFallbackNote@PAGEOFF]
Ltmp497:
	bl	_objc_release
Ltmp498:
; %bb.190:
	mov	w8, #1                          ; =0x1
	ldr	x9, [sp, #48]                   ; 8-byte Folded Reload
	strb	w8, [x9]
Ltmp499:
	mov	x0, x20
	bl	_objc_release
Ltmp500:
; %bb.191:
Ltmp501:
	mov	x0, x24
	bl	_objc_release
Ltmp502:
; %bb.192:
Lloh854:
	adrp	x20, l__unnamed_cfstring_.59@PAGE
Lloh855:
	add	x20, x20, l__unnamed_cfstring_.59@PAGEOFF
LBB17_193:
Ltmp503:
Lloh856:
	adrp	x21, l__unnamed_cfstring_.62@PAGE
Lloh857:
	add	x21, x21, l__unnamed_cfstring_.62@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
Ltmp504:
; %bb.194:
	cbz	w0, LBB17_211
; %bb.195:
	adrp	x19, _gImageColorSpace@PAGE
	ldr	x8, [x19, _gImageColorSpace@PAGEOFF]
	cbnz	x8, LBB17_198
; %bb.196:
Ltmp616:
	bl	_CGColorSpaceCreateDeviceRGB
Ltmp617:
; %bb.197:
	str	x0, [x19, _gImageColorSpace@PAGEOFF]
LBB17_198:
Lloh858:
	adrp	x8, _gImageScale@PAGE
	mov	x9, #4607182418800017408        ; =0x3ff0000000000000
	str	x9, [x8, _gImageScale@PAGEOFF]
Lloh859:
	adrp	x8, _gImageTooBigWarned@PAGE
	strb	wzr, [x8, _gImageTooBigWarned@PAGEOFF]
Lloh860:
	adrp	x8, _gLastPNGBytes@PAGE
	str	xzr, [x8, _gLastPNGBytes@PAGEOFF]
Lloh861:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.447@PAGE
Lloh862:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.447@PAGEOFF]
Lloh863:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh864:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp618:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp619:
; %bb.199:
	adrp	x19, _gImageLayer@PAGE
	ldr	x8, [x19, _gImageLayer@PAGEOFF]
	str	x0, [x19, _gImageLayer@PAGEOFF]
Ltmp620:
	mov	x0, x8
	bl	_objc_release
Ltmp621:
; %bb.200:
Lloh865:
	adrp	x8, _gBounds.0@PAGE
Lloh866:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh867:
	adrp	x8, _gBounds.1@PAGE
Lloh868:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
Lloh869:
	adrp	x8, _gBounds.2@PAGE
Lloh870:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh871:
	adrp	x8, _gBounds.3@PAGE
Lloh872:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh873:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh874:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
Ltmp622:
	bl	_objc_msgSend
Ltmp623:
; %bb.201:
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh875:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh876:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Ltmp624:
Lloh877:
	adrp	x2, l__unnamed_cfstring_.452@PAGE
Lloh878:
	add	x2, x2, l__unnamed_cfstring_.452@PAGEOFF
	bl	_objc_msgSend
Ltmp625:
; %bb.202:
Lloh879:
	adrp	x8, _gClearColor@PAGE
Lloh880:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Lloh881:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
Lloh882:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
Ltmp626:
	bl	_objc_msgSend
Ltmp627:
; %bb.203:
	mov	x2, x0
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh883:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh884:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
Ltmp628:
	bl	_objc_msgSend
Ltmp629:
; %bb.204:
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Ltmp630:
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp631:
; %bb.205:
Lloh885:
	adrp	x8, _gRoot@PAGE
Lloh886:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp632:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp633:
; %bb.206:
	mov	x22, x0
	ldr	x2, [x19, _gImageLayer@PAGEOFF]
Lloh887:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.458@PAGE
Lloh888:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.458@PAGEOFF]
Ltmp634:
	bl	_objc_msgSend
Ltmp635:
; %bb.207:
Ltmp636:
	mov	x0, x22
	bl	_objc_release
Ltmp637:
; %bb.208:
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Ltmp638:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp639:
; %bb.209:
	mov	x22, x0
	cbz	x0, LBB17_271
; %bb.210:
Lloh889:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.188@PAGE
Lloh890:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.188@PAGEOFF]
Ltmp640:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp641:
	b	LBB17_272
LBB17_211:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGEOFF]
Lloh891:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh892:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp505:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp506:
; %bb.212:
	adrp	x9, _gLayerBoxes@PAGE
	ldr	x8, [x9, _gLayerBoxes@PAGEOFF]
	str	x0, [x9, _gLayerBoxes@PAGEOFF]
Ltmp507:
	mov	x0, x8
	bl	_objc_release
Ltmp508:
; %bb.213:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGEOFF]
Ltmp509:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp510:
; %bb.214:
	adrp	x9, _gLayerSnaps@PAGE
	ldr	x8, [x9, _gLayerSnaps@PAGEOFF]
	str	x0, [x9, _gLayerSnaps@PAGEOFF]
Ltmp511:
	mov	x0, x8
	bl	_objc_release
Ltmp512:
; %bb.215:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGEOFF]
Ltmp513:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp514:
; %bb.216:
	adrp	x9, _gLayerNames@PAGE
	ldr	x8, [x9, _gLayerNames@PAGEOFF]
	str	x0, [x9, _gLayerNames@PAGEOFF]
Ltmp515:
	mov	x0, x8
	bl	_objc_release
Ltmp516:
; %bb.217:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGEOFF]
Ltmp517:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp518:
; %bb.218:
	adrp	x9, _gLayerHpBgs@PAGE
	ldr	x8, [x9, _gLayerHpBgs@PAGEOFF]
	str	x0, [x9, _gLayerHpBgs@PAGEOFF]
Ltmp519:
	mov	x0, x8
	bl	_objc_release
Ltmp520:
; %bb.219:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGEOFF]
Ltmp521:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp522:
; %bb.220:
	adrp	x9, _gLayerHpFills@PAGE
	ldr	x8, [x9, _gLayerHpFills@PAGEOFF]
	str	x0, [x9, _gLayerHpFills@PAGEOFF]
Ltmp523:
	mov	x0, x8
	bl	_objc_release
Ltmp524:
; %bb.221:
	adrp	x23, _gClearColor@PAGE
	ldr	x8, [x23, _gClearColor@PAGEOFF]
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGE
	cbnz	x8, LBB17_224
; %bb.222:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
Lloh893:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.348@PAGE
Lloh894:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.348@PAGEOFF]
Ltmp525:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp526:
; %bb.223:
	ldr	x8, [x23, _gClearColor@PAGEOFF]
	str	x0, [x23, _gClearColor@PAGEOFF]
Ltmp527:
	mov	x0, x8
	bl	_objc_release
Ltmp528:
LBB17_224:
	adrp	x27, _gPaletteColors@PAGE
	ldr	x8, [x27, _gPaletteColors@PAGEOFF]
	cbnz	x8, LBB17_234
; %bb.225:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGEOFF]
Ltmp529:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp530:
; %bb.226:
	mov	x21, x0
Lloh895:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh896:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Lloh897:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh898:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Lloh899:
	adrp	x19, _kEspPalette@PAGE+16
Lloh900:
	add	x19, x19, _kEspPalette@PAGEOFF+16
	mov	w28, #6                         ; =0x6
LBB17_227:                              ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
	ldp	d0, d1, [x19, #-16]
	ldr	d2, [x19], #24
Ltmp531:
	fmov	d3, #1.00000000
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp532:
; %bb.228:                              ;   in Loop: Header=BB17_227 Depth=1
Ltmp533:
	mov	x25, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp534:
; %bb.229:                              ;   in Loop: Header=BB17_227 Depth=1
Ltmp536:
	mov	x0, x25
	bl	_objc_release
Ltmp537:
; %bb.230:                              ;   in Loop: Header=BB17_227 Depth=1
	subs	x28, x28, #1
	b.ne	LBB17_227
; %bb.231:
Lloh901:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.301@PAGE
Lloh902:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.301@PAGEOFF]
Ltmp538:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp539:
; %bb.232:
	ldr	x8, [x27, _gPaletteColors@PAGEOFF]
	str	x0, [x27, _gPaletteColors@PAGEOFF]
Ltmp540:
	mov	x0, x8
	bl	_objc_release
Ltmp541:
; %bb.233:
Ltmp542:
	mov	x0, x21
	bl	_objc_release
Ltmp543:
LBB17_234:
	adrp	x19, _gSnapColor@PAGE
	ldr	x8, [x19, _gSnapColor@PAGEOFF]
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.467@PAGE
	cbnz	x8, LBB17_237
; %bb.235:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp544:
Lloh903:
	adrp	x8, lCPI17_0@PAGE
Lloh904:
	ldr	d1, [x8, lCPI17_0@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp545:
; %bb.236:
	ldr	x8, [x19, _gSnapColor@PAGEOFF]
	str	x0, [x19, _gSnapColor@PAGEOFF]
Ltmp546:
	mov	x0, x8
	bl	_objc_release
Ltmp547:
LBB17_237:
	adrp	x19, _gHpBgColor@PAGE
	ldr	x8, [x19, _gHpBgColor@PAGEOFF]
	cbnz	x8, LBB17_240
; %bb.238:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp548:
Lloh905:
	adrp	x8, lCPI17_1@PAGE
Lloh906:
	ldr	d1, [x8, lCPI17_1@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp549:
; %bb.239:
	ldr	x8, [x19, _gHpBgColor@PAGEOFF]
	str	x0, [x19, _gHpBgColor@PAGEOFF]
Ltmp550:
	mov	x0, x8
	bl	_objc_release
Ltmp551:
LBB17_240:
	adrp	x19, _gHpGoodColor@PAGE
	ldr	x8, [x19, _gHpGoodColor@PAGEOFF]
	adrp	x24, lCPI17_4@PAGE
	cbnz	x8, LBB17_243
; %bb.241:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
Lloh907:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh908:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp552:
Lloh909:
	adrp	x8, lCPI17_2@PAGE
Lloh910:
	ldr	d0, [x8, lCPI17_2@PAGEOFF]
Lloh911:
	adrp	x8, lCPI17_3@PAGE
Lloh912:
	ldr	d1, [x8, lCPI17_3@PAGEOFF]
	ldr	d2, [x24, lCPI17_4@PAGEOFF]
	fmov	d3, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp553:
; %bb.242:
	ldr	x8, [x19, _gHpGoodColor@PAGEOFF]
	str	x0, [x19, _gHpGoodColor@PAGEOFF]
Ltmp554:
	mov	x0, x8
	bl	_objc_release
Ltmp555:
LBB17_243:
	adrp	x19, _gHpMidColor@PAGE
	ldr	x8, [x19, _gHpMidColor@PAGEOFF]
	cbnz	x8, LBB17_246
; %bb.244:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
Lloh913:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh914:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp556:
Lloh915:
	adrp	x8, lCPI17_5@PAGE
Lloh916:
	ldr	d1, [x8, lCPI17_5@PAGEOFF]
Lloh917:
	adrp	x8, lCPI17_6@PAGE
Lloh918:
	ldr	d2, [x8, lCPI17_6@PAGEOFF]
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp557:
; %bb.245:
	ldr	x8, [x19, _gHpMidColor@PAGEOFF]
	str	x0, [x19, _gHpMidColor@PAGEOFF]
Ltmp558:
	mov	x0, x8
	bl	_objc_release
Ltmp559:
LBB17_246:
	adrp	x19, _gHpBadColor@PAGE
	ldr	x8, [x19, _gHpBadColor@PAGEOFF]
	cbnz	x8, LBB17_249
; %bb.247:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
Lloh919:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh920:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp560:
Lloh921:
	adrp	x8, lCPI17_7@PAGE
Lloh922:
	ldr	d1, [x8, lCPI17_7@PAGEOFF]
Lloh923:
	adrp	x8, lCPI17_8@PAGE
Lloh924:
	ldr	d2, [x8, lCPI17_8@PAGEOFF]
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp561:
; %bb.248:
	ldr	x8, [x19, _gHpBadColor@PAGEOFF]
	str	x0, [x19, _gHpBadColor@PAGEOFF]
Ltmp562:
	mov	x0, x8
	bl	_objc_release
Ltmp563:
LBB17_249:
	adrp	x19, _gTextColor@PAGE
	ldr	x8, [x19, _gTextColor@PAGEOFF]
	cbnz	x8, LBB17_252
; %bb.250:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
Lloh925:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh926:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
Ltmp564:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp565:
; %bb.251:
	ldr	x8, [x19, _gTextColor@PAGEOFF]
	str	x0, [x19, _gTextColor@PAGEOFF]
Ltmp566:
	mov	x0, x8
	bl	_objc_release
Ltmp567:
LBB17_252:
Lloh927:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGE
Lloh928:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGEOFF]
Ltmp568:
	bl	_objc_alloc
Ltmp569:
; %bb.253:
Lloh929:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh930:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
Ltmp570:
	mov	x8, #4634204016564240384        ; =0x4050000000000000
	fmov	d1, x8
Lloh931:
	adrp	x8, lCPI17_9@PAGE
Lloh932:
	ldr	d2, [x8, lCPI17_9@PAGEOFF]
	fmov	d0, #8.00000000
	fmov	d3, #18.00000000
	bl	_objc_msgSend
Ltmp571:
; %bb.254:
	adrp	x25, _gLayerStatsLabel@PAGE
	ldr	x8, [x25, _gLayerStatsLabel@PAGEOFF]
	str	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Ltmp572:
	mov	x0, x8
	bl	_objc_release
Ltmp573:
; %bb.255:
Lloh933:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.471@PAGE
Lloh934:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.471@PAGEOFF]
Lloh935:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.473@PAGE
Lloh936:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.473@PAGEOFF]
Ltmp574:
	fmov	d0, #11.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp575:
; %bb.256:
	mov	x21, x0
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh937:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh938:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Ltmp576:
	mov	x2, x21
	bl	_objc_msgSend
Ltmp577:
; %bb.257:
Ltmp578:
	mov	x0, x21
	bl	_objc_release
Ltmp579:
; %bb.258:
	ldr	x2, [x19, _gTextColor@PAGEOFF]
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh939:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh940:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
Ltmp580:
	bl	_objc_msgSend
Ltmp581:
; %bb.259:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.346@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp582:
	ldr	d1, [x24, lCPI17_4@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp583:
; %bb.260:
	mov	x21, x0
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh941:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh942:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
Ltmp584:
	mov	x2, x21
	bl	_objc_msgSend
Ltmp585:
; %bb.261:
Ltmp586:
	mov	x0, x21
	bl	_objc_release
Ltmp587:
; %bb.262:
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh943:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh944:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Ltmp588:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp589:
; %bb.263:
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh945:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh946:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
Ltmp590:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp591:
; %bb.264:
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh947:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh948:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
Ltmp592:
	mov	w19, #1                         ; =0x1
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp593:
; %bb.265:
	adrp	x8, _gShowStats@PAGE
	ldrb	w8, [x8, _gShowStats@PAGEOFF]
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Ltmp594:
	bic	w2, w19, w8
	mov	x1, x22
	bl	_objc_msgSend
Ltmp595:
; %bb.266:
Lloh949:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh950:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh951:
	adrp	x8, _gEntities@PAGE
Lloh952:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh953:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Lloh954:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Ltmp596:
	str	x8, [sp]
Lloh955:
	adrp	x2, l__unnamed_cfstring_.482@PAGE
Lloh956:
	add	x2, x2, l__unnamed_cfstring_.482@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp597:
; %bb.267:
	mov	x21, x0
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh957:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.484@PAGE
Lloh958:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.484@PAGEOFF]
Ltmp598:
	mov	x2, x21
	bl	_objc_msgSend
Ltmp599:
; %bb.268:
Ltmp600:
	mov	x0, x21
	bl	_objc_release
Ltmp601:
; %bb.269:
Lloh959:
	adrp	x8, _gRoot@PAGE
Lloh960:
	ldr	x0, [x8, _gRoot@PAGEOFF]
	ldr	x2, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh961:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh962:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Ltmp602:
	bl	_objc_msgSend
Ltmp603:
; %bb.270:
	adrp	x8, _gMode@PAGE
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh963:
	adrp	x9, l__unnamed_cfstring_.59@PAGE
Lloh964:
	add	x9, x9, l__unnamed_cfstring_.59@PAGEOFF
	str	x9, [x8, _gMode@PAGEOFF]
Ltmp614:
	bl	_objc_release
Ltmp615:
	b	LBB17_274
LBB17_271:
	mov	x0, #0                          ; =0x0
LBB17_272:
	adrp	x8, _gImageLayerRemote@PAGE
	str	x0, [x8, _gImageLayerRemote@PAGEOFF]
Ltmp652:
	mov	x0, x22
	bl	_objc_release
Ltmp653:
; %bb.273:
	adrp	x8, _gMode@PAGE
	ldr	x0, [x8, _gMode@PAGEOFF]
	str	x21, [x8, _gMode@PAGEOFF]
Ltmp654:
	bl	_objc_release
Ltmp655:
LBB17_274:
	mov	w21, #1                         ; =0x1
LBB17_275:
Ltmp656:
	mov	x0, x20
	bl	_objc_release
Ltmp657:
LBB17_276:
	ldr	x19, [sp, #56]                  ; 8-byte Folded Reload
LBB17_277:
Ltmp658:
	mov	x0, x19
	bl	_objc_release
Ltmp659:
; %bb.278:
	ldur	x8, [x29, #-112]
Lloh965:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh966:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh967:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB17_280
; %bb.279:
	mov	x0, x21
	add	sp, sp, #480
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB17_280:
	bl	___stack_chk_fail
LBB17_281:
Ltmp468:
	b	LBB17_327
LBB17_282:
Ltmp366:
	mov	x26, x0
	cbz	w1, LBB17_329
; %bb.283:
	cmp	w1, #1
	b.ne	LBB17_329
; %bb.284:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh968:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh969:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh971:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp367:
	str	x20, [sp]
Lloh972:
	adrp	x2, l__unnamed_cfstring_.320@PAGE
Lloh973:
	add	x2, x2, l__unnamed_cfstring_.320@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp368:
; %bb.285:
Ltmp369:
	mov	x21, x0
	bl	_esp_set_error
Ltmp370:
; %bb.286:
Ltmp372:
	mov	x0, x21
	bl	_objc_release
Ltmp373:
; %bb.287:
Ltmp374:
	mov	x0, x20
	bl	_objc_release
Ltmp375:
; %bb.288:
	bl	_objc_end_catch
	b	LBB17_3
LBB17_289:
Ltmp371:
	b	LBB17_327
LBB17_290:
Ltmp221:
	b	LBB17_315
LBB17_291:
Ltmp345:
	b	LBB17_293
LBB17_292:
Ltmp352:
LBB17_293:
	mov	x20, x1
	mov	x26, x0
	b	LBB17_320
LBB17_294:
Ltmp642:
	mov	x26, x0
	cmp	w1, #1
	b.ne	LBB17_329
; %bb.295:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Lloh974:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh975:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh976:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh977:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp643:
	str	x21, [sp]
Lloh978:
	adrp	x2, l__unnamed_cfstring_.329@PAGE
Lloh979:
	add	x2, x2, l__unnamed_cfstring_.329@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp644:
; %bb.296:
Ltmp645:
	mov	x22, x0
	bl	_esp_set_error
Ltmp646:
; %bb.297:
Ltmp648:
	mov	x0, x22
	bl	_objc_release
Ltmp649:
; %bb.298:
Ltmp650:
	mov	x0, x21
	bl	_objc_release
Ltmp651:
	b	LBB17_310
LBB17_299:
Ltmp647:
	b	LBB17_327
LBB17_300:
Ltmp276:
	b	LBB17_315
LBB17_301:
Ltmp232:
	b	LBB17_315
LBB17_302:
Ltmp604:
	b	LBB17_305
LBB17_303:
Ltmp244:
	b	LBB17_315
LBB17_304:
Ltmp535:
LBB17_305:
	mov	x26, x0
	cmp	w1, #1
	b.ne	LBB17_329
; %bb.306:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Lloh980:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh981:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh982:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh983:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp605:
	str	x21, [sp]
Lloh984:
	adrp	x2, l__unnamed_cfstring_.332@PAGE
Lloh985:
	add	x2, x2, l__unnamed_cfstring_.332@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp606:
; %bb.307:
Ltmp607:
	mov	x22, x0
	bl	_esp_set_error
Ltmp608:
; %bb.308:
Ltmp610:
	mov	x0, x22
	bl	_objc_release
Ltmp611:
; %bb.309:
Ltmp612:
	mov	x0, x21
	bl	_objc_release
Ltmp613:
LBB17_310:
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB17_275
LBB17_311:
Ltmp609:
	b	LBB17_327
LBB17_312:
Ltmp237:
	b	LBB17_315
LBB17_313:
Ltmp271:
	b	LBB17_315
LBB17_314:
Ltmp266:
LBB17_315:
	mov	x20, x1
	mov	x26, x0
	cmp	w20, #1
	b.ne	LBB17_320
; %bb.316:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp277:
	str	x20, [sp]
Lloh986:
	adrp	x0, l__unnamed_cfstring_.395@PAGE
Lloh987:
	add	x0, x0, l__unnamed_cfstring_.395@PAGEOFF
	bl	_rl_log
Ltmp278:
; %bb.317:
Ltmp280:
	mov	x0, x20
	bl	_objc_release
Ltmp281:
; %bb.318:
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB17_108
LBB17_319:
Ltmp279:
	mov	x20, x1
	mov	x26, x0
	bl	_objc_end_catch
LBB17_320:
	cmp	w20, #1
	b.ne	LBB17_329
; %bb.321:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh988:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh989:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh990:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh991:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp353:
	str	x20, [sp]
Lloh992:
	adrp	x2, l__unnamed_cfstring_.367@PAGE
Lloh993:
	add	x2, x2, l__unnamed_cfstring_.367@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp354:
; %bb.322:
Ltmp355:
	mov	x21, x0
	bl	_esp_set_error
Ltmp356:
; %bb.323:
Ltmp358:
	mov	x0, x21
	bl	_objc_release
Ltmp359:
; %bb.324:
Ltmp360:
	mov	x0, x20
	bl	_objc_release
Ltmp361:
; %bb.325:
	bl	_objc_end_catch
	b	LBB17_144
LBB17_326:
Ltmp357:
LBB17_327:
	mov	x26, x0
	bl	_objc_end_catch
	b	LBB17_329
LBB17_328:
Ltmp660:
	mov	x26, x0
LBB17_329:
	mov	x0, x26
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh655, Lloh656
	.loh AdrpAdrp	Lloh653, Lloh655
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpLdrGotLdr	Lloh650, Lloh651, Lloh652
	.loh AdrpLdrGotLdr	Lloh660, Lloh661, Lloh662
	.loh AdrpLdrGotLdr	Lloh657, Lloh658, Lloh659
	.loh AdrpAdd	Lloh663, Lloh664
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpLdr	Lloh667, Lloh668
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpAdrp	Lloh674, Lloh675
	.loh AdrpAdrp	Lloh673, Lloh674
	.loh AdrpLdrGotLdr	Lloh679, Lloh680, Lloh681
	.loh AdrpAdrp	Lloh678, Lloh679
	.loh AdrpAdrp	Lloh677, Lloh678
	.loh AdrpAdrp	Lloh676, Lloh677
	.loh AdrpLdrGotLdr	Lloh682, Lloh683, Lloh684
	.loh AdrpAdd	Lloh685, Lloh686
	.loh AdrpAdd	Lloh687, Lloh688
	.loh AdrpAdd	Lloh689, Lloh690
	.loh AdrpAdd	Lloh691, Lloh692
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpAdd	Lloh695, Lloh696
	.loh AdrpAdd	Lloh701, Lloh702
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpLdr	Lloh711, Lloh712
	.loh AdrpAdrp	Lloh709, Lloh711
	.loh AdrpLdr	Lloh709, Lloh710
	.loh AdrpAdrp	Lloh707, Lloh709
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpLdr	Lloh713, Lloh714
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpAdrp	Lloh715, Lloh717
	.loh AdrpLdr	Lloh715, Lloh716
	.loh AdrpLdr	Lloh723, Lloh724
	.loh AdrpAdrp	Lloh721, Lloh723
	.loh AdrpLdr	Lloh721, Lloh722
	.loh AdrpAdrp	Lloh719, Lloh721
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpLdr	Lloh727, Lloh728
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpAdrp	Lloh729, Lloh731
	.loh AdrpLdr	Lloh729, Lloh730
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpLdr	Lloh735, Lloh736
	.loh AdrpLdr	Lloh737, Lloh738
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpLdr	Lloh743, Lloh744
	.loh AdrpAdrp	Lloh741, Lloh743
	.loh AdrpLdr	Lloh741, Lloh742
	.loh AdrpLdr	Lloh745, Lloh746
	.loh AdrpLdr	Lloh749, Lloh750
	.loh AdrpAdrp	Lloh747, Lloh749
	.loh AdrpLdr	Lloh747, Lloh748
	.loh AdrpAdd	Lloh751, Lloh752
	.loh AdrpAdd	Lloh753, Lloh754
	.loh AdrpLdr	Lloh755, Lloh756
	.loh AdrpAdd	Lloh757, Lloh758
	.loh AdrpAdd	Lloh759, Lloh760
	.loh AdrpAdd	Lloh761, Lloh762
	.loh AdrpLdr	Lloh763, Lloh764
	.loh AdrpLdr	Lloh765, Lloh766
	.loh AdrpAdd	Lloh767, Lloh768
	.loh AdrpAdd	Lloh769, Lloh770
	.loh AdrpLdr	Lloh771, Lloh772
	.loh AdrpLdr	Lloh773, Lloh774
	.loh AdrpLdr	Lloh775, Lloh776
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpAdrp	Lloh777, Lloh779
	.loh AdrpLdr	Lloh777, Lloh778
	.loh AdrpLdr	Lloh781, Lloh782
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpLdr	Lloh787, Lloh788
	.loh AdrpAdrp	Lloh785, Lloh787
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpLdr	Lloh789, Lloh790
	.loh AdrpLdr	Lloh791, Lloh792
	.loh AdrpLdr	Lloh796, Lloh797
	.loh AdrpLdrGotLdr	Lloh793, Lloh794, Lloh795
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpLdr	Lloh802, Lloh803
	.loh AdrpLdr	Lloh804, Lloh805
	.loh AdrpLdr	Lloh806, Lloh807
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpLdr	Lloh810, Lloh811
	.loh AdrpAdrp	Lloh814, Lloh815
	.loh AdrpAdrp	Lloh813, Lloh814
	.loh AdrpAdrp	Lloh812, Lloh813
	.loh AdrpLdr	Lloh816, Lloh817
	.loh AdrpAdd	Lloh818, Lloh819
	.loh AdrpAdd	Lloh820, Lloh821
	.loh AdrpAdd	Lloh822, Lloh823
	.loh AdrpAdd	Lloh824, Lloh825
	.loh AdrpAdd	Lloh826, Lloh827
	.loh AdrpLdr	Lloh830, Lloh831
	.loh AdrpAdrp	Lloh829, Lloh830
	.loh AdrpAdrp	Lloh828, Lloh829
	.loh AdrpLdr	Lloh834, Lloh835
	.loh AdrpAdrp	Lloh832, Lloh834
	.loh AdrpLdr	Lloh832, Lloh833
	.loh AdrpAdd	Lloh836, Lloh837
	.loh AdrpAdd	Lloh838, Lloh839
	.loh AdrpAdd	Lloh844, Lloh845
	.loh AdrpLdr	Lloh842, Lloh843
	.loh AdrpAdrp	Lloh840, Lloh842
	.loh AdrpLdr	Lloh840, Lloh841
	.loh AdrpLdr	Lloh846, Lloh847
	.loh AdrpAdd	Lloh852, Lloh853
	.loh AdrpAdd	Lloh850, Lloh851
	.loh AdrpLdr	Lloh848, Lloh849
	.loh AdrpAdd	Lloh854, Lloh855
	.loh AdrpAdd	Lloh856, Lloh857
	.loh AdrpLdr	Lloh863, Lloh864
	.loh AdrpAdrp	Lloh861, Lloh863
	.loh AdrpLdr	Lloh861, Lloh862
	.loh AdrpAdrp	Lloh860, Lloh861
	.loh AdrpAdrp	Lloh859, Lloh860
	.loh AdrpAdrp	Lloh858, Lloh859
	.loh AdrpLdr	Lloh873, Lloh874
	.loh AdrpAdrp	Lloh871, Lloh873
	.loh AdrpLdr	Lloh871, Lloh872
	.loh AdrpAdrp	Lloh869, Lloh871
	.loh AdrpLdr	Lloh869, Lloh870
	.loh AdrpAdrp	Lloh867, Lloh869
	.loh AdrpLdr	Lloh867, Lloh868
	.loh AdrpAdrp	Lloh865, Lloh867
	.loh AdrpLdr	Lloh865, Lloh866
	.loh AdrpAdd	Lloh877, Lloh878
	.loh AdrpLdr	Lloh875, Lloh876
	.loh AdrpLdr	Lloh881, Lloh882
	.loh AdrpAdrp	Lloh879, Lloh881
	.loh AdrpLdr	Lloh879, Lloh880
	.loh AdrpLdr	Lloh883, Lloh884
	.loh AdrpLdr	Lloh885, Lloh886
	.loh AdrpLdr	Lloh887, Lloh888
	.loh AdrpLdr	Lloh889, Lloh890
	.loh AdrpLdr	Lloh891, Lloh892
	.loh AdrpLdr	Lloh893, Lloh894
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpLdr	Lloh897, Lloh898
	.loh AdrpAdrp	Lloh895, Lloh897
	.loh AdrpLdr	Lloh895, Lloh896
	.loh AdrpLdr	Lloh901, Lloh902
	.loh AdrpLdr	Lloh903, Lloh904
	.loh AdrpLdr	Lloh905, Lloh906
	.loh AdrpLdr	Lloh911, Lloh912
	.loh AdrpAdrp	Lloh909, Lloh911
	.loh AdrpLdr	Lloh909, Lloh910
	.loh AdrpAdrp	Lloh907, Lloh909
	.loh AdrpLdr	Lloh907, Lloh908
	.loh AdrpLdr	Lloh917, Lloh918
	.loh AdrpAdrp	Lloh915, Lloh917
	.loh AdrpLdr	Lloh915, Lloh916
	.loh AdrpAdrp	Lloh913, Lloh915
	.loh AdrpLdr	Lloh913, Lloh914
	.loh AdrpLdr	Lloh923, Lloh924
	.loh AdrpAdrp	Lloh921, Lloh923
	.loh AdrpLdr	Lloh921, Lloh922
	.loh AdrpAdrp	Lloh919, Lloh921
	.loh AdrpLdr	Lloh919, Lloh920
	.loh AdrpLdr	Lloh925, Lloh926
	.loh AdrpLdr	Lloh927, Lloh928
	.loh AdrpLdr	Lloh931, Lloh932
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
	.loh AdrpAdd	Lloh955, Lloh956
	.loh AdrpLdr	Lloh952, Lloh953
	.loh AdrpLdr	Lloh951, Lloh954
	.loh AdrpAdrp	Lloh949, Lloh951
	.loh AdrpLdr	Lloh949, Lloh950
	.loh AdrpLdr	Lloh957, Lloh958
	.loh AdrpLdr	Lloh961, Lloh962
	.loh AdrpAdrp	Lloh959, Lloh961
	.loh AdrpLdr	Lloh959, Lloh960
	.loh AdrpAdd	Lloh963, Lloh964
	.loh AdrpLdrGotLdr	Lloh965, Lloh966, Lloh967
	.loh AdrpAdd	Lloh972, Lloh973
	.loh AdrpLdr	Lloh970, Lloh971
	.loh AdrpAdrp	Lloh968, Lloh970
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpAdd	Lloh978, Lloh979
	.loh AdrpLdr	Lloh976, Lloh977
	.loh AdrpAdrp	Lloh974, Lloh976
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpAdd	Lloh984, Lloh985
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpAdrp	Lloh980, Lloh982
	.loh AdrpLdr	Lloh980, Lloh981
	.loh AdrpAdd	Lloh986, Lloh987
	.loh AdrpAdd	Lloh992, Lloh993
	.loh AdrpLdr	Lloh990, Lloh991
	.loh AdrpAdrp	Lloh988, Lloh990
	.loh AdrpLdr	Lloh988, Lloh989
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp364-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp364
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp364-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp365-Ltmp364                ;   Call between Ltmp364 and Ltmp365
	.uleb128 Ltmp366-Lfunc_begin5           ;     jumps to Ltmp366
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp376-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp377-Ltmp376                ;   Call between Ltmp376 and Ltmp377
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp377-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp378-Ltmp377                ;   Call between Ltmp377 and Ltmp378
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp378-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp383-Ltmp378                ;   Call between Ltmp378 and Ltmp383
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp384-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp385-Ltmp384                ;   Call between Ltmp384 and Ltmp385
	.uleb128 Ltmp386-Lfunc_begin5           ;     jumps to Ltmp386
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp387-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp388-Ltmp387                ;   Call between Ltmp387 and Ltmp388
	.uleb128 Ltmp389-Lfunc_begin5           ;     jumps to Ltmp389
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp390-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp399-Ltmp390                ;   Call between Ltmp390 and Ltmp399
	.uleb128 Ltmp400-Lfunc_begin5           ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp403-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp404-Ltmp403                ;   Call between Ltmp403 and Ltmp404
	.uleb128 Ltmp405-Lfunc_begin5           ;     jumps to Ltmp405
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp404-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp406-Ltmp404                ;   Call between Ltmp404 and Ltmp406
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp406-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp407-Ltmp406                ;   Call between Ltmp406 and Ltmp407
	.uleb128 Ltmp408-Lfunc_begin5           ;     jumps to Ltmp408
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp409-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp410-Ltmp409                ;   Call between Ltmp409 and Ltmp410
	.uleb128 Ltmp411-Lfunc_begin5           ;     jumps to Ltmp411
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp410-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp412-Ltmp410                ;   Call between Ltmp410 and Ltmp412
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp412-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp415-Ltmp412                ;   Call between Ltmp412 and Ltmp415
	.uleb128 Ltmp448-Lfunc_begin5           ;     jumps to Ltmp448
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp416-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp417-Ltmp416                ;   Call between Ltmp416 and Ltmp417
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp418-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Ltmp427-Ltmp418                ;   Call between Ltmp418 and Ltmp427
	.uleb128 Ltmp448-Lfunc_begin5           ;     jumps to Ltmp448
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp428-Lfunc_begin5           ; >> Call Site 17 <<
	.uleb128 Ltmp437-Ltmp428                ;   Call between Ltmp428 and Ltmp437
	.uleb128 Ltmp438-Lfunc_begin5           ;     jumps to Ltmp438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp444-Lfunc_begin5           ; >> Call Site 18 <<
	.uleb128 Ltmp445-Ltmp444                ;   Call between Ltmp444 and Ltmp445
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp446-Lfunc_begin5           ; >> Call Site 19 <<
	.uleb128 Ltmp447-Ltmp446                ;   Call between Ltmp446 and Ltmp447
	.uleb128 Ltmp448-Lfunc_begin5           ;     jumps to Ltmp448
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp447-Lfunc_begin5           ; >> Call Site 20 <<
	.uleb128 Ltmp449-Ltmp447                ;   Call between Ltmp447 and Ltmp449
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp449-Lfunc_begin5           ; >> Call Site 21 <<
	.uleb128 Ltmp450-Ltmp449                ;   Call between Ltmp449 and Ltmp450
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp451-Lfunc_begin5           ; >> Call Site 22 <<
	.uleb128 Ltmp454-Ltmp451                ;   Call between Ltmp451 and Ltmp454
	.uleb128 Ltmp465-Lfunc_begin5           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp215-Lfunc_begin5           ; >> Call Site 23 <<
	.uleb128 Ltmp220-Ltmp215                ;   Call between Ltmp215 and Ltmp220
	.uleb128 Ltmp221-Lfunc_begin5           ;     jumps to Ltmp221
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp222-Lfunc_begin5           ; >> Call Site 24 <<
	.uleb128 Ltmp225-Ltmp222                ;   Call between Ltmp222 and Ltmp225
	.uleb128 Ltmp226-Lfunc_begin5           ;     jumps to Ltmp226
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp227-Lfunc_begin5           ; >> Call Site 25 <<
	.uleb128 Ltmp228-Ltmp227                ;   Call between Ltmp227 and Ltmp228
	.uleb128 Ltmp229-Lfunc_begin5           ;     jumps to Ltmp229
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp230-Lfunc_begin5           ; >> Call Site 26 <<
	.uleb128 Ltmp231-Ltmp230                ;   Call between Ltmp230 and Ltmp231
	.uleb128 Ltmp232-Lfunc_begin5           ;     jumps to Ltmp232
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp233-Lfunc_begin5           ; >> Call Site 27 <<
	.uleb128 Ltmp236-Ltmp233                ;   Call between Ltmp233 and Ltmp236
	.uleb128 Ltmp237-Lfunc_begin5           ;     jumps to Ltmp237
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp238-Lfunc_begin5           ; >> Call Site 28 <<
	.uleb128 Ltmp243-Ltmp238                ;   Call between Ltmp238 and Ltmp243
	.uleb128 Ltmp244-Lfunc_begin5           ;     jumps to Ltmp244
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp245-Lfunc_begin5           ; >> Call Site 29 <<
	.uleb128 Ltmp246-Ltmp245                ;   Call between Ltmp245 and Ltmp246
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp247-Lfunc_begin5           ; >> Call Site 30 <<
	.uleb128 Ltmp248-Ltmp247                ;   Call between Ltmp247 and Ltmp248
	.uleb128 Ltmp249-Lfunc_begin5           ;     jumps to Ltmp249
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp250-Lfunc_begin5           ; >> Call Site 31 <<
	.uleb128 Ltmp251-Ltmp250                ;   Call between Ltmp250 and Ltmp251
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp252-Lfunc_begin5           ; >> Call Site 32 <<
	.uleb128 Ltmp253-Ltmp252                ;   Call between Ltmp252 and Ltmp253
	.uleb128 Ltmp254-Lfunc_begin5           ;     jumps to Ltmp254
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp255-Lfunc_begin5           ; >> Call Site 33 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp259-Lfunc_begin5           ;     jumps to Ltmp259
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp260-Lfunc_begin5           ; >> Call Site 34 <<
	.uleb128 Ltmp265-Ltmp260                ;   Call between Ltmp260 and Ltmp265
	.uleb128 Ltmp266-Lfunc_begin5           ;     jumps to Ltmp266
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp267-Lfunc_begin5           ; >> Call Site 35 <<
	.uleb128 Ltmp270-Ltmp267                ;   Call between Ltmp267 and Ltmp270
	.uleb128 Ltmp271-Lfunc_begin5           ;     jumps to Ltmp271
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp270-Lfunc_begin5           ; >> Call Site 36 <<
	.uleb128 Ltmp272-Ltmp270                ;   Call between Ltmp270 and Ltmp272
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp272-Lfunc_begin5           ; >> Call Site 37 <<
	.uleb128 Ltmp273-Ltmp272                ;   Call between Ltmp272 and Ltmp273
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp274-Lfunc_begin5           ; >> Call Site 38 <<
	.uleb128 Ltmp275-Ltmp274                ;   Call between Ltmp274 and Ltmp275
	.uleb128 Ltmp276-Lfunc_begin5           ;     jumps to Ltmp276
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp491-Lfunc_begin5           ; >> Call Site 39 <<
	.uleb128 Ltmp285-Ltmp491                ;   Call between Ltmp491 and Ltmp285
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp286-Lfunc_begin5           ; >> Call Site 40 <<
	.uleb128 Ltmp297-Ltmp286                ;   Call between Ltmp286 and Ltmp297
	.uleb128 Ltmp352-Lfunc_begin5           ;     jumps to Ltmp352
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp298-Lfunc_begin5           ; >> Call Site 41 <<
	.uleb128 Ltmp299-Ltmp298                ;   Call between Ltmp298 and Ltmp299
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp300-Lfunc_begin5           ; >> Call Site 42 <<
	.uleb128 Ltmp301-Ltmp300                ;   Call between Ltmp300 and Ltmp301
	.uleb128 Ltmp352-Lfunc_begin5           ;     jumps to Ltmp352
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp302-Lfunc_begin5           ; >> Call Site 43 <<
	.uleb128 Ltmp303-Ltmp302                ;   Call between Ltmp302 and Ltmp303
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp304-Lfunc_begin5           ; >> Call Site 44 <<
	.uleb128 Ltmp313-Ltmp304                ;   Call between Ltmp304 and Ltmp313
	.uleb128 Ltmp352-Lfunc_begin5           ;     jumps to Ltmp352
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp314-Lfunc_begin5           ; >> Call Site 45 <<
	.uleb128 Ltmp329-Ltmp314                ;   Call between Ltmp314 and Ltmp329
	.uleb128 Ltmp345-Lfunc_begin5           ;     jumps to Ltmp345
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp329-Lfunc_begin5           ; >> Call Site 46 <<
	.uleb128 Ltmp330-Ltmp329                ;   Call between Ltmp329 and Ltmp330
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp330-Lfunc_begin5           ; >> Call Site 47 <<
	.uleb128 Ltmp331-Ltmp330                ;   Call between Ltmp330 and Ltmp331
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp331-Lfunc_begin5           ; >> Call Site 48 <<
	.uleb128 Ltmp332-Ltmp331                ;   Call between Ltmp331 and Ltmp332
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp332-Lfunc_begin5           ; >> Call Site 49 <<
	.uleb128 Ltmp333-Ltmp332                ;   Call between Ltmp332 and Ltmp333
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp334-Lfunc_begin5           ; >> Call Site 50 <<
	.uleb128 Ltmp335-Ltmp334                ;   Call between Ltmp334 and Ltmp335
	.uleb128 Ltmp336-Lfunc_begin5           ;     jumps to Ltmp336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp337-Lfunc_begin5           ; >> Call Site 51 <<
	.uleb128 Ltmp342-Ltmp337                ;   Call between Ltmp337 and Ltmp342
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp343-Lfunc_begin5           ; >> Call Site 52 <<
	.uleb128 Ltmp344-Ltmp343                ;   Call between Ltmp343 and Ltmp344
	.uleb128 Ltmp345-Lfunc_begin5           ;     jumps to Ltmp345
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp346-Lfunc_begin5           ; >> Call Site 53 <<
	.uleb128 Ltmp349-Ltmp346                ;   Call between Ltmp346 and Ltmp349
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp350-Lfunc_begin5           ; >> Call Site 54 <<
	.uleb128 Ltmp351-Ltmp350                ;   Call between Ltmp350 and Ltmp351
	.uleb128 Ltmp352-Lfunc_begin5           ;     jumps to Ltmp352
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp362-Lfunc_begin5           ; >> Call Site 55 <<
	.uleb128 Ltmp456-Ltmp362                ;   Call between Ltmp362 and Ltmp456
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp457-Lfunc_begin5           ; >> Call Site 56 <<
	.uleb128 Ltmp464-Ltmp457                ;   Call between Ltmp457 and Ltmp464
	.uleb128 Ltmp465-Lfunc_begin5           ;     jumps to Ltmp465
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp475-Lfunc_begin5           ; >> Call Site 57 <<
	.uleb128 Ltmp486-Ltmp475                ;   Call between Ltmp475 and Ltmp486
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp486-Lfunc_begin5           ; >> Call Site 58 <<
	.uleb128 Ltmp439-Ltmp486                ;   Call between Ltmp486 and Ltmp439
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin5           ; >> Call Site 59 <<
	.uleb128 Ltmp440-Ltmp439                ;   Call between Ltmp439 and Ltmp440
	.uleb128 Ltmp441-Lfunc_begin5           ;     jumps to Ltmp441
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp442-Lfunc_begin5           ; >> Call Site 60 <<
	.uleb128 Ltmp443-Ltmp442                ;   Call between Ltmp442 and Ltmp443
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp443-Lfunc_begin5           ; >> Call Site 61 <<
	.uleb128 Ltmp466-Ltmp443                ;   Call between Ltmp443 and Ltmp466
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp466-Lfunc_begin5           ; >> Call Site 62 <<
	.uleb128 Ltmp467-Ltmp466                ;   Call between Ltmp466 and Ltmp467
	.uleb128 Ltmp468-Lfunc_begin5           ;     jumps to Ltmp468
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp469-Lfunc_begin5           ; >> Call Site 63 <<
	.uleb128 Ltmp474-Ltmp469                ;   Call between Ltmp469 and Ltmp474
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp474-Lfunc_begin5           ; >> Call Site 64 <<
	.uleb128 Ltmp493-Ltmp474                ;   Call between Ltmp474 and Ltmp493
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp493-Lfunc_begin5           ; >> Call Site 65 <<
	.uleb128 Ltmp494-Ltmp493                ;   Call between Ltmp493 and Ltmp494
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp494-Lfunc_begin5           ; >> Call Site 66 <<
	.uleb128 Ltmp495-Ltmp494                ;   Call between Ltmp494 and Ltmp495
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp495-Lfunc_begin5           ; >> Call Site 67 <<
	.uleb128 Ltmp496-Ltmp495                ;   Call between Ltmp495 and Ltmp496
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp496-Lfunc_begin5           ; >> Call Site 68 <<
	.uleb128 Ltmp497-Ltmp496                ;   Call between Ltmp496 and Ltmp497
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp497-Lfunc_begin5           ; >> Call Site 69 <<
	.uleb128 Ltmp504-Ltmp497                ;   Call between Ltmp497 and Ltmp504
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp616-Lfunc_begin5           ; >> Call Site 70 <<
	.uleb128 Ltmp619-Ltmp616                ;   Call between Ltmp616 and Ltmp619
	.uleb128 Ltmp642-Lfunc_begin5           ;     jumps to Ltmp642
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp620-Lfunc_begin5           ; >> Call Site 71 <<
	.uleb128 Ltmp621-Ltmp620                ;   Call between Ltmp620 and Ltmp621
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp622-Lfunc_begin5           ; >> Call Site 72 <<
	.uleb128 Ltmp635-Ltmp622                ;   Call between Ltmp622 and Ltmp635
	.uleb128 Ltmp642-Lfunc_begin5           ;     jumps to Ltmp642
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp636-Lfunc_begin5           ; >> Call Site 73 <<
	.uleb128 Ltmp637-Ltmp636                ;   Call between Ltmp636 and Ltmp637
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp638-Lfunc_begin5           ; >> Call Site 74 <<
	.uleb128 Ltmp641-Ltmp638                ;   Call between Ltmp638 and Ltmp641
	.uleb128 Ltmp642-Lfunc_begin5           ;     jumps to Ltmp642
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp505-Lfunc_begin5           ; >> Call Site 75 <<
	.uleb128 Ltmp506-Ltmp505                ;   Call between Ltmp505 and Ltmp506
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp507-Lfunc_begin5           ; >> Call Site 76 <<
	.uleb128 Ltmp508-Ltmp507                ;   Call between Ltmp507 and Ltmp508
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp509-Lfunc_begin5           ; >> Call Site 77 <<
	.uleb128 Ltmp510-Ltmp509                ;   Call between Ltmp509 and Ltmp510
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp511-Lfunc_begin5           ; >> Call Site 78 <<
	.uleb128 Ltmp512-Ltmp511                ;   Call between Ltmp511 and Ltmp512
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp513-Lfunc_begin5           ; >> Call Site 79 <<
	.uleb128 Ltmp514-Ltmp513                ;   Call between Ltmp513 and Ltmp514
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp515-Lfunc_begin5           ; >> Call Site 80 <<
	.uleb128 Ltmp516-Ltmp515                ;   Call between Ltmp515 and Ltmp516
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp517-Lfunc_begin5           ; >> Call Site 81 <<
	.uleb128 Ltmp518-Ltmp517                ;   Call between Ltmp517 and Ltmp518
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp519-Lfunc_begin5           ; >> Call Site 82 <<
	.uleb128 Ltmp520-Ltmp519                ;   Call between Ltmp519 and Ltmp520
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp521-Lfunc_begin5           ; >> Call Site 83 <<
	.uleb128 Ltmp522-Ltmp521                ;   Call between Ltmp521 and Ltmp522
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp523-Lfunc_begin5           ; >> Call Site 84 <<
	.uleb128 Ltmp524-Ltmp523                ;   Call between Ltmp523 and Ltmp524
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp525-Lfunc_begin5           ; >> Call Site 85 <<
	.uleb128 Ltmp526-Ltmp525                ;   Call between Ltmp525 and Ltmp526
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp527-Lfunc_begin5           ; >> Call Site 86 <<
	.uleb128 Ltmp528-Ltmp527                ;   Call between Ltmp527 and Ltmp528
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp529-Lfunc_begin5           ; >> Call Site 87 <<
	.uleb128 Ltmp530-Ltmp529                ;   Call between Ltmp529 and Ltmp530
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp531-Lfunc_begin5           ; >> Call Site 88 <<
	.uleb128 Ltmp534-Ltmp531                ;   Call between Ltmp531 and Ltmp534
	.uleb128 Ltmp535-Lfunc_begin5           ;     jumps to Ltmp535
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp536-Lfunc_begin5           ; >> Call Site 89 <<
	.uleb128 Ltmp537-Ltmp536                ;   Call between Ltmp536 and Ltmp537
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp538-Lfunc_begin5           ; >> Call Site 90 <<
	.uleb128 Ltmp539-Ltmp538                ;   Call between Ltmp538 and Ltmp539
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp540-Lfunc_begin5           ; >> Call Site 91 <<
	.uleb128 Ltmp543-Ltmp540                ;   Call between Ltmp540 and Ltmp543
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp544-Lfunc_begin5           ; >> Call Site 92 <<
	.uleb128 Ltmp545-Ltmp544                ;   Call between Ltmp544 and Ltmp545
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp546-Lfunc_begin5           ; >> Call Site 93 <<
	.uleb128 Ltmp547-Ltmp546                ;   Call between Ltmp546 and Ltmp547
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp548-Lfunc_begin5           ; >> Call Site 94 <<
	.uleb128 Ltmp549-Ltmp548                ;   Call between Ltmp548 and Ltmp549
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp550-Lfunc_begin5           ; >> Call Site 95 <<
	.uleb128 Ltmp551-Ltmp550                ;   Call between Ltmp550 and Ltmp551
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp552-Lfunc_begin5           ; >> Call Site 96 <<
	.uleb128 Ltmp553-Ltmp552                ;   Call between Ltmp552 and Ltmp553
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp554-Lfunc_begin5           ; >> Call Site 97 <<
	.uleb128 Ltmp555-Ltmp554                ;   Call between Ltmp554 and Ltmp555
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp556-Lfunc_begin5           ; >> Call Site 98 <<
	.uleb128 Ltmp557-Ltmp556                ;   Call between Ltmp556 and Ltmp557
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp558-Lfunc_begin5           ; >> Call Site 99 <<
	.uleb128 Ltmp559-Ltmp558                ;   Call between Ltmp558 and Ltmp559
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp560-Lfunc_begin5           ; >> Call Site 100 <<
	.uleb128 Ltmp561-Ltmp560                ;   Call between Ltmp560 and Ltmp561
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp562-Lfunc_begin5           ; >> Call Site 101 <<
	.uleb128 Ltmp563-Ltmp562                ;   Call between Ltmp562 and Ltmp563
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp564-Lfunc_begin5           ; >> Call Site 102 <<
	.uleb128 Ltmp565-Ltmp564                ;   Call between Ltmp564 and Ltmp565
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp566-Lfunc_begin5           ; >> Call Site 103 <<
	.uleb128 Ltmp567-Ltmp566                ;   Call between Ltmp566 and Ltmp567
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp568-Lfunc_begin5           ; >> Call Site 104 <<
	.uleb128 Ltmp571-Ltmp568                ;   Call between Ltmp568 and Ltmp571
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp572-Lfunc_begin5           ; >> Call Site 105 <<
	.uleb128 Ltmp573-Ltmp572                ;   Call between Ltmp572 and Ltmp573
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp574-Lfunc_begin5           ; >> Call Site 106 <<
	.uleb128 Ltmp577-Ltmp574                ;   Call between Ltmp574 and Ltmp577
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp578-Lfunc_begin5           ; >> Call Site 107 <<
	.uleb128 Ltmp579-Ltmp578                ;   Call between Ltmp578 and Ltmp579
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp580-Lfunc_begin5           ; >> Call Site 108 <<
	.uleb128 Ltmp585-Ltmp580                ;   Call between Ltmp580 and Ltmp585
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp586-Lfunc_begin5           ; >> Call Site 109 <<
	.uleb128 Ltmp587-Ltmp586                ;   Call between Ltmp586 and Ltmp587
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp588-Lfunc_begin5           ; >> Call Site 110 <<
	.uleb128 Ltmp599-Ltmp588                ;   Call between Ltmp588 and Ltmp599
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp600-Lfunc_begin5           ; >> Call Site 111 <<
	.uleb128 Ltmp601-Ltmp600                ;   Call between Ltmp600 and Ltmp601
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp602-Lfunc_begin5           ; >> Call Site 112 <<
	.uleb128 Ltmp603-Ltmp602                ;   Call between Ltmp602 and Ltmp603
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp614-Lfunc_begin5           ; >> Call Site 113 <<
	.uleb128 Ltmp659-Ltmp614                ;   Call between Ltmp614 and Ltmp659
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp659-Lfunc_begin5           ; >> Call Site 114 <<
	.uleb128 Ltmp367-Ltmp659                ;   Call between Ltmp659 and Ltmp367
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp367-Lfunc_begin5           ; >> Call Site 115 <<
	.uleb128 Ltmp370-Ltmp367                ;   Call between Ltmp367 and Ltmp370
	.uleb128 Ltmp371-Lfunc_begin5           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp372-Lfunc_begin5           ; >> Call Site 116 <<
	.uleb128 Ltmp375-Ltmp372                ;   Call between Ltmp372 and Ltmp375
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp375-Lfunc_begin5           ; >> Call Site 117 <<
	.uleb128 Ltmp643-Ltmp375                ;   Call between Ltmp375 and Ltmp643
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp643-Lfunc_begin5           ; >> Call Site 118 <<
	.uleb128 Ltmp646-Ltmp643                ;   Call between Ltmp643 and Ltmp646
	.uleb128 Ltmp647-Lfunc_begin5           ;     jumps to Ltmp647
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp648-Lfunc_begin5           ; >> Call Site 119 <<
	.uleb128 Ltmp651-Ltmp648                ;   Call between Ltmp648 and Ltmp651
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp651-Lfunc_begin5           ; >> Call Site 120 <<
	.uleb128 Ltmp605-Ltmp651                ;   Call between Ltmp651 and Ltmp605
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp605-Lfunc_begin5           ; >> Call Site 121 <<
	.uleb128 Ltmp608-Ltmp605                ;   Call between Ltmp605 and Ltmp608
	.uleb128 Ltmp609-Lfunc_begin5           ;     jumps to Ltmp609
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp610-Lfunc_begin5           ; >> Call Site 122 <<
	.uleb128 Ltmp613-Ltmp610                ;   Call between Ltmp610 and Ltmp613
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp613-Lfunc_begin5           ; >> Call Site 123 <<
	.uleb128 Ltmp277-Ltmp613                ;   Call between Ltmp613 and Ltmp277
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp277-Lfunc_begin5           ; >> Call Site 124 <<
	.uleb128 Ltmp278-Ltmp277                ;   Call between Ltmp277 and Ltmp278
	.uleb128 Ltmp279-Lfunc_begin5           ;     jumps to Ltmp279
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp280-Lfunc_begin5           ; >> Call Site 125 <<
	.uleb128 Ltmp281-Ltmp280                ;   Call between Ltmp280 and Ltmp281
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp281-Lfunc_begin5           ; >> Call Site 126 <<
	.uleb128 Ltmp353-Ltmp281                ;   Call between Ltmp281 and Ltmp353
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp353-Lfunc_begin5           ; >> Call Site 127 <<
	.uleb128 Ltmp356-Ltmp353                ;   Call between Ltmp353 and Ltmp356
	.uleb128 Ltmp357-Lfunc_begin5           ;     jumps to Ltmp357
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp358-Lfunc_begin5           ; >> Call Site 128 <<
	.uleb128 Ltmp361-Ltmp358                ;   Call between Ltmp358 and Ltmp361
	.uleb128 Ltmp660-Lfunc_begin5           ;     jumps to Ltmp660
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp361-Lfunc_begin5           ; >> Call Site 129 <<
	.uleb128 Lfunc_end5-Ltmp361             ;   Call between Ltmp361 and Lfunc_end5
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
Ltmp1067:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1067
Lttbase5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function esp_layers_apply_count
_esp_layers_apply_count:                ; @esp_layers_apply_count
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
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
Lloh994:
	adrp	x8, _gRoot@PAGE
Lloh995:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB18_106
; %bb.1:
	adrp	x23, _gEntities@PAGE
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
Lloh996:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.486@PAGE
Lloh997:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.486@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.488@PAGE
	adrp	x24, _gLayerHpBgs@PAGE
	adrp	x25, _gLayerHpFills@PAGE
	cmp	w19, #0
	b.le	LBB18_63
; %bb.2:
	mov	x20, #0                         ; =0x0
Lloh998:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
	ldr	x9, [x26, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Lloh999:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	stp	x9, x8, [sp, #64]               ; 16-byte Folded Spill
LBB18_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_6 Depth 2
                                        ;     Child Loop BB18_27 Depth 2
                                        ;     Child Loop BB18_44 Depth 2
Lloh1000:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1001:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp661:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp662:
; %bb.4:                                ;   in Loop: Header=BB18_3 Depth=1
	str	x20, [sp, #80]                  ; 8-byte Folded Spill
	cmp	x20, w0, sxtw
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.492@PAGE
	b.lt	LBB18_23
; %bb.5:                                ;   in Loop: Header=BB18_3 Depth=1
Lloh1002:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh1003:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
Lloh1004:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh1005:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh1006:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh1007:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Lloh1008:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh1009:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
Lloh1010:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1011:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Lloh1012:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1013:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Lloh1014:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.494@PAGE
Lloh1015:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.494@PAGEOFF]
	stp	x8, x9, [sp, #16]               ; 16-byte Folded Spill
Lloh1016:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
Lloh1017:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
Lloh1018:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.496@PAGE
Lloh1019:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.496@PAGEOFF]
Lloh1020:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh1021:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Lloh1022:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh1023:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
LBB18_6:                                ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1024:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1025:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp663:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp664:
; %bb.7:                                ;   in Loop: Header=BB18_6 Depth=2
	mov	x26, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.492@PAGEOFF]
Ltmp665:
	bl	_objc_alloc
Ltmp666:
; %bb.8:                                ;   in Loop: Header=BB18_6 Depth=2
Ltmp667:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d2, #1.00000000
	fmov	d3, #1.00000000
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp668:
; %bb.9:                                ;   in Loop: Header=BB18_6 Depth=2
	mov	x19, x0
Lloh1026:
	adrp	x8, _gClearColor@PAGE
Lloh1027:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
Ltmp669:
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp670:
; %bb.10:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp671:
	mov	x0, x19
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp672:
; %bb.11:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp673:
	mov	x0, x19
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp674:
; %bb.12:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp675:
	mov	x0, x19
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp676:
; %bb.13:                               ;   in Loop: Header=BB18_6 Depth=2
Lloh1028:
	adrp	x8, _gPaletteColors@PAGE
Lloh1029:
	ldr	x0, [x8, _gPaletteColors@PAGEOFF]
	mov	w8, #43691                      ; =0xaaab
	movk	w8, #10922, lsl #16
	smull	x8, w26, w8
	lsr	x9, x8, #63
	lsr	x8, x8, #32
	add	w8, w8, w9
	mov	w9, #6                          ; =0x6
	msub	w8, w8, w9, w26
	sxtw	x2, w8
Ltmp677:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp678:
; %bb.14:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp679:
	mov	x26, x0
	mov	x0, x19
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp680:
; %bb.15:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp681:
	mov	x27, x0
	fmov	d0, #1.50000000
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp682:
; %bb.16:                               ;   in Loop: Header=BB18_6 Depth=2
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_retainAutorelease
Ltmp683:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp684:
; %bb.17:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp685:
	mov	x27, x0
	mov	x0, x19
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp686:
; %bb.18:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp687:
	mov	x21, x0
	mov	x1, x23
	mov	x2, x27
	bl	_objc_msgSend
Ltmp688:
; %bb.19:                               ;   in Loop: Header=BB18_6 Depth=2
	mov	x0, x21
	bl	_objc_release
Lloh1030:
	adrp	x8, _gRoot@PAGE
Lloh1031:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp689:
	mov	x1, x24
	mov	x2, x19
	bl	_objc_msgSend
Ltmp690:
; %bb.20:                               ;   in Loop: Header=BB18_6 Depth=2
Lloh1032:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1033:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp691:
	mov	x1, x25
	mov	x2, x19
	bl	_objc_msgSend
Ltmp692:
; %bb.21:                               ;   in Loop: Header=BB18_6 Depth=2
	mov	x0, x26
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh1034:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1035:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp693:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp694:
; %bb.22:                               ;   in Loop: Header=BB18_6 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cmp	x8, w0, sxtw
	b.ge	LBB18_6
LBB18_23:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1036:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1037:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp696:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x19, [sp, #80]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp697:
; %bb.24:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1038:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1039:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp698:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp699:
; %bb.25:                               ;   in Loop: Header=BB18_3 Depth=1
	cmp	x19, w0, sxtw
	b.lt	LBB18_40
; %bb.26:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1040:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh1041:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
Lloh1042:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
Lloh1043:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
Lloh1044:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.499@PAGE
Lloh1045:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.499@PAGEOFF]
Lloh1046:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.501@PAGE
Lloh1047:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.501@PAGEOFF]
Lloh1048:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.503@PAGE
Lloh1049:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.503@PAGEOFF]
Lloh1050:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1051:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Lloh1052:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.458@PAGE
Lloh1053:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.458@PAGEOFF]
Lloh1054:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh1055:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
LBB18_27:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1056:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.497@PAGE
Lloh1057:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.497@PAGEOFF]
Ltmp700:
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp701:
; %bb.28:                               ;   in Loop: Header=BB18_27 Depth=2
	mov	x28, x0
Lloh1058:
	adrp	x8, _gBounds.0@PAGE
Lloh1059:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1060:
	adrp	x8, _gBounds.1@PAGE
Lloh1061:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
Lloh1062:
	adrp	x8, _gBounds.2@PAGE
Lloh1063:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh1064:
	adrp	x8, _gBounds.3@PAGE
Lloh1065:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp702:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp703:
; %bb.29:                               ;   in Loop: Header=BB18_27 Depth=2
Lloh1066:
	adrp	x8, _gClearColor@PAGE
Lloh1067:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp704:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp705:
; %bb.30:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp706:
	mov	x2, x0
	mov	x0, x28
	mov	x1, x22
	bl	_objc_msgSend
Ltmp707:
; %bb.31:                               ;   in Loop: Header=BB18_27 Depth=2
Lloh1068:
	adrp	x8, _gSnapColor@PAGE
Lloh1069:
	ldr	x0, [x8, _gSnapColor@PAGEOFF]
Ltmp708:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp709:
; %bb.32:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp710:
	mov	x2, x0
	mov	x0, x28
	mov	x1, x23
	bl	_objc_msgSend
Ltmp711:
; %bb.33:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp712:
	fmov	d0, #1.00000000
	mov	x0, x28
	mov	x1, x24
	bl	_objc_msgSend
Ltmp713:
; %bb.34:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp714:
	mov	x0, x28
	mov	x1, x25
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp715:
; %bb.35:                               ;   in Loop: Header=BB18_27 Depth=2
Lloh1070:
	adrp	x8, _gRoot@PAGE
Lloh1071:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp716:
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp717:
; %bb.36:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp718:
	mov	x20, x0
	mov	x1, x26
	mov	x2, x28
	bl	_objc_msgSend
Ltmp719:
; %bb.37:                               ;   in Loop: Header=BB18_27 Depth=2
	mov	x0, x20
	bl	_objc_release
Lloh1072:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1073:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp720:
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
Ltmp721:
; %bb.38:                               ;   in Loop: Header=BB18_27 Depth=2
	mov	x0, x28
	bl	_objc_release
Lloh1074:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1075:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp722:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp723:
; %bb.39:                               ;   in Loop: Header=BB18_27 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cmp	x8, w0, sxtw
	b.ge	LBB18_27
LBB18_40:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1076:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1077:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp725:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x19, [sp, #80]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp726:
; %bb.41:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1078:
	adrp	x8, _gLayerNames@PAGE
Lloh1079:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp727:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp728:
; %bb.42:                               ;   in Loop: Header=BB18_3 Depth=1
	cmp	x19, w0, sxtw
	b.lt	LBB18_58
; %bb.43:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1080:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh1081:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
Lloh1082:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.473@PAGE
Lloh1083:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.473@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh1084:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh1085:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh1086:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh1087:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
Lloh1088:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh1089:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
Lloh1090:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh1091:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Lloh1092:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh1093:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
Lloh1094:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh1095:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
Lloh1096:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1097:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Lloh1098:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh1099:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Lloh1100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh1101:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
LBB18_44:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1102:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGE
Lloh1103:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.470@PAGEOFF]
Ltmp729:
	bl	_objc_alloc
Ltmp730:
; %bb.45:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp731:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d2, #1.00000000
	fmov	d3, #1.00000000
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp732:
; %bb.46:                               ;   in Loop: Header=BB18_44 Depth=2
	mov	x23, x0
Lloh1104:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.471@PAGE
Lloh1105:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.471@PAGEOFF]
Ltmp733:
	fmov	d0, #11.00000000
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp734:
; %bb.47:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp735:
	mov	x20, x0
	mov	x0, x23
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp736:
; %bb.48:                               ;   in Loop: Header=BB18_44 Depth=2
	mov	x0, x20
	bl	_objc_release
Lloh1106:
	adrp	x8, _gTextColor@PAGE
Lloh1107:
	ldr	x2, [x8, _gTextColor@PAGEOFF]
Ltmp737:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp738:
; %bb.49:                               ;   in Loop: Header=BB18_44 Depth=2
Lloh1108:
	adrp	x8, _gClearColor@PAGE
Lloh1109:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
Ltmp739:
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp740:
; %bb.50:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp741:
	mov	x0, x23
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp742:
; %bb.51:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp743:
	mov	x0, x23
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp744:
; %bb.52:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp745:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp746:
; %bb.53:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp747:
	mov	x0, x23
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp748:
; %bb.54:                               ;   in Loop: Header=BB18_44 Depth=2
Lloh1110:
	adrp	x8, _gRoot@PAGE
Lloh1111:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp749:
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
Ltmp750:
; %bb.55:                               ;   in Loop: Header=BB18_44 Depth=2
Lloh1112:
	adrp	x8, _gLayerNames@PAGE
Lloh1113:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp751:
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp752:
; %bb.56:                               ;   in Loop: Header=BB18_44 Depth=2
	mov	x0, x23
	bl	_objc_release
Lloh1114:
	adrp	x8, _gLayerNames@PAGE
Lloh1115:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp753:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp754:
; %bb.57:                               ;   in Loop: Header=BB18_44 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cmp	x8, w0, sxtw
	b.ge	LBB18_44
LBB18_58:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1116:
	adrp	x8, _gLayerNames@PAGE
Lloh1117:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp756:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x20, [sp, #80]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp757:
; %bb.59:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1118:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1119:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Lloh1120:
	adrp	x8, _gHpBgColor@PAGE
Lloh1121:
	ldr	x2, [x8, _gHpBgColor@PAGEOFF]
Ltmp758:
	mov	x1, x20
	bl	_esp_layer_hp_view
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp759:
; %bb.60:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1122:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1123:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Lloh1124:
	adrp	x8, _gHpGoodColor@PAGE
Lloh1125:
	ldr	x2, [x8, _gHpGoodColor@PAGEOFF]
Ltmp760:
	mov	x1, x20
	bl	_esp_layer_hp_view
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp761:
; %bb.61:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x20, x20, #1
	adrp	x23, _gEntities@PAGE
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	cmp	x20, x19
	b.lt	LBB18_3
; %bb.62:
	adrp	x24, _gLayerHpBgs@PAGE
	adrp	x25, _gLayerHpFills@PAGE
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.488@PAGE
LBB18_63:
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Lloh1126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1127:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
LBB18_64:                               ; =>This Inner Loop Header: Depth=1
Lloh1128:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1129:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp763:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp764:
; %bb.65:                               ;   in Loop: Header=BB18_64 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_69
; %bb.66:                               ;   in Loop: Header=BB18_64 Depth=1
Lloh1130:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1131:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp814:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp815:
; %bb.67:                               ;   in Loop: Header=BB18_64 Depth=1
Ltmp816:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp817:
; %bb.68:                               ;   in Loop: Header=BB18_64 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_64
LBB18_69:
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Lloh1132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1133:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
LBB18_70:                               ; =>This Inner Loop Header: Depth=1
Lloh1134:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1135:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp765:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp766:
; %bb.71:                               ;   in Loop: Header=BB18_70 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_75
; %bb.72:                               ;   in Loop: Header=BB18_70 Depth=1
Lloh1136:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1137:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp809:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp810:
; %bb.73:                               ;   in Loop: Header=BB18_70 Depth=1
Ltmp811:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp812:
; %bb.74:                               ;   in Loop: Header=BB18_70 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_70
LBB18_75:
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Lloh1138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1139:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
LBB18_76:                               ; =>This Inner Loop Header: Depth=1
Lloh1140:
	adrp	x8, _gLayerNames@PAGE
Lloh1141:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp767:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp768:
; %bb.77:                               ;   in Loop: Header=BB18_76 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_81
; %bb.78:                               ;   in Loop: Header=BB18_76 Depth=1
Lloh1142:
	adrp	x8, _gLayerNames@PAGE
Lloh1143:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp804:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp805:
; %bb.79:                               ;   in Loop: Header=BB18_76 Depth=1
Ltmp806:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp807:
; %bb.80:                               ;   in Loop: Header=BB18_76 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_76
LBB18_81:
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Lloh1144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1145:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
LBB18_82:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x24, _gLayerHpBgs@PAGEOFF]
Ltmp769:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp770:
; %bb.83:                               ;   in Loop: Header=BB18_82 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_87
; %bb.84:                               ;   in Loop: Header=BB18_82 Depth=1
	ldr	x0, [x24, _gLayerHpBgs@PAGEOFF]
Ltmp799:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp800:
; %bb.85:                               ;   in Loop: Header=BB18_82 Depth=1
Ltmp801:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp802:
; %bb.86:                               ;   in Loop: Header=BB18_82 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_82
LBB18_87:
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Lloh1146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1147:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
LBB18_88:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x25, _gLayerHpFills@PAGEOFF]
Ltmp771:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp772:
; %bb.89:                               ;   in Loop: Header=BB18_88 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_93
; %bb.90:                               ;   in Loop: Header=BB18_88 Depth=1
	ldr	x0, [x25, _gLayerHpFills@PAGEOFF]
Ltmp794:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp795:
; %bb.91:                               ;   in Loop: Header=BB18_88 Depth=1
Ltmp796:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp797:
; %bb.92:                               ;   in Loop: Header=BB18_88 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_88
LBB18_93:
	ldr	w8, [x23, _gEntities@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB18_106
; %bb.94:
	mov	x19, #0                         ; =0x0
Lloh1148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1149:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
LBB18_95:                               ; =>This Inner Loop Header: Depth=1
Lloh1150:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1151:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp773:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp774:
; %bb.96:                               ;   in Loop: Header=BB18_95 Depth=1
Ltmp775:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp776:
; %bb.97:                               ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
Lloh1152:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1153:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp777:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp778:
; %bb.98:                               ;   in Loop: Header=BB18_95 Depth=1
Ltmp779:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp780:
; %bb.99:                               ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
Lloh1154:
	adrp	x8, _gLayerNames@PAGE
Lloh1155:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp781:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp782:
; %bb.100:                              ;   in Loop: Header=BB18_95 Depth=1
Ltmp783:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp784:
; %bb.101:                              ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x24, _gLayerHpBgs@PAGEOFF]
Ltmp785:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp786:
; %bb.102:                              ;   in Loop: Header=BB18_95 Depth=1
Ltmp787:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp788:
; %bb.103:                              ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x25, _gLayerHpFills@PAGEOFF]
Ltmp789:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp790:
; %bb.104:                              ;   in Loop: Header=BB18_95 Depth=1
Ltmp791:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp792:
; %bb.105:                              ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	ldrsw	x8, [x23, _gEntities@PAGEOFF]
	cmp	x19, x8
	b.lt	LBB18_95
LBB18_106:
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB18_107:
Ltmp798:
	b	LBB18_117
LBB18_108:
Ltmp803:
	b	LBB18_117
LBB18_109:
Ltmp808:
	b	LBB18_117
LBB18_110:
Ltmp813:
	b	LBB18_117
LBB18_111:
Ltmp818:
	b	LBB18_117
LBB18_112:
Ltmp762:
	b	LBB18_117
LBB18_113:
Ltmp793:
	b	LBB18_117
LBB18_114:
Ltmp724:
	b	LBB18_117
LBB18_115:
Ltmp755:
	b	LBB18_117
LBB18_116:
Ltmp695:
LBB18_117:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB18_122
; %bb.118:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1156:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1157:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh1159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp819:
	str	x19, [sp]
Lloh1160:
	adrp	x2, l__unnamed_cfstring_.491@PAGE
Lloh1161:
	add	x2, x2, l__unnamed_cfstring_.491@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp820:
; %bb.119:
Ltmp821:
	mov	x20, x0
	bl	_esp_set_error
Ltmp822:
; %bb.120:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1068
	brk	#0xc471
Ltmp1068:
	b	_objc_end_catch
LBB18_121:
Ltmp823:
	mov	x19, x0
	bl	_objc_end_catch
LBB18_122:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh994, Lloh995
	.loh AdrpLdr	Lloh996, Lloh997
	.loh AdrpLdr	Lloh998, Lloh999
	.loh AdrpLdr	Lloh1000, Lloh1001
	.loh AdrpLdr	Lloh1022, Lloh1023
	.loh AdrpAdrp	Lloh1020, Lloh1022
	.loh AdrpLdr	Lloh1020, Lloh1021
	.loh AdrpAdrp	Lloh1018, Lloh1020
	.loh AdrpLdr	Lloh1018, Lloh1019
	.loh AdrpAdrp	Lloh1016, Lloh1018
	.loh AdrpLdr	Lloh1016, Lloh1017
	.loh AdrpLdr	Lloh1014, Lloh1015
	.loh AdrpAdrp	Lloh1012, Lloh1014
	.loh AdrpLdr	Lloh1012, Lloh1013
	.loh AdrpAdrp	Lloh1010, Lloh1012
	.loh AdrpLdr	Lloh1010, Lloh1011
	.loh AdrpLdr	Lloh1008, Lloh1009
	.loh AdrpAdrp	Lloh1006, Lloh1008
	.loh AdrpLdr	Lloh1006, Lloh1007
	.loh AdrpLdr	Lloh1004, Lloh1005
	.loh AdrpAdrp	Lloh1002, Lloh1004
	.loh AdrpLdr	Lloh1002, Lloh1003
	.loh AdrpLdr	Lloh1024, Lloh1025
	.loh AdrpLdr	Lloh1026, Lloh1027
	.loh AdrpLdr	Lloh1028, Lloh1029
	.loh AdrpLdr	Lloh1030, Lloh1031
	.loh AdrpLdr	Lloh1032, Lloh1033
	.loh AdrpLdr	Lloh1034, Lloh1035
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpLdr	Lloh1038, Lloh1039
	.loh AdrpLdr	Lloh1054, Lloh1055
	.loh AdrpAdrp	Lloh1052, Lloh1054
	.loh AdrpLdr	Lloh1052, Lloh1053
	.loh AdrpAdrp	Lloh1050, Lloh1052
	.loh AdrpLdr	Lloh1050, Lloh1051
	.loh AdrpAdrp	Lloh1048, Lloh1050
	.loh AdrpLdr	Lloh1048, Lloh1049
	.loh AdrpAdrp	Lloh1046, Lloh1048
	.loh AdrpLdr	Lloh1046, Lloh1047
	.loh AdrpAdrp	Lloh1044, Lloh1046
	.loh AdrpLdr	Lloh1044, Lloh1045
	.loh AdrpAdrp	Lloh1042, Lloh1044
	.loh AdrpLdr	Lloh1042, Lloh1043
	.loh AdrpAdrp	Lloh1040, Lloh1042
	.loh AdrpLdr	Lloh1040, Lloh1041
	.loh AdrpLdr	Lloh1056, Lloh1057
	.loh AdrpLdr	Lloh1064, Lloh1065
	.loh AdrpAdrp	Lloh1062, Lloh1064
	.loh AdrpLdr	Lloh1062, Lloh1063
	.loh AdrpAdrp	Lloh1060, Lloh1062
	.loh AdrpLdr	Lloh1060, Lloh1061
	.loh AdrpAdrp	Lloh1058, Lloh1060
	.loh AdrpLdr	Lloh1058, Lloh1059
	.loh AdrpLdr	Lloh1066, Lloh1067
	.loh AdrpLdr	Lloh1068, Lloh1069
	.loh AdrpLdr	Lloh1070, Lloh1071
	.loh AdrpLdr	Lloh1072, Lloh1073
	.loh AdrpLdr	Lloh1074, Lloh1075
	.loh AdrpLdr	Lloh1076, Lloh1077
	.loh AdrpLdr	Lloh1078, Lloh1079
	.loh AdrpLdr	Lloh1100, Lloh1101
	.loh AdrpAdrp	Lloh1098, Lloh1100
	.loh AdrpLdr	Lloh1098, Lloh1099
	.loh AdrpAdrp	Lloh1096, Lloh1098
	.loh AdrpLdr	Lloh1096, Lloh1097
	.loh AdrpAdrp	Lloh1094, Lloh1096
	.loh AdrpLdr	Lloh1094, Lloh1095
	.loh AdrpAdrp	Lloh1092, Lloh1094
	.loh AdrpLdr	Lloh1092, Lloh1093
	.loh AdrpAdrp	Lloh1090, Lloh1092
	.loh AdrpLdr	Lloh1090, Lloh1091
	.loh AdrpAdrp	Lloh1088, Lloh1090
	.loh AdrpLdr	Lloh1088, Lloh1089
	.loh AdrpAdrp	Lloh1086, Lloh1088
	.loh AdrpLdr	Lloh1086, Lloh1087
	.loh AdrpLdr	Lloh1084, Lloh1085
	.loh AdrpLdr	Lloh1082, Lloh1083
	.loh AdrpAdrp	Lloh1080, Lloh1082
	.loh AdrpLdr	Lloh1080, Lloh1081
	.loh AdrpLdr	Lloh1102, Lloh1103
	.loh AdrpLdr	Lloh1104, Lloh1105
	.loh AdrpLdr	Lloh1106, Lloh1107
	.loh AdrpLdr	Lloh1108, Lloh1109
	.loh AdrpLdr	Lloh1110, Lloh1111
	.loh AdrpLdr	Lloh1112, Lloh1113
	.loh AdrpLdr	Lloh1114, Lloh1115
	.loh AdrpLdr	Lloh1116, Lloh1117
	.loh AdrpLdr	Lloh1120, Lloh1121
	.loh AdrpAdrp	Lloh1118, Lloh1120
	.loh AdrpLdr	Lloh1118, Lloh1119
	.loh AdrpLdr	Lloh1124, Lloh1125
	.loh AdrpAdrp	Lloh1122, Lloh1124
	.loh AdrpLdr	Lloh1122, Lloh1123
	.loh AdrpLdr	Lloh1126, Lloh1127
	.loh AdrpLdr	Lloh1128, Lloh1129
	.loh AdrpLdr	Lloh1130, Lloh1131
	.loh AdrpLdr	Lloh1132, Lloh1133
	.loh AdrpLdr	Lloh1134, Lloh1135
	.loh AdrpLdr	Lloh1136, Lloh1137
	.loh AdrpLdr	Lloh1138, Lloh1139
	.loh AdrpLdr	Lloh1140, Lloh1141
	.loh AdrpLdr	Lloh1142, Lloh1143
	.loh AdrpLdr	Lloh1144, Lloh1145
	.loh AdrpLdr	Lloh1146, Lloh1147
	.loh AdrpLdr	Lloh1148, Lloh1149
	.loh AdrpLdr	Lloh1150, Lloh1151
	.loh AdrpLdr	Lloh1152, Lloh1153
	.loh AdrpLdr	Lloh1154, Lloh1155
	.loh AdrpAdd	Lloh1160, Lloh1161
	.loh AdrpLdr	Lloh1158, Lloh1159
	.loh AdrpAdrp	Lloh1156, Lloh1158
	.loh AdrpLdr	Lloh1156, Lloh1157
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Ltmp661-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp662-Ltmp661                ;   Call between Ltmp661 and Ltmp662
	.uleb128 Ltmp762-Lfunc_begin6           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp663-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp682-Ltmp663                ;   Call between Ltmp663 and Ltmp682
	.uleb128 Ltmp695-Lfunc_begin6           ;     jumps to Ltmp695
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp682-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp683-Ltmp682                ;   Call between Ltmp682 and Ltmp683
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp683-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp688-Ltmp683                ;   Call between Ltmp683 and Ltmp688
	.uleb128 Ltmp695-Lfunc_begin6           ;     jumps to Ltmp695
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp688-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp689-Ltmp688                ;   Call between Ltmp688 and Ltmp689
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp689-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp692-Ltmp689                ;   Call between Ltmp689 and Ltmp692
	.uleb128 Ltmp695-Lfunc_begin6           ;     jumps to Ltmp695
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp692-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp693-Ltmp692                ;   Call between Ltmp692 and Ltmp693
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp693-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp694-Ltmp693                ;   Call between Ltmp693 and Ltmp694
	.uleb128 Ltmp695-Lfunc_begin6           ;     jumps to Ltmp695
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp696-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp699-Ltmp696                ;   Call between Ltmp696 and Ltmp699
	.uleb128 Ltmp762-Lfunc_begin6           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp700-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp719-Ltmp700                ;   Call between Ltmp700 and Ltmp719
	.uleb128 Ltmp724-Lfunc_begin6           ;     jumps to Ltmp724
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp719-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp720-Ltmp719                ;   Call between Ltmp719 and Ltmp720
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp720-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp721-Ltmp720                ;   Call between Ltmp720 and Ltmp721
	.uleb128 Ltmp724-Lfunc_begin6           ;     jumps to Ltmp724
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp721-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Ltmp722-Ltmp721                ;   Call between Ltmp721 and Ltmp722
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp722-Lfunc_begin6           ; >> Call Site 14 <<
	.uleb128 Ltmp723-Ltmp722                ;   Call between Ltmp722 and Ltmp723
	.uleb128 Ltmp724-Lfunc_begin6           ;     jumps to Ltmp724
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp725-Lfunc_begin6           ; >> Call Site 15 <<
	.uleb128 Ltmp728-Ltmp725                ;   Call between Ltmp725 and Ltmp728
	.uleb128 Ltmp762-Lfunc_begin6           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp729-Lfunc_begin6           ; >> Call Site 16 <<
	.uleb128 Ltmp736-Ltmp729                ;   Call between Ltmp729 and Ltmp736
	.uleb128 Ltmp755-Lfunc_begin6           ;     jumps to Ltmp755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp736-Lfunc_begin6           ; >> Call Site 17 <<
	.uleb128 Ltmp737-Ltmp736                ;   Call between Ltmp736 and Ltmp737
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp737-Lfunc_begin6           ; >> Call Site 18 <<
	.uleb128 Ltmp752-Ltmp737                ;   Call between Ltmp737 and Ltmp752
	.uleb128 Ltmp755-Lfunc_begin6           ;     jumps to Ltmp755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp752-Lfunc_begin6           ; >> Call Site 19 <<
	.uleb128 Ltmp753-Ltmp752                ;   Call between Ltmp752 and Ltmp753
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp753-Lfunc_begin6           ; >> Call Site 20 <<
	.uleb128 Ltmp754-Ltmp753                ;   Call between Ltmp753 and Ltmp754
	.uleb128 Ltmp755-Lfunc_begin6           ;     jumps to Ltmp755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp756-Lfunc_begin6           ; >> Call Site 21 <<
	.uleb128 Ltmp761-Ltmp756                ;   Call between Ltmp756 and Ltmp761
	.uleb128 Ltmp762-Lfunc_begin6           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp763-Lfunc_begin6           ; >> Call Site 22 <<
	.uleb128 Ltmp817-Ltmp763                ;   Call between Ltmp763 and Ltmp817
	.uleb128 Ltmp818-Lfunc_begin6           ;     jumps to Ltmp818
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp817-Lfunc_begin6           ; >> Call Site 23 <<
	.uleb128 Ltmp765-Ltmp817                ;   Call between Ltmp817 and Ltmp765
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp765-Lfunc_begin6           ; >> Call Site 24 <<
	.uleb128 Ltmp812-Ltmp765                ;   Call between Ltmp765 and Ltmp812
	.uleb128 Ltmp813-Lfunc_begin6           ;     jumps to Ltmp813
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp812-Lfunc_begin6           ; >> Call Site 25 <<
	.uleb128 Ltmp767-Ltmp812                ;   Call between Ltmp812 and Ltmp767
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp767-Lfunc_begin6           ; >> Call Site 26 <<
	.uleb128 Ltmp807-Ltmp767                ;   Call between Ltmp767 and Ltmp807
	.uleb128 Ltmp808-Lfunc_begin6           ;     jumps to Ltmp808
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp807-Lfunc_begin6           ; >> Call Site 27 <<
	.uleb128 Ltmp769-Ltmp807                ;   Call between Ltmp807 and Ltmp769
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp769-Lfunc_begin6           ; >> Call Site 28 <<
	.uleb128 Ltmp802-Ltmp769                ;   Call between Ltmp769 and Ltmp802
	.uleb128 Ltmp803-Lfunc_begin6           ;     jumps to Ltmp803
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp802-Lfunc_begin6           ; >> Call Site 29 <<
	.uleb128 Ltmp771-Ltmp802                ;   Call between Ltmp802 and Ltmp771
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp771-Lfunc_begin6           ; >> Call Site 30 <<
	.uleb128 Ltmp797-Ltmp771                ;   Call between Ltmp771 and Ltmp797
	.uleb128 Ltmp798-Lfunc_begin6           ;     jumps to Ltmp798
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp797-Lfunc_begin6           ; >> Call Site 31 <<
	.uleb128 Ltmp773-Ltmp797                ;   Call between Ltmp797 and Ltmp773
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp773-Lfunc_begin6           ; >> Call Site 32 <<
	.uleb128 Ltmp776-Ltmp773                ;   Call between Ltmp773 and Ltmp776
	.uleb128 Ltmp793-Lfunc_begin6           ;     jumps to Ltmp793
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp776-Lfunc_begin6           ; >> Call Site 33 <<
	.uleb128 Ltmp777-Ltmp776                ;   Call between Ltmp776 and Ltmp777
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp777-Lfunc_begin6           ; >> Call Site 34 <<
	.uleb128 Ltmp780-Ltmp777                ;   Call between Ltmp777 and Ltmp780
	.uleb128 Ltmp793-Lfunc_begin6           ;     jumps to Ltmp793
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp780-Lfunc_begin6           ; >> Call Site 35 <<
	.uleb128 Ltmp781-Ltmp780                ;   Call between Ltmp780 and Ltmp781
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp781-Lfunc_begin6           ; >> Call Site 36 <<
	.uleb128 Ltmp784-Ltmp781                ;   Call between Ltmp781 and Ltmp784
	.uleb128 Ltmp793-Lfunc_begin6           ;     jumps to Ltmp793
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp784-Lfunc_begin6           ; >> Call Site 37 <<
	.uleb128 Ltmp785-Ltmp784                ;   Call between Ltmp784 and Ltmp785
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp785-Lfunc_begin6           ; >> Call Site 38 <<
	.uleb128 Ltmp788-Ltmp785                ;   Call between Ltmp785 and Ltmp788
	.uleb128 Ltmp793-Lfunc_begin6           ;     jumps to Ltmp793
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp788-Lfunc_begin6           ; >> Call Site 39 <<
	.uleb128 Ltmp789-Ltmp788                ;   Call between Ltmp788 and Ltmp789
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp789-Lfunc_begin6           ; >> Call Site 40 <<
	.uleb128 Ltmp792-Ltmp789                ;   Call between Ltmp789 and Ltmp792
	.uleb128 Ltmp793-Lfunc_begin6           ;     jumps to Ltmp793
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp792-Lfunc_begin6           ; >> Call Site 41 <<
	.uleb128 Ltmp819-Ltmp792                ;   Call between Ltmp792 and Ltmp819
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp819-Lfunc_begin6           ; >> Call Site 42 <<
	.uleb128 Ltmp822-Ltmp819                ;   Call between Ltmp819 and Ltmp822
	.uleb128 Ltmp823-Lfunc_begin6           ;     jumps to Ltmp823
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp822-Lfunc_begin6           ; >> Call Site 43 <<
	.uleb128 Lfunc_end6-Ltmp822             ;   Call between Ltmp822 and Lfunc_end6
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
Ltmp1069:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1069
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function esp_reset_stats
_esp_reset_stats:                       ; @esp_reset_stats
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_CACurrentMediaTime
Lloh1162:
	adrp	x8, _gLastTick@PAGE
	str	d0, [x8, _gLastTick@PAGEOFF]
Lloh1163:
	adrp	x8, _gStatStart@PAGE
	str	d0, [x8, _gStatStart@PAGEOFF]
Lloh1164:
	adrp	x8, _gStatFrames@PAGE
	str	xzr, [x8, _gStatFrames@PAGEOFF]
Lloh1165:
	adrp	x8, _gStatDrawSum@PAGE
	str	xzr, [x8, _gStatDrawSum@PAGEOFF]
Lloh1166:
	adrp	x8, _gStatRenderSum@PAGE
	str	xzr, [x8, _gStatRenderSum@PAGEOFF]
Lloh1167:
	adrp	x8, _gStatEncodeSum@PAGE
	str	xzr, [x8, _gStatEncodeSum@PAGEOFF]
Lloh1168:
	adrp	x8, _gStatXferSum@PAGE
	str	xzr, [x8, _gStatXferSum@PAGEOFF]
Lloh1169:
	adrp	x8, _gStatSendSum@PAGE
	str	xzr, [x8, _gStatSendSum@PAGEOFF]
Lloh1170:
	adrp	x8, _gFPS@PAGE
	str	xzr, [x8, _gFPS@PAGEOFF]
Lloh1171:
	adrp	x8, _gFrameMs@PAGE
	str	xzr, [x8, _gFrameMs@PAGEOFF]
Lloh1172:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh1173:
	adrp	x8, _gLoopFps@PAGE
	str	xzr, [x8, _gLoopFps@PAGEOFF]
Lloh1174:
	adrp	x8, _gRenderMs@PAGE
	str	xzr, [x8, _gRenderMs@PAGEOFF]
Lloh1175:
	adrp	x8, _gEncodeMs@PAGE
	str	xzr, [x8, _gEncodeMs@PAGEOFF]
Lloh1176:
	adrp	x8, _gXferMs@PAGE
	str	xzr, [x8, _gXferMs@PAGEOFF]
Lloh1177:
	adrp	x8, _gSendMs@PAGE
	str	xzr, [x8, _gSendMs@PAGEOFF]
Lloh1178:
	adrp	x8, _gJsFps@PAGE
	str	xzr, [x8, _gJsFps@PAGEOFF]
Lloh1179:
	adrp	x8, _gJsDrawMs@PAGE
	str	xzr, [x8, _gJsDrawMs@PAGEOFF]
Lloh1180:
	adrp	x8, _gJsN@PAGE
	str	wzr, [x8, _gJsN@PAGEOFF]
Lloh1181:
	adrp	x8, _gFrames@PAGE
	str	xzr, [x8, _gFrames@PAGEOFF]
Lloh1182:
	adrp	x8, _gSimTime@PAGE
	str	xzr, [x8, _gSimTime@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdrp	Lloh1181, Lloh1182
	.loh AdrpAdrp	Lloh1180, Lloh1181
	.loh AdrpAdrp	Lloh1179, Lloh1180
	.loh AdrpAdrp	Lloh1178, Lloh1179
	.loh AdrpAdrp	Lloh1177, Lloh1178
	.loh AdrpAdrp	Lloh1176, Lloh1177
	.loh AdrpAdrp	Lloh1175, Lloh1176
	.loh AdrpAdrp	Lloh1174, Lloh1175
	.loh AdrpAdrp	Lloh1173, Lloh1174
	.loh AdrpAdrp	Lloh1172, Lloh1173
	.loh AdrpAdrp	Lloh1171, Lloh1172
	.loh AdrpAdrp	Lloh1170, Lloh1171
	.loh AdrpAdrp	Lloh1169, Lloh1170
	.loh AdrpAdrp	Lloh1168, Lloh1169
	.loh AdrpAdrp	Lloh1167, Lloh1168
	.loh AdrpAdrp	Lloh1166, Lloh1167
	.loh AdrpAdrp	Lloh1165, Lloh1166
	.loh AdrpAdrp	Lloh1164, Lloh1165
	.loh AdrpAdrp	Lloh1163, Lloh1164
	.loh AdrpAdrp	Lloh1162, Lloh1163
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_schedule_timer
_esp_schedule_timer:                    ; @esp_schedule_timer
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
	bl	_esp_cancel_timer
Lloh1183:
	adrp	x8, _gTargetFPS@PAGE
Lloh1184:
	ldr	w21, [x8, _gTargetFPS@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1185:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh1186:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x19, LBB20_2
; %bb.1:
	cmp	w21, #5
	mov	w8, #5                          ; =0x5
	csel	w8, w21, w8, gt
	cmp	w8, #120
	mov	w9, #120                        ; =0x78
	csel	w8, w8, w9, lt
	mov	w9, #51712                      ; =0xca00
	movk	w9, #15258, lsl #16
	udiv	w20, w9, w8
	mov	x0, #0                          ; =0x0
	mov	x1, x20
	bl	_dispatch_time
	mov	x1, x0
	mov	w8, #23593                      ; =0x5c29
	movk	w8, #655, lsl #16
	umull	x8, w20, w8
	lsr	x3, x8, #32
	mov	x0, x19
	mov	x2, x20
	bl	_dispatch_source_set_timer
Lloh1187:
	adrp	x0, ___block_literal_global.508@PAGE
Lloh1188:
	add	x0, x0, ___block_literal_global.508@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_source_set_event_handler
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_dispatch_resume
	mov	x0, x19
	bl	_objc_retain
	adrp	x8, _gTimer@PAGE
	ldr	x0, [x8, _gTimer@PAGEOFF]
	str	x19, [x8, _gTimer@PAGEOFF]
	bl	_objc_release
	b	LBB20_3
LBB20_2:
Lloh1189:
	adrp	x0, l__unnamed_cfstring_.506@PAGE
Lloh1190:
	add	x0, x0, l__unnamed_cfstring_.506@PAGEOFF
	bl	_esp_set_error
LBB20_3:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1070
	brk	#0xc471
Ltmp1070:
	b	_objc_release
	.loh AdrpLdrGot	Lloh1185, Lloh1186
	.loh AdrpLdr	Lloh1183, Lloh1184
	.loh AdrpAdd	Lloh1187, Lloh1188
	.loh AdrpAdd	Lloh1189, Lloh1190
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __esp_init_defaults_block_invoke
___esp_init_defaults_block_invoke:      ; @__esp_init_defaults_block_invoke
	.cfi_startproc
; %bb.0:
	adrp	x8, _gEntities@PAGE
	ldr	w9, [x8, _gEntities@PAGEOFF]
	cmp	w9, #0
	b.gt	LBB21_2
; %bb.1:
	mov	w9, #50                         ; =0x32
	str	w9, [x8, _gEntities@PAGEOFF]
LBB21_2:
	adrp	x8, _gTargetFPS@PAGE
	ldr	w9, [x8, _gTargetFPS@PAGEOFF]
	cmp	w9, #0
	b.gt	LBB21_4
; %bb.3:
	mov	w9, #60                         ; =0x3c
	str	w9, [x8, _gTargetFPS@PAGEOFF]
LBB21_4:
	adrp	x8, _gRequestedMode@PAGE
	ldr	x0, [x8, _gRequestedMode@PAGEOFF]
	cbnz	x0, LBB21_6
; %bb.5:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh1191:
	adrp	x9, l__unnamed_cfstring_.54@PAGE
Lloh1192:
	add	x9, x9, l__unnamed_cfstring_.54@PAGEOFF
	str	x9, [x8, _gRequestedMode@PAGEOFF]
	bl	_objc_release
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
LBB21_6:
	adrp	x8, _gImageScale@PAGE
	ldr	d0, [x8, _gImageScale@PAGEOFF]
	fcmp	d0, #0.0
	b.hi	LBB21_8
; %bb.7:
	mov	x9, #4607182418800017408        ; =0x3ff0000000000000
	str	x9, [x8, _gImageScale@PAGEOFF]
LBB21_8:
	adrp	x8, _gShowStats@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gShowStats@PAGEOFF]
	ret
	.loh AdrpAdd	Lloh1191, Lloh1192
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_cancel_timer
_esp_cancel_timer:                      ; @esp_cancel_timer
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
	adrp	x19, _gTimer@PAGE
	ldr	x0, [x19, _gTimer@PAGEOFF]
	cbz	x0, LBB22_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gTimer@PAGEOFF]
	str	xzr, [x19, _gTimer@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1071
	brk	#0xc471
Ltmp1071:
	b	_objc_release
LBB22_2:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_set_error
_esp_set_error:                         ; @esp_set_error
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
Lloh1193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.301@PAGE
Lloh1194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.301@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh1195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1196:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB23_2
; %bb.1:
	str	x19, [sp]
Lloh1197:
	adrp	x0, l__unnamed_cfstring_.304@PAGE
Lloh1198:
	add	x0, x0, l__unnamed_cfstring_.304@PAGEOFF
	bl	_rl_log
LBB23_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1072
	brk	#0xc471
Ltmp1072:
	b	_objc_release
	.loh AdrpLdr	Lloh1195, Lloh1196
	.loh AdrpLdr	Lloh1193, Lloh1194
	.loh AdrpAdd	Lloh1197, Lloh1198
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_layer_hp_view
_esp_layer_hp_view:                     ; @esp_layer_hp_view
	.cfi_startproc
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
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	bl	_objc_retain
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x20
	bl	_objc_retain
Lloh1199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.486@PAGE
Lloh1200:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.486@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cmp	w21, w0
	b.lt	LBB24_3
; %bb.1:
Lloh1201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh1202:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
	str	x8, [sp]                        ; 8-byte Folded Spill
Lloh1203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh1204:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
Lloh1205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.352@PAGE
Lloh1206:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.352@PAGEOFF]
Lloh1207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh1208:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
Lloh1209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1210:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Lloh1211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.364@PAGE
Lloh1212:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.364@PAGEOFF]
Lloh1213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh1214:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
LBB24_2:                                ; =>This Inner Loop Header: Depth=1
Lloh1215:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.492@PAGE
Lloh1216:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.492@PAGEOFF]
	bl	_objc_alloc
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d2, #1.00000000
	fmov	d3, #1.00000000
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x22, x21
	mov	x21, x0
	mov	x1, x24
	ldr	x2, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x27
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh1217:
	adrp	x8, _gRoot@PAGE
Lloh1218:
	ldr	x0, [x8, _gRoot@PAGEOFF]
	mov	x1, x28
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	mov	x21, x22
	bl	_objc_release
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cmp	w21, w0
	b.ge	LBB24_2
LBB24_3:
	sxtw	x2, w21
Lloh1219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.488@PAGE
Lloh1220:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1073
	brk	#0xc471
Ltmp1073:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh1199, Lloh1200
	.loh AdrpLdr	Lloh1213, Lloh1214
	.loh AdrpAdrp	Lloh1211, Lloh1213
	.loh AdrpLdr	Lloh1211, Lloh1212
	.loh AdrpAdrp	Lloh1209, Lloh1211
	.loh AdrpLdr	Lloh1209, Lloh1210
	.loh AdrpAdrp	Lloh1207, Lloh1209
	.loh AdrpLdr	Lloh1207, Lloh1208
	.loh AdrpAdrp	Lloh1205, Lloh1207
	.loh AdrpLdr	Lloh1205, Lloh1206
	.loh AdrpAdrp	Lloh1203, Lloh1205
	.loh AdrpLdr	Lloh1203, Lloh1204
	.loh AdrpLdr	Lloh1201, Lloh1202
	.loh AdrpLdr	Lloh1217, Lloh1218
	.loh AdrpLdr	Lloh1215, Lloh1216
	.loh AdrpLdr	Lloh1219, Lloh1220
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __esp_schedule_timer_block_invoke
lCPI25_0:
	.quad	0x3f40624dd2f1a9fc              ; double 5.0000000000000001E-4
lCPI25_1:
	.quad	0x4078a00000000000              ; double 394
lCPI25_2:
	.quad	0x408a600000000000              ; double 844
lCPI25_3:
	.quad	0x3feccccccccccccd              ; double 0.90000000000000002
lCPI25_4:
	.quad	0x3fe6666666666666              ; double 0.69999999999999996
lCPI25_5:
	.quad	0x4051800000000000              ; double 70
lCPI25_6:
	.quad	0x3fc3333333333333              ; double 0.14999999999999999
lCPI25_7:
	.quad	0x408b500000000000              ; double 874
lCPI25_8:
	.quad	0x3fa70a3d70a3d70a              ; double 0.044999999999999998
lCPI25_9:
	.quad	0x3fe3333333333333              ; double 0.59999999999999998
lCPI25_10:
	.quad	0x408f380000000000              ; double 999
lCPI25_11:
	.quad	0x408f400000000000              ; double 1000
lCPI25_12:
	.quad	0x3fdccccccccccccd              ; double 0.45000000000000001
lCPI25_13:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI25_14:
	.quad	0x3fd147ae147ae148              ; double 0.27000000000000002
lCPI25_15:
	.quad	0x3fcd70a3d70a3d71              ; double 0.23000000000000001
lCPI25_16:
	.quad	0x3feae147ae147ae1              ; double 0.83999999999999997
lCPI25_17:
	.quad	0x3fa47ae147ae147b              ; double 0.040000000000000001
lCPI25_18:
	.quad	0x3fc851eb851eb852              ; double 0.19
lCPI25_19:
	.quad	0x3fea3d70a3d70a3d              ; double 0.81999999999999995
lCPI25_20:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
lCPI25_21:
	.quad	0x4074a00000000000              ; double 330
lCPI25_22:
	.quad	0x4050800000000000              ; double 66
lCPI25_23:
	.quad	0x3fe000d1b71758e2              ; double 0.50009999999999999
lCPI25_24:
	.quad	0x4060400000000000              ; double 130
lCPI25_25:
	.quad	0x3f50624dd2f1a9fc              ; double 0.001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
___esp_schedule_timer_block_invoke:     ; @__esp_schedule_timer_block_invoke
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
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
	sub	sp, sp, #400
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
Lloh1221:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1222:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1223:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gRunning@PAGE
	ldrb	w8, [x8, _gRunning@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB25_145
; %bb.1:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh1224:
	adrp	x8, _gMode@PAGE
Lloh1225:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh1226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh1227:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh1228:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1229:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x28
	bl	_objc_msgSend
	adrp	x19, _gCanvasTitleSeen@PAGE
	str	x28, [sp, #104]                 ; 8-byte Folded Spill
	cbz	w0, LBB25_11
; %bb.2:
	ldrb	w8, [x19, _gCanvasTitleSeen@PAGEOFF]
	tbnz	w8, #0, LBB25_11
; %bb.3:
Lloh1230:
	adrp	x8, _gCanvasStartTime@PAGE
Lloh1231:
	ldr	d0, [x8, _gCanvasStartTime@PAGEOFF]
	fsub	d0, d8, d0
	fmov	d1, #6.00000000
	fcmp	d0, d1
	b.le	LBB25_11
; %bb.4:
Lloh1232:
	adrp	x20, l__unnamed_cfstring_.520@PAGE
Lloh1233:
	add	x20, x20, l__unnamed_cfstring_.520@PAGEOFF
	str	x20, [sp]
Lloh1234:
	adrp	x0, l__unnamed_cfstring_.523@PAGE
Lloh1235:
	add	x0, x0, l__unnamed_cfstring_.523@PAGEOFF
	bl	_rl_log
	bl	_esp_mode_cleanup
	adrp	x21, _gCanvasError@PAGE
	ldr	x0, [x21, _gCanvasError@PAGEOFF]
	str	x20, [x21, _gCanvasError@PAGEOFF]
	bl	_objc_release
	adrp	x22, _gFallbackNote@PAGE
	ldr	x0, [x22, _gFallbackNote@PAGEOFF]
	str	xzr, [x22, _gFallbackNote@PAGEOFF]
	bl	_objc_release
Ltmp824:
Lloh1236:
	adrp	x0, l__unnamed_cfstring_.59@PAGE
Lloh1237:
	add	x0, x0, l__unnamed_cfstring_.59@PAGEOFF
	add	x1, sp, #224
	bl	_esp_mode_start
Ltmp825:
; %bb.5:
	tbz	w0, #0, LBB25_9
; %bb.6:
	ldr	x0, [x21, _gCanvasError@PAGEOFF]
	str	x20, [x21, _gCanvasError@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x22, _gFallbackNote@PAGEOFF]
	str	x20, [x22, _gFallbackNote@PAGEOFF]
	bl	_objc_release
Lloh1238:
	adrp	x8, _gMode@PAGE
Lloh1239:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh1240:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1241:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	ldr	x28, [sp, #104]                 ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
	cbz	w0, LBB25_8
; %bb.7:
	bl	_esp_layers_apply_count
LBB25_8:
	bl	_esp_reset_stats
	str	x20, [sp]
Lloh1242:
	adrp	x0, l__unnamed_cfstring_.529@PAGE
Lloh1243:
	add	x0, x0, l__unnamed_cfstring_.529@PAGEOFF
	bl	_rl_log
	b	LBB25_10
LBB25_9:
Lloh1244:
	adrp	x0, l__unnamed_cfstring_.526@PAGE
Lloh1245:
	add	x0, x0, l__unnamed_cfstring_.526@PAGEOFF
	bl	_esp_set_error
	ldr	x28, [sp, #104]                 ; 8-byte Folded Reload
LBB25_10:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
LBB25_11:
Lloh1246:
	adrp	x8, _gLastTick@PAGE
	ldr	d0, [x8, _gLastTick@PAGEOFF]
	fsub	d0, d8, d0
	str	d8, [sp, #88]                   ; 8-byte Folded Spill
	str	d8, [x8, _gLastTick@PAGEOFF]
Lloh1247:
	adrp	x8, lCPI25_0@PAGE
Lloh1248:
	ldr	d1, [x8, lCPI25_0@PAGEOFF]
	fcmp	d0, d1
	b.hi	LBB25_13
; %bb.12:
Lloh1249:
	adrp	x8, _gTargetFPS@PAGE
Lloh1250:
	ldr	w8, [x8, _gTargetFPS@PAGEOFF]
	cmp	w8, #0
	mov	w9, #60                         ; =0x3c
	csel	w8, w8, w9, gt
	scvtf	d0, w8
	fmov	d1, #1.00000000
	fdiv	d0, d1, d0
LBB25_13:
	fmov	d1, #0.25000000
	fcmp	d0, d1
	fcsel	d8, d1, d0, gt
	adrp	x20, _gBounds.2@PAGE
	ldr	d1, [x20, _gBounds.2@PAGEOFF]
Lloh1251:
	adrp	x8, _gBounds.3@PAGE
Lloh1252:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Lloh1253:
	adrp	x8, _gSimTime@PAGE
	ldr	d2, [x8, _gSimTime@PAGEOFF]
	fadd	d2, d8, d2
	str	d2, [x8, _gSimTime@PAGEOFF]
Lloh1254:
	adrp	x8, _gEntities@PAGE
Lloh1255:
	ldr	w21, [x8, _gEntities@PAGEOFF]
	cmp	w21, #1
	b.lt	LBB25_29
; %bb.14:
	mov	x22, #0                         ; =0x0
	fmov	d2, #-8.00000000
	fadd	d2, d1, d2
	fmov	d3, #1.00000000
	fcmp	d1, d3
Lloh1256:
	adrp	x8, lCPI25_1@PAGE
Lloh1257:
	ldr	d1, [x8, lCPI25_1@PAGEOFF]
	fcsel	d10, d2, d1, gt
	fmov	d1, #-30.00000000
	fadd	d1, d0, d1
	fcmp	d0, d3
Lloh1258:
	adrp	x8, lCPI25_2@PAGE
Lloh1259:
	ldr	d0, [x8, lCPI25_2@PAGEOFF]
	fcsel	d11, d1, d0, gt
Lloh1260:
	adrp	x23, _gEnts@PAGE+32
Lloh1261:
	add	x23, x23, _gEnts@PAGEOFF+32
Lloh1262:
	adrp	x8, lCPI25_3@PAGE
Lloh1263:
	ldr	d12, [x8, lCPI25_3@PAGEOFF]
Lloh1264:
	adrp	x8, lCPI25_4@PAGE
Lloh1265:
	ldr	d0, [x8, lCPI25_4@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
	mov	x24, #4620693217682128896       ; =0x4020000000000000
Lloh1266:
	adrp	x8, lCPI25_5@PAGE
Lloh1267:
	ldr	d14, [x8, lCPI25_5@PAGEOFF]
	mov	x25, #140737488355328           ; =0x800000000000
	movk	x25, #16465, lsl #48
Lloh1268:
	adrp	x8, lCPI25_6@PAGE
Lloh1269:
	ldr	d15, [x8, lCPI25_6@PAGEOFF]
	mov	x26, #3689348814741910323       ; =0x3333333333333333
	movk	x26, #16323, lsl #48
	mov	x27, #4607182418800017408       ; =0x3ff0000000000000
LBB25_15:                               ; =>This Inner Loop Header: Depth=1
	ldr	d0, [x23, #32]
	fadd	d9, d8, d0
	str	d9, [x23, #32]
	ucvtf	d0, w22
	fmul	d0, d0, d12
	ldr	d1, [sp, #216]                  ; 8-byte Folded Reload
	fmadd	d0, d9, d1, d0
	bl	_sin
	fmov	d1, #14.00000000
	fmul	d13, d0, d1
	ucvtf	d0, w22, #1
	fmadd	d0, d9, d12, d0
	bl	_cos
	fmov	d1, #10.00000000
	fmul	d1, d0, d1
	ldp	d2, d0, [x23]
	fadd	d3, d2, d13
	ldp	d4, d5, [x23, #-32]
	fmadd	d3, d3, d8, d4
	fadd	d1, d1, d0
	fmadd	d1, d1, d8, d5
	stp	d3, d1, [x23, #-32]
	fmov	d4, #8.00000000
	fcmp	d3, d4
	b.pl	LBB25_17
; %bb.16:                               ;   in Loop: Header=BB25_15 Depth=1
	stur	x24, [x23, #-32]
	fabs	d2, d2
	str	d2, [x23]
	fmov	d3, #8.00000000
LBB25_17:                               ;   in Loop: Header=BB25_15 Depth=1
	ldur	d4, [x23, #-16]
	fadd	d3, d3, d4
	fcmp	d3, d10
	b.le	LBB25_19
; %bb.18:                               ;   in Loop: Header=BB25_15 Depth=1
	fsub	d3, d10, d4
	stur	d3, [x23, #-32]
	fabs	d2, d2
	fneg	d2, d2
	str	d2, [x23]
LBB25_19:                               ;   in Loop: Header=BB25_15 Depth=1
	fcmp	d1, d14
	b.pl	LBB25_21
; %bb.20:                               ;   in Loop: Header=BB25_15 Depth=1
	stur	x25, [x23, #-24]
	fabs	d0, d0
	str	d0, [x23, #8]
	mov.16b	v1, v14
LBB25_21:                               ;   in Loop: Header=BB25_15 Depth=1
	ldur	d2, [x23, #-8]
	fadd	d1, d1, d2
	fcmp	d1, d11
	b.le	LBB25_23
; %bb.22:                               ;   in Loop: Header=BB25_15 Depth=1
	fsub	d1, d11, d2
	stur	d1, [x23, #-24]
	fabs	d0, d0
	fneg	d0, d0
	str	d0, [x23, #8]
LBB25_23:                               ;   in Loop: Header=BB25_15 Depth=1
	ldp	d1, d0, [x23, #16]
	fmadd	d1, d0, d8, d1
	str	d1, [x23, #16]
	fcmp	d1, d15
	b.pl	LBB25_25
; %bb.24:                               ;   in Loop: Header=BB25_15 Depth=1
	str	x26, [x23, #16]
	fabs	d0, d0
	b	LBB25_27
LBB25_25:                               ;   in Loop: Header=BB25_15 Depth=1
	fmov	d2, #1.00000000
	fcmp	d1, d2
	b.le	LBB25_28
; %bb.26:                               ;   in Loop: Header=BB25_15 Depth=1
	str	x27, [x23, #16]
	fabs	d0, d0
	fneg	d0, d0
LBB25_27:                               ;   in Loop: Header=BB25_15 Depth=1
	str	d0, [x23, #24]
LBB25_28:                               ;   in Loop: Header=BB25_15 Depth=1
	add	x22, x22, #1
	add	x23, x23, #88
	cmp	x21, x22
	b.ne	LBB25_15
LBB25_29:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh1270:
	adrp	x8, _gMode@PAGE
Lloh1271:
	ldr	x8, [x8, _gMode@PAGEOFF]
Lloh1272:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh1273:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x21, x9, x8, eq
	mov	x0, x21
	bl	_objc_retain
Lloh1274:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1275:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x0, x21
	mov	x1, x28
	bl	_objc_msgSend
	str	x21, [sp, #96]                  ; 8-byte Folded Spill
	str	d8, [sp, #80]                   ; 8-byte Folded Spill
	cbz	w0, LBB25_55
; %bb.30:
Lloh1276:
	adrp	x8, _gRoot@PAGE
Lloh1277:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	movi.2d	v12, #0000000000000000
	cbz	x8, LBB25_106
; %bb.31:
Lloh1278:
	adrp	x8, _gEntities@PAGE
Lloh1279:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB25_106
; %bb.32:
	mov	x22, #0                         ; =0x0
Lloh1280:
	adrp	x8, _gBounds.3@PAGE
Lloh1281:
	ldr	d1, [x8, _gBounds.3@PAGEOFF]
	ldr	d0, [x20, _gBounds.2@PAGEOFF]
Lloh1282:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.488@PAGE
Lloh1283:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Lloh1284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh1285:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
Lloh1286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.532@PAGE
Lloh1287:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.532@PAGEOFF]
	stp	x8, x9, [sp, #208]              ; 16-byte Folded Spill
	fmov	d9, #0.50000000
	fmul	d0, d0, d9
	stp	d0, d1, [sp, #192]              ; 16-byte Folded Spill
Lloh1288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.534@PAGE
Lloh1289:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.534@PAGEOFF]
Lloh1290:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.536@PAGE
Lloh1291:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.536@PAGEOFF]
	stp	x8, x9, [sp, #176]              ; 16-byte Folded Spill
Lloh1292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.538@PAGE
Lloh1293:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.538@PAGEOFF]
Lloh1294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.540@PAGE
Lloh1295:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.540@PAGEOFF]
	stp	x8, x9, [sp, #160]              ; 16-byte Folded Spill
Lloh1296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh1297:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Lloh1298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.484@PAGE
Lloh1299:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.350@PAGE
Lloh1300:
	adrp	x24, _gEnts@PAGE
Lloh1301:
	add	x24, x24, _gEnts@PAGEOFF
Lloh1302:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.484@PAGEOFF]
	stp	x8, x10, [sp, #120]             ; 16-byte Folded Spill
	fmov	d14, #1.00000000
Lloh1303:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.350@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh1304:
	adrp	x8, lCPI25_7@PAGE
Lloh1305:
	adrp	x9, lCPI25_8@PAGE
Lloh1306:
	ldr	d0, [x8, lCPI25_7@PAGEOFF]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
Lloh1307:
	ldr	d0, [x9, lCPI25_8@PAGEOFF]
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
Lloh1308:
	adrp	x8, lCPI25_9@PAGE
Lloh1309:
	ldr	d13, [x8, lCPI25_9@PAGEOFF]
Lloh1310:
	adrp	x8, lCPI25_10@PAGE
Lloh1311:
	ldr	d10, [x8, lCPI25_10@PAGEOFF]
Lloh1312:
	adrp	x8, lCPI25_24@PAGE
Lloh1313:
	ldr	d12, [x8, lCPI25_24@PAGEOFF]
	fmov	d11, #-7.00000000
	str	x19, [sp, #136]                 ; 8-byte Folded Spill
LBB25_33:                               ; =>This Inner Loop Header: Depth=1
Lloh1314:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1315:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp920:
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp921:
; %bb.34:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x20, x0
Lloh1316:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1317:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp923:
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp924:
; %bb.35:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x21, x0
Lloh1318:
	adrp	x8, _gLayerNames@PAGE
Lloh1319:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp926:
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp927:
; %bb.36:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x25, x0
Lloh1320:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1321:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Ltmp929:
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp930:
; %bb.37:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x26, x0
Lloh1322:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1323:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Ltmp932:
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp933:
; %bb.38:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x27, x0
	ldp	d0, d1, [x24]
	ldp	d2, d3, [x24, #16]
Ltmp934:
	mov	x0, x20
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp935:
; %bb.39:                               ;   in Loop: Header=BB25_33 Depth=1
Lloh1324:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.530@PAGE
Lloh1325:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.530@PAGEOFF]
Ltmp937:
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp938:
; %bb.40:                               ;   in Loop: Header=BB25_33 Depth=1
Ltmp939:
	mov	x28, x0
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	ldp	d0, d1, [sp, #192]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp940:
; %bb.41:                               ;   in Loop: Header=BB25_33 Depth=1
	ldp	d0, d1, [x24, #16]
	fmul	d0, d0, d9
	ldp	d2, d3, [x24]
	fadd	d0, d2, d0
	fadd	d1, d3, d1
Ltmp941:
	mov	x0, x28
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp942:
; %bb.42:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x0, x28
	bl	_objc_retainAutorelease
Ltmp943:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp944:
; %bb.43:                               ;   in Loop: Header=BB25_33 Depth=1
Ltmp945:
	mov	x2, x0
	mov	x0, x21
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp946:
; %bb.44:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	w8, w22
	mov	w9, #52429                      ; =0xcccd
	movk	w9, #52428, lsl #16
	umull	x8, w8, w9
	lsr	x8, x8, #34
	add	w8, w8, w8, lsl #2
	neg	w8, w8
Lloh1326:
	adrp	x9, _gBounds.3@PAGE
Lloh1327:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	fcmp	d0, d14
	ldp	d3, d1, [sp, #144]              ; 16-byte Folded Reload
	fcsel	d0, d0, d1, gt
	ldr	d8, [x24, #8]
	fsub	d0, d0, d8
	add	w8, w22, w8
	ucvtf	d1, w8
	fmov	d2, #4.00000000
	fmadd	d0, d0, d3, d2
	fmov	d2, #2.00000000
	fmadd	d15, d1, d2, d0
	ldr	d0, [x24, #64]
	ucvtf	d1, w22
	fmadd	d0, d0, d13, d1
	bl	_sin
	fmov	d1, #1.50000000
	fmadd	d0, d0, d1, d15
	fcmp	d0, d14
	fcsel	d0, d14, d0, mi
	fcmp	d0, d10
	fcsel	d15, d10, d0, gt
	ldr	d0, [x24]
	fmov	d1, #-17.00000000
	fadd	d1, d8, d1
Ltmp948:
	fmov	d3, #14.00000000
	mov	x0, x25
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	mov.16b	v2, v12
	bl	_objc_msgSend
Ltmp949:
; %bb.45:                               ;   in Loop: Header=BB25_33 Depth=1
	fcvtzs	w23, d15
	ldr	w8, [x24, #80]
	cmp	w8, w23
	b.eq	LBB25_49
; %bb.46:                               ;   in Loop: Header=BB25_33 Depth=1
Lloh1328:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1329:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	add	x8, x22, #1
Ltmp950:
	stp	x8, x23, [sp]
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
Lloh1330:
	adrp	x2, l__unnamed_cfstring_.543@PAGE
Lloh1331:
	add	x2, x2, l__unnamed_cfstring_.543@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp951:
; %bb.47:                               ;   in Loop: Header=BB25_33 Depth=1
Ltmp952:
	mov	x19, x0
	mov	x0, x25
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp953:
; %bb.48:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x0, x19
	bl	_objc_release
	str	w23, [x24, #80]
LBB25_49:                               ;   in Loop: Header=BB25_33 Depth=1
	ldp	d0, d1, [x24]
	fadd	d1, d1, d11
	ldr	d2, [x24, #16]
Ltmp954:
	fmov	d3, #4.00000000
	mov	x0, x26
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp955:
; %bb.50:                               ;   in Loop: Header=BB25_33 Depth=1
	ldp	d0, d1, [x24]
	fadd	d1, d1, d11
	ldr	d2, [x24, #16]
	ldr	d3, [x24, #48]
	fmul	d2, d2, d3
Ltmp956:
	fmov	d3, #4.00000000
	mov	x0, x27
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp957:
; %bb.51:                               ;   in Loop: Header=BB25_33 Depth=1
	ldr	d0, [x24, #48]
	fmov	d1, #0.25000000
	fcmp	d0, d1
	cset	w8, gt
	fcmp	d0, d9
	mov	w9, #2                          ; =0x2
	csel	w8, w9, w8, gt
	ldr	w9, [x24, #76]
	cmp	w8, w9
	b.eq	LBB25_53
; %bb.52:                               ;   in Loop: Header=BB25_33 Depth=1
	str	w8, [x24, #76]
	fcmp	d0, d1
Lloh1332:
	adrp	x8, _gHpMidColor@PAGE
Lloh1333:
	add	x8, x8, _gHpMidColor@PAGEOFF
Lloh1334:
	adrp	x9, _gHpBadColor@PAGE
Lloh1335:
	add	x9, x9, _gHpBadColor@PAGEOFF
	csel	x8, x8, x9, gt
	fcmp	d0, d9
Lloh1336:
	adrp	x9, _gHpGoodColor@PAGE
Lloh1337:
	add	x9, x9, _gHpGoodColor@PAGEOFF
	csel	x8, x9, x8, gt
	ldr	x2, [x8]
Ltmp959:
	mov	x0, x27
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp960:
LBB25_53:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	add	x22, x22, #1
Lloh1338:
	adrp	x8, _gEntities@PAGE
Lloh1339:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	add	x24, x24, #88
	cmp	x22, x8
	ldr	x19, [sp, #136]                 ; 8-byte Folded Reload
	b.lt	LBB25_33
LBB25_54:
	movi.2d	v8, #0000000000000000
	movi.2d	v11, #0000000000000000
	movi.2d	v10, #0000000000000000
	b	LBB25_104
LBB25_55:
Lloh1340:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1341:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	mov	x0, x21
	mov	x1, x28
	bl	_objc_msgSend
	cbz	w0, LBB25_90
; %bb.56:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	ldr	d9, [x20, _gBounds.2@PAGEOFF]
	movi.2d	v12, #0000000000000000
	fmov	d0, #1.00000000
	fcmp	d9, d0
	b.mi	LBB25_106
; %bb.57:
Lloh1342:
	adrp	x8, _gBounds.3@PAGE
Lloh1343:
	ldr	d11, [x8, _gBounds.3@PAGEOFF]
	fcmp	d11, d0
	b.mi	LBB25_106
; %bb.58:
Lloh1344:
	adrp	x8, _gImageScale@PAGE
Lloh1345:
	ldr	d2, [x8, _gImageScale@PAGEOFF]
	mov.16b	v0, v9
	mov.16b	v1, v11
	mov	w0, #0                          ; =0x0
	bl	_UIGraphicsBeginImageContextWithOptions
	bl	_UIGraphicsGetCurrentContext
	cbz	x0, LBB25_105
; %bb.59:
	mov	x21, x0
	str	d8, [sp, #136]                  ; 8-byte Folded Spill
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetShouldAntialias
	mov	x0, x21
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetAllowsAntialiasing
Lloh1346:
	adrp	x8, _gEntities@PAGE
Lloh1347:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	adrp	x19, lCPI25_20@PAGE
	cmp	w8, #1
	b.lt	LBB25_80
; %bb.60:
	mov	x20, #0                         ; =0x0
	fmov	d0, #0.50000000
Lloh1348:
	adrp	x26, _gEnts@PAGE
Lloh1349:
	add	x26, x26, _gEnts@PAGEOFF
	fmul	d0, d9, d0
	str	d0, [sp, #208]                  ; 8-byte Folded Spill
Lloh1350:
	adrp	x8, lCPI25_12@PAGE
Lloh1351:
	ldr	d0, [x8, lCPI25_12@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
Lloh1352:
	adrp	x27, _kEspPalette@PAGE
Lloh1353:
	add	x27, x27, _kEspPalette@PAGEOFF
Lloh1354:
	adrp	x8, lCPI25_13@PAGE
Lloh1355:
	ldr	d0, [x8, lCPI25_13@PAGEOFF]
	str	d0, [sp, #200]                  ; 8-byte Folded Spill
Lloh1356:
	adrp	x8, lCPI25_18@PAGE
Lloh1357:
	ldr	d0, [x8, lCPI25_18@PAGEOFF]
	str	d0, [sp, #192]                  ; 8-byte Folded Spill
	mov	w28, #24                        ; =0x18
	fmov	d15, #1.00000000
	fmov	d10, #-7.00000000
Lloh1358:
	adrp	x8, lCPI25_19@PAGE
Lloh1359:
	ldr	d0, [x8, lCPI25_19@PAGEOFF]
	str	d0, [sp, #184]                  ; 8-byte Folded Spill
	ldr	d0, [x19, lCPI25_20@PAGEOFF]
	str	d0, [sp, #176]                  ; 8-byte Folded Spill
Lloh1360:
	adrp	x8, lCPI25_7@PAGE
Lloh1361:
	ldr	d9, [x8, lCPI25_7@PAGEOFF]
Lloh1362:
	adrp	x8, lCPI25_8@PAGE
Lloh1363:
	ldr	d8, [x8, lCPI25_8@PAGEOFF]
Lloh1364:
	adrp	x8, lCPI25_9@PAGE
Lloh1365:
	ldr	d12, [x8, lCPI25_9@PAGEOFF]
Lloh1366:
	adrp	x8, lCPI25_10@PAGE
Lloh1367:
	ldr	d13, [x8, lCPI25_10@PAGEOFF]
Lloh1368:
	adrp	x8, lCPI25_16@PAGE
Lloh1369:
	ldr	d0, [x8, lCPI25_16@PAGEOFF]
	str	d0, [sp, #168]                  ; 8-byte Folded Spill
Lloh1370:
	adrp	x8, lCPI25_17@PAGE
Lloh1371:
	ldr	d0, [x8, lCPI25_17@PAGEOFF]
	str	d0, [sp, #160]                  ; 8-byte Folded Spill
Lloh1372:
	adrp	x8, lCPI25_14@PAGE
Lloh1373:
	ldr	d0, [x8, lCPI25_14@PAGEOFF]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
Lloh1374:
	adrp	x8, lCPI25_15@PAGE
Lloh1375:
	ldr	d0, [x8, lCPI25_15@PAGEOFF]
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
Lloh1376:
	adrp	x19, l_.str.547@PAGE
Lloh1377:
	add	x19, x19, l_.str.547@PAGEOFF
LBB25_61:                               ; =>This Inner Loop Header: Depth=1
	ldrsw	x8, [x26, #72]
	mov	w9, #43691                      ; =0xaaab
	movk	w9, #10922, lsl #16
	smull	x9, w8, w9
	lsr	x10, x9, #63
	lsr	x9, x9, #32
	add	w9, w9, w10
	mov	w10, #6                         ; =0x6
	msub	w8, w9, w10, w8
	smull	x8, w8, w28
	add	x25, x27, x8
Ltmp836:
	fmov	d0, #1.00000000
	fmov	d1, #1.00000000
	fmov	d2, #1.00000000
	mov	x0, x21
	ldr	d3, [sp, #216]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBStrokeColor
Ltmp837:
; %bb.62:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp838:
	fmov	d0, #1.00000000
	mov	x0, x21
	bl	_CGContextSetLineWidth
Ltmp839:
; %bb.63:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp840:
	mov	x0, x21
	ldr	d0, [sp, #208]                  ; 8-byte Folded Reload
	mov.16b	v1, v11
	bl	_CGContextMoveToPoint
Ltmp841:
; %bb.64:                               ;   in Loop: Header=BB25_61 Depth=1
	ldr	d0, [x26]
	mov	x23, x26
	ldr	d1, [x23, #16]!
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	mov	x22, x26
	ldr	d1, [x22, #8]!
	mov	x24, x26
	ldr	d2, [x24, #24]!
	fadd	d1, d1, d2
Ltmp842:
	mov	x0, x21
	bl	_CGContextAddLineToPoint
Ltmp843:
; %bb.65:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp844:
	mov	x0, x21
	bl	_CGContextStrokePath
Ltmp845:
; %bb.66:                               ;   in Loop: Header=BB25_61 Depth=1
	ldp	d0, d1, [x25]
	ldr	d2, [x25, #16]
Ltmp846:
	fmov	d3, #1.00000000
	mov	x0, x21
	bl	_CGContextSetRGBStrokeColor
Ltmp847:
; %bb.67:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp848:
	fmov	d0, #1.50000000
	mov	x0, x21
	bl	_CGContextSetLineWidth
Ltmp849:
; %bb.68:                               ;   in Loop: Header=BB25_61 Depth=1
	ldr	d0, [x26]
	ldr	d1, [x22]
	ldr	d2, [x23]
	ldr	d3, [x24]
Ltmp850:
	mov	x0, x21
	bl	_CGContextStrokeRect
Ltmp851:
; %bb.69:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp852:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	mov	x0, x21
	ldr	d3, [sp, #200]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp853:
; %bb.70:                               ;   in Loop: Header=BB25_61 Depth=1
	ldr	d0, [x26]
	ldr	d1, [x22]
	fadd	d1, d1, d10
	ldr	d2, [x23]
Ltmp854:
	fmov	d3, #4.00000000
	mov	x0, x21
	bl	_CGContextFillRect
Ltmp855:
; %bb.71:                               ;   in Loop: Header=BB25_61 Depth=1
	ldr	d0, [x26, #48]
	fcmp	d0, #0.0
	movi.2d	v1, #0000000000000000
	fcsel	d0, d1, d0, mi
	fcmp	d0, d15
	fcsel	d14, d15, d0, gt
	fmov	d0, #0.50000000
	fcmp	d14, d0
	b.le	LBB25_73
; %bb.72:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp860:
	fmov	d3, #1.00000000
	mov	x0, x21
	ldp	d1, d0, [sp, #184]              ; 16-byte Folded Reload
	ldr	d2, [sp, #176]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp861:
	b	LBB25_76
LBB25_73:                               ;   in Loop: Header=BB25_61 Depth=1
	fmov	d0, #0.25000000
	fcmp	d14, d0
	b.le	LBB25_75
; %bb.74:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp858:
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	mov	x0, x21
	ldp	d2, d1, [sp, #160]              ; 16-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp859:
	b	LBB25_76
LBB25_75:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp856:
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	mov	x0, x21
	ldp	d2, d1, [sp, #144]              ; 16-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp857:
LBB25_76:                               ;   in Loop: Header=BB25_61 Depth=1
	ldr	d0, [x26]
	mov	x22, x26
	ldr	d1, [x22, #8]!
	fadd	d1, d1, d10
	ldr	d2, [x26, #16]
	fmul	d2, d14, d2
Ltmp862:
	fmov	d3, #4.00000000
	mov	x0, x21
	bl	_CGContextFillRect
Ltmp863:
; %bb.77:                               ;   in Loop: Header=BB25_61 Depth=1
	mov	w8, w20
	mov	w9, #52429                      ; =0xcccd
	movk	w9, #52428, lsl #16
	umull	x8, w8, w9
	lsr	x8, x8, #34
	add	w8, w8, w8, lsl #2
	neg	w8, w8
	add	x23, x20, #1
Lloh1378:
	adrp	x9, _gBounds.3@PAGE
Lloh1379:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	fcmp	d0, d15
	fcsel	d0, d0, d9, gt
	ldr	d1, [x22]
	fsub	d0, d0, d1
	add	w8, w20, w8
	ucvtf	d1, w8
	fmov	d2, #4.00000000
	fmadd	d0, d0, d8, d2
	fmov	d2, #2.00000000
	fmadd	d14, d1, d2, d0
	ldr	d0, [x26, #64]
	ucvtf	d1, w20
	fmadd	d0, d0, d12, d1
	bl	_sin
	fmov	d1, #1.50000000
	fmadd	d0, d0, d1, d14
	fcmp	d0, d15
	fcsel	d0, d15, d0, mi
	fcmp	d0, d13
	fcsel	d0, d13, d0, gt
	fcvtzs	w8, d0
	stp	x23, x8, [sp]
	add	x0, sp, #224
	mov	w1, #32                         ; =0x20
	mov	x2, x19
	bl	_snprintf
	ldr	d0, [x26], #88
	ldr	d1, [x22]
	fmov	d2, #-21.00000000
	fadd	d1, d1, d2
Ltmp864:
	fmov	d2, #11.00000000
	add	x1, sp, #224
	mov	x0, x21
	bl	_esp_text_ct
Ltmp865:
; %bb.78:                               ;   in Loop: Header=BB25_61 Depth=1
Lloh1380:
	adrp	x8, _gEntities@PAGE
Lloh1381:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	mov	x20, x23
	cmp	x23, x8
	b.lt	LBB25_61
; %bb.79:
                                        ; kill: def $w8 killed $w8 killed $x8 def $x8
	adrp	x19, lCPI25_20@PAGE
LBB25_80:
	adrp	x9, _gShowStats@PAGE
	ldrb	w9, [x9, _gShowStats@PAGEOFF]
	tbz	w9, #0, LBB25_84
; %bb.81:
Lloh1382:
	adrp	x9, _gFPS@PAGE
Lloh1383:
	ldr	d0, [x9, _gFPS@PAGEOFF]
Lloh1384:
	adrp	x9, _gDrawMs@PAGE
Lloh1385:
	ldr	d1, [x9, _gDrawMs@PAGEOFF]
	str	x8, [sp, #16]
	stp	d0, d1, [sp]
Lloh1386:
	adrp	x2, l_.str.548@PAGE
Lloh1387:
	add	x2, x2, l_.str.548@PAGEOFF
	add	x0, sp, #224
	mov	w1, #160                        ; =0xa0
	bl	_snprintf
Ltmp866:
	ldr	d3, [x19, lCPI25_20@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	mov	x0, x21
	bl	_CGContextSetRGBFillColor
Ltmp867:
; %bb.82:
Ltmp868:
	mov	x8, #4633922541587529728        ; =0x404f000000000000
	fmov	d1, x8
Lloh1388:
	adrp	x8, lCPI25_21@PAGE
Lloh1389:
	ldr	d2, [x8, lCPI25_21@PAGEOFF]
	fmov	d0, #8.00000000
	fmov	d3, #20.00000000
	mov	x0, x21
	bl	_CGContextFillRect
Ltmp869:
; %bb.83:
Ltmp870:
Lloh1390:
	adrp	x8, lCPI25_22@PAGE
Lloh1391:
	ldr	d1, [x8, lCPI25_22@PAGEOFF]
	fmov	d0, #12.00000000
	fmov	d2, #12.00000000
	add	x1, sp, #224
	mov	x0, x21
	bl	_esp_text_ct
Ltmp871:
LBB25_84:
Ltmp872:
	bl	_UIGraphicsGetImageFromCurrentImageContext
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp873:
; %bb.85:
Ltmp874:
	mov	x19, x0
	bl	_UIGraphicsEndImageContext
Ltmp875:
; %bb.86:
Ltmp876:
	bl	_CACurrentMediaTime
Ltmp877:
; %bb.87:
	mov.16b	v9, v0
	cbz	x19, LBB25_147
; %bb.88:
Ltmp878:
	mov	x0, x19
	bl	_rl_UIImagePNGRepresentation
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp879:
; %bb.89:
	mov	x20, x0
	b	LBB25_148
LBB25_90:
Lloh1392:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1393:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x0, x21
	mov	x1, x28
	bl	_objc_msgSend
	movi.2d	v12, #0000000000000000
	cbz	w0, LBB25_106
; %bb.91:
	adrp	x24, _gCanvasWebView@PAGE
	ldr	x8, [x24, _gCanvasWebView@PAGEOFF]
	cbz	x8, LBB25_106
; %bb.92:
	bl	_CACurrentMediaTime
	adrp	x20, _gCanvasReady@PAGE
	ldrb	w8, [x20, _gCanvasReady@PAGEOFF]
	tbnz	w8, #0, LBB25_97
; %bb.93:
	mov.16b	v9, v0
	adrp	x8, _gLastTitlePoll@PAGE
	ldr	d0, [x8, _gLastTitlePoll@PAGEOFF]
	fsub	d0, d9, d0
Lloh1394:
	adrp	x9, lCPI25_6@PAGE
Lloh1395:
	ldr	d1, [x9, lCPI25_6@PAGEOFF]
	fcmp	d0, d1
	b.lt	LBB25_95
; %bb.94:
	str	d9, [x8, _gLastTitlePoll@PAGEOFF]
	bl	_esp_canvas_poll_title
LBB25_95:
Lloh1396:
	adrp	x8, _gCanvasStartTime@PAGE
Lloh1397:
	ldr	d0, [x8, _gCanvasStartTime@PAGEOFF]
	fsub	d0, d9, d0
	fmov	d1, #1.50000000
	fcmp	d0, d1
	b.lt	LBB25_106
; %bb.96:
	mov	w8, #1                          ; =0x1
	strb	w8, [x20, _gCanvasReady@PAGEOFF]
	ldrb	w8, [x19, _gCanvasTitleSeen@PAGEOFF]
Lloh1398:
	adrp	x9, l__unnamed_cfstring_.569@PAGE
Lloh1399:
	add	x9, x9, l__unnamed_cfstring_.569@PAGEOFF
Lloh1400:
	adrp	x10, l__unnamed_cfstring_.566@PAGE
Lloh1401:
	add	x10, x10, l__unnamed_cfstring_.566@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh1402:
	adrp	x0, l__unnamed_cfstring_.563@PAGE
Lloh1403:
	add	x0, x0, l__unnamed_cfstring_.563@PAGEOFF
	bl	_rl_log
LBB25_97:
Lloh1404:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.570@PAGE
Lloh1405:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.570@PAGEOFF]
Lloh1406:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.575@PAGE
Lloh1407:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.575@PAGEOFF]
Lloh1408:
	adrp	x2, l__unnamed_cfstring_.573@PAGE
Lloh1409:
	add	x2, x2, l__unnamed_cfstring_.573@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1410:
	adrp	x8, _gEntities@PAGE
Lloh1411:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Lloh1412:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.580@PAGE
Lloh1413:
	ldr	x20, [x9, _OBJC_SELECTOR_REFERENCES_.580@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB25_102
; %bb.98:
	mov	x25, #0                         ; =0x0
Lloh1414:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.585@PAGE
Lloh1415:
	adrp	x26, _gEnts@PAGE
Lloh1416:
	add	x26, x26, _gEnts@PAGEOFF
Lloh1417:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.585@PAGEOFF]
	mov	w27, #52429                     ; =0xcccd
	movk	w27, #52428, lsl #16
	fmov	d8, #1.00000000
Lloh1418:
	adrp	x8, lCPI25_7@PAGE
Lloh1419:
	ldr	d0, [x8, lCPI25_7@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
Lloh1420:
	adrp	x8, lCPI25_8@PAGE
Lloh1421:
	ldr	d0, [x8, lCPI25_8@PAGEOFF]
	str	d0, [sp, #208]                  ; 8-byte Folded Spill
Lloh1422:
	adrp	x8, lCPI25_9@PAGE
Lloh1423:
	ldr	d13, [x8, lCPI25_9@PAGEOFF]
Lloh1424:
	adrp	x8, lCPI25_10@PAGE
Lloh1425:
	ldr	d15, [x8, lCPI25_10@PAGEOFF]
Lloh1426:
	adrp	x22, l__unnamed_cfstring_.583@PAGE
Lloh1427:
	add	x22, x22, l__unnamed_cfstring_.583@PAGEOFF
Lloh1428:
	adrp	x23, l__unnamed_cfstring_.578@PAGE
Lloh1429:
	add	x23, x23, l__unnamed_cfstring_.578@PAGEOFF
LBB25_99:                               ; =>This Inner Loop Header: Depth=1
	cbz	x25, LBB25_101
; %bb.100:                              ;   in Loop: Header=BB25_99 Depth=1
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
LBB25_101:                              ;   in Loop: Header=BB25_99 Depth=1
	mov	w8, w25
	umull	x8, w8, w27
	lsr	x8, x8, #34
	add	w8, w8, w8, lsl #2
	neg	w8, w8
	ldp	d11, d12, [x26]
	ldp	d14, d9, [x26, #16]
Lloh1430:
	adrp	x9, _gBounds.3@PAGE
Lloh1431:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	fcmp	d0, d8
	ldp	d2, d1, [sp, #208]              ; 16-byte Folded Reload
	fcsel	d0, d0, d1, gt
	fsub	d0, d0, d12
	add	w8, w25, w8
	ucvtf	d1, w8
	fmov	d3, #4.00000000
	fmadd	d0, d0, d2, d3
	fmov	d2, #2.00000000
	fmadd	d10, d1, d2, d0
	ldr	d0, [x26, #64]
	ucvtf	d1, w25
	fmadd	d0, d0, d13, d1
	bl	_sin
	fmov	d1, #1.50000000
	fmadd	d0, d0, d1, d10
	fcmp	d0, d8
	fcsel	d0, d8, d0, mi
	fcmp	d0, d15
	fcsel	d0, d15, d0, gt
	fcvtzs	w8, d0
	ldr	d0, [x26, #48]
	str	d0, [sp, #40]
	stp	d14, d9, [sp, #16]
	stp	d11, d12, [sp]
	str	x8, [sp, #32]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	add	x25, x25, #1
Lloh1432:
	adrp	x8, _gEntities@PAGE
Lloh1433:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	add	x26, x26, #88
	cmp	x25, x8
	b.lt	LBB25_99
LBB25_102:
Lloh1434:
	adrp	x2, l__unnamed_cfstring_.588@PAGE
Lloh1435:
	add	x2, x2, l__unnamed_cfstring_.588@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	bl	_CACurrentMediaTime
	mov.16b	v9, v0
	ldr	x0, [x24, _gCanvasWebView@PAGEOFF]
Lloh1436:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.590@PAGE
Lloh1437:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.590@PAGEOFF]
Ltmp826:
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp827:
LBB25_103:
	bl	_CACurrentMediaTime
	fsub	d0, d0, d9
Lloh1438:
	adrp	x8, lCPI25_11@PAGE
Lloh1439:
	ldr	d1, [x8, lCPI25_11@PAGEOFF]
	fmul	d10, d0, d1
	mov	x0, x19
	bl	_objc_release
	movi.2d	v8, #0000000000000000
	movi.2d	v11, #0000000000000000
LBB25_104:
	movi.2d	v12, #0000000000000000
	b	LBB25_108
LBB25_105:
	bl	_UIGraphicsEndImageContext
LBB25_106:
	movi.2d	v8, #0000000000000000
	movi.2d	v11, #0000000000000000
LBB25_107:
	movi.2d	v10, #0000000000000000
LBB25_108:
Ltmp967:
	bl	_CACurrentMediaTime
Ltmp968:
; %bb.109:
Ltmp969:
	mov.16b	v9, v0
Lloh1440:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1441:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	ldp	x0, x1, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp970:
; %bb.110:
	cbz	w0, LBB25_112
; %bb.111:
	fadd	d0, d12, d8
	fadd	d1, d0, d11
	b	LBB25_116
LBB25_112:
Ltmp971:
Lloh1442:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1443:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	ldp	x0, x1, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp972:
; %bb.113:
	cbz	w0, LBB25_115
; %bb.114:
Lloh1444:
	adrp	x8, _gJsDrawMs@PAGE
Lloh1445:
	ldr	d0, [x8, _gJsDrawMs@PAGEOFF]
	fcmp	d0, #0.0
	fcsel	d1, d0, d10, gt
	b	LBB25_116
LBB25_115:
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	fsub	d0, d9, d0
Lloh1446:
	adrp	x8, lCPI25_11@PAGE
Lloh1447:
	ldr	d1, [x8, lCPI25_11@PAGEOFF]
	fmul	d1, d0, d1
LBB25_116:
	adrp	x24, _gStatFrames@PAGE
	ldr	d0, [x24, _gStatFrames@PAGEOFF]
	fmov	d2, #1.00000000
	fadd	d0, d0, d2
	str	d0, [x24, _gStatFrames@PAGEOFF]
Lloh1448:
	adrp	x8, _gStatDrawSum@PAGE
	ldr	d3, [x8, _gStatDrawSum@PAGEOFF]
	fadd	d1, d1, d3
	str	d1, [x8, _gStatDrawSum@PAGEOFF]
	adrp	x26, _gStatRenderSum@PAGE
	ldr	d1, [x26, _gStatRenderSum@PAGEOFF]
	fadd	d1, d12, d1
	str	d1, [x26, _gStatRenderSum@PAGEOFF]
	adrp	x27, _gStatEncodeSum@PAGE
	ldr	d1, [x27, _gStatEncodeSum@PAGEOFF]
	fadd	d1, d8, d1
	str	d1, [x27, _gStatEncodeSum@PAGEOFF]
	adrp	x28, _gStatXferSum@PAGE
	ldr	d1, [x28, _gStatXferSum@PAGEOFF]
	fadd	d1, d11, d1
	str	d1, [x28, _gStatXferSum@PAGEOFF]
	adrp	x25, _gStatSendSum@PAGE
	ldr	d1, [x25, _gStatSendSum@PAGEOFF]
	fadd	d1, d10, d1
	str	d1, [x25, _gStatSendSum@PAGEOFF]
Lloh1449:
	adrp	x8, _gFrames@PAGE
	ldr	x9, [x8, _gFrames@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFrames@PAGEOFF]
Lloh1450:
	adrp	x8, _gStatStart@PAGE
Lloh1451:
	ldr	d1, [x8, _gStatStart@PAGEOFF]
	ldr	d3, [sp, #88]                   ; 8-byte Folded Reload
	fsub	d1, d3, d1
	fcmp	d1, d2
	b.lt	LBB25_144
; %bb.117:
	fdiv	d0, d0, d1
	fcmp	d0, #0.0
Lloh1452:
	adrp	x8, lCPI25_25@PAGE
Lloh1453:
	ldr	d1, [x8, lCPI25_25@PAGEOFF]
	fcsel	d8, d0, d1, hi
Ltmp973:
Lloh1454:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1455:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	ldp	x0, x1, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp974:
; %bb.118:
	cbz	w0, LBB25_122
; %bb.119:
Ltmp975:
	bl	_esp_canvas_poll_title
Ltmp976:
; %bb.120:
Lloh1456:
	adrp	x8, _gJsFps@PAGE
Lloh1457:
	ldr	d0, [x8, _gJsFps@PAGEOFF]
	fcmp	d0, #0.0
	fcsel	d0, d0, d8, gt
Lloh1458:
	adrp	x8, _gJsN@PAGE
Lloh1459:
	ldr	w8, [x8, _gJsN@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB25_123
; %bb.121:
Lloh1460:
	adrp	x8, _gJsDrawMs@PAGE
Lloh1461:
	ldr	d2, [x8, _gJsDrawMs@PAGEOFF]
	ldr	d1, [x25, _gStatSendSum@PAGEOFF]
	ldr	d3, [x24, _gStatFrames@PAGEOFF]
	fdiv	d1, d1, d3
	b	LBB25_124
LBB25_122:
Lloh1462:
	adrp	x8, _gFPS@PAGE
	str	d8, [x8, _gFPS@PAGEOFF]
Lloh1463:
	adrp	x8, lCPI25_11@PAGE
Lloh1464:
	ldr	d0, [x8, lCPI25_11@PAGEOFF]
	fdiv	d0, d0, d8
Lloh1465:
	adrp	x8, _gFrameMs@PAGE
	str	d0, [x8, _gFrameMs@PAGEOFF]
Lloh1466:
	adrp	x8, _gStatDrawSum@PAGE
Lloh1467:
	ldr	d0, [x8, _gStatDrawSum@PAGEOFF]
	ldr	d1, [x24, _gStatFrames@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1468:
	adrp	x8, _gDrawMs@PAGE
	str	d0, [x8, _gDrawMs@PAGEOFF]
Lloh1469:
	adrp	x8, _gLoopFps@PAGE
	str	d8, [x8, _gLoopFps@PAGEOFF]
	ldr	d0, [x26, _gStatRenderSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1470:
	adrp	x8, _gRenderMs@PAGE
	str	d0, [x8, _gRenderMs@PAGEOFF]
	ldr	d0, [x27, _gStatEncodeSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1471:
	adrp	x8, _gEncodeMs@PAGE
	str	d0, [x8, _gEncodeMs@PAGEOFF]
	ldr	d0, [x28, _gStatXferSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1472:
	adrp	x8, _gXferMs@PAGE
	str	d0, [x8, _gXferMs@PAGEOFF]
	ldr	d0, [x25, _gStatSendSum@PAGEOFF]
	fdiv	d1, d0, d1
	b	LBB25_125
LBB25_123:
	ldr	d1, [x25, _gStatSendSum@PAGEOFF]
	ldr	d2, [x24, _gStatFrames@PAGEOFF]
	fdiv	d1, d1, d2
	mov.16b	v2, v1
LBB25_124:
Lloh1473:
	adrp	x8, _gFPS@PAGE
	str	d0, [x8, _gFPS@PAGEOFF]
Lloh1474:
	adrp	x8, lCPI25_11@PAGE
Lloh1475:
	ldr	d3, [x8, lCPI25_11@PAGEOFF]
	fdiv	d0, d3, d0
Lloh1476:
	adrp	x8, _gFrameMs@PAGE
	str	d0, [x8, _gFrameMs@PAGEOFF]
Lloh1477:
	adrp	x8, _gDrawMs@PAGE
	str	d2, [x8, _gDrawMs@PAGEOFF]
Lloh1478:
	adrp	x8, _gLoopFps@PAGE
	str	d8, [x8, _gLoopFps@PAGEOFF]
LBB25_125:
	adrp	x19, _gSendMs@PAGE
	str	d1, [x19, _gSendMs@PAGEOFF]
Lloh1479:
	adrp	x8, _gMode@PAGE
Lloh1480:
	ldr	x0, [x8, _gMode@PAGEOFF]
Ltmp977:
Lloh1481:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1482:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp978:
; %bb.126:
	cbz	w0, LBB25_139
; %bb.127:
Lloh1483:
	adrp	x8, _gLayerStatsLabel@PAGE
Lloh1484:
	ldr	x0, [x8, _gLayerStatsLabel@PAGEOFF]
	cbz	x0, LBB25_133
; %bb.128:
	adrp	x19, _gShowStats@PAGE
	ldrb	w8, [x19, _gShowStats@PAGEOFF]
Lloh1485:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh1486:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
	mov	w9, #1                          ; =0x1
Ltmp985:
	bic	w2, w9, w8
	bl	_objc_msgSend
Ltmp986:
; %bb.129:
	ldrb	w8, [x19, _gShowStats@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB25_133
; %bb.130:
Lloh1487:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1488:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1489:
	adrp	x8, _gFPS@PAGE
Lloh1490:
	ldr	d0, [x8, _gFPS@PAGEOFF]
Lloh1491:
	adrp	x8, _gDrawMs@PAGE
Lloh1492:
	ldr	d1, [x8, _gDrawMs@PAGEOFF]
Lloh1493:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh1494:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Lloh1495:
	adrp	x8, _gEntities@PAGE
Lloh1496:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Ltmp987:
	str	x8, [sp, #16]
	stp	d0, d1, [sp]
Lloh1497:
	adrp	x2, l__unnamed_cfstring_.625@PAGE
Lloh1498:
	add	x2, x2, l__unnamed_cfstring_.625@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp988:
; %bb.131:
	mov	x19, x0
Lloh1499:
	adrp	x8, _gLayerStatsLabel@PAGE
Lloh1500:
	ldr	x0, [x8, _gLayerStatsLabel@PAGEOFF]
Lloh1501:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.484@PAGE
Lloh1502:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.484@PAGEOFF]
Ltmp989:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp990:
; %bb.132:
Ltmp992:
	mov	x0, x19
	bl	_objc_release
Ltmp993:
LBB25_133:
Lloh1503:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1504:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Lloh1505:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.486@PAGE
Lloh1506:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.486@PAGEOFF]
Ltmp994:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp995:
; %bb.134:
	mov	x20, x0
Lloh1507:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1508:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp996:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp997:
; %bb.135:
	mov	x21, x0
Lloh1509:
	adrp	x8, _gLayerNames@PAGE
Lloh1510:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp998:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp999:
; %bb.136:
	mov	x22, x0
Lloh1511:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1512:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Ltmp1000:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1001:
; %bb.137:
	mov	x23, x0
Lloh1513:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1514:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Ltmp1002:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1003:
; %bb.138:
	add	x8, x21, x20
	add	x8, x8, x22
	add	x8, x8, x23
	add	x8, x8, x0
Lloh1515:
	adrp	x9, _gLayerStatsLabel@PAGE
Lloh1516:
	ldr	x9, [x9, _gLayerStatsLabel@PAGEOFF]
	cmp	x9, #0
	cinc	x8, x8, ne
Lloh1517:
	adrp	x9, _gFPS@PAGE
Lloh1518:
	ldr	d0, [x9, _gFPS@PAGEOFF]
Lloh1519:
	adrp	x9, _gFrameMs@PAGE
Lloh1520:
	ldr	d1, [x9, _gFrameMs@PAGEOFF]
Lloh1521:
	adrp	x9, _gDrawMs@PAGE
Lloh1522:
	ldr	d2, [x9, _gDrawMs@PAGEOFF]
Lloh1523:
	adrp	x9, _gEntities@PAGE
Lloh1524:
	ldr	w9, [x9, _gEntities@PAGEOFF]
	add	w10, w9, w9, lsl #2
	adrp	x11, _gShowStats@PAGE
	ldrb	w11, [x11, _gShowStats@PAGEOFF]
	add	w10, w10, w11
Ltmp1004:
	stp	x10, x8, [sp, #32]
	stp	d1, d2, [sp, #8]
	str	d0, [sp]
	str	x9, [sp, #24]
Lloh1525:
	adrp	x0, l__unnamed_cfstring_.511@PAGE
Lloh1526:
	add	x0, x0, l__unnamed_cfstring_.511@PAGEOFF
	bl	_rl_log
Ltmp1005:
	b	LBB25_143
LBB25_139:
Lloh1527:
	adrp	x8, _gMode@PAGE
Lloh1528:
	ldr	x0, [x8, _gMode@PAGEOFF]
Ltmp979:
Lloh1529:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1530:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp980:
; %bb.140:
Lloh1531:
	adrp	x8, _gFPS@PAGE
Lloh1532:
	ldr	d0, [x8, _gFPS@PAGEOFF]
Lloh1533:
	adrp	x8, _gFrameMs@PAGE
Lloh1534:
	ldr	d1, [x8, _gFrameMs@PAGEOFF]
Lloh1535:
	adrp	x8, _gDrawMs@PAGE
Lloh1536:
	ldr	d2, [x8, _gDrawMs@PAGEOFF]
Lloh1537:
	adrp	x8, _gEntities@PAGE
Lloh1538:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	cbz	w0, LBB25_142
; %bb.141:
Lloh1539:
	adrp	x9, _gRenderMs@PAGE
Lloh1540:
	ldr	d3, [x9, _gRenderMs@PAGEOFF]
Lloh1541:
	adrp	x9, _gEncodeMs@PAGE
Lloh1542:
	ldr	d4, [x9, _gEncodeMs@PAGEOFF]
Lloh1543:
	adrp	x9, _gXferMs@PAGE
Lloh1544:
	ldr	d5, [x9, _gXferMs@PAGEOFF]
Lloh1545:
	adrp	x9, _gLastPNGBytes@PAGE
Lloh1546:
	ldr	x9, [x9, _gLastPNGBytes@PAGEOFF]
Lloh1547:
	adrp	x10, _gImageScale@PAGE
Lloh1548:
	ldr	d6, [x10, _gImageScale@PAGEOFF]
Ltmp983:
	str	d6, [sp, #64]
	str	x9, [sp, #56]
	stp	d4, d5, [sp, #40]
	str	d3, [sp, #32]
	str	x8, [sp, #24]
	stp	d1, d2, [sp, #8]
Lloh1549:
	adrp	x0, l__unnamed_cfstring_.514@PAGE
Lloh1550:
	add	x0, x0, l__unnamed_cfstring_.514@PAGEOFF
	str	d0, [sp]
	bl	_rl_log
Ltmp984:
	b	LBB25_143
LBB25_142:
Lloh1551:
	adrp	x9, _gLoopFps@PAGE
Lloh1552:
	ldr	d3, [x9, _gLoopFps@PAGEOFF]
Lloh1553:
	adrp	x9, _gJsFps@PAGE
Lloh1554:
	ldr	d4, [x9, _gJsFps@PAGEOFF]
Lloh1555:
	adrp	x9, _gJsDrawMs@PAGE
Lloh1556:
	ldr	d5, [x9, _gJsDrawMs@PAGEOFF]
	ldr	d6, [x19, _gSendMs@PAGEOFF]
Ltmp981:
	stp	d5, d6, [sp, #48]
	stp	d3, d4, [sp, #32]
	str	x8, [sp, #24]
	stp	d1, d2, [sp, #8]
Lloh1557:
	adrp	x0, l__unnamed_cfstring_.517@PAGE
Lloh1558:
	add	x0, x0, l__unnamed_cfstring_.517@PAGEOFF
	str	d0, [sp]
	bl	_rl_log
Ltmp982:
LBB25_143:
Lloh1559:
	adrp	x8, _gStatStart@PAGE
	ldr	d0, [sp, #88]                   ; 8-byte Folded Reload
	str	d0, [x8, _gStatStart@PAGEOFF]
	str	xzr, [x24, _gStatFrames@PAGEOFF]
Lloh1560:
	adrp	x8, _gStatDrawSum@PAGE
	str	xzr, [x8, _gStatDrawSum@PAGEOFF]
	str	xzr, [x26, _gStatRenderSum@PAGEOFF]
	str	xzr, [x27, _gStatEncodeSum@PAGEOFF]
	str	xzr, [x28, _gStatXferSum@PAGEOFF]
	str	xzr, [x25, _gStatSendSum@PAGEOFF]
LBB25_144:
Ltmp1006:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1007:
LBB25_145:
	ldur	x8, [x29, #-160]
Lloh1561:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1562:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1563:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB25_180
; %bb.146:
	add	sp, sp, #400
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
	retab
LBB25_147:
	mov	x20, #0                         ; =0x0
LBB25_148:
Ltmp880:
	bl	_CACurrentMediaTime
Ltmp881:
; %bb.149:
	mov.16b	v10, v0
Lloh1564:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1565:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
Ltmp882:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp883:
; %bb.150:
Lloh1566:
	adrp	x8, lCPI25_11@PAGE
Lloh1567:
	ldr	d8, [x8, lCPI25_11@PAGEOFF]
	movi.2d	v11, #0000000000000000
	cbz	x0, LBB25_177
; %bb.151:
	adrp	x23, _gImageLayerRemote@PAGE
	ldr	x8, [x23, _gImageLayerRemote@PAGEOFF]
	cbz	x8, LBB25_177
; %bb.152:
Ltmp884:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp885:
; %bb.153:
	adrp	x8, _gLastPNGBytes@PAGE
	str	x0, [x8, _gLastPNGBytes@PAGEOFF]
Ltmp886:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp887:
; %bb.154:
	cmp	x0, #62, lsl #12                ; =253952
	b.ls	LBB25_159
; %bb.155:
	adrp	x9, _gImageScale@PAGE
	ldr	d0, [x9, _gImageScale@PAGEOFF]
Lloh1568:
	adrp	x8, lCPI25_23@PAGE
Lloh1569:
	ldr	d1, [x8, lCPI25_23@PAGEOFF]
	fcmp	d0, d1
Lloh1570:
	adrp	x8, _gImageTooBigWarned@PAGE
	b.le	LBB25_174
; %bb.156:
	fmov	d1, #0.75000000
	fmul	d0, d0, d1
	fmov	d1, #0.50000000
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
	str	d0, [x9, _gImageScale@PAGEOFF]
	ldrb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
	tbnz	w9, #0, LBB25_177
; %bb.157:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
Ltmp912:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp913:
; %bb.158:
Lloh1571:
	adrp	x8, _gImageScale@PAGE
Lloh1572:
	ldr	d0, [x8, _gImageScale@PAGEOFF]
Ltmp914:
	str	d0, [sp, #16]
	mov	w8, #253952                     ; =0x3e000
	stp	x0, x8, [sp]
Lloh1573:
	adrp	x0, l__unnamed_cfstring_.551@PAGE
Lloh1574:
	add	x0, x0, l__unnamed_cfstring_.551@PAGEOFF
	bl	_rl_log
Ltmp915:
	b	LBB25_177
LBB25_159:
Lloh1575:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGE
Lloh1576:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.459@PAGEOFF]
Lloh1577:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh1578:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp888:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp889:
; %bb.160:
Ltmp890:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_rl_export
Ltmp891:
; %bb.161:
	mov	x22, x0
	cbz	x0, LBB25_170
; %bb.162:
	ldr	x8, [x23, _gImageLayerRemote@PAGEOFF]
	cbz	x8, LBB25_170
; %bb.163:
Ltmp892:
Lloh1579:
	adrp	x0, l_.str.555@PAGE
Lloh1580:
	add	x0, x0, l_.str.555@PAGEOFF
	bl	_rl_class
Ltmp893:
; %bb.164:
Ltmp894:
	str	x22, [sp]
Lloh1581:
	adrp	x1, l_.str.556@PAGE
Lloh1582:
	add	x1, x1, l_.str.556@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m_retained
Ltmp895:
; %bb.165:
	mov	x22, x0
	cbz	x0, LBB25_170
; %bb.166:
Ltmp896:
Lloh1583:
	adrp	x1, l_.str.557@PAGE
Lloh1584:
	add	x1, x1, l_.str.557@PAGEOFF
	mov	x0, x22
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp897:
; %bb.167:
	cbz	x0, LBB25_169
; %bb.168:
	ldr	x8, [x23, _gImageLayerRemote@PAGEOFF]
Ltmp898:
	str	x0, [sp]
Lloh1585:
	adrp	x1, l_.str.314@PAGE
Lloh1586:
	add	x1, x1, l_.str.314@PAGEOFF
	mov	x0, x8
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp899:
LBB25_169:
Ltmp900:
	mov	x0, x22
	bl	_rl_release_later
Ltmp901:
LBB25_170:
Ltmp902:
	mov	x0, x21
	bl	_rl_release_owned
Ltmp903:
; %bb.171:
Ltmp904:
	bl	_CACurrentMediaTime
Ltmp905:
; %bb.172:
Ltmp906:
	mov.16b	v11, v0
	mov	x0, x21
	bl	_objc_release
Ltmp907:
; %bb.173:
	fsub	d0, d11, d10
	fmul	d11, d0, d8
	b	LBB25_177
LBB25_174:
	ldrb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
	tbnz	w9, #0, LBB25_177
; %bb.175:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
Ltmp908:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp909:
; %bb.176:
Lloh1587:
	adrp	x8, _gImageScale@PAGE
Lloh1588:
	ldr	d0, [x8, _gImageScale@PAGEOFF]
Ltmp910:
	str	d0, [sp, #8]
	str	x0, [sp]
Lloh1589:
	adrp	x0, l__unnamed_cfstring_.554@PAGE
Lloh1590:
	add	x0, x0, l__unnamed_cfstring_.554@PAGEOFF
	bl	_rl_log
Ltmp911:
LBB25_177:
Ltmp916:
	mov	x0, x20
	bl	_objc_release
Ltmp917:
; %bb.178:
Ltmp918:
	mov	x0, x19
	bl	_objc_release
Ltmp919:
; %bb.179:
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	fsub	d0, d9, d0
	fmul	d12, d0, d8
	fsub	d0, d10, d9
	fmul	d8, d0, d8
	b	LBB25_107
LBB25_180:
	bl	___stack_chk_fail
LBB25_181:
Ltmp828:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB25_198
; %bb.182:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x21, _gCanvasError@PAGE
	ldr	x0, [x21, _gCanvasError@PAGEOFF]
Lloh1591:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1592:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
Ltmp829:
	bl	_objc_msgSend
Ltmp830:
; %bb.183:
	cbnz	x0, LBB25_186
; %bb.184:
Lloh1593:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1594:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1595:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.190@PAGE
Lloh1596:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.190@PAGEOFF]
Ltmp831:
	str	x20, [sp]
Lloh1597:
	adrp	x2, l__unnamed_cfstring_.593@PAGE
Lloh1598:
	add	x2, x2, l__unnamed_cfstring_.593@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp832:
; %bb.185:
	ldr	x8, [x21, _gCanvasError@PAGEOFF]
	str	x0, [x21, _gCanvasError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x21, _gCanvasError@PAGEOFF]
Ltmp833:
	str	x8, [sp]
Lloh1599:
	adrp	x0, l__unnamed_cfstring_.596@PAGE
Lloh1600:
	add	x0, x0, l__unnamed_cfstring_.596@PAGEOFF
	bl	_rl_log
Ltmp834:
LBB25_186:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB25_103
LBB25_187:
Ltmp835:
	b	LBB25_206
LBB25_188:
Ltmp991:
	mov	x20, x0
	cbz	w1, LBB25_198
; %bb.189:
	cmp	w1, #1
	b.ne	LBB25_198
; %bb.190:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB25_133
LBB25_191:
Ltmp961:
	b	LBB25_201
LBB25_192:
Ltmp922:
	b	LBB25_201
LBB25_193:
Ltmp925:
	b	LBB25_201
LBB25_194:
Ltmp928:
	b	LBB25_201
LBB25_195:
Ltmp931:
	b	LBB25_201
LBB25_196:
Ltmp936:
	b	LBB25_201
LBB25_197:
Ltmp1008:
	mov	x20, x0
LBB25_198:
	mov	x0, x20
	bl	__Unwind_Resume
LBB25_199:
Ltmp958:
	b	LBB25_201
LBB25_200:
Ltmp947:
LBB25_201:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB25_198
; %bb.202:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1601:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1602:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Ltmp962:
	str	x19, [sp]
Lloh1603:
	adrp	x2, l__unnamed_cfstring_.546@PAGE
Lloh1604:
	add	x2, x2, l__unnamed_cfstring_.546@PAGEOFF
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp963:
; %bb.203:
Ltmp964:
	mov	x20, x0
	bl	_esp_set_error
Ltmp965:
; %bb.204:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB25_54
LBB25_205:
Ltmp966:
LBB25_206:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB25_198
	.loh AdrpLdrGotLdr	Lloh1221, Lloh1222, Lloh1223
	.loh AdrpAdd	Lloh1228, Lloh1229
	.loh AdrpLdr	Lloh1226, Lloh1227
	.loh AdrpAdrp	Lloh1224, Lloh1226
	.loh AdrpLdr	Lloh1224, Lloh1225
	.loh AdrpLdr	Lloh1230, Lloh1231
	.loh AdrpAdd	Lloh1236, Lloh1237
	.loh AdrpAdd	Lloh1234, Lloh1235
	.loh AdrpAdd	Lloh1232, Lloh1233
	.loh AdrpAdd	Lloh1240, Lloh1241
	.loh AdrpLdr	Lloh1238, Lloh1239
	.loh AdrpAdd	Lloh1242, Lloh1243
	.loh AdrpAdd	Lloh1244, Lloh1245
	.loh AdrpLdr	Lloh1247, Lloh1248
	.loh AdrpAdrp	Lloh1246, Lloh1247
	.loh AdrpLdr	Lloh1249, Lloh1250
	.loh AdrpLdr	Lloh1254, Lloh1255
	.loh AdrpAdrp	Lloh1253, Lloh1254
	.loh AdrpAdrp	Lloh1251, Lloh1253
	.loh AdrpLdr	Lloh1251, Lloh1252
	.loh AdrpLdr	Lloh1268, Lloh1269
	.loh AdrpAdrp	Lloh1266, Lloh1268
	.loh AdrpLdr	Lloh1266, Lloh1267
	.loh AdrpAdrp	Lloh1264, Lloh1266
	.loh AdrpLdr	Lloh1264, Lloh1265
	.loh AdrpAdrp	Lloh1262, Lloh1264
	.loh AdrpLdr	Lloh1262, Lloh1263
	.loh AdrpAdd	Lloh1260, Lloh1261
	.loh AdrpAdrp	Lloh1258, Lloh1262
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpAdrp	Lloh1256, Lloh1258
	.loh AdrpLdr	Lloh1256, Lloh1257
	.loh AdrpAdd	Lloh1274, Lloh1275
	.loh AdrpAdd	Lloh1272, Lloh1273
	.loh AdrpLdr	Lloh1270, Lloh1271
	.loh AdrpLdr	Lloh1276, Lloh1277
	.loh AdrpLdr	Lloh1278, Lloh1279
	.loh AdrpLdr	Lloh1312, Lloh1313
	.loh AdrpAdrp	Lloh1310, Lloh1312
	.loh AdrpLdr	Lloh1310, Lloh1311
	.loh AdrpAdrp	Lloh1308, Lloh1310
	.loh AdrpLdr	Lloh1308, Lloh1309
	.loh AdrpLdr	Lloh1305, Lloh1307
	.loh AdrpAdrp	Lloh1304, Lloh1308
	.loh AdrpLdr	Lloh1304, Lloh1306
	.loh AdrpAdd	Lloh1300, Lloh1301
	.loh AdrpAdrp	Lloh1299, Lloh1305
	.loh AdrpLdr	Lloh1299, Lloh1303
	.loh AdrpLdr	Lloh1298, Lloh1302
	.loh AdrpAdrp	Lloh1296, Lloh1298
	.loh AdrpLdr	Lloh1296, Lloh1297
	.loh AdrpLdr	Lloh1294, Lloh1295
	.loh AdrpAdrp	Lloh1292, Lloh1294
	.loh AdrpLdr	Lloh1292, Lloh1293
	.loh AdrpLdr	Lloh1290, Lloh1291
	.loh AdrpAdrp	Lloh1288, Lloh1290
	.loh AdrpLdr	Lloh1288, Lloh1289
	.loh AdrpLdr	Lloh1286, Lloh1287
	.loh AdrpAdrp	Lloh1284, Lloh1286
	.loh AdrpLdr	Lloh1284, Lloh1285
	.loh AdrpAdrp	Lloh1282, Lloh1284
	.loh AdrpLdr	Lloh1282, Lloh1283
	.loh AdrpAdrp	Lloh1280, Lloh1282
	.loh AdrpLdr	Lloh1280, Lloh1281
	.loh AdrpLdr	Lloh1314, Lloh1315
	.loh AdrpLdr	Lloh1316, Lloh1317
	.loh AdrpLdr	Lloh1318, Lloh1319
	.loh AdrpLdr	Lloh1320, Lloh1321
	.loh AdrpLdr	Lloh1322, Lloh1323
	.loh AdrpLdr	Lloh1324, Lloh1325
	.loh AdrpLdr	Lloh1326, Lloh1327
	.loh AdrpAdd	Lloh1330, Lloh1331
	.loh AdrpLdr	Lloh1328, Lloh1329
	.loh AdrpAdd	Lloh1336, Lloh1337
	.loh AdrpAdd	Lloh1334, Lloh1335
	.loh AdrpAdd	Lloh1332, Lloh1333
	.loh AdrpLdr	Lloh1338, Lloh1339
	.loh AdrpAdd	Lloh1340, Lloh1341
	.loh AdrpLdr	Lloh1342, Lloh1343
	.loh AdrpLdr	Lloh1344, Lloh1345
	.loh AdrpLdr	Lloh1346, Lloh1347
	.loh AdrpAdd	Lloh1376, Lloh1377
	.loh AdrpLdr	Lloh1374, Lloh1375
	.loh AdrpAdrp	Lloh1372, Lloh1374
	.loh AdrpLdr	Lloh1372, Lloh1373
	.loh AdrpAdrp	Lloh1370, Lloh1372
	.loh AdrpLdr	Lloh1370, Lloh1371
	.loh AdrpAdrp	Lloh1368, Lloh1370
	.loh AdrpLdr	Lloh1368, Lloh1369
	.loh AdrpAdrp	Lloh1366, Lloh1368
	.loh AdrpLdr	Lloh1366, Lloh1367
	.loh AdrpAdrp	Lloh1364, Lloh1366
	.loh AdrpLdr	Lloh1364, Lloh1365
	.loh AdrpAdrp	Lloh1362, Lloh1364
	.loh AdrpLdr	Lloh1362, Lloh1363
	.loh AdrpAdrp	Lloh1360, Lloh1362
	.loh AdrpLdr	Lloh1360, Lloh1361
	.loh AdrpAdrp	Lloh1358, Lloh1360
	.loh AdrpLdr	Lloh1358, Lloh1359
	.loh AdrpAdrp	Lloh1356, Lloh1358
	.loh AdrpLdr	Lloh1356, Lloh1357
	.loh AdrpAdrp	Lloh1354, Lloh1356
	.loh AdrpLdr	Lloh1354, Lloh1355
	.loh AdrpAdd	Lloh1352, Lloh1353
	.loh AdrpAdrp	Lloh1350, Lloh1354
	.loh AdrpLdr	Lloh1350, Lloh1351
	.loh AdrpAdd	Lloh1348, Lloh1349
	.loh AdrpLdr	Lloh1378, Lloh1379
	.loh AdrpLdr	Lloh1380, Lloh1381
	.loh AdrpAdd	Lloh1386, Lloh1387
	.loh AdrpLdr	Lloh1384, Lloh1385
	.loh AdrpAdrp	Lloh1382, Lloh1384
	.loh AdrpLdr	Lloh1382, Lloh1383
	.loh AdrpLdr	Lloh1388, Lloh1389
	.loh AdrpLdr	Lloh1390, Lloh1391
	.loh AdrpAdd	Lloh1392, Lloh1393
	.loh AdrpLdr	Lloh1394, Lloh1395
	.loh AdrpLdr	Lloh1396, Lloh1397
	.loh AdrpAdd	Lloh1402, Lloh1403
	.loh AdrpAdd	Lloh1400, Lloh1401
	.loh AdrpAdd	Lloh1398, Lloh1399
	.loh AdrpLdr	Lloh1412, Lloh1413
	.loh AdrpLdr	Lloh1410, Lloh1411
	.loh AdrpAdd	Lloh1408, Lloh1409
	.loh AdrpLdr	Lloh1406, Lloh1407
	.loh AdrpAdrp	Lloh1404, Lloh1406
	.loh AdrpLdr	Lloh1404, Lloh1405
	.loh AdrpAdd	Lloh1428, Lloh1429
	.loh AdrpAdd	Lloh1426, Lloh1427
	.loh AdrpLdr	Lloh1424, Lloh1425
	.loh AdrpAdrp	Lloh1422, Lloh1424
	.loh AdrpLdr	Lloh1422, Lloh1423
	.loh AdrpAdrp	Lloh1420, Lloh1422
	.loh AdrpLdr	Lloh1420, Lloh1421
	.loh AdrpAdrp	Lloh1418, Lloh1420
	.loh AdrpLdr	Lloh1418, Lloh1419
	.loh AdrpAdd	Lloh1415, Lloh1416
	.loh AdrpAdrp	Lloh1414, Lloh1418
	.loh AdrpLdr	Lloh1414, Lloh1417
	.loh AdrpLdr	Lloh1432, Lloh1433
	.loh AdrpLdr	Lloh1430, Lloh1431
	.loh AdrpLdr	Lloh1436, Lloh1437
	.loh AdrpAdd	Lloh1434, Lloh1435
	.loh AdrpLdr	Lloh1438, Lloh1439
	.loh AdrpAdd	Lloh1440, Lloh1441
	.loh AdrpAdd	Lloh1442, Lloh1443
	.loh AdrpLdr	Lloh1444, Lloh1445
	.loh AdrpLdr	Lloh1446, Lloh1447
	.loh AdrpLdr	Lloh1450, Lloh1451
	.loh AdrpAdrp	Lloh1449, Lloh1450
	.loh AdrpAdrp	Lloh1448, Lloh1449
	.loh AdrpAdd	Lloh1454, Lloh1455
	.loh AdrpLdr	Lloh1452, Lloh1453
	.loh AdrpLdr	Lloh1458, Lloh1459
	.loh AdrpAdrp	Lloh1456, Lloh1458
	.loh AdrpLdr	Lloh1456, Lloh1457
	.loh AdrpLdr	Lloh1460, Lloh1461
	.loh AdrpAdrp	Lloh1471, Lloh1472
	.loh AdrpAdrp	Lloh1470, Lloh1471
	.loh AdrpAdrp	Lloh1469, Lloh1470
	.loh AdrpAdrp	Lloh1468, Lloh1469
	.loh AdrpAdrp	Lloh1466, Lloh1468
	.loh AdrpLdr	Lloh1466, Lloh1467
	.loh AdrpAdrp	Lloh1465, Lloh1466
	.loh AdrpAdrp	Lloh1463, Lloh1465
	.loh AdrpLdr	Lloh1463, Lloh1464
	.loh AdrpAdrp	Lloh1462, Lloh1463
	.loh AdrpAdrp	Lloh1477, Lloh1478
	.loh AdrpAdrp	Lloh1476, Lloh1477
	.loh AdrpAdrp	Lloh1474, Lloh1476
	.loh AdrpLdr	Lloh1474, Lloh1475
	.loh AdrpAdrp	Lloh1473, Lloh1474
	.loh AdrpAdd	Lloh1481, Lloh1482
	.loh AdrpLdr	Lloh1479, Lloh1480
	.loh AdrpLdr	Lloh1483, Lloh1484
	.loh AdrpLdr	Lloh1485, Lloh1486
	.loh AdrpAdd	Lloh1497, Lloh1498
	.loh AdrpLdr	Lloh1495, Lloh1496
	.loh AdrpAdrp	Lloh1493, Lloh1495
	.loh AdrpLdr	Lloh1493, Lloh1494
	.loh AdrpAdrp	Lloh1491, Lloh1493
	.loh AdrpLdr	Lloh1491, Lloh1492
	.loh AdrpAdrp	Lloh1489, Lloh1491
	.loh AdrpLdr	Lloh1489, Lloh1490
	.loh AdrpAdrp	Lloh1487, Lloh1489
	.loh AdrpLdr	Lloh1487, Lloh1488
	.loh AdrpLdr	Lloh1501, Lloh1502
	.loh AdrpAdrp	Lloh1499, Lloh1501
	.loh AdrpLdr	Lloh1499, Lloh1500
	.loh AdrpLdr	Lloh1505, Lloh1506
	.loh AdrpAdrp	Lloh1503, Lloh1505
	.loh AdrpLdr	Lloh1503, Lloh1504
	.loh AdrpLdr	Lloh1507, Lloh1508
	.loh AdrpLdr	Lloh1509, Lloh1510
	.loh AdrpLdr	Lloh1511, Lloh1512
	.loh AdrpLdr	Lloh1513, Lloh1514
	.loh AdrpAdd	Lloh1525, Lloh1526
	.loh AdrpLdr	Lloh1523, Lloh1524
	.loh AdrpAdrp	Lloh1521, Lloh1523
	.loh AdrpLdr	Lloh1521, Lloh1522
	.loh AdrpAdrp	Lloh1519, Lloh1521
	.loh AdrpLdr	Lloh1519, Lloh1520
	.loh AdrpAdrp	Lloh1517, Lloh1519
	.loh AdrpLdr	Lloh1517, Lloh1518
	.loh AdrpLdr	Lloh1515, Lloh1516
	.loh AdrpAdd	Lloh1529, Lloh1530
	.loh AdrpLdr	Lloh1527, Lloh1528
	.loh AdrpLdr	Lloh1537, Lloh1538
	.loh AdrpAdrp	Lloh1535, Lloh1537
	.loh AdrpLdr	Lloh1535, Lloh1536
	.loh AdrpAdrp	Lloh1533, Lloh1535
	.loh AdrpLdr	Lloh1533, Lloh1534
	.loh AdrpAdrp	Lloh1531, Lloh1533
	.loh AdrpLdr	Lloh1531, Lloh1532
	.loh AdrpAdd	Lloh1549, Lloh1550
	.loh AdrpLdr	Lloh1547, Lloh1548
	.loh AdrpLdr	Lloh1545, Lloh1546
	.loh AdrpAdrp	Lloh1543, Lloh1545
	.loh AdrpLdr	Lloh1543, Lloh1544
	.loh AdrpAdrp	Lloh1541, Lloh1543
	.loh AdrpLdr	Lloh1541, Lloh1542
	.loh AdrpAdrp	Lloh1539, Lloh1541
	.loh AdrpLdr	Lloh1539, Lloh1540
	.loh AdrpAdd	Lloh1557, Lloh1558
	.loh AdrpLdr	Lloh1555, Lloh1556
	.loh AdrpAdrp	Lloh1553, Lloh1555
	.loh AdrpLdr	Lloh1553, Lloh1554
	.loh AdrpAdrp	Lloh1551, Lloh1553
	.loh AdrpLdr	Lloh1551, Lloh1552
	.loh AdrpAdrp	Lloh1559, Lloh1560
	.loh AdrpLdrGotLdr	Lloh1561, Lloh1562, Lloh1563
	.loh AdrpLdr	Lloh1564, Lloh1565
	.loh AdrpLdr	Lloh1566, Lloh1567
	.loh AdrpAdrp	Lloh1568, Lloh1570
	.loh AdrpLdr	Lloh1568, Lloh1569
	.loh AdrpAdd	Lloh1573, Lloh1574
	.loh AdrpLdr	Lloh1571, Lloh1572
	.loh AdrpLdr	Lloh1577, Lloh1578
	.loh AdrpAdrp	Lloh1575, Lloh1577
	.loh AdrpLdr	Lloh1575, Lloh1576
	.loh AdrpAdd	Lloh1579, Lloh1580
	.loh AdrpAdd	Lloh1581, Lloh1582
	.loh AdrpAdd	Lloh1583, Lloh1584
	.loh AdrpAdd	Lloh1585, Lloh1586
	.loh AdrpAdd	Lloh1589, Lloh1590
	.loh AdrpLdr	Lloh1587, Lloh1588
	.loh AdrpLdr	Lloh1591, Lloh1592
	.loh AdrpAdd	Lloh1597, Lloh1598
	.loh AdrpLdr	Lloh1595, Lloh1596
	.loh AdrpAdrp	Lloh1593, Lloh1595
	.loh AdrpLdr	Lloh1593, Lloh1594
	.loh AdrpAdd	Lloh1599, Lloh1600
	.loh AdrpAdd	Lloh1603, Lloh1604
	.loh AdrpLdr	Lloh1601, Lloh1602
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp824-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp824
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp824-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp825-Ltmp824                ;   Call between Ltmp824 and Ltmp825
	.uleb128 Ltmp1008-Lfunc_begin7          ;     jumps to Ltmp1008
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp825-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp920-Ltmp825                ;   Call between Ltmp825 and Ltmp920
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp920-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp921-Ltmp920                ;   Call between Ltmp920 and Ltmp921
	.uleb128 Ltmp922-Lfunc_begin7           ;     jumps to Ltmp922
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp923-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp924-Ltmp923                ;   Call between Ltmp923 and Ltmp924
	.uleb128 Ltmp925-Lfunc_begin7           ;     jumps to Ltmp925
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp926-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp927-Ltmp926                ;   Call between Ltmp926 and Ltmp927
	.uleb128 Ltmp928-Lfunc_begin7           ;     jumps to Ltmp928
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp929-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp930-Ltmp929                ;   Call between Ltmp929 and Ltmp930
	.uleb128 Ltmp931-Lfunc_begin7           ;     jumps to Ltmp931
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp932-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp935-Ltmp932                ;   Call between Ltmp932 and Ltmp935
	.uleb128 Ltmp936-Lfunc_begin7           ;     jumps to Ltmp936
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp937-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp942-Ltmp937                ;   Call between Ltmp937 and Ltmp942
	.uleb128 Ltmp947-Lfunc_begin7           ;     jumps to Ltmp947
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp942-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp943-Ltmp942                ;   Call between Ltmp942 and Ltmp943
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp943-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp946-Ltmp943                ;   Call between Ltmp943 and Ltmp946
	.uleb128 Ltmp947-Lfunc_begin7           ;     jumps to Ltmp947
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp946-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp948-Ltmp946                ;   Call between Ltmp946 and Ltmp948
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp948-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Ltmp953-Ltmp948                ;   Call between Ltmp948 and Ltmp953
	.uleb128 Ltmp958-Lfunc_begin7           ;     jumps to Ltmp958
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp953-Lfunc_begin7           ; >> Call Site 14 <<
	.uleb128 Ltmp954-Ltmp953                ;   Call between Ltmp953 and Ltmp954
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp954-Lfunc_begin7           ; >> Call Site 15 <<
	.uleb128 Ltmp957-Ltmp954                ;   Call between Ltmp954 and Ltmp957
	.uleb128 Ltmp958-Lfunc_begin7           ;     jumps to Ltmp958
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp959-Lfunc_begin7           ; >> Call Site 16 <<
	.uleb128 Ltmp960-Ltmp959                ;   Call between Ltmp959 and Ltmp960
	.uleb128 Ltmp961-Lfunc_begin7           ;     jumps to Ltmp961
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp960-Lfunc_begin7           ; >> Call Site 17 <<
	.uleb128 Ltmp836-Ltmp960                ;   Call between Ltmp960 and Ltmp836
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp836-Lfunc_begin7           ; >> Call Site 18 <<
	.uleb128 Ltmp863-Ltmp836                ;   Call between Ltmp836 and Ltmp863
	.uleb128 Ltmp1008-Lfunc_begin7          ;     jumps to Ltmp1008
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp863-Lfunc_begin7           ; >> Call Site 19 <<
	.uleb128 Ltmp864-Ltmp863                ;   Call between Ltmp863 and Ltmp864
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp864-Lfunc_begin7           ; >> Call Site 20 <<
	.uleb128 Ltmp879-Ltmp864                ;   Call between Ltmp864 and Ltmp879
	.uleb128 Ltmp1008-Lfunc_begin7          ;     jumps to Ltmp1008
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp879-Lfunc_begin7           ; >> Call Site 21 <<
	.uleb128 Ltmp826-Ltmp879                ;   Call between Ltmp879 and Ltmp826
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp826-Lfunc_begin7           ; >> Call Site 22 <<
	.uleb128 Ltmp827-Ltmp826                ;   Call between Ltmp826 and Ltmp827
	.uleb128 Ltmp828-Lfunc_begin7           ;     jumps to Ltmp828
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp827-Lfunc_begin7           ; >> Call Site 23 <<
	.uleb128 Ltmp967-Ltmp827                ;   Call between Ltmp827 and Ltmp967
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp967-Lfunc_begin7           ; >> Call Site 24 <<
	.uleb128 Ltmp986-Ltmp967                ;   Call between Ltmp967 and Ltmp986
	.uleb128 Ltmp1008-Lfunc_begin7          ;     jumps to Ltmp1008
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp987-Lfunc_begin7           ; >> Call Site 25 <<
	.uleb128 Ltmp990-Ltmp987                ;   Call between Ltmp987 and Ltmp990
	.uleb128 Ltmp991-Lfunc_begin7           ;     jumps to Ltmp991
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp992-Lfunc_begin7           ; >> Call Site 26 <<
	.uleb128 Ltmp919-Ltmp992                ;   Call between Ltmp992 and Ltmp919
	.uleb128 Ltmp1008-Lfunc_begin7          ;     jumps to Ltmp1008
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp919-Lfunc_begin7           ; >> Call Site 27 <<
	.uleb128 Ltmp829-Ltmp919                ;   Call between Ltmp919 and Ltmp829
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp829-Lfunc_begin7           ; >> Call Site 28 <<
	.uleb128 Ltmp832-Ltmp829                ;   Call between Ltmp829 and Ltmp832
	.uleb128 Ltmp835-Lfunc_begin7           ;     jumps to Ltmp835
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp832-Lfunc_begin7           ; >> Call Site 29 <<
	.uleb128 Ltmp833-Ltmp832                ;   Call between Ltmp832 and Ltmp833
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp833-Lfunc_begin7           ; >> Call Site 30 <<
	.uleb128 Ltmp834-Ltmp833                ;   Call between Ltmp833 and Ltmp834
	.uleb128 Ltmp835-Lfunc_begin7           ;     jumps to Ltmp835
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp834-Lfunc_begin7           ; >> Call Site 31 <<
	.uleb128 Ltmp962-Ltmp834                ;   Call between Ltmp834 and Ltmp962
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp962-Lfunc_begin7           ; >> Call Site 32 <<
	.uleb128 Ltmp965-Ltmp962                ;   Call between Ltmp962 and Ltmp965
	.uleb128 Ltmp966-Lfunc_begin7           ;     jumps to Ltmp966
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp965-Lfunc_begin7           ; >> Call Site 33 <<
	.uleb128 Lfunc_end7-Ltmp965             ;   Call between Ltmp965 and Lfunc_end7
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
Ltmp1074:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1074
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function esp_canvas_poll_title
_esp_canvas_poll_title:                 ; @esp_canvas_poll_title
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
; %bb.0:
	pacibsp
	sub	sp, sp, #400
	stp	d11, d10, [sp, #272]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #288]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #304]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #320]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #336]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #352]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #368]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #384]            ; 16-byte Folded Spill
	add	x29, sp, #384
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
Lloh1605:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1606:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1607:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
Lloh1608:
	adrp	x8, _gCanvasWebView@PAGE
Lloh1609:
	ldr	x0, [x8, _gCanvasWebView@PAGEOFF]
	cbz	x0, LBB26_47
; %bb.1:
Lloh1610:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.598@PAGE
Lloh1611:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.598@PAGEOFF]
Ltmp1009:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1010:
; %bb.2:
	mov	x20, x0
Lloh1612:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1613:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB26_46
; %bb.3:
Lloh1614:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1615:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB26_46
; %bb.4:
	adrp	x8, _gCanvasTitleSeen@PAGE
	ldrb	w9, [x8, _gCanvasTitleSeen@PAGEOFF]
	tbnz	w9, #0, LBB26_6
; %bb.5:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCanvasTitleSeen@PAGEOFF]
	str	x20, [sp]
Lloh1616:
	adrp	x0, l__unnamed_cfstring_.601@PAGE
Lloh1617:
	add	x0, x0, l__unnamed_cfstring_.601@PAGEOFF
	bl	_rl_log
LBB26_6:
	adrp	x19, _gTitleLast@PAGE
	ldr	x2, [x19, _gTitleLast@PAGEOFF]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
	cbz	x2, LBB26_8
; %bb.7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB26_46
LBB26_8:
Lloh1618:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.301@PAGE
Lloh1619:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.301@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	ldr	x8, [x19, _gTitleLast@PAGEOFF]
	str	x0, [x19, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
Lloh1620:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.606@PAGE
Lloh1621:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.606@PAGEOFF]
Lloh1622:
	adrp	x2, l__unnamed_cfstring_.604@PAGE
Lloh1623:
	add	x2, x2, l__unnamed_cfstring_.604@PAGEOFF
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.308@PAGE
Lloh1625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.308@PAGEOFF]
Ltmp1012:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1013:
; %bb.9:
	mov	x23, x0
	cbz	x0, LBB26_42
; %bb.10:
	ldr	x8, [sp, #80]
	ldr	x26, [x8]
	movi.2d	v9, #0000000000000000
	movi.2d	v10, #0000000000000000
	movi.2d	v11, #0000000000000000
LBB26_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB26_12 Depth 2
	mov	x20, #0                         ; =0x0
Lloh1626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.486@PAGE
Lloh1627:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.486@PAGEOFF]
Lloh1628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.488@PAGE
Lloh1629:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.488@PAGEOFF]
Lloh1630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.612@PAGE
Lloh1631:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.612@PAGEOFF]
Lloh1632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.614@PAGE
Lloh1633:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.614@PAGEOFF]
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
Lloh1634:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.616@PAGE
Lloh1635:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.616@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
Lloh1636:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh1637:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
LBB26_12:                               ;   Parent Loop BB26_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB26_14
; %bb.13:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1014:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1015:
LBB26_14:                               ;   in Loop: Header=BB26_12 Depth=2
	ldr	x8, [sp, #72]
	add	x8, x8, x20, lsl #3
	ldr	x0, [x8]
Ltmp1016:
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
Lloh1638:
	adrp	x2, l__unnamed_cfstring_.609@PAGE
Lloh1639:
	add	x2, x2, l__unnamed_cfstring_.609@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1017:
; %bb.15:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1018:
	mov	x21, x0
	mov	x1, x28
	bl	_objc_msgSend
Ltmp1019:
; %bb.16:                               ;   in Loop: Header=BB26_12 Depth=2
	cmp	x0, #2
	b.lo	LBB26_34
; %bb.17:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1020:
	mov	x0, x21
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1021:
; %bb.18:                               ;   in Loop: Header=BB26_12 Depth=2
	mov	x22, x0
Lloh1640:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.610@PAGE
Lloh1641:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.610@PAGEOFF]
Ltmp1022:
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1023:
; %bb.19:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1024:
	mov	x27, x0
	mov	x0, x22
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1025:
; %bb.20:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1026:
	mov	x24, x0
	mov	x0, x27
	bl	_objc_release
Ltmp1027:
; %bb.21:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1028:
	mov	x0, x22
	bl	_objc_release
Ltmp1029:
; %bb.22:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1030:
	mov	x0, x21
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1031:
; %bb.23:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1032:
	mov	x22, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1033:
; %bb.24:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1034:
	mov.16b	v8, v0
	mov	x0, x22
	bl	_objc_release
Ltmp1035:
; %bb.25:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1036:
	mov	x0, x24
	mov	x1, x25
Lloh1642:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh1643:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	bl	_objc_msgSend
Ltmp1037:
; %bb.26:                               ;   in Loop: Header=BB26_12 Depth=2
	tbz	w0, #0, LBB26_28
; %bb.27:                               ;   in Loop: Header=BB26_12 Depth=2
	mov.16b	v11, v8
	b	LBB26_33
LBB26_28:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1038:
	mov	x0, x24
	mov	x1, x25
Lloh1644:
	adrp	x2, l__unnamed_cfstring_.619@PAGE
Lloh1645:
	add	x2, x2, l__unnamed_cfstring_.619@PAGEOFF
	bl	_objc_msgSend
Ltmp1039:
; %bb.29:                               ;   in Loop: Header=BB26_12 Depth=2
	tbz	w0, #0, LBB26_31
; %bb.30:                               ;   in Loop: Header=BB26_12 Depth=2
	mov.16b	v10, v8
	b	LBB26_33
LBB26_31:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1040:
	mov	x0, x24
	mov	x1, x25
Lloh1646:
	adrp	x2, l__unnamed_cfstring_.622@PAGE
Lloh1647:
	add	x2, x2, l__unnamed_cfstring_.622@PAGEOFF
	bl	_objc_msgSend
Ltmp1041:
; %bb.32:                               ;   in Loop: Header=BB26_12 Depth=2
	cmp	w0, #0
	fcsel	d9, d8, d9, ne
LBB26_33:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1042:
	mov	x0, x24
	bl	_objc_release
Ltmp1043:
LBB26_34:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1044:
	mov	x0, x21
	bl	_objc_release
Ltmp1045:
; %bb.35:                               ;   in Loop: Header=BB26_12 Depth=2
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	LBB26_12
; %bb.36:                               ;   in Loop: Header=BB26_11 Depth=1
Ltmp1046:
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1047:
; %bb.37:                               ;   in Loop: Header=BB26_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB26_11
; %bb.38:
Ltmp1048:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1049:
; %bb.39:
	fcmp	d11, #0.0
	b.le	LBB26_41
; %bb.40:
	adrp	x8, _gJsFps@PAGE
	str	d11, [x8, _gJsFps@PAGEOFF]
LBB26_41:
	fcmp	d10, #0.0
	ldr	x20, [sp, #8]                   ; 8-byte Folded Reload
	b.ge	LBB26_44
	b	LBB26_45
LBB26_42:
Ltmp1050:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1051:
; %bb.43:
	movi.2d	v9, #0000000000000000
	movi.2d	v10, #0000000000000000
	ldr	x20, [sp, #8]                   ; 8-byte Folded Reload
LBB26_44:
	adrp	x8, _gJsDrawMs@PAGE
	str	d10, [x8, _gJsDrawMs@PAGEOFF]
LBB26_45:
	fcvtzs	w8, d9
	adrp	x9, _gJsN@PAGE
	str	w8, [x9, _gJsN@PAGEOFF]
LBB26_46:
Ltmp1052:
	mov	x0, x20
	bl	_objc_release
Ltmp1053:
LBB26_47:
	ldur	x8, [x29, #-128]
Lloh1648:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1649:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1650:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB26_49
; %bb.48:
	ldp	x29, x30, [sp, #384]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #368]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #352]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #336]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #320]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #304]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #288]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #272]            ; 16-byte Folded Reload
	add	sp, sp, #400
	retab
LBB26_49:
	bl	___stack_chk_fail
LBB26_50:
Ltmp1011:
	cmp	w1, #1
	b.ne	LBB26_53
; %bb.51:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB26_46
LBB26_52:
Ltmp1054:
LBB26_53:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1608, Lloh1609
	.loh AdrpLdrGotLdr	Lloh1605, Lloh1606, Lloh1607
	.loh AdrpLdr	Lloh1610, Lloh1611
	.loh AdrpLdr	Lloh1612, Lloh1613
	.loh AdrpLdr	Lloh1614, Lloh1615
	.loh AdrpAdd	Lloh1616, Lloh1617
	.loh AdrpLdr	Lloh1624, Lloh1625
	.loh AdrpAdd	Lloh1622, Lloh1623
	.loh AdrpLdr	Lloh1620, Lloh1621
	.loh AdrpLdr	Lloh1618, Lloh1619
	.loh AdrpLdr	Lloh1636, Lloh1637
	.loh AdrpLdr	Lloh1634, Lloh1635
	.loh AdrpLdr	Lloh1632, Lloh1633
	.loh AdrpAdrp	Lloh1630, Lloh1632
	.loh AdrpLdr	Lloh1630, Lloh1631
	.loh AdrpAdrp	Lloh1628, Lloh1630
	.loh AdrpLdr	Lloh1628, Lloh1629
	.loh AdrpAdrp	Lloh1626, Lloh1628
	.loh AdrpLdr	Lloh1626, Lloh1627
	.loh AdrpAdd	Lloh1638, Lloh1639
	.loh AdrpLdr	Lloh1640, Lloh1641
	.loh AdrpAdd	Lloh1642, Lloh1643
	.loh AdrpAdd	Lloh1644, Lloh1645
	.loh AdrpAdd	Lloh1646, Lloh1647
	.loh AdrpLdrGotLdr	Lloh1648, Lloh1649, Lloh1650
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table26:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp1009-Lfunc_begin8          ; >> Call Site 1 <<
	.uleb128 Ltmp1010-Ltmp1009              ;   Call between Ltmp1009 and Ltmp1010
	.uleb128 Ltmp1011-Lfunc_begin8          ;     jumps to Ltmp1011
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1010-Lfunc_begin8          ; >> Call Site 2 <<
	.uleb128 Ltmp1012-Ltmp1010              ;   Call between Ltmp1010 and Ltmp1012
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1012-Lfunc_begin8          ; >> Call Site 3 <<
	.uleb128 Ltmp1053-Ltmp1012              ;   Call between Ltmp1012 and Ltmp1053
	.uleb128 Ltmp1054-Lfunc_begin8          ;     jumps to Ltmp1054
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1053-Lfunc_begin8          ; >> Call Site 4 <<
	.uleb128 Lfunc_end8-Ltmp1053            ;   Call between Ltmp1053 and Lfunc_end8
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
Ltmp1075:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1075
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function esp_text_ct
_esp_text_ct:                           ; @esp_text_ct
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #240
	stp	d11, d10, [sp, #128]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #144]              ; 16-byte Folded Spill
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	.cfi_offset b10, -104
	.cfi_offset b11, -112
Lloh1651:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1652:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1653:
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	ldrb	w8, [x1]
	cbz	w8, LBB27_19
; %bb.1:
	mov.16b	v9, v2
	mov.16b	v10, v1
	mov.16b	v8, v0
	mov	x21, x0
	mov	x0, #0                          ; =0x0
	mov	w2, #256                        ; =0x100
	movk	w2, #2048, lsl #16
	bl	_CFStringCreateWithCString
	cbz	x0, LBB27_19
; %bb.2:
	mov	x19, x0
Lloh1654:
	adrp	x0, l__unnamed_cfstring_.560@PAGE
Lloh1655:
	add	x0, x0, l__unnamed_cfstring_.560@PAGEOFF
	mov.16b	v0, v9
	mov	x1, #0                          ; =0x0
	bl	_CTFontCreateWithName
	mov	x20, x0
	fmov.2d	v0, #1.00000000
	stp	q0, q0, [sp, #80]
Lloh1656:
	adrp	x8, _gImageColorSpace@PAGE
Lloh1657:
	ldr	x0, [x8, _gImageColorSpace@PAGEOFF]
	cbz	x0, LBB27_12
; %bb.3:
	add	x1, sp, #80
	bl	_CGColorCreate
	mov	x22, x0
	cbz	x20, LBB27_14
; %bb.4:
	cbz	x22, LBB27_14
; %bb.5:
Lloh1658:
	adrp	x8, _kCTFontAttributeName@GOTPAGE
Lloh1659:
	ldr	x8, [x8, _kCTFontAttributeName@GOTPAGEOFF]
Lloh1660:
	adrp	x9, _kCTForegroundColorAttributeName@GOTPAGE
Lloh1661:
	ldr	x9, [x9, _kCTForegroundColorAttributeName@GOTPAGEOFF]
Lloh1662:
	ldr	x8, [x8]
Lloh1663:
	ldr	x9, [x9]
	stp	x8, x9, [sp, #64]
	stp	x20, x22, [sp, #48]
Lloh1664:
	adrp	x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGE
Lloh1665:
	ldr	x4, [x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGEOFF]
Lloh1666:
	adrp	x5, _kCFTypeDictionaryValueCallBacks@GOTPAGE
Lloh1667:
	ldr	x5, [x5, _kCFTypeDictionaryValueCallBacks@GOTPAGEOFF]
	add	x1, sp, #64
	add	x2, sp, #48
	mov	x0, #0                          ; =0x0
	mov	w3, #2                          ; =0x2
	bl	_CFDictionaryCreate
	cbz	x0, LBB27_11
; %bb.6:
	mov	x23, x0
	mov	x0, #0                          ; =0x0
	mov	x1, x19
	mov	x2, x23
	bl	_CFAttributedStringCreate
	cbz	x0, LBB27_10
; %bb.7:
	mov	x24, x0
	bl	_CTLineCreateWithAttributedString
	cbz	x0, LBB27_9
; %bb.8:
	mov	x25, x0
	mov	x0, x21
	bl	_CGContextSaveGState
Lloh1668:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh1669:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp]
	ldr	q0, [x8, #32]
	str	q0, [sp, #32]
	mov	x1, sp
	mov	x0, x21
	bl	_CGContextSetTextMatrix
	fadd	d1, d10, d9
	mov	x0, x21
	mov.16b	v0, v8
	bl	_CGContextTranslateCTM
	fmov	d0, #1.00000000
	fmov	d1, #-1.00000000
	mov	x0, x21
	bl	_CGContextScaleCTM
	mov	x0, x25
	mov	x1, x21
	bl	_CTLineDraw
	mov	x0, x21
	bl	_CGContextRestoreGState
	mov	x0, x25
	bl	_CFRelease
LBB27_9:
	mov	x0, x24
	bl	_CFRelease
LBB27_10:
	mov	x0, x23
	bl	_CFRelease
LBB27_11:
	mov	x0, x22
	bl	_CGColorRelease
	b	LBB27_13
LBB27_12:
	cbz	x20, LBB27_18
LBB27_13:
	mov	x0, x20
	bl	_CFRelease
	b	LBB27_18
LBB27_14:
	cbz	x20, LBB27_16
; %bb.15:
	mov	x0, x20
	bl	_CFRelease
LBB27_16:
	cbz	x22, LBB27_18
; %bb.17:
	mov	x0, x22
	bl	_CGColorRelease
LBB27_18:
	mov	x0, x19
	bl	_CFRelease
LBB27_19:
	ldur	x8, [x29, #-104]
Lloh1670:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1671:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1672:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB27_21
; %bb.20:
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #240
	retab
LBB27_21:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1651, Lloh1652, Lloh1653
	.loh AdrpLdr	Lloh1656, Lloh1657
	.loh AdrpAdd	Lloh1654, Lloh1655
	.loh AdrpLdrGot	Lloh1666, Lloh1667
	.loh AdrpLdrGot	Lloh1664, Lloh1665
	.loh AdrpLdrGotLdr	Lloh1660, Lloh1661, Lloh1663
	.loh AdrpLdrGotLdr	Lloh1658, Lloh1659, Lloh1662
	.loh AdrpLdrGot	Lloh1668, Lloh1669
	.loh AdrpLdrGotLdr	Lloh1670, Lloh1671, Lloh1672
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_demo_status.cold.1
_esp_demo_status.cold.1:                ; @esp_demo_status.cold.1
	.cfi_startproc
; %bb.0:
	b	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function espdemo_ctor.cold.1
_espdemo_ctor.cold.1:                   ; @espdemo_ctor.cold.1
	.cfi_startproc
; %bb.0:
	b	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_demo_handle.cold.1
_esp_demo_handle.cold.1:                ; @esp_demo_handle.cold.1
	.cfi_startproc
; %bb.0:
	b	_OUTLINED_FUNCTION_0
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_0
_OUTLINED_FUNCTION_0:                   ; @OUTLINED_FUNCTION_0 Tail Call
	.cfi_startproc
; %bb.0:
	adrp	x0, _esp_init_defaults.once@PAGE
	add	x0, x0, _esp_init_defaults.once@PAGEOFF
	adrp	x1, ___block_literal_global.119@PAGE
	add	x1, x1, ___block_literal_global.119@PAGEOFF
	b	_dispatch_once
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"EspDemoWindow"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_EspDemoWindow"
__OBJC_METACLASS_RO_$_EspDemoWindow:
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
	.globl	_OBJC_METACLASS_$_EspDemoWindow ; @"OBJC_METACLASS_$_EspDemoWindow"
	.p2align	3, 0x0
_OBJC_METACLASS_$_EspDemoWindow:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_EspDemoWindow@AUTH(da,25080,addr)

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
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_EspDemoWindow"
__OBJC_$_INSTANCE_METHODS_EspDemoWindow:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[EspDemoWindow hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[EspDemoWindow pointInside:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_EspDemoWindow"
__OBJC_CLASS_RO_$_EspDemoWindow:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_EspDemoWindow@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_EspDemoWindow     ; @"OBJC_CLASS_$_EspDemoWindow"
	.p2align	3, 0x0
_OBJC_CLASS_$_EspDemoWindow:
	.quad	_OBJC_METACLASS_$_EspDemoWindow@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_EspDemoWindow@AUTH(da,25080,addr)

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.3:                   ; @OBJC_CLASS_NAME_.3
	.asciz	"EspDemoRootView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_EspDemoRootView"
__OBJC_METACLASS_RO_$_EspDemoRootView:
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
	.globl	_OBJC_METACLASS_$_EspDemoRootView ; @"OBJC_METACLASS_$_EspDemoRootView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_EspDemoRootView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_EspDemoRootView@AUTH(da,25080,addr)

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_EspDemoRootView"
__OBJC_$_INSTANCE_METHODS_EspDemoRootView:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[EspDemoRootView hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[EspDemoRootView pointInside:withEvent:]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_EspDemoRootView"
__OBJC_CLASS_RO_$_EspDemoRootView:
	.long	128                             ; 0x80
	.long	8                               ; 0x8
	.long	8                               ; 0x8
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.3
	.quad	__OBJC_$_INSTANCE_METHODS_EspDemoRootView@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_EspDemoRootView   ; @"OBJC_CLASS_$_EspDemoRootView"
	.p2align	3, 0x0
_OBJC_CLASS_$_EspDemoRootView:
	.quad	_OBJC_METACLASS_$_EspDemoRootView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_EspDemoRootView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"[espdemo] EspDemo tweak loaded (g_rl_ready=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.5:                               ; @.str.5
	.asciz	"EspDemo"

l_.str.6:                               ; @.str.6
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.6
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___espdemo_ctor_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.7:                               ; @.str.7
	.asciz	"autoStart"

l_.str.9:                               ; @.str.9
	.asciz	"[espdemo] autoStart is on: starting dummy ESP demo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.10
l__unnamed_cfstring_.10:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.9
	.quad	50                              ; 0x32

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.12
___block_literal_global.12:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___espdemo_ctor_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.14:                              ; @.str.14
	.asciz	"[espdemo] autoStart exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.15
l__unnamed_cfstring_.15:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.14
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.17:                              ; @.str.17
	.asciz	"[espdemo] constructor exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.18
l__unnamed_cfstring_.18:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.17
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.20:                              ; @.str.20
	.asciz	"enabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.21
l__unnamed_cfstring_.21:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.20
	.quad	7                               ; 0x7

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.21

	.p2align	3, 0x0                          ; @_unnamed_array_storage.22
__unnamed_array_storage.22:
	.quad	___kCFBooleanTrue

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_
l__unnamed_nsdictionary_:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	1                               ; 0x1
	.quad	__unnamed_array_storage
	.quad	__unnamed_array_storage.22

	.section	__TEXT,__cstring,cstring_literals
l_.str.24:                              ; @.str.24
	.asciz	"ok"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.25
l__unnamed_cfstring_.25:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.24
	.quad	2                               ; 0x2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__cstring,cstring_literals
l_.str.30:                              ; @.str.30
	.asciz	"error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.31
l__unnamed_cfstring_.31:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.30
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"not injected: tap Inject on the Log tab first (or run_action inject)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.34
l__unnamed_cfstring_.34:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.33
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.36:                              ; @.str.36
	.asciz	"running"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.37
l__unnamed_cfstring_.37:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.36
	.quad	7                               ; 0x7

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSNumber

.zerofill __DATA,__bss,_gRunning,1,0    ; @gRunning
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	8                               ; 0x8

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.43"
_OBJC_CLASSLIST_REFERENCES_$_.43:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"mode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.48
l__unnamed_cfstring_.48:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.47
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.49"
_OBJC_CLASSLIST_REFERENCES_$_.49:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

	.section	__TEXT,__cstring,cstring_literals
l_.str.53:                              ; @.str.53
	.asciz	"canvas"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.54
l__unnamed_cfstring_.54:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.53
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__cstring,cstring_literals
l_.str.58:                              ; @.str.58
	.asciz	"layers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.59
l__unnamed_cfstring_.59:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.58
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.61:                              ; @.str.61
	.asciz	"image"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.62
l__unnamed_cfstring_.62:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.61
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.64:                              ; @.str.64
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.65
l__unnamed_cfstring_.65:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.64
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.67:                              ; @.str.67
	.asciz	"mode must be one of: canvas, layers, image, scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.68
l__unnamed_cfstring_.68:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.67
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.70:                              ; @.str.70
	.asciz	"requestedMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.71
l__unnamed_cfstring_.71:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.70
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gMode,8,3       ; @gMode
	.section	__TEXT,__cstring,cstring_literals
l_.str.73:                              ; @.str.73
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.74
l__unnamed_cfstring_.74:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.73
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.76:                              ; @.str.76
	.asciz	"scene mode is investigation-only in this build (MilkyWay-type scene hosting: see ESPDEMO.md); use canvas, layers or image"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.77
l__unnamed_cfstring_.77:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.76
	.quad	121                             ; 0x79

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"[espdemo] scene mode requested: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	34                              ; 0x22

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"investigation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.86
	.quad	13                              ; 0xd

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.88"
_OBJC_CLASSLIST_REFERENCES_$_.88:
	.quad	_OBJC_CLASS_$_NSNull

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.89:               ; @OBJC_METH_VAR_NAME_.89
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.90
_OBJC_SELECTOR_REFERENCES_.90:
	.quad	l_OBJC_METH_VAR_NAME_.89

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"entities"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.95:                              ; @.str.95
	.asciz	"fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.96
l__unnamed_cfstring_.96:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.95
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.98:                              ; @.str.98
	.asciz	"stats"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.99
l__unnamed_cfstring_.99:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.98
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.101:                             ; @.str.101
	.asciz	"stopped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.102
l__unnamed_cfstring_.102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.101
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gRequestedMode,8,3 ; @gRequestedMode
.zerofill __DATA,__bss,_gEntities,4,2   ; @gEntities
.zerofill __DATA,__bss,_gEntsReady,1,0  ; @gEntsReady
.zerofill __DATA,__bss,_gTargetFPS,4,2  ; @gTargetFPS
.zerofill __DATA,__bss,_gShowStats,1,0  ; @gShowStats
	.section	__TEXT,__cstring,cstring_literals
l_.str.104:                             ; @.str.104
	.asciz	"esp_demo could not start"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.105
l__unnamed_cfstring_.105:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.104
	.quad	24                              ; 0x18

.zerofill __DATA,__bss,_gFallbackNote,8,3 ; @gFallbackNote
	.section	__TEXT,__cstring,cstring_literals
l_.str.107:                             ; @.str.107
	.asciz	"mode switch failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.108
l__unnamed_cfstring_.108:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.107
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.110:                             ; @.str.110
	.asciz	"[espdemo] mode switched: requested=%@ actual=%@%@%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.111
l__unnamed_cfstring_.111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.110
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.113:                             ; @.str.113
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.114
l__unnamed_cfstring_.114:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.113
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	" fallback="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.117
l__unnamed_cfstring_.117:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.116
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gTimer,8,3      ; @gTimer
.zerofill __DATA,__bss,_gCanvasError,8,3 ; @gCanvasError
.zerofill __DATA,__bss,_gTitleLast,8,3  ; @gTitleLast
.zerofill __DATA,__bss,_gLayerBoxes,8,3 ; @gLayerBoxes
.zerofill __DATA,__bss,_gLayerSnaps,8,3 ; @gLayerSnaps
.zerofill __DATA,__bss,_gLayerNames,8,3 ; @gLayerNames
.zerofill __DATA,__bss,_gLayerHpBgs,8,3 ; @gLayerHpBgs
.zerofill __DATA,__bss,_gLayerHpFills,8,3 ; @gLayerHpFills
.zerofill __DATA,__bss,_gLayerStatsLabel,8,3 ; @gLayerStatsLabel
.zerofill __DATA,__bss,_gPaletteColors,8,3 ; @gPaletteColors
.zerofill __DATA,__bss,_gSnapColor,8,3  ; @gSnapColor
.zerofill __DATA,__bss,_gHpBgColor,8,3  ; @gHpBgColor
.zerofill __DATA,__bss,_gHpGoodColor,8,3 ; @gHpGoodColor
.zerofill __DATA,__bss,_gHpMidColor,8,3 ; @gHpMidColor
.zerofill __DATA,__bss,_gHpBadColor,8,3 ; @gHpBadColor
.zerofill __DATA,__bss,_gTextColor,8,3  ; @gTextColor
.zerofill __DATA,__bss,_gClearColor,8,3 ; @gClearColor
.zerofill __DATA,__bss,_gImageLayer,8,3 ; @gImageLayer
.zerofill __DATA,__bss,_gCanvasWebView,8,3 ; @gCanvasWebView
.zerofill __DATA,__bss,_gCanvasHTML,8,3 ; @gCanvasHTML
.zerofill __DATA,__bss,_esp_init_defaults.once,8,3 ; @esp_init_defaults.once
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.119
___block_literal_global.119:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___esp_init_defaults_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

.zerofill __DATA,__bss,_gImageScale,8,3 ; @gImageScale
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.120"
_OBJC_CLASSLIST_REFERENCES_$_.120:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.121:              ; @OBJC_METH_VAR_NAME_.121
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.122
_OBJC_SELECTOR_REFERENCES_.122:
	.quad	l_OBJC_METH_VAR_NAME_.121

	.section	__TEXT,__cstring,cstring_literals
l_.str.124:                             ; @.str.124
	.asciz	"targetFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.125
l__unnamed_cfstring_.125:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.124
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gFPS,8,3        ; @gFPS
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

.zerofill __DATA,__bss,_gFrameMs,8,3    ; @gFrameMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"frame_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gDrawMs,8,3     ; @gDrawMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.132:                             ; @.str.132
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.133
l__unnamed_cfstring_.133:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.132
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gLoopFps,8,3    ; @gLoopFps
	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"loop_fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gRenderMs,8,3   ; @gRenderMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.asciz	"render_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.139
l__unnamed_cfstring_.139:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.138
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gEncodeMs,8,3   ; @gEncodeMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.141:                             ; @.str.141
	.asciz	"encode_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gXferMs,8,3     ; @gXferMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"xfer_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gSendMs,8,3     ; @gSendMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.147:                             ; @.str.147
	.asciz	"send_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.148
l__unnamed_cfstring_.148:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.147
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gJsFps,8,3      ; @gJsFps
	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"js_fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gJsDrawMs,8,3   ; @gJsDrawMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"js_draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gJsN,4,2        ; @gJsN
	.section	__TEXT,__cstring,cstring_literals
l_.str.156:                             ; @.str.156
	.asciz	"js_n"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.157
l__unnamed_cfstring_.157:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.156
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gLastPNGBytes,8,3 ; @gLastPNGBytes
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.159
_OBJC_SELECTOR_REFERENCES_.159:
	.quad	l_OBJC_METH_VAR_NAME_.158

	.section	__TEXT,__cstring,cstring_literals
l_.str.161:                             ; @.str.161
	.asciz	"png_bytes"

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
	.asciz	"image_scale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gCanvasReady,1,0 ; @gCanvasReady
	.section	__TEXT,__cstring,cstring_literals
l_.str.167:                             ; @.str.167
	.asciz	"canvas_ready"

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
	.asciz	"canvas_error"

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
	.asciz	"fallback"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.177
l__unnamed_cfstring_.177:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.176
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gFrames,8,3     ; @gFrames
	.section	__TEXT,__cstring,cstring_literals
l_.str.179:                             ; @.str.179
	.asciz	"frames"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.180
l__unnamed_cfstring_.180:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.179
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.182:                             ; @.str.182
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.183
l__unnamed_cfstring_.183:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.182
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"0x%llx"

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
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.188
_OBJC_SELECTOR_REFERENCES_.188:
	.quad	l_OBJC_METH_VAR_NAME_.187

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.189:              ; @OBJC_METH_VAR_NAME_.189
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.190
_OBJC_SELECTOR_REFERENCES_.190:
	.quad	l_OBJC_METH_VAR_NAME_.189

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"EspDemoWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"level"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.200:              ; @OBJC_METH_VAR_NAME_.200
	.asciz	"windowLevel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.201
_OBJC_SELECTOR_REFERENCES_.201:
	.quad	l_OBJC_METH_VAR_NAME_.200

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.204
l__unnamed_cfstring_.204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.203
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.205:              ; @OBJC_METH_VAR_NAME_.205
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.206
_OBJC_SELECTOR_REFERENCES_.206:
	.quad	l_OBJC_METH_VAR_NAME_.205

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.207:              ; @OBJC_METH_VAR_NAME_.207
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.208
_OBJC_SELECTOR_REFERENCES_.208:
	.quad	l_OBJC_METH_VAR_NAME_.207

	.section	__TEXT,__cstring,cstring_literals
l_.str.210:                             ; @.str.210
	.asciz	"userInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.211
l__unnamed_cfstring_.211:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.210
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.212:              ; @OBJC_METH_VAR_NAME_.212
	.asciz	"isUserInteractionEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.213
_OBJC_SELECTOR_REFERENCES_.213:
	.quad	l_OBJC_METH_VAR_NAME_.212

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.217
_OBJC_SELECTOR_REFERENCES_.217:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.219:                             ; @.str.219
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.220
l__unnamed_cfstring_.220:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.219
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.222:                             ; @.str.222
	.asciz	"name"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.223
l__unnamed_cfstring_.223:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.222
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.225:                             ; @.str.225
	.asciz	"available"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.226
l__unnamed_cfstring_.226:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.225
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.228:                             ; @.str.228
	.asciz	"note"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.229
l__unnamed_cfstring_.229:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.228
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.231:                             ; @.str.231
	.asciz	"WKWebView + HTML canvas; falls back to layers if WebKit cannot be loaded in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.232
l__unnamed_cfstring_.232:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.231
	.quad	87                              ; 0x57

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.234
__unnamed_array_storage.234:
	.quad	l__unnamed_cfstring_.226
	.quad	l__unnamed_cfstring_.223
	.quad	l__unnamed_cfstring_.229

	.p2align	3, 0x0                          ; @_unnamed_array_storage.235
__unnamed_array_storage.235:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.54
	.quad	l__unnamed_cfstring_.232

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.236
l__unnamed_nsdictionary_.236:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.234
	.quad	__unnamed_array_storage.235

	.section	__TEXT,__cstring,cstring_literals
l_.str.238:                             ; @.str.238
	.asciz	"per-entity SpringBoard UIView/UILabel/CAShapeLayer updated via the pump every frame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.239
l__unnamed_cfstring_.239:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.238
	.quad	83                              ; 0x53

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.241
__unnamed_array_storage.241:
	.quad	l__unnamed_cfstring_.226
	.quad	l__unnamed_cfstring_.223
	.quad	l__unnamed_cfstring_.229

	.p2align	3, 0x0                          ; @_unnamed_array_storage.242
__unnamed_array_storage.242:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.59
	.quad	l__unnamed_cfstring_.239

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.243
l__unnamed_nsdictionary_.243:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.241
	.quad	__unnamed_array_storage.242

	.section	__TEXT,__cstring,cstring_literals
l_.str.245:                             ; @.str.245
	.asciz	"app-side CoreGraphics bitmap + PNG, one CALayer.contents update per frame (Bridge NSData limit 256 KiB; auto-downscales)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	120                             ; 0x78

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.248
__unnamed_array_storage.248:
	.quad	l__unnamed_cfstring_.226
	.quad	l__unnamed_cfstring_.223
	.quad	l__unnamed_cfstring_.229

	.p2align	3, 0x0                          ; @_unnamed_array_storage.249
__unnamed_array_storage.249:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.62
	.quad	l__unnamed_cfstring_.246

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.250
l__unnamed_nsdictionary_.250:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.248
	.quad	__unnamed_array_storage.249

	.section	__TEXT,__cstring,cstring_literals
l_.str.252:                             ; @.str.252
	.asciz	"investigation only (MilkyWay-type scene hosting; see ESPDEMO.md)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.253
l__unnamed_cfstring_.253:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.252
	.quad	64                              ; 0x40

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.255
__unnamed_array_storage.255:
	.quad	l__unnamed_cfstring_.226
	.quad	l__unnamed_cfstring_.223
	.quad	l__unnamed_cfstring_.229

	.p2align	3, 0x0                          ; @_unnamed_array_storage.256
__unnamed_array_storage.256:
	.quad	___kCFBooleanFalse
	.quad	l__unnamed_cfstring_.65
	.quad	l__unnamed_cfstring_.253

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.257
l__unnamed_nsdictionary_.257:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.255
	.quad	__unnamed_array_storage.256

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.258
__unnamed_array_storage.258:
	.quad	l__unnamed_nsdictionary_.236
	.quad	l__unnamed_nsdictionary_.243
	.quad	l__unnamed_nsdictionary_.250
	.quad	l__unnamed_nsdictionary_.257

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage.258

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"modes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.262:                             ; @.str.262
	.asciz	"mode"

l_.str.263:                             ; @.str.263
	.asciz	"entities"

l_.str.264:                             ; @.str.264
	.asciz	"fps"

l_.str.265:                             ; @.str.265
	.asciz	"stats"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.266:              ; @OBJC_METH_VAR_NAME_.266
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.267
_OBJC_SELECTOR_REFERENCES_.267:
	.quad	l_OBJC_METH_VAR_NAME_.266

	.section	__TEXT,__cstring,cstring_literals
l_.str.269:                             ; @.str.269
	.asciz	"[espdemo] stop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.270
l__unnamed_cfstring_.270:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.269
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.272:                             ; @.str.272
	.asciz	"true"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.273
l__unnamed_cfstring_.273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.272
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"yes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.276
l__unnamed_cfstring_.276:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.275
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"on"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.284:                             ; @.str.284
	.asciz	"false"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.285
l__unnamed_cfstring_.285:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.284
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"no"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"off"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.293:                             ; @.str.293
	.asciz	"0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.294
l__unnamed_cfstring_.294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.293
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.295:              ; @OBJC_METH_VAR_NAME_.295
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.296
_OBJC_SELECTOR_REFERENCES_.296:
	.quad	l_OBJC_METH_VAR_NAME_.295

.zerofill __DATA,__bss,_gEnts,17600,3   ; @gEnts
	.section	__TEXT,__cstring,cstring_literals
l_.str.298:                             ; @.str.298
	.asciz	"[espdemo] start mode=%@ requested=%@ entities=%d target_fps=%d stats=%d%@%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.299
l__unnamed_cfstring_.299:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.298
	.quad	75                              ; 0x4b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.300:              ; @OBJC_METH_VAR_NAME_.300
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.301
_OBJC_SELECTOR_REFERENCES_.301:
	.quad	l_OBJC_METH_VAR_NAME_.300

	.section	__TEXT,__cstring,cstring_literals
l_.str.303:                             ; @.str.303
	.asciz	"[espdemo] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.304
l__unnamed_cfstring_.304:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.303
	.quad	19                              ; 0x13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.305:              ; @OBJC_METH_VAR_NAME_.305
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.306
_OBJC_SELECTOR_REFERENCES_.306:
	.quad	l_OBJC_METH_VAR_NAME_.305

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.307:              ; @OBJC_METH_VAR_NAME_.307
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.308
_OBJC_SELECTOR_REFERENCES_.308:
	.quad	l_OBJC_METH_VAR_NAME_.307

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.309:              ; @OBJC_METH_VAR_NAME_.309
	.asciz	"removeFromSuperlayer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.310
_OBJC_SELECTOR_REFERENCES_.310:
	.quad	l_OBJC_METH_VAR_NAME_.309

	.section	__TEXT,__cstring,cstring_literals
l_.str.312:                             ; @.str.312
	.asciz	"[espdemo] layers teardown: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.313
l__unnamed_cfstring_.313:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.312
	.quad	29                              ; 0x1d

.zerofill __DATA,__bss,_gImageLayerRemote,8,3 ; @gImageLayerRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.314:                             ; @.str.314
	.asciz	"setContents:"

l_.str.316:                             ; @.str.316
	.asciz	"[espdemo] canvas teardown: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.317
l__unnamed_cfstring_.317:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.316
	.quad	29                              ; 0x1d

.zerofill __DATA,__bss,_gCanvasWebViewRemote,8,3 ; @gCanvasWebViewRemote
.zerofill __DATA,__bss,_gCanvasTitleSeen,1,0 ; @gCanvasTitleSeen
	.section	__TEXT,__cstring,cstring_literals
l_.str.319:                             ; @.str.319
	.asciz	"show window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.320
l__unnamed_cfstring_.320:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.319
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.322:                             ; @.str.322
	.asciz	"canvas setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.323
l__unnamed_cfstring_.323:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.322
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.325:                             ; @.str.325
	.asciz	"[espdemo] canvas unavailable: %@; falling back to layers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.326
l__unnamed_cfstring_.326:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.325
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.328:                             ; @.str.328
	.asciz	"image mode setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.329
l__unnamed_cfstring_.329:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.328
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.331:                             ; @.str.331
	.asciz	"layers mode setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.332
l__unnamed_cfstring_.332:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.331
	.quad	21                              ; 0x15

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.333"
_OBJC_CLASSLIST_REFERENCES_$_.333:
	.quad	_OBJC_CLASS_$_EspDemoWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.334:              ; @OBJC_METH_VAR_NAME_.334
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.335
_OBJC_SELECTOR_REFERENCES_.335:
	.quad	l_OBJC_METH_VAR_NAME_.334

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.336"
_OBJC_CLASSLIST_REFERENCES_$_.336:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.337:              ; @OBJC_METH_VAR_NAME_.337
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.338
_OBJC_SELECTOR_REFERENCES_.338:
	.quad	l_OBJC_METH_VAR_NAME_.337

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.339:              ; @OBJC_METH_VAR_NAME_.339
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.340
_OBJC_SELECTOR_REFERENCES_.340:
	.quad	l_OBJC_METH_VAR_NAME_.339

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.341:              ; @OBJC_METH_VAR_NAME_.341
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.342
_OBJC_SELECTOR_REFERENCES_.342:
	.quad	l_OBJC_METH_VAR_NAME_.341

	.section	__TEXT,__cstring,cstring_literals
l_.str.344:                             ; @.str.344
	.asciz	"EspDemo overlay window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.345
l__unnamed_cfstring_.345:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.344
	.quad	43                              ; 0x2b

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.346"
_OBJC_CLASSLIST_REFERENCES_$_.346:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.347:              ; @OBJC_METH_VAR_NAME_.347
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.348
_OBJC_SELECTOR_REFERENCES_.348:
	.quad	l_OBJC_METH_VAR_NAME_.347

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.349:              ; @OBJC_METH_VAR_NAME_.349
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.350
_OBJC_SELECTOR_REFERENCES_.350:
	.quad	l_OBJC_METH_VAR_NAME_.349

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.352
_OBJC_SELECTOR_REFERENCES_.352:
	.quad	l_OBJC_METH_VAR_NAME_.351

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.353:              ; @OBJC_METH_VAR_NAME_.353
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.354
_OBJC_SELECTOR_REFERENCES_.354:
	.quad	l_OBJC_METH_VAR_NAME_.353

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.355:              ; @OBJC_METH_VAR_NAME_.355
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.356
_OBJC_SELECTOR_REFERENCES_.356:
	.quad	l_OBJC_METH_VAR_NAME_.355

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.357"
_OBJC_CLASSLIST_REFERENCES_$_.357:
	.quad	_OBJC_CLASS_$_EspDemoRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.359:                             ; @.str.359
	.asciz	"EspDemo root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.360
l__unnamed_cfstring_.360:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.359
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.361:              ; @OBJC_METH_VAR_NAME_.361
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.362
_OBJC_SELECTOR_REFERENCES_.362:
	.quad	l_OBJC_METH_VAR_NAME_.361

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.363:              ; @OBJC_METH_VAR_NAME_.363
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.364
_OBJC_SELECTOR_REFERENCES_.364:
	.quad	l_OBJC_METH_VAR_NAME_.363

	.section	__TEXT,__cstring,cstring_literals
l_.str.366:                             ; @.str.366
	.asciz	"EspDemo window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.367
l__unnamed_cfstring_.367:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.366
	.quad	18                              ; 0x12

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.368"
_OBJC_CLASSLIST_REFERENCES_$_.368:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.section	__TEXT,__cstring,cstring_literals
l_.str.372:                             ; @.str.372
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.373
l__unnamed_cfstring_.373:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.372
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.374:              ; @OBJC_METH_VAR_NAME_.374
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.375
_OBJC_SELECTOR_REFERENCES_.375:
	.quad	l_OBJC_METH_VAR_NAME_.374

	.section	__TEXT,__cstring,cstring_literals
l_.str.377:                             ; @.str.377
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.378
l__unnamed_cfstring_.378:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.377
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.380:                             ; @.str.380
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.381
l__unnamed_cfstring_.381:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.380
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.383
__unnamed_array_storage.383:
	.quad	l__unnamed_cfstring_.378
	.quad	l__unnamed_cfstring_.381

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.384
l__unnamed_nsarray_.384:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.383

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.385"
_OBJC_CLASSLIST_REFERENCES_$_.385:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.387:                             ; @.str.387
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.388
l__unnamed_cfstring_.388:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.387
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.389:              ; @OBJC_METH_VAR_NAME_.389
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.390
_OBJC_SELECTOR_REFERENCES_.390:
	.quad	l_OBJC_METH_VAR_NAME_.389

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.391:              ; @OBJC_METH_VAR_NAME_.391
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.392
_OBJC_SELECTOR_REFERENCES_.392:
	.quad	l_OBJC_METH_VAR_NAME_.391

	.section	__TEXT,__cstring,cstring_literals
l_.str.394:                             ; @.str.394
	.asciz	"[espdemo] active scene lookup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.395
l__unnamed_cfstring_.395:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.394
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.397:                             ; @.str.397
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.398
l__unnamed_cfstring_.398:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.397
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.400:                             ; @.str.400
	.asciz	"WKWebView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.401
l__unnamed_cfstring_.401:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.400
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.403:                             ; @.str.403
	.asciz	"WKWebViewConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.404
l__unnamed_cfstring_.404:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.403
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.405:                             ; @.str.405
	.asciz	"dlopen"

l_.str.406:                             ; @.str.406
	.asciz	"/System/Library/Frameworks/WebKit.framework/WebKit"

l_.str.408:                             ; @.str.408
	.asciz	"[espdemo] canvas: WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.409
l__unnamed_cfstring_.409:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.408
	.quad	108                             ; 0x6c

	.section	__TEXT,__cstring,cstring_literals
l_.str.410:                             ; @.str.410
	.asciz	"yes"

l_.str.411:                             ; @.str.411
	.asciz	"no"

l_.str.413:                             ; @.str.413
	.asciz	"WKWebView is not available in SpringBoard (WebKit could not be loaded)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.414
l__unnamed_cfstring_.414:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.413
	.quad	70                              ; 0x46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.415:              ; @OBJC_METH_VAR_NAME_.415
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.416
_OBJC_SELECTOR_REFERENCES_.416:
	.quad	l_OBJC_METH_VAR_NAME_.415

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.417:              ; @OBJC_METH_VAR_NAME_.417
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.418
_OBJC_SELECTOR_REFERENCES_.418:
	.quad	l_OBJC_METH_VAR_NAME_.417

	.section	__TEXT,__cstring,cstring_literals
l_.str.420:                             ; @.str.420
	.asciz	"WKWebViewConfiguration could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.421
l__unnamed_cfstring_.421:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.420
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.422:              ; @OBJC_METH_VAR_NAME_.422
	.asciz	"initWithFrame:configuration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.423
_OBJC_SELECTOR_REFERENCES_.423:
	.quad	l_OBJC_METH_VAR_NAME_.422

	.section	__TEXT,__cstring,cstring_literals
l_.str.425:                             ; @.str.425
	.asciz	"WKWebView -initWithFrame:configuration: returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.426
l__unnamed_cfstring_.426:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.425
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.427:              ; @OBJC_METH_VAR_NAME_.427
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.428
_OBJC_SELECTOR_REFERENCES_.428:
	.quad	l_OBJC_METH_VAR_NAME_.427

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.429:              ; @OBJC_METH_VAR_NAME_.429
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.430
_OBJC_SELECTOR_REFERENCES_.430:
	.quad	l_OBJC_METH_VAR_NAME_.429

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.431:              ; @OBJC_METH_VAR_NAME_.431
	.asciz	"setScrollEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.432
_OBJC_SELECTOR_REFERENCES_.432:
	.quad	l_OBJC_METH_VAR_NAME_.431

	.section	__TEXT,__cstring,cstring_literals
l_.str.434:                             ; @.str.434
	.asciz	"[espdemo] canvas: scrollView setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.435
l__unnamed_cfstring_.435:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.434
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gCanvasStartTime,8,3 ; @gCanvasStartTime
.zerofill __DATA,__bss,_gLastTitlePoll,8,3 ; @gLastTitlePoll
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.436:              ; @OBJC_METH_VAR_NAME_.436
	.asciz	"loadHTMLString:baseURL:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.437
_OBJC_SELECTOR_REFERENCES_.437:
	.quad	l_OBJC_METH_VAR_NAME_.436

	.section	__TEXT,__cstring,cstring_literals
l_.str.439:                             ; @.str.439
	.asciz	"[espdemo] canvas: WKWebView created id=0x%llx bounds=%.0fx%.0f html=%lu chars"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.440
l__unnamed_cfstring_.440:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.439
	.quad	77                              ; 0x4d

	.section	__TEXT,__cstring,cstring_literals
l_.str.442:                             ; @.str.442
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.443
l__unnamed_cfstring_.443:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.442
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.445:                             ; @.str.445
	.asciz	"<!doctype html><html><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1'><style>html,body{margin:0;padding:0;width:100%;height:100%;background:transparent;overflow:hidden}canvas{display:block;width:100vw;height:100vh;background:transparent}</style></head><body><canvas id='c'></canvas><script>var c=document.getElementById('c'),g=c.getContext('2d'),DPR=window.devicePixelRatio||1,W=0,H=0;function fit(){W=window.innerWidth;H=window.innerHeight;c.width=Math.max(1,Math.floor(W*DPR));c.height=Math.max(1,Math.floor(H*DPR));g.setTransform(DPR,0,0,DPR,0,0);}fit();window.addEventListener('resize',fit);var C=['#ff453a','#ff9f0a','#ffd60a','#30d158','#64d2ff','#bf5af2'];var E=[],raf=60,drawAvg=0,last=performance.now(),acc=0,cnt=0,titleT=0;window.__espDraw=function(a){E=a;};window.__espStats=function(){return {fps:raf,draw:drawAvg,n:E.length};};function frame(t){var dt=t-last;last=t;var t0=performance.now();g.clearRect(0,0,W,H);for(var i=0;i<E.length;i++){var e=E[i];g.lineWidth=1;g.strokeStyle='rgba(255,255,255,0.45)';g.beginPath();g.moveTo(W/2,H);g.lineTo(e.x+e.w/2,e.y+e.h);g.stroke();g.lineWidth=1.5;g.strokeStyle=C[i%C.length];g.strokeRect(e.x,e.y,e.w,e.h);g.fillStyle='rgba(0,0,0,0.55)';g.fillRect(e.x,e.y-7,e.w,4);g.fillStyle=e.hp>0.5?'#30d158':(e.hp>0.25?'#ffd60a':'#ff453a');g.fillRect(e.x,e.y-7,e.w*e.hp,4);g.font='bold 11px -apple-system,Helvetica';g.fillStyle='#ffffff';g.fillText('E'+(i+1)+' '+e.d+'m',e.x,e.y-10);}var t1=performance.now();var d=t1-t0;drawAvg=drawAvg?drawAvg*0.8+d*0.2:d;if(dt>0){acc+=dt;cnt++;}if(t-titleT>500){raf=acc>0?cnt*1000/acc:60;acc=0;cnt=0;titleT=t;document.title='fps='+raf.toFixed(1)+';draw='+drawAvg.toFixed(2)+';n='+E.length;}g.font='12px Menlo,monospace';g.fillStyle='#ffffff';g.fillText('ESP canvas '+raf.toFixed(1)+'fps draw '+drawAvg.toFixed(1)+'ms n='+E.length,10,76);requestAnimationFrame(frame);}requestAnimationFrame(frame);</script></body></html>"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.446
l__unnamed_cfstring_.446:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.445
	.quad	1959                            ; 0x7a7

.zerofill __DATA,__bss,_gImageColorSpace,8,3 ; @gImageColorSpace
.zerofill __DATA,__bss,_gImageTooBigWarned,1,0 ; @gImageTooBigWarned
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.447"
_OBJC_CLASSLIST_REFERENCES_$_.447:
	.quad	_OBJC_CLASS_$_CALayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.448:              ; @OBJC_METH_VAR_NAME_.448
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.449
_OBJC_SELECTOR_REFERENCES_.449:
	.quad	l_OBJC_METH_VAR_NAME_.448

	.section	__TEXT,__cstring,cstring_literals
l_.str.451:                             ; @.str.451
	.asciz	"resize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.452
l__unnamed_cfstring_.452:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.451
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.453:              ; @OBJC_METH_VAR_NAME_.453
	.asciz	"setContentsGravity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.454
_OBJC_SELECTOR_REFERENCES_.454:
	.quad	l_OBJC_METH_VAR_NAME_.453

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.455:              ; @OBJC_METH_VAR_NAME_.455
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.456
_OBJC_SELECTOR_REFERENCES_.456:
	.quad	l_OBJC_METH_VAR_NAME_.455

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.457:              ; @OBJC_METH_VAR_NAME_.457
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.458
_OBJC_SELECTOR_REFERENCES_.458:
	.quad	l_OBJC_METH_VAR_NAME_.457

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.459"
_OBJC_CLASSLIST_REFERENCES_$_.459:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.460:              ; @OBJC_METH_VAR_NAME_.460
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.461
_OBJC_SELECTOR_REFERENCES_.461:
	.quad	l_OBJC_METH_VAR_NAME_.460

	.section	__TEXT,__const
	.p2align	3, 0x0                          ; @kEspPalette
_kEspPalette:
	.quad	0x3ff0000000000000              ; double 1
	.quad	0x3fd147ae147ae148              ; double 0.27000000000000002
	.quad	0x3fcd70a3d70a3d71              ; double 0.23000000000000001
	.quad	0x3ff0000000000000              ; double 1
	.quad	0x3fe3d70a3d70a3d7              ; double 0.62
	.quad	0x3fa47ae147ae147b              ; double 0.040000000000000001
	.quad	0x3ff0000000000000              ; double 1
	.quad	0x3feae147ae147ae1              ; double 0.83999999999999997
	.quad	0x3fa47ae147ae147b              ; double 0.040000000000000001
	.quad	0x3fc851eb851eb852              ; double 0.19
	.quad	0x3fea3d70a3d70a3d              ; double 0.81999999999999995
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
	.quad	0x3fd8f5c28f5c28f6              ; double 0.39000000000000001
	.quad	0x3fea3d70a3d70a3d              ; double 0.81999999999999995
	.quad	0x3ff0000000000000              ; double 1
	.quad	0x3fe8000000000000              ; double 0.75
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
	.quad	0x3fee666666666666              ; double 0.94999999999999996

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.462:              ; @OBJC_METH_VAR_NAME_.462
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.463
_OBJC_SELECTOR_REFERENCES_.463:
	.quad	l_OBJC_METH_VAR_NAME_.462

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.464:              ; @OBJC_METH_VAR_NAME_.464
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.465
_OBJC_SELECTOR_REFERENCES_.465:
	.quad	l_OBJC_METH_VAR_NAME_.464

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.466:              ; @OBJC_METH_VAR_NAME_.466
	.asciz	"colorWithWhite:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.467
_OBJC_SELECTOR_REFERENCES_.467:
	.quad	l_OBJC_METH_VAR_NAME_.466

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.468:              ; @OBJC_METH_VAR_NAME_.468
	.asciz	"whiteColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.469
_OBJC_SELECTOR_REFERENCES_.469:
	.quad	l_OBJC_METH_VAR_NAME_.468

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.470"
_OBJC_CLASSLIST_REFERENCES_$_.470:
	.quad	_OBJC_CLASS_$_UILabel

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.471"
_OBJC_CLASSLIST_REFERENCES_$_.471:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.472:              ; @OBJC_METH_VAR_NAME_.472
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.473
_OBJC_SELECTOR_REFERENCES_.473:
	.quad	l_OBJC_METH_VAR_NAME_.472

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.474:              ; @OBJC_METH_VAR_NAME_.474
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.475
_OBJC_SELECTOR_REFERENCES_.475:
	.quad	l_OBJC_METH_VAR_NAME_.474

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.476:              ; @OBJC_METH_VAR_NAME_.476
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.477
_OBJC_SELECTOR_REFERENCES_.477:
	.quad	l_OBJC_METH_VAR_NAME_.476

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.478:              ; @OBJC_METH_VAR_NAME_.478
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.479
_OBJC_SELECTOR_REFERENCES_.479:
	.quad	l_OBJC_METH_VAR_NAME_.478

	.section	__TEXT,__cstring,cstring_literals
l_.str.481:                             ; @.str.481
	.asciz	"ESP layers waiting... n=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.482
l__unnamed_cfstring_.482:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.481
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.483:              ; @OBJC_METH_VAR_NAME_.483
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.484
_OBJC_SELECTOR_REFERENCES_.484:
	.quad	l_OBJC_METH_VAR_NAME_.483

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.485:              ; @OBJC_METH_VAR_NAME_.485
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.486
_OBJC_SELECTOR_REFERENCES_.486:
	.quad	l_OBJC_METH_VAR_NAME_.485

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.487:              ; @OBJC_METH_VAR_NAME_.487
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.488
_OBJC_SELECTOR_REFERENCES_.488:
	.quad	l_OBJC_METH_VAR_NAME_.487

	.section	__TEXT,__cstring,cstring_literals
l_.str.490:                             ; @.str.490
	.asciz	"layers setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.491
l__unnamed_cfstring_.491:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.490
	.quad	16                              ; 0x10

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.492"
_OBJC_CLASSLIST_REFERENCES_$_.492:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.493:              ; @OBJC_METH_VAR_NAME_.493
	.asciz	"setBorderWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.494
_OBJC_SELECTOR_REFERENCES_.494:
	.quad	l_OBJC_METH_VAR_NAME_.493

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.495:              ; @OBJC_METH_VAR_NAME_.495
	.asciz	"setBorderColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.496
_OBJC_SELECTOR_REFERENCES_.496:
	.quad	l_OBJC_METH_VAR_NAME_.495

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.497"
_OBJC_CLASSLIST_REFERENCES_$_.497:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.498:              ; @OBJC_METH_VAR_NAME_.498
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.499
_OBJC_SELECTOR_REFERENCES_.499:
	.quad	l_OBJC_METH_VAR_NAME_.498

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.500:              ; @OBJC_METH_VAR_NAME_.500
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.501
_OBJC_SELECTOR_REFERENCES_.501:
	.quad	l_OBJC_METH_VAR_NAME_.500

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.502:              ; @OBJC_METH_VAR_NAME_.502
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.503
_OBJC_SELECTOR_REFERENCES_.503:
	.quad	l_OBJC_METH_VAR_NAME_.502

.zerofill __DATA,__bss,_gLastTick,8,3   ; @gLastTick
.zerofill __DATA,__bss,_gStatStart,8,3  ; @gStatStart
.zerofill __DATA,__bss,_gStatFrames,8,3 ; @gStatFrames
.zerofill __DATA,__bss,_gStatDrawSum,8,3 ; @gStatDrawSum
.zerofill __DATA,__bss,_gStatRenderSum,8,3 ; @gStatRenderSum
.zerofill __DATA,__bss,_gStatEncodeSum,8,3 ; @gStatEncodeSum
.zerofill __DATA,__bss,_gStatXferSum,8,3 ; @gStatXferSum
.zerofill __DATA,__bss,_gStatSendSum,8,3 ; @gStatSendSum
.zerofill __DATA,__bss,_gSimTime,8,3    ; @gSimTime
	.section	__TEXT,__cstring,cstring_literals
l_.str.505:                             ; @.str.505
	.asciz	"could not create EspDemo timer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.506
l__unnamed_cfstring_.506:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.505
	.quad	30                              ; 0x1e

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.508
___block_literal_global.508:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___esp_schedule_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.510:                             ; @.str.510
	.asciz	"[espdemo] mode=layers fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d primitives=%d layers=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.511
l__unnamed_cfstring_.511:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.510
	.quad	93                              ; 0x5d

	.section	__TEXT,__cstring,cstring_literals
l_.str.513:                             ; @.str.513
	.asciz	"[espdemo] mode=image fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d render_ms=%.2f encode_ms=%.2f xfer_ms=%.2f png_bytes=%lu scale=%.2f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.514
l__unnamed_cfstring_.514:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.513
	.quad	136                             ; 0x88

	.section	__TEXT,__cstring,cstring_literals
l_.str.516:                             ; @.str.516
	.asciz	"[espdemo] mode=canvas fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d loop_fps=%.1f js_fps=%.1f js_draw_ms=%.2f send_ms=%.2f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.517
l__unnamed_cfstring_.517:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.516
	.quad	124                             ; 0x7c

	.section	__TEXT,__cstring,cstring_literals
l_.str.519:                             ; @.str.519
	.asciz	"canvas WebContent did not report a title/ready state within 6 s (WebKit/WebContent may be unavailable in SpringBoard)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.520
l__unnamed_cfstring_.520:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.519
	.quad	117                             ; 0x75

	.section	__TEXT,__cstring,cstring_literals
l_.str.522:                             ; @.str.522
	.asciz	"[espdemo] canvas: %@; falling back to layers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.523
l__unnamed_cfstring_.523:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.522
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.525:                             ; @.str.525
	.asciz	"fallback from canvas to layers failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.526
l__unnamed_cfstring_.526:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.525
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.528:                             ; @.str.528
	.asciz	"[espdemo] mode switched: requested=canvas actual=layers fallback=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.529
l__unnamed_cfstring_.529:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.528
	.quad	67                              ; 0x43

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.530"
_OBJC_CLASSLIST_REFERENCES_$_.530:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.531:              ; @OBJC_METH_VAR_NAME_.531
	.asciz	"bezierPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.532
_OBJC_SELECTOR_REFERENCES_.532:
	.quad	l_OBJC_METH_VAR_NAME_.531

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.533:              ; @OBJC_METH_VAR_NAME_.533
	.asciz	"moveToPoint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.534
_OBJC_SELECTOR_REFERENCES_.534:
	.quad	l_OBJC_METH_VAR_NAME_.533

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.535:              ; @OBJC_METH_VAR_NAME_.535
	.asciz	"addLineToPoint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.536
_OBJC_SELECTOR_REFERENCES_.536:
	.quad	l_OBJC_METH_VAR_NAME_.535

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.537:              ; @OBJC_METH_VAR_NAME_.537
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.538
_OBJC_SELECTOR_REFERENCES_.538:
	.quad	l_OBJC_METH_VAR_NAME_.537

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.539:              ; @OBJC_METH_VAR_NAME_.539
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.540
_OBJC_SELECTOR_REFERENCES_.540:
	.quad	l_OBJC_METH_VAR_NAME_.539

	.section	__TEXT,__cstring,cstring_literals
l_.str.542:                             ; @.str.542
	.asciz	"E%02d %dm"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.543
l__unnamed_cfstring_.543:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.542
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.545:                             ; @.str.545
	.asciz	"layers frame: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.546
l__unnamed_cfstring_.546:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.545
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.547:                             ; @.str.547
	.asciz	"E%02d %dm"

l_.str.548:                             ; @.str.548
	.asciz	"ESP image %.1ffps draw %.1fms n=%d"

l_.str.550:                             ; @.str.550
	.asciz	"[espdemo] image: PNG %lu bytes exceeds Bridge NSData limit (%u); lowering bitmap scale to %.2f (content is stretched to the full window)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.551
l__unnamed_cfstring_.551:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.550
	.quad	136                             ; 0x88

	.section	__TEXT,__cstring,cstring_literals
l_.str.553:                             ; @.str.553
	.asciz	"[espdemo] image: PNG %lu bytes still exceeds Bridge NSData limit at scale %.2f; frame skipped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.554
l__unnamed_cfstring_.554:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.553
	.quad	93                              ; 0x5d

	.section	__TEXT,__cstring,cstring_literals
l_.str.555:                             ; @.str.555
	.asciz	"UIImage"

l_.str.556:                             ; @.str.556
	.asciz	"imageWithData:"

l_.str.557:                             ; @.str.557
	.asciz	"CGImage"

l_.str.559:                             ; @.str.559
	.asciz	"Helvetica-Bold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.560
l__unnamed_cfstring_.560:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.559
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.562:                             ; @.str.562
	.asciz	"[espdemo] canvas: starting per-frame data push after %.1f s (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.563
l__unnamed_cfstring_.563:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.562
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.565:                             ; @.str.565
	.asciz	"seen"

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
	.asciz	"not yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.569
l__unnamed_cfstring_.569:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.568
	.quad	7                               ; 0x7

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.570"
_OBJC_CLASSLIST_REFERENCES_$_.570:
	.quad	_OBJC_CLASS_$_NSMutableString

	.section	__TEXT,__cstring,cstring_literals
l_.str.572:                             ; @.str.572
	.asciz	"__espDraw(["

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.573
l__unnamed_cfstring_.573:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.572
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.574:              ; @OBJC_METH_VAR_NAME_.574
	.asciz	"stringWithString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.575
_OBJC_SELECTOR_REFERENCES_.575:
	.quad	l_OBJC_METH_VAR_NAME_.574

	.section	__TEXT,__cstring,cstring_literals
l_.str.577:                             ; @.str.577
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.578
l__unnamed_cfstring_.578:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.577
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.579:              ; @OBJC_METH_VAR_NAME_.579
	.asciz	"appendString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.580
_OBJC_SELECTOR_REFERENCES_.580:
	.quad	l_OBJC_METH_VAR_NAME_.579

	.section	__TEXT,__cstring,cstring_literals
l_.str.582:                             ; @.str.582
	.asciz	"{\"x\":%.1f,\"y\":%.1f,\"w\":%.1f,\"h\":%.1f,\"d\":%d,\"hp\":%.2f}"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.583
l__unnamed_cfstring_.583:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.582
	.quad	54                              ; 0x36

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.584:              ; @OBJC_METH_VAR_NAME_.584
	.asciz	"appendFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.585
_OBJC_SELECTOR_REFERENCES_.585:
	.quad	l_OBJC_METH_VAR_NAME_.584

	.section	__TEXT,__cstring,cstring_literals
l_.str.587:                             ; @.str.587
	.asciz	"]);"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.588
l__unnamed_cfstring_.588:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.587
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.589:              ; @OBJC_METH_VAR_NAME_.589
	.asciz	"evaluateJavaScript:completionHandler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.590
_OBJC_SELECTOR_REFERENCES_.590:
	.quad	l_OBJC_METH_VAR_NAME_.589

	.section	__TEXT,__cstring,cstring_literals
l_.str.592:                             ; @.str.592
	.asciz	"evaluateJavaScript: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.593
l__unnamed_cfstring_.593:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.592
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.595:                             ; @.str.595
	.asciz	"[espdemo] canvas: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.596
l__unnamed_cfstring_.596:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.595
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.597:              ; @OBJC_METH_VAR_NAME_.597
	.asciz	"title"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.598
_OBJC_SELECTOR_REFERENCES_.598:
	.quad	l_OBJC_METH_VAR_NAME_.597

	.section	__TEXT,__cstring,cstring_literals
l_.str.600:                             ; @.str.600
	.asciz	"[espdemo] canvas: WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.601
l__unnamed_cfstring_.601:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.600
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.603:                             ; @.str.603
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.604
l__unnamed_cfstring_.604:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.603
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.605:              ; @OBJC_METH_VAR_NAME_.605
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.606
_OBJC_SELECTOR_REFERENCES_.606:
	.quad	l_OBJC_METH_VAR_NAME_.605

	.section	__TEXT,__cstring,cstring_literals
l_.str.608:                             ; @.str.608
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.609
l__unnamed_cfstring_.609:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.608
	.quad	1                               ; 0x1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.610"
_OBJC_CLASSLIST_REFERENCES_$_.610:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.611:              ; @OBJC_METH_VAR_NAME_.611
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.612
_OBJC_SELECTOR_REFERENCES_.612:
	.quad	l_OBJC_METH_VAR_NAME_.611

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.613:              ; @OBJC_METH_VAR_NAME_.613
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.614
_OBJC_SELECTOR_REFERENCES_.614:
	.quad	l_OBJC_METH_VAR_NAME_.613

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.615:              ; @OBJC_METH_VAR_NAME_.615
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.616
_OBJC_SELECTOR_REFERENCES_.616:
	.quad	l_OBJC_METH_VAR_NAME_.615

	.section	__TEXT,__cstring,cstring_literals
l_.str.618:                             ; @.str.618
	.asciz	"draw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.619
l__unnamed_cfstring_.619:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.618
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.621:                             ; @.str.621
	.asciz	"n"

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
	.asciz	"ESP layers %.1ffps draw %.1fms n=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.625
l__unnamed_cfstring_.625:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.624
	.quad	35                              ; 0x23

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_EspDemoWindow
	.quad	_OBJC_CLASS_$_EspDemoRootView

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	_espdemo_ctor
	.linker_option "-framework", "UIKit"
	.linker_option "-framework", "FileProvider"
	.linker_option "-framework", "UserNotifications"
	.linker_option "-framework", "Symbols"
	.linker_option "-framework", "CoreImage"
	.linker_option "-framework", "ImageIO"
	.linker_option "-framework", "UIUtilities"
	.linker_option "-framework", "QuartzCore"
	.linker_option "-framework", "CoreVideo"
	.linker_option "-framework", "OpenGLES"
	.linker_option "-framework", "Metal"
	.linker_option "-framework", "IOSurface"
	.linker_option "-framework", "Foundation"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "Security"
	.linker_option "-framework", "CoreText"
	.linker_option "-framework", "CoreGraphics"
	.linker_option "-framework", "CoreFoundation"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"EspDemo"
	.section	__TEXT,__cstring,cstring_literals
l_rl_cn_0:
	.asciz	"EspDemoWindow"
l_rl_sn_0:
	.asciz	"UIWindow"
l_rl_cn_1:
	.asciz	"EspDemoRootView"
l_rl_sn_1:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_EspDemoWindow
	.quad	l_rl_cn_1
	.quad	l_rl_sn_1
	.quad	_OBJC_CLASS_$_EspDemoRootView
.subsections_via_symbols
