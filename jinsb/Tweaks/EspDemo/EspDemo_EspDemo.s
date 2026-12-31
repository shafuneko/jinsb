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
	tbz	x16, #62, Ltmp1275
	brk	#0xc471
Ltmp1275:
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
	tbz	x16, #62, Ltmp1276
	brk	#0xc471
Ltmp1276:
	b	_esp_status_dict
	.loh AdrpLdr	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function esp_status_dict
lCPI5_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_esp_status_dict:                       ; @esp_status_dict
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGE
Lloh6:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGEOFF]
Lloh7:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh8:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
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
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x26, l__unnamed_cfstring_.74@PAGE
Lloh23:
	add	x26, x26, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x2, x26, x8, eq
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
	csel	x2, x26, x8, eq
Lloh28:
	adrp	x3, l__unnamed_cfstring_.71@PAGE
Lloh29:
	add	x3, x3, l__unnamed_cfstring_.71@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.108@PAGE
Lloh33:
	add	x3, x3, l__unnamed_cfstring_.108@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.140@PAGE
Lloh37:
	add	x3, x3, l__unnamed_cfstring_.140@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	adrp	x8, _gShowStats@PAGE
	ldrb	w2, [x8, _gShowStats@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh38:
	adrp	x3, l__unnamed_cfstring_.114@PAGE
Lloh39:
	add	x3, x3, l__unnamed_cfstring_.114@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh40:
	adrp	x8, _gFPS@PAGE
Lloh41:
	ldr	d0, [x8, _gFPS@PAGEOFF]
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.142@PAGE
Lloh43:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.142@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh44:
	adrp	x3, l__unnamed_cfstring_.111@PAGE
Lloh45:
	add	x3, x3, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.145@PAGE
Lloh49:
	add	x3, x3, l__unnamed_cfstring_.145@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.148@PAGE
Lloh53:
	add	x3, x3, l__unnamed_cfstring_.148@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.151@PAGE
Lloh57:
	add	x3, x3, l__unnamed_cfstring_.151@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.154@PAGE
Lloh61:
	add	x3, x3, l__unnamed_cfstring_.154@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.157@PAGE
Lloh65:
	add	x3, x3, l__unnamed_cfstring_.157@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.160@PAGE
Lloh69:
	add	x3, x3, l__unnamed_cfstring_.160@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.163@PAGE
Lloh73:
	add	x3, x3, l__unnamed_cfstring_.163@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.166@PAGE
Lloh77:
	add	x3, x3, l__unnamed_cfstring_.166@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.169@PAGE
Lloh81:
	add	x3, x3, l__unnamed_cfstring_.169@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.172@PAGE
Lloh85:
	add	x3, x3, l__unnamed_cfstring_.172@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh86:
	adrp	x8, _gLastPNGBytes@PAGE
Lloh87:
	ldr	x2, [x8, _gLastPNGBytes@PAGEOFF]
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.174@PAGE
Lloh89:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.174@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh90:
	adrp	x3, l__unnamed_cfstring_.177@PAGE
Lloh91:
	add	x3, x3, l__unnamed_cfstring_.177@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.180@PAGE
Lloh95:
	add	x3, x3, l__unnamed_cfstring_.180@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	adrp	x8, _gCanvasReady@PAGE
	ldrb	w2, [x8, _gCanvasReady@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh96:
	adrp	x3, l__unnamed_cfstring_.183@PAGE
Lloh97:
	add	x3, x3, l__unnamed_cfstring_.183@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	adrp	x25, _gLastTitleChange@PAGE
	ldr	d0, [x25, _gLastTitleChange@PAGEOFF]
	fcmp	d0, #0.0
	b.le	LBB5_2
; %bb.1:
	ldr	x24, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_CACurrentMediaTime
	ldr	d1, [x25, _gLastTitleChange@PAGEOFF]
	fsub	d0, d0, d1
Lloh98:
	adrp	x8, lCPI5_0@PAGE
Lloh99:
	ldr	d1, [x8, lCPI5_0@PAGEOFF]
	fmul	d0, d0, d1
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh100:
	adrp	x3, l__unnamed_cfstring_.187@PAGE
Lloh101:
	add	x3, x3, l__unnamed_cfstring_.187@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	b	LBB5_3
LBB5_2:
Lloh102:
	adrp	x2, l__unnamed_nsconstantintegernumber_@PAGE
Lloh103:
	add	x2, x2, l__unnamed_nsconstantintegernumber_@PAGEOFF
Lloh104:
	adrp	x3, l__unnamed_cfstring_.187@PAGE
Lloh105:
	add	x3, x3, l__unnamed_cfstring_.187@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
LBB5_3:
Lloh106:
	adrp	x8, _gCanvasError@PAGE
Lloh107:
	ldr	x8, [x8, _gCanvasError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x26, x8, eq
Lloh108:
	adrp	x3, l__unnamed_cfstring_.190@PAGE
Lloh109:
	add	x3, x3, l__unnamed_cfstring_.190@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh110:
	adrp	x8, _gFallbackNote@PAGE
Lloh111:
	ldr	x8, [x8, _gFallbackNote@PAGEOFF]
	cmp	x8, #0
	csel	x2, x26, x8, eq
Lloh112:
	adrp	x3, l__unnamed_cfstring_.193@PAGE
Lloh113:
	add	x3, x3, l__unnamed_cfstring_.193@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh114:
	adrp	x8, _gLastError@PAGE
Lloh115:
	ldr	x8, [x8, _gLastError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x26, x8, eq
Lloh116:
	adrp	x3, l__unnamed_cfstring_.196@PAGE
Lloh117:
	add	x3, x3, l__unnamed_cfstring_.196@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh118:
	adrp	x8, _gFrames@PAGE
Lloh119:
	ldr	x2, [x8, _gFrames@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh120:
	adrp	x3, l__unnamed_cfstring_.199@PAGE
Lloh121:
	add	x3, x3, l__unnamed_cfstring_.199@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh122:
	adrp	x8, _gDroppedSends@PAGE
Lloh123:
	ldr	x2, [x8, _gDroppedSends@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh124:
	adrp	x3, l__unnamed_cfstring_.202@PAGE
Lloh125:
	add	x3, x3, l__unnamed_cfstring_.202@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh126:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh127:
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh128:
	adrp	x3, l__unnamed_cfstring_.205@PAGE
Lloh129:
	add	x3, x3, l__unnamed_cfstring_.205@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh130:
	adrp	x8, _gFootprintMB@PAGE
Lloh131:
	ldr	w2, [x8, _gFootprintMB@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh132:
	adrp	x3, l__unnamed_cfstring_.208@PAGE
Lloh133:
	add	x3, x3, l__unnamed_cfstring_.208@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
Lloh134:
	adrp	x2, l__unnamed_nsconstantintegernumber_.210@PAGE
Lloh135:
	add	x2, x2, l__unnamed_nsconstantintegernumber_.210@PAGEOFF
Lloh136:
	adrp	x3, l__unnamed_cfstring_.213@PAGE
Lloh137:
	add	x3, x3, l__unnamed_cfstring_.213@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh138:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh139:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh140:
	adrp	x3, l__unnamed_cfstring_.216@PAGE
Lloh141:
	add	x3, x3, l__unnamed_cfstring_.216@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x23, _gWin@PAGE
	ldr	x0, [x23, _gWin@PAGEOFF]
	cbz	x0, LBB5_18
; %bb.4:
Lloh142:
	adrp	x8, _gRoot@PAGE
Lloh143:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB5_18
; %bb.5:
Ltmp0:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp1:
; %bb.6:
	ldr	x0, [x23, _gWin@PAGEOFF]
	str	xzr, [sp, #104]
Ltmp3:
	add	x1, sp, #104
	bl	_esp_probe_remote_hit_test
	str	w0, [sp, #88]                   ; 4-byte Folded Spill
Ltmp4:
; %bb.7:
	ldr	x0, [sp, #104]
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	bl	_objc_retain
	ldr	x24, [x23, _gWin@PAGEOFF]
	adrp	x25, _gBounds.0@PAGE
	ldr	d0, [x25, _gBounds.0@PAGEOFF]
	adrp	x28, _gBounds.1@PAGE
	ldr	d1, [x28, _gBounds.1@PAGEOFF]
	adrp	x26, _gBounds.2@PAGE
	ldr	d2, [x26, _gBounds.2@PAGEOFF]
	adrp	x23, _gBounds.3@PAGE
	ldr	d3, [x23, _gBounds.3@PAGEOFF]
Ltmp6:
	bl	_CGRectGetMidX
Ltmp7:
; %bb.8:
	mov.16b	v8, v0
	ldr	d0, [x25, _gBounds.0@PAGEOFF]
	ldr	d1, [x28, _gBounds.1@PAGEOFF]
	ldr	d2, [x26, _gBounds.2@PAGEOFF]
	ldr	d3, [x23, _gBounds.3@PAGEOFF]
Ltmp8:
	bl	_CGRectGetMidY
Ltmp9:
; %bb.9:
	mov.16b	v1, v0
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh145:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
Ltmp10:
	mov	x0, x24
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp11:
; %bb.10:
	cmp	x0, #0
	cset	w25, eq
	bl	_objc_release
LBB5_11:
	adrp	x24, _gCanvasWebView@PAGE
	ldr	x0, [x24, _gCanvasWebView@PAGEOFF]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.219@PAGE
	adrp	x26, _gWin@PAGE
	ldr	w23, [sp, #88]                  ; 4-byte Folded Reload
	str	w25, [sp, #40]                  ; 4-byte Folded Spill
	cbz	x0, LBB5_19
; %bb.12:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.219@PAGEOFF]
Ltmp13:
	bl	_objc_msgSend
Ltmp14:
; %bb.13:
	str	w0, [sp, #12]                   ; 4-byte Folded Spill
	ldr	x0, [x24, _gCanvasWebView@PAGEOFF]
	cbz	x0, LBB5_20
; %bb.14:
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.221@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.221@PAGEOFF]
Ltmp16:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp17:
; %bb.15:
	mov	x25, x0
	cbz	x0, LBB5_21
; %bb.16:
Lloh148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.223@PAGE
Lloh149:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.223@PAGEOFF]
Ltmp18:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp19:
; %bb.17:
	str	w0, [sp, #8]                    ; 4-byte Folded Spill
	b	LBB5_22
LBB5_18:
Lloh150:
	adrp	x2, ___NSDictionary0__struct@GOTPAGE
Lloh151:
	ldr	x2, [x2, ___NSDictionary0__struct@GOTPAGEOFF]
Lloh152:
	adrp	x3, l__unnamed_cfstring_.299@PAGE
Lloh153:
	add	x3, x3, l__unnamed_cfstring_.299@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	b	LBB5_64
LBB5_19:
	str	wzr, [sp, #12]                  ; 4-byte Folded Spill
LBB5_20:
	str	wzr, [sp, #8]                   ; 4-byte Folded Spill
	b	LBB5_23
LBB5_21:
	str	wzr, [sp, #8]                   ; 4-byte Folded Spill
LBB5_22:
	mov	x0, x25
	bl	_objc_release
LBB5_23:
Lloh154:
	adrp	x8, l__unnamed_cfstring_.226@PAGE
Lloh155:
	add	x8, x8, l__unnamed_cfstring_.226@PAGEOFF
	str	x8, [sp, #112]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
	ldr	x25, [x24, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	cbz	x0, LBB5_25
; %bb.24:
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
Ltmp21:
	bl	_objc_msgSend
Ltmp22:
LBB5_25:
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh159:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp23:
	str	x0, [sp]
Lloh160:
	adrp	x2, l__unnamed_cfstring_.229@PAGE
Lloh161:
	add	x2, x2, l__unnamed_cfstring_.229@PAGEOFF
	mov	x0, x25
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp24:
; %bb.26:
Lloh162:
	adrp	x8, l__unnamed_cfstring_.236@PAGE
Lloh163:
	add	x8, x8, l__unnamed_cfstring_.236@PAGEOFF
Lloh164:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh165:
	adrp	x9, l__unnamed_cfstring_.242@PAGE
Lloh166:
	add	x9, x9, l__unnamed_cfstring_.242@PAGEOFF
Lloh167:
	adrp	x10, l__unnamed_cfstring_.239@PAGE
Lloh168:
	add	x10, x10, l__unnamed_cfstring_.239@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh169:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh170:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x11, [sp, #88]                  ; 8-byte Folded Reload
	stp	x11, x9, [sp, #256]
Lloh171:
	adrp	x9, l__unnamed_cfstring_.245@PAGE
Lloh172:
	add	x9, x9, l__unnamed_cfstring_.245@PAGEOFF
	stp	x8, x9, [sp, #120]
Lloh173:
	adrp	x8, l__unnamed_cfstring_.74@PAGE
Lloh174:
	add	x8, x8, l__unnamed_cfstring_.74@PAGEOFF
	csel	x8, x8, x10, eq
	str	x8, [sp, #272]
Lloh175:
	adrp	x8, l__unnamed_cfstring_.248@PAGE
Lloh176:
	add	x8, x8, l__unnamed_cfstring_.248@PAGEOFF
	str	x8, [sp, #136]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp25:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp26:
; %bb.27:
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	str	x8, [sp, #280]
Lloh177:
	adrp	x8, l__unnamed_cfstring_.251@PAGE
Lloh178:
	add	x8, x8, l__unnamed_cfstring_.251@PAGEOFF
	str	x8, [sp, #144]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp27:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp28:
; %bb.28:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	str	x8, [sp, #288]
Lloh179:
	adrp	x8, l__unnamed_cfstring_.254@PAGE
Lloh180:
	add	x8, x8, l__unnamed_cfstring_.254@PAGEOFF
	str	x8, [sp, #152]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp29:
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp30:
; %bb.29:
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	str	x8, [sp, #296]
Lloh181:
	adrp	x8, l__unnamed_cfstring_.257@PAGE
Lloh182:
	add	x8, x8, l__unnamed_cfstring_.257@PAGEOFF
	str	x8, [sp, #160]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp31:
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp32:
; %bb.30:
	ldr	x8, [sp, #48]                   ; 8-byte Folded Reload
	str	x8, [sp, #304]
Lloh183:
	adrp	x8, l__unnamed_cfstring_.260@PAGE
Lloh184:
	add	x8, x8, l__unnamed_cfstring_.260@PAGEOFF
	str	x8, [sp, #168]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp33:
	mov	x1, x21
	ldr	w2, [sp, #40]                   ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp34:
; %bb.31:
Lloh185:
	adrp	x8, l__unnamed_cfstring_.263@PAGE
Lloh186:
	add	x8, x8, l__unnamed_cfstring_.263@PAGEOFF
Lloh187:
	adrp	x9, l__unnamed_cfstring_.129@PAGE
Lloh188:
	add	x9, x9, l__unnamed_cfstring_.129@PAGEOFF
	ldr	x10, [sp, #64]                  ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh189:
	adrp	x10, l__unnamed_cfstring_.266@PAGE
Lloh190:
	add	x10, x10, l__unnamed_cfstring_.266@PAGEOFF
	ldr	x11, [sp, #40]                  ; 8-byte Folded Reload
	stp	x11, x9, [sp, #312]
	stp	x8, x10, [sp, #176]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh191:
	adrp	x8, _gWinHitTestIMP@PAGE
Lloh192:
	ldr	x8, [x8, _gWinHitTestIMP@PAGEOFF]
Ltmp35:
	str	x8, [sp]
Lloh193:
	adrp	x2, l__unnamed_cfstring_.229@PAGE
Lloh194:
	add	x2, x2, l__unnamed_cfstring_.229@PAGEOFF
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp36:
; %bb.32:
	ldr	x8, [sp, #32]                   ; 8-byte Folded Reload
	str	x8, [sp, #328]
Lloh195:
	adrp	x8, l__unnamed_cfstring_.269@PAGE
Lloh196:
	add	x8, x8, l__unnamed_cfstring_.269@PAGEOFF
	str	x8, [sp, #192]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh197:
	adrp	x8, _gUIWindowHitTestIMP@PAGE
Lloh198:
	ldr	x8, [x8, _gUIWindowHitTestIMP@PAGEOFF]
Ltmp37:
	str	x8, [sp]
Lloh199:
	adrp	x2, l__unnamed_cfstring_.229@PAGE
Lloh200:
	add	x2, x2, l__unnamed_cfstring_.229@PAGEOFF
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp38:
; %bb.33:
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	str	x8, [sp, #336]
Lloh201:
	adrp	x8, l__unnamed_cfstring_.272@PAGE
Lloh202:
	add	x8, x8, l__unnamed_cfstring_.272@PAGEOFF
	str	x8, [sp, #200]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp39:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp40:
; %bb.34:
Lloh203:
	adrp	x8, l__unnamed_cfstring_.275@PAGE
Lloh204:
	add	x8, x8, l__unnamed_cfstring_.275@PAGEOFF
	ldr	x9, [sp, #16]                   ; 8-byte Folded Reload
	str	x9, [sp, #344]
	str	x8, [sp, #208]
	ldr	x23, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x26, _gWin@PAGEOFF]
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Ltmp41:
	bl	_objc_msgSend
Ltmp42:
; %bb.35:
Ltmp43:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp44:
; %bb.36:
	mov	x22, x0
Lloh207:
	adrp	x8, l__unnamed_cfstring_.280@PAGE
Lloh208:
	add	x8, x8, l__unnamed_cfstring_.280@PAGEOFF
	str	x0, [sp, #352]
	str	x8, [sp, #216]
	ldr	x23, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x26, _gWin@PAGEOFF]
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.282@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.282@PAGEOFF]
Ltmp45:
	bl	_objc_msgSend
Ltmp46:
; %bb.37:
	mov	x2, x0
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh212:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp47:
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp48:
; %bb.38:
	mov	x28, x0
	str	x0, [sp, #360]
Lloh213:
	adrp	x8, l__unnamed_cfstring_.287@PAGE
Lloh214:
	add	x8, x8, l__unnamed_cfstring_.287@PAGEOFF
	str	x8, [sp, #224]
	ldr	x24, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x26, _gWin@PAGEOFF]
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.219@PAGE
Lloh216:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.219@PAGEOFF]
Ltmp49:
	mov	x1, x23
	bl	_objc_msgSend
Ltmp50:
; %bb.39:
Ltmp51:
	mov	x2, x0
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp52:
; %bb.40:
	mov	x21, x0
	str	x0, [sp, #368]
Lloh217:
	adrp	x8, l__unnamed_cfstring_.290@PAGE
Lloh218:
	add	x8, x8, l__unnamed_cfstring_.290@PAGEOFF
	str	x8, [sp, #232]
	ldr	x24, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh219:
	adrp	x8, _gRoot@PAGE
Lloh220:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp53:
	mov	x1, x23
	bl	_objc_msgSend
Ltmp54:
; %bb.41:
Ltmp55:
	mov	x2, x0
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp56:
; %bb.42:
	mov	x23, x0
	str	x0, [sp, #376]
Lloh221:
	adrp	x8, l__unnamed_cfstring_.293@PAGE
Lloh222:
	add	x8, x8, l__unnamed_cfstring_.293@PAGEOFF
	str	x8, [sp, #240]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp57:
	mov	x1, x25
	ldr	w2, [sp, #12]                   ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp58:
; %bb.43:
	mov	x26, x0
	str	x0, [sp, #384]
Lloh223:
	adrp	x8, l__unnamed_cfstring_.296@PAGE
Lloh224:
	add	x8, x8, l__unnamed_cfstring_.296@PAGEOFF
	str	x8, [sp, #248]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp59:
	mov	x1, x25
	ldr	w2, [sp, #8]                    ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp60:
; %bb.44:
	mov	x25, x0
	str	x0, [sp, #392]
Lloh225:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh226:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh228:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
Ltmp61:
	add	x2, sp, #256
	add	x3, sp, #112
	mov	w4, #18                         ; =0x12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp62:
; %bb.45:
Ltmp63:
	mov	x24, x0
Lloh229:
	adrp	x3, l__unnamed_cfstring_.299@PAGE
Lloh230:
	add	x3, x3, l__unnamed_cfstring_.299@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
Ltmp64:
; %bb.46:
Ltmp71:
	mov	x0, x24
	bl	_objc_release
Ltmp72:
; %bb.47:
Ltmp73:
	mov	x0, x25
	bl	_objc_release
Ltmp74:
; %bb.48:
Ltmp75:
	mov	x0, x26
	bl	_objc_release
Ltmp76:
; %bb.49:
Ltmp77:
	mov	x0, x23
	bl	_objc_release
Ltmp78:
; %bb.50:
Ltmp79:
	mov	x0, x21
	bl	_objc_release
Ltmp80:
; %bb.51:
Ltmp81:
	mov	x0, x28
	bl	_objc_release
Ltmp82:
; %bb.52:
Ltmp83:
	mov	x0, x22
	bl	_objc_release
Ltmp84:
; %bb.53:
Ltmp85:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp86:
; %bb.54:
Ltmp87:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp88:
; %bb.55:
Ltmp89:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp90:
; %bb.56:
Ltmp91:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp92:
; %bb.57:
Ltmp93:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp94:
; %bb.58:
Ltmp95:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp96:
; %bb.59:
Ltmp97:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp98:
; %bb.60:
Ltmp99:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp100:
; %bb.61:
Ltmp101:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp102:
; %bb.62:
Ltmp103:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp104:
; %bb.63:
Ltmp105:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp106:
LBB5_64:
Ltmp107:
Lloh231:
	adrp	x2, l__unnamed_nsarray_@PAGE
Lloh232:
	add	x2, x2, l__unnamed_nsarray_@PAGEOFF
Lloh233:
	adrp	x3, l__unnamed_cfstring_.340@PAGE
Lloh234:
	add	x3, x3, l__unnamed_cfstring_.340@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp108:
; %bb.65:
	ldur	x8, [x29, #-112]
Lloh235:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh236:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh237:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_67
; %bb.66:
	mov	x0, x19
	add	sp, sp, #416
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1277
	brk	#0xc471
Ltmp1277:
	b	_objc_autoreleaseReturnValue
LBB5_67:
	bl	___stack_chk_fail
LBB5_68:
Ltmp15:
	b	LBB5_76
LBB5_69:
Ltmp20:
	mov	x25, x0
	cmp	w1, #1
	b.ne	LBB5_77
; %bb.70:
	mov	x0, x25
	bl	_objc_begin_catch
	bl	_objc_end_catch
	str	wzr, [sp, #8]                   ; 4-byte Folded Spill
	adrp	x26, _gWin@PAGE
	ldr	w23, [sp, #88]                  ; 4-byte Folded Reload
	b	LBB5_23
LBB5_71:
Ltmp5:
	b	LBB5_76
LBB5_72:
Ltmp2:
	b	LBB5_76
LBB5_73:
Ltmp12:
	mov	x25, x0
	cmp	w1, #1
	b.ne	LBB5_77
; %bb.74:
	mov	x0, x25
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w25, #1                         ; =0x1
	b	LBB5_11
LBB5_75:
Ltmp65:
LBB5_76:
	mov	x25, x0
LBB5_77:
	cmp	w1, #1
	b.ne	LBB5_83
; %bb.78:
	mov	x0, x25
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp66:
Lloh238:
	adrp	x2, ___NSDictionary0__struct@GOTPAGE
Lloh239:
	ldr	x2, [x2, ___NSDictionary0__struct@GOTPAGEOFF]
Lloh240:
	adrp	x3, l__unnamed_cfstring_.299@PAGE
Lloh241:
	add	x3, x3, l__unnamed_cfstring_.299@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp67:
; %bb.79:
Ltmp69:
	mov	x0, x21
	bl	_objc_release
Ltmp70:
; %bb.80:
	bl	_objc_end_catch
	b	LBB5_64
LBB5_81:
Ltmp68:
	mov	x25, x0
	bl	_objc_end_catch
	b	LBB5_83
LBB5_82:
Ltmp109:
	mov	x25, x0
LBB5_83:
	mov	x0, x25
	bl	__Unwind_Resume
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
	.loh AdrpAdd	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpAdd	Lloh104, Lloh105
	.loh AdrpAdd	Lloh102, Lloh103
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpLdrGot	Lloh138, Lloh139
	.loh AdrpAdd	Lloh136, Lloh137
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpAdd	Lloh132, Lloh133
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpAdd	Lloh128, Lloh129
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpAdd	Lloh120, Lloh121
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpAdd	Lloh116, Lloh117
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpAdd	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpAdd	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpLdrGot	Lloh150, Lloh151
	.loh AdrpAdd	Lloh154, Lloh155
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpAdd	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpAdd	Lloh175, Lloh176
	.loh AdrpAdd	Lloh173, Lloh174
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdd	Lloh167, Lloh168
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpAdrp	Lloh164, Lloh165
	.loh AdrpAdd	Lloh162, Lloh163
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpAdd	Lloh179, Lloh180
	.loh AdrpAdd	Lloh181, Lloh182
	.loh AdrpAdd	Lloh183, Lloh184
	.loh AdrpAdd	Lloh193, Lloh194
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpAdd	Lloh189, Lloh190
	.loh AdrpAdd	Lloh187, Lloh188
	.loh AdrpAdd	Lloh185, Lloh186
	.loh AdrpAdd	Lloh199, Lloh200
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpAdd	Lloh201, Lloh202
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpAdd	Lloh203, Lloh204
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpAdd	Lloh207, Lloh208
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpAdd	Lloh221, Lloh222
	.loh AdrpAdd	Lloh223, Lloh224
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpAdrp	Lloh225, Lloh227
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpAdd	Lloh229, Lloh230
	.loh AdrpAdd	Lloh233, Lloh234
	.loh AdrpAdd	Lloh231, Lloh232
	.loh AdrpLdrGotLdr	Lloh235, Lloh236, Lloh237
	.loh AdrpAdd	Lloh240, Lloh241
	.loh AdrpLdrGot	Lloh238, Lloh239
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
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp5-Lfunc_begin0             ;     jumps to Ltmp5
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp6-Ltmp4                    ;   Call between Ltmp4 and Ltmp6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp11-Ltmp6                   ;   Call between Ltmp6 and Ltmp11
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp11-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp13-Ltmp11                  ;   Call between Ltmp11 and Ltmp13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.uleb128 Ltmp15-Lfunc_begin0            ;     jumps to Ltmp15
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp16-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp19-Ltmp16                  ;   Call between Ltmp16 and Ltmp19
	.uleb128 Ltmp20-Lfunc_begin0            ;     jumps to Ltmp20
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp19-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp21-Ltmp19                  ;   Call between Ltmp19 and Ltmp21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp21-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp64-Ltmp21                  ;   Call between Ltmp21 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin0            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp71-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp108-Ltmp71                 ;   Call between Ltmp71 and Ltmp108
	.uleb128 Ltmp109-Lfunc_begin0           ;     jumps to Ltmp109
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp108-Lfunc_begin0           ; >> Call Site 12 <<
	.uleb128 Ltmp66-Ltmp108                 ;   Call between Ltmp108 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp67-Ltmp66                  ;   Call between Ltmp66 and Ltmp67
	.uleb128 Ltmp68-Lfunc_begin0            ;     jumps to Ltmp68
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp69-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp70-Ltmp69                  ;   Call between Ltmp69 and Ltmp70
	.uleb128 Ltmp109-Lfunc_begin0           ;     jumps to Ltmp109
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp70-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Lfunc_end0-Ltmp70              ;   Call between Ltmp70 and Lfunc_end0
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
Ltmp1278:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1278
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
Lloh242:
	adrp	x8, _esp_init_defaults.once@PAGE
Lloh243:
	ldr	x8, [x8, _esp_init_defaults.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB6_10
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB6_2:
Lloh244:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh245:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh246:
	ldr	w8, [x8]
	str	x8, [sp]
Lloh247:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh248:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp110:
Lloh249:
	adrp	x0, l_.str.5@PAGE
Lloh250:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh251:
	adrp	x1, ___block_literal_global@PAGE
Lloh252:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp111:
; %bb.3:
Ltmp112:
Lloh253:
	adrp	x0, l_.str.5@PAGE
Lloh254:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh255:
	adrp	x1, l_.str.7@PAGE
Lloh256:
	add	x1, x1, l_.str.7@PAGEOFF
	bl	_rl_pref_bool
Ltmp113:
; %bb.4:
	cbz	w0, LBB6_9
; %bb.5:
Ltmp114:
Lloh257:
	adrp	x0, l__unnamed_cfstring_.10@PAGE
Lloh258:
	add	x0, x0, l__unnamed_cfstring_.10@PAGEOFF
	bl	_rl_log
Ltmp115:
; %bb.6:
Ltmp116:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp117:
; %bb.7:
Ltmp118:
	mov	x19, x0
Lloh259:
	adrp	x0, ___block_literal_global.12@PAGE
Lloh260:
	add	x0, x0, ___block_literal_global.12@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp119:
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
	tbz	x16, #62, Ltmp1279
	brk	#0xc471
Ltmp1279:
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
Ltmp120:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB6_15
; %bb.12:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp121:
	str	x19, [sp]
Lloh261:
	adrp	x0, l__unnamed_cfstring_.18@PAGE
Lloh262:
	add	x0, x0, l__unnamed_cfstring_.18@PAGEOFF
	bl	_rl_log
Ltmp122:
; %bb.13:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1280
	brk	#0xc471
Ltmp1280:
	b	_objc_end_catch
LBB6_14:
Ltmp123:
	mov	x19, x0
	bl	_objc_end_catch
LBB6_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpAdd	Lloh251, Lloh252
	.loh AdrpAdd	Lloh249, Lloh250
	.loh AdrpAdd	Lloh247, Lloh248
	.loh AdrpLdrGotLdr	Lloh244, Lloh245, Lloh246
	.loh AdrpAdd	Lloh255, Lloh256
	.loh AdrpAdd	Lloh253, Lloh254
	.loh AdrpAdd	Lloh257, Lloh258
	.loh AdrpAdd	Lloh259, Lloh260
	.loh AdrpAdd	Lloh261, Lloh262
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
	.uleb128 Ltmp110-Lfunc_begin1           ;   Call between Lfunc_begin1 and Ltmp110
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp110-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Ltmp119-Ltmp110                ;   Call between Ltmp110 and Ltmp119
	.uleb128 Ltmp120-Lfunc_begin1           ;     jumps to Ltmp120
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp119-Lfunc_begin1           ; >> Call Site 3 <<
	.uleb128 Ltmp121-Ltmp119                ;   Call between Ltmp119 and Ltmp121
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin1           ; >> Call Site 4 <<
	.uleb128 Ltmp122-Ltmp121                ;   Call between Ltmp121 and Ltmp122
	.uleb128 Ltmp123-Lfunc_begin1           ;     jumps to Ltmp123
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp122-Lfunc_begin1           ; >> Call Site 5 <<
	.uleb128 Lfunc_end1-Ltmp122             ;   Call between Ltmp122 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1281:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1281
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
Lloh263:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh264:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh265:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x8, _gRunning@PAGE
	ldrb	w8, [x8, _gRunning@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB7_5
; %bb.1:
Lloh266:
	adrp	x0, l_.str.5@PAGE
Lloh267:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh268:
	adrp	x1, l_.str.354@PAGE
Lloh269:
	add	x1, x1, l_.str.354@PAGEOFF
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh270:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh271:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB7_3
; %bb.2:
Lloh272:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh273:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbnz	x0, LBB7_4
LBB7_3:
Lloh274:
	adrp	x8, _gRequestedMode@PAGE
Lloh275:
	ldr	x8, [x8, _gRequestedMode@PAGEOFF]
Lloh276:
	adrp	x9, l__unnamed_cfstring_.54@PAGE
Lloh277:
	add	x9, x9, l__unnamed_cfstring_.54@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_release
	mov	x20, x19
LBB7_4:
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh279:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh280:
	adrp	x20, l_.str.5@PAGE
Lloh281:
	add	x20, x20, l_.str.5@PAGEOFF
Lloh282:
	adrp	x1, l_.str.355@PAGE
Lloh283:
	add	x1, x1, l_.str.355@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_double
	fcvtzs	w8, d0
Lloh284:
	adrp	x9, _gEntities@PAGE
Lloh285:
	ldr	w9, [x9, _gEntities@PAGEOFF]
	cmp	w8, #1
	csel	w21, w9, w8, lt
Lloh286:
	adrp	x1, l_.str.356@PAGE
Lloh287:
	add	x1, x1, l_.str.356@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_double
	fcvtzs	w8, d0
Lloh288:
	adrp	x9, _gTargetFPS@PAGE
Lloh289:
	ldr	w9, [x9, _gTargetFPS@PAGEOFF]
	cmp	w8, #1
	csel	w22, w9, w8, lt
Lloh290:
	adrp	x1, l_.str.357@PAGE
Lloh291:
	add	x1, x1, l_.str.357@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_bool
	mov	x20, x0
Lloh292:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh293:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
Lloh294:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh295:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh296:
	adrp	x10, l__unnamed_cfstring_.48@PAGE
Lloh297:
	add	x10, x10, l__unnamed_cfstring_.48@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh298:
	adrp	x8, l__unnamed_cfstring_.108@PAGE
Lloh299:
	add	x8, x8, l__unnamed_cfstring_.108@PAGEOFF
	stp	x9, x19, [sp, #48]
	str	x8, [sp, #24]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh301:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #64]
Lloh302:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh303:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #32]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #72]
Lloh304:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh305:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh307:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #80]
Lloh308:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh309:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh311:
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
Lloh312:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh313:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh314:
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
	.loh AdrpLdrGotLdr	Lloh263, Lloh264, Lloh265
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdd	Lloh268, Lloh269
	.loh AdrpAdd	Lloh266, Lloh267
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdrp	Lloh308, Lloh310
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpAdd	Lloh302, Lloh303
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpLdrGot	Lloh294, Lloh295
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpAdd	Lloh290, Lloh291
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpAdd	Lloh286, Lloh287
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdd	Lloh282, Lloh283
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpLdrGotLdr	Lloh312, Lloh313, Lloh314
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
Lloh315:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh316:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh317:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
Ltmp124:
Lloh318:
	adrp	x0, l_.str.5@PAGE
Lloh319:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh320:
	adrp	x1, l_.str.354@PAGE
Lloh321:
	add	x1, x1, l_.str.354@PAGEOFF
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp125:
; %bb.1:
	mov	x20, x0
Lloh322:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh323:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Ltmp126:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp127:
; %bb.2:
Ltmp128:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp129:
; %bb.3:
	tbz	w0, #0, LBB8_6
; %bb.4:
Lloh324:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh325:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp130:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp131:
; %bb.5:
	cbnz	x0, LBB8_7
LBB8_6:
	mov	x0, x20
	bl	_objc_release
Lloh326:
	adrp	x20, l__unnamed_cfstring_.54@PAGE
Lloh327:
	add	x20, x20, l__unnamed_cfstring_.54@PAGEOFF
LBB8_7:
Lloh328:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh329:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp132:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp133:
; %bb.8:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Ltmp134:
Lloh330:
	adrp	x0, l_.str.5@PAGE
Lloh331:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh332:
	adrp	x1, l_.str.355@PAGE
Lloh333:
	add	x1, x1, l_.str.355@PAGEOFF
	bl	_rl_pref_double
Ltmp135:
; %bb.9:
	fcvtzs	w8, d0
	cmp	w8, #1
	mov	w9, #50                         ; =0x32
	csel	w20, w9, w8, lt
Ltmp136:
Lloh334:
	adrp	x0, l_.str.5@PAGE
Lloh335:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh336:
	adrp	x1, l_.str.356@PAGE
Lloh337:
	add	x1, x1, l_.str.356@PAGEOFF
	bl	_rl_pref_double
Ltmp137:
; %bb.10:
	fcvtzs	w8, d0
	cmp	w8, #1
	mov	w9, #60                         ; =0x3c
	csel	w22, w9, w8, lt
Ltmp138:
Lloh338:
	adrp	x0, l_.str.5@PAGE
Lloh339:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh340:
	adrp	x1, l_.str.357@PAGE
Lloh341:
	add	x1, x1, l_.str.357@PAGEOFF
	bl	_rl_pref_bool
Ltmp139:
; %bb.11:
	mov	x21, x0
Lloh342:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh343:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
Lloh344:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh345:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh346:
	adrp	x10, l__unnamed_cfstring_.48@PAGE
Lloh347:
	add	x10, x10, l__unnamed_cfstring_.48@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh348:
	adrp	x8, l__unnamed_cfstring_.108@PAGE
Lloh349:
	add	x8, x8, l__unnamed_cfstring_.108@PAGEOFF
	stp	x9, x19, [sp, #48]
	str	x8, [sp, #24]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh351:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Ltmp140:
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp141:
; %bb.12:
	mov	x20, x0
	str	x0, [sp, #64]
Lloh352:
	adrp	x8, l__unnamed_cfstring_.111@PAGE
Lloh353:
	add	x8, x8, l__unnamed_cfstring_.111@PAGEOFF
	str	x8, [sp, #32]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp142:
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp143:
; %bb.13:
	mov	x22, x0
	str	x0, [sp, #72]
Lloh354:
	adrp	x8, l__unnamed_cfstring_.114@PAGE
Lloh355:
	add	x8, x8, l__unnamed_cfstring_.114@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.284@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.284@PAGEOFF]
Ltmp144:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp145:
; %bb.14:
	mov	x23, x0
	str	x0, [sp, #80]
Lloh358:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh359:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh361:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
Ltmp146:
	add	x2, sp, #48
	add	x3, sp, #8
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp147:
; %bb.15:
Ltmp148:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Ltmp149:
; %bb.16:
Ltmp150:
	mov	x0, x22
	bl	_objc_release
Ltmp151:
; %bb.17:
Ltmp152:
	mov	x0, x20
	bl	_objc_release
Ltmp153:
; %bb.18:
Ltmp154:
	mov	x0, x21
	bl	_esp_demo_handle
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp155:
; %bb.19:
Ltmp162:
	mov	x0, x21
	bl	_objc_release
Ltmp163:
; %bb.20:
Ltmp164:
	mov	x0, x19
	bl	_objc_release
Ltmp165:
LBB8_21:
	ldur	x8, [x29, #-56]
Lloh362:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh363:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh364:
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
Ltmp156:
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
Ltmp157:
	str	x19, [sp]
Lloh365:
	adrp	x0, l__unnamed_cfstring_.15@PAGE
Lloh366:
	add	x0, x0, l__unnamed_cfstring_.15@PAGEOFF
	bl	_rl_log
Ltmp158:
; %bb.27:
Ltmp160:
	mov	x0, x19
	bl	_objc_release
Ltmp161:
; %bb.28:
	bl	_objc_end_catch
	b	LBB8_21
LBB8_29:
Ltmp159:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB8_31
LBB8_30:
Ltmp166:
	mov	x19, x0
LBB8_31:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh320, Lloh321
	.loh AdrpAdd	Lloh318, Lloh319
	.loh AdrpLdrGotLdr	Lloh315, Lloh316, Lloh317
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpAdd	Lloh326, Lloh327
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpAdd	Lloh332, Lloh333
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpAdd	Lloh340, Lloh341
	.loh AdrpAdd	Lloh338, Lloh339
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdd	Lloh348, Lloh349
	.loh AdrpAdd	Lloh346, Lloh347
	.loh AdrpLdrGot	Lloh344, Lloh345
	.loh AdrpAdd	Lloh342, Lloh343
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpAdd	Lloh354, Lloh355
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpAdrp	Lloh358, Lloh360
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdrGotLdr	Lloh362, Lloh363, Lloh364
	.loh AdrpAdd	Lloh365, Lloh366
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
	.uleb128 Ltmp124-Lfunc_begin2           ; >> Call Site 1 <<
	.uleb128 Ltmp131-Ltmp124                ;   Call between Ltmp124 and Ltmp131
	.uleb128 Ltmp156-Lfunc_begin2           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp131-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp132-Ltmp131                ;   Call between Ltmp131 and Ltmp132
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp132-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.uleb128 Ltmp156-Lfunc_begin2           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp134-Ltmp133                ;   Call between Ltmp133 and Ltmp134
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp134-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Ltmp147-Ltmp134                ;   Call between Ltmp134 and Ltmp147
	.uleb128 Ltmp156-Lfunc_begin2           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp148-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Ltmp153-Ltmp148                ;   Call between Ltmp148 and Ltmp153
	.uleb128 Ltmp166-Lfunc_begin2           ;     jumps to Ltmp166
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp154-Lfunc_begin2           ; >> Call Site 7 <<
	.uleb128 Ltmp155-Ltmp154                ;   Call between Ltmp154 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin2           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp162-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp165-Ltmp162                ;   Call between Ltmp162 and Ltmp165
	.uleb128 Ltmp166-Lfunc_begin2           ;     jumps to Ltmp166
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp165-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Ltmp157-Ltmp165                ;   Call between Ltmp165 and Ltmp157
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp157-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin2           ;     jumps to Ltmp159
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp160-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp161-Ltmp160                ;   Call between Ltmp160 and Ltmp161
	.uleb128 Ltmp166-Lfunc_begin2           ;     jumps to Ltmp166
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp161-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Lfunc_end2-Ltmp161             ;   Call between Ltmp161 and Lfunc_end2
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
Ltmp1282:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1282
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
Lloh367:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh368:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh369:
	ldr	w8, [x8]
	cbz	w8, LBB9_2
; %bb.1:
Lloh370:
	adrp	x0, l__unnamed_nsdictionary_@PAGE
Lloh371:
	add	x0, x0, l__unnamed_nsdictionary_@PAGEOFF
	bl	_esp_demo_handle
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh372:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh373:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh374:
	adrp	x2, l__unnamed_cfstring_.25@PAGE
Lloh375:
	add	x2, x2, l__unnamed_cfstring_.25@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh377:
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
	.loh AdrpLdrGotLdr	Lloh367, Lloh368, Lloh369
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpAdd	Lloh374, Lloh375
	.loh AdrpLdr	Lloh372, Lloh373
	.loh AdrpAdd	Lloh370, Lloh371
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
Lloh378:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh379:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh380:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
Lloh381:
	adrp	x8, _esp_init_defaults.once@PAGE
Lloh382:
	ldr	x8, [x8, _esp_init_defaults.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB10_104
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB10_2:
Lloh383:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh384:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh385:
	ldr	w8, [x8]
Lloh386:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh387:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh388:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB10_4
; %bb.3:
Lloh389:
	adrp	x8, l__unnamed_cfstring_.25@PAGE
Lloh390:
	add	x8, x8, l__unnamed_cfstring_.25@PAGEOFF
Lloh391:
	adrp	x21, ___kCFBooleanFalse@GOTPAGE
Lloh392:
	ldr	x21, [x21, ___kCFBooleanFalse@GOTPAGEOFF]
	sub	x22, x29, #128
Lloh393:
	adrp	x9, l__unnamed_cfstring_.31@PAGE
Lloh394:
	add	x9, x9, l__unnamed_cfstring_.31@PAGEOFF
Lloh395:
	adrp	x10, l__unnamed_cfstring_.34@PAGE
Lloh396:
	add	x10, x10, l__unnamed_cfstring_.34@PAGEOFF
	stp	x8, x9, [sp, #160]
	stp	x21, x10, [x29, #-128]
Lloh397:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh398:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	str	x8, [sp, #176]
Lloh399:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh400:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh401:
	adrp	x8, _gRunning@PAGE
	ldrb	w2, [x8, _gRunning@PAGEOFF]
Lloh402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh403:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh404:
	adrp	x8, l__unnamed_cfstring_.42@PAGE
Lloh405:
	add	x8, x8, l__unnamed_cfstring_.42@PAGEOFF
	str	x8, [sp, #184]
	stp	x0, x21, [x22, #16]
Lloh406:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh407:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh409:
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
Lloh410:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh411:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB10_7
LBB10_6:
	mov	x0, x19
	bl	_objc_release
Lloh412:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh413:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
LBB10_7:
	adrp	x24, _gLastError@PAGE
	ldr	x0, [x24, _gLastError@PAGEOFF]
	str	xzr, [x24, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh414:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh415:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh416:
	adrp	x2, l__unnamed_cfstring_.48@PAGE
Lloh417:
	add	x2, x2, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh418:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh419:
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
Lloh420:
	adrp	x21, l__unnamed_cfstring_.48@PAGE
Lloh421:
	add	x21, x21, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh422:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh423:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
Lloh424:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh425:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh426:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh427:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.9:
Lloh428:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh429:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.10:
Lloh430:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh431:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.11:
Lloh432:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh433:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB10_102
LBB10_12:
Lloh434:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh435:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	cbz	w0, LBB10_14
; %bb.13:
	ldr	x0, [x24, _gLastError@PAGEOFF]
Lloh436:
	adrp	x23, l__unnamed_cfstring_.77@PAGE
Lloh437:
	add	x23, x23, l__unnamed_cfstring_.77@PAGEOFF
	str	x23, [x24, _gLastError@PAGEOFF]
	bl	_objc_release
	str	x23, [sp]
Lloh438:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh439:
	add	x0, x0, l__unnamed_cfstring_.80@PAGEOFF
	bl	_rl_log
	bl	_esp_status_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh440:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh441:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh442:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh443:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh444:
	adrp	x24, ___kCFBooleanFalse@GOTPAGE
Lloh445:
	ldr	x24, [x24, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh446:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh447:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
Lloh448:
	adrp	x3, l__unnamed_cfstring_.31@PAGE
Lloh449:
	add	x3, x3, l__unnamed_cfstring_.31@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Lloh450:
	adrp	x2, l__unnamed_cfstring_.87@PAGE
Lloh451:
	add	x2, x2, l__unnamed_cfstring_.87@PAGEOFF
Lloh452:
	adrp	x3, l__unnamed_cfstring_.90@PAGE
Lloh453:
	add	x3, x3, l__unnamed_cfstring_.90@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Lloh454:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh455:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
Lloh456:
	adrp	x3, l__unnamed_cfstring_.71@PAGE
Lloh457:
	add	x3, x3, l__unnamed_cfstring_.71@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Lloh458:
	adrp	x23, ___kCFBooleanTrue@GOTPAGE
Lloh459:
	ldr	x23, [x23, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh460:
	adrp	x3, l__unnamed_cfstring_.93@PAGE
Lloh461:
	add	x3, x3, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Lloh462:
	adrp	x25, l__unnamed_cfstring_.96@PAGE
Lloh463:
	add	x25, x25, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x23
	mov	x3, x25
	bl	_objc_msgSend
Lloh464:
	adrp	x3, l__unnamed_cfstring_.99@PAGE
Lloh465:
	add	x3, x3, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
Lloh466:
	adrp	x3, l__unnamed_cfstring_.102@PAGE
Lloh467:
	add	x3, x3, l__unnamed_cfstring_.102@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	mov	x2, x25
	b	LBB10_51
LBB10_14:
Lloh468:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh469:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB10_16
; %bb.15:
Lloh470:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh471:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh472:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGE
Lloh473:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGEOFF]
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
Lloh474:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh475:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	cbz	x0, LBB10_19
; %bb.18:
	mov	w21, #1                         ; =0x1
	b	LBB10_36
LBB10_19:
Lloh476:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh477:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB10_22
; %bb.20:
Lloh478:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh479:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh480:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGE
Lloh481:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGEOFF]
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
Lloh482:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh483:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, LBB10_26
; %bb.24:
Lloh484:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh485:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh486:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGE
Lloh487:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGEOFF]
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
Lloh488:
	adrp	x2, l__unnamed_cfstring_.114@PAGE
Lloh489:
	add	x2, x2, l__unnamed_cfstring_.114@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_30
; %bb.28:
	mov	x27, x0
Lloh490:
	adrp	x2, l__unnamed_cfstring_.114@PAGE
Lloh491:
	add	x2, x2, l__unnamed_cfstring_.114@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x26, [sp, #56]                  ; 8-byte Folded Spill
	mov	x26, x28
	mov	x28, x0
Lloh492:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGE
Lloh493:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGEOFF]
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
Lloh494:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh495:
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
Lloh496:
	adrp	x8, l__unnamed_cfstring_.54@PAGE
Lloh497:
	add	x8, x8, l__unnamed_cfstring_.54@PAGEOFF
	str	x8, [x28, _gRequestedMode@PAGEOFF]
	bl	_objc_release
LBB10_45:
Lloh498:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh499:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x21, _gEntities@PAGE
	cbz	x0, LBB10_47
; %bb.46:
	mov	x23, x0
Lloh500:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh501:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh502:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGE
Lloh503:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGEOFF]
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
Lloh504:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh505:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh507:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh508:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh509:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh510:
	adrp	x3, l__unnamed_cfstring_.117@PAGE
Lloh511:
	add	x3, x3, l__unnamed_cfstring_.117@PAGEOFF
	mov	x0, x21
LBB10_51:
	bl	_objc_msgSend
	b	LBB10_100
LBB10_52:
Lloh512:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh513:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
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
Lloh514:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh515:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_56
; %bb.55:
	mov	x23, x0
Lloh516:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh517:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh518:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGE
Lloh519:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGEOFF]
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
Lloh520:
	adrp	x8, _gTargetFPS@PAGE
Lloh521:
	ldr	w8, [x8, _gTargetFPS@PAGEOFF]
	cmp	w8, #0
	b.gt	LBB10_66
; %bb.57:
	mov	w8, #60                         ; =0x3c
	b	LBB10_65
LBB10_58:
Lloh522:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh523:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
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
Lloh524:
	adrp	x2, l__unnamed_cfstring_.114@PAGE
Lloh525:
	add	x2, x2, l__unnamed_cfstring_.114@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_69
; %bb.67:
	mov	x23, x0
Lloh526:
	adrp	x2, l__unnamed_cfstring_.114@PAGE
Lloh527:
	add	x2, x2, l__unnamed_cfstring_.114@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh528:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGE
Lloh529:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.103@PAGEOFF]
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
Lloh530:
	adrp	x2, l__unnamed_cfstring_.114@PAGE
Lloh531:
	add	x2, x2, l__unnamed_cfstring_.114@PAGEOFF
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
Lloh532:
	adrp	x23, l__unnamed_cfstring_.74@PAGE
Lloh533:
	add	x23, x23, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x2, x23, x8, eq
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh535:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	tbz	w0, #0, LBB10_86
LBB10_72:
	ldr	w8, [sp, #56]                   ; 4-byte Folded Reload
	cbz	w8, LBB10_93
; %bb.73:
Lloh536:
	adrp	x8, _gMode@PAGE
Lloh537:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh540:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh541:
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
Lloh542:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh543:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh544:
	ldr	w8, [x8]
	cbz	w8, LBB10_83
; %bb.76:
Lloh545:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh546:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh547:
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
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh549:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh550:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh551:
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
Lloh552:
	adrp	x9, l__unnamed_cfstring_.129@PAGE
Lloh553:
	add	x9, x9, l__unnamed_cfstring_.129@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
	cmp	x22, #0
	csel	x23, x9, x22, eq
Lloh554:
	adrp	x8, _gShowStats@PAGE
	ldrb	w24, [x8, _gShowStats@PAGEOFF]
	adrp	x25, _gFallbackNote@PAGE
	ldr	x0, [x25, _gFallbackNote@PAGEOFF]
	ldr	w21, [x28, _gEntities@PAGEOFF]
Lloh555:
	adrp	x8, _gTargetFPS@PAGE
Lloh556:
	ldr	w28, [x8, _gTargetFPS@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
Lloh557:
	adrp	x8, l__unnamed_cfstring_.132@PAGE
Lloh558:
	add	x8, x8, l__unnamed_cfstring_.132@PAGEOFF
Lloh559:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh560:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	ldr	x10, [x25, _gFallbackNote@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	stp	x8, x9, [sp, #40]
	stp	x28, x24, [sp, #24]
	stp	x23, x21, [sp, #8]
Lloh561:
	adrp	x0, l__unnamed_cfstring_.391@PAGE
Lloh562:
	add	x0, x0, l__unnamed_cfstring_.391@PAGEOFF
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	str	x8, [sp]
	bl	_rl_log
LBB10_82:
	mov	x0, x22
	bl	_objc_release
	b	LBB10_95
LBB10_83:
Lloh563:
	adrp	x0, l__unnamed_cfstring_.34@PAGE
Lloh564:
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
Lloh565:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh566:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh567:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh568:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh569:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh570:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh571:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh572:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	ldr	x8, [x23, _gLastError@PAGEOFF]
Lloh573:
	adrp	x9, l__unnamed_cfstring_.120@PAGE
Lloh574:
	add	x9, x9, l__unnamed_cfstring_.120@PAGEOFF
LBB10_85:
	cmp	x8, #0
	csel	x2, x9, x8, eq
Lloh575:
	adrp	x3, l__unnamed_cfstring_.31@PAGE
Lloh576:
	add	x3, x3, l__unnamed_cfstring_.31@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	b	LBB10_98
LBB10_86:
	ldr	x0, [x24, _gMode@PAGEOFF]
Lloh577:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh578:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB10_89
; %bb.87:
Lloh579:
	adrp	x8, _gFallbackNote@PAGE
Lloh580:
	ldr	x0, [x8, _gFallbackNote@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	cbz	x0, LBB10_89
; %bb.88:
Lloh581:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh582:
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
Lloh583:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh584:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB10_92
; %bb.91:
	bl	_esp_layers_apply_count
LBB10_92:
	bl	_esp_reset_stats
	ldr	x8, [x24, _gMode@PAGEOFF]
Lloh585:
	adrp	x9, l__unnamed_cfstring_.129@PAGE
Lloh586:
	add	x9, x9, l__unnamed_cfstring_.129@PAGEOFF
	cmp	x8, #0
	csel	x21, x9, x8, eq
	adrp	x22, _gFallbackNote@PAGE
	ldr	x0, [x22, _gFallbackNote@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
Lloh587:
	adrp	x8, l__unnamed_cfstring_.132@PAGE
Lloh588:
	add	x8, x8, l__unnamed_cfstring_.132@PAGEOFF
	cmp	x0, #0
	csel	x8, x23, x8, eq
	ldr	x9, [x22, _gFallbackNote@PAGEOFF]
	cmp	x9, #0
	csel	x9, x23, x9, eq
	stp	x8, x9, [sp, #16]
	stp	x20, x21, [sp]
Lloh589:
	adrp	x0, l__unnamed_cfstring_.126@PAGE
Lloh590:
	add	x0, x0, l__unnamed_cfstring_.126@PAGEOFF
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
Lloh591:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh592:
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
Lloh593:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh594:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh595:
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
	tbz	x16, #62, Ltmp1283
	brk	#0xc471
Ltmp1283:
	b	_objc_autoreleaseReturnValue
LBB10_102:
Lloh596:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh597:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh598:
	adrp	x9, l__unnamed_cfstring_.25@PAGE
Lloh599:
	add	x9, x9, l__unnamed_cfstring_.25@PAGEOFF
Lloh600:
	adrp	x10, l__unnamed_cfstring_.31@PAGE
Lloh601:
	add	x10, x10, l__unnamed_cfstring_.31@PAGEOFF
	stp	x9, x10, [sp, #80]
Lloh602:
	adrp	x9, l__unnamed_cfstring_.68@PAGE
Lloh603:
	add	x9, x9, l__unnamed_cfstring_.68@PAGEOFF
Lloh604:
	adrp	x10, l__unnamed_cfstring_.71@PAGE
Lloh605:
	add	x10, x10, l__unnamed_cfstring_.71@PAGEOFF
	stp	x8, x9, [sp, #120]
	str	x20, [sp, #136]
Lloh606:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh607:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	stp	x10, x8, [sp, #96]
Lloh608:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh609:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh610:
	adrp	x8, _gRunning@PAGE
	ldrb	w2, [x8, _gRunning@PAGEOFF]
Lloh611:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh612:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x21, [sp, #112]
Lloh613:
	adrp	x8, _gMode@PAGE
Lloh614:
	ldr	x8, [x8, _gMode@PAGEOFF]
Lloh615:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh616:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
	stp	x0, x8, [sp, #144]
Lloh617:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh618:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh619:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh620:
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
Lloh621:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh622:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh623:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh624:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh625:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh626:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh627:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh628:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	ldr	x8, [x25, _gLastError@PAGEOFF]
Lloh629:
	adrp	x9, l__unnamed_cfstring_.123@PAGE
Lloh630:
	add	x9, x9, l__unnamed_cfstring_.123@PAGEOFF
	b	LBB10_85
LBB10_104:
	bl	_esp_demo_handle.cold.1
	b	LBB10_2
LBB10_105:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh381, Lloh382
	.loh AdrpLdrGotLdr	Lloh378, Lloh379, Lloh380
	.loh AdrpLdrGotLdr	Lloh386, Lloh387, Lloh388
	.loh AdrpLdrGotLdr	Lloh383, Lloh384, Lloh385
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpAdrp	Lloh406, Lloh408
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpAdd	Lloh404, Lloh405
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpAdrp	Lloh401, Lloh402
	.loh AdrpAdrp	Lloh399, Lloh401
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpAdd	Lloh397, Lloh398
	.loh AdrpAdd	Lloh395, Lloh396
	.loh AdrpAdd	Lloh393, Lloh394
	.loh AdrpLdrGot	Lloh391, Lloh392
	.loh AdrpAdd	Lloh389, Lloh390
	.loh AdrpLdr	Lloh410, Lloh411
	.loh AdrpLdrGot	Lloh412, Lloh413
	.loh AdrpLdr	Lloh418, Lloh419
	.loh AdrpAdd	Lloh416, Lloh417
	.loh AdrpLdr	Lloh414, Lloh415
	.loh AdrpAdd	Lloh426, Lloh427
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpLdr	Lloh422, Lloh423
	.loh AdrpAdd	Lloh420, Lloh421
	.loh AdrpAdd	Lloh428, Lloh429
	.loh AdrpAdd	Lloh430, Lloh431
	.loh AdrpAdd	Lloh432, Lloh433
	.loh AdrpAdd	Lloh434, Lloh435
	.loh AdrpAdd	Lloh466, Lloh467
	.loh AdrpAdd	Lloh464, Lloh465
	.loh AdrpAdd	Lloh462, Lloh463
	.loh AdrpAdd	Lloh460, Lloh461
	.loh AdrpLdrGot	Lloh458, Lloh459
	.loh AdrpAdd	Lloh456, Lloh457
	.loh AdrpAdd	Lloh454, Lloh455
	.loh AdrpAdd	Lloh452, Lloh453
	.loh AdrpAdd	Lloh450, Lloh451
	.loh AdrpAdd	Lloh448, Lloh449
	.loh AdrpAdd	Lloh446, Lloh447
	.loh AdrpLdrGot	Lloh444, Lloh445
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpAdd	Lloh438, Lloh439
	.loh AdrpAdd	Lloh436, Lloh437
	.loh AdrpAdd	Lloh468, Lloh469
	.loh AdrpLdr	Lloh472, Lloh473
	.loh AdrpAdd	Lloh470, Lloh471
	.loh AdrpLdr	Lloh474, Lloh475
	.loh AdrpAdd	Lloh476, Lloh477
	.loh AdrpLdr	Lloh480, Lloh481
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpAdd	Lloh482, Lloh483
	.loh AdrpLdr	Lloh486, Lloh487
	.loh AdrpAdd	Lloh484, Lloh485
	.loh AdrpAdd	Lloh488, Lloh489
	.loh AdrpLdr	Lloh492, Lloh493
	.loh AdrpAdd	Lloh490, Lloh491
	.loh AdrpAdd	Lloh494, Lloh495
	.loh AdrpAdd	Lloh496, Lloh497
	.loh AdrpAdd	Lloh498, Lloh499
	.loh AdrpLdr	Lloh502, Lloh503
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpAdd	Lloh510, Lloh511
	.loh AdrpLdrGot	Lloh508, Lloh509
	.loh AdrpLdr	Lloh506, Lloh507
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpAdd	Lloh516, Lloh517
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpAdd	Lloh532, Lloh533
	.loh AdrpAdd	Lloh540, Lloh541
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpAdrp	Lloh536, Lloh538
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpLdrGotLdr	Lloh542, Lloh543, Lloh544
	.loh AdrpLdrGotLdr	Lloh545, Lloh546, Lloh547
	.loh AdrpAdd	Lloh550, Lloh551
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpAdd	Lloh561, Lloh562
	.loh AdrpAdd	Lloh559, Lloh560
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpLdr	Lloh555, Lloh556
	.loh AdrpAdrp	Lloh554, Lloh555
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpAdd	Lloh563, Lloh564
	.loh AdrpAdd	Lloh573, Lloh574
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpLdrGot	Lloh569, Lloh570
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdr	Lloh565, Lloh566
	.loh AdrpAdd	Lloh575, Lloh576
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpLdr	Lloh579, Lloh580
	.loh AdrpAdd	Lloh581, Lloh582
	.loh AdrpAdd	Lloh583, Lloh584
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpAdd	Lloh587, Lloh588
	.loh AdrpAdd	Lloh585, Lloh586
	.loh AdrpLdr	Lloh591, Lloh592
	.loh AdrpLdrGotLdr	Lloh593, Lloh594, Lloh595
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdrp	Lloh617, Lloh619
	.loh AdrpLdr	Lloh617, Lloh618
	.loh AdrpAdd	Lloh615, Lloh616
	.loh AdrpLdr	Lloh613, Lloh614
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpAdrp	Lloh610, Lloh611
	.loh AdrpAdrp	Lloh608, Lloh610
	.loh AdrpLdr	Lloh608, Lloh609
	.loh AdrpAdd	Lloh606, Lloh607
	.loh AdrpAdd	Lloh604, Lloh605
	.loh AdrpAdd	Lloh602, Lloh603
	.loh AdrpAdd	Lloh600, Lloh601
	.loh AdrpAdd	Lloh598, Lloh599
	.loh AdrpLdrGot	Lloh596, Lloh597
	.loh AdrpAdd	Lloh629, Lloh630
	.loh AdrpAdd	Lloh627, Lloh628
	.loh AdrpLdrGot	Lloh625, Lloh626
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpLdr	Lloh621, Lloh622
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
Lloh631:
	adrp	x8, _gWin@PAGE
Lloh632:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB12_2
; %bb.1:
Lloh633:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh634:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
Ltmp167:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp168:
LBB12_2:
Lloh635:
	adrp	x8, _gRunning@PAGE
	strb	wzr, [x8, _gRunning@PAGEOFF]
Lloh636:
	adrp	x8, _gFPS@PAGE
	str	xzr, [x8, _gFPS@PAGEOFF]
Lloh637:
	adrp	x8, _gFrameMs@PAGE
	str	xzr, [x8, _gFrameMs@PAGEOFF]
Lloh638:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh639:
	adrp	x8, _gLoopFps@PAGE
	str	xzr, [x8, _gLoopFps@PAGEOFF]
Lloh640:
	adrp	x0, l__unnamed_cfstring_.362@PAGE
Lloh641:
	add	x0, x0, l__unnamed_cfstring_.362@PAGEOFF
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1284
	brk	#0xc471
Ltmp1284:
	b	_rl_log
LBB12_3:
Ltmp169:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB12_2
	.loh AdrpLdr	Lloh631, Lloh632
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpAdd	Lloh640, Lloh641
	.loh AdrpAdrp	Lloh638, Lloh639
	.loh AdrpAdrp	Lloh637, Lloh638
	.loh AdrpAdrp	Lloh636, Lloh637
	.loh AdrpAdrp	Lloh635, Lloh636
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
	.uleb128 Ltmp167-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp167
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp167-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp168-Ltmp167                ;   Call between Ltmp167 and Ltmp168
	.uleb128 Ltmp169-Lfunc_begin3           ;     jumps to Ltmp169
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp168-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp168             ;   Call between Ltmp168 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1285:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1285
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
Lloh642:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh643:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB13_2
; %bb.1:
Lloh644:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh645:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	b	LBB13_9
LBB13_2:
Lloh646:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh647:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB13_9
; %bb.3:
Lloh648:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh649:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh650:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh651:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh652:
	adrp	x2, l__unnamed_cfstring_.365@PAGE
Lloh653:
	add	x2, x2, l__unnamed_cfstring_.365@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.4:
Lloh654:
	adrp	x2, l__unnamed_cfstring_.368@PAGE
Lloh655:
	add	x2, x2, l__unnamed_cfstring_.368@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.5:
Lloh656:
	adrp	x2, l__unnamed_cfstring_.371@PAGE
Lloh657:
	add	x2, x2, l__unnamed_cfstring_.371@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.6:
Lloh658:
	adrp	x2, l__unnamed_cfstring_.374@PAGE
Lloh659:
	add	x2, x2, l__unnamed_cfstring_.374@PAGEOFF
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
Lloh660:
	adrp	x2, l__unnamed_cfstring_.377@PAGE
Lloh661:
	add	x2, x2, l__unnamed_cfstring_.377@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_13
; %bb.11:
Lloh662:
	adrp	x2, l__unnamed_cfstring_.380@PAGE
Lloh663:
	add	x2, x2, l__unnamed_cfstring_.380@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_13
; %bb.12:
Lloh664:
	adrp	x2, l__unnamed_cfstring_.383@PAGE
Lloh665:
	add	x2, x2, l__unnamed_cfstring_.383@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB13_14
LBB13_13:
	mov	w20, #0                         ; =0x0
	b	LBB13_8
LBB13_14:
Lloh666:
	adrp	x2, l__unnamed_cfstring_.386@PAGE
Lloh667:
	add	x2, x2, l__unnamed_cfstring_.386@PAGEOFF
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
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpLdr	Lloh644, Lloh645
	.loh AdrpLdr	Lloh646, Lloh647
	.loh AdrpAdd	Lloh652, Lloh653
	.loh AdrpLdr	Lloh650, Lloh651
	.loh AdrpLdr	Lloh648, Lloh649
	.loh AdrpAdd	Lloh654, Lloh655
	.loh AdrpAdd	Lloh656, Lloh657
	.loh AdrpAdd	Lloh658, Lloh659
	.loh AdrpAdd	Lloh660, Lloh661
	.loh AdrpAdd	Lloh662, Lloh663
	.loh AdrpAdd	Lloh664, Lloh665
	.loh AdrpAdd	Lloh666, Lloh667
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
Lloh668:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh669:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB14_2
; %bb.1:
Lloh670:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh671:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB14_3
LBB14_2:
Lloh672:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh673:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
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
	.loh AdrpLdr	Lloh668, Lloh669
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpLdr	Lloh672, Lloh673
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
Lloh674:
	adrp	x9, _gEnts@PAGE
Lloh675:
	add	x9, x9, _gEnts@PAGEOFF
	umaddl	x8, w19, w8, x9
	add	x21, x8, #40
	adrp	x22, _gBounds.2@PAGE
Lloh676:
	adrp	x8, lCPI15_0@PAGE
Lloh677:
	ldr	d0, [x8, lCPI15_0@PAGEOFF]
	str	d0, [sp, #56]                   ; 8-byte Folded Spill
	adrp	x23, _gBounds.3@PAGE
Lloh678:
	adrp	x8, lCPI15_1@PAGE
Lloh679:
	ldr	d0, [x8, lCPI15_1@PAGEOFF]
	str	d0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x9, #4629700416936869888        ; =0x4040000000000000
	mov	x8, #4633078116657397760        ; =0x404c000000000000
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
	mov	x8, #-4585227370616586240       ; =0xc05e000000000000
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
Lloh680:
	adrp	x8, lCPI15_2@PAGE
Lloh681:
	ldr	d13, [x8, lCPI15_2@PAGEOFF]
Lloh682:
	adrp	x8, lCPI15_3@PAGE
Lloh683:
	ldr	d8, [x8, lCPI15_3@PAGEOFF]
	mov	x9, #-4588042120383692800       ; =0xc054000000000000
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	fmov	d10, x8
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	stp	x8, x9, [sp, #8]                ; 16-byte Folded Spill
Lloh684:
	adrp	x8, lCPI15_4@PAGE
Lloh685:
	ldr	d11, [x8, lCPI15_4@PAGEOFF]
Lloh686:
	adrp	x8, lCPI15_5@PAGE
Lloh687:
	ldr	d12, [x8, lCPI15_5@PAGEOFF]
	mov	w24, #8                         ; =0x8
Lloh688:
	adrp	x8, lCPI15_7@PAGE
Lloh689:
	ldr	d15, [x8, lCPI15_7@PAGEOFF]
	mov	w25, #171                       ; =0xab
	mov	w26, #6                         ; =0x6
Lloh690:
	adrp	x27, lCPI15_6@PAGE
Lloh691:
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
	.loh AdrpAdd	Lloh690, Lloh691
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpAdrp	Lloh686, Lloh688
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpAdrp	Lloh684, Lloh686
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpAdrp	Lloh680, Lloh682
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpLdr	Lloh678, Lloh679
	.loh AdrpAdrp	Lloh676, Lloh678
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpAdd	Lloh674, Lloh675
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
Lloh692:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh693:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh694:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x23, _gMode@PAGE
	ldr	x0, [x23, _gMode@PAGEOFF]
Lloh695:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh696:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh697:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh698:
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
Lloh699:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh700:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
Ltmp184:
	bl	_objc_msgSend
Ltmp185:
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
Lloh701:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh702:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
Ltmp187:
	add	x2, sp, #272
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp188:
; %bb.5:
	mov	x21, x0
	cbz	x0, LBB16_14
; %bb.6:
	ldr	x8, [sp, #288]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.398@PAGE
LBB16_7:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_8 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
LBB16_8:                                ;   Parent Loop BB16_7 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #288]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_10
; %bb.9:                                ;   in Loop: Header=BB16_8 Depth=2
Ltmp190:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp191:
LBB16_10:                               ;   in Loop: Header=BB16_8 Depth=2
	ldr	x8, [sp, #280]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp192:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp193:
; %bb.11:                               ;   in Loop: Header=BB16_8 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_8
; %bb.12:                               ;   in Loop: Header=BB16_7 Depth=1
Ltmp195:
	add	x2, sp, #272
	sub	x3, x29, #224
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp196:
; %bb.13:                               ;   in Loop: Header=BB16_7 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_7
LBB16_14:
Ltmp198:
	mov	x0, x20
	bl	_objc_release
Ltmp199:
; %bb.15:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #240]
	stp	q0, q0, [sp, #208]
	ldr	x20, [x27, _gLayerSnaps@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp200:
	add	x2, sp, #208
	add	x3, sp, #720
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp201:
; %bb.16:
	mov	x21, x0
	cbz	x0, LBB16_25
; %bb.17:
	ldr	x8, [sp, #224]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.402@PAGE
LBB16_18:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_19 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.402@PAGEOFF]
LBB16_19:                               ;   Parent Loop BB16_18 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #224]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_21
; %bb.20:                               ;   in Loop: Header=BB16_19 Depth=2
Ltmp203:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp204:
LBB16_21:                               ;   in Loop: Header=BB16_19 Depth=2
	ldr	x8, [sp, #216]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp205:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp206:
; %bb.22:                               ;   in Loop: Header=BB16_19 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_19
; %bb.23:                               ;   in Loop: Header=BB16_18 Depth=1
Ltmp208:
	add	x2, sp, #208
	add	x3, sp, #720
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp209:
; %bb.24:                               ;   in Loop: Header=BB16_18 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_18
LBB16_25:
Ltmp211:
	mov	x0, x20
	bl	_objc_release
Ltmp212:
; %bb.26:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
Lloh703:
	adrp	x8, _gLayerNames@PAGE
Lloh704:
	ldr	x20, [x8, _gLayerNames@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp213:
	add	x2, sp, #144
	add	x3, sp, #592
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp214:
; %bb.27:
	mov	x21, x0
	cbz	x0, LBB16_36
; %bb.28:
	ldr	x8, [sp, #160]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.398@PAGE
LBB16_29:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_30 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
LBB16_30:                               ;   Parent Loop BB16_29 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_32
; %bb.31:                               ;   in Loop: Header=BB16_30 Depth=2
Ltmp216:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp217:
LBB16_32:                               ;   in Loop: Header=BB16_30 Depth=2
	ldr	x8, [sp, #152]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp218:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp219:
; %bb.33:                               ;   in Loop: Header=BB16_30 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_30
; %bb.34:                               ;   in Loop: Header=BB16_29 Depth=1
Ltmp221:
	add	x2, sp, #144
	add	x3, sp, #592
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp222:
; %bb.35:                               ;   in Loop: Header=BB16_29 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_29
LBB16_36:
Ltmp224:
	mov	x0, x20
	bl	_objc_release
Ltmp225:
; %bb.37:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Lloh705:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh706:
	ldr	x20, [x8, _gLayerHpBgs@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp226:
	add	x2, sp, #80
	add	x3, sp, #464
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp227:
; %bb.38:
	mov	x21, x0
	cbz	x0, LBB16_47
; %bb.39:
	ldr	x8, [sp, #96]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.398@PAGE
LBB16_40:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_41 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
LBB16_41:                               ;   Parent Loop BB16_40 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_43
; %bb.42:                               ;   in Loop: Header=BB16_41 Depth=2
Ltmp229:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp230:
LBB16_43:                               ;   in Loop: Header=BB16_41 Depth=2
	ldr	x8, [sp, #88]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp231:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp232:
; %bb.44:                               ;   in Loop: Header=BB16_41 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_41
; %bb.45:                               ;   in Loop: Header=BB16_40 Depth=1
Ltmp234:
	add	x2, sp, #80
	add	x3, sp, #464
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp235:
; %bb.46:                               ;   in Loop: Header=BB16_40 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_40
LBB16_47:
Ltmp237:
	mov	x0, x20
	bl	_objc_release
Ltmp238:
; %bb.48:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh707:
	adrp	x8, _gLayerHpFills@PAGE
Lloh708:
	ldr	x20, [x8, _gLayerHpFills@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Ltmp239:
	add	x2, sp, #16
	add	x3, sp, #336
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp240:
; %bb.49:
	mov	x21, x0
	cbz	x0, LBB16_58
; %bb.50:
	ldr	x8, [sp, #32]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.398@PAGE
LBB16_51:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_52 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
LBB16_52:                               ;   Parent Loop BB16_51 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB16_54
; %bb.53:                               ;   in Loop: Header=BB16_52 Depth=2
Ltmp242:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp243:
LBB16_54:                               ;   in Loop: Header=BB16_52 Depth=2
	ldr	x8, [sp, #24]
	add	x8, x8, x26, lsl #3
	ldr	x0, [x8]
Ltmp244:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp245:
; %bb.55:                               ;   in Loop: Header=BB16_52 Depth=2
	add	x26, x26, #1
	cmp	x21, x26
	b.ne	LBB16_52
; %bb.56:                               ;   in Loop: Header=BB16_51 Depth=1
Ltmp247:
	add	x2, sp, #16
	add	x3, sp, #336
	mov	x0, x20
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp248:
; %bb.57:                               ;   in Loop: Header=BB16_51 Depth=1
	mov	x21, x0
	cbnz	x0, LBB16_51
LBB16_58:
Ltmp255:
	mov	x0, x20
	bl	_objc_release
Ltmp256:
LBB16_59:
	ldr	x0, [x28, _gLayerBoxes@PAGEOFF]
	str	xzr, [x28, _gLayerBoxes@PAGEOFF]
Ltmp257:
	bl	_objc_release
Ltmp258:
; %bb.60:
	ldr	x0, [x27, _gLayerSnaps@PAGEOFF]
	str	xzr, [x27, _gLayerSnaps@PAGEOFF]
Ltmp259:
	bl	_objc_release
Ltmp260:
; %bb.61:
	adrp	x8, _gLayerNames@PAGE
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
	str	xzr, [x8, _gLayerNames@PAGEOFF]
Ltmp261:
	bl	_objc_release
Ltmp262:
; %bb.62:
	adrp	x8, _gLayerHpBgs@PAGE
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
	str	xzr, [x8, _gLayerHpBgs@PAGEOFF]
Ltmp263:
	bl	_objc_release
Ltmp264:
; %bb.63:
	adrp	x8, _gLayerHpFills@PAGE
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
	str	xzr, [x8, _gLayerHpFills@PAGEOFF]
Ltmp265:
	bl	_objc_release
Ltmp266:
	b	LBB16_76
LBB16_64:
	ldr	x0, [x23, _gMode@PAGEOFF]
Lloh709:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh710:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	mov	x1, x19
	bl	_objc_msgSend
	cbz	w0, LBB16_72
; %bb.65:
	adrp	x20, _gImageLayerRemote@PAGE
	ldr	x0, [x20, _gImageLayerRemote@PAGEOFF]
	cbz	x0, LBB16_67
; %bb.66:
Ltmp176:
	str	xzr, [sp]
Lloh711:
	adrp	x1, l_.str.406@PAGE
Lloh712:
	add	x1, x1, l_.str.406@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp177:
LBB16_67:
	adrp	x21, _gImageLayer@PAGE
	ldr	x0, [x21, _gImageLayer@PAGEOFF]
	cbz	x0, LBB16_71
; %bb.68:
Lloh713:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh714:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
Ltmp179:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp180:
; %bb.69:
	ldr	x0, [x21, _gImageLayer@PAGEOFF]
Lloh715:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.402@PAGE
Lloh716:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.402@PAGEOFF]
Ltmp181:
	bl	_objc_msgSend
Ltmp182:
LBB16_70:
	ldr	x0, [x21, _gImageLayer@PAGEOFF]
	str	xzr, [x21, _gImageLayer@PAGEOFF]
	bl	_objc_release
LBB16_71:
	str	xzr, [x20, _gImageLayerRemote@PAGEOFF]
	b	LBB16_76
LBB16_72:
	ldr	x0, [x23, _gMode@PAGEOFF]
Lloh717:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh718:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x19
	bl	_objc_msgSend
	cbz	w0, LBB16_76
; %bb.73:
	adrp	x20, _gCanvasWebView@PAGE
	ldr	x0, [x20, _gCanvasWebView@PAGEOFF]
	cbz	x0, LBB16_75
; %bb.74:
Lloh719:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.398@PAGE
Lloh720:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.398@PAGEOFF]
Ltmp170:
	bl	_objc_msgSend
Ltmp171:
LBB16_75:
	ldr	x0, [x20, _gCanvasWebView@PAGEOFF]
	str	xzr, [x20, _gCanvasWebView@PAGEOFF]
	bl	_objc_release
Lloh721:
	adrp	x8, _gCanvasWebViewRemote@PAGE
	str	xzr, [x8, _gCanvasWebViewRemote@PAGEOFF]
Lloh722:
	adrp	x8, _gCanvasHTML@PAGE
	ldr	x0, [x8, _gCanvasHTML@PAGEOFF]
	str	xzr, [x8, _gCanvasHTML@PAGEOFF]
	bl	_objc_release
Lloh723:
	adrp	x8, _gCanvasReady@PAGE
	strb	wzr, [x8, _gCanvasReady@PAGEOFF]
Lloh724:
	adrp	x8, _gCanvasTitleSeen@PAGE
	strb	wzr, [x8, _gCanvasTitleSeen@PAGEOFF]
Lloh725:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
LBB16_76:
	ldr	x0, [x23, _gMode@PAGEOFF]
	str	xzr, [x23, _gMode@PAGEOFF]
Ltmp267:
	bl	_objc_release
Ltmp268:
; %bb.77:
	ldur	x8, [x29, #-96]
Lloh726:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh727:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh728:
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
Ltmp172:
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
Ltmp173:
	str	x19, [sp]
Lloh729:
	adrp	x0, l__unnamed_cfstring_.409@PAGE
Lloh730:
	add	x0, x0, l__unnamed_cfstring_.409@PAGEOFF
	bl	_rl_log
Ltmp174:
; %bb.83:
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB16_75
LBB16_84:
Ltmp175:
	b	LBB16_113
LBB16_85:
Ltmp178:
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
Ltmp183:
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
Ltmp186:
	mov	x19, x0
	cbnz	w1, LBB16_108
	b	LBB16_115
LBB16_92:
Ltmp241:
	b	LBB16_107
LBB16_93:
Ltmp228:
	b	LBB16_107
LBB16_94:
Ltmp215:
	b	LBB16_107
LBB16_95:
Ltmp202:
	b	LBB16_107
LBB16_96:
Ltmp189:
	b	LBB16_107
LBB16_97:
Ltmp249:
	b	LBB16_107
LBB16_98:
Ltmp236:
	b	LBB16_107
LBB16_99:
Ltmp223:
	b	LBB16_107
LBB16_100:
Ltmp210:
	b	LBB16_107
LBB16_101:
Ltmp197:
	b	LBB16_107
LBB16_102:
Ltmp246:
	b	LBB16_107
LBB16_103:
Ltmp233:
	b	LBB16_107
LBB16_104:
Ltmp220:
	b	LBB16_107
LBB16_105:
Ltmp207:
	b	LBB16_107
LBB16_106:
Ltmp194:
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
Ltmp250:
	str	x19, [sp]
Lloh731:
	adrp	x0, l__unnamed_cfstring_.405@PAGE
Lloh732:
	add	x0, x0, l__unnamed_cfstring_.405@PAGEOFF
	bl	_rl_log
Ltmp251:
; %bb.110:
Ltmp253:
	mov	x0, x19
	bl	_objc_release
Ltmp254:
; %bb.111:
	bl	_objc_end_catch
	b	LBB16_59
LBB16_112:
Ltmp252:
LBB16_113:
	mov	x19, x0
	bl	_objc_end_catch
	b	LBB16_115
LBB16_114:
Ltmp269:
	mov	x19, x0
LBB16_115:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpLdrGotLdr	Lloh692, Lloh693, Lloh694
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpAdd	Lloh709, Lloh710
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpLdr	Lloh713, Lloh714
	.loh AdrpLdr	Lloh715, Lloh716
	.loh AdrpAdd	Lloh717, Lloh718
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdrp	Lloh724, Lloh725
	.loh AdrpAdrp	Lloh723, Lloh724
	.loh AdrpAdrp	Lloh721, Lloh722
	.loh AdrpLdrGotLdr	Lloh726, Lloh727, Lloh728
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpAdd	Lloh731, Lloh732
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
	.uleb128 Ltmp184-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp184
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp184-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp185-Ltmp184                ;   Call between Ltmp184 and Ltmp185
	.uleb128 Ltmp186-Lfunc_begin4           ;     jumps to Ltmp186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp185-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp187-Ltmp185                ;   Call between Ltmp185 and Ltmp187
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp187-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp188-Ltmp187                ;   Call between Ltmp187 and Ltmp188
	.uleb128 Ltmp189-Lfunc_begin4           ;     jumps to Ltmp189
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp190-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp193-Ltmp190                ;   Call between Ltmp190 and Ltmp193
	.uleb128 Ltmp194-Lfunc_begin4           ;     jumps to Ltmp194
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp195-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp196-Ltmp195                ;   Call between Ltmp195 and Ltmp196
	.uleb128 Ltmp197-Lfunc_begin4           ;     jumps to Ltmp197
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp198-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp199-Ltmp198                ;   Call between Ltmp198 and Ltmp199
	.uleb128 Ltmp269-Lfunc_begin4           ;     jumps to Ltmp269
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp199-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp200-Ltmp199                ;   Call between Ltmp199 and Ltmp200
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp200-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp201-Ltmp200                ;   Call between Ltmp200 and Ltmp201
	.uleb128 Ltmp202-Lfunc_begin4           ;     jumps to Ltmp202
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp203-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp206-Ltmp203                ;   Call between Ltmp203 and Ltmp206
	.uleb128 Ltmp207-Lfunc_begin4           ;     jumps to Ltmp207
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp208-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp209-Ltmp208                ;   Call between Ltmp208 and Ltmp209
	.uleb128 Ltmp210-Lfunc_begin4           ;     jumps to Ltmp210
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp211-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp212-Ltmp211                ;   Call between Ltmp211 and Ltmp212
	.uleb128 Ltmp269-Lfunc_begin4           ;     jumps to Ltmp269
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp212-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp213-Ltmp212                ;   Call between Ltmp212 and Ltmp213
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp213-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp214-Ltmp213                ;   Call between Ltmp213 and Ltmp214
	.uleb128 Ltmp215-Lfunc_begin4           ;     jumps to Ltmp215
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp216-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp219-Ltmp216                ;   Call between Ltmp216 and Ltmp219
	.uleb128 Ltmp220-Lfunc_begin4           ;     jumps to Ltmp220
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp221-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp222-Ltmp221                ;   Call between Ltmp221 and Ltmp222
	.uleb128 Ltmp223-Lfunc_begin4           ;     jumps to Ltmp223
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp224-Lfunc_begin4           ; >> Call Site 17 <<
	.uleb128 Ltmp225-Ltmp224                ;   Call between Ltmp224 and Ltmp225
	.uleb128 Ltmp269-Lfunc_begin4           ;     jumps to Ltmp269
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp225-Lfunc_begin4           ; >> Call Site 18 <<
	.uleb128 Ltmp226-Ltmp225                ;   Call between Ltmp225 and Ltmp226
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp226-Lfunc_begin4           ; >> Call Site 19 <<
	.uleb128 Ltmp227-Ltmp226                ;   Call between Ltmp226 and Ltmp227
	.uleb128 Ltmp228-Lfunc_begin4           ;     jumps to Ltmp228
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp229-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp232-Ltmp229                ;   Call between Ltmp229 and Ltmp232
	.uleb128 Ltmp233-Lfunc_begin4           ;     jumps to Ltmp233
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp234-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp235-Ltmp234                ;   Call between Ltmp234 and Ltmp235
	.uleb128 Ltmp236-Lfunc_begin4           ;     jumps to Ltmp236
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp237-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Ltmp238-Ltmp237                ;   Call between Ltmp237 and Ltmp238
	.uleb128 Ltmp269-Lfunc_begin4           ;     jumps to Ltmp269
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp238-Lfunc_begin4           ; >> Call Site 23 <<
	.uleb128 Ltmp239-Ltmp238                ;   Call between Ltmp238 and Ltmp239
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp239-Lfunc_begin4           ; >> Call Site 24 <<
	.uleb128 Ltmp240-Ltmp239                ;   Call between Ltmp239 and Ltmp240
	.uleb128 Ltmp241-Lfunc_begin4           ;     jumps to Ltmp241
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp242-Lfunc_begin4           ; >> Call Site 25 <<
	.uleb128 Ltmp245-Ltmp242                ;   Call between Ltmp242 and Ltmp245
	.uleb128 Ltmp246-Lfunc_begin4           ;     jumps to Ltmp246
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp247-Lfunc_begin4           ; >> Call Site 26 <<
	.uleb128 Ltmp248-Ltmp247                ;   Call between Ltmp247 and Ltmp248
	.uleb128 Ltmp249-Lfunc_begin4           ;     jumps to Ltmp249
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp255-Lfunc_begin4           ; >> Call Site 27 <<
	.uleb128 Ltmp266-Ltmp255                ;   Call between Ltmp255 and Ltmp266
	.uleb128 Ltmp269-Lfunc_begin4           ;     jumps to Ltmp269
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp266-Lfunc_begin4           ; >> Call Site 28 <<
	.uleb128 Ltmp176-Ltmp266                ;   Call between Ltmp266 and Ltmp176
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp176-Lfunc_begin4           ; >> Call Site 29 <<
	.uleb128 Ltmp177-Ltmp176                ;   Call between Ltmp176 and Ltmp177
	.uleb128 Ltmp178-Lfunc_begin4           ;     jumps to Ltmp178
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp179-Lfunc_begin4           ; >> Call Site 30 <<
	.uleb128 Ltmp182-Ltmp179                ;   Call between Ltmp179 and Ltmp182
	.uleb128 Ltmp183-Lfunc_begin4           ;     jumps to Ltmp183
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp182-Lfunc_begin4           ; >> Call Site 31 <<
	.uleb128 Ltmp170-Ltmp182                ;   Call between Ltmp182 and Ltmp170
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp170-Lfunc_begin4           ; >> Call Site 32 <<
	.uleb128 Ltmp171-Ltmp170                ;   Call between Ltmp170 and Ltmp171
	.uleb128 Ltmp172-Lfunc_begin4           ;     jumps to Ltmp172
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin4           ; >> Call Site 33 <<
	.uleb128 Ltmp267-Ltmp171                ;   Call between Ltmp171 and Ltmp267
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp267-Lfunc_begin4           ; >> Call Site 34 <<
	.uleb128 Ltmp268-Ltmp267                ;   Call between Ltmp267 and Ltmp268
	.uleb128 Ltmp269-Lfunc_begin4           ;     jumps to Ltmp269
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp268-Lfunc_begin4           ; >> Call Site 35 <<
	.uleb128 Ltmp173-Ltmp268                ;   Call between Ltmp268 and Ltmp173
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp173-Lfunc_begin4           ; >> Call Site 36 <<
	.uleb128 Ltmp174-Ltmp173                ;   Call between Ltmp173 and Ltmp174
	.uleb128 Ltmp175-Lfunc_begin4           ;     jumps to Ltmp175
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp174-Lfunc_begin4           ; >> Call Site 37 <<
	.uleb128 Ltmp250-Ltmp174                ;   Call between Ltmp174 and Ltmp250
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp250-Lfunc_begin4           ; >> Call Site 38 <<
	.uleb128 Ltmp251-Ltmp250                ;   Call between Ltmp250 and Ltmp251
	.uleb128 Ltmp252-Lfunc_begin4           ;     jumps to Ltmp252
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp253-Lfunc_begin4           ; >> Call Site 39 <<
	.uleb128 Ltmp254-Ltmp253                ;   Call between Ltmp253 and Ltmp254
	.uleb128 Ltmp269-Lfunc_begin4           ;     jumps to Ltmp269
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp254-Lfunc_begin4           ; >> Call Site 40 <<
	.uleb128 Lfunc_end4-Ltmp254             ;   Call between Ltmp254 and Lfunc_end4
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
Ltmp1286:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1286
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
	sub	sp, sp, #512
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
Lloh733:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh734:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh735:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	bl	_objc_retain
	str	x20, [sp, #80]                  ; 8-byte Folded Spill
	strb	wzr, [x20]
	adrp	x8, _gFallbackNote@PAGE
	ldr	x0, [x8, _gFallbackNote@PAGEOFF]
	str	xzr, [x8, _gFallbackNote@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gCanvasError@PAGE
	ldr	x0, [x8, _gCanvasError@PAGEOFF]
	str	xzr, [x8, _gCanvasError@PAGEOFF]
	bl	_objc_release
Lloh736:
	adrp	x8, _gWin@PAGE
Lloh737:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh738:
	adrp	x8, _gRoot@PAGE
Lloh739:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB17_4
; %bb.1:
Lloh740:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh741:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh742:
	ldr	w8, [x8]
Lloh743:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh744:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh745:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB17_5
; %bb.2:
Lloh746:
	adrp	x0, l__unnamed_cfstring_.34@PAGE
Lloh747:
	add	x0, x0, l__unnamed_cfstring_.34@PAGEOFF
	bl	_esp_set_error
LBB17_3:
	mov	w20, #0                         ; =0x0
	b	LBB17_350
LBB17_4:
Lloh748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh749:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
	b	LBB17_165
LBB17_5:
Lloh750:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.465@PAGE
Lloh751:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.465@PAGEOFF]
Lloh752:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh753:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp270:
	str	x19, [sp, #88]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp271:
; %bb.6:
Ltmp272:
Lloh754:
	adrp	x0, l__unnamed_cfstring_.470@PAGE
Lloh755:
	add	x0, x0, l__unnamed_cfstring_.470@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp273:
; %bb.7:
Ltmp274:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_opt_respondsToSelector
Ltmp275:
; %bb.8:
	adrp	x28, _OBJC_SELECTOR_REFERENCES_.400@PAGE
	tbz	w0, #0, LBB17_30
; %bb.9:
Ltmp277:
Lloh756:
	adrp	x0, l__unnamed_cfstring_.470@PAGE
Lloh757:
	add	x0, x0, l__unnamed_cfstring_.470@PAGEOFF
	bl	_NSSelectorFromString
Ltmp278:
; %bb.10:
	mov	x2, x0
Lloh758:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.472@PAGE
Lloh759:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.472@PAGEOFF]
Ltmp279:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp280:
; %bb.11:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #208]
	stp	q0, q0, [sp, #176]
	ldr	x25, [x28, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
Ltmp282:
Lloh760:
	adrp	x0, l__unnamed_nsarray_.481@PAGE
Lloh761:
	add	x0, x0, l__unnamed_nsarray_.481@PAGEOFF
	add	x2, sp, #176
	sub	x3, x29, #240
	mov	x1, x25
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp283:
; %bb.12:
	mov	x26, x0
	cbz	x0, LBB17_29
; %bb.13:
	ldr	x8, [sp, #192]
	ldr	x19, [x8]
Lloh762:
	adrp	x27, l__unnamed_nsarray_.481@PAGE
Lloh763:
	add	x27, x27, l__unnamed_nsarray_.481@PAGEOFF
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.482@PAGE
LBB17_14:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB17_15 Depth 2
	mov	x22, #0                         ; =0x0
LBB17_15:                               ;   Parent Loop BB17_14 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #192]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB17_17
; %bb.16:                               ;   in Loop: Header=BB17_15 Depth=2
Ltmp285:
	mov	x0, x27
	bl	_objc_enumerationMutation
Ltmp286:
LBB17_17:                               ;   in Loop: Header=BB17_15 Depth=2
	ldr	x8, [sp, #184]
	add	x8, x8, x22, lsl #3
	ldr	x0, [x8]
Ltmp288:
	bl	_NSSelectorFromString
Ltmp289:
; %bb.18:                               ;   in Loop: Header=BB17_15 Depth=2
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	cbz	x8, LBB17_26
; %bb.19:                               ;   in Loop: Header=BB17_15 Depth=2
Ltmp290:
	mov	x20, x0
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp291:
; %bb.20:                               ;   in Loop: Header=BB17_15 Depth=2
	tbz	w0, #0, LBB17_26
; %bb.21:                               ;   in Loop: Header=BB17_15 Depth=2
Ltmp293:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	mov	x1, x24
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp294:
; %bb.22:                               ;   in Loop: Header=BB17_15 Depth=2
	mov	x23, x0
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.482@PAGEOFF]
Ltmp295:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp296:
; %bb.23:                               ;   in Loop: Header=BB17_15 Depth=2
Ltmp297:
	mov	x0, x23
	bl	_objc_opt_isKindOfClass
Ltmp298:
; %bb.24:                               ;   in Loop: Header=BB17_15 Depth=2
	tbnz	w0, #0, LBB17_52
; %bb.25:                               ;   in Loop: Header=BB17_15 Depth=2
Ltmp300:
	mov	x0, x23
	bl	_objc_release
Ltmp301:
LBB17_26:                               ;   in Loop: Header=BB17_15 Depth=2
	add	x22, x22, #1
	cmp	x26, x22
	b.ne	LBB17_15
; %bb.27:                               ;   in Loop: Header=BB17_14 Depth=1
Ltmp302:
	add	x2, sp, #176
	sub	x3, x29, #240
	mov	x0, x27
	mov	x1, x25
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp303:
; %bb.28:                               ;   in Loop: Header=BB17_14 Depth=1
	mov	x26, x0
	cbnz	x0, LBB17_14
LBB17_29:
Ltmp305:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp306:
LBB17_30:
Ltmp307:
Lloh764:
	adrp	x0, l__unnamed_cfstring_.485@PAGE
Lloh765:
	add	x0, x0, l__unnamed_cfstring_.485@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp308:
; %bb.31:
	mov	x24, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #144]
	stp	q0, q0, [sp, #112]
Lloh766:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.487@PAGE
Lloh767:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.487@PAGEOFF]
Ltmp310:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp311:
; %bb.32:
	mov	x19, x0
	ldr	x1, [x28, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
Ltmp312:
	add	x2, sp, #112
	add	x3, sp, #240
	str	x1, [sp, #96]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp313:
; %bb.33:
	mov	x26, x0
	str	x19, [sp, #104]                 ; 8-byte Folded Spill
	mov	x23, #0                         ; =0x0
	cbz	x0, LBB17_52
; %bb.34:
	ldr	x8, [sp, #128]
	ldr	x19, [x8]
	mov	x22, #-1                        ; =0xffffffffffffffff
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.482@PAGE
LBB17_35:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB17_36 Depth 2
	mov	x25, #0                         ; =0x0
Lloh768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.489@PAGE
Lloh769:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.489@PAGEOFF]
LBB17_36:                               ;   Parent Loop BB17_35 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #128]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB17_38
; %bb.37:                               ;   in Loop: Header=BB17_36 Depth=2
Ltmp315:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp316:
LBB17_38:                               ;   in Loop: Header=BB17_36 Depth=2
	ldr	x8, [sp, #120]
	add	x8, x8, x25, lsl #3
	ldr	x20, [x8]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.482@PAGEOFF]
Ltmp317:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp318:
; %bb.39:                               ;   in Loop: Header=BB17_36 Depth=2
Ltmp319:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp320:
; %bb.40:                               ;   in Loop: Header=BB17_36 Depth=2
	tbz	w0, #0, LBB17_49
; %bb.41:                               ;   in Loop: Header=BB17_36 Depth=2
	cbz	x24, LBB17_44
; %bb.42:                               ;   in Loop: Header=BB17_36 Depth=2
Ltmp322:
	mov	x0, x20
	mov	x1, x24
	bl	_objc_opt_isKindOfClass
Ltmp323:
; %bb.43:                               ;   in Loop: Header=BB17_36 Depth=2
	mov	x28, x0
	b	LBB17_45
LBB17_44:                               ;   in Loop: Header=BB17_36 Depth=2
	mov	w28, #0                         ; =0x0
LBB17_45:                               ;   in Loop: Header=BB17_36 Depth=2
Ltmp324:
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
Ltmp325:
; %bb.46:                               ;   in Loop: Header=BB17_36 Depth=2
	tst	w28, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x28, x8, eq
	cmp	x28, x22
	b.le	LBB17_49
; %bb.47:                               ;   in Loop: Header=BB17_36 Depth=2
	mov	x0, x20
	bl	_objc_retain
Ltmp327:
	mov	x0, x23
	bl	_objc_release
Ltmp328:
; %bb.48:                               ;   in Loop: Header=BB17_36 Depth=2
	mov	x23, x20
	mov	x22, x28
LBB17_49:                               ;   in Loop: Header=BB17_36 Depth=2
	add	x25, x25, #1
	cmp	x26, x25
	b.ne	LBB17_36
; %bb.50:                               ;   in Loop: Header=BB17_35 Depth=1
Ltmp329:
	add	x2, sp, #112
	add	x3, sp, #240
	ldp	x1, x0, [sp, #96]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp330:
; %bb.51:                               ;   in Loop: Header=BB17_35 Depth=1
	mov	x26, x0
	cbnz	x0, LBB17_35
LBB17_52:
Ltmp337:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp338:
; %bb.53:
Ltmp339:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp340:
; %bb.54:
	mov	x20, x23
LBB17_55:
Lloh770:
	adrp	x8, _gWinIsPassive@PAGE
	strb	wzr, [x8, _gWinIsPassive@PAGEOFF]
Lloh771:
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	wzr, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp341:
Lloh772:
	adrp	x0, l__unnamed_cfstring_.239@PAGE
Lloh773:
	add	x0, x0, l__unnamed_cfstring_.239@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp342:
; %bb.56:
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.433@PAGE
	str	x20, [sp, #96]                  ; 8-byte Folded Spill
	cbz	x0, LBB17_78
; %bb.57:
Lloh774:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh775:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
Ltmp343:
	bl	_objc_msgSend
Ltmp344:
; %bb.58:
	mov	x21, x0
	bl	_objc_retain
	cbz	x20, LBB17_61
; %bb.59:
Lloh776:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh777:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
Ltmp345:
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Ltmp346:
; %bb.60:
	mov	x23, x0
	b	LBB17_66
LBB17_61:
Lloh778:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.429@PAGE
Lloh779:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.429@PAGEOFF]
Lloh780:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.431@PAGE
Lloh781:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.431@PAGEOFF]
Ltmp347:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp348:
; %bb.62:
	mov	x20, x0
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp349:
	bl	_objc_msgSend
Ltmp350:
; %bb.63:
Lloh782:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh783:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp351:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp352:
; %bb.64:
Ltmp359:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
Ltmp360:
; %bb.65:
	mov	x21, x20
LBB17_66:
Ltmp361:
	mov	x0, x21
	bl	_objc_release
Ltmp362:
; %bb.67:
	ldr	x20, [sp, #96]                  ; 8-byte Folded Reload
	cbz	x23, LBB17_78
; %bb.68:
	mov	w8, #1                          ; =0x1
	adrp	x9, _gWinIsPassive@PAGE
	strb	w8, [x9, _gWinIsPassive@PAGEOFF]
	b	LBB17_88
LBB17_69:
Ltmp284:
	b	LBB17_389
LBB17_70:
Ltmp309:
	b	LBB17_389
LBB17_71:
Ltmp304:
	b	LBB17_389
LBB17_72:
Ltmp281:
	b	LBB17_389
LBB17_73:
Ltmp314:
	b	LBB17_389
LBB17_74:
Ltmp353:
	mov	x21, x1
	mov	x26, x0
	cmp	w21, #1
	b.ne	LBB17_395
; %bb.75:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp354:
	str	x20, [sp]
Lloh784:
	adrp	x0, l__unnamed_cfstring_.438@PAGE
Lloh785:
	add	x0, x0, l__unnamed_cfstring_.438@PAGEOFF
	bl	_rl_log
Ltmp355:
; %bb.76:
Ltmp357:
	mov	x0, x20
	bl	_objc_release
Ltmp358:
; %bb.77:
	bl	_objc_end_catch
	ldr	x20, [sp, #96]                  ; 8-byte Folded Reload
LBB17_78:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.439@PAGE
	cbz	x20, LBB17_82
; %bb.79:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.439@PAGEOFF]
Ltmp363:
	bl	_objc_alloc
Ltmp364:
; %bb.80:
Lloh786:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh787:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
Ltmp365:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp366:
; %bb.81:
	mov	x23, x0
	cbnz	x0, LBB17_88
LBB17_82:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.439@PAGEOFF]
Ltmp367:
	bl	_objc_alloc
Ltmp368:
; %bb.83:
	mov	x20, x0
Lloh788:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.429@PAGE
Lloh789:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.429@PAGEOFF]
Lloh790:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.431@PAGE
Lloh791:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.431@PAGEOFF]
Ltmp369:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp370:
; %bb.84:
	mov	x21, x0
	ldr	x1, [x22, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp371:
	bl	_objc_msgSend
Ltmp372:
; %bb.85:
Lloh792:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh793:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp373:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp374:
; %bb.86:
Ltmp376:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
Ltmp377:
; %bb.87:
	ldr	x19, [sp, #96]                  ; 8-byte Folded Reload
	cbz	x23, LBB17_114
LBB17_88:
	adrp	x21, _gClearColor@PAGE
	ldr	x2, [x21, _gClearColor@PAGEOFF]
	cbnz	x2, LBB17_92
; %bb.89:
Lloh794:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGE
Lloh795:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh796:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.445@PAGE
Lloh797:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.445@PAGEOFF]
Ltmp378:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp379:
; %bb.90:
	ldr	x8, [x21, _gClearColor@PAGEOFF]
	str	x0, [x21, _gClearColor@PAGEOFF]
Ltmp380:
	mov	x0, x8
	bl	_objc_release
Ltmp381:
; %bb.91:
	ldr	x2, [x21, _gClearColor@PAGEOFF]
LBB17_92:
Lloh798:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh799:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
Ltmp382:
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp383:
; %bb.93:
Lloh800:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh801:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp384:
	mov	x0, x23
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp385:
; %bb.94:
Lloh802:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh803:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh804:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh805:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh806:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
Ltmp386:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp387:
; %bb.95:
Lloh807:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh808:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Ltmp388:
	mov	x0, x23
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp389:
; %bb.96:
Lloh809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh810:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
Ltmp390:
	mov	x0, x23
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp391:
; %bb.97:
	str	x19, [sp, #104]                 ; 8-byte Folded Spill
	adrp	x8, _gWinIsPassive@PAGE
	ldrb	w8, [x8, _gWinIsPassive@PAGEOFF]
	tbnz	w8, #0, LBB17_120
; %bb.98:
Ltmp392:
	mov	x0, x23
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp393:
; %bb.99:
	mov	x24, x0
	cbz	x0, LBB17_117
; %bb.100:
Lloh811:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh812:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
Ltmp394:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp395:
; %bb.101:
	cbz	x0, LBB17_117
; %bb.102:
Ltmp396:
	str	x0, [sp]
Lloh813:
	adrp	x0, l_.str.493@PAGE
Lloh814:
	add	x0, x0, l_.str.493@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp397:
; %bb.103:
Ltmp398:
	mov	x28, x0
Lloh815:
	adrp	x0, l_.str.494@PAGE
Lloh816:
	add	x0, x0, l_.str.494@PAGEOFF
	bl	_rl_fn
Ltmp399:
; %bb.104:
	mov	x20, x0
	cbz	x28, LBB17_116
; %bb.105:
	cbz	x20, LBB17_116
; %bb.106:
Ltmp402:
Lloh817:
	adrp	x0, l_.str.498@PAGE
Lloh818:
	add	x0, x0, l_.str.498@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp403:
; %bb.107:
Ltmp404:
Lloh819:
	adrp	x0, l_.str.499@PAGE
Lloh820:
	add	x0, x0, l_.str.499@PAGEOFF
	bl	_rl_sel
Ltmp405:
; %bb.108:
Ltmp406:
	mov	x19, x0
Lloh821:
	adrp	x0, l_.str.500@PAGE
Lloh822:
	add	x0, x0, l_.str.500@PAGEOFF
	bl	_rl_cstr
Ltmp407:
; %bb.109:
Ltmp408:
	stp	x20, x0, [sp, #16]
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	stp	x28, x8, [sp]
Lloh823:
	adrp	x0, l_.str.501@PAGE
Lloh824:
	add	x0, x0, l_.str.501@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp409:
; %bb.110:
Ltmp410:
Lloh825:
	adrp	x0, l_.str.502@PAGE
Lloh826:
	add	x0, x0, l_.str.502@PAGEOFF
	bl	_rl_cstr
Ltmp411:
; %bb.111:
Ltmp412:
	stp	x20, x0, [sp, #16]
	stp	x28, x19, [sp]
Lloh827:
	adrp	x0, l_.str.501@PAGE
Lloh828:
	add	x0, x0, l_.str.501@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp413:
; %bb.112:
Ltmp414:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	stp	x8, x0, [sp, #8]
	str	x28, [sp]
Lloh829:
	adrp	x0, l__unnamed_cfstring_.505@PAGE
Lloh830:
	add	x0, x0, l__unnamed_cfstring_.505@PAGEOFF
	bl	_rl_log
Ltmp415:
; %bb.113:
	mov	w19, #1                         ; =0x1
	b	LBB17_118
LBB17_114:
Ltmp498:
Lloh831:
	adrp	x0, l__unnamed_cfstring_.442@PAGE
Lloh832:
	add	x0, x0, l__unnamed_cfstring_.442@PAGEOFF
	bl	_esp_set_error
Ltmp499:
; %bb.115:
Ltmp510:
	mov	x0, x19
	bl	_objc_release
Ltmp511:
	b	LBB17_218
LBB17_116:
Ltmp400:
	stp	x28, x20, [sp]
Lloh833:
	adrp	x0, l__unnamed_cfstring_.497@PAGE
Lloh834:
	add	x0, x0, l__unnamed_cfstring_.497@PAGEOFF
	bl	_rl_log
Ltmp401:
LBB17_117:
	mov	w19, #0                         ; =0x0
LBB17_118:
Ltmp416:
	mov	x0, x24
	bl	_objc_release
Ltmp417:
; %bb.119:
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	w19, [x8, _gWinForcedHitTestNil@PAGEOFF]
LBB17_120:
Lloh835:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.454@PAGE
Lloh836:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.454@PAGEOFF]
Ltmp418:
	bl	_objc_alloc
Ltmp419:
; %bb.121:
	mov	x20, x0
	ldr	x28, [x22, _OBJC_SELECTOR_REFERENCES_.433@PAGEOFF]
Ltmp420:
	mov	x0, x23
	mov	x1, x28
	bl	_objc_msgSend
Ltmp421:
; %bb.122:
Lloh837:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh838:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp422:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp423:
; %bb.123:
	mov	x24, x0
	cbz	x0, LBB17_215
; %bb.124:
	ldr	x2, [x21, _gClearColor@PAGEOFF]
Ltmp424:
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
Ltmp425:
; %bb.125:
Ltmp426:
	mov	x0, x24
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp427:
; %bb.126:
Ltmp428:
	mov	x0, x24
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp429:
; %bb.127:
Lloh839:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh840:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
Ltmp430:
	mov	x0, x24
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp431:
; %bb.128:
Lloh841:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh842:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp432:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
Ltmp433:
; %bb.129:
	mov	x0, x23
	bl	_objc_retain
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	x23, [x8, _gWin@PAGEOFF]
Ltmp434:
	bl	_objc_release
Ltmp435:
; %bb.130:
	mov	x0, x24
	bl	_objc_retain
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	x24, [x8, _gRoot@PAGEOFF]
Ltmp436:
	bl	_objc_release
Ltmp437:
; %bb.131:
Ltmp438:
	mov	x0, x23
	mov	x1, x28
	bl	_objc_msgSend
Ltmp439:
; %bb.132:
Lloh843:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh844:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh845:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh846:
	adrp	x8, _gBounds.3@PAGE
	str	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp441:
	mov	x0, x24
	mov	w1, #0                          ; =0x0
	bl	_esp_disable_interaction_recursive
Ltmp442:
; %bb.133:
	mov	x0, x23
	bl	_objc_retain
	adrp	x27, _gWinRemoteClass@PAGE
	ldr	x0, [x27, _gWinRemoteClass@PAGEOFF]
	str	xzr, [x27, _gWinRemoteClass@PAGEOFF]
Ltmp443:
	bl	_objc_release
Ltmp444:
; %bb.134:
Lloh847:
	adrp	x8, _gUIWindowHitTestIMP@PAGE
	str	xzr, [x8, _gUIWindowHitTestIMP@PAGEOFF]
	adrp	x28, _gWinHitTestIMP@PAGE
	str	xzr, [x28, _gWinHitTestIMP@PAGEOFF]
Lloh848:
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp445:
	mov	x0, x23
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp446:
; %bb.135:
	mov	x25, x0
	cbz	x0, LBB17_155
; %bb.136:
Lloh849:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh850:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
Ltmp447:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp448:
; %bb.137:
	cbz	x0, LBB17_155
; %bb.138:
Ltmp449:
	str	x0, [sp]
Lloh851:
	adrp	x0, l_.str.493@PAGE
Lloh852:
	add	x0, x0, l_.str.493@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp450:
; %bb.139:
	mov	x26, x0
	cbz	x0, LBB17_155
; %bb.140:
Ltmp451:
	str	x26, [sp]
Lloh853:
	adrp	x0, l_.str.508@PAGE
Lloh854:
	add	x0, x0, l_.str.508@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp452:
; %bb.141:
Ltmp453:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp454:
; %bb.142:
	ldr	x8, [x27, _gWinRemoteClass@PAGEOFF]
	str	x0, [x27, _gWinRemoteClass@PAGEOFF]
Ltmp455:
	mov	x0, x8
	bl	_objc_release
Ltmp456:
; %bb.143:
Ltmp457:
Lloh855:
	adrp	x0, l_.str.498@PAGE
Lloh856:
	add	x0, x0, l_.str.498@PAGEOFF
	bl	_rl_sel
Ltmp458:
; %bb.144:
Ltmp459:
	mov	x20, x0
	stp	x26, x0, [sp]
Lloh857:
	adrp	x0, l_.str.509@PAGE
Lloh858:
	add	x0, x0, l_.str.509@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp460:
; %bb.145:
	cbz	x0, LBB17_147
; %bb.146:
Ltmp461:
	str	x0, [sp]
Lloh859:
	adrp	x0, l_.str.510@PAGE
Lloh860:
	add	x0, x0, l_.str.510@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp462:
LBB17_147:
	str	x0, [x28, _gWinHitTestIMP@PAGEOFF]
Ltmp463:
Lloh861:
	adrp	x0, l_.str.511@PAGE
Lloh862:
	add	x0, x0, l_.str.511@PAGEOFF
	bl	_rl_class
Ltmp464:
; %bb.148:
	cbz	x0, LBB17_152
; %bb.149:
Ltmp465:
	stp	x0, x20, [sp]
Lloh863:
	adrp	x0, l_.str.509@PAGE
Lloh864:
	add	x0, x0, l_.str.509@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp466:
; %bb.150:
	cbz	x0, LBB17_152
; %bb.151:
Ltmp467:
	str	x0, [sp]
Lloh865:
	adrp	x0, l_.str.510@PAGE
Lloh866:
	add	x0, x0, l_.str.510@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp468:
LBB17_152:
	adrp	x8, _gUIWindowHitTestIMP@PAGE
	str	x0, [x8, _gUIWindowHitTestIMP@PAGEOFF]
Ltmp469:
Lloh867:
	adrp	x0, l_.str.513@PAGE
Lloh868:
	add	x0, x0, l_.str.513@PAGEOFF
	bl	_rl_cstr
Ltmp470:
; %bb.153:
Ltmp471:
	stp	x26, x0, [sp]
Lloh869:
	adrp	x0, l_.str.512@PAGE
Lloh870:
	add	x0, x0, l_.str.512@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp472:
; %bb.154:
	cmp	x0, #0
	cset	w8, ne
	adrp	x9, _gWinHasIgnoresHitTestIvar@PAGE
	strb	w8, [x9, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB17_155:
Lloh871:
	adrp	x19, l__unnamed_cfstring_.129@PAGE
Lloh872:
	add	x19, x19, l__unnamed_cfstring_.129@PAGEOFF
	stur	x19, [x29, #-240]
Ltmp473:
	sub	x1, x29, #240
	mov	x0, x23
	bl	_esp_probe_remote_hit_test
Ltmp474:
; %bb.156:
	mov	x21, x0
	ldur	x20, [x29, #-240]
	mov	x0, x20
	bl	_objc_retain
	adrp	x22, _gWinRemoteHitTestNil@PAGE
	strb	w21, [x22, _gWinRemoteHitTestNil@PAGEOFF]
	cmp	x20, #0
	csel	x21, x19, x20, eq
	mov	x0, x21
	bl	_objc_retain
	adrp	x26, _gWinHitTestTarget@PAGE
	ldr	x0, [x26, _gWinHitTestTarget@PAGEOFF]
	str	x21, [x26, _gWinHitTestTarget@PAGEOFF]
Ltmp475:
	bl	_objc_release
Ltmp476:
; %bb.157:
	ldr	x8, [x27, _gWinRemoteClass@PAGEOFF]
	cmp	x8, #0
	csel	x8, x19, x8, eq
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w9, [x9, _gWinIsPassive@PAGEOFF]
	adrp	x10, _gWinForcedHitTestNil@PAGE
	ldrb	w10, [x10, _gWinForcedHitTestNil@PAGEOFF]
	ldrb	w11, [x22, _gWinRemoteHitTestNil@PAGEOFF]
	ldr	x12, [x26, _gWinHitTestTarget@PAGEOFF]
	ldr	x13, [x28, _gWinHitTestIMP@PAGEOFF]
Lloh873:
	adrp	x14, _gUIWindowHitTestIMP@PAGE
Lloh874:
	ldr	x14, [x14, _gUIWindowHitTestIMP@PAGEOFF]
	adrp	x15, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w15, [x15, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp477:
	stp	x14, x15, [sp, #48]
	stp	x12, x13, [sp, #32]
	stp	x10, x11, [sp, #16]
Lloh875:
	adrp	x0, l__unnamed_cfstring_.516@PAGE
Lloh876:
	add	x0, x0, l__unnamed_cfstring_.516@PAGEOFF
	stp	x8, x9, [sp]
	bl	_rl_log
Ltmp478:
; %bb.158:
Ltmp479:
	mov	x0, x20
	bl	_objc_release
Ltmp480:
; %bb.159:
Ltmp481:
	mov	x0, x25
	bl	_objc_release
Ltmp482:
; %bb.160:
Ltmp483:
	mov	x0, x23
	bl	_objc_release
Ltmp484:
; %bb.161:
Ltmp485:
	mov	x0, x24
	bl	_objc_release
Ltmp486:
; %bb.162:
Ltmp487:
	mov	x0, x23
	bl	_objc_release
Ltmp488:
; %bb.163:
Ltmp489:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp490:
; %bb.164:
Lloh877:
	adrp	x8, _gWin@PAGE
Lloh878:
	ldr	x0, [x8, _gWin@PAGEOFF]
	ldr	x19, [sp, #88]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
LBB17_165:
Ltmp512:
	str	x1, [sp, #104]                  ; 8-byte Folded Spill
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp513:
; %bb.166:
Lloh879:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh880:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp524:
	str	x19, [sp, #88]                  ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
Ltmp525:
; %bb.167:
Lloh881:
	adrp	x25, l__unnamed_cfstring_.54@PAGE
Lloh882:
	add	x25, x25, l__unnamed_cfstring_.54@PAGEOFF
	cmp	x0, #0
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	csel	x22, x25, x8, eq
	mov	x0, x22
	bl	_objc_retain
Lloh883:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh884:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp526:
	mov	x0, x22
	mov	x1, x23
	mov	x2, x25
	bl	_objc_msgSend
Ltmp527:
; %bb.168:
	cbz	w0, LBB17_264
; %bb.169:
	adrp	x8, _gCanvasError@PAGE
	ldr	x0, [x8, _gCanvasError@PAGEOFF]
	str	xzr, [x8, _gCanvasError@PAGEOFF]
Ltmp528:
	bl	_objc_release
Ltmp529:
; %bb.170:
Lloh885:
	adrp	x8, _gCanvasReady@PAGE
	strb	wzr, [x8, _gCanvasReady@PAGEOFF]
Lloh886:
	adrp	x8, _gCanvasTitleSeen@PAGE
	strb	wzr, [x8, _gCanvasTitleSeen@PAGEOFF]
Lloh887:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
Ltmp530:
	bl	_objc_release
Ltmp531:
; %bb.171:
Lloh888:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh889:
	adrp	x8, _gJsFps@PAGE
	str	xzr, [x8, _gJsFps@PAGEOFF]
Lloh890:
	adrp	x8, _gJsDrawMs@PAGE
	str	xzr, [x8, _gJsDrawMs@PAGEOFF]
Lloh891:
	adrp	x8, _gJsN@PAGE
	str	wzr, [x8, _gJsN@PAGEOFF]
Lloh892:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh893:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh894:
	ldr	w8, [x8]
	cbz	w8, LBB17_214
; %bb.172:
Lloh895:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh896:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh897:
	ldr	w8, [x8]
	cbz	w8, LBB17_214
; %bb.173:
Ltmp532:
Lloh898:
	adrp	x0, l__unnamed_cfstring_.522@PAGE
Lloh899:
	add	x0, x0, l__unnamed_cfstring_.522@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp533:
; %bb.174:
Ltmp535:
	mov	x27, x0
Lloh900:
	adrp	x0, l__unnamed_cfstring_.525@PAGE
Lloh901:
	add	x0, x0, l__unnamed_cfstring_.525@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp536:
; %bb.175:
	cbz	x27, LBB17_177
; %bb.176:
	mov	x20, x0
	cbnz	x0, LBB17_182
LBB17_177:
Ltmp538:
Lloh902:
	adrp	x0, l_.str.527@PAGE
Lloh903:
	add	x0, x0, l_.str.527@PAGEOFF
	bl	_rl_cstr
Ltmp539:
; %bb.178:
Ltmp540:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh904:
	adrp	x0, l_.str.526@PAGE
Lloh905:
	add	x0, x0, l_.str.526@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp541:
; %bb.179:
Ltmp542:
	mov	x21, x0
Lloh906:
	adrp	x0, l__unnamed_cfstring_.522@PAGE
Lloh907:
	add	x0, x0, l__unnamed_cfstring_.522@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp543:
; %bb.180:
Ltmp544:
	mov	x27, x0
Lloh908:
	adrp	x0, l__unnamed_cfstring_.525@PAGE
Lloh909:
	add	x0, x0, l__unnamed_cfstring_.525@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp545:
; %bb.181:
	mov	x20, x0
Lloh910:
	adrp	x8, l_.str.531@PAGE
Lloh911:
	add	x8, x8, l_.str.531@PAGEOFF
Lloh912:
	adrp	x9, l_.str.532@PAGE
Lloh913:
	add	x9, x9, l_.str.532@PAGEOFF
	cmp	x27, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp546:
	stp	x10, x8, [sp, #8]
	str	x21, [sp]
Lloh914:
	adrp	x0, l__unnamed_cfstring_.530@PAGE
Lloh915:
	add	x0, x0, l__unnamed_cfstring_.530@PAGEOFF
	bl	_rl_log
Ltmp547:
LBB17_182:
	cbz	x27, LBB17_219
; %bb.183:
	cbz	x20, LBB17_219
; %bb.184:
Lloh916:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.426@PAGE
Lloh917:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.426@PAGEOFF]
Ltmp551:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp552:
; %bb.185:
	mov	x19, x0
	bl	_objc_retain
Lloh918:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.537@PAGE
Lloh919:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.537@PAGEOFF]
Ltmp554:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp555:
; %bb.186:
	mov	x26, x0
	cbz	x0, LBB17_220
; %bb.187:
Ltmp557:
	str	x19, [sp, #72]                  ; 8-byte Folded Spill
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
Ltmp558:
; %bb.188:
	mov	x19, x0
	bl	_objc_retain
Lloh920:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.542@PAGE
Lloh921:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.542@PAGEOFF]
	adrp	x20, _gBounds.0@PAGE
	ldr	d0, [x20, _gBounds.0@PAGEOFF]
	adrp	x21, _gBounds.1@PAGE
	ldr	d1, [x21, _gBounds.1@PAGEOFF]
Lloh922:
	adrp	x8, _gBounds.2@PAGE
Lloh923:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh924:
	adrp	x8, _gBounds.3@PAGE
Lloh925:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp560:
	str	x19, [sp, #96]                  ; 8-byte Folded Spill
	mov	x0, x19
	str	x26, [sp, #64]                  ; 8-byte Folded Spill
	mov	x2, x26
	bl	_objc_msgSend
Ltmp561:
; %bb.189:
	mov	x28, x0
	cbz	x0, LBB17_222
; %bb.190:
	adrp	x19, _gClearColor@PAGE
	ldr	x8, [x19, _gClearColor@PAGEOFF]
	cbnz	x8, LBB17_193
; %bb.191:
Lloh926:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGE
Lloh927:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh928:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.445@PAGE
Lloh929:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.445@PAGEOFF]
Ltmp562:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp563:
; %bb.192:
	ldr	x8, [x19, _gClearColor@PAGEOFF]
	str	x0, [x19, _gClearColor@PAGEOFF]
Ltmp564:
	mov	x0, x8
	bl	_objc_release
Ltmp565:
LBB17_193:
	ldr	d0, [x20, _gBounds.0@PAGEOFF]
	ldr	d1, [x21, _gBounds.1@PAGEOFF]
Lloh930:
	adrp	x8, _gBounds.2@PAGE
Lloh931:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh932:
	adrp	x8, _gBounds.3@PAGE
Lloh933:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Lloh934:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh935:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
Ltmp566:
	mov	x0, x28
	bl	_objc_msgSend
Ltmp567:
; %bb.194:
Lloh936:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh937:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
Ltmp568:
	mov	x0, x28
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp569:
; %bb.195:
Lloh938:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh939:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp570:
	mov	x0, x28
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp571:
; %bb.196:
	ldr	x2, [x19, _gClearColor@PAGEOFF]
Lloh940:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh941:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
Ltmp572:
	mov	x0, x28
	mov	x1, x21
	bl	_objc_msgSend
Ltmp573:
; %bb.197:
Lloh942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh943:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Ltmp574:
	mov	x0, x28
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp575:
; %bb.198:
Lloh944:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.221@PAGE
Lloh945:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.221@PAGEOFF]
Ltmp576:
	mov	x0, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp577:
; %bb.199:
	mov	x27, x0
	cbz	x0, LBB17_207
; %bb.200:
	ldr	x2, [x19, _gClearColor@PAGEOFF]
Ltmp578:
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
Ltmp579:
; %bb.201:
Ltmp580:
	mov	x0, x27
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp581:
; %bb.202:
Lloh946:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.549@PAGE
Lloh947:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.549@PAGEOFF]
Ltmp582:
	mov	x0, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp583:
; %bb.203:
Ltmp584:
	mov	x0, x27
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp585:
; %bb.204:
Lloh948:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.551@PAGE
Lloh949:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.551@PAGEOFF]
Ltmp586:
	mov	x0, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp587:
; %bb.205:
	mov	x20, x0
Lloh950:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.553@PAGE
Lloh951:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.553@PAGEOFF]
Ltmp588:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp589:
; %bb.206:
Ltmp596:
	mov	x0, x20
	bl	_objc_release
Ltmp597:
LBB17_207:
Ltmp598:
	mov	x0, x27
	bl	_objc_release
Ltmp599:
LBB17_208:
Lloh952:
	adrp	x8, _gRoot@PAGE
Lloh953:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh954:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh955:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp600:
	mov	x2, x28
	bl	_objc_msgSend
Ltmp601:
; %bb.209:
Ltmp602:
	bl	_esp_reinforce_passthrough
Ltmp603:
; %bb.210:
	mov	x0, x28
	bl	_objc_retain
	adrp	x8, _gCanvasWebView@PAGE
	ldr	x0, [x8, _gCanvasWebView@PAGEOFF]
	str	x28, [x8, _gCanvasWebView@PAGEOFF]
Ltmp605:
	bl	_objc_release
Ltmp606:
; %bb.211:
Ltmp607:
	mov	x0, x28
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp608:
; %bb.212:
	mov	x27, x0
	cbz	x0, LBB17_223
; %bb.213:
Lloh956:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh957:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
Ltmp609:
	mov	x0, x27
	bl	_objc_msgSend
Ltmp610:
	b	LBB17_224
LBB17_214:
	adrp	x9, _gCanvasError@PAGE
	ldr	x0, [x9, _gCanvasError@PAGEOFF]
Lloh958:
	adrp	x8, l__unnamed_cfstring_.519@PAGE
Lloh959:
	add	x8, x8, l__unnamed_cfstring_.519@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
Ltmp647:
	bl	_objc_release
Ltmp648:
	b	LBB17_258
LBB17_215:
Ltmp491:
Lloh960:
	adrp	x0, l__unnamed_cfstring_.457@PAGE
Lloh961:
	add	x0, x0, l__unnamed_cfstring_.457@PAGEOFF
	bl	_esp_set_error
Ltmp492:
; %bb.216:
Ltmp494:
	mov	x0, x23
	bl	_objc_release
Ltmp495:
; %bb.217:
Ltmp496:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp497:
LBB17_218:
	mov	w20, #0                         ; =0x0
	b	LBB17_349
LBB17_219:
	adrp	x9, _gCanvasError@PAGE
	ldr	x0, [x9, _gCanvasError@PAGEOFF]
Lloh962:
	adrp	x8, l__unnamed_cfstring_.535@PAGE
Lloh963:
	add	x8, x8, l__unnamed_cfstring_.535@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
Ltmp549:
	bl	_objc_release
Ltmp550:
	b	LBB17_258
LBB17_220:
	adrp	x9, _gCanvasError@PAGE
	ldr	x0, [x9, _gCanvasError@PAGEOFF]
Lloh964:
	adrp	x8, l__unnamed_cfstring_.540@PAGE
Lloh965:
	add	x8, x8, l__unnamed_cfstring_.540@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
Ltmp643:
	bl	_objc_release
Ltmp644:
; %bb.221:
Ltmp645:
	mov	x0, x19
	bl	_objc_release
Ltmp646:
	b	LBB17_258
LBB17_222:
	adrp	x9, _gCanvasError@PAGE
	ldr	x27, [x9, _gCanvasError@PAGEOFF]
Lloh966:
	adrp	x8, l__unnamed_cfstring_.545@PAGE
Lloh967:
	add	x8, x8, l__unnamed_cfstring_.545@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
	b	LBB17_229
LBB17_223:
	mov	x0, #0                          ; =0x0
LBB17_224:
	adrp	x20, _gCanvasWebViewRemote@PAGE
	str	x0, [x20, _gCanvasWebViewRemote@PAGEOFF]
	adrp	x19, _gCanvasHTML@PAGE
	ldr	x0, [x19, _gCanvasHTML@PAGEOFF]
Lloh968:
	adrp	x8, l__unnamed_cfstring_.567@PAGE
Lloh969:
	add	x8, x8, l__unnamed_cfstring_.567@PAGEOFF
	str	x8, [x19, _gCanvasHTML@PAGEOFF]
Ltmp611:
	bl	_objc_release
Ltmp612:
; %bb.225:
Ltmp613:
	bl	_CACurrentMediaTime
Ltmp614:
; %bb.226:
Lloh970:
	adrp	x8, _gCanvasStartTime@PAGE
	str	d0, [x8, _gCanvasStartTime@PAGEOFF]
Lloh971:
	adrp	x8, _gLastTitlePoll@PAGE
	str	xzr, [x8, _gLastTitlePoll@PAGEOFF]
	ldr	x2, [x19, _gCanvasHTML@PAGEOFF]
Lloh972:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.558@PAGE
Lloh973:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.558@PAGEOFF]
Ltmp615:
	mov	x0, x28
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp616:
; %bb.227:
	ldr	x20, [x20, _gCanvasWebViewRemote@PAGEOFF]
Lloh974:
	adrp	x8, _gBounds.2@PAGE
Lloh975:
	ldr	d8, [x8, _gBounds.2@PAGEOFF]
Lloh976:
	adrp	x8, _gBounds.3@PAGE
Lloh977:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x19, _gCanvasHTML@PAGEOFF]
Ltmp617:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp618:
; %bb.228:
Ltmp619:
	str	x0, [sp, #24]
	stp	d8, d9, [sp, #8]
	str	x20, [sp]
Lloh978:
	adrp	x0, l__unnamed_cfstring_.561@PAGE
Lloh979:
	add	x0, x0, l__unnamed_cfstring_.561@PAGEOFF
	bl	_rl_log
Ltmp620:
LBB17_229:
	cmp	x28, #0
	cset	w19, eq
Ltmp631:
	mov	x0, x27
	bl	_objc_release
Ltmp632:
; %bb.230:
Ltmp633:
	mov	x0, x28
	bl	_objc_release
Ltmp634:
; %bb.231:
Ltmp635:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp636:
; %bb.232:
Ltmp637:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp638:
; %bb.233:
Ltmp639:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp640:
; %bb.234:
	tbnz	w19, #0, LBB17_258
; %bb.235:
	adrp	x8, _gMode@PAGE
	ldr	x0, [x8, _gMode@PAGEOFF]
	str	x25, [x8, _gMode@PAGEOFF]
Ltmp641:
	bl	_objc_release
Ltmp642:
	b	LBB17_347
LBB17_236:
Ltmp356:
	b	LBB17_394
LBB17_237:
Ltmp559:
	b	LBB17_251
LBB17_238:
Ltmp556:
	b	LBB17_251
LBB17_239:
Ltmp553:
	b	LBB17_251
LBB17_240:
Ltmp440:
	b	LBB17_367
LBB17_241:
Ltmp590:
	mov	x20, x1
	mov	x26, x0
	cmp	w20, #1
	b.ne	LBB17_252
; %bb.242:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp591:
	str	x20, [sp]
Lloh980:
	adrp	x0, l__unnamed_cfstring_.556@PAGE
Lloh981:
	add	x0, x0, l__unnamed_cfstring_.556@PAGEOFF
	bl	_rl_log
Ltmp592:
; %bb.243:
Ltmp594:
	mov	x0, x20
	bl	_objc_release
Ltmp595:
; %bb.244:
	bl	_objc_end_catch
	b	LBB17_208
LBB17_245:
Ltmp593:
	mov	x20, x1
	mov	x26, x0
	bl	_objc_end_catch
	b	LBB17_252
LBB17_246:
Ltmp537:
	b	LBB17_251
LBB17_247:
Ltmp534:
	b	LBB17_251
LBB17_248:
Ltmp621:
	b	LBB17_251
LBB17_249:
Ltmp604:
	b	LBB17_251
LBB17_250:
Ltmp548:
LBB17_251:
	mov	x20, x1
	mov	x26, x0
LBB17_252:
	cmp	w20, #1
	b.ne	LBB17_404
; %bb.253:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh982:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh983:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh984:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh985:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp622:
	str	x20, [sp]
Lloh986:
	adrp	x2, l__unnamed_cfstring_.564@PAGE
Lloh987:
	add	x2, x2, l__unnamed_cfstring_.564@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp623:
; %bb.254:
	adrp	x9, _gCanvasError@PAGE
	ldr	x8, [x9, _gCanvasError@PAGEOFF]
	str	x0, [x9, _gCanvasError@PAGEOFF]
Ltmp625:
	mov	x0, x8
	bl	_objc_release
Ltmp626:
; %bb.255:
	adrp	x8, _gCanvasWebView@PAGE
	ldr	x0, [x8, _gCanvasWebView@PAGEOFF]
	str	xzr, [x8, _gCanvasWebView@PAGEOFF]
Ltmp627:
	bl	_objc_release
Ltmp628:
; %bb.256:
	adrp	x8, _gCanvasWebViewRemote@PAGE
	str	xzr, [x8, _gCanvasWebViewRemote@PAGEOFF]
Ltmp629:
	mov	x0, x20
	bl	_objc_release
Ltmp630:
; %bb.257:
	bl	_objc_end_catch
LBB17_258:
Lloh988:
	adrp	x8, _gCanvasError@PAGE
Lloh989:
	ldr	x0, [x8, _gCanvasError@PAGEOFF]
Ltmp649:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp650:
; %bb.259:
Lloh990:
	adrp	x8, _gCanvasError@PAGE
Lloh991:
	ldr	x8, [x8, _gCanvasError@PAGEOFF]
Lloh992:
	adrp	x9, l__unnamed_cfstring_.415@PAGE
Lloh993:
	add	x9, x9, l__unnamed_cfstring_.415@PAGEOFF
	cmp	x0, #0
	csel	x20, x9, x8, eq
	mov	x0, x20
	bl	_objc_retain
Ltmp651:
	str	x20, [sp]
Lloh994:
	adrp	x0, l__unnamed_cfstring_.418@PAGE
Lloh995:
	add	x0, x0, l__unnamed_cfstring_.418@PAGEOFF
	bl	_rl_log
Ltmp652:
; %bb.260:
	mov	x0, x20
	bl	_objc_retain
	adrp	x8, _gFallbackNote@PAGE
	ldr	x0, [x8, _gFallbackNote@PAGEOFF]
	str	x20, [x8, _gFallbackNote@PAGEOFF]
Ltmp653:
	bl	_objc_release
Ltmp654:
; %bb.261:
	mov	w8, #1                          ; =0x1
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	strb	w8, [x9]
Ltmp655:
	mov	x0, x22
	bl	_objc_release
Ltmp656:
; %bb.262:
Ltmp657:
	mov	x0, x20
	bl	_objc_release
Ltmp658:
; %bb.263:
Lloh996:
	adrp	x22, l__unnamed_cfstring_.59@PAGE
Lloh997:
	add	x22, x22, l__unnamed_cfstring_.59@PAGEOFF
LBB17_264:
Ltmp659:
Lloh998:
	adrp	x20, l__unnamed_cfstring_.62@PAGE
Lloh999:
	add	x20, x20, l__unnamed_cfstring_.62@PAGEOFF
	mov	x0, x22
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
Ltmp660:
; %bb.265:
	cbz	w0, LBB17_282
; %bb.266:
	adrp	x19, _gImageColorSpace@PAGE
	ldr	x8, [x19, _gImageColorSpace@PAGEOFF]
	cbnz	x8, LBB17_269
; %bb.267:
Ltmp774:
	bl	_CGColorSpaceCreateDeviceRGB
Ltmp775:
; %bb.268:
	str	x0, [x19, _gImageColorSpace@PAGEOFF]
LBB17_269:
Lloh1000:
	adrp	x8, _gImageScale@PAGE
	mov	x9, #4607182418800017408        ; =0x3ff0000000000000
	str	x9, [x8, _gImageScale@PAGEOFF]
Lloh1001:
	adrp	x8, _gImageTooBigWarned@PAGE
	strb	wzr, [x8, _gImageTooBigWarned@PAGEOFF]
Lloh1002:
	adrp	x8, _gLastPNGBytes@PAGE
	str	xzr, [x8, _gLastPNGBytes@PAGEOFF]
Lloh1003:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.568@PAGE
Lloh1004:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.568@PAGEOFF]
Lloh1005:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh1006:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
Ltmp776:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp777:
; %bb.270:
	adrp	x19, _gImageLayer@PAGE
	ldr	x8, [x19, _gImageLayer@PAGEOFF]
	str	x0, [x19, _gImageLayer@PAGEOFF]
Ltmp778:
	mov	x0, x8
	bl	_objc_release
Ltmp779:
; %bb.271:
Lloh1007:
	adrp	x8, _gBounds.0@PAGE
Lloh1008:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1009:
	adrp	x8, _gBounds.1@PAGE
Lloh1010:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
Lloh1011:
	adrp	x8, _gBounds.2@PAGE
Lloh1012:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh1013:
	adrp	x8, _gBounds.3@PAGE
Lloh1014:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh1015:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh1016:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
Ltmp780:
	bl	_objc_msgSend
Ltmp781:
; %bb.272:
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh1017:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.575@PAGE
Lloh1018:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.575@PAGEOFF]
Ltmp782:
Lloh1019:
	adrp	x2, l__unnamed_cfstring_.573@PAGE
Lloh1020:
	add	x2, x2, l__unnamed_cfstring_.573@PAGEOFF
	bl	_objc_msgSend
Ltmp783:
; %bb.273:
Lloh1021:
	adrp	x8, _gClearColor@PAGE
Lloh1022:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Lloh1023:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.577@PAGE
Lloh1024:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.577@PAGEOFF]
Ltmp784:
	bl	_objc_msgSend
Ltmp785:
; %bb.274:
	mov	x2, x0
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh1025:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh1026:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
Ltmp786:
	bl	_objc_msgSend
Ltmp787:
; %bb.275:
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Ltmp788:
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp789:
; %bb.276:
Lloh1027:
	adrp	x8, _gRoot@PAGE
Lloh1028:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp790:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp791:
; %bb.277:
	mov	x21, x0
	ldr	x2, [x19, _gImageLayer@PAGEOFF]
Lloh1029:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.579@PAGE
Lloh1030:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.579@PAGEOFF]
Ltmp792:
	bl	_objc_msgSend
Ltmp793:
; %bb.278:
Ltmp794:
	mov	x0, x21
	bl	_objc_release
Ltmp795:
; %bb.279:
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Ltmp796:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp797:
; %bb.280:
	mov	x21, x0
	cbz	x0, LBB17_343
; %bb.281:
Lloh1031:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh1032:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
Ltmp798:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp799:
	b	LBB17_344
LBB17_282:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh1033:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh1034:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
Ltmp661:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp662:
; %bb.283:
	adrp	x9, _gLayerBoxes@PAGE
	ldr	x8, [x9, _gLayerBoxes@PAGEOFF]
	str	x0, [x9, _gLayerBoxes@PAGEOFF]
Ltmp663:
	mov	x0, x8
	bl	_objc_release
Ltmp664:
; %bb.284:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Ltmp665:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp666:
; %bb.285:
	adrp	x9, _gLayerSnaps@PAGE
	ldr	x8, [x9, _gLayerSnaps@PAGEOFF]
	str	x0, [x9, _gLayerSnaps@PAGEOFF]
Ltmp667:
	mov	x0, x8
	bl	_objc_release
Ltmp668:
; %bb.286:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Ltmp669:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp670:
; %bb.287:
	adrp	x9, _gLayerNames@PAGE
	ldr	x8, [x9, _gLayerNames@PAGEOFF]
	str	x0, [x9, _gLayerNames@PAGEOFF]
Ltmp671:
	mov	x0, x8
	bl	_objc_release
Ltmp672:
; %bb.288:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Ltmp673:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp674:
; %bb.289:
	adrp	x9, _gLayerHpBgs@PAGE
	ldr	x8, [x9, _gLayerHpBgs@PAGEOFF]
	str	x0, [x9, _gLayerHpBgs@PAGEOFF]
Ltmp675:
	mov	x0, x8
	bl	_objc_release
Ltmp676:
; %bb.290:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Ltmp677:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp678:
; %bb.291:
	adrp	x9, _gLayerHpFills@PAGE
	ldr	x8, [x9, _gLayerHpFills@PAGEOFF]
	str	x0, [x9, _gLayerHpFills@PAGEOFF]
Ltmp679:
	mov	x0, x8
	bl	_objc_release
Ltmp680:
; %bb.292:
	adrp	x21, _gClearColor@PAGE
	ldr	x8, [x21, _gClearColor@PAGEOFF]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGE
	cbnz	x8, LBB17_295
; %bb.293:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh1035:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.445@PAGE
Lloh1036:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.445@PAGEOFF]
Ltmp681:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp682:
; %bb.294:
	ldr	x8, [x21, _gClearColor@PAGEOFF]
	str	x0, [x21, _gClearColor@PAGEOFF]
Ltmp683:
	mov	x0, x8
	bl	_objc_release
Ltmp684:
LBB17_295:
	adrp	x26, _gPaletteColors@PAGE
	ldr	x8, [x26, _gPaletteColors@PAGEOFF]
	cbnz	x8, LBB17_305
; %bb.296:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Ltmp685:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp686:
; %bb.297:
	mov	x20, x0
Lloh1037:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.584@PAGE
Lloh1038:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.584@PAGEOFF]
Lloh1039:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.586@PAGE
Lloh1040:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.586@PAGEOFF]
Lloh1041:
	adrp	x19, _kEspPalette@PAGE+16
Lloh1042:
	add	x19, x19, _kEspPalette@PAGEOFF+16
	mov	w27, #6                         ; =0x6
LBB17_298:                              ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
	ldp	d0, d1, [x19, #-16]
	ldr	d2, [x19], #24
Ltmp687:
	fmov	d3, #1.00000000
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp688:
; %bb.299:                              ;   in Loop: Header=BB17_298 Depth=1
Ltmp689:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x24
	mov	x2, x21
	bl	_objc_msgSend
Ltmp690:
; %bb.300:                              ;   in Loop: Header=BB17_298 Depth=1
Ltmp692:
	mov	x0, x21
	bl	_objc_release
Ltmp693:
; %bb.301:                              ;   in Loop: Header=BB17_298 Depth=1
	subs	x27, x27, #1
	b.ne	LBB17_298
; %bb.302:
Lloh1043:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.393@PAGE
Lloh1044:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.393@PAGEOFF]
Ltmp694:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp695:
; %bb.303:
	ldr	x8, [x26, _gPaletteColors@PAGEOFF]
	str	x0, [x26, _gPaletteColors@PAGEOFF]
Ltmp696:
	mov	x0, x8
	bl	_objc_release
Ltmp697:
; %bb.304:
Ltmp698:
	mov	x0, x20
	bl	_objc_release
Ltmp699:
LBB17_305:
	adrp	x19, _gSnapColor@PAGE
	ldr	x8, [x19, _gSnapColor@PAGEOFF]
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.588@PAGE
	cbnz	x8, LBB17_308
; %bb.306:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.588@PAGEOFF]
Ltmp700:
Lloh1045:
	adrp	x8, lCPI17_0@PAGE
Lloh1046:
	ldr	d1, [x8, lCPI17_0@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp701:
; %bb.307:
	ldr	x8, [x19, _gSnapColor@PAGEOFF]
	str	x0, [x19, _gSnapColor@PAGEOFF]
Ltmp702:
	mov	x0, x8
	bl	_objc_release
Ltmp703:
LBB17_308:
	adrp	x19, _gHpBgColor@PAGE
	ldr	x8, [x19, _gHpBgColor@PAGEOFF]
	cbnz	x8, LBB17_311
; %bb.309:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.588@PAGEOFF]
Ltmp704:
Lloh1047:
	adrp	x8, lCPI17_1@PAGE
Lloh1048:
	ldr	d1, [x8, lCPI17_1@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp705:
; %bb.310:
	ldr	x8, [x19, _gHpBgColor@PAGEOFF]
	str	x0, [x19, _gHpBgColor@PAGEOFF]
Ltmp706:
	mov	x0, x8
	bl	_objc_release
Ltmp707:
LBB17_311:
	adrp	x19, _gHpGoodColor@PAGE
	ldr	x8, [x19, _gHpGoodColor@PAGEOFF]
	adrp	x23, lCPI17_4@PAGE
	cbnz	x8, LBB17_314
; %bb.312:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh1049:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.584@PAGE
Lloh1050:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.584@PAGEOFF]
Ltmp708:
Lloh1051:
	adrp	x8, lCPI17_2@PAGE
Lloh1052:
	ldr	d0, [x8, lCPI17_2@PAGEOFF]
Lloh1053:
	adrp	x8, lCPI17_3@PAGE
Lloh1054:
	ldr	d1, [x8, lCPI17_3@PAGEOFF]
	ldr	d2, [x23, lCPI17_4@PAGEOFF]
	fmov	d3, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp709:
; %bb.313:
	ldr	x8, [x19, _gHpGoodColor@PAGEOFF]
	str	x0, [x19, _gHpGoodColor@PAGEOFF]
Ltmp710:
	mov	x0, x8
	bl	_objc_release
Ltmp711:
LBB17_314:
	adrp	x19, _gHpMidColor@PAGE
	ldr	x8, [x19, _gHpMidColor@PAGEOFF]
	cbnz	x8, LBB17_317
; %bb.315:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh1055:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.584@PAGE
Lloh1056:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.584@PAGEOFF]
Ltmp712:
Lloh1057:
	adrp	x8, lCPI17_5@PAGE
Lloh1058:
	ldr	d1, [x8, lCPI17_5@PAGEOFF]
Lloh1059:
	adrp	x8, lCPI17_6@PAGE
Lloh1060:
	ldr	d2, [x8, lCPI17_6@PAGEOFF]
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp713:
; %bb.316:
	ldr	x8, [x19, _gHpMidColor@PAGEOFF]
	str	x0, [x19, _gHpMidColor@PAGEOFF]
Ltmp714:
	mov	x0, x8
	bl	_objc_release
Ltmp715:
LBB17_317:
	adrp	x19, _gHpBadColor@PAGE
	ldr	x8, [x19, _gHpBadColor@PAGEOFF]
	cbnz	x8, LBB17_320
; %bb.318:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh1061:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.584@PAGE
Lloh1062:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.584@PAGEOFF]
Ltmp716:
Lloh1063:
	adrp	x8, lCPI17_7@PAGE
Lloh1064:
	ldr	d1, [x8, lCPI17_7@PAGEOFF]
Lloh1065:
	adrp	x8, lCPI17_8@PAGE
Lloh1066:
	ldr	d2, [x8, lCPI17_8@PAGEOFF]
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp717:
; %bb.319:
	ldr	x8, [x19, _gHpBadColor@PAGEOFF]
	str	x0, [x19, _gHpBadColor@PAGEOFF]
Ltmp718:
	mov	x0, x8
	bl	_objc_release
Ltmp719:
LBB17_320:
	adrp	x19, _gTextColor@PAGE
	ldr	x8, [x19, _gTextColor@PAGEOFF]
	cbnz	x8, LBB17_323
; %bb.321:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
Lloh1067:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.590@PAGE
Lloh1068:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.590@PAGEOFF]
Ltmp720:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp721:
; %bb.322:
	ldr	x8, [x19, _gTextColor@PAGEOFF]
	str	x0, [x19, _gTextColor@PAGEOFF]
Ltmp722:
	mov	x0, x8
	bl	_objc_release
Ltmp723:
LBB17_323:
Lloh1069:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.591@PAGE
Lloh1070:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.591@PAGEOFF]
Ltmp724:
	bl	_objc_alloc
Ltmp725:
; %bb.324:
Lloh1071:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh1072:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Ltmp726:
	mov	x8, #4634204016564240384        ; =0x4050000000000000
	fmov	d1, x8
Lloh1073:
	adrp	x8, lCPI17_9@PAGE
Lloh1074:
	ldr	d2, [x8, lCPI17_9@PAGEOFF]
	fmov	d0, #8.00000000
	fmov	d3, #18.00000000
	bl	_objc_msgSend
Ltmp727:
; %bb.325:
	adrp	x24, _gLayerStatsLabel@PAGE
	ldr	x8, [x24, _gLayerStatsLabel@PAGEOFF]
	str	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Ltmp728:
	mov	x0, x8
	bl	_objc_release
Ltmp729:
; %bb.326:
Lloh1075:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.592@PAGE
Lloh1076:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.592@PAGEOFF]
Lloh1077:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.594@PAGE
Lloh1078:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.594@PAGEOFF]
Ltmp730:
	fmov	d0, #11.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp731:
; %bb.327:
	mov	x20, x0
	ldr	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Lloh1079:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.596@PAGE
Lloh1080:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.596@PAGEOFF]
Ltmp732:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp733:
; %bb.328:
Ltmp734:
	mov	x0, x20
	bl	_objc_release
Ltmp735:
; %bb.329:
	ldr	x2, [x19, _gTextColor@PAGEOFF]
	ldr	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Lloh1081:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.598@PAGE
Lloh1082:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.598@PAGEOFF]
Ltmp736:
	bl	_objc_msgSend
Ltmp737:
; %bb.330:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.443@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.588@PAGEOFF]
Ltmp738:
	ldr	d1, [x23, lCPI17_4@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp739:
; %bb.331:
	mov	x20, x0
	ldr	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Lloh1083:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh1084:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
Ltmp740:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp741:
; %bb.332:
Ltmp742:
	mov	x0, x20
	bl	_objc_release
Ltmp743:
; %bb.333:
	ldr	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Lloh1085:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1086:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp744:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp745:
; %bb.334:
	ldr	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Lloh1087:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh1088:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Ltmp746:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp747:
; %bb.335:
	ldr	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Lloh1089:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh1090:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
Ltmp748:
	mov	w19, #1                         ; =0x1
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp749:
; %bb.336:
	adrp	x8, _gShowStats@PAGE
	ldrb	w8, [x8, _gShowStats@PAGEOFF]
	ldr	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Ltmp750:
	bic	w2, w19, w8
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp751:
; %bb.337:
Lloh1091:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1092:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1093:
	adrp	x8, _gEntities@PAGE
Lloh1094:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1095:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Lloh1096:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Ltmp752:
	str	x8, [sp]
Lloh1097:
	adrp	x2, l__unnamed_cfstring_.603@PAGE
Lloh1098:
	add	x2, x2, l__unnamed_cfstring_.603@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp753:
; %bb.338:
	mov	x20, x0
	ldr	x0, [x24, _gLayerStatsLabel@PAGEOFF]
Lloh1099:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh1100:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Ltmp754:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp755:
; %bb.339:
Ltmp756:
	mov	x0, x20
	bl	_objc_release
Ltmp757:
; %bb.340:
Lloh1101:
	adrp	x8, _gRoot@PAGE
Lloh1102:
	ldr	x0, [x8, _gRoot@PAGEOFF]
	ldr	x2, [x24, _gLayerStatsLabel@PAGEOFF]
Lloh1103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh1104:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp758:
	bl	_objc_msgSend
Ltmp759:
; %bb.341:
Ltmp760:
	bl	_esp_reinforce_passthrough
Ltmp761:
; %bb.342:
	adrp	x8, _gMode@PAGE
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh1105:
	adrp	x9, l__unnamed_cfstring_.59@PAGE
Lloh1106:
	add	x9, x9, l__unnamed_cfstring_.59@PAGEOFF
	str	x9, [x8, _gMode@PAGEOFF]
Ltmp772:
	bl	_objc_release
Ltmp773:
	b	LBB17_347
LBB17_343:
	mov	x0, #0                          ; =0x0
LBB17_344:
	adrp	x8, _gImageLayerRemote@PAGE
	str	x0, [x8, _gImageLayerRemote@PAGEOFF]
Ltmp800:
	bl	_esp_reinforce_passthrough
Ltmp801:
; %bb.345:
Ltmp812:
	mov	x0, x21
	bl	_objc_release
Ltmp813:
; %bb.346:
	adrp	x8, _gMode@PAGE
	ldr	x0, [x8, _gMode@PAGEOFF]
	str	x20, [x8, _gMode@PAGEOFF]
Ltmp814:
	bl	_objc_release
Ltmp815:
LBB17_347:
	mov	w20, #1                         ; =0x1
LBB17_348:
Ltmp816:
	mov	x0, x22
	bl	_objc_release
Ltmp817:
LBB17_349:
	ldr	x19, [sp, #88]                  ; 8-byte Folded Reload
LBB17_350:
Ltmp818:
	mov	x0, x19
	bl	_objc_release
Ltmp819:
; %bb.351:
	ldur	x8, [x29, #-112]
Lloh1107:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1108:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1109:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB17_353
; %bb.352:
	mov	x0, x20
	add	sp, sp, #512
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB17_353:
	bl	___stack_chk_fail
LBB17_354:
Ltmp624:
	b	LBB17_402
LBB17_355:
Ltmp375:
	b	LBB17_367
LBB17_356:
Ltmp514:
	mov	x26, x0
	cbz	w1, LBB17_404
; %bb.357:
	cmp	w1, #1
	b.ne	LBB17_404
; %bb.358:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1110:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1111:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp515:
	str	x20, [sp]
Lloh1114:
	adrp	x2, l__unnamed_cfstring_.412@PAGE
Lloh1115:
	add	x2, x2, l__unnamed_cfstring_.412@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp516:
; %bb.359:
Ltmp517:
	mov	x21, x0
	bl	_esp_set_error
Ltmp518:
; %bb.360:
Ltmp520:
	mov	x0, x21
	bl	_objc_release
Ltmp521:
; %bb.361:
Ltmp522:
	mov	x0, x20
	bl	_objc_release
Ltmp523:
; %bb.362:
	bl	_objc_end_catch
	b	LBB17_3
LBB17_363:
Ltmp519:
	b	LBB17_402
LBB17_364:
Ltmp276:
	b	LBB17_389
LBB17_365:
Ltmp500:
	b	LBB17_367
LBB17_366:
Ltmp493:
LBB17_367:
	mov	x21, x1
	mov	x26, x0
	b	LBB17_395
LBB17_368:
Ltmp802:
	mov	x26, x0
	cmp	w1, #1
	b.ne	LBB17_404
; %bb.369:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1116:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1117:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp803:
	str	x20, [sp]
Lloh1120:
	adrp	x2, l__unnamed_cfstring_.421@PAGE
Lloh1121:
	add	x2, x2, l__unnamed_cfstring_.421@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp804:
; %bb.370:
Ltmp805:
	mov	x21, x0
	bl	_esp_set_error
Ltmp806:
; %bb.371:
Ltmp808:
	mov	x0, x21
	bl	_objc_release
Ltmp809:
; %bb.372:
Ltmp810:
	mov	x0, x20
	bl	_objc_release
Ltmp811:
	b	LBB17_384
LBB17_373:
Ltmp807:
	b	LBB17_402
LBB17_374:
Ltmp331:
	b	LBB17_389
LBB17_375:
Ltmp287:
	b	LBB17_389
LBB17_376:
Ltmp299:
	b	LBB17_389
LBB17_377:
Ltmp762:
	b	LBB17_379
LBB17_378:
Ltmp691:
LBB17_379:
	mov	x26, x0
	cmp	w1, #1
	b.ne	LBB17_404
; %bb.380:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1122:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1123:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp763:
	str	x20, [sp]
Lloh1126:
	adrp	x2, l__unnamed_cfstring_.424@PAGE
Lloh1127:
	add	x2, x2, l__unnamed_cfstring_.424@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp764:
; %bb.381:
Ltmp765:
	mov	x21, x0
	bl	_esp_set_error
Ltmp766:
; %bb.382:
Ltmp768:
	mov	x0, x21
	bl	_objc_release
Ltmp769:
; %bb.383:
Ltmp770:
	mov	x0, x20
	bl	_objc_release
Ltmp771:
LBB17_384:
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB17_348
LBB17_385:
Ltmp767:
	b	LBB17_402
LBB17_386:
Ltmp292:
	b	LBB17_389
LBB17_387:
Ltmp326:
	b	LBB17_389
LBB17_388:
Ltmp321:
LBB17_389:
	mov	x21, x1
	mov	x26, x0
	cmp	w21, #1
	b.ne	LBB17_395
; %bb.390:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp332:
	str	x20, [sp]
Lloh1128:
	adrp	x0, l__unnamed_cfstring_.492@PAGE
Lloh1129:
	add	x0, x0, l__unnamed_cfstring_.492@PAGEOFF
	bl	_rl_log
Ltmp333:
; %bb.391:
Ltmp335:
	mov	x0, x20
	bl	_objc_release
Ltmp336:
; %bb.392:
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB17_55
LBB17_393:
Ltmp334:
LBB17_394:
	mov	x21, x1
	mov	x26, x0
	bl	_objc_end_catch
LBB17_395:
	cmp	w21, #1
	b.ne	LBB17_404
; %bb.396:
	mov	x0, x26
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1130:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1131:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp501:
	str	x20, [sp]
Lloh1134:
	adrp	x2, l__unnamed_cfstring_.464@PAGE
Lloh1135:
	add	x2, x2, l__unnamed_cfstring_.464@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp502:
; %bb.397:
Ltmp503:
	mov	x21, x0
	bl	_esp_set_error
Ltmp504:
; %bb.398:
Ltmp506:
	mov	x0, x21
	bl	_objc_release
Ltmp507:
; %bb.399:
Ltmp508:
	mov	x0, x20
	bl	_objc_release
Ltmp509:
; %bb.400:
	bl	_objc_end_catch
	b	LBB17_218
LBB17_401:
Ltmp505:
LBB17_402:
	mov	x26, x0
	bl	_objc_end_catch
	b	LBB17_404
LBB17_403:
Ltmp820:
	mov	x26, x0
LBB17_404:
	mov	x0, x26
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpAdrp	Lloh736, Lloh738
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpLdrGotLdr	Lloh733, Lloh734, Lloh735
	.loh AdrpLdrGotLdr	Lloh743, Lloh744, Lloh745
	.loh AdrpLdrGotLdr	Lloh740, Lloh741, Lloh742
	.loh AdrpAdd	Lloh746, Lloh747
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpLdr	Lloh752, Lloh753
	.loh AdrpAdrp	Lloh750, Lloh752
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpAdd	Lloh754, Lloh755
	.loh AdrpAdd	Lloh756, Lloh757
	.loh AdrpLdr	Lloh758, Lloh759
	.loh AdrpAdd	Lloh760, Lloh761
	.loh AdrpAdd	Lloh762, Lloh763
	.loh AdrpAdd	Lloh764, Lloh765
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpAdd	Lloh772, Lloh773
	.loh AdrpAdrp	Lloh770, Lloh771
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpLdr	Lloh776, Lloh777
	.loh AdrpLdr	Lloh780, Lloh781
	.loh AdrpAdrp	Lloh778, Lloh780
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpLdr	Lloh782, Lloh783
	.loh AdrpAdd	Lloh784, Lloh785
	.loh AdrpLdr	Lloh786, Lloh787
	.loh AdrpLdr	Lloh790, Lloh791
	.loh AdrpAdrp	Lloh788, Lloh790
	.loh AdrpLdr	Lloh788, Lloh789
	.loh AdrpLdr	Lloh792, Lloh793
	.loh AdrpLdr	Lloh796, Lloh797
	.loh AdrpAdrp	Lloh794, Lloh796
	.loh AdrpLdr	Lloh794, Lloh795
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpLdr	Lloh805, Lloh806
	.loh AdrpLdrGotLdr	Lloh802, Lloh803, Lloh804
	.loh AdrpLdr	Lloh807, Lloh808
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpLdr	Lloh811, Lloh812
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
	.loh AdrpLdr	Lloh835, Lloh836
	.loh AdrpLdr	Lloh837, Lloh838
	.loh AdrpLdr	Lloh839, Lloh840
	.loh AdrpLdr	Lloh841, Lloh842
	.loh AdrpAdrp	Lloh845, Lloh846
	.loh AdrpAdrp	Lloh844, Lloh845
	.loh AdrpAdrp	Lloh843, Lloh844
	.loh AdrpAdrp	Lloh847, Lloh848
	.loh AdrpLdr	Lloh849, Lloh850
	.loh AdrpAdd	Lloh851, Lloh852
	.loh AdrpAdd	Lloh853, Lloh854
	.loh AdrpAdd	Lloh855, Lloh856
	.loh AdrpAdd	Lloh857, Lloh858
	.loh AdrpAdd	Lloh859, Lloh860
	.loh AdrpAdd	Lloh861, Lloh862
	.loh AdrpAdd	Lloh863, Lloh864
	.loh AdrpAdd	Lloh865, Lloh866
	.loh AdrpAdd	Lloh867, Lloh868
	.loh AdrpAdd	Lloh869, Lloh870
	.loh AdrpAdd	Lloh871, Lloh872
	.loh AdrpAdd	Lloh875, Lloh876
	.loh AdrpLdr	Lloh873, Lloh874
	.loh AdrpLdr	Lloh877, Lloh878
	.loh AdrpLdr	Lloh879, Lloh880
	.loh AdrpLdr	Lloh883, Lloh884
	.loh AdrpAdd	Lloh881, Lloh882
	.loh AdrpAdrp	Lloh886, Lloh887
	.loh AdrpAdrp	Lloh885, Lloh886
	.loh AdrpLdrGotLdr	Lloh892, Lloh893, Lloh894
	.loh AdrpAdrp	Lloh891, Lloh892
	.loh AdrpAdrp	Lloh890, Lloh891
	.loh AdrpAdrp	Lloh889, Lloh890
	.loh AdrpAdrp	Lloh888, Lloh889
	.loh AdrpLdrGotLdr	Lloh895, Lloh896, Lloh897
	.loh AdrpAdd	Lloh898, Lloh899
	.loh AdrpAdd	Lloh900, Lloh901
	.loh AdrpAdd	Lloh902, Lloh903
	.loh AdrpAdd	Lloh904, Lloh905
	.loh AdrpAdd	Lloh906, Lloh907
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpAdd	Lloh914, Lloh915
	.loh AdrpAdd	Lloh912, Lloh913
	.loh AdrpAdd	Lloh910, Lloh911
	.loh AdrpLdr	Lloh916, Lloh917
	.loh AdrpLdr	Lloh918, Lloh919
	.loh AdrpLdr	Lloh924, Lloh925
	.loh AdrpAdrp	Lloh922, Lloh924
	.loh AdrpLdr	Lloh922, Lloh923
	.loh AdrpAdrp	Lloh920, Lloh922
	.loh AdrpLdr	Lloh920, Lloh921
	.loh AdrpLdr	Lloh928, Lloh929
	.loh AdrpAdrp	Lloh926, Lloh928
	.loh AdrpLdr	Lloh926, Lloh927
	.loh AdrpLdr	Lloh934, Lloh935
	.loh AdrpAdrp	Lloh932, Lloh934
	.loh AdrpLdr	Lloh932, Lloh933
	.loh AdrpAdrp	Lloh930, Lloh932
	.loh AdrpLdr	Lloh930, Lloh931
	.loh AdrpLdr	Lloh936, Lloh937
	.loh AdrpLdr	Lloh938, Lloh939
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpLdr	Lloh942, Lloh943
	.loh AdrpLdr	Lloh944, Lloh945
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpLdr	Lloh948, Lloh949
	.loh AdrpLdr	Lloh950, Lloh951
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpAdrp	Lloh952, Lloh954
	.loh AdrpLdr	Lloh952, Lloh953
	.loh AdrpLdr	Lloh956, Lloh957
	.loh AdrpAdd	Lloh958, Lloh959
	.loh AdrpAdd	Lloh960, Lloh961
	.loh AdrpAdd	Lloh962, Lloh963
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpAdd	Lloh966, Lloh967
	.loh AdrpAdd	Lloh968, Lloh969
	.loh AdrpLdr	Lloh972, Lloh973
	.loh AdrpAdrp	Lloh971, Lloh972
	.loh AdrpAdrp	Lloh970, Lloh971
	.loh AdrpLdr	Lloh976, Lloh977
	.loh AdrpAdrp	Lloh974, Lloh976
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpAdd	Lloh978, Lloh979
	.loh AdrpAdd	Lloh980, Lloh981
	.loh AdrpAdd	Lloh986, Lloh987
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpAdrp	Lloh982, Lloh984
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpLdr	Lloh988, Lloh989
	.loh AdrpAdd	Lloh994, Lloh995
	.loh AdrpAdd	Lloh992, Lloh993
	.loh AdrpLdr	Lloh990, Lloh991
	.loh AdrpAdd	Lloh996, Lloh997
	.loh AdrpAdd	Lloh998, Lloh999
	.loh AdrpLdr	Lloh1005, Lloh1006
	.loh AdrpAdrp	Lloh1003, Lloh1005
	.loh AdrpLdr	Lloh1003, Lloh1004
	.loh AdrpAdrp	Lloh1002, Lloh1003
	.loh AdrpAdrp	Lloh1001, Lloh1002
	.loh AdrpAdrp	Lloh1000, Lloh1001
	.loh AdrpLdr	Lloh1015, Lloh1016
	.loh AdrpAdrp	Lloh1013, Lloh1015
	.loh AdrpLdr	Lloh1013, Lloh1014
	.loh AdrpAdrp	Lloh1011, Lloh1013
	.loh AdrpLdr	Lloh1011, Lloh1012
	.loh AdrpAdrp	Lloh1009, Lloh1011
	.loh AdrpLdr	Lloh1009, Lloh1010
	.loh AdrpAdrp	Lloh1007, Lloh1009
	.loh AdrpLdr	Lloh1007, Lloh1008
	.loh AdrpAdd	Lloh1019, Lloh1020
	.loh AdrpLdr	Lloh1017, Lloh1018
	.loh AdrpLdr	Lloh1023, Lloh1024
	.loh AdrpAdrp	Lloh1021, Lloh1023
	.loh AdrpLdr	Lloh1021, Lloh1022
	.loh AdrpLdr	Lloh1025, Lloh1026
	.loh AdrpLdr	Lloh1027, Lloh1028
	.loh AdrpLdr	Lloh1029, Lloh1030
	.loh AdrpLdr	Lloh1031, Lloh1032
	.loh AdrpLdr	Lloh1033, Lloh1034
	.loh AdrpLdr	Lloh1035, Lloh1036
	.loh AdrpAdd	Lloh1041, Lloh1042
	.loh AdrpLdr	Lloh1039, Lloh1040
	.loh AdrpAdrp	Lloh1037, Lloh1039
	.loh AdrpLdr	Lloh1037, Lloh1038
	.loh AdrpLdr	Lloh1043, Lloh1044
	.loh AdrpLdr	Lloh1045, Lloh1046
	.loh AdrpLdr	Lloh1047, Lloh1048
	.loh AdrpLdr	Lloh1053, Lloh1054
	.loh AdrpAdrp	Lloh1051, Lloh1053
	.loh AdrpLdr	Lloh1051, Lloh1052
	.loh AdrpAdrp	Lloh1049, Lloh1051
	.loh AdrpLdr	Lloh1049, Lloh1050
	.loh AdrpLdr	Lloh1059, Lloh1060
	.loh AdrpAdrp	Lloh1057, Lloh1059
	.loh AdrpLdr	Lloh1057, Lloh1058
	.loh AdrpAdrp	Lloh1055, Lloh1057
	.loh AdrpLdr	Lloh1055, Lloh1056
	.loh AdrpLdr	Lloh1065, Lloh1066
	.loh AdrpAdrp	Lloh1063, Lloh1065
	.loh AdrpLdr	Lloh1063, Lloh1064
	.loh AdrpAdrp	Lloh1061, Lloh1063
	.loh AdrpLdr	Lloh1061, Lloh1062
	.loh AdrpLdr	Lloh1067, Lloh1068
	.loh AdrpLdr	Lloh1069, Lloh1070
	.loh AdrpLdr	Lloh1073, Lloh1074
	.loh AdrpLdr	Lloh1071, Lloh1072
	.loh AdrpLdr	Lloh1077, Lloh1078
	.loh AdrpAdrp	Lloh1075, Lloh1077
	.loh AdrpLdr	Lloh1075, Lloh1076
	.loh AdrpLdr	Lloh1079, Lloh1080
	.loh AdrpLdr	Lloh1081, Lloh1082
	.loh AdrpLdr	Lloh1083, Lloh1084
	.loh AdrpLdr	Lloh1085, Lloh1086
	.loh AdrpLdr	Lloh1087, Lloh1088
	.loh AdrpLdr	Lloh1089, Lloh1090
	.loh AdrpAdd	Lloh1097, Lloh1098
	.loh AdrpLdr	Lloh1094, Lloh1095
	.loh AdrpLdr	Lloh1093, Lloh1096
	.loh AdrpAdrp	Lloh1091, Lloh1093
	.loh AdrpLdr	Lloh1091, Lloh1092
	.loh AdrpLdr	Lloh1099, Lloh1100
	.loh AdrpLdr	Lloh1103, Lloh1104
	.loh AdrpAdrp	Lloh1101, Lloh1103
	.loh AdrpLdr	Lloh1101, Lloh1102
	.loh AdrpAdd	Lloh1105, Lloh1106
	.loh AdrpLdrGotLdr	Lloh1107, Lloh1108, Lloh1109
	.loh AdrpAdd	Lloh1114, Lloh1115
	.loh AdrpLdr	Lloh1112, Lloh1113
	.loh AdrpAdrp	Lloh1110, Lloh1112
	.loh AdrpLdr	Lloh1110, Lloh1111
	.loh AdrpAdd	Lloh1120, Lloh1121
	.loh AdrpLdr	Lloh1118, Lloh1119
	.loh AdrpAdrp	Lloh1116, Lloh1118
	.loh AdrpLdr	Lloh1116, Lloh1117
	.loh AdrpAdd	Lloh1126, Lloh1127
	.loh AdrpLdr	Lloh1124, Lloh1125
	.loh AdrpAdrp	Lloh1122, Lloh1124
	.loh AdrpLdr	Lloh1122, Lloh1123
	.loh AdrpAdd	Lloh1128, Lloh1129
	.loh AdrpAdd	Lloh1134, Lloh1135
	.loh AdrpLdr	Lloh1132, Lloh1133
	.loh AdrpAdrp	Lloh1130, Lloh1132
	.loh AdrpLdr	Lloh1130, Lloh1131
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
	.uleb128 Ltmp270-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp270
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp270-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp275-Ltmp270                ;   Call between Ltmp270 and Ltmp275
	.uleb128 Ltmp276-Lfunc_begin5           ;     jumps to Ltmp276
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp277-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp280-Ltmp277                ;   Call between Ltmp277 and Ltmp280
	.uleb128 Ltmp281-Lfunc_begin5           ;     jumps to Ltmp281
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp282-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp283-Ltmp282                ;   Call between Ltmp282 and Ltmp283
	.uleb128 Ltmp284-Lfunc_begin5           ;     jumps to Ltmp284
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp285-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp286-Ltmp285                ;   Call between Ltmp285 and Ltmp286
	.uleb128 Ltmp287-Lfunc_begin5           ;     jumps to Ltmp287
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp288-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp291-Ltmp288                ;   Call between Ltmp288 and Ltmp291
	.uleb128 Ltmp292-Lfunc_begin5           ;     jumps to Ltmp292
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp293-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp298-Ltmp293                ;   Call between Ltmp293 and Ltmp298
	.uleb128 Ltmp299-Lfunc_begin5           ;     jumps to Ltmp299
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp300-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp301-Ltmp300                ;   Call between Ltmp300 and Ltmp301
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp302-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp303-Ltmp302                ;   Call between Ltmp302 and Ltmp303
	.uleb128 Ltmp304-Lfunc_begin5           ;     jumps to Ltmp304
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp305-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp306-Ltmp305                ;   Call between Ltmp305 and Ltmp306
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp307-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp308-Ltmp307                ;   Call between Ltmp307 and Ltmp308
	.uleb128 Ltmp309-Lfunc_begin5           ;     jumps to Ltmp309
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp310-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp313-Ltmp310                ;   Call between Ltmp310 and Ltmp313
	.uleb128 Ltmp314-Lfunc_begin5           ;     jumps to Ltmp314
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp315-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp320-Ltmp315                ;   Call between Ltmp315 and Ltmp320
	.uleb128 Ltmp321-Lfunc_begin5           ;     jumps to Ltmp321
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp322-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp325-Ltmp322                ;   Call between Ltmp322 and Ltmp325
	.uleb128 Ltmp326-Lfunc_begin5           ;     jumps to Ltmp326
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp325-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp327-Ltmp325                ;   Call between Ltmp325 and Ltmp327
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp327-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Ltmp328-Ltmp327                ;   Call between Ltmp327 and Ltmp328
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp329-Lfunc_begin5           ; >> Call Site 17 <<
	.uleb128 Ltmp330-Ltmp329                ;   Call between Ltmp329 and Ltmp330
	.uleb128 Ltmp331-Lfunc_begin5           ;     jumps to Ltmp331
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp337-Lfunc_begin5           ; >> Call Site 18 <<
	.uleb128 Ltmp340-Ltmp337                ;   Call between Ltmp337 and Ltmp340
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp341-Lfunc_begin5           ; >> Call Site 19 <<
	.uleb128 Ltmp342-Ltmp341                ;   Call between Ltmp341 and Ltmp342
	.uleb128 Ltmp500-Lfunc_begin5           ;     jumps to Ltmp500
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp343-Lfunc_begin5           ; >> Call Site 20 <<
	.uleb128 Ltmp344-Ltmp343                ;   Call between Ltmp343 and Ltmp344
	.uleb128 Ltmp353-Lfunc_begin5           ;     jumps to Ltmp353
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp344-Lfunc_begin5           ; >> Call Site 21 <<
	.uleb128 Ltmp345-Ltmp344                ;   Call between Ltmp344 and Ltmp345
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp345-Lfunc_begin5           ; >> Call Site 22 <<
	.uleb128 Ltmp352-Ltmp345                ;   Call between Ltmp345 and Ltmp352
	.uleb128 Ltmp353-Lfunc_begin5           ;     jumps to Ltmp353
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp359-Lfunc_begin5           ; >> Call Site 23 <<
	.uleb128 Ltmp362-Ltmp359                ;   Call between Ltmp359 and Ltmp362
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp362-Lfunc_begin5           ; >> Call Site 24 <<
	.uleb128 Ltmp354-Ltmp362                ;   Call between Ltmp362 and Ltmp354
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp354-Lfunc_begin5           ; >> Call Site 25 <<
	.uleb128 Ltmp355-Ltmp354                ;   Call between Ltmp354 and Ltmp355
	.uleb128 Ltmp356-Lfunc_begin5           ;     jumps to Ltmp356
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp357-Lfunc_begin5           ; >> Call Site 26 <<
	.uleb128 Ltmp358-Ltmp357                ;   Call between Ltmp357 and Ltmp358
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp358-Lfunc_begin5           ; >> Call Site 27 <<
	.uleb128 Ltmp363-Ltmp358                ;   Call between Ltmp358 and Ltmp363
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp363-Lfunc_begin5           ; >> Call Site 28 <<
	.uleb128 Ltmp374-Ltmp363                ;   Call between Ltmp363 and Ltmp374
	.uleb128 Ltmp375-Lfunc_begin5           ;     jumps to Ltmp375
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp376-Lfunc_begin5           ; >> Call Site 29 <<
	.uleb128 Ltmp377-Ltmp376                ;   Call between Ltmp376 and Ltmp377
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp378-Lfunc_begin5           ; >> Call Site 30 <<
	.uleb128 Ltmp379-Ltmp378                ;   Call between Ltmp378 and Ltmp379
	.uleb128 Ltmp500-Lfunc_begin5           ;     jumps to Ltmp500
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp380-Lfunc_begin5           ; >> Call Site 31 <<
	.uleb128 Ltmp381-Ltmp380                ;   Call between Ltmp380 and Ltmp381
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp382-Lfunc_begin5           ; >> Call Site 32 <<
	.uleb128 Ltmp499-Ltmp382                ;   Call between Ltmp382 and Ltmp499
	.uleb128 Ltmp500-Lfunc_begin5           ;     jumps to Ltmp500
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp510-Lfunc_begin5           ; >> Call Site 33 <<
	.uleb128 Ltmp511-Ltmp510                ;   Call between Ltmp510 and Ltmp511
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp400-Lfunc_begin5           ; >> Call Site 34 <<
	.uleb128 Ltmp401-Ltmp400                ;   Call between Ltmp400 and Ltmp401
	.uleb128 Ltmp500-Lfunc_begin5           ;     jumps to Ltmp500
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp416-Lfunc_begin5           ; >> Call Site 35 <<
	.uleb128 Ltmp417-Ltmp416                ;   Call between Ltmp416 and Ltmp417
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp418-Lfunc_begin5           ; >> Call Site 36 <<
	.uleb128 Ltmp433-Ltmp418                ;   Call between Ltmp418 and Ltmp433
	.uleb128 Ltmp493-Lfunc_begin5           ;     jumps to Ltmp493
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp433-Lfunc_begin5           ; >> Call Site 37 <<
	.uleb128 Ltmp434-Ltmp433                ;   Call between Ltmp433 and Ltmp434
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp434-Lfunc_begin5           ; >> Call Site 38 <<
	.uleb128 Ltmp435-Ltmp434                ;   Call between Ltmp434 and Ltmp435
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp435-Lfunc_begin5           ; >> Call Site 39 <<
	.uleb128 Ltmp436-Ltmp435                ;   Call between Ltmp435 and Ltmp436
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp436-Lfunc_begin5           ; >> Call Site 40 <<
	.uleb128 Ltmp437-Ltmp436                ;   Call between Ltmp436 and Ltmp437
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp438-Lfunc_begin5           ; >> Call Site 41 <<
	.uleb128 Ltmp439-Ltmp438                ;   Call between Ltmp438 and Ltmp439
	.uleb128 Ltmp440-Lfunc_begin5           ;     jumps to Ltmp440
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp441-Lfunc_begin5           ; >> Call Site 42 <<
	.uleb128 Ltmp442-Ltmp441                ;   Call between Ltmp441 and Ltmp442
	.uleb128 Ltmp493-Lfunc_begin5           ;     jumps to Ltmp493
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp442-Lfunc_begin5           ; >> Call Site 43 <<
	.uleb128 Ltmp443-Ltmp442                ;   Call between Ltmp442 and Ltmp443
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp443-Lfunc_begin5           ; >> Call Site 44 <<
	.uleb128 Ltmp444-Ltmp443                ;   Call between Ltmp443 and Ltmp444
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp445-Lfunc_begin5           ; >> Call Site 45 <<
	.uleb128 Ltmp454-Ltmp445                ;   Call between Ltmp445 and Ltmp454
	.uleb128 Ltmp493-Lfunc_begin5           ;     jumps to Ltmp493
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp455-Lfunc_begin5           ; >> Call Site 46 <<
	.uleb128 Ltmp456-Ltmp455                ;   Call between Ltmp455 and Ltmp456
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp457-Lfunc_begin5           ; >> Call Site 47 <<
	.uleb128 Ltmp474-Ltmp457                ;   Call between Ltmp457 and Ltmp474
	.uleb128 Ltmp493-Lfunc_begin5           ;     jumps to Ltmp493
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp474-Lfunc_begin5           ; >> Call Site 48 <<
	.uleb128 Ltmp475-Ltmp474                ;   Call between Ltmp474 and Ltmp475
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp475-Lfunc_begin5           ; >> Call Site 49 <<
	.uleb128 Ltmp476-Ltmp475                ;   Call between Ltmp475 and Ltmp476
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp477-Lfunc_begin5           ; >> Call Site 50 <<
	.uleb128 Ltmp478-Ltmp477                ;   Call between Ltmp477 and Ltmp478
	.uleb128 Ltmp493-Lfunc_begin5           ;     jumps to Ltmp493
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp479-Lfunc_begin5           ; >> Call Site 51 <<
	.uleb128 Ltmp490-Ltmp479                ;   Call between Ltmp479 and Ltmp490
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp512-Lfunc_begin5           ; >> Call Site 52 <<
	.uleb128 Ltmp513-Ltmp512                ;   Call between Ltmp512 and Ltmp513
	.uleb128 Ltmp514-Lfunc_begin5           ;     jumps to Ltmp514
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp524-Lfunc_begin5           ; >> Call Site 53 <<
	.uleb128 Ltmp525-Ltmp524                ;   Call between Ltmp524 and Ltmp525
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp525-Lfunc_begin5           ; >> Call Site 54 <<
	.uleb128 Ltmp526-Ltmp525                ;   Call between Ltmp525 and Ltmp526
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp526-Lfunc_begin5           ; >> Call Site 55 <<
	.uleb128 Ltmp531-Ltmp526                ;   Call between Ltmp526 and Ltmp531
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp532-Lfunc_begin5           ; >> Call Site 56 <<
	.uleb128 Ltmp533-Ltmp532                ;   Call between Ltmp532 and Ltmp533
	.uleb128 Ltmp534-Lfunc_begin5           ;     jumps to Ltmp534
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp535-Lfunc_begin5           ; >> Call Site 57 <<
	.uleb128 Ltmp536-Ltmp535                ;   Call between Ltmp535 and Ltmp536
	.uleb128 Ltmp537-Lfunc_begin5           ;     jumps to Ltmp537
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp538-Lfunc_begin5           ; >> Call Site 58 <<
	.uleb128 Ltmp547-Ltmp538                ;   Call between Ltmp538 and Ltmp547
	.uleb128 Ltmp548-Lfunc_begin5           ;     jumps to Ltmp548
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp551-Lfunc_begin5           ; >> Call Site 59 <<
	.uleb128 Ltmp552-Ltmp551                ;   Call between Ltmp551 and Ltmp552
	.uleb128 Ltmp553-Lfunc_begin5           ;     jumps to Ltmp553
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp552-Lfunc_begin5           ; >> Call Site 60 <<
	.uleb128 Ltmp554-Ltmp552                ;   Call between Ltmp552 and Ltmp554
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp554-Lfunc_begin5           ; >> Call Site 61 <<
	.uleb128 Ltmp555-Ltmp554                ;   Call between Ltmp554 and Ltmp555
	.uleb128 Ltmp556-Lfunc_begin5           ;     jumps to Ltmp556
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp557-Lfunc_begin5           ; >> Call Site 62 <<
	.uleb128 Ltmp558-Ltmp557                ;   Call between Ltmp557 and Ltmp558
	.uleb128 Ltmp559-Lfunc_begin5           ;     jumps to Ltmp559
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp558-Lfunc_begin5           ; >> Call Site 63 <<
	.uleb128 Ltmp560-Ltmp558                ;   Call between Ltmp558 and Ltmp560
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp560-Lfunc_begin5           ; >> Call Site 64 <<
	.uleb128 Ltmp563-Ltmp560                ;   Call between Ltmp560 and Ltmp563
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp564-Lfunc_begin5           ; >> Call Site 65 <<
	.uleb128 Ltmp565-Ltmp564                ;   Call between Ltmp564 and Ltmp565
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp566-Lfunc_begin5           ; >> Call Site 66 <<
	.uleb128 Ltmp575-Ltmp566                ;   Call between Ltmp566 and Ltmp575
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp576-Lfunc_begin5           ; >> Call Site 67 <<
	.uleb128 Ltmp589-Ltmp576                ;   Call between Ltmp576 and Ltmp589
	.uleb128 Ltmp590-Lfunc_begin5           ;     jumps to Ltmp590
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp596-Lfunc_begin5           ; >> Call Site 68 <<
	.uleb128 Ltmp599-Ltmp596                ;   Call between Ltmp596 and Ltmp599
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp600-Lfunc_begin5           ; >> Call Site 69 <<
	.uleb128 Ltmp603-Ltmp600                ;   Call between Ltmp600 and Ltmp603
	.uleb128 Ltmp604-Lfunc_begin5           ;     jumps to Ltmp604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp603-Lfunc_begin5           ; >> Call Site 70 <<
	.uleb128 Ltmp605-Ltmp603                ;   Call between Ltmp603 and Ltmp605
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp605-Lfunc_begin5           ; >> Call Site 71 <<
	.uleb128 Ltmp606-Ltmp605                ;   Call between Ltmp605 and Ltmp606
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp607-Lfunc_begin5           ; >> Call Site 72 <<
	.uleb128 Ltmp610-Ltmp607                ;   Call between Ltmp607 and Ltmp610
	.uleb128 Ltmp621-Lfunc_begin5           ;     jumps to Ltmp621
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp647-Lfunc_begin5           ; >> Call Site 73 <<
	.uleb128 Ltmp648-Ltmp647                ;   Call between Ltmp647 and Ltmp648
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp491-Lfunc_begin5           ; >> Call Site 74 <<
	.uleb128 Ltmp492-Ltmp491                ;   Call between Ltmp491 and Ltmp492
	.uleb128 Ltmp493-Lfunc_begin5           ;     jumps to Ltmp493
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp494-Lfunc_begin5           ; >> Call Site 75 <<
	.uleb128 Ltmp612-Ltmp494                ;   Call between Ltmp494 and Ltmp612
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp613-Lfunc_begin5           ; >> Call Site 76 <<
	.uleb128 Ltmp620-Ltmp613                ;   Call between Ltmp613 and Ltmp620
	.uleb128 Ltmp621-Lfunc_begin5           ;     jumps to Ltmp621
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp631-Lfunc_begin5           ; >> Call Site 77 <<
	.uleb128 Ltmp642-Ltmp631                ;   Call between Ltmp631 and Ltmp642
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp642-Lfunc_begin5           ; >> Call Site 78 <<
	.uleb128 Ltmp591-Ltmp642                ;   Call between Ltmp642 and Ltmp591
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp591-Lfunc_begin5           ; >> Call Site 79 <<
	.uleb128 Ltmp592-Ltmp591                ;   Call between Ltmp591 and Ltmp592
	.uleb128 Ltmp593-Lfunc_begin5           ;     jumps to Ltmp593
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp594-Lfunc_begin5           ; >> Call Site 80 <<
	.uleb128 Ltmp595-Ltmp594                ;   Call between Ltmp594 and Ltmp595
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp595-Lfunc_begin5           ; >> Call Site 81 <<
	.uleb128 Ltmp622-Ltmp595                ;   Call between Ltmp595 and Ltmp622
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp622-Lfunc_begin5           ; >> Call Site 82 <<
	.uleb128 Ltmp623-Ltmp622                ;   Call between Ltmp622 and Ltmp623
	.uleb128 Ltmp624-Lfunc_begin5           ;     jumps to Ltmp624
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp625-Lfunc_begin5           ; >> Call Site 83 <<
	.uleb128 Ltmp630-Ltmp625                ;   Call between Ltmp625 and Ltmp630
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp630-Lfunc_begin5           ; >> Call Site 84 <<
	.uleb128 Ltmp649-Ltmp630                ;   Call between Ltmp630 and Ltmp649
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp649-Lfunc_begin5           ; >> Call Site 85 <<
	.uleb128 Ltmp650-Ltmp649                ;   Call between Ltmp649 and Ltmp650
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp650-Lfunc_begin5           ; >> Call Site 86 <<
	.uleb128 Ltmp651-Ltmp650                ;   Call between Ltmp650 and Ltmp651
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp651-Lfunc_begin5           ; >> Call Site 87 <<
	.uleb128 Ltmp652-Ltmp651                ;   Call between Ltmp651 and Ltmp652
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp652-Lfunc_begin5           ; >> Call Site 88 <<
	.uleb128 Ltmp653-Ltmp652                ;   Call between Ltmp652 and Ltmp653
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp653-Lfunc_begin5           ; >> Call Site 89 <<
	.uleb128 Ltmp660-Ltmp653                ;   Call between Ltmp653 and Ltmp660
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp774-Lfunc_begin5           ; >> Call Site 90 <<
	.uleb128 Ltmp777-Ltmp774                ;   Call between Ltmp774 and Ltmp777
	.uleb128 Ltmp802-Lfunc_begin5           ;     jumps to Ltmp802
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp778-Lfunc_begin5           ; >> Call Site 91 <<
	.uleb128 Ltmp779-Ltmp778                ;   Call between Ltmp778 and Ltmp779
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp780-Lfunc_begin5           ; >> Call Site 92 <<
	.uleb128 Ltmp793-Ltmp780                ;   Call between Ltmp780 and Ltmp793
	.uleb128 Ltmp802-Lfunc_begin5           ;     jumps to Ltmp802
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp794-Lfunc_begin5           ; >> Call Site 93 <<
	.uleb128 Ltmp795-Ltmp794                ;   Call between Ltmp794 and Ltmp795
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp796-Lfunc_begin5           ; >> Call Site 94 <<
	.uleb128 Ltmp799-Ltmp796                ;   Call between Ltmp796 and Ltmp799
	.uleb128 Ltmp802-Lfunc_begin5           ;     jumps to Ltmp802
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp661-Lfunc_begin5           ; >> Call Site 95 <<
	.uleb128 Ltmp662-Ltmp661                ;   Call between Ltmp661 and Ltmp662
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp663-Lfunc_begin5           ; >> Call Site 96 <<
	.uleb128 Ltmp664-Ltmp663                ;   Call between Ltmp663 and Ltmp664
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp665-Lfunc_begin5           ; >> Call Site 97 <<
	.uleb128 Ltmp666-Ltmp665                ;   Call between Ltmp665 and Ltmp666
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp667-Lfunc_begin5           ; >> Call Site 98 <<
	.uleb128 Ltmp668-Ltmp667                ;   Call between Ltmp667 and Ltmp668
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp669-Lfunc_begin5           ; >> Call Site 99 <<
	.uleb128 Ltmp670-Ltmp669                ;   Call between Ltmp669 and Ltmp670
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp671-Lfunc_begin5           ; >> Call Site 100 <<
	.uleb128 Ltmp672-Ltmp671                ;   Call between Ltmp671 and Ltmp672
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp673-Lfunc_begin5           ; >> Call Site 101 <<
	.uleb128 Ltmp674-Ltmp673                ;   Call between Ltmp673 and Ltmp674
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp675-Lfunc_begin5           ; >> Call Site 102 <<
	.uleb128 Ltmp676-Ltmp675                ;   Call between Ltmp675 and Ltmp676
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp677-Lfunc_begin5           ; >> Call Site 103 <<
	.uleb128 Ltmp678-Ltmp677                ;   Call between Ltmp677 and Ltmp678
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp679-Lfunc_begin5           ; >> Call Site 104 <<
	.uleb128 Ltmp680-Ltmp679                ;   Call between Ltmp679 and Ltmp680
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp681-Lfunc_begin5           ; >> Call Site 105 <<
	.uleb128 Ltmp682-Ltmp681                ;   Call between Ltmp681 and Ltmp682
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp683-Lfunc_begin5           ; >> Call Site 106 <<
	.uleb128 Ltmp684-Ltmp683                ;   Call between Ltmp683 and Ltmp684
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp685-Lfunc_begin5           ; >> Call Site 107 <<
	.uleb128 Ltmp686-Ltmp685                ;   Call between Ltmp685 and Ltmp686
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp687-Lfunc_begin5           ; >> Call Site 108 <<
	.uleb128 Ltmp690-Ltmp687                ;   Call between Ltmp687 and Ltmp690
	.uleb128 Ltmp691-Lfunc_begin5           ;     jumps to Ltmp691
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp692-Lfunc_begin5           ; >> Call Site 109 <<
	.uleb128 Ltmp693-Ltmp692                ;   Call between Ltmp692 and Ltmp693
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp694-Lfunc_begin5           ; >> Call Site 110 <<
	.uleb128 Ltmp695-Ltmp694                ;   Call between Ltmp694 and Ltmp695
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp696-Lfunc_begin5           ; >> Call Site 111 <<
	.uleb128 Ltmp699-Ltmp696                ;   Call between Ltmp696 and Ltmp699
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp700-Lfunc_begin5           ; >> Call Site 112 <<
	.uleb128 Ltmp701-Ltmp700                ;   Call between Ltmp700 and Ltmp701
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp702-Lfunc_begin5           ; >> Call Site 113 <<
	.uleb128 Ltmp703-Ltmp702                ;   Call between Ltmp702 and Ltmp703
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp704-Lfunc_begin5           ; >> Call Site 114 <<
	.uleb128 Ltmp705-Ltmp704                ;   Call between Ltmp704 and Ltmp705
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp706-Lfunc_begin5           ; >> Call Site 115 <<
	.uleb128 Ltmp707-Ltmp706                ;   Call between Ltmp706 and Ltmp707
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp708-Lfunc_begin5           ; >> Call Site 116 <<
	.uleb128 Ltmp709-Ltmp708                ;   Call between Ltmp708 and Ltmp709
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp710-Lfunc_begin5           ; >> Call Site 117 <<
	.uleb128 Ltmp711-Ltmp710                ;   Call between Ltmp710 and Ltmp711
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp712-Lfunc_begin5           ; >> Call Site 118 <<
	.uleb128 Ltmp713-Ltmp712                ;   Call between Ltmp712 and Ltmp713
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp714-Lfunc_begin5           ; >> Call Site 119 <<
	.uleb128 Ltmp715-Ltmp714                ;   Call between Ltmp714 and Ltmp715
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp716-Lfunc_begin5           ; >> Call Site 120 <<
	.uleb128 Ltmp717-Ltmp716                ;   Call between Ltmp716 and Ltmp717
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp718-Lfunc_begin5           ; >> Call Site 121 <<
	.uleb128 Ltmp719-Ltmp718                ;   Call between Ltmp718 and Ltmp719
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp720-Lfunc_begin5           ; >> Call Site 122 <<
	.uleb128 Ltmp721-Ltmp720                ;   Call between Ltmp720 and Ltmp721
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp722-Lfunc_begin5           ; >> Call Site 123 <<
	.uleb128 Ltmp723-Ltmp722                ;   Call between Ltmp722 and Ltmp723
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp724-Lfunc_begin5           ; >> Call Site 124 <<
	.uleb128 Ltmp727-Ltmp724                ;   Call between Ltmp724 and Ltmp727
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp728-Lfunc_begin5           ; >> Call Site 125 <<
	.uleb128 Ltmp729-Ltmp728                ;   Call between Ltmp728 and Ltmp729
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp730-Lfunc_begin5           ; >> Call Site 126 <<
	.uleb128 Ltmp733-Ltmp730                ;   Call between Ltmp730 and Ltmp733
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp734-Lfunc_begin5           ; >> Call Site 127 <<
	.uleb128 Ltmp735-Ltmp734                ;   Call between Ltmp734 and Ltmp735
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp736-Lfunc_begin5           ; >> Call Site 128 <<
	.uleb128 Ltmp741-Ltmp736                ;   Call between Ltmp736 and Ltmp741
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp742-Lfunc_begin5           ; >> Call Site 129 <<
	.uleb128 Ltmp743-Ltmp742                ;   Call between Ltmp742 and Ltmp743
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp744-Lfunc_begin5           ; >> Call Site 130 <<
	.uleb128 Ltmp755-Ltmp744                ;   Call between Ltmp744 and Ltmp755
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp756-Lfunc_begin5           ; >> Call Site 131 <<
	.uleb128 Ltmp757-Ltmp756                ;   Call between Ltmp756 and Ltmp757
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp758-Lfunc_begin5           ; >> Call Site 132 <<
	.uleb128 Ltmp761-Ltmp758                ;   Call between Ltmp758 and Ltmp761
	.uleb128 Ltmp762-Lfunc_begin5           ;     jumps to Ltmp762
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp772-Lfunc_begin5           ; >> Call Site 133 <<
	.uleb128 Ltmp773-Ltmp772                ;   Call between Ltmp772 and Ltmp773
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp800-Lfunc_begin5           ; >> Call Site 134 <<
	.uleb128 Ltmp801-Ltmp800                ;   Call between Ltmp800 and Ltmp801
	.uleb128 Ltmp802-Lfunc_begin5           ;     jumps to Ltmp802
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp812-Lfunc_begin5           ; >> Call Site 135 <<
	.uleb128 Ltmp819-Ltmp812                ;   Call between Ltmp812 and Ltmp819
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp819-Lfunc_begin5           ; >> Call Site 136 <<
	.uleb128 Ltmp515-Ltmp819                ;   Call between Ltmp819 and Ltmp515
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp515-Lfunc_begin5           ; >> Call Site 137 <<
	.uleb128 Ltmp518-Ltmp515                ;   Call between Ltmp515 and Ltmp518
	.uleb128 Ltmp519-Lfunc_begin5           ;     jumps to Ltmp519
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp520-Lfunc_begin5           ; >> Call Site 138 <<
	.uleb128 Ltmp523-Ltmp520                ;   Call between Ltmp520 and Ltmp523
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp523-Lfunc_begin5           ; >> Call Site 139 <<
	.uleb128 Ltmp803-Ltmp523                ;   Call between Ltmp523 and Ltmp803
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp803-Lfunc_begin5           ; >> Call Site 140 <<
	.uleb128 Ltmp806-Ltmp803                ;   Call between Ltmp803 and Ltmp806
	.uleb128 Ltmp807-Lfunc_begin5           ;     jumps to Ltmp807
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp808-Lfunc_begin5           ; >> Call Site 141 <<
	.uleb128 Ltmp811-Ltmp808                ;   Call between Ltmp808 and Ltmp811
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp811-Lfunc_begin5           ; >> Call Site 142 <<
	.uleb128 Ltmp763-Ltmp811                ;   Call between Ltmp811 and Ltmp763
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp763-Lfunc_begin5           ; >> Call Site 143 <<
	.uleb128 Ltmp766-Ltmp763                ;   Call between Ltmp763 and Ltmp766
	.uleb128 Ltmp767-Lfunc_begin5           ;     jumps to Ltmp767
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp768-Lfunc_begin5           ; >> Call Site 144 <<
	.uleb128 Ltmp771-Ltmp768                ;   Call between Ltmp768 and Ltmp771
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp771-Lfunc_begin5           ; >> Call Site 145 <<
	.uleb128 Ltmp332-Ltmp771                ;   Call between Ltmp771 and Ltmp332
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp332-Lfunc_begin5           ; >> Call Site 146 <<
	.uleb128 Ltmp333-Ltmp332                ;   Call between Ltmp332 and Ltmp333
	.uleb128 Ltmp334-Lfunc_begin5           ;     jumps to Ltmp334
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp335-Lfunc_begin5           ; >> Call Site 147 <<
	.uleb128 Ltmp336-Ltmp335                ;   Call between Ltmp335 and Ltmp336
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp336-Lfunc_begin5           ; >> Call Site 148 <<
	.uleb128 Ltmp501-Ltmp336                ;   Call between Ltmp336 and Ltmp501
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp501-Lfunc_begin5           ; >> Call Site 149 <<
	.uleb128 Ltmp504-Ltmp501                ;   Call between Ltmp501 and Ltmp504
	.uleb128 Ltmp505-Lfunc_begin5           ;     jumps to Ltmp505
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp506-Lfunc_begin5           ; >> Call Site 150 <<
	.uleb128 Ltmp509-Ltmp506                ;   Call between Ltmp506 and Ltmp509
	.uleb128 Ltmp820-Lfunc_begin5           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp509-Lfunc_begin5           ; >> Call Site 151 <<
	.uleb128 Lfunc_end5-Ltmp509             ;   Call between Ltmp509 and Lfunc_end5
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
Ltmp1287:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1287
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
Lloh1136:
	adrp	x8, _gRoot@PAGE
Lloh1137:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB18_107
; %bb.1:
	adrp	x23, _gEntities@PAGE
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
Lloh1138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.607@PAGE
Lloh1139:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.607@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.609@PAGE
	adrp	x24, _gLayerHpBgs@PAGE
	adrp	x25, _gLayerHpFills@PAGE
	cmp	w19, #0
	b.le	LBB18_63
; %bb.2:
	mov	x20, #0                         ; =0x0
Lloh1140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
	ldr	x9, [x26, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Lloh1141:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
	stp	x9, x8, [sp, #64]               ; 16-byte Folded Spill
LBB18_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_6 Depth 2
                                        ;     Child Loop BB18_27 Depth 2
                                        ;     Child Loop BB18_44 Depth 2
Lloh1142:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1143:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp821:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp822:
; %bb.4:                                ;   in Loop: Header=BB18_3 Depth=1
	str	x20, [sp, #80]                  ; 8-byte Folded Spill
	cmp	x20, w0, sxtw
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.613@PAGE
	b.lt	LBB18_23
; %bb.5:                                ;   in Loop: Header=BB18_3 Depth=1
Lloh1144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh1145:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Lloh1146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh1147:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh1148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1149:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Lloh1150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh1151:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
Lloh1152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1153:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
Lloh1154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.570@PAGE
Lloh1155:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.570@PAGEOFF]
Lloh1156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.615@PAGE
Lloh1157:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.615@PAGEOFF]
	stp	x8, x9, [sp, #16]               ; 16-byte Folded Spill
Lloh1158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.577@PAGE
Lloh1159:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.577@PAGEOFF]
Lloh1160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.617@PAGE
Lloh1161:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.617@PAGEOFF]
Lloh1162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh1163:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Lloh1164:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.586@PAGE
Lloh1165:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.586@PAGEOFF]
LBB18_6:                                ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1166:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1167:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp823:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp824:
; %bb.7:                                ;   in Loop: Header=BB18_6 Depth=2
	mov	x26, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.613@PAGEOFF]
Ltmp825:
	bl	_objc_alloc
Ltmp826:
; %bb.8:                                ;   in Loop: Header=BB18_6 Depth=2
Ltmp827:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d2, #1.00000000
	fmov	d3, #1.00000000
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp828:
; %bb.9:                                ;   in Loop: Header=BB18_6 Depth=2
	mov	x19, x0
Lloh1168:
	adrp	x8, _gClearColor@PAGE
Lloh1169:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
Ltmp829:
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp830:
; %bb.10:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp831:
	mov	x0, x19
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp832:
; %bb.11:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp833:
	mov	x0, x19
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp834:
; %bb.12:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp835:
	mov	x0, x19
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp836:
; %bb.13:                               ;   in Loop: Header=BB18_6 Depth=2
Lloh1170:
	adrp	x8, _gPaletteColors@PAGE
Lloh1171:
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
Ltmp837:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp838:
; %bb.14:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp839:
	mov	x26, x0
	mov	x0, x19
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp840:
; %bb.15:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp841:
	mov	x27, x0
	fmov	d0, #1.50000000
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp842:
; %bb.16:                               ;   in Loop: Header=BB18_6 Depth=2
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_retainAutorelease
Ltmp843:
	mov	x1, x22
	bl	_objc_msgSend
Ltmp844:
; %bb.17:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp845:
	mov	x27, x0
	mov	x0, x19
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp846:
; %bb.18:                               ;   in Loop: Header=BB18_6 Depth=2
Ltmp847:
	mov	x21, x0
	mov	x1, x23
	mov	x2, x27
	bl	_objc_msgSend
Ltmp848:
; %bb.19:                               ;   in Loop: Header=BB18_6 Depth=2
	mov	x0, x21
	bl	_objc_release
Lloh1172:
	adrp	x8, _gRoot@PAGE
Lloh1173:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp849:
	mov	x1, x24
	mov	x2, x19
	bl	_objc_msgSend
Ltmp850:
; %bb.20:                               ;   in Loop: Header=BB18_6 Depth=2
Lloh1174:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1175:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp851:
	mov	x1, x25
	mov	x2, x19
	bl	_objc_msgSend
Ltmp852:
; %bb.21:                               ;   in Loop: Header=BB18_6 Depth=2
	mov	x0, x26
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh1176:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1177:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp853:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp854:
; %bb.22:                               ;   in Loop: Header=BB18_6 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cmp	x8, w0, sxtw
	b.ge	LBB18_6
LBB18_23:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1178:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1179:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp856:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x19, [sp, #80]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp857:
; %bb.24:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1180:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1181:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp858:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp859:
; %bb.25:                               ;   in Loop: Header=BB18_3 Depth=1
	cmp	x19, w0, sxtw
	b.lt	LBB18_40
; %bb.26:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh1183:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
Lloh1184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.577@PAGE
Lloh1185:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.577@PAGEOFF]
Lloh1186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.620@PAGE
Lloh1187:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.620@PAGEOFF]
Lloh1188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.622@PAGE
Lloh1189:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.622@PAGEOFF]
Lloh1190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh1191:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
Lloh1192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1193:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
Lloh1194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.579@PAGE
Lloh1195:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.579@PAGEOFF]
Lloh1196:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.586@PAGE
Lloh1197:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.586@PAGEOFF]
LBB18_27:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1198:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.618@PAGE
Lloh1199:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.618@PAGEOFF]
Ltmp860:
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp861:
; %bb.28:                               ;   in Loop: Header=BB18_27 Depth=2
	mov	x28, x0
Lloh1200:
	adrp	x8, _gBounds.0@PAGE
Lloh1201:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1202:
	adrp	x8, _gBounds.1@PAGE
Lloh1203:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
Lloh1204:
	adrp	x8, _gBounds.2@PAGE
Lloh1205:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh1206:
	adrp	x8, _gBounds.3@PAGE
Lloh1207:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp862:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp863:
; %bb.29:                               ;   in Loop: Header=BB18_27 Depth=2
Lloh1208:
	adrp	x8, _gClearColor@PAGE
Lloh1209:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Ltmp864:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp865:
; %bb.30:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp866:
	mov	x2, x0
	mov	x0, x28
	mov	x1, x22
	bl	_objc_msgSend
Ltmp867:
; %bb.31:                               ;   in Loop: Header=BB18_27 Depth=2
Lloh1210:
	adrp	x8, _gSnapColor@PAGE
Lloh1211:
	ldr	x0, [x8, _gSnapColor@PAGEOFF]
Ltmp868:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp869:
; %bb.32:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp870:
	mov	x2, x0
	mov	x0, x28
	mov	x1, x23
	bl	_objc_msgSend
Ltmp871:
; %bb.33:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp872:
	fmov	d0, #1.00000000
	mov	x0, x28
	mov	x1, x24
	bl	_objc_msgSend
Ltmp873:
; %bb.34:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp874:
	mov	x0, x28
	mov	x1, x25
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp875:
; %bb.35:                               ;   in Loop: Header=BB18_27 Depth=2
Lloh1212:
	adrp	x8, _gRoot@PAGE
Lloh1213:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp876:
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp877:
; %bb.36:                               ;   in Loop: Header=BB18_27 Depth=2
Ltmp878:
	mov	x20, x0
	mov	x1, x26
	mov	x2, x28
	bl	_objc_msgSend
Ltmp879:
; %bb.37:                               ;   in Loop: Header=BB18_27 Depth=2
	mov	x0, x20
	bl	_objc_release
Lloh1214:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1215:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp880:
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
Ltmp881:
; %bb.38:                               ;   in Loop: Header=BB18_27 Depth=2
	mov	x0, x28
	bl	_objc_release
Lloh1216:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1217:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp882:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp883:
; %bb.39:                               ;   in Loop: Header=BB18_27 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cmp	x8, w0, sxtw
	b.ge	LBB18_27
LBB18_40:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1218:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1219:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp885:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x19, [sp, #80]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp886:
; %bb.41:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1220:
	adrp	x8, _gLayerNames@PAGE
Lloh1221:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp887:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp888:
; %bb.42:                               ;   in Loop: Header=BB18_3 Depth=1
	cmp	x19, w0, sxtw
	b.lt	LBB18_58
; %bb.43:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh1223:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
Lloh1224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.594@PAGE
Lloh1225:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.594@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh1226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.596@PAGE
Lloh1227:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.596@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh1228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.598@PAGE
Lloh1229:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.598@PAGEOFF]
Lloh1230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh1231:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
Lloh1232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1233:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Lloh1234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh1235:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Lloh1236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.600@PAGE
Lloh1237:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.600@PAGEOFF]
Lloh1238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1239:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
Lloh1240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh1241:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Lloh1242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.586@PAGE
Lloh1243:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.586@PAGEOFF]
LBB18_44:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1244:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.591@PAGE
Lloh1245:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.591@PAGEOFF]
Ltmp889:
	bl	_objc_alloc
Ltmp890:
; %bb.45:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp891:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d2, #1.00000000
	fmov	d3, #1.00000000
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp892:
; %bb.46:                               ;   in Loop: Header=BB18_44 Depth=2
	mov	x23, x0
Lloh1246:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.592@PAGE
Lloh1247:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.592@PAGEOFF]
Ltmp893:
	fmov	d0, #11.00000000
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp894:
; %bb.47:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp895:
	mov	x20, x0
	mov	x0, x23
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp896:
; %bb.48:                               ;   in Loop: Header=BB18_44 Depth=2
	mov	x0, x20
	bl	_objc_release
Lloh1248:
	adrp	x8, _gTextColor@PAGE
Lloh1249:
	ldr	x2, [x8, _gTextColor@PAGEOFF]
Ltmp897:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp898:
; %bb.49:                               ;   in Loop: Header=BB18_44 Depth=2
Lloh1250:
	adrp	x8, _gClearColor@PAGE
Lloh1251:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
Ltmp899:
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp900:
; %bb.50:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp901:
	mov	x0, x23
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp902:
; %bb.51:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp903:
	mov	x0, x23
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp904:
; %bb.52:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp905:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp906:
; %bb.53:                               ;   in Loop: Header=BB18_44 Depth=2
Ltmp907:
	mov	x0, x23
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp908:
; %bb.54:                               ;   in Loop: Header=BB18_44 Depth=2
Lloh1252:
	adrp	x8, _gRoot@PAGE
Lloh1253:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp909:
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
Ltmp910:
; %bb.55:                               ;   in Loop: Header=BB18_44 Depth=2
Lloh1254:
	adrp	x8, _gLayerNames@PAGE
Lloh1255:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp911:
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp912:
; %bb.56:                               ;   in Loop: Header=BB18_44 Depth=2
	mov	x0, x23
	bl	_objc_release
Lloh1256:
	adrp	x8, _gLayerNames@PAGE
Lloh1257:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp913:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp914:
; %bb.57:                               ;   in Loop: Header=BB18_44 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cmp	x8, w0, sxtw
	b.ge	LBB18_44
LBB18_58:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1258:
	adrp	x8, _gLayerNames@PAGE
Lloh1259:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp916:
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x20, [sp, #80]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp917:
; %bb.59:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1260:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1261:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Lloh1262:
	adrp	x8, _gHpBgColor@PAGE
Lloh1263:
	ldr	x2, [x8, _gHpBgColor@PAGEOFF]
Ltmp918:
	mov	x1, x20
	bl	_esp_layer_hp_view
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp919:
; %bb.60:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1264:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1265:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Lloh1266:
	adrp	x8, _gHpGoodColor@PAGE
Lloh1267:
	ldr	x2, [x8, _gHpGoodColor@PAGEOFF]
Ltmp920:
	mov	x1, x20
	bl	_esp_layer_hp_view
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp921:
; %bb.61:                               ;   in Loop: Header=BB18_3 Depth=1
	add	x20, x20, #1
	adrp	x23, _gEntities@PAGE
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	cmp	x20, x19
	b.lt	LBB18_3
; %bb.62:
	adrp	x24, _gLayerHpBgs@PAGE
	adrp	x25, _gLayerHpFills@PAGE
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.609@PAGE
LBB18_63:
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Lloh1268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1269:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
LBB18_64:                               ; =>This Inner Loop Header: Depth=1
Lloh1270:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1271:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp923:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp924:
; %bb.65:                               ;   in Loop: Header=BB18_64 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_69
; %bb.66:                               ;   in Loop: Header=BB18_64 Depth=1
Lloh1272:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1273:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp974:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp975:
; %bb.67:                               ;   in Loop: Header=BB18_64 Depth=1
Ltmp976:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp977:
; %bb.68:                               ;   in Loop: Header=BB18_64 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_64
LBB18_69:
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Lloh1274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1275:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
LBB18_70:                               ; =>This Inner Loop Header: Depth=1
Lloh1276:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1277:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp925:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp926:
; %bb.71:                               ;   in Loop: Header=BB18_70 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_75
; %bb.72:                               ;   in Loop: Header=BB18_70 Depth=1
Lloh1278:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1279:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp969:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp970:
; %bb.73:                               ;   in Loop: Header=BB18_70 Depth=1
Ltmp971:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp972:
; %bb.74:                               ;   in Loop: Header=BB18_70 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_70
LBB18_75:
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Lloh1280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1281:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
LBB18_76:                               ; =>This Inner Loop Header: Depth=1
Lloh1282:
	adrp	x8, _gLayerNames@PAGE
Lloh1283:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp927:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp928:
; %bb.77:                               ;   in Loop: Header=BB18_76 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_81
; %bb.78:                               ;   in Loop: Header=BB18_76 Depth=1
Lloh1284:
	adrp	x8, _gLayerNames@PAGE
Lloh1285:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp964:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp965:
; %bb.79:                               ;   in Loop: Header=BB18_76 Depth=1
Ltmp966:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp967:
; %bb.80:                               ;   in Loop: Header=BB18_76 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_76
LBB18_81:
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Lloh1286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1287:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
LBB18_82:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x24, _gLayerHpBgs@PAGEOFF]
Ltmp929:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp930:
; %bb.83:                               ;   in Loop: Header=BB18_82 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_87
; %bb.84:                               ;   in Loop: Header=BB18_82 Depth=1
	ldr	x0, [x24, _gLayerHpBgs@PAGEOFF]
Ltmp959:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp960:
; %bb.85:                               ;   in Loop: Header=BB18_82 Depth=1
Ltmp961:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp962:
; %bb.86:                               ;   in Loop: Header=BB18_82 Depth=1
	mov	x0, x22
	bl	_objc_release
	add	x19, x19, #1
	b	LBB18_82
LBB18_87:
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Lloh1288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1289:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
LBB18_88:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x25, _gLayerHpFills@PAGEOFF]
Ltmp931:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp932:
; %bb.89:                               ;   in Loop: Header=BB18_88 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_93
; %bb.90:                               ;   in Loop: Header=BB18_88 Depth=1
	ldr	x0, [x25, _gLayerHpFills@PAGEOFF]
Ltmp954:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp955:
; %bb.91:                               ;   in Loop: Header=BB18_88 Depth=1
Ltmp956:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp957:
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
Lloh1290:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1291:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
LBB18_95:                               ; =>This Inner Loop Header: Depth=1
Lloh1292:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1293:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp933:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp934:
; %bb.96:                               ;   in Loop: Header=BB18_95 Depth=1
Ltmp935:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp936:
; %bb.97:                               ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
Lloh1294:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1295:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp937:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp938:
; %bb.98:                               ;   in Loop: Header=BB18_95 Depth=1
Ltmp939:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp940:
; %bb.99:                               ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
Lloh1296:
	adrp	x8, _gLayerNames@PAGE
Lloh1297:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp941:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp942:
; %bb.100:                              ;   in Loop: Header=BB18_95 Depth=1
Ltmp943:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp944:
; %bb.101:                              ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x24, _gLayerHpBgs@PAGEOFF]
Ltmp945:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp946:
; %bb.102:                              ;   in Loop: Header=BB18_95 Depth=1
Ltmp947:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp948:
; %bb.103:                              ;   in Loop: Header=BB18_95 Depth=1
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x25, _gLayerHpFills@PAGEOFF]
Ltmp949:
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp950:
; %bb.104:                              ;   in Loop: Header=BB18_95 Depth=1
Ltmp951:
	mov	x22, x0
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp952:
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
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1288
	brk	#0xc471
Ltmp1288:
	b	_esp_reinforce_passthrough
LBB18_107:
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB18_108:
Ltmp958:
	b	LBB18_118
LBB18_109:
Ltmp963:
	b	LBB18_118
LBB18_110:
Ltmp968:
	b	LBB18_118
LBB18_111:
Ltmp973:
	b	LBB18_118
LBB18_112:
Ltmp978:
	b	LBB18_118
LBB18_113:
Ltmp922:
	b	LBB18_118
LBB18_114:
Ltmp953:
	b	LBB18_118
LBB18_115:
Ltmp884:
	b	LBB18_118
LBB18_116:
Ltmp915:
	b	LBB18_118
LBB18_117:
Ltmp855:
LBB18_118:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB18_123
; %bb.119:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1298:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1299:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp979:
	str	x19, [sp]
Lloh1302:
	adrp	x2, l__unnamed_cfstring_.612@PAGE
Lloh1303:
	add	x2, x2, l__unnamed_cfstring_.612@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp980:
; %bb.120:
Ltmp981:
	mov	x20, x0
	bl	_esp_set_error
Ltmp982:
; %bb.121:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB18_106
LBB18_122:
Ltmp983:
	mov	x19, x0
	bl	_objc_end_catch
LBB18_123:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1136, Lloh1137
	.loh AdrpLdr	Lloh1138, Lloh1139
	.loh AdrpLdr	Lloh1140, Lloh1141
	.loh AdrpLdr	Lloh1142, Lloh1143
	.loh AdrpLdr	Lloh1164, Lloh1165
	.loh AdrpAdrp	Lloh1162, Lloh1164
	.loh AdrpLdr	Lloh1162, Lloh1163
	.loh AdrpAdrp	Lloh1160, Lloh1162
	.loh AdrpLdr	Lloh1160, Lloh1161
	.loh AdrpAdrp	Lloh1158, Lloh1160
	.loh AdrpLdr	Lloh1158, Lloh1159
	.loh AdrpLdr	Lloh1156, Lloh1157
	.loh AdrpAdrp	Lloh1154, Lloh1156
	.loh AdrpLdr	Lloh1154, Lloh1155
	.loh AdrpAdrp	Lloh1152, Lloh1154
	.loh AdrpLdr	Lloh1152, Lloh1153
	.loh AdrpLdr	Lloh1150, Lloh1151
	.loh AdrpAdrp	Lloh1148, Lloh1150
	.loh AdrpLdr	Lloh1148, Lloh1149
	.loh AdrpLdr	Lloh1146, Lloh1147
	.loh AdrpAdrp	Lloh1144, Lloh1146
	.loh AdrpLdr	Lloh1144, Lloh1145
	.loh AdrpLdr	Lloh1166, Lloh1167
	.loh AdrpLdr	Lloh1168, Lloh1169
	.loh AdrpLdr	Lloh1170, Lloh1171
	.loh AdrpLdr	Lloh1172, Lloh1173
	.loh AdrpLdr	Lloh1174, Lloh1175
	.loh AdrpLdr	Lloh1176, Lloh1177
	.loh AdrpLdr	Lloh1178, Lloh1179
	.loh AdrpLdr	Lloh1180, Lloh1181
	.loh AdrpLdr	Lloh1196, Lloh1197
	.loh AdrpAdrp	Lloh1194, Lloh1196
	.loh AdrpLdr	Lloh1194, Lloh1195
	.loh AdrpAdrp	Lloh1192, Lloh1194
	.loh AdrpLdr	Lloh1192, Lloh1193
	.loh AdrpAdrp	Lloh1190, Lloh1192
	.loh AdrpLdr	Lloh1190, Lloh1191
	.loh AdrpAdrp	Lloh1188, Lloh1190
	.loh AdrpLdr	Lloh1188, Lloh1189
	.loh AdrpAdrp	Lloh1186, Lloh1188
	.loh AdrpLdr	Lloh1186, Lloh1187
	.loh AdrpAdrp	Lloh1184, Lloh1186
	.loh AdrpLdr	Lloh1184, Lloh1185
	.loh AdrpAdrp	Lloh1182, Lloh1184
	.loh AdrpLdr	Lloh1182, Lloh1183
	.loh AdrpLdr	Lloh1198, Lloh1199
	.loh AdrpLdr	Lloh1206, Lloh1207
	.loh AdrpAdrp	Lloh1204, Lloh1206
	.loh AdrpLdr	Lloh1204, Lloh1205
	.loh AdrpAdrp	Lloh1202, Lloh1204
	.loh AdrpLdr	Lloh1202, Lloh1203
	.loh AdrpAdrp	Lloh1200, Lloh1202
	.loh AdrpLdr	Lloh1200, Lloh1201
	.loh AdrpLdr	Lloh1208, Lloh1209
	.loh AdrpLdr	Lloh1210, Lloh1211
	.loh AdrpLdr	Lloh1212, Lloh1213
	.loh AdrpLdr	Lloh1214, Lloh1215
	.loh AdrpLdr	Lloh1216, Lloh1217
	.loh AdrpLdr	Lloh1218, Lloh1219
	.loh AdrpLdr	Lloh1220, Lloh1221
	.loh AdrpLdr	Lloh1242, Lloh1243
	.loh AdrpAdrp	Lloh1240, Lloh1242
	.loh AdrpLdr	Lloh1240, Lloh1241
	.loh AdrpAdrp	Lloh1238, Lloh1240
	.loh AdrpLdr	Lloh1238, Lloh1239
	.loh AdrpAdrp	Lloh1236, Lloh1238
	.loh AdrpLdr	Lloh1236, Lloh1237
	.loh AdrpAdrp	Lloh1234, Lloh1236
	.loh AdrpLdr	Lloh1234, Lloh1235
	.loh AdrpAdrp	Lloh1232, Lloh1234
	.loh AdrpLdr	Lloh1232, Lloh1233
	.loh AdrpAdrp	Lloh1230, Lloh1232
	.loh AdrpLdr	Lloh1230, Lloh1231
	.loh AdrpAdrp	Lloh1228, Lloh1230
	.loh AdrpLdr	Lloh1228, Lloh1229
	.loh AdrpLdr	Lloh1226, Lloh1227
	.loh AdrpLdr	Lloh1224, Lloh1225
	.loh AdrpAdrp	Lloh1222, Lloh1224
	.loh AdrpLdr	Lloh1222, Lloh1223
	.loh AdrpLdr	Lloh1244, Lloh1245
	.loh AdrpLdr	Lloh1246, Lloh1247
	.loh AdrpLdr	Lloh1248, Lloh1249
	.loh AdrpLdr	Lloh1250, Lloh1251
	.loh AdrpLdr	Lloh1252, Lloh1253
	.loh AdrpLdr	Lloh1254, Lloh1255
	.loh AdrpLdr	Lloh1256, Lloh1257
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpLdr	Lloh1262, Lloh1263
	.loh AdrpAdrp	Lloh1260, Lloh1262
	.loh AdrpLdr	Lloh1260, Lloh1261
	.loh AdrpLdr	Lloh1266, Lloh1267
	.loh AdrpAdrp	Lloh1264, Lloh1266
	.loh AdrpLdr	Lloh1264, Lloh1265
	.loh AdrpLdr	Lloh1268, Lloh1269
	.loh AdrpLdr	Lloh1270, Lloh1271
	.loh AdrpLdr	Lloh1272, Lloh1273
	.loh AdrpLdr	Lloh1274, Lloh1275
	.loh AdrpLdr	Lloh1276, Lloh1277
	.loh AdrpLdr	Lloh1278, Lloh1279
	.loh AdrpLdr	Lloh1280, Lloh1281
	.loh AdrpLdr	Lloh1282, Lloh1283
	.loh AdrpLdr	Lloh1284, Lloh1285
	.loh AdrpLdr	Lloh1286, Lloh1287
	.loh AdrpLdr	Lloh1288, Lloh1289
	.loh AdrpLdr	Lloh1290, Lloh1291
	.loh AdrpLdr	Lloh1292, Lloh1293
	.loh AdrpLdr	Lloh1294, Lloh1295
	.loh AdrpLdr	Lloh1296, Lloh1297
	.loh AdrpAdd	Lloh1302, Lloh1303
	.loh AdrpLdr	Lloh1300, Lloh1301
	.loh AdrpAdrp	Lloh1298, Lloh1300
	.loh AdrpLdr	Lloh1298, Lloh1299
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
	.uleb128 Ltmp821-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp822-Ltmp821                ;   Call between Ltmp821 and Ltmp822
	.uleb128 Ltmp922-Lfunc_begin6           ;     jumps to Ltmp922
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp823-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp842-Ltmp823                ;   Call between Ltmp823 and Ltmp842
	.uleb128 Ltmp855-Lfunc_begin6           ;     jumps to Ltmp855
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp842-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp843-Ltmp842                ;   Call between Ltmp842 and Ltmp843
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp843-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp848-Ltmp843                ;   Call between Ltmp843 and Ltmp848
	.uleb128 Ltmp855-Lfunc_begin6           ;     jumps to Ltmp855
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp848-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp849-Ltmp848                ;   Call between Ltmp848 and Ltmp849
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp849-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp852-Ltmp849                ;   Call between Ltmp849 and Ltmp852
	.uleb128 Ltmp855-Lfunc_begin6           ;     jumps to Ltmp855
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp852-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp853-Ltmp852                ;   Call between Ltmp852 and Ltmp853
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp853-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp854-Ltmp853                ;   Call between Ltmp853 and Ltmp854
	.uleb128 Ltmp855-Lfunc_begin6           ;     jumps to Ltmp855
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp856-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp859-Ltmp856                ;   Call between Ltmp856 and Ltmp859
	.uleb128 Ltmp922-Lfunc_begin6           ;     jumps to Ltmp922
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp860-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp879-Ltmp860                ;   Call between Ltmp860 and Ltmp879
	.uleb128 Ltmp884-Lfunc_begin6           ;     jumps to Ltmp884
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp879-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp880-Ltmp879                ;   Call between Ltmp879 and Ltmp880
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp880-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp881-Ltmp880                ;   Call between Ltmp880 and Ltmp881
	.uleb128 Ltmp884-Lfunc_begin6           ;     jumps to Ltmp884
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp881-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Ltmp882-Ltmp881                ;   Call between Ltmp881 and Ltmp882
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp882-Lfunc_begin6           ; >> Call Site 14 <<
	.uleb128 Ltmp883-Ltmp882                ;   Call between Ltmp882 and Ltmp883
	.uleb128 Ltmp884-Lfunc_begin6           ;     jumps to Ltmp884
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp885-Lfunc_begin6           ; >> Call Site 15 <<
	.uleb128 Ltmp888-Ltmp885                ;   Call between Ltmp885 and Ltmp888
	.uleb128 Ltmp922-Lfunc_begin6           ;     jumps to Ltmp922
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp889-Lfunc_begin6           ; >> Call Site 16 <<
	.uleb128 Ltmp896-Ltmp889                ;   Call between Ltmp889 and Ltmp896
	.uleb128 Ltmp915-Lfunc_begin6           ;     jumps to Ltmp915
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp896-Lfunc_begin6           ; >> Call Site 17 <<
	.uleb128 Ltmp897-Ltmp896                ;   Call between Ltmp896 and Ltmp897
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp897-Lfunc_begin6           ; >> Call Site 18 <<
	.uleb128 Ltmp912-Ltmp897                ;   Call between Ltmp897 and Ltmp912
	.uleb128 Ltmp915-Lfunc_begin6           ;     jumps to Ltmp915
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp912-Lfunc_begin6           ; >> Call Site 19 <<
	.uleb128 Ltmp913-Ltmp912                ;   Call between Ltmp912 and Ltmp913
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp913-Lfunc_begin6           ; >> Call Site 20 <<
	.uleb128 Ltmp914-Ltmp913                ;   Call between Ltmp913 and Ltmp914
	.uleb128 Ltmp915-Lfunc_begin6           ;     jumps to Ltmp915
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp916-Lfunc_begin6           ; >> Call Site 21 <<
	.uleb128 Ltmp921-Ltmp916                ;   Call between Ltmp916 and Ltmp921
	.uleb128 Ltmp922-Lfunc_begin6           ;     jumps to Ltmp922
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp923-Lfunc_begin6           ; >> Call Site 22 <<
	.uleb128 Ltmp977-Ltmp923                ;   Call between Ltmp923 and Ltmp977
	.uleb128 Ltmp978-Lfunc_begin6           ;     jumps to Ltmp978
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp977-Lfunc_begin6           ; >> Call Site 23 <<
	.uleb128 Ltmp925-Ltmp977                ;   Call between Ltmp977 and Ltmp925
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp925-Lfunc_begin6           ; >> Call Site 24 <<
	.uleb128 Ltmp972-Ltmp925                ;   Call between Ltmp925 and Ltmp972
	.uleb128 Ltmp973-Lfunc_begin6           ;     jumps to Ltmp973
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp972-Lfunc_begin6           ; >> Call Site 25 <<
	.uleb128 Ltmp927-Ltmp972                ;   Call between Ltmp972 and Ltmp927
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp927-Lfunc_begin6           ; >> Call Site 26 <<
	.uleb128 Ltmp967-Ltmp927                ;   Call between Ltmp927 and Ltmp967
	.uleb128 Ltmp968-Lfunc_begin6           ;     jumps to Ltmp968
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp967-Lfunc_begin6           ; >> Call Site 27 <<
	.uleb128 Ltmp929-Ltmp967                ;   Call between Ltmp967 and Ltmp929
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp929-Lfunc_begin6           ; >> Call Site 28 <<
	.uleb128 Ltmp962-Ltmp929                ;   Call between Ltmp929 and Ltmp962
	.uleb128 Ltmp963-Lfunc_begin6           ;     jumps to Ltmp963
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp962-Lfunc_begin6           ; >> Call Site 29 <<
	.uleb128 Ltmp931-Ltmp962                ;   Call between Ltmp962 and Ltmp931
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp931-Lfunc_begin6           ; >> Call Site 30 <<
	.uleb128 Ltmp957-Ltmp931                ;   Call between Ltmp931 and Ltmp957
	.uleb128 Ltmp958-Lfunc_begin6           ;     jumps to Ltmp958
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp957-Lfunc_begin6           ; >> Call Site 31 <<
	.uleb128 Ltmp933-Ltmp957                ;   Call between Ltmp957 and Ltmp933
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp933-Lfunc_begin6           ; >> Call Site 32 <<
	.uleb128 Ltmp936-Ltmp933                ;   Call between Ltmp933 and Ltmp936
	.uleb128 Ltmp953-Lfunc_begin6           ;     jumps to Ltmp953
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp936-Lfunc_begin6           ; >> Call Site 33 <<
	.uleb128 Ltmp937-Ltmp936                ;   Call between Ltmp936 and Ltmp937
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp937-Lfunc_begin6           ; >> Call Site 34 <<
	.uleb128 Ltmp940-Ltmp937                ;   Call between Ltmp937 and Ltmp940
	.uleb128 Ltmp953-Lfunc_begin6           ;     jumps to Ltmp953
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp940-Lfunc_begin6           ; >> Call Site 35 <<
	.uleb128 Ltmp941-Ltmp940                ;   Call between Ltmp940 and Ltmp941
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp941-Lfunc_begin6           ; >> Call Site 36 <<
	.uleb128 Ltmp944-Ltmp941                ;   Call between Ltmp941 and Ltmp944
	.uleb128 Ltmp953-Lfunc_begin6           ;     jumps to Ltmp953
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp944-Lfunc_begin6           ; >> Call Site 37 <<
	.uleb128 Ltmp945-Ltmp944                ;   Call between Ltmp944 and Ltmp945
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp945-Lfunc_begin6           ; >> Call Site 38 <<
	.uleb128 Ltmp948-Ltmp945                ;   Call between Ltmp945 and Ltmp948
	.uleb128 Ltmp953-Lfunc_begin6           ;     jumps to Ltmp953
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp948-Lfunc_begin6           ; >> Call Site 39 <<
	.uleb128 Ltmp949-Ltmp948                ;   Call between Ltmp948 and Ltmp949
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp949-Lfunc_begin6           ; >> Call Site 40 <<
	.uleb128 Ltmp952-Ltmp949                ;   Call between Ltmp949 and Ltmp952
	.uleb128 Ltmp953-Lfunc_begin6           ;     jumps to Ltmp953
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp952-Lfunc_begin6           ; >> Call Site 41 <<
	.uleb128 Ltmp979-Ltmp952                ;   Call between Ltmp952 and Ltmp979
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp979-Lfunc_begin6           ; >> Call Site 42 <<
	.uleb128 Ltmp982-Ltmp979                ;   Call between Ltmp979 and Ltmp982
	.uleb128 Ltmp983-Lfunc_begin6           ;     jumps to Ltmp983
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp982-Lfunc_begin6           ; >> Call Site 43 <<
	.uleb128 Lfunc_end6-Ltmp982             ;   Call between Ltmp982 and Lfunc_end6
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
Ltmp1289:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1289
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
Lloh1304:
	adrp	x8, _gLastTick@PAGE
	str	d0, [x8, _gLastTick@PAGEOFF]
Lloh1305:
	adrp	x8, _gStatStart@PAGE
	str	d0, [x8, _gStatStart@PAGEOFF]
Lloh1306:
	adrp	x8, _gStatFrames@PAGE
	str	xzr, [x8, _gStatFrames@PAGEOFF]
Lloh1307:
	adrp	x8, _gStatDrawSum@PAGE
	str	xzr, [x8, _gStatDrawSum@PAGEOFF]
Lloh1308:
	adrp	x8, _gStatRenderSum@PAGE
	str	xzr, [x8, _gStatRenderSum@PAGEOFF]
Lloh1309:
	adrp	x8, _gStatEncodeSum@PAGE
	str	xzr, [x8, _gStatEncodeSum@PAGEOFF]
Lloh1310:
	adrp	x8, _gStatXferSum@PAGE
	str	xzr, [x8, _gStatXferSum@PAGEOFF]
Lloh1311:
	adrp	x8, _gStatSendSum@PAGE
	str	xzr, [x8, _gStatSendSum@PAGEOFF]
Lloh1312:
	adrp	x8, _gFPS@PAGE
	str	xzr, [x8, _gFPS@PAGEOFF]
Lloh1313:
	adrp	x8, _gFrameMs@PAGE
	str	xzr, [x8, _gFrameMs@PAGEOFF]
Lloh1314:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh1315:
	adrp	x8, _gLoopFps@PAGE
	str	xzr, [x8, _gLoopFps@PAGEOFF]
Lloh1316:
	adrp	x8, _gRenderMs@PAGE
	str	xzr, [x8, _gRenderMs@PAGEOFF]
Lloh1317:
	adrp	x8, _gEncodeMs@PAGE
	str	xzr, [x8, _gEncodeMs@PAGEOFF]
Lloh1318:
	adrp	x8, _gXferMs@PAGE
	str	xzr, [x8, _gXferMs@PAGEOFF]
Lloh1319:
	adrp	x8, _gSendMs@PAGE
	str	xzr, [x8, _gSendMs@PAGEOFF]
Lloh1320:
	adrp	x8, _gJsFps@PAGE
	str	xzr, [x8, _gJsFps@PAGEOFF]
Lloh1321:
	adrp	x8, _gJsDrawMs@PAGE
	str	xzr, [x8, _gJsDrawMs@PAGEOFF]
Lloh1322:
	adrp	x8, _gJsN@PAGE
	str	wzr, [x8, _gJsN@PAGEOFF]
Lloh1323:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1324:
	adrp	x8, _gDroppedSends@PAGE
	str	xzr, [x8, _gDroppedSends@PAGEOFF]
Lloh1325:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh1326:
	adrp	x8, _gFrames@PAGE
	str	xzr, [x8, _gFrames@PAGEOFF]
Lloh1327:
	adrp	x8, _gSimTime@PAGE
	str	xzr, [x8, _gSimTime@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdrp	Lloh1326, Lloh1327
	.loh AdrpAdrp	Lloh1325, Lloh1326
	.loh AdrpAdrp	Lloh1324, Lloh1325
	.loh AdrpAdrp	Lloh1323, Lloh1324
	.loh AdrpAdrp	Lloh1322, Lloh1323
	.loh AdrpAdrp	Lloh1321, Lloh1322
	.loh AdrpAdrp	Lloh1320, Lloh1321
	.loh AdrpAdrp	Lloh1319, Lloh1320
	.loh AdrpAdrp	Lloh1318, Lloh1319
	.loh AdrpAdrp	Lloh1317, Lloh1318
	.loh AdrpAdrp	Lloh1316, Lloh1317
	.loh AdrpAdrp	Lloh1315, Lloh1316
	.loh AdrpAdrp	Lloh1314, Lloh1315
	.loh AdrpAdrp	Lloh1313, Lloh1314
	.loh AdrpAdrp	Lloh1312, Lloh1313
	.loh AdrpAdrp	Lloh1311, Lloh1312
	.loh AdrpAdrp	Lloh1310, Lloh1311
	.loh AdrpAdrp	Lloh1309, Lloh1310
	.loh AdrpAdrp	Lloh1308, Lloh1309
	.loh AdrpAdrp	Lloh1307, Lloh1308
	.loh AdrpAdrp	Lloh1306, Lloh1307
	.loh AdrpAdrp	Lloh1305, Lloh1306
	.loh AdrpAdrp	Lloh1304, Lloh1305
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
Lloh1328:
	adrp	x8, _gTargetFPS@PAGE
Lloh1329:
	ldr	w21, [x8, _gTargetFPS@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1330:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh1331:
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
Lloh1332:
	adrp	x0, ___block_literal_global.629@PAGE
Lloh1333:
	add	x0, x0, ___block_literal_global.629@PAGEOFF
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
Lloh1334:
	adrp	x0, l__unnamed_cfstring_.627@PAGE
Lloh1335:
	add	x0, x0, l__unnamed_cfstring_.627@PAGEOFF
	bl	_esp_set_error
LBB20_3:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1290
	brk	#0xc471
Ltmp1290:
	b	_objc_release
	.loh AdrpLdrGot	Lloh1330, Lloh1331
	.loh AdrpLdr	Lloh1328, Lloh1329
	.loh AdrpAdd	Lloh1332, Lloh1333
	.loh AdrpAdd	Lloh1334, Lloh1335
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
Lloh1336:
	adrp	x9, l__unnamed_cfstring_.54@PAGE
Lloh1337:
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
	.loh AdrpAdd	Lloh1336, Lloh1337
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function esp_probe_remote_hit_test
lCPI22_0:
	.quad	0x4069200000000000              ; double 201
lCPI22_1:
	.quad	0x407b500000000000              ; double 437
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_esp_probe_remote_hit_test:             ; @esp_probe_remote_hit_test
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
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
	mov	x21, x1
	mov	x19, x0
	bl	_objc_retain
	mov	x0, x19
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB22_5
; %bb.1:
Lloh1338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh1339:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	cbz	x0, LBB22_5
; %bb.2:
	bl	_rl_plain_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x24, _gBounds.2@PAGE
	ldr	d2, [x24, _gBounds.2@PAGEOFF]
	fmov	d9, #1.00000000
	fcmp	d2, d9
	adrp	x25, _gBounds.3@PAGE
	b.le	LBB22_6
; %bb.3:
Lloh1340:
	adrp	x8, _gBounds.0@PAGE
Lloh1341:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1342:
	adrp	x8, _gBounds.1@PAGE
Lloh1343:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
Ltmp984:
	bl	_CGRectGetMidX
Ltmp985:
; %bb.4:
	mov.16b	v8, v0
	b	LBB22_7
LBB22_5:
Lloh1344:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1345:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB22_20
LBB22_6:
Lloh1346:
	adrp	x8, lCPI22_0@PAGE
Lloh1347:
	ldr	d8, [x8, lCPI22_0@PAGEOFF]
LBB22_7:
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB22_10
; %bb.8:
Lloh1348:
	adrp	x8, _gBounds.0@PAGE
Lloh1349:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1350:
	adrp	x8, _gBounds.1@PAGE
Lloh1351:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x24, _gBounds.2@PAGEOFF]
Ltmp987:
	bl	_CGRectGetMidY
Ltmp988:
; %bb.9:
	mov.16b	v1, v0
	b	LBB22_11
LBB22_10:
Lloh1352:
	adrp	x8, lCPI22_1@PAGE
Lloh1353:
	ldr	d1, [x8, lCPI22_1@PAGEOFF]
LBB22_11:
Lloh1354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh1355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
Ltmp989:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp990:
; %bb.12:
	mov	x24, x0
	cbz	x0, LBB22_15
; %bb.13:
	mov	x0, x24
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x24
	bl	_rl_object_getClassName
Lloh1356:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1357:
	ldr	x26, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1358:
	adrp	x8, l_.str.353@PAGE
Lloh1359:
	add	x8, x8, l_.str.353@PAGEOFF
	cmp	x0, #0
	csel	x27, x8, x0, eq
	cbz	x25, LBB22_17
; %bb.14:
	mov	x0, x25
	mov	x1, x23
	bl	_objc_msgSend
	b	LBB22_18
LBB22_15:
Lloh1360:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1361:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [x21]
LBB22_16:
	mov	w21, #1                         ; =0x1
	b	LBB22_19
LBB22_17:
	mov	x0, #0                          ; =0x0
LBB22_18:
Lloh1362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
	stp	x27, x0, [sp]
Lloh1364:
	adrp	x2, l__unnamed_cfstring_.352@PAGE
Lloh1365:
	add	x2, x2, l__unnamed_cfstring_.352@PAGEOFF
	mov	x0, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	w21, #0                         ; =0x0
LBB22_19:
	mov	x0, x22
	bl	_objc_release
LBB22_20:
	mov	x0, x20
	bl	_objc_release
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
LBB22_21:
Ltmp986:
	b	LBB22_23
LBB22_22:
Ltmp991:
LBB22_23:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB22_27
; %bb.24:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh1366:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1367:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1369:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp992:
	str	x23, [sp]
Lloh1370:
	adrp	x2, l__unnamed_cfstring_.346@PAGE
Lloh1371:
	add	x2, x2, l__unnamed_cfstring_.346@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp993:
; %bb.25:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB22_16
LBB22_26:
Ltmp994:
	mov	x23, x0
	bl	_objc_end_catch
LBB22_27:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1338, Lloh1339
	.loh AdrpLdr	Lloh1342, Lloh1343
	.loh AdrpAdrp	Lloh1340, Lloh1342
	.loh AdrpLdr	Lloh1340, Lloh1341
	.loh AdrpAdd	Lloh1344, Lloh1345
	.loh AdrpLdr	Lloh1346, Lloh1347
	.loh AdrpLdr	Lloh1350, Lloh1351
	.loh AdrpAdrp	Lloh1348, Lloh1350
	.loh AdrpLdr	Lloh1348, Lloh1349
	.loh AdrpLdr	Lloh1352, Lloh1353
	.loh AdrpLdr	Lloh1354, Lloh1355
	.loh AdrpAdd	Lloh1358, Lloh1359
	.loh AdrpAdrp	Lloh1356, Lloh1358
	.loh AdrpLdr	Lloh1356, Lloh1357
	.loh AdrpAdd	Lloh1360, Lloh1361
	.loh AdrpAdd	Lloh1364, Lloh1365
	.loh AdrpLdr	Lloh1362, Lloh1363
	.loh AdrpAdd	Lloh1370, Lloh1371
	.loh AdrpLdr	Lloh1368, Lloh1369
	.loh AdrpAdrp	Lloh1366, Lloh1368
	.loh AdrpLdr	Lloh1366, Lloh1367
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp984-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp984
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp984-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp985-Ltmp984                ;   Call between Ltmp984 and Ltmp985
	.uleb128 Ltmp986-Lfunc_begin7           ;     jumps to Ltmp986
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp987-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp990-Ltmp987                ;   Call between Ltmp987 and Ltmp990
	.uleb128 Ltmp991-Lfunc_begin7           ;     jumps to Ltmp991
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp990-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp992-Ltmp990                ;   Call between Ltmp990 and Ltmp992
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp992-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp993-Ltmp992                ;   Call between Ltmp992 and Ltmp993
	.uleb128 Ltmp994-Lfunc_begin7           ;     jumps to Ltmp994
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp993-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Lfunc_end7-Ltmp993             ;   Call between Ltmp993 and Lfunc_end7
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
Ltmp1291:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1291
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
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
	cbz	x0, LBB23_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gTimer@PAGEOFF]
	str	xzr, [x19, _gTimer@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1292
	brk	#0xc471
Ltmp1292:
	b	_objc_release
LBB23_2:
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
Lloh1372:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.393@PAGE
Lloh1373:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.393@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh1374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh1375:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB24_2
; %bb.1:
	str	x19, [sp]
Lloh1376:
	adrp	x0, l__unnamed_cfstring_.396@PAGE
Lloh1377:
	add	x0, x0, l__unnamed_cfstring_.396@PAGEOFF
	bl	_rl_log
LBB24_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1293
	brk	#0xc471
Ltmp1293:
	b	_objc_release
	.loh AdrpLdr	Lloh1374, Lloh1375
	.loh AdrpLdr	Lloh1372, Lloh1373
	.loh AdrpAdd	Lloh1376, Lloh1377
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function esp_disable_interaction_recursive
_esp_disable_interaction_recursive:     ; @esp_disable_interaction_recursive
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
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
Lloh1378:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1379:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1380:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB25_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB25_17
; %bb.2:
Lloh1381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh1382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Ltmp995:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp996:
LBB25_3:
Lloh1383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.507@PAGE
Lloh1384:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.507@PAGEOFF]
Ltmp998:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp999:
; %bb.4:
	mov	x21, x0
LBB25_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh1385:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh1386:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
Ltmp1001:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1002:
; %bb.6:
	mov	x23, x0
	cbz	x0, LBB25_15
; %bb.7:
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
LBB25_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB25_9 Depth 2
	mov	x25, #0                         ; =0x0
LBB25_9:                                ;   Parent Loop BB25_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB25_11
; %bb.10:                               ;   in Loop: Header=BB25_9 Depth=2
Ltmp1003:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1004:
LBB25_11:                               ;   in Loop: Header=BB25_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp1005:
	add	w1, w20, #1
	bl	_esp_disable_interaction_recursive
Ltmp1006:
; %bb.12:                               ;   in Loop: Header=BB25_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB25_9
; %bb.13:                               ;   in Loop: Header=BB25_8 Depth=1
Ltmp1007:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1008:
; %bb.14:                               ;   in Loop: Header=BB25_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB25_8
LBB25_15:
Ltmp1009:
	mov	x0, x21
	bl	_objc_release
Ltmp1010:
; %bb.16:
Ltmp1011:
	mov	x0, x21
	bl	_objc_release
Ltmp1012:
LBB25_17:
Ltmp1013:
	mov	x0, x19
	bl	_objc_release
Ltmp1014:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh1387:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1388:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1389:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB25_20
; %bb.19:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
LBB25_20:
	bl	___stack_chk_fail
LBB25_21:
Ltmp1000:
	cmp	w1, #1
	b.ne	LBB25_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB25_5
LBB25_23:
Ltmp997:
	cbz	w1, LBB25_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB25_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB25_3
LBB25_26:
Ltmp1015:
LBB25_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1378, Lloh1379, Lloh1380
	.loh AdrpLdr	Lloh1381, Lloh1382
	.loh AdrpLdr	Lloh1383, Lloh1384
	.loh AdrpLdr	Lloh1385, Lloh1386
	.loh AdrpLdrGotLdr	Lloh1387, Lloh1388, Lloh1389
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp995-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp995
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp995-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp996-Ltmp995                ;   Call between Ltmp995 and Ltmp996
	.uleb128 Ltmp997-Lfunc_begin8           ;     jumps to Ltmp997
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp998-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp999-Ltmp998                ;   Call between Ltmp998 and Ltmp999
	.uleb128 Ltmp1000-Lfunc_begin8          ;     jumps to Ltmp1000
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp999-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp1001-Ltmp999               ;   Call between Ltmp999 and Ltmp1001
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1001-Lfunc_begin8          ; >> Call Site 5 <<
	.uleb128 Ltmp1014-Ltmp1001              ;   Call between Ltmp1001 and Ltmp1014
	.uleb128 Ltmp1015-Lfunc_begin8          ;     jumps to Ltmp1015
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1014-Lfunc_begin8          ; >> Call Site 6 <<
	.uleb128 Lfunc_end8-Ltmp1014            ;   Call between Ltmp1014 and Lfunc_end8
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
Ltmp1294:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1294
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function esp_reinforce_passthrough
_esp_reinforce_passthrough:             ; @esp_reinforce_passthrough
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
Lloh1390:
	adrp	x8, _gWin@PAGE
Lloh1391:
	ldr	x0, [x8, _gWin@PAGEOFF]
	adrp	x21, _gRoot@PAGE
	ldr	x8, [x21, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB26_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB26_2:
Lloh1392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh1393:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Ltmp1016:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1017:
LBB26_3:
	ldr	x0, [x21, _gRoot@PAGEOFF]
Ltmp1019:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1020:
LBB26_4:
	adrp	x20, _gCanvasWebView@PAGE
	ldr	x0, [x20, _gCanvasWebView@PAGEOFF]
	cbz	x0, LBB26_14
; %bb.5:
Ltmp1022:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1023:
LBB26_6:
	ldr	x0, [x20, _gCanvasWebView@PAGEOFF]
Lloh1394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.221@PAGE
Lloh1395:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.221@PAGEOFF]
Ltmp1025:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1026:
; %bb.7:
	mov	x20, x0
	cbz	x0, LBB26_13
; %bb.8:
Lloh1396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.549@PAGE
Lloh1397:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.549@PAGEOFF]
Ltmp1027:
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1028:
; %bb.9:
Ltmp1029:
	mov	x0, x20
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1030:
; %bb.10:
Lloh1398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.551@PAGE
Lloh1399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.551@PAGEOFF]
Ltmp1031:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1032:
; %bb.11:
	mov	x19, x0
Lloh1400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.553@PAGE
Lloh1401:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.553@PAGEOFF]
Ltmp1033:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1034:
; %bb.12:
	mov	x0, x19
	bl	_objc_release
LBB26_13:
	mov	x0, x20
	bl	_objc_release
LBB26_14:
	ldr	x0, [x21, _gRoot@PAGEOFF]
	mov	w1, #0                          ; =0x0
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1295
	brk	#0xc471
Ltmp1295:
	b	_esp_disable_interaction_recursive
LBB26_15:
Ltmp1024:
	cmp	w1, #1
	b.ne	LBB26_23
; %bb.16:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB26_6
LBB26_17:
Ltmp1021:
	cmp	w1, #1
	b.ne	LBB26_23
; %bb.18:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB26_4
LBB26_19:
Ltmp1018:
	cmp	w1, #1
	b.ne	LBB26_23
; %bb.20:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB26_3
LBB26_21:
Ltmp1035:
	cmp	w1, #1
	b.ne	LBB26_23
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB26_14
LBB26_23:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1390, Lloh1391
	.loh AdrpLdr	Lloh1392, Lloh1393
	.loh AdrpLdr	Lloh1394, Lloh1395
	.loh AdrpLdr	Lloh1396, Lloh1397
	.loh AdrpLdr	Lloh1398, Lloh1399
	.loh AdrpLdr	Lloh1400, Lloh1401
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table26:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp1016-Lfunc_begin9          ; >> Call Site 1 <<
	.uleb128 Ltmp1017-Ltmp1016              ;   Call between Ltmp1016 and Ltmp1017
	.uleb128 Ltmp1018-Lfunc_begin9          ;     jumps to Ltmp1018
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1019-Lfunc_begin9          ; >> Call Site 2 <<
	.uleb128 Ltmp1020-Ltmp1019              ;   Call between Ltmp1019 and Ltmp1020
	.uleb128 Ltmp1021-Lfunc_begin9          ;     jumps to Ltmp1021
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1022-Lfunc_begin9          ; >> Call Site 3 <<
	.uleb128 Ltmp1023-Ltmp1022              ;   Call between Ltmp1022 and Ltmp1023
	.uleb128 Ltmp1024-Lfunc_begin9          ;     jumps to Ltmp1024
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1025-Lfunc_begin9          ; >> Call Site 4 <<
	.uleb128 Ltmp1034-Ltmp1025              ;   Call between Ltmp1025 and Ltmp1034
	.uleb128 Ltmp1035-Lfunc_begin9          ;     jumps to Ltmp1035
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1034-Lfunc_begin9          ; >> Call Site 5 <<
	.uleb128 Lfunc_end9-Ltmp1034            ;   Call between Ltmp1034 and Lfunc_end9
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1296:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1296
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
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
Lloh1402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.607@PAGE
Lloh1403:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.607@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cmp	w21, w0
	b.lt	LBB27_3
; %bb.1:
Lloh1404:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.435@PAGE
Lloh1405:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.435@PAGEOFF]
	str	x8, [sp]                        ; 8-byte Folded Spill
Lloh1406:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh1407:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
Lloh1408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1409:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Lloh1410:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh1411:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Lloh1412:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1413:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
Lloh1414:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh1415:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Lloh1416:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.586@PAGE
Lloh1417:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.586@PAGEOFF]
LBB27_2:                                ; =>This Inner Loop Header: Depth=1
Lloh1418:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.613@PAGE
Lloh1419:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.613@PAGEOFF]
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
Lloh1420:
	adrp	x8, _gRoot@PAGE
Lloh1421:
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
	b.ge	LBB27_2
LBB27_3:
	sxtw	x2, w21
Lloh1422:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.609@PAGE
Lloh1423:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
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
	tbz	x16, #62, Ltmp1297
	brk	#0xc471
Ltmp1297:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh1402, Lloh1403
	.loh AdrpLdr	Lloh1416, Lloh1417
	.loh AdrpAdrp	Lloh1414, Lloh1416
	.loh AdrpLdr	Lloh1414, Lloh1415
	.loh AdrpAdrp	Lloh1412, Lloh1414
	.loh AdrpLdr	Lloh1412, Lloh1413
	.loh AdrpAdrp	Lloh1410, Lloh1412
	.loh AdrpLdr	Lloh1410, Lloh1411
	.loh AdrpAdrp	Lloh1408, Lloh1410
	.loh AdrpLdr	Lloh1408, Lloh1409
	.loh AdrpAdrp	Lloh1406, Lloh1408
	.loh AdrpLdr	Lloh1406, Lloh1407
	.loh AdrpLdr	Lloh1404, Lloh1405
	.loh AdrpLdr	Lloh1420, Lloh1421
	.loh AdrpLdr	Lloh1418, Lloh1419
	.loh AdrpLdr	Lloh1422, Lloh1423
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __esp_schedule_timer_block_invoke
lCPI28_0:
	.quad	0x3f40624dd2f1a9fc              ; double 5.0000000000000001E-4
lCPI28_1:
	.quad	0x4078a00000000000              ; double 394
lCPI28_2:
	.quad	0x408a600000000000              ; double 844
lCPI28_3:
	.quad	0x3feccccccccccccd              ; double 0.90000000000000002
lCPI28_4:
	.quad	0x3fe6666666666666              ; double 0.69999999999999996
lCPI28_5:
	.quad	0x4051800000000000              ; double 70
lCPI28_6:
	.quad	0x3fc3333333333333              ; double 0.14999999999999999
lCPI28_7:
	.quad	0x408b500000000000              ; double 874
lCPI28_8:
	.quad	0x3fa70a3d70a3d70a              ; double 0.044999999999999998
lCPI28_9:
	.quad	0x3fe3333333333333              ; double 0.59999999999999998
lCPI28_10:
	.quad	0x408f380000000000              ; double 999
lCPI28_11:
	.quad	0x408f400000000000              ; double 1000
lCPI28_12:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
lCPI28_13:
	.quad	0x3fe999999999999a              ; double 0.80000000000000004
lCPI28_14:
	.quad	0x3fdccccccccccccd              ; double 0.45000000000000001
lCPI28_15:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI28_16:
	.quad	0x3fd147ae147ae148              ; double 0.27000000000000002
lCPI28_17:
	.quad	0x3fcd70a3d70a3d71              ; double 0.23000000000000001
lCPI28_18:
	.quad	0x3feae147ae147ae1              ; double 0.83999999999999997
lCPI28_19:
	.quad	0x3fa47ae147ae147b              ; double 0.040000000000000001
lCPI28_20:
	.quad	0x3fc851eb851eb852              ; double 0.19
lCPI28_21:
	.quad	0x3fea3d70a3d70a3d              ; double 0.81999999999999995
lCPI28_22:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
lCPI28_23:
	.quad	0x4074a00000000000              ; double 330
lCPI28_24:
	.quad	0x4050800000000000              ; double 66
lCPI28_25:
	.quad	0x3fe000d1b71758e2              ; double 0.50009999999999999
lCPI28_26:
	.quad	0x4060400000000000              ; double 130
lCPI28_27:
	.quad	0x3f50624dd2f1a9fc              ; double 0.001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
___esp_schedule_timer_block_invoke:     ; @__esp_schedule_timer_block_invoke
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
Lloh1424:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1425:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1426:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gRunning@PAGE
	ldrb	w8, [x8, _gRunning@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB28_150
; %bb.1:
	bl	_objc_autoreleasePoolPush
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh1427:
	adrp	x8, _gMode@PAGE
Lloh1428:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh1429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh1430:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh1431:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1432:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x28
	bl	_objc_msgSend
	adrp	x19, _gCanvasTitleSeen@PAGE
	str	x28, [sp, #96]                  ; 8-byte Folded Spill
	cbz	w0, LBB28_11
; %bb.2:
	ldrb	w8, [x19, _gCanvasTitleSeen@PAGEOFF]
	tbnz	w8, #0, LBB28_11
; %bb.3:
Lloh1433:
	adrp	x8, _gCanvasStartTime@PAGE
Lloh1434:
	ldr	d0, [x8, _gCanvasStartTime@PAGEOFF]
	fsub	d0, d8, d0
	fmov	d1, #6.00000000
	fcmp	d0, d1
	b.le	LBB28_11
; %bb.4:
Lloh1435:
	adrp	x20, l__unnamed_cfstring_.644@PAGE
Lloh1436:
	add	x20, x20, l__unnamed_cfstring_.644@PAGEOFF
	str	x20, [sp]
Lloh1437:
	adrp	x0, l__unnamed_cfstring_.647@PAGE
Lloh1438:
	add	x0, x0, l__unnamed_cfstring_.647@PAGEOFF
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
Ltmp1036:
Lloh1439:
	adrp	x0, l__unnamed_cfstring_.59@PAGE
Lloh1440:
	add	x0, x0, l__unnamed_cfstring_.59@PAGEOFF
	add	x1, sp, #224
	bl	_esp_mode_start
Ltmp1037:
; %bb.5:
	tbz	w0, #0, LBB28_9
; %bb.6:
	ldr	x0, [x21, _gCanvasError@PAGEOFF]
	str	x20, [x21, _gCanvasError@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x22, _gFallbackNote@PAGEOFF]
	str	x20, [x22, _gFallbackNote@PAGEOFF]
	bl	_objc_release
Lloh1441:
	adrp	x8, _gMode@PAGE
Lloh1442:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh1443:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1444:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	ldr	x28, [sp, #96]                  ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
	cbz	w0, LBB28_8
; %bb.7:
	bl	_esp_layers_apply_count
LBB28_8:
	bl	_esp_reset_stats
	str	x20, [sp]
Lloh1445:
	adrp	x0, l__unnamed_cfstring_.653@PAGE
Lloh1446:
	add	x0, x0, l__unnamed_cfstring_.653@PAGEOFF
	bl	_rl_log
	b	LBB28_10
LBB28_9:
Lloh1447:
	adrp	x0, l__unnamed_cfstring_.650@PAGE
Lloh1448:
	add	x0, x0, l__unnamed_cfstring_.650@PAGEOFF
	bl	_esp_set_error
	ldr	x28, [sp, #96]                  ; 8-byte Folded Reload
LBB28_10:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
LBB28_11:
Lloh1449:
	adrp	x8, _gLastTick@PAGE
	ldr	d0, [x8, _gLastTick@PAGEOFF]
	fsub	d0, d8, d0
	str	d8, [sp, #88]                   ; 8-byte Folded Spill
	str	d8, [x8, _gLastTick@PAGEOFF]
Lloh1450:
	adrp	x8, lCPI28_0@PAGE
Lloh1451:
	ldr	d1, [x8, lCPI28_0@PAGEOFF]
	fcmp	d0, d1
	b.hi	LBB28_13
; %bb.12:
Lloh1452:
	adrp	x8, _gTargetFPS@PAGE
Lloh1453:
	ldr	w8, [x8, _gTargetFPS@PAGEOFF]
	cmp	w8, #0
	mov	w9, #60                         ; =0x3c
	csel	w8, w8, w9, gt
	scvtf	d0, w8
	fmov	d1, #1.00000000
	fdiv	d0, d1, d0
LBB28_13:
	fmov	d1, #0.25000000
	fcmp	d0, d1
	fcsel	d8, d1, d0, gt
	adrp	x20, _gBounds.2@PAGE
	ldr	d1, [x20, _gBounds.2@PAGEOFF]
Lloh1454:
	adrp	x8, _gBounds.3@PAGE
Lloh1455:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Lloh1456:
	adrp	x8, _gSimTime@PAGE
	ldr	d2, [x8, _gSimTime@PAGEOFF]
	fadd	d2, d8, d2
	str	d2, [x8, _gSimTime@PAGEOFF]
Lloh1457:
	adrp	x8, _gEntities@PAGE
Lloh1458:
	ldr	w21, [x8, _gEntities@PAGEOFF]
	cmp	w21, #1
	b.lt	LBB28_29
; %bb.14:
	mov	x22, #0                         ; =0x0
	fmov	d2, #-8.00000000
	fadd	d2, d1, d2
	fmov	d3, #1.00000000
	fcmp	d1, d3
Lloh1459:
	adrp	x8, lCPI28_1@PAGE
Lloh1460:
	ldr	d1, [x8, lCPI28_1@PAGEOFF]
	fcsel	d10, d2, d1, gt
	fmov	d1, #-30.00000000
	fadd	d1, d0, d1
	fcmp	d0, d3
Lloh1461:
	adrp	x8, lCPI28_2@PAGE
Lloh1462:
	ldr	d0, [x8, lCPI28_2@PAGEOFF]
	fcsel	d11, d1, d0, gt
Lloh1463:
	adrp	x23, _gEnts@PAGE+32
Lloh1464:
	add	x23, x23, _gEnts@PAGEOFF+32
Lloh1465:
	adrp	x8, lCPI28_3@PAGE
Lloh1466:
	ldr	d12, [x8, lCPI28_3@PAGEOFF]
Lloh1467:
	adrp	x8, lCPI28_4@PAGE
Lloh1468:
	ldr	d0, [x8, lCPI28_4@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
	mov	x24, #4620693217682128896       ; =0x4020000000000000
Lloh1469:
	adrp	x8, lCPI28_5@PAGE
Lloh1470:
	ldr	d14, [x8, lCPI28_5@PAGEOFF]
	mov	x25, #140737488355328           ; =0x800000000000
	movk	x25, #16465, lsl #48
Lloh1471:
	adrp	x8, lCPI28_6@PAGE
Lloh1472:
	ldr	d15, [x8, lCPI28_6@PAGEOFF]
	mov	x26, #3689348814741910323       ; =0x3333333333333333
	movk	x26, #16323, lsl #48
	mov	x27, #4607182418800017408       ; =0x3ff0000000000000
LBB28_15:                               ; =>This Inner Loop Header: Depth=1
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
	b.pl	LBB28_17
; %bb.16:                               ;   in Loop: Header=BB28_15 Depth=1
	stur	x24, [x23, #-32]
	fabs	d2, d2
	str	d2, [x23]
	fmov	d3, #8.00000000
LBB28_17:                               ;   in Loop: Header=BB28_15 Depth=1
	ldur	d4, [x23, #-16]
	fadd	d3, d3, d4
	fcmp	d3, d10
	b.le	LBB28_19
; %bb.18:                               ;   in Loop: Header=BB28_15 Depth=1
	fsub	d3, d10, d4
	stur	d3, [x23, #-32]
	fabs	d2, d2
	fneg	d2, d2
	str	d2, [x23]
LBB28_19:                               ;   in Loop: Header=BB28_15 Depth=1
	fcmp	d1, d14
	b.pl	LBB28_21
; %bb.20:                               ;   in Loop: Header=BB28_15 Depth=1
	stur	x25, [x23, #-24]
	fabs	d0, d0
	str	d0, [x23, #8]
	mov.16b	v1, v14
LBB28_21:                               ;   in Loop: Header=BB28_15 Depth=1
	ldur	d2, [x23, #-8]
	fadd	d1, d1, d2
	fcmp	d1, d11
	b.le	LBB28_23
; %bb.22:                               ;   in Loop: Header=BB28_15 Depth=1
	fsub	d1, d11, d2
	stur	d1, [x23, #-24]
	fabs	d0, d0
	fneg	d0, d0
	str	d0, [x23, #8]
LBB28_23:                               ;   in Loop: Header=BB28_15 Depth=1
	ldp	d1, d0, [x23, #16]
	fmadd	d1, d0, d8, d1
	str	d1, [x23, #16]
	fcmp	d1, d15
	b.pl	LBB28_25
; %bb.24:                               ;   in Loop: Header=BB28_15 Depth=1
	str	x26, [x23, #16]
	fabs	d0, d0
	b	LBB28_27
LBB28_25:                               ;   in Loop: Header=BB28_15 Depth=1
	fmov	d2, #1.00000000
	fcmp	d1, d2
	b.le	LBB28_28
; %bb.26:                               ;   in Loop: Header=BB28_15 Depth=1
	str	x27, [x23, #16]
	fabs	d0, d0
	fneg	d0, d0
LBB28_27:                               ;   in Loop: Header=BB28_15 Depth=1
	str	d0, [x23, #24]
LBB28_28:                               ;   in Loop: Header=BB28_15 Depth=1
	add	x22, x22, #1
	add	x23, x23, #88
	cmp	x21, x22
	b.ne	LBB28_15
LBB28_29:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh1473:
	adrp	x8, _gMode@PAGE
Lloh1474:
	ldr	x8, [x8, _gMode@PAGEOFF]
Lloh1475:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh1476:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x21, x9, x8, eq
	mov	x0, x21
	bl	_objc_retain
Lloh1477:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1478:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x0, x21
	mov	x1, x28
	bl	_objc_msgSend
	str	x21, [sp, #104]                 ; 8-byte Folded Spill
	str	d8, [sp, #72]                   ; 8-byte Folded Spill
	cbz	w0, LBB28_55
; %bb.30:
Lloh1479:
	adrp	x8, _gRoot@PAGE
Lloh1480:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	movi.2d	v12, #0000000000000000
	cbz	x8, LBB28_106
; %bb.31:
Lloh1481:
	adrp	x8, _gEntities@PAGE
Lloh1482:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB28_106
; %bb.32:
	mov	x23, #0                         ; =0x0
Lloh1483:
	adrp	x8, _gBounds.3@PAGE
Lloh1484:
	ldr	d1, [x8, _gBounds.3@PAGEOFF]
	ldr	d0, [x20, _gBounds.2@PAGEOFF]
Lloh1485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.609@PAGE
Lloh1486:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Lloh1487:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.547@PAGE
Lloh1488:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.547@PAGEOFF]
Lloh1489:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.656@PAGE
Lloh1490:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.656@PAGEOFF]
	stp	x8, x9, [sp, #208]              ; 16-byte Folded Spill
	fmov	d9, #0.50000000
	fmul	d0, d0, d9
	stp	d0, d1, [sp, #192]              ; 16-byte Folded Spill
Lloh1491:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.658@PAGE
Lloh1492:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.658@PAGEOFF]
Lloh1493:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.660@PAGE
Lloh1494:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.660@PAGEOFF]
	stp	x8, x9, [sp, #176]              ; 16-byte Folded Spill
Lloh1495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.662@PAGE
Lloh1496:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.662@PAGEOFF]
Lloh1497:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.664@PAGE
Lloh1498:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.664@PAGEOFF]
	stp	x8, x9, [sp, #160]              ; 16-byte Folded Spill
Lloh1499:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1500:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Lloh1501:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh1502:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.447@PAGE
Lloh1503:
	adrp	x25, _gEnts@PAGE
Lloh1504:
	add	x25, x25, _gEnts@PAGEOFF
Lloh1505:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
	stp	x8, x10, [sp, #120]             ; 16-byte Folded Spill
	fmov	d14, #1.00000000
Lloh1506:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.447@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh1507:
	adrp	x8, lCPI28_7@PAGE
Lloh1508:
	adrp	x9, lCPI28_8@PAGE
Lloh1509:
	ldr	d0, [x8, lCPI28_7@PAGEOFF]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
Lloh1510:
	ldr	d0, [x9, lCPI28_8@PAGEOFF]
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
Lloh1511:
	adrp	x8, lCPI28_9@PAGE
Lloh1512:
	ldr	d13, [x8, lCPI28_9@PAGEOFF]
Lloh1513:
	adrp	x8, lCPI28_10@PAGE
Lloh1514:
	ldr	d10, [x8, lCPI28_10@PAGEOFF]
Lloh1515:
	adrp	x8, lCPI28_26@PAGE
Lloh1516:
	ldr	d12, [x8, lCPI28_26@PAGEOFF]
	fmov	d11, #-7.00000000
	str	x19, [sp, #136]                 ; 8-byte Folded Spill
LBB28_33:                               ; =>This Inner Loop Header: Depth=1
Lloh1517:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1518:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp1132:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1133:
; %bb.34:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	x21, x0
Lloh1519:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1520:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp1135:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1136:
; %bb.35:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	x22, x0
Lloh1521:
	adrp	x8, _gLayerNames@PAGE
Lloh1522:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp1138:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1139:
; %bb.36:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	x26, x0
Lloh1523:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1524:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Ltmp1141:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1142:
; %bb.37:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	x27, x0
Lloh1525:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1526:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Ltmp1144:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1145:
; %bb.38:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	x28, x0
	ldp	d0, d1, [x25]
	ldp	d2, d3, [x25, #16]
Ltmp1146:
	mov	x0, x21
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1147:
; %bb.39:                               ;   in Loop: Header=BB28_33 Depth=1
Lloh1527:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGE
Lloh1528:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.654@PAGEOFF]
Ltmp1149:
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1150:
; %bb.40:                               ;   in Loop: Header=BB28_33 Depth=1
Ltmp1151:
	mov	x19, x0
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	ldp	d0, d1, [sp, #192]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1152:
; %bb.41:                               ;   in Loop: Header=BB28_33 Depth=1
	ldp	d0, d1, [x25, #16]
	fmul	d0, d0, d9
	ldp	d2, d3, [x25]
	fadd	d0, d2, d0
	fadd	d1, d3, d1
Ltmp1153:
	mov	x0, x19
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1154:
; %bb.42:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp1155:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1156:
; %bb.43:                               ;   in Loop: Header=BB28_33 Depth=1
Ltmp1157:
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1158:
; %bb.44:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	w8, w23
	mov	w9, #52429                      ; =0xcccd
	movk	w9, #52428, lsl #16
	umull	x8, w8, w9
	lsr	x8, x8, #34
	add	w8, w8, w8, lsl #2
	neg	w8, w8
Lloh1529:
	adrp	x9, _gBounds.3@PAGE
Lloh1530:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	fcmp	d0, d14
	ldp	d3, d1, [sp, #144]              ; 16-byte Folded Reload
	fcsel	d0, d0, d1, gt
	ldr	d8, [x25, #8]
	fsub	d0, d0, d8
	add	w8, w23, w8
	ucvtf	d1, w8
	fmov	d2, #4.00000000
	fmadd	d0, d0, d3, d2
	fmov	d2, #2.00000000
	fmadd	d15, d1, d2, d0
	ldr	d0, [x25, #64]
	ucvtf	d1, w23
	fmadd	d0, d0, d13, d1
	bl	_sin
	fmov	d1, #1.50000000
	fmadd	d0, d0, d1, d15
	fcmp	d0, d14
	fcsel	d0, d14, d0, mi
	fcmp	d0, d10
	fcsel	d15, d10, d0, gt
	ldr	d0, [x25]
	fmov	d1, #-17.00000000
	fadd	d1, d8, d1
Ltmp1160:
	fmov	d3, #14.00000000
	mov	x0, x26
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	mov.16b	v2, v12
	bl	_objc_msgSend
Ltmp1161:
; %bb.45:                               ;   in Loop: Header=BB28_33 Depth=1
	fcvtzs	w24, d15
	ldr	w8, [x25, #80]
	cmp	w8, w24
	b.eq	LBB28_49
; %bb.46:                               ;   in Loop: Header=BB28_33 Depth=1
Lloh1531:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1532:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	add	x8, x23, #1
Ltmp1162:
	stp	x8, x24, [sp]
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
Lloh1533:
	adrp	x2, l__unnamed_cfstring_.667@PAGE
Lloh1534:
	add	x2, x2, l__unnamed_cfstring_.667@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1163:
; %bb.47:                               ;   in Loop: Header=BB28_33 Depth=1
Ltmp1164:
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1165:
; %bb.48:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	x0, x20
	bl	_objc_release
	str	w24, [x25, #80]
LBB28_49:                               ;   in Loop: Header=BB28_33 Depth=1
	ldp	d0, d1, [x25]
	fadd	d1, d1, d11
	ldr	d2, [x25, #16]
Ltmp1166:
	fmov	d3, #4.00000000
	mov	x0, x27
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1167:
; %bb.50:                               ;   in Loop: Header=BB28_33 Depth=1
	ldp	d0, d1, [x25]
	fadd	d1, d1, d11
	ldr	d2, [x25, #16]
	ldr	d3, [x25, #48]
	fmul	d2, d2, d3
Ltmp1168:
	fmov	d3, #4.00000000
	mov	x0, x28
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1169:
; %bb.51:                               ;   in Loop: Header=BB28_33 Depth=1
	ldr	d0, [x25, #48]
	fmov	d1, #0.25000000
	fcmp	d0, d1
	cset	w8, gt
	fcmp	d0, d9
	mov	w9, #2                          ; =0x2
	csel	w8, w9, w8, gt
	ldr	w9, [x25, #76]
	cmp	w8, w9
	b.eq	LBB28_53
; %bb.52:                               ;   in Loop: Header=BB28_33 Depth=1
	str	w8, [x25, #76]
	fcmp	d0, d1
Lloh1535:
	adrp	x8, _gHpMidColor@PAGE
Lloh1536:
	add	x8, x8, _gHpMidColor@PAGEOFF
Lloh1537:
	adrp	x9, _gHpBadColor@PAGE
Lloh1538:
	add	x9, x9, _gHpBadColor@PAGEOFF
	csel	x8, x8, x9, gt
	fcmp	d0, d9
Lloh1539:
	adrp	x9, _gHpGoodColor@PAGE
Lloh1540:
	add	x9, x9, _gHpGoodColor@PAGEOFF
	csel	x8, x9, x8, gt
	ldr	x2, [x8]
Ltmp1171:
	mov	x0, x28
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1172:
LBB28_53:                               ;   in Loop: Header=BB28_33 Depth=1
	mov	x0, x19
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	add	x23, x23, #1
Lloh1541:
	adrp	x8, _gEntities@PAGE
Lloh1542:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	add	x25, x25, #88
	cmp	x23, x8
	ldr	x19, [sp, #136]                 ; 8-byte Folded Reload
	b.lt	LBB28_33
LBB28_54:
	movi.2d	v10, #0000000000000000
	movi.2d	v11, #0000000000000000
	movi.2d	v8, #0000000000000000
	movi.2d	v12, #0000000000000000
	b	LBB28_108
LBB28_55:
Lloh1543:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1544:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	mov	x0, x21
	mov	x1, x28
	bl	_objc_msgSend
	cbz	w0, LBB28_90
; %bb.56:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	ldr	d9, [x20, _gBounds.2@PAGEOFF]
	movi.2d	v12, #0000000000000000
	fmov	d0, #1.00000000
	fcmp	d9, d0
	b.mi	LBB28_106
; %bb.57:
Lloh1545:
	adrp	x8, _gBounds.3@PAGE
Lloh1546:
	ldr	d11, [x8, _gBounds.3@PAGEOFF]
	fcmp	d11, d0
	b.mi	LBB28_106
; %bb.58:
Lloh1547:
	adrp	x8, _gImageScale@PAGE
Lloh1548:
	ldr	d2, [x8, _gImageScale@PAGEOFF]
	mov.16b	v0, v9
	mov.16b	v1, v11
	mov	w0, #0                          ; =0x0
	bl	_UIGraphicsBeginImageContextWithOptions
	bl	_UIGraphicsGetCurrentContext
	cbz	x0, LBB28_105
; %bb.59:
	mov	x22, x0
	str	d8, [sp, #136]                  ; 8-byte Folded Spill
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetShouldAntialias
	mov	x0, x22
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetAllowsAntialiasing
Lloh1549:
	adrp	x8, _gEntities@PAGE
Lloh1550:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	adrp	x19, lCPI28_22@PAGE
	cmp	w8, #1
	b.lt	LBB28_80
; %bb.60:
	mov	x20, #0                         ; =0x0
	fmov	d0, #0.50000000
Lloh1551:
	adrp	x26, _gEnts@PAGE
Lloh1552:
	add	x26, x26, _gEnts@PAGEOFF
	fmul	d0, d9, d0
	str	d0, [sp, #208]                  ; 8-byte Folded Spill
Lloh1553:
	adrp	x8, lCPI28_14@PAGE
Lloh1554:
	ldr	d0, [x8, lCPI28_14@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
Lloh1555:
	adrp	x27, _kEspPalette@PAGE
Lloh1556:
	add	x27, x27, _kEspPalette@PAGEOFF
Lloh1557:
	adrp	x8, lCPI28_15@PAGE
Lloh1558:
	ldr	d0, [x8, lCPI28_15@PAGEOFF]
	str	d0, [sp, #200]                  ; 8-byte Folded Spill
Lloh1559:
	adrp	x8, lCPI28_20@PAGE
Lloh1560:
	ldr	d0, [x8, lCPI28_20@PAGEOFF]
	str	d0, [sp, #192]                  ; 8-byte Folded Spill
	mov	w28, #24                        ; =0x18
	fmov	d15, #1.00000000
	fmov	d10, #-7.00000000
Lloh1561:
	adrp	x8, lCPI28_21@PAGE
Lloh1562:
	ldr	d0, [x8, lCPI28_21@PAGEOFF]
	str	d0, [sp, #184]                  ; 8-byte Folded Spill
	ldr	d0, [x19, lCPI28_22@PAGEOFF]
	str	d0, [sp, #176]                  ; 8-byte Folded Spill
Lloh1563:
	adrp	x8, lCPI28_7@PAGE
Lloh1564:
	ldr	d9, [x8, lCPI28_7@PAGEOFF]
Lloh1565:
	adrp	x8, lCPI28_8@PAGE
Lloh1566:
	ldr	d8, [x8, lCPI28_8@PAGEOFF]
Lloh1567:
	adrp	x8, lCPI28_9@PAGE
Lloh1568:
	ldr	d12, [x8, lCPI28_9@PAGEOFF]
Lloh1569:
	adrp	x8, lCPI28_10@PAGE
Lloh1570:
	ldr	d13, [x8, lCPI28_10@PAGEOFF]
Lloh1571:
	adrp	x8, lCPI28_18@PAGE
Lloh1572:
	ldr	d0, [x8, lCPI28_18@PAGEOFF]
	str	d0, [sp, #168]                  ; 8-byte Folded Spill
Lloh1573:
	adrp	x8, lCPI28_19@PAGE
Lloh1574:
	ldr	d0, [x8, lCPI28_19@PAGEOFF]
	str	d0, [sp, #160]                  ; 8-byte Folded Spill
Lloh1575:
	adrp	x8, lCPI28_16@PAGE
Lloh1576:
	ldr	d0, [x8, lCPI28_16@PAGEOFF]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
Lloh1577:
	adrp	x8, lCPI28_17@PAGE
Lloh1578:
	ldr	d0, [x8, lCPI28_17@PAGEOFF]
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
Lloh1579:
	adrp	x19, l_.str.671@PAGE
Lloh1580:
	add	x19, x19, l_.str.671@PAGEOFF
LBB28_61:                               ; =>This Inner Loop Header: Depth=1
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
Ltmp1048:
	fmov	d0, #1.00000000
	fmov	d1, #1.00000000
	fmov	d2, #1.00000000
	mov	x0, x22
	ldr	d3, [sp, #216]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBStrokeColor
Ltmp1049:
; %bb.62:                               ;   in Loop: Header=BB28_61 Depth=1
Ltmp1050:
	fmov	d0, #1.00000000
	mov	x0, x22
	bl	_CGContextSetLineWidth
Ltmp1051:
; %bb.63:                               ;   in Loop: Header=BB28_61 Depth=1
Ltmp1052:
	mov	x0, x22
	ldr	d0, [sp, #208]                  ; 8-byte Folded Reload
	mov.16b	v1, v11
	bl	_CGContextMoveToPoint
Ltmp1053:
; %bb.64:                               ;   in Loop: Header=BB28_61 Depth=1
	ldr	d0, [x26]
	mov	x21, x26
	ldr	d1, [x21, #16]!
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fadd	d0, d0, d1
	mov	x23, x26
	ldr	d1, [x23, #8]!
	mov	x24, x26
	ldr	d2, [x24, #24]!
	fadd	d1, d1, d2
Ltmp1054:
	mov	x0, x22
	bl	_CGContextAddLineToPoint
Ltmp1055:
; %bb.65:                               ;   in Loop: Header=BB28_61 Depth=1
Ltmp1056:
	mov	x0, x22
	bl	_CGContextStrokePath
Ltmp1057:
; %bb.66:                               ;   in Loop: Header=BB28_61 Depth=1
	ldp	d0, d1, [x25]
	ldr	d2, [x25, #16]
Ltmp1058:
	fmov	d3, #1.00000000
	mov	x0, x22
	bl	_CGContextSetRGBStrokeColor
Ltmp1059:
; %bb.67:                               ;   in Loop: Header=BB28_61 Depth=1
Ltmp1060:
	fmov	d0, #1.50000000
	mov	x0, x22
	bl	_CGContextSetLineWidth
Ltmp1061:
; %bb.68:                               ;   in Loop: Header=BB28_61 Depth=1
	ldr	d0, [x26]
	ldr	d1, [x23]
	ldr	d2, [x21]
	ldr	d3, [x24]
Ltmp1062:
	mov	x0, x22
	bl	_CGContextStrokeRect
Ltmp1063:
; %bb.69:                               ;   in Loop: Header=BB28_61 Depth=1
Ltmp1064:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	mov	x0, x22
	ldr	d3, [sp, #200]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp1065:
; %bb.70:                               ;   in Loop: Header=BB28_61 Depth=1
	ldr	d0, [x26]
	ldr	d1, [x23]
	fadd	d1, d1, d10
	ldr	d2, [x21]
Ltmp1066:
	fmov	d3, #4.00000000
	mov	x0, x22
	bl	_CGContextFillRect
Ltmp1067:
; %bb.71:                               ;   in Loop: Header=BB28_61 Depth=1
	ldr	d0, [x26, #48]
	fcmp	d0, #0.0
	movi.2d	v1, #0000000000000000
	fcsel	d0, d1, d0, mi
	fcmp	d0, d15
	fcsel	d14, d15, d0, gt
	fmov	d0, #0.50000000
	fcmp	d14, d0
	b.le	LBB28_73
; %bb.72:                               ;   in Loop: Header=BB28_61 Depth=1
Ltmp1072:
	fmov	d3, #1.00000000
	mov	x0, x22
	ldp	d1, d0, [sp, #184]              ; 16-byte Folded Reload
	ldr	d2, [sp, #176]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp1073:
	b	LBB28_76
LBB28_73:                               ;   in Loop: Header=BB28_61 Depth=1
	fmov	d0, #0.25000000
	fcmp	d14, d0
	b.le	LBB28_75
; %bb.74:                               ;   in Loop: Header=BB28_61 Depth=1
Ltmp1070:
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	mov	x0, x22
	ldp	d2, d1, [sp, #160]              ; 16-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp1071:
	b	LBB28_76
LBB28_75:                               ;   in Loop: Header=BB28_61 Depth=1
Ltmp1068:
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	mov	x0, x22
	ldp	d2, d1, [sp, #144]              ; 16-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp1069:
LBB28_76:                               ;   in Loop: Header=BB28_61 Depth=1
	ldr	d0, [x26]
	mov	x21, x26
	ldr	d1, [x21, #8]!
	fadd	d1, d1, d10
	ldr	d2, [x26, #16]
	fmul	d2, d14, d2
Ltmp1074:
	fmov	d3, #4.00000000
	mov	x0, x22
	bl	_CGContextFillRect
Ltmp1075:
; %bb.77:                               ;   in Loop: Header=BB28_61 Depth=1
	mov	w8, w20
	mov	w9, #52429                      ; =0xcccd
	movk	w9, #52428, lsl #16
	umull	x8, w8, w9
	lsr	x8, x8, #34
	add	w8, w8, w8, lsl #2
	neg	w8, w8
	add	x23, x20, #1
Lloh1581:
	adrp	x9, _gBounds.3@PAGE
Lloh1582:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	fcmp	d0, d15
	fcsel	d0, d0, d9, gt
	ldr	d1, [x21]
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
	ldr	d1, [x21]
	fmov	d2, #-21.00000000
	fadd	d1, d1, d2
Ltmp1076:
	fmov	d2, #11.00000000
	add	x1, sp, #224
	mov	x0, x22
	bl	_esp_text_ct
Ltmp1077:
; %bb.78:                               ;   in Loop: Header=BB28_61 Depth=1
Lloh1583:
	adrp	x8, _gEntities@PAGE
Lloh1584:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	mov	x20, x23
	cmp	x23, x8
	b.lt	LBB28_61
; %bb.79:
                                        ; kill: def $w8 killed $w8 killed $x8 def $x8
	adrp	x19, lCPI28_22@PAGE
LBB28_80:
	adrp	x9, _gShowStats@PAGE
	ldrb	w9, [x9, _gShowStats@PAGEOFF]
	tbz	w9, #0, LBB28_84
; %bb.81:
Lloh1585:
	adrp	x9, _gFPS@PAGE
Lloh1586:
	ldr	d0, [x9, _gFPS@PAGEOFF]
Lloh1587:
	adrp	x9, _gDrawMs@PAGE
Lloh1588:
	ldr	d1, [x9, _gDrawMs@PAGEOFF]
	str	x8, [sp, #16]
	stp	d0, d1, [sp]
Lloh1589:
	adrp	x2, l_.str.672@PAGE
Lloh1590:
	add	x2, x2, l_.str.672@PAGEOFF
	add	x0, sp, #224
	mov	w1, #160                        ; =0xa0
	bl	_snprintf
Ltmp1078:
	ldr	d3, [x19, lCPI28_22@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	mov	x0, x22
	bl	_CGContextSetRGBFillColor
Ltmp1079:
; %bb.82:
Ltmp1080:
	mov	x8, #4633922541587529728        ; =0x404f000000000000
	fmov	d1, x8
Lloh1591:
	adrp	x8, lCPI28_23@PAGE
Lloh1592:
	ldr	d2, [x8, lCPI28_23@PAGEOFF]
	fmov	d0, #8.00000000
	fmov	d3, #20.00000000
	mov	x0, x22
	bl	_CGContextFillRect
Ltmp1081:
; %bb.83:
Ltmp1082:
Lloh1593:
	adrp	x8, lCPI28_24@PAGE
Lloh1594:
	ldr	d1, [x8, lCPI28_24@PAGEOFF]
	fmov	d0, #12.00000000
	fmov	d2, #12.00000000
	add	x1, sp, #224
	mov	x0, x22
	bl	_esp_text_ct
Ltmp1083:
LBB28_84:
Ltmp1084:
	bl	_UIGraphicsGetImageFromCurrentImageContext
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1085:
; %bb.85:
Ltmp1086:
	mov	x19, x0
	bl	_UIGraphicsEndImageContext
Ltmp1087:
; %bb.86:
Ltmp1088:
	bl	_CACurrentMediaTime
Ltmp1089:
; %bb.87:
	mov.16b	v9, v0
	cbz	x19, LBB28_152
; %bb.88:
Ltmp1090:
	mov	x0, x19
	bl	_rl_UIImagePNGRepresentation
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1091:
; %bb.89:
	mov	x20, x0
	b	LBB28_153
LBB28_90:
Lloh1595:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1596:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x0, x21
	mov	x1, x28
	bl	_objc_msgSend
	movi.2d	v12, #0000000000000000
	cbz	w0, LBB28_106
; %bb.91:
	adrp	x24, _gCanvasWebView@PAGE
	ldr	x8, [x24, _gCanvasWebView@PAGEOFF]
	cbz	x8, LBB28_106
; %bb.92:
	bl	_CACurrentMediaTime
	adrp	x20, _gCanvasReady@PAGE
	ldrb	w8, [x20, _gCanvasReady@PAGEOFF]
	tbnz	w8, #0, LBB28_97
; %bb.93:
	mov.16b	v9, v0
	adrp	x8, _gLastTitlePoll@PAGE
	ldr	d0, [x8, _gLastTitlePoll@PAGEOFF]
	fsub	d0, d9, d0
Lloh1597:
	adrp	x9, lCPI28_6@PAGE
Lloh1598:
	ldr	d1, [x9, lCPI28_6@PAGEOFF]
	fcmp	d0, d1
	b.lt	LBB28_95
; %bb.94:
	str	d9, [x8, _gLastTitlePoll@PAGEOFF]
	bl	_esp_canvas_poll_title
LBB28_95:
Lloh1599:
	adrp	x8, _gCanvasStartTime@PAGE
Lloh1600:
	ldr	d0, [x8, _gCanvasStartTime@PAGEOFF]
	fsub	d0, d9, d0
	fmov	d1, #1.50000000
	fcmp	d0, d1
	b.lt	LBB28_106
; %bb.96:
	mov	w8, #1                          ; =0x1
	strb	w8, [x20, _gCanvasReady@PAGEOFF]
	ldrb	w8, [x19, _gCanvasTitleSeen@PAGEOFF]
Lloh1601:
	adrp	x9, l__unnamed_cfstring_.693@PAGE
Lloh1602:
	add	x9, x9, l__unnamed_cfstring_.693@PAGEOFF
Lloh1603:
	adrp	x10, l__unnamed_cfstring_.690@PAGE
Lloh1604:
	add	x10, x10, l__unnamed_cfstring_.690@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh1605:
	adrp	x0, l__unnamed_cfstring_.687@PAGE
Lloh1606:
	add	x0, x0, l__unnamed_cfstring_.687@PAGEOFF
	bl	_rl_log
LBB28_97:
Lloh1607:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.694@PAGE
Lloh1608:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.694@PAGEOFF]
Lloh1609:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.699@PAGE
Lloh1610:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.699@PAGEOFF]
Lloh1611:
	adrp	x2, l__unnamed_cfstring_.697@PAGE
Lloh1612:
	add	x2, x2, l__unnamed_cfstring_.697@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1613:
	adrp	x8, _gEntities@PAGE
Lloh1614:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Lloh1615:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.704@PAGE
Lloh1616:
	ldr	x20, [x9, _OBJC_SELECTOR_REFERENCES_.704@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB28_102
; %bb.98:
	mov	x25, #0                         ; =0x0
Lloh1617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.709@PAGE
Lloh1618:
	adrp	x26, _gEnts@PAGE
Lloh1619:
	add	x26, x26, _gEnts@PAGEOFF
Lloh1620:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.709@PAGEOFF]
	mov	w27, #52429                     ; =0xcccd
	movk	w27, #52428, lsl #16
	fmov	d8, #1.00000000
Lloh1621:
	adrp	x8, lCPI28_7@PAGE
Lloh1622:
	ldr	d0, [x8, lCPI28_7@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
Lloh1623:
	adrp	x8, lCPI28_8@PAGE
Lloh1624:
	ldr	d0, [x8, lCPI28_8@PAGEOFF]
	str	d0, [sp, #208]                  ; 8-byte Folded Spill
Lloh1625:
	adrp	x8, lCPI28_9@PAGE
Lloh1626:
	ldr	d13, [x8, lCPI28_9@PAGEOFF]
Lloh1627:
	adrp	x8, lCPI28_10@PAGE
Lloh1628:
	ldr	d15, [x8, lCPI28_10@PAGEOFF]
Lloh1629:
	adrp	x22, l__unnamed_cfstring_.707@PAGE
Lloh1630:
	add	x22, x22, l__unnamed_cfstring_.707@PAGEOFF
Lloh1631:
	adrp	x23, l__unnamed_cfstring_.702@PAGE
Lloh1632:
	add	x23, x23, l__unnamed_cfstring_.702@PAGEOFF
LBB28_99:                               ; =>This Inner Loop Header: Depth=1
	cbz	x25, LBB28_101
; %bb.100:                              ;   in Loop: Header=BB28_99 Depth=1
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
LBB28_101:                              ;   in Loop: Header=BB28_99 Depth=1
	mov	w8, w25
	umull	x8, w8, w27
	lsr	x8, x8, #34
	add	w8, w8, w8, lsl #2
	neg	w8, w8
	ldp	d11, d12, [x26]
	ldp	d14, d9, [x26, #16]
Lloh1633:
	adrp	x9, _gBounds.3@PAGE
Lloh1634:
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
Lloh1635:
	adrp	x8, _gEntities@PAGE
Lloh1636:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	add	x26, x26, #88
	cmp	x25, x8
	b.lt	LBB28_99
LBB28_102:
Lloh1637:
	adrp	x2, l__unnamed_cfstring_.712@PAGE
Lloh1638:
	add	x2, x2, l__unnamed_cfstring_.712@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh1639:
	adrp	x8, _gTargetFPS@PAGE
Lloh1640:
	ldr	w8, [x8, _gTargetFPS@PAGEOFF]
	cmp	w8, #0
	mov	w9, #60                         ; =0x3c
	csel	w8, w8, w9, gt
	scvtf	d0, w8
Lloh1641:
	adrp	x8, lCPI28_11@PAGE
Lloh1642:
	ldr	d8, [x8, lCPI28_11@PAGEOFF]
	fdiv	d0, d8, d0
	adrp	x23, _gSendEwmaMs@PAGE
	ldr	d1, [x23, _gSendEwmaMs@PAGEOFF]
	fmov	d2, #0.50000000
	fmul	d0, d0, d2
	fcmp	d1, d0
	b.gt	LBB28_104
; %bb.103:
Lloh1643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh1644:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #16, lsl #12                ; =65536
	b.ls	LBB28_164
LBB28_104:
	adrp	x8, _gDroppedSends@PAGE
	ldr	x9, [x8, _gDroppedSends@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDroppedSends@PAGEOFF]
	movi.2d	v8, #0000000000000000
	movi.2d	v12, #0000000000000000
	b	LBB28_166
LBB28_105:
	bl	_UIGraphicsEndImageContext
LBB28_106:
	movi.2d	v10, #0000000000000000
	movi.2d	v11, #0000000000000000
LBB28_107:
	movi.2d	v8, #0000000000000000
LBB28_108:
Ltmp1179:
	bl	_CACurrentMediaTime
Ltmp1180:
; %bb.109:
Ltmp1181:
	mov.16b	v9, v0
Lloh1645:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1646:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	ldp	x1, x0, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1182:
; %bb.110:
	cbz	w0, LBB28_112
; %bb.111:
	fadd	d0, d12, d10
	fadd	d0, d0, d11
	b	LBB28_116
LBB28_112:
Ltmp1183:
Lloh1647:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1648:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	ldp	x1, x0, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1184:
; %bb.113:
	cbz	w0, LBB28_115
; %bb.114:
Lloh1649:
	adrp	x8, _gJsDrawMs@PAGE
Lloh1650:
	ldr	d0, [x8, _gJsDrawMs@PAGEOFF]
	fcmp	d0, #0.0
	fcsel	d0, d0, d8, gt
	b	LBB28_116
LBB28_115:
	ldr	d0, [sp, #72]                   ; 8-byte Folded Reload
	fsub	d0, d9, d0
Lloh1651:
	adrp	x8, lCPI28_11@PAGE
Lloh1652:
	ldr	d1, [x8, lCPI28_11@PAGEOFF]
	fmul	d0, d0, d1
LBB28_116:
	adrp	x24, _gStatFrames@PAGE
	ldr	d1, [x24, _gStatFrames@PAGEOFF]
	fmov	d2, #1.00000000
	fadd	d1, d1, d2
	str	d1, [x24, _gStatFrames@PAGEOFF]
	adrp	x25, _gStatDrawSum@PAGE
	ldr	d1, [x25, _gStatDrawSum@PAGEOFF]
	fadd	d0, d0, d1
	str	d0, [x25, _gStatDrawSum@PAGEOFF]
	adrp	x26, _gStatRenderSum@PAGE
	ldr	d0, [x26, _gStatRenderSum@PAGEOFF]
	fadd	d0, d12, d0
	str	d0, [x26, _gStatRenderSum@PAGEOFF]
	adrp	x27, _gStatEncodeSum@PAGE
	ldr	d0, [x27, _gStatEncodeSum@PAGEOFF]
	fadd	d0, d10, d0
	str	d0, [x27, _gStatEncodeSum@PAGEOFF]
	adrp	x28, _gStatXferSum@PAGE
	ldr	d0, [x28, _gStatXferSum@PAGEOFF]
	fadd	d0, d11, d0
	str	d0, [x28, _gStatXferSum@PAGEOFF]
	adrp	x20, _gStatSendSum@PAGE
	ldr	d0, [x20, _gStatSendSum@PAGEOFF]
	fadd	d0, d8, d0
	str	d0, [x20, _gStatSendSum@PAGEOFF]
Lloh1653:
	adrp	x8, _gFrames@PAGE
	ldr	x9, [x8, _gFrames@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFrames@PAGEOFF]
Lloh1654:
	adrp	x8, _gStatStart@PAGE
Lloh1655:
	ldr	d0, [x8, _gStatStart@PAGEOFF]
	ldr	d1, [sp, #88]                   ; 8-byte Folded Reload
	fsub	d8, d1, d0
	fcmp	d8, d2
	b.lt	LBB28_148
; %bb.117:
Ltmp1185:
	bl	_jinsb_phys_footprint_mb
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp1186:
; %bb.118:
	adrp	x8, _gFootprintMB@PAGE
	str	w0, [x8, _gFootprintMB@PAGEOFF]
	cmp	w0, #1025
	b.lt	LBB28_121
; %bb.119:
Ltmp1220:
	mov	w8, #1024                       ; =0x400
	stp	x0, x8, [sp]
Lloh1656:
	adrp	x0, l__unnamed_cfstring_.632@PAGE
Lloh1657:
	add	x0, x0, l__unnamed_cfstring_.632@PAGEOFF
	bl	_rl_log
Ltmp1221:
; %bb.120:
Ltmp1222:
	bl	_esp_stop_internal
Ltmp1223:
	b	LBB28_148
LBB28_121:
	ldr	d0, [x24, _gStatFrames@PAGEOFF]
	fdiv	d0, d0, d8
	fcmp	d0, #0.0
Lloh1658:
	adrp	x8, lCPI28_27@PAGE
Lloh1659:
	ldr	d1, [x8, lCPI28_27@PAGEOFF]
	fcsel	d8, d0, d1, hi
Ltmp1187:
Lloh1660:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1661:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	ldp	x1, x0, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp1188:
; %bb.122:
	cbz	w0, LBB28_126
; %bb.123:
Ltmp1189:
	bl	_esp_canvas_poll_title
Ltmp1190:
; %bb.124:
Lloh1662:
	adrp	x8, _gJsFps@PAGE
Lloh1663:
	ldr	d0, [x8, _gJsFps@PAGEOFF]
	fcmp	d0, #0.0
	fcsel	d0, d0, d8, gt
Lloh1664:
	adrp	x8, _gJsN@PAGE
Lloh1665:
	ldr	w8, [x8, _gJsN@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB28_127
; %bb.125:
Lloh1666:
	adrp	x8, _gJsDrawMs@PAGE
Lloh1667:
	ldr	d2, [x8, _gJsDrawMs@PAGEOFF]
	ldr	d1, [x20, _gStatSendSum@PAGEOFF]
	ldr	d3, [x24, _gStatFrames@PAGEOFF]
	fdiv	d1, d1, d3
	b	LBB28_128
LBB28_126:
Lloh1668:
	adrp	x8, _gFPS@PAGE
	str	d8, [x8, _gFPS@PAGEOFF]
Lloh1669:
	adrp	x8, lCPI28_11@PAGE
Lloh1670:
	ldr	d0, [x8, lCPI28_11@PAGEOFF]
	fdiv	d0, d0, d8
Lloh1671:
	adrp	x8, _gFrameMs@PAGE
	str	d0, [x8, _gFrameMs@PAGEOFF]
	ldr	d0, [x25, _gStatDrawSum@PAGEOFF]
	ldr	d1, [x24, _gStatFrames@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1672:
	adrp	x8, _gDrawMs@PAGE
	str	d0, [x8, _gDrawMs@PAGEOFF]
Lloh1673:
	adrp	x8, _gLoopFps@PAGE
	str	d8, [x8, _gLoopFps@PAGEOFF]
	ldr	d0, [x26, _gStatRenderSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1674:
	adrp	x8, _gRenderMs@PAGE
	str	d0, [x8, _gRenderMs@PAGEOFF]
	ldr	d0, [x27, _gStatEncodeSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1675:
	adrp	x8, _gEncodeMs@PAGE
	str	d0, [x8, _gEncodeMs@PAGEOFF]
	ldr	d0, [x28, _gStatXferSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1676:
	adrp	x8, _gXferMs@PAGE
	str	d0, [x8, _gXferMs@PAGEOFF]
	ldr	d0, [x20, _gStatSendSum@PAGEOFF]
	fdiv	d1, d0, d1
	b	LBB28_129
LBB28_127:
	ldr	d1, [x20, _gStatSendSum@PAGEOFF]
	ldr	d2, [x24, _gStatFrames@PAGEOFF]
	fdiv	d1, d1, d2
	mov.16b	v2, v1
LBB28_128:
Lloh1677:
	adrp	x8, _gFPS@PAGE
	str	d0, [x8, _gFPS@PAGEOFF]
Lloh1678:
	adrp	x8, lCPI28_11@PAGE
Lloh1679:
	ldr	d3, [x8, lCPI28_11@PAGEOFF]
	fdiv	d0, d3, d0
Lloh1680:
	adrp	x8, _gFrameMs@PAGE
	str	d0, [x8, _gFrameMs@PAGEOFF]
Lloh1681:
	adrp	x8, _gDrawMs@PAGE
	str	d2, [x8, _gDrawMs@PAGEOFF]
Lloh1682:
	adrp	x8, _gLoopFps@PAGE
	str	d8, [x8, _gLoopFps@PAGEOFF]
LBB28_129:
	adrp	x19, _gSendMs@PAGE
	str	d1, [x19, _gSendMs@PAGEOFF]
Lloh1683:
	adrp	x8, _gMode@PAGE
Lloh1684:
	ldr	x0, [x8, _gMode@PAGEOFF]
Ltmp1191:
Lloh1685:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1686:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1192:
; %bb.130:
	cbz	w0, LBB28_143
; %bb.131:
Lloh1687:
	adrp	x8, _gLayerStatsLabel@PAGE
Lloh1688:
	ldr	x0, [x8, _gLayerStatsLabel@PAGEOFF]
	cbz	x0, LBB28_137
; %bb.132:
	adrp	x19, _gShowStats@PAGE
	ldrb	w8, [x19, _gShowStats@PAGEOFF]
Lloh1689:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.359@PAGE
Lloh1690:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.359@PAGEOFF]
	mov	w9, #1                          ; =0x1
Ltmp1199:
	bic	w2, w9, w8
	bl	_objc_msgSend
Ltmp1200:
; %bb.133:
	ldrb	w8, [x19, _gShowStats@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB28_137
; %bb.134:
Lloh1691:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1692:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1693:
	adrp	x8, _gFPS@PAGE
Lloh1694:
	ldr	d0, [x8, _gFPS@PAGEOFF]
Lloh1695:
	adrp	x8, _gDrawMs@PAGE
Lloh1696:
	ldr	d1, [x8, _gDrawMs@PAGEOFF]
Lloh1697:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1698:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Lloh1699:
	adrp	x8, _gEntities@PAGE
Lloh1700:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Ltmp1201:
	str	x8, [sp, #16]
	stp	d0, d1, [sp]
Lloh1701:
	adrp	x2, l__unnamed_cfstring_.749@PAGE
Lloh1702:
	add	x2, x2, l__unnamed_cfstring_.749@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1202:
; %bb.135:
	mov	x19, x0
Lloh1703:
	adrp	x8, _gLayerStatsLabel@PAGE
Lloh1704:
	ldr	x0, [x8, _gLayerStatsLabel@PAGEOFF]
Lloh1705:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh1706:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Ltmp1203:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1204:
; %bb.136:
Ltmp1206:
	mov	x0, x19
	bl	_objc_release
Ltmp1207:
LBB28_137:
Lloh1707:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1708:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Lloh1709:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.607@PAGE
Lloh1710:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.607@PAGEOFF]
Ltmp1208:
	mov	x1, x19
	bl	_objc_msgSend
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp1209:
; %bb.138:
Lloh1711:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1712:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp1210:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1211:
; %bb.139:
	mov	x21, x0
Lloh1713:
	adrp	x8, _gLayerNames@PAGE
Lloh1714:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp1212:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1213:
; %bb.140:
	mov	x22, x0
Lloh1715:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1716:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Ltmp1214:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1215:
; %bb.141:
	mov	x23, x0
Lloh1717:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1718:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Ltmp1216:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1217:
; %bb.142:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	add	x8, x21, x8
	add	x8, x8, x22
	add	x8, x8, x23
	add	x8, x8, x0
Lloh1719:
	adrp	x9, _gLayerStatsLabel@PAGE
Lloh1720:
	ldr	x9, [x9, _gLayerStatsLabel@PAGEOFF]
	cmp	x9, #0
	cinc	x8, x8, ne
Lloh1721:
	adrp	x9, _gFPS@PAGE
Lloh1722:
	ldr	d0, [x9, _gFPS@PAGEOFF]
Lloh1723:
	adrp	x9, _gFrameMs@PAGE
Lloh1724:
	ldr	d1, [x9, _gFrameMs@PAGEOFF]
Lloh1725:
	adrp	x9, _gDrawMs@PAGE
Lloh1726:
	ldr	d2, [x9, _gDrawMs@PAGEOFF]
Lloh1727:
	adrp	x9, _gEntities@PAGE
Lloh1728:
	ldr	w9, [x9, _gEntities@PAGEOFF]
	add	w10, w9, w9, lsl #2
	adrp	x11, _gShowStats@PAGE
	ldrb	w11, [x11, _gShowStats@PAGEOFF]
	add	w10, w10, w11
Ltmp1218:
	stp	x10, x8, [sp, #32]
	stp	d1, d2, [sp, #8]
	str	d0, [sp]
	str	x9, [sp, #24]
Lloh1729:
	adrp	x0, l__unnamed_cfstring_.635@PAGE
Lloh1730:
	add	x0, x0, l__unnamed_cfstring_.635@PAGEOFF
	bl	_rl_log
Ltmp1219:
	b	LBB28_147
LBB28_143:
Lloh1731:
	adrp	x8, _gMode@PAGE
Lloh1732:
	ldr	x0, [x8, _gMode@PAGEOFF]
Ltmp1193:
Lloh1733:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1734:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1194:
; %bb.144:
Lloh1735:
	adrp	x8, _gFPS@PAGE
Lloh1736:
	ldr	d0, [x8, _gFPS@PAGEOFF]
Lloh1737:
	adrp	x8, _gFrameMs@PAGE
Lloh1738:
	ldr	d1, [x8, _gFrameMs@PAGEOFF]
Lloh1739:
	adrp	x8, _gDrawMs@PAGE
Lloh1740:
	ldr	d2, [x8, _gDrawMs@PAGEOFF]
Lloh1741:
	adrp	x8, _gEntities@PAGE
Lloh1742:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	cbz	w0, LBB28_146
; %bb.145:
Lloh1743:
	adrp	x9, _gRenderMs@PAGE
Lloh1744:
	ldr	d3, [x9, _gRenderMs@PAGEOFF]
Lloh1745:
	adrp	x9, _gEncodeMs@PAGE
Lloh1746:
	ldr	d4, [x9, _gEncodeMs@PAGEOFF]
Lloh1747:
	adrp	x9, _gXferMs@PAGE
Lloh1748:
	ldr	d5, [x9, _gXferMs@PAGEOFF]
Lloh1749:
	adrp	x9, _gLastPNGBytes@PAGE
Lloh1750:
	ldr	x9, [x9, _gLastPNGBytes@PAGEOFF]
Lloh1751:
	adrp	x10, _gImageScale@PAGE
Lloh1752:
	ldr	d6, [x10, _gImageScale@PAGEOFF]
Ltmp1197:
	str	d6, [sp, #64]
	str	x9, [sp, #56]
	stp	d4, d5, [sp, #40]
	str	d3, [sp, #32]
	str	x8, [sp, #24]
	stp	d1, d2, [sp, #8]
Lloh1753:
	adrp	x0, l__unnamed_cfstring_.638@PAGE
Lloh1754:
	add	x0, x0, l__unnamed_cfstring_.638@PAGEOFF
	str	d0, [sp]
	bl	_rl_log
Ltmp1198:
	b	LBB28_147
LBB28_146:
Lloh1755:
	adrp	x9, _gLoopFps@PAGE
Lloh1756:
	ldr	d3, [x9, _gLoopFps@PAGEOFF]
Lloh1757:
	adrp	x9, _gJsFps@PAGE
Lloh1758:
	ldr	d4, [x9, _gJsFps@PAGEOFF]
Lloh1759:
	adrp	x9, _gJsDrawMs@PAGE
Lloh1760:
	ldr	d5, [x9, _gJsDrawMs@PAGEOFF]
	ldr	d6, [x19, _gSendMs@PAGEOFF]
Lloh1761:
	adrp	x9, _gDroppedSends@PAGE
Lloh1762:
	ldr	x9, [x9, _gDroppedSends@PAGEOFF]
Ltmp1195:
	str	x9, [sp, #64]
	stp	d5, d6, [sp, #48]
	stp	d3, d4, [sp, #32]
	str	x8, [sp, #24]
	stp	d1, d2, [sp, #8]
Lloh1763:
	adrp	x0, l__unnamed_cfstring_.641@PAGE
Lloh1764:
	add	x0, x0, l__unnamed_cfstring_.641@PAGEOFF
	str	d0, [sp]
	bl	_rl_log
Ltmp1196:
LBB28_147:
	ldr	d0, [sp, #88]                   ; 8-byte Folded Reload
	adrp	x8, _gStatStart@PAGE
	str	d0, [x8, _gStatStart@PAGEOFF]
	str	xzr, [x24, _gStatFrames@PAGEOFF]
	str	xzr, [x25, _gStatDrawSum@PAGEOFF]
	str	xzr, [x26, _gStatRenderSum@PAGEOFF]
	str	xzr, [x27, _gStatEncodeSum@PAGEOFF]
	str	xzr, [x28, _gStatXferSum@PAGEOFF]
	str	xzr, [x20, _gStatSendSum@PAGEOFF]
LBB28_148:
Ltmp1224:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1225:
; %bb.149:
Ltmp1226:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_autoreleasePoolPop
Ltmp1227:
LBB28_150:
	ldur	x8, [x29, #-160]
Lloh1765:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1766:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1767:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB28_188
; %bb.151:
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
LBB28_152:
	mov	x20, #0                         ; =0x0
LBB28_153:
Ltmp1092:
	bl	_CACurrentMediaTime
Ltmp1093:
; %bb.154:
	mov.16b	v10, v0
Lloh1768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh1769:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp1094:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1095:
; %bb.155:
Lloh1770:
	adrp	x8, lCPI28_11@PAGE
Lloh1771:
	ldr	d8, [x8, lCPI28_11@PAGEOFF]
	movi.2d	v11, #0000000000000000
	cbz	x0, LBB28_185
; %bb.156:
	adrp	x24, _gImageLayerRemote@PAGE
	ldr	x8, [x24, _gImageLayerRemote@PAGEOFF]
	cbz	x8, LBB28_185
; %bb.157:
Ltmp1096:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1097:
; %bb.158:
	adrp	x8, _gLastPNGBytes@PAGE
	str	x0, [x8, _gLastPNGBytes@PAGEOFF]
Ltmp1098:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1099:
; %bb.159:
	cmp	x0, #62, lsl #12                ; =253952
	b.ls	LBB28_167
; %bb.160:
	adrp	x9, _gImageScale@PAGE
	ldr	d0, [x9, _gImageScale@PAGEOFF]
Lloh1772:
	adrp	x8, lCPI28_25@PAGE
Lloh1773:
	ldr	d1, [x8, lCPI28_25@PAGEOFF]
	fcmp	d0, d1
Lloh1774:
	adrp	x8, _gImageTooBigWarned@PAGE
	b.le	LBB28_182
; %bb.161:
	fmov	d1, #0.75000000
	fmul	d0, d0, d1
	fmov	d1, #0.50000000
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
	str	d0, [x9, _gImageScale@PAGEOFF]
	ldrb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
	tbnz	w9, #0, LBB28_185
; %bb.162:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
Ltmp1124:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1125:
; %bb.163:
Lloh1775:
	adrp	x8, _gImageScale@PAGE
Lloh1776:
	ldr	d0, [x8, _gImageScale@PAGEOFF]
Ltmp1126:
	str	d0, [sp, #16]
	mov	w8, #253952                     ; =0x3e000
	stp	x0, x8, [sp]
Lloh1777:
	adrp	x0, l__unnamed_cfstring_.675@PAGE
Lloh1778:
	add	x0, x0, l__unnamed_cfstring_.675@PAGEOFF
	bl	_rl_log
Ltmp1127:
	b	LBB28_185
LBB28_164:
	bl	_CACurrentMediaTime
	mov.16b	v9, v0
	ldr	x0, [x24, _gCanvasWebView@PAGEOFF]
Lloh1779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.714@PAGE
Lloh1780:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.714@PAGEOFF]
Ltmp1038:
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	movi.2d	v12, #0000000000000000
	bl	_objc_msgSend
Ltmp1039:
LBB28_165:
	bl	_CACurrentMediaTime
	fsub	d0, d0, d9
	fmul	d8, d0, d8
	ldr	d0, [x23, _gSendEwmaMs@PAGEOFF]
Lloh1781:
	adrp	x8, lCPI28_12@PAGE
Lloh1782:
	ldr	d1, [x8, lCPI28_12@PAGEOFF]
	fmul	d1, d8, d1
Lloh1783:
	adrp	x8, lCPI28_13@PAGE
Lloh1784:
	ldr	d2, [x8, lCPI28_13@PAGEOFF]
	fmadd	d1, d0, d2, d1
	fcmp	d0, #0.0
	fcsel	d0, d1, d8, gt
	str	d0, [x23, _gSendEwmaMs@PAGEOFF]
LBB28_166:
	mov	x0, x19
	bl	_objc_release
	movi.2d	v10, #0000000000000000
	movi.2d	v11, #0000000000000000
	b	LBB28_108
LBB28_167:
Lloh1785:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh1786:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh1787:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh1788:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
Ltmp1100:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1101:
; %bb.168:
Ltmp1102:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_rl_export
Ltmp1103:
; %bb.169:
	mov	x22, x0
	cbz	x0, LBB28_178
; %bb.170:
	ldr	x8, [x24, _gImageLayerRemote@PAGEOFF]
	cbz	x8, LBB28_178
; %bb.171:
Ltmp1104:
Lloh1789:
	adrp	x0, l_.str.679@PAGE
Lloh1790:
	add	x0, x0, l_.str.679@PAGEOFF
	bl	_rl_class
Ltmp1105:
; %bb.172:
Ltmp1106:
	str	x22, [sp]
Lloh1791:
	adrp	x1, l_.str.680@PAGE
Lloh1792:
	add	x1, x1, l_.str.680@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m_retained
Ltmp1107:
; %bb.173:
	mov	x22, x0
	cbz	x0, LBB28_178
; %bb.174:
Ltmp1108:
Lloh1793:
	adrp	x1, l_.str.681@PAGE
Lloh1794:
	add	x1, x1, l_.str.681@PAGEOFF
	mov	x0, x22
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp1109:
; %bb.175:
	cbz	x0, LBB28_177
; %bb.176:
	ldr	x8, [x24, _gImageLayerRemote@PAGEOFF]
Ltmp1110:
	str	x0, [sp]
Lloh1795:
	adrp	x1, l_.str.406@PAGE
Lloh1796:
	add	x1, x1, l_.str.406@PAGEOFF
	mov	x0, x8
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1111:
LBB28_177:
Ltmp1112:
	mov	x0, x22
	bl	_rl_release_later
Ltmp1113:
LBB28_178:
Ltmp1114:
	mov	x0, x21
	bl	_rl_release_owned
Ltmp1115:
; %bb.179:
Ltmp1116:
	bl	_CACurrentMediaTime
Ltmp1117:
; %bb.180:
Ltmp1118:
	mov.16b	v11, v0
	mov	x0, x21
	bl	_objc_release
Ltmp1119:
; %bb.181:
	fsub	d0, d11, d10
	fmul	d11, d0, d8
	b	LBB28_185
LBB28_182:
	ldrb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
	tbnz	w9, #0, LBB28_185
; %bb.183:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
Ltmp1120:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1121:
; %bb.184:
Lloh1797:
	adrp	x8, _gImageScale@PAGE
Lloh1798:
	ldr	d0, [x8, _gImageScale@PAGEOFF]
Ltmp1122:
	str	d0, [sp, #8]
	str	x0, [sp]
Lloh1799:
	adrp	x0, l__unnamed_cfstring_.678@PAGE
Lloh1800:
	add	x0, x0, l__unnamed_cfstring_.678@PAGEOFF
	bl	_rl_log
Ltmp1123:
LBB28_185:
Ltmp1128:
	mov	x0, x20
	bl	_objc_release
Ltmp1129:
; %bb.186:
Ltmp1130:
	mov	x0, x19
	bl	_objc_release
Ltmp1131:
; %bb.187:
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	fsub	d0, d9, d0
	fmul	d12, d0, d8
	fsub	d0, d10, d9
	fmul	d10, d0, d8
	b	LBB28_107
LBB28_188:
	bl	___stack_chk_fail
LBB28_189:
Ltmp1040:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB28_206
; %bb.190:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x22, _gCanvasError@PAGE
	ldr	x0, [x22, _gCanvasError@PAGEOFF]
Ltmp1041:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp1042:
; %bb.191:
	cbnz	x0, LBB28_194
; %bb.192:
Lloh1801:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1802:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1803:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh1804:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
Ltmp1043:
	str	x20, [sp]
Lloh1805:
	adrp	x2, l__unnamed_cfstring_.717@PAGE
Lloh1806:
	add	x2, x2, l__unnamed_cfstring_.717@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1044:
; %bb.193:
	ldr	x8, [x22, _gCanvasError@PAGEOFF]
	str	x0, [x22, _gCanvasError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x22, _gCanvasError@PAGEOFF]
Ltmp1045:
	str	x8, [sp]
Lloh1807:
	adrp	x0, l__unnamed_cfstring_.720@PAGE
Lloh1808:
	add	x0, x0, l__unnamed_cfstring_.720@PAGEOFF
	bl	_rl_log
Ltmp1046:
LBB28_194:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	movi.2d	v12, #0000000000000000
	b	LBB28_165
LBB28_195:
Ltmp1047:
	b	LBB28_214
LBB28_196:
Ltmp1205:
	mov	x22, x0
	cbz	w1, LBB28_206
; %bb.197:
	cmp	w1, #1
	b.ne	LBB28_206
; %bb.198:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB28_137
LBB28_199:
Ltmp1173:
	b	LBB28_209
LBB28_200:
Ltmp1134:
	b	LBB28_209
LBB28_201:
Ltmp1137:
	b	LBB28_209
LBB28_202:
Ltmp1140:
	b	LBB28_209
LBB28_203:
Ltmp1143:
	b	LBB28_209
LBB28_204:
Ltmp1148:
	b	LBB28_209
LBB28_205:
Ltmp1228:
	mov	x22, x0
LBB28_206:
	mov	x0, x22
	bl	__Unwind_Resume
LBB28_207:
Ltmp1170:
	b	LBB28_209
LBB28_208:
Ltmp1159:
LBB28_209:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB28_206
; %bb.210:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1809:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1810:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Ltmp1174:
	str	x19, [sp]
Lloh1811:
	adrp	x2, l__unnamed_cfstring_.670@PAGE
Lloh1812:
	add	x2, x2, l__unnamed_cfstring_.670@PAGEOFF
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1175:
; %bb.211:
Ltmp1176:
	mov	x20, x0
	bl	_esp_set_error
Ltmp1177:
; %bb.212:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB28_54
LBB28_213:
Ltmp1178:
LBB28_214:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB28_206
	.loh AdrpLdrGotLdr	Lloh1424, Lloh1425, Lloh1426
	.loh AdrpAdd	Lloh1431, Lloh1432
	.loh AdrpLdr	Lloh1429, Lloh1430
	.loh AdrpAdrp	Lloh1427, Lloh1429
	.loh AdrpLdr	Lloh1427, Lloh1428
	.loh AdrpLdr	Lloh1433, Lloh1434
	.loh AdrpAdd	Lloh1439, Lloh1440
	.loh AdrpAdd	Lloh1437, Lloh1438
	.loh AdrpAdd	Lloh1435, Lloh1436
	.loh AdrpAdd	Lloh1443, Lloh1444
	.loh AdrpLdr	Lloh1441, Lloh1442
	.loh AdrpAdd	Lloh1445, Lloh1446
	.loh AdrpAdd	Lloh1447, Lloh1448
	.loh AdrpLdr	Lloh1450, Lloh1451
	.loh AdrpAdrp	Lloh1449, Lloh1450
	.loh AdrpLdr	Lloh1452, Lloh1453
	.loh AdrpLdr	Lloh1457, Lloh1458
	.loh AdrpAdrp	Lloh1456, Lloh1457
	.loh AdrpAdrp	Lloh1454, Lloh1456
	.loh AdrpLdr	Lloh1454, Lloh1455
	.loh AdrpLdr	Lloh1471, Lloh1472
	.loh AdrpAdrp	Lloh1469, Lloh1471
	.loh AdrpLdr	Lloh1469, Lloh1470
	.loh AdrpAdrp	Lloh1467, Lloh1469
	.loh AdrpLdr	Lloh1467, Lloh1468
	.loh AdrpAdrp	Lloh1465, Lloh1467
	.loh AdrpLdr	Lloh1465, Lloh1466
	.loh AdrpAdd	Lloh1463, Lloh1464
	.loh AdrpAdrp	Lloh1461, Lloh1465
	.loh AdrpLdr	Lloh1461, Lloh1462
	.loh AdrpAdrp	Lloh1459, Lloh1461
	.loh AdrpLdr	Lloh1459, Lloh1460
	.loh AdrpAdd	Lloh1477, Lloh1478
	.loh AdrpAdd	Lloh1475, Lloh1476
	.loh AdrpLdr	Lloh1473, Lloh1474
	.loh AdrpLdr	Lloh1479, Lloh1480
	.loh AdrpLdr	Lloh1481, Lloh1482
	.loh AdrpLdr	Lloh1515, Lloh1516
	.loh AdrpAdrp	Lloh1513, Lloh1515
	.loh AdrpLdr	Lloh1513, Lloh1514
	.loh AdrpAdrp	Lloh1511, Lloh1513
	.loh AdrpLdr	Lloh1511, Lloh1512
	.loh AdrpLdr	Lloh1508, Lloh1510
	.loh AdrpAdrp	Lloh1507, Lloh1511
	.loh AdrpLdr	Lloh1507, Lloh1509
	.loh AdrpAdd	Lloh1503, Lloh1504
	.loh AdrpAdrp	Lloh1502, Lloh1508
	.loh AdrpLdr	Lloh1502, Lloh1506
	.loh AdrpLdr	Lloh1501, Lloh1505
	.loh AdrpAdrp	Lloh1499, Lloh1501
	.loh AdrpLdr	Lloh1499, Lloh1500
	.loh AdrpLdr	Lloh1497, Lloh1498
	.loh AdrpAdrp	Lloh1495, Lloh1497
	.loh AdrpLdr	Lloh1495, Lloh1496
	.loh AdrpLdr	Lloh1493, Lloh1494
	.loh AdrpAdrp	Lloh1491, Lloh1493
	.loh AdrpLdr	Lloh1491, Lloh1492
	.loh AdrpLdr	Lloh1489, Lloh1490
	.loh AdrpAdrp	Lloh1487, Lloh1489
	.loh AdrpLdr	Lloh1487, Lloh1488
	.loh AdrpAdrp	Lloh1485, Lloh1487
	.loh AdrpLdr	Lloh1485, Lloh1486
	.loh AdrpAdrp	Lloh1483, Lloh1485
	.loh AdrpLdr	Lloh1483, Lloh1484
	.loh AdrpLdr	Lloh1517, Lloh1518
	.loh AdrpLdr	Lloh1519, Lloh1520
	.loh AdrpLdr	Lloh1521, Lloh1522
	.loh AdrpLdr	Lloh1523, Lloh1524
	.loh AdrpLdr	Lloh1525, Lloh1526
	.loh AdrpLdr	Lloh1527, Lloh1528
	.loh AdrpLdr	Lloh1529, Lloh1530
	.loh AdrpAdd	Lloh1533, Lloh1534
	.loh AdrpLdr	Lloh1531, Lloh1532
	.loh AdrpAdd	Lloh1539, Lloh1540
	.loh AdrpAdd	Lloh1537, Lloh1538
	.loh AdrpAdd	Lloh1535, Lloh1536
	.loh AdrpLdr	Lloh1541, Lloh1542
	.loh AdrpAdd	Lloh1543, Lloh1544
	.loh AdrpLdr	Lloh1545, Lloh1546
	.loh AdrpLdr	Lloh1547, Lloh1548
	.loh AdrpLdr	Lloh1549, Lloh1550
	.loh AdrpAdd	Lloh1579, Lloh1580
	.loh AdrpLdr	Lloh1577, Lloh1578
	.loh AdrpAdrp	Lloh1575, Lloh1577
	.loh AdrpLdr	Lloh1575, Lloh1576
	.loh AdrpAdrp	Lloh1573, Lloh1575
	.loh AdrpLdr	Lloh1573, Lloh1574
	.loh AdrpAdrp	Lloh1571, Lloh1573
	.loh AdrpLdr	Lloh1571, Lloh1572
	.loh AdrpAdrp	Lloh1569, Lloh1571
	.loh AdrpLdr	Lloh1569, Lloh1570
	.loh AdrpAdrp	Lloh1567, Lloh1569
	.loh AdrpLdr	Lloh1567, Lloh1568
	.loh AdrpAdrp	Lloh1565, Lloh1567
	.loh AdrpLdr	Lloh1565, Lloh1566
	.loh AdrpAdrp	Lloh1563, Lloh1565
	.loh AdrpLdr	Lloh1563, Lloh1564
	.loh AdrpAdrp	Lloh1561, Lloh1563
	.loh AdrpLdr	Lloh1561, Lloh1562
	.loh AdrpAdrp	Lloh1559, Lloh1561
	.loh AdrpLdr	Lloh1559, Lloh1560
	.loh AdrpAdrp	Lloh1557, Lloh1559
	.loh AdrpLdr	Lloh1557, Lloh1558
	.loh AdrpAdd	Lloh1555, Lloh1556
	.loh AdrpAdrp	Lloh1553, Lloh1557
	.loh AdrpLdr	Lloh1553, Lloh1554
	.loh AdrpAdd	Lloh1551, Lloh1552
	.loh AdrpLdr	Lloh1581, Lloh1582
	.loh AdrpLdr	Lloh1583, Lloh1584
	.loh AdrpAdd	Lloh1589, Lloh1590
	.loh AdrpLdr	Lloh1587, Lloh1588
	.loh AdrpAdrp	Lloh1585, Lloh1587
	.loh AdrpLdr	Lloh1585, Lloh1586
	.loh AdrpLdr	Lloh1591, Lloh1592
	.loh AdrpLdr	Lloh1593, Lloh1594
	.loh AdrpAdd	Lloh1595, Lloh1596
	.loh AdrpLdr	Lloh1597, Lloh1598
	.loh AdrpLdr	Lloh1599, Lloh1600
	.loh AdrpAdd	Lloh1605, Lloh1606
	.loh AdrpAdd	Lloh1603, Lloh1604
	.loh AdrpAdd	Lloh1601, Lloh1602
	.loh AdrpLdr	Lloh1615, Lloh1616
	.loh AdrpLdr	Lloh1613, Lloh1614
	.loh AdrpAdd	Lloh1611, Lloh1612
	.loh AdrpLdr	Lloh1609, Lloh1610
	.loh AdrpAdrp	Lloh1607, Lloh1609
	.loh AdrpLdr	Lloh1607, Lloh1608
	.loh AdrpAdd	Lloh1631, Lloh1632
	.loh AdrpAdd	Lloh1629, Lloh1630
	.loh AdrpLdr	Lloh1627, Lloh1628
	.loh AdrpAdrp	Lloh1625, Lloh1627
	.loh AdrpLdr	Lloh1625, Lloh1626
	.loh AdrpAdrp	Lloh1623, Lloh1625
	.loh AdrpLdr	Lloh1623, Lloh1624
	.loh AdrpAdrp	Lloh1621, Lloh1623
	.loh AdrpLdr	Lloh1621, Lloh1622
	.loh AdrpAdd	Lloh1618, Lloh1619
	.loh AdrpAdrp	Lloh1617, Lloh1621
	.loh AdrpLdr	Lloh1617, Lloh1620
	.loh AdrpLdr	Lloh1635, Lloh1636
	.loh AdrpLdr	Lloh1633, Lloh1634
	.loh AdrpLdr	Lloh1641, Lloh1642
	.loh AdrpLdr	Lloh1639, Lloh1640
	.loh AdrpAdd	Lloh1637, Lloh1638
	.loh AdrpLdr	Lloh1643, Lloh1644
	.loh AdrpAdd	Lloh1645, Lloh1646
	.loh AdrpAdd	Lloh1647, Lloh1648
	.loh AdrpLdr	Lloh1649, Lloh1650
	.loh AdrpLdr	Lloh1651, Lloh1652
	.loh AdrpLdr	Lloh1654, Lloh1655
	.loh AdrpAdrp	Lloh1653, Lloh1654
	.loh AdrpAdd	Lloh1656, Lloh1657
	.loh AdrpAdd	Lloh1660, Lloh1661
	.loh AdrpLdr	Lloh1658, Lloh1659
	.loh AdrpLdr	Lloh1664, Lloh1665
	.loh AdrpAdrp	Lloh1662, Lloh1664
	.loh AdrpLdr	Lloh1662, Lloh1663
	.loh AdrpLdr	Lloh1666, Lloh1667
	.loh AdrpAdrp	Lloh1675, Lloh1676
	.loh AdrpAdrp	Lloh1674, Lloh1675
	.loh AdrpAdrp	Lloh1673, Lloh1674
	.loh AdrpAdrp	Lloh1672, Lloh1673
	.loh AdrpAdrp	Lloh1671, Lloh1672
	.loh AdrpAdrp	Lloh1669, Lloh1671
	.loh AdrpLdr	Lloh1669, Lloh1670
	.loh AdrpAdrp	Lloh1668, Lloh1669
	.loh AdrpAdrp	Lloh1681, Lloh1682
	.loh AdrpAdrp	Lloh1680, Lloh1681
	.loh AdrpAdrp	Lloh1678, Lloh1680
	.loh AdrpLdr	Lloh1678, Lloh1679
	.loh AdrpAdrp	Lloh1677, Lloh1678
	.loh AdrpAdd	Lloh1685, Lloh1686
	.loh AdrpLdr	Lloh1683, Lloh1684
	.loh AdrpLdr	Lloh1687, Lloh1688
	.loh AdrpLdr	Lloh1689, Lloh1690
	.loh AdrpAdd	Lloh1701, Lloh1702
	.loh AdrpLdr	Lloh1699, Lloh1700
	.loh AdrpAdrp	Lloh1697, Lloh1699
	.loh AdrpLdr	Lloh1697, Lloh1698
	.loh AdrpAdrp	Lloh1695, Lloh1697
	.loh AdrpLdr	Lloh1695, Lloh1696
	.loh AdrpAdrp	Lloh1693, Lloh1695
	.loh AdrpLdr	Lloh1693, Lloh1694
	.loh AdrpAdrp	Lloh1691, Lloh1693
	.loh AdrpLdr	Lloh1691, Lloh1692
	.loh AdrpLdr	Lloh1705, Lloh1706
	.loh AdrpAdrp	Lloh1703, Lloh1705
	.loh AdrpLdr	Lloh1703, Lloh1704
	.loh AdrpLdr	Lloh1709, Lloh1710
	.loh AdrpAdrp	Lloh1707, Lloh1709
	.loh AdrpLdr	Lloh1707, Lloh1708
	.loh AdrpLdr	Lloh1711, Lloh1712
	.loh AdrpLdr	Lloh1713, Lloh1714
	.loh AdrpLdr	Lloh1715, Lloh1716
	.loh AdrpLdr	Lloh1717, Lloh1718
	.loh AdrpAdd	Lloh1729, Lloh1730
	.loh AdrpLdr	Lloh1727, Lloh1728
	.loh AdrpAdrp	Lloh1725, Lloh1727
	.loh AdrpLdr	Lloh1725, Lloh1726
	.loh AdrpAdrp	Lloh1723, Lloh1725
	.loh AdrpLdr	Lloh1723, Lloh1724
	.loh AdrpAdrp	Lloh1721, Lloh1723
	.loh AdrpLdr	Lloh1721, Lloh1722
	.loh AdrpLdr	Lloh1719, Lloh1720
	.loh AdrpAdd	Lloh1733, Lloh1734
	.loh AdrpLdr	Lloh1731, Lloh1732
	.loh AdrpLdr	Lloh1741, Lloh1742
	.loh AdrpAdrp	Lloh1739, Lloh1741
	.loh AdrpLdr	Lloh1739, Lloh1740
	.loh AdrpAdrp	Lloh1737, Lloh1739
	.loh AdrpLdr	Lloh1737, Lloh1738
	.loh AdrpAdrp	Lloh1735, Lloh1737
	.loh AdrpLdr	Lloh1735, Lloh1736
	.loh AdrpAdd	Lloh1753, Lloh1754
	.loh AdrpLdr	Lloh1751, Lloh1752
	.loh AdrpLdr	Lloh1749, Lloh1750
	.loh AdrpAdrp	Lloh1747, Lloh1749
	.loh AdrpLdr	Lloh1747, Lloh1748
	.loh AdrpAdrp	Lloh1745, Lloh1747
	.loh AdrpLdr	Lloh1745, Lloh1746
	.loh AdrpAdrp	Lloh1743, Lloh1745
	.loh AdrpLdr	Lloh1743, Lloh1744
	.loh AdrpAdd	Lloh1763, Lloh1764
	.loh AdrpLdr	Lloh1761, Lloh1762
	.loh AdrpAdrp	Lloh1759, Lloh1761
	.loh AdrpLdr	Lloh1759, Lloh1760
	.loh AdrpAdrp	Lloh1757, Lloh1759
	.loh AdrpLdr	Lloh1757, Lloh1758
	.loh AdrpAdrp	Lloh1755, Lloh1757
	.loh AdrpLdr	Lloh1755, Lloh1756
	.loh AdrpLdrGotLdr	Lloh1765, Lloh1766, Lloh1767
	.loh AdrpLdr	Lloh1768, Lloh1769
	.loh AdrpLdr	Lloh1770, Lloh1771
	.loh AdrpAdrp	Lloh1772, Lloh1774
	.loh AdrpLdr	Lloh1772, Lloh1773
	.loh AdrpAdd	Lloh1777, Lloh1778
	.loh AdrpLdr	Lloh1775, Lloh1776
	.loh AdrpLdr	Lloh1779, Lloh1780
	.loh AdrpLdr	Lloh1783, Lloh1784
	.loh AdrpAdrp	Lloh1781, Lloh1783
	.loh AdrpLdr	Lloh1781, Lloh1782
	.loh AdrpLdr	Lloh1787, Lloh1788
	.loh AdrpAdrp	Lloh1785, Lloh1787
	.loh AdrpLdr	Lloh1785, Lloh1786
	.loh AdrpAdd	Lloh1789, Lloh1790
	.loh AdrpAdd	Lloh1791, Lloh1792
	.loh AdrpAdd	Lloh1793, Lloh1794
	.loh AdrpAdd	Lloh1795, Lloh1796
	.loh AdrpAdd	Lloh1799, Lloh1800
	.loh AdrpLdr	Lloh1797, Lloh1798
	.loh AdrpAdd	Lloh1805, Lloh1806
	.loh AdrpLdr	Lloh1803, Lloh1804
	.loh AdrpAdrp	Lloh1801, Lloh1803
	.loh AdrpLdr	Lloh1801, Lloh1802
	.loh AdrpAdd	Lloh1807, Lloh1808
	.loh AdrpAdd	Lloh1811, Lloh1812
	.loh AdrpLdr	Lloh1809, Lloh1810
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table28:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp1036-Lfunc_begin10         ;   Call between Lfunc_begin10 and Ltmp1036
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1036-Lfunc_begin10         ; >> Call Site 2 <<
	.uleb128 Ltmp1037-Ltmp1036              ;   Call between Ltmp1036 and Ltmp1037
	.uleb128 Ltmp1228-Lfunc_begin10         ;     jumps to Ltmp1228
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1037-Lfunc_begin10         ; >> Call Site 3 <<
	.uleb128 Ltmp1132-Ltmp1037              ;   Call between Ltmp1037 and Ltmp1132
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1132-Lfunc_begin10         ; >> Call Site 4 <<
	.uleb128 Ltmp1133-Ltmp1132              ;   Call between Ltmp1132 and Ltmp1133
	.uleb128 Ltmp1134-Lfunc_begin10         ;     jumps to Ltmp1134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1135-Lfunc_begin10         ; >> Call Site 5 <<
	.uleb128 Ltmp1136-Ltmp1135              ;   Call between Ltmp1135 and Ltmp1136
	.uleb128 Ltmp1137-Lfunc_begin10         ;     jumps to Ltmp1137
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1138-Lfunc_begin10         ; >> Call Site 6 <<
	.uleb128 Ltmp1139-Ltmp1138              ;   Call between Ltmp1138 and Ltmp1139
	.uleb128 Ltmp1140-Lfunc_begin10         ;     jumps to Ltmp1140
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1141-Lfunc_begin10         ; >> Call Site 7 <<
	.uleb128 Ltmp1142-Ltmp1141              ;   Call between Ltmp1141 and Ltmp1142
	.uleb128 Ltmp1143-Lfunc_begin10         ;     jumps to Ltmp1143
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1144-Lfunc_begin10         ; >> Call Site 8 <<
	.uleb128 Ltmp1147-Ltmp1144              ;   Call between Ltmp1144 and Ltmp1147
	.uleb128 Ltmp1148-Lfunc_begin10         ;     jumps to Ltmp1148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1149-Lfunc_begin10         ; >> Call Site 9 <<
	.uleb128 Ltmp1154-Ltmp1149              ;   Call between Ltmp1149 and Ltmp1154
	.uleb128 Ltmp1159-Lfunc_begin10         ;     jumps to Ltmp1159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1154-Lfunc_begin10         ; >> Call Site 10 <<
	.uleb128 Ltmp1155-Ltmp1154              ;   Call between Ltmp1154 and Ltmp1155
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1155-Lfunc_begin10         ; >> Call Site 11 <<
	.uleb128 Ltmp1158-Ltmp1155              ;   Call between Ltmp1155 and Ltmp1158
	.uleb128 Ltmp1159-Lfunc_begin10         ;     jumps to Ltmp1159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1158-Lfunc_begin10         ; >> Call Site 12 <<
	.uleb128 Ltmp1160-Ltmp1158              ;   Call between Ltmp1158 and Ltmp1160
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1160-Lfunc_begin10         ; >> Call Site 13 <<
	.uleb128 Ltmp1165-Ltmp1160              ;   Call between Ltmp1160 and Ltmp1165
	.uleb128 Ltmp1170-Lfunc_begin10         ;     jumps to Ltmp1170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1165-Lfunc_begin10         ; >> Call Site 14 <<
	.uleb128 Ltmp1166-Ltmp1165              ;   Call between Ltmp1165 and Ltmp1166
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1166-Lfunc_begin10         ; >> Call Site 15 <<
	.uleb128 Ltmp1169-Ltmp1166              ;   Call between Ltmp1166 and Ltmp1169
	.uleb128 Ltmp1170-Lfunc_begin10         ;     jumps to Ltmp1170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1171-Lfunc_begin10         ; >> Call Site 16 <<
	.uleb128 Ltmp1172-Ltmp1171              ;   Call between Ltmp1171 and Ltmp1172
	.uleb128 Ltmp1173-Lfunc_begin10         ;     jumps to Ltmp1173
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1172-Lfunc_begin10         ; >> Call Site 17 <<
	.uleb128 Ltmp1048-Ltmp1172              ;   Call between Ltmp1172 and Ltmp1048
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1048-Lfunc_begin10         ; >> Call Site 18 <<
	.uleb128 Ltmp1075-Ltmp1048              ;   Call between Ltmp1048 and Ltmp1075
	.uleb128 Ltmp1228-Lfunc_begin10         ;     jumps to Ltmp1228
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1075-Lfunc_begin10         ; >> Call Site 19 <<
	.uleb128 Ltmp1076-Ltmp1075              ;   Call between Ltmp1075 and Ltmp1076
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1076-Lfunc_begin10         ; >> Call Site 20 <<
	.uleb128 Ltmp1091-Ltmp1076              ;   Call between Ltmp1076 and Ltmp1091
	.uleb128 Ltmp1228-Lfunc_begin10         ;     jumps to Ltmp1228
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1091-Lfunc_begin10         ; >> Call Site 21 <<
	.uleb128 Ltmp1179-Ltmp1091              ;   Call between Ltmp1091 and Ltmp1179
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1179-Lfunc_begin10         ; >> Call Site 22 <<
	.uleb128 Ltmp1200-Ltmp1179              ;   Call between Ltmp1179 and Ltmp1200
	.uleb128 Ltmp1228-Lfunc_begin10         ;     jumps to Ltmp1228
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1201-Lfunc_begin10         ; >> Call Site 23 <<
	.uleb128 Ltmp1204-Ltmp1201              ;   Call between Ltmp1201 and Ltmp1204
	.uleb128 Ltmp1205-Lfunc_begin10         ;     jumps to Ltmp1205
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1206-Lfunc_begin10         ; >> Call Site 24 <<
	.uleb128 Ltmp1127-Ltmp1206              ;   Call between Ltmp1206 and Ltmp1127
	.uleb128 Ltmp1228-Lfunc_begin10         ;     jumps to Ltmp1228
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1127-Lfunc_begin10         ; >> Call Site 25 <<
	.uleb128 Ltmp1038-Ltmp1127              ;   Call between Ltmp1127 and Ltmp1038
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1038-Lfunc_begin10         ; >> Call Site 26 <<
	.uleb128 Ltmp1039-Ltmp1038              ;   Call between Ltmp1038 and Ltmp1039
	.uleb128 Ltmp1040-Lfunc_begin10         ;     jumps to Ltmp1040
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1039-Lfunc_begin10         ; >> Call Site 27 <<
	.uleb128 Ltmp1100-Ltmp1039              ;   Call between Ltmp1039 and Ltmp1100
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1100-Lfunc_begin10         ; >> Call Site 28 <<
	.uleb128 Ltmp1131-Ltmp1100              ;   Call between Ltmp1100 and Ltmp1131
	.uleb128 Ltmp1228-Lfunc_begin10         ;     jumps to Ltmp1228
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1131-Lfunc_begin10         ; >> Call Site 29 <<
	.uleb128 Ltmp1041-Ltmp1131              ;   Call between Ltmp1131 and Ltmp1041
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1041-Lfunc_begin10         ; >> Call Site 30 <<
	.uleb128 Ltmp1044-Ltmp1041              ;   Call between Ltmp1041 and Ltmp1044
	.uleb128 Ltmp1047-Lfunc_begin10         ;     jumps to Ltmp1047
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1044-Lfunc_begin10         ; >> Call Site 31 <<
	.uleb128 Ltmp1045-Ltmp1044              ;   Call between Ltmp1044 and Ltmp1045
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1045-Lfunc_begin10         ; >> Call Site 32 <<
	.uleb128 Ltmp1046-Ltmp1045              ;   Call between Ltmp1045 and Ltmp1046
	.uleb128 Ltmp1047-Lfunc_begin10         ;     jumps to Ltmp1047
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1046-Lfunc_begin10         ; >> Call Site 33 <<
	.uleb128 Ltmp1174-Ltmp1046              ;   Call between Ltmp1046 and Ltmp1174
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1174-Lfunc_begin10         ; >> Call Site 34 <<
	.uleb128 Ltmp1177-Ltmp1174              ;   Call between Ltmp1174 and Ltmp1177
	.uleb128 Ltmp1178-Lfunc_begin10         ;     jumps to Ltmp1178
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1177-Lfunc_begin10         ; >> Call Site 35 <<
	.uleb128 Lfunc_end10-Ltmp1177           ;   Call between Ltmp1177 and Lfunc_end10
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
Ltmp1298:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1298
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function esp_canvas_poll_title
_esp_canvas_poll_title:                 ; @esp_canvas_poll_title
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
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
Lloh1813:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1814:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1815:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
Lloh1816:
	adrp	x8, _gCanvasWebView@PAGE
Lloh1817:
	ldr	x0, [x8, _gCanvasWebView@PAGEOFF]
	cbz	x0, LBB29_47
; %bb.1:
Lloh1818:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.722@PAGE
Lloh1819:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.722@PAGEOFF]
Ltmp1229:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1230:
; %bb.2:
	mov	x20, x0
Lloh1820:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1821:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB29_46
; %bb.3:
Lloh1822:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh1823:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB29_46
; %bb.4:
	adrp	x8, _gCanvasTitleSeen@PAGE
	ldrb	w9, [x8, _gCanvasTitleSeen@PAGEOFF]
	tbnz	w9, #0, LBB29_6
; %bb.5:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCanvasTitleSeen@PAGEOFF]
	str	x20, [sp]
Lloh1824:
	adrp	x0, l__unnamed_cfstring_.725@PAGE
Lloh1825:
	add	x0, x0, l__unnamed_cfstring_.725@PAGEOFF
	bl	_rl_log
LBB29_6:
	adrp	x19, _gTitleLast@PAGE
	ldr	x2, [x19, _gTitleLast@PAGEOFF]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
	cbz	x2, LBB29_8
; %bb.7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB29_46
LBB29_8:
Lloh1826:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.393@PAGE
Lloh1827:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.393@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	ldr	x8, [x19, _gTitleLast@PAGEOFF]
	str	x0, [x19, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
Lloh1828:
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
Lloh1829:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.730@PAGE
Lloh1830:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.730@PAGEOFF]
Lloh1831:
	adrp	x2, l__unnamed_cfstring_.728@PAGE
Lloh1832:
	add	x2, x2, l__unnamed_cfstring_.728@PAGEOFF
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1833:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.400@PAGE
Lloh1834:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.400@PAGEOFF]
Ltmp1232:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1233:
; %bb.9:
	mov	x23, x0
	cbz	x0, LBB29_42
; %bb.10:
	ldr	x8, [sp, #80]
	ldr	x26, [x8]
	movi.2d	v9, #0000000000000000
	movi.2d	v10, #0000000000000000
	movi.2d	v11, #0000000000000000
LBB29_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB29_12 Depth 2
	mov	x20, #0                         ; =0x0
Lloh1835:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.607@PAGE
Lloh1836:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.607@PAGEOFF]
Lloh1837:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.609@PAGE
Lloh1838:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Lloh1839:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.736@PAGE
Lloh1840:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.736@PAGEOFF]
Lloh1841:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.738@PAGE
Lloh1842:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.738@PAGEOFF]
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
Lloh1843:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.740@PAGE
Lloh1844:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.740@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
Lloh1845:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh1846:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
LBB29_12:                               ;   Parent Loop BB29_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB29_14
; %bb.13:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1234:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1235:
LBB29_14:                               ;   in Loop: Header=BB29_12 Depth=2
	ldr	x8, [sp, #72]
	add	x8, x8, x20, lsl #3
	ldr	x0, [x8]
Ltmp1236:
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
Lloh1847:
	adrp	x2, l__unnamed_cfstring_.733@PAGE
Lloh1848:
	add	x2, x2, l__unnamed_cfstring_.733@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1237:
; %bb.15:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1238:
	mov	x21, x0
	mov	x1, x28
	bl	_objc_msgSend
Ltmp1239:
; %bb.16:                               ;   in Loop: Header=BB29_12 Depth=2
	cmp	x0, #2
	b.lo	LBB29_34
; %bb.17:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1240:
	mov	x0, x21
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1241:
; %bb.18:                               ;   in Loop: Header=BB29_12 Depth=2
	mov	x22, x0
Lloh1849:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.734@PAGE
Lloh1850:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.734@PAGEOFF]
Ltmp1242:
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1243:
; %bb.19:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1244:
	mov	x27, x0
	mov	x0, x22
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1245:
; %bb.20:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1246:
	mov	x24, x0
	mov	x0, x27
	bl	_objc_release
Ltmp1247:
; %bb.21:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1248:
	mov	x0, x22
	bl	_objc_release
Ltmp1249:
; %bb.22:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1250:
	mov	x0, x21
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1251:
; %bb.23:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1252:
	mov	x22, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1253:
; %bb.24:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1254:
	mov.16b	v8, v0
	mov	x0, x22
	bl	_objc_release
Ltmp1255:
; %bb.25:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1256:
	mov	x0, x24
	mov	x1, x25
Lloh1851:
	adrp	x2, l__unnamed_cfstring_.111@PAGE
Lloh1852:
	add	x2, x2, l__unnamed_cfstring_.111@PAGEOFF
	bl	_objc_msgSend
Ltmp1257:
; %bb.26:                               ;   in Loop: Header=BB29_12 Depth=2
	tbz	w0, #0, LBB29_28
; %bb.27:                               ;   in Loop: Header=BB29_12 Depth=2
	mov.16b	v11, v8
	b	LBB29_33
LBB29_28:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1258:
	mov	x0, x24
	mov	x1, x25
Lloh1853:
	adrp	x2, l__unnamed_cfstring_.743@PAGE
Lloh1854:
	add	x2, x2, l__unnamed_cfstring_.743@PAGEOFF
	bl	_objc_msgSend
Ltmp1259:
; %bb.29:                               ;   in Loop: Header=BB29_12 Depth=2
	tbz	w0, #0, LBB29_31
; %bb.30:                               ;   in Loop: Header=BB29_12 Depth=2
	mov.16b	v10, v8
	b	LBB29_33
LBB29_31:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1260:
	mov	x0, x24
	mov	x1, x25
Lloh1855:
	adrp	x2, l__unnamed_cfstring_.746@PAGE
Lloh1856:
	add	x2, x2, l__unnamed_cfstring_.746@PAGEOFF
	bl	_objc_msgSend
Ltmp1261:
; %bb.32:                               ;   in Loop: Header=BB29_12 Depth=2
	cmp	w0, #0
	fcsel	d9, d8, d9, ne
LBB29_33:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1262:
	mov	x0, x24
	bl	_objc_release
Ltmp1263:
LBB29_34:                               ;   in Loop: Header=BB29_12 Depth=2
Ltmp1264:
	mov	x0, x21
	bl	_objc_release
Ltmp1265:
; %bb.35:                               ;   in Loop: Header=BB29_12 Depth=2
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	LBB29_12
; %bb.36:                               ;   in Loop: Header=BB29_11 Depth=1
Ltmp1266:
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1267:
; %bb.37:                               ;   in Loop: Header=BB29_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB29_11
; %bb.38:
Ltmp1268:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1269:
; %bb.39:
	fcmp	d11, #0.0
	b.le	LBB29_41
; %bb.40:
	adrp	x8, _gJsFps@PAGE
	str	d11, [x8, _gJsFps@PAGEOFF]
LBB29_41:
	fcmp	d10, #0.0
	ldr	x20, [sp, #8]                   ; 8-byte Folded Reload
	b.ge	LBB29_44
	b	LBB29_45
LBB29_42:
Ltmp1270:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1271:
; %bb.43:
	movi.2d	v9, #0000000000000000
	movi.2d	v10, #0000000000000000
	ldr	x20, [sp, #8]                   ; 8-byte Folded Reload
LBB29_44:
	adrp	x8, _gJsDrawMs@PAGE
	str	d10, [x8, _gJsDrawMs@PAGEOFF]
LBB29_45:
	fcvtzs	w8, d9
	adrp	x9, _gJsN@PAGE
	str	w8, [x9, _gJsN@PAGEOFF]
LBB29_46:
Ltmp1272:
	mov	x0, x20
	bl	_objc_release
Ltmp1273:
LBB29_47:
	ldur	x8, [x29, #-128]
Lloh1857:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1858:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1859:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB29_49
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
LBB29_49:
	bl	___stack_chk_fail
LBB29_50:
Ltmp1231:
	cmp	w1, #1
	b.ne	LBB29_53
; %bb.51:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB29_46
LBB29_52:
Ltmp1274:
LBB29_53:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1816, Lloh1817
	.loh AdrpLdrGotLdr	Lloh1813, Lloh1814, Lloh1815
	.loh AdrpLdr	Lloh1818, Lloh1819
	.loh AdrpLdr	Lloh1820, Lloh1821
	.loh AdrpLdr	Lloh1822, Lloh1823
	.loh AdrpAdd	Lloh1824, Lloh1825
	.loh AdrpLdr	Lloh1833, Lloh1834
	.loh AdrpAdd	Lloh1831, Lloh1832
	.loh AdrpLdr	Lloh1829, Lloh1830
	.loh AdrpAdrp	Lloh1828, Lloh1829
	.loh AdrpLdr	Lloh1826, Lloh1827
	.loh AdrpLdr	Lloh1845, Lloh1846
	.loh AdrpLdr	Lloh1843, Lloh1844
	.loh AdrpLdr	Lloh1841, Lloh1842
	.loh AdrpAdrp	Lloh1839, Lloh1841
	.loh AdrpLdr	Lloh1839, Lloh1840
	.loh AdrpAdrp	Lloh1837, Lloh1839
	.loh AdrpLdr	Lloh1837, Lloh1838
	.loh AdrpAdrp	Lloh1835, Lloh1837
	.loh AdrpLdr	Lloh1835, Lloh1836
	.loh AdrpAdd	Lloh1847, Lloh1848
	.loh AdrpLdr	Lloh1849, Lloh1850
	.loh AdrpAdd	Lloh1851, Lloh1852
	.loh AdrpAdd	Lloh1853, Lloh1854
	.loh AdrpAdd	Lloh1855, Lloh1856
	.loh AdrpLdrGotLdr	Lloh1857, Lloh1858, Lloh1859
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table29:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Ltmp1229-Lfunc_begin11         ; >> Call Site 1 <<
	.uleb128 Ltmp1230-Ltmp1229              ;   Call between Ltmp1229 and Ltmp1230
	.uleb128 Ltmp1231-Lfunc_begin11         ;     jumps to Ltmp1231
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1230-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1232-Ltmp1230              ;   Call between Ltmp1230 and Ltmp1232
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1232-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1273-Ltmp1232              ;   Call between Ltmp1232 and Ltmp1273
	.uleb128 Ltmp1274-Lfunc_begin11         ;     jumps to Ltmp1274
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1273-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Lfunc_end11-Ltmp1273           ;   Call between Ltmp1273 and Lfunc_end11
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
Ltmp1299:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1299
Lttbase11:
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
Lloh1860:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1861:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1862:
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	ldrb	w8, [x1]
	cbz	w8, LBB30_19
; %bb.1:
	mov.16b	v9, v2
	mov.16b	v10, v1
	mov.16b	v8, v0
	mov	x21, x0
	mov	x0, #0                          ; =0x0
	mov	w2, #256                        ; =0x100
	movk	w2, #2048, lsl #16
	bl	_CFStringCreateWithCString
	cbz	x0, LBB30_19
; %bb.2:
	mov	x19, x0
Lloh1863:
	adrp	x0, l__unnamed_cfstring_.684@PAGE
Lloh1864:
	add	x0, x0, l__unnamed_cfstring_.684@PAGEOFF
	mov.16b	v0, v9
	mov	x1, #0                          ; =0x0
	bl	_CTFontCreateWithName
	mov	x20, x0
	fmov.2d	v0, #1.00000000
	stp	q0, q0, [sp, #80]
Lloh1865:
	adrp	x8, _gImageColorSpace@PAGE
Lloh1866:
	ldr	x0, [x8, _gImageColorSpace@PAGEOFF]
	cbz	x0, LBB30_12
; %bb.3:
	add	x1, sp, #80
	bl	_CGColorCreate
	mov	x22, x0
	cbz	x20, LBB30_14
; %bb.4:
	cbz	x22, LBB30_14
; %bb.5:
Lloh1867:
	adrp	x8, _kCTFontAttributeName@GOTPAGE
Lloh1868:
	ldr	x8, [x8, _kCTFontAttributeName@GOTPAGEOFF]
Lloh1869:
	adrp	x9, _kCTForegroundColorAttributeName@GOTPAGE
Lloh1870:
	ldr	x9, [x9, _kCTForegroundColorAttributeName@GOTPAGEOFF]
Lloh1871:
	ldr	x8, [x8]
Lloh1872:
	ldr	x9, [x9]
	stp	x8, x9, [sp, #64]
	stp	x20, x22, [sp, #48]
Lloh1873:
	adrp	x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGE
Lloh1874:
	ldr	x4, [x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGEOFF]
Lloh1875:
	adrp	x5, _kCFTypeDictionaryValueCallBacks@GOTPAGE
Lloh1876:
	ldr	x5, [x5, _kCFTypeDictionaryValueCallBacks@GOTPAGEOFF]
	add	x1, sp, #64
	add	x2, sp, #48
	mov	x0, #0                          ; =0x0
	mov	w3, #2                          ; =0x2
	bl	_CFDictionaryCreate
	cbz	x0, LBB30_11
; %bb.6:
	mov	x23, x0
	mov	x0, #0                          ; =0x0
	mov	x1, x19
	mov	x2, x23
	bl	_CFAttributedStringCreate
	cbz	x0, LBB30_10
; %bb.7:
	mov	x24, x0
	bl	_CTLineCreateWithAttributedString
	cbz	x0, LBB30_9
; %bb.8:
	mov	x25, x0
	mov	x0, x21
	bl	_CGContextSaveGState
Lloh1877:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh1878:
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
LBB30_9:
	mov	x0, x24
	bl	_CFRelease
LBB30_10:
	mov	x0, x23
	bl	_CFRelease
LBB30_11:
	mov	x0, x22
	bl	_CGColorRelease
	b	LBB30_13
LBB30_12:
	cbz	x20, LBB30_18
LBB30_13:
	mov	x0, x20
	bl	_CFRelease
	b	LBB30_18
LBB30_14:
	cbz	x20, LBB30_16
; %bb.15:
	mov	x0, x20
	bl	_CFRelease
LBB30_16:
	cbz	x22, LBB30_18
; %bb.17:
	mov	x0, x22
	bl	_CGColorRelease
LBB30_18:
	mov	x0, x19
	bl	_CFRelease
LBB30_19:
	ldur	x8, [x29, #-104]
Lloh1879:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1880:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1881:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB30_21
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
LBB30_21:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh1860, Lloh1861, Lloh1862
	.loh AdrpLdr	Lloh1865, Lloh1866
	.loh AdrpAdd	Lloh1863, Lloh1864
	.loh AdrpLdrGot	Lloh1875, Lloh1876
	.loh AdrpLdrGot	Lloh1873, Lloh1874
	.loh AdrpLdrGotLdr	Lloh1869, Lloh1870, Lloh1872
	.loh AdrpLdrGotLdr	Lloh1867, Lloh1868, Lloh1871
	.loh AdrpLdrGot	Lloh1877, Lloh1878
	.loh AdrpLdrGotLdr	Lloh1879, Lloh1880, Lloh1881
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
	adrp	x1, ___block_literal_global.134@PAGE
	add	x1, x1, ___block_literal_global.134@PAGEOFF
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
	.asciz	"mode must be one of: canvas, layers, image, scene (scene is NOT IMPLEMENTED / investigation-only)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.68
l__unnamed_cfstring_.68:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.67
	.quad	97                              ; 0x61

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

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.76
l_.str.76:
	.short	115                             ; 0x73
	.short	99                              ; 0x63
	.short	101                             ; 0x65
	.short	110                             ; 0x6e
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	109                             ; 0x6d
	.short	111                             ; 0x6f
	.short	100                             ; 0x64
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	105                             ; 0x69
	.short	115                             ; 0x73
	.short	32                              ; 0x20
	.short	78                              ; 0x4e
	.short	79                              ; 0x4f
	.short	84                              ; 0x54
	.short	32                              ; 0x20
	.short	73                              ; 0x49
	.short	77                              ; 0x4d
	.short	80                              ; 0x50
	.short	76                              ; 0x4c
	.short	69                              ; 0x45
	.short	77                              ; 0x4d
	.short	69                              ; 0x45
	.short	78                              ; 0x4e
	.short	84                              ; 0x54
	.short	69                              ; 0x45
	.short	68                              ; 0x44
	.short	32                              ; 0x20
	.short	40                              ; 0x28
	.short	26410                           ; 0x672a
	.short	23455                           ; 0x5b9f
	.short	35013                           ; 0x88c5
	.short	12539                           ; 0x30fb
	.short	35519                           ; 0x8abf
	.short	26619                           ; 0x67fb
	.short	12398                           ; 0x306e
	.short	12415                           ; 0x307f
	.short	41                              ; 0x29
	.short	58                              ; 0x3a
	.short	32                              ; 0x20
	.short	105                             ; 0x69
	.short	116                             ; 0x74
	.short	32                              ; 0x20
	.short	105                             ; 0x69
	.short	115                             ; 0x73
	.short	32                              ; 0x20
	.short	111                             ; 0x6f
	.short	110                             ; 0x6e
	.short	108                             ; 0x6c
	.short	121                             ; 0x79
	.short	32                              ; 0x20
	.short	97                              ; 0x61
	.short	110                             ; 0x6e
	.short	32                              ; 0x20
	.short	105                             ; 0x69
	.short	110                             ; 0x6e
	.short	118                             ; 0x76
	.short	101                             ; 0x65
	.short	115                             ; 0x73
	.short	116                             ; 0x74
	.short	105                             ; 0x69
	.short	103                             ; 0x67
	.short	97                              ; 0x61
	.short	116                             ; 0x74
	.short	105                             ; 0x69
	.short	111                             ; 0x6f
	.short	110                             ; 0x6e
	.short	32                              ; 0x20
	.short	115                             ; 0x73
	.short	116                             ; 0x74
	.short	117                             ; 0x75
	.short	98                              ; 0x62
	.short	32                              ; 0x20
	.short	105                             ; 0x69
	.short	110                             ; 0x6e
	.short	32                              ; 0x20
	.short	116                             ; 0x74
	.short	104                             ; 0x68
	.short	105                             ; 0x69
	.short	115                             ; 0x73
	.short	32                              ; 0x20
	.short	98                              ; 0x62
	.short	117                             ; 0x75
	.short	105                             ; 0x69
	.short	108                             ; 0x6c
	.short	100                             ; 0x64
	.short	59                              ; 0x3b
	.short	32                              ; 0x20
	.short	117                             ; 0x75
	.short	115                             ; 0x73
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	99                              ; 0x63
	.short	97                              ; 0x61
	.short	110                             ; 0x6e
	.short	118                             ; 0x76
	.short	97                              ; 0x61
	.short	115                             ; 0x73
	.short	44                              ; 0x2c
	.short	32                              ; 0x20
	.short	108                             ; 0x6c
	.short	97                              ; 0x61
	.short	121                             ; 0x79
	.short	101                             ; 0x65
	.short	114                             ; 0x72
	.short	115                             ; 0x73
	.short	32                              ; 0x20
	.short	111                             ; 0x6f
	.short	114                             ; 0x72
	.short	32                              ; 0x20
	.short	105                             ; 0x69
	.short	109                             ; 0x6d
	.short	97                              ; 0x61
	.short	103                             ; 0x67
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	40                              ; 0x28
	.short	77                              ; 0x4d
	.short	105                             ; 0x69
	.short	108                             ; 0x6c
	.short	107                             ; 0x6b
	.short	121                             ; 0x79
	.short	87                              ; 0x57
	.short	97                              ; 0x61
	.short	121                             ; 0x79
	.short	45                              ; 0x2d
	.short	116                             ; 0x74
	.short	121                             ; 0x79
	.short	112                             ; 0x70
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	115                             ; 0x73
	.short	99                              ; 0x63
	.short	101                             ; 0x65
	.short	110                             ; 0x6e
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	104                             ; 0x68
	.short	111                             ; 0x6f
	.short	115                             ; 0x73
	.short	116                             ; 0x74
	.short	105                             ; 0x69
	.short	110                             ; 0x6e
	.short	103                             ; 0x67
	.short	58                              ; 0x3a
	.short	32                              ; 0x20
	.short	115                             ; 0x73
	.short	101                             ; 0x65
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	69                              ; 0x45
	.short	83                              ; 0x53
	.short	80                              ; 0x50
	.short	68                              ; 0x44
	.short	69                              ; 0x45
	.short	77                              ; 0x4d
	.short	79                              ; 0x4f
	.short	46                              ; 0x2e
	.short	109                             ; 0x6d
	.short	100                             ; 0x64
	.short	41                              ; 0x29
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.77
l__unnamed_cfstring_.77:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.76
	.quad	163                             ; 0xa3

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"[espdemo] scene mode requested (not implemented / investigation-only): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	73                              ; 0x49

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

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.86
l_.str.86:
	.short	26410                           ; 0x672a
	.short	23455                           ; 0x5b9f
	.short	35013                           ; 0x88c5
	.short	65288                           ; 0xff08
	.short	35519                           ; 0x8abf
	.short	26619                           ; 0x67fb
	.short	12398                           ; 0x306e
	.short	12415                           ; 0x307f
	.short	65289                           ; 0xff09
	.short	58                              ; 0x3a
	.short	32                              ; 0x20
	.short	115                             ; 0x73
	.short	99                              ; 0x63
	.short	101                             ; 0x65
	.short	110                             ; 0x6e
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	12514                           ; 0x30e2
	.short	12540                           ; 0x30fc
	.short	12489                           ; 0x30c9
	.short	12399                           ; 0x306f
	.short	12414                           ; 0x307e
	.short	12384                           ; 0x3060
	.short	25551                           ; 0x63cf
	.short	30011                           ; 0x753b
	.short	12373                           ; 0x3055
	.short	12428                           ; 0x308c
	.short	12414                           ; 0x307e
	.short	12379                           ; 0x305b
	.short	12435                           ; 0x3093
	.short	12290                           ; 0x3002
	.short	99                              ; 0x63
	.short	97                              ; 0x61
	.short	110                             ; 0x6e
	.short	118                             ; 0x76
	.short	97                              ; 0x61
	.short	115                             ; 0x73
	.short	32                              ; 0x20
	.short	47                              ; 0x2f
	.short	32                              ; 0x20
	.short	108                             ; 0x6c
	.short	97                              ; 0x61
	.short	121                             ; 0x79
	.short	101                             ; 0x65
	.short	114                             ; 0x72
	.short	115                             ; 0x73
	.short	32                              ; 0x20
	.short	47                              ; 0x2f
	.short	32                              ; 0x20
	.short	105                             ; 0x69
	.short	109                             ; 0x6d
	.short	97                              ; 0x61
	.short	103                             ; 0x67
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	12434                           ; 0x3092
	.short	20351                           ; 0x4f7f
	.short	12387                           ; 0x3063
	.short	12390                           ; 0x3066
	.short	12367                           ; 0x304f
	.short	12384                           ; 0x3060
	.short	12373                           ; 0x3055
	.short	12356                           ; 0x3044
	.short	12290                           ; 0x3002
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.86
	.quad	64                              ; 0x40

	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"message"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"investigation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.95:                              ; @.str.95
	.asciz	"unimplemented"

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
	.asciz	"implemented"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.99
l__unnamed_cfstring_.99:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.98
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.101:                             ; @.str.101
	.asciz	"status"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.102
l__unnamed_cfstring_.102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.101
	.quad	6                               ; 0x6

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.103"
_OBJC_CLASSLIST_REFERENCES_$_.103:
	.quad	_OBJC_CLASS_$_NSNull

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__cstring,cstring_literals
l_.str.107:                             ; @.str.107
	.asciz	"entities"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.108
l__unnamed_cfstring_.108:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.107
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.110:                             ; @.str.110
	.asciz	"fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.111
l__unnamed_cfstring_.111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.110
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.113:                             ; @.str.113
	.asciz	"stats"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.114
l__unnamed_cfstring_.114:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.113
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	"stopped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.117
l__unnamed_cfstring_.117:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.116
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gRequestedMode,8,3 ; @gRequestedMode
.zerofill __DATA,__bss,_gEntities,4,2   ; @gEntities
.zerofill __DATA,__bss,_gEntsReady,1,0  ; @gEntsReady
.zerofill __DATA,__bss,_gTargetFPS,4,2  ; @gTargetFPS
.zerofill __DATA,__bss,_gShowStats,1,0  ; @gShowStats
	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"esp_demo could not start"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	24                              ; 0x18

.zerofill __DATA,__bss,_gFallbackNote,8,3 ; @gFallbackNote
	.section	__TEXT,__cstring,cstring_literals
l_.str.122:                             ; @.str.122
	.asciz	"mode switch failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.123
l__unnamed_cfstring_.123:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.122
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.125:                             ; @.str.125
	.asciz	"[espdemo] mode switched: requested=%@ actual=%@%@%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.126
l__unnamed_cfstring_.126:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.125
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.128:                             ; @.str.128
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.129
l__unnamed_cfstring_.129:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.128
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.131:                             ; @.str.131
	.asciz	" fallback="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.132
l__unnamed_cfstring_.132:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.131
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gWinRemoteClass,8,3 ; @gWinRemoteClass
.zerofill __DATA,__bss,_gWinHitTestTarget,8,3 ; @gWinHitTestTarget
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
	.p2align	3, 0x0                          ; @__block_literal_global.134
___block_literal_global.134:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___esp_init_defaults_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

.zerofill __DATA,__bss,_gImageScale,8,3 ; @gImageScale
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.135"
_OBJC_CLASSLIST_REFERENCES_$_.135:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"dictionary"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__cstring,cstring_literals
l_.str.139:                             ; @.str.139
	.asciz	"targetFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.140
l__unnamed_cfstring_.140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.139
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gFPS,8,3        ; @gFPS
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.141:              ; @OBJC_METH_VAR_NAME_.141
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.142
_OBJC_SELECTOR_REFERENCES_.142:
	.quad	l_OBJC_METH_VAR_NAME_.141

.zerofill __DATA,__bss,_gFrameMs,8,3    ; @gFrameMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"frame_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gDrawMs,8,3     ; @gDrawMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.147:                             ; @.str.147
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.148
l__unnamed_cfstring_.148:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.147
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gLoopFps,8,3    ; @gLoopFps
	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"loop_fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	8                               ; 0x8

.zerofill __DATA,__bss,_gRenderMs,8,3   ; @gRenderMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"render_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gEncodeMs,8,3   ; @gEncodeMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.156:                             ; @.str.156
	.asciz	"encode_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.157
l__unnamed_cfstring_.157:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.156
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gXferMs,8,3     ; @gXferMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.159:                             ; @.str.159
	.asciz	"xfer_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.160
l__unnamed_cfstring_.160:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.159
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gSendMs,8,3     ; @gSendMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.162:                             ; @.str.162
	.asciz	"send_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.163
l__unnamed_cfstring_.163:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.162
	.quad	7                               ; 0x7

.zerofill __DATA,__bss,_gJsFps,8,3      ; @gJsFps
	.section	__TEXT,__cstring,cstring_literals
l_.str.165:                             ; @.str.165
	.asciz	"js_fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.166
l__unnamed_cfstring_.166:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.165
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gJsDrawMs,8,3   ; @gJsDrawMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.168:                             ; @.str.168
	.asciz	"js_draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.169
l__unnamed_cfstring_.169:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.168
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gJsN,4,2        ; @gJsN
	.section	__TEXT,__cstring,cstring_literals
l_.str.171:                             ; @.str.171
	.asciz	"js_n"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.172
l__unnamed_cfstring_.172:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.171
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gLastPNGBytes,8,3 ; @gLastPNGBytes
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.173:              ; @OBJC_METH_VAR_NAME_.173
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.174
_OBJC_SELECTOR_REFERENCES_.174:
	.quad	l_OBJC_METH_VAR_NAME_.173

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"png_bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.177
l__unnamed_cfstring_.177:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.176
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.179:                             ; @.str.179
	.asciz	"image_scale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.180
l__unnamed_cfstring_.180:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.179
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gCanvasReady,1,0 ; @gCanvasReady
	.section	__TEXT,__cstring,cstring_literals
l_.str.182:                             ; @.str.182
	.asciz	"canvas_ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.183
l__unnamed_cfstring_.183:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.182
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_gLastTitleChange,8,3 ; @gLastTitleChange
	.section	__TEXT,__cstring,cstring_literals
l_.str.184:                             ; @.str.184
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.184
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"canvas_title_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.187
l__unnamed_cfstring_.187:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.186
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"canvas_error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.190
l__unnamed_cfstring_.190:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.189
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"fallback"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gFrames,8,3     ; @gFrames
	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"frames"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gDroppedSends,8,3 ; @gDroppedSends
	.section	__TEXT,__cstring,cstring_literals
l_.str.201:                             ; @.str.201
	.asciz	"dropped_sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.202
l__unnamed_cfstring_.202:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.201
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gSendEwmaMs,8,3 ; @gSendEwmaMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.204:                             ; @.str.204
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.205
l__unnamed_cfstring_.205:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.204
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_gFootprintMB,4,2 ; @gFootprintMB
	.section	__TEXT,__cstring,cstring_literals
l_.str.207:                             ; @.str.207
	.asciz	"footprint_mb"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.208
l__unnamed_cfstring_.208:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.207
	.quad	12                              ; 0xc

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.210
l__unnamed_nsconstantintegernumber_.210:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.184
	.quad	1024                            ; 0x400

	.section	__TEXT,__cstring,cstring_literals
l_.str.212:                             ; @.str.212
	.asciz	"footprint_limit_mb"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.213
l__unnamed_cfstring_.213:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.212
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"sceneImplemented"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.217
_OBJC_SELECTOR_REFERENCES_.217:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.218:              ; @OBJC_METH_VAR_NAME_.218
	.asciz	"isUserInteractionEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.219
_OBJC_SELECTOR_REFERENCES_.219:
	.quad	l_OBJC_METH_VAR_NAME_.218

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.220:              ; @OBJC_METH_VAR_NAME_.220
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.221
_OBJC_SELECTOR_REFERENCES_.221:
	.quad	l_OBJC_METH_VAR_NAME_.220

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.222:              ; @OBJC_METH_VAR_NAME_.222
	.asciz	"isScrollEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.223
_OBJC_SELECTOR_REFERENCES_.223:
	.quad	l_OBJC_METH_VAR_NAME_.222

	.section	__TEXT,__cstring,cstring_literals
l_.str.225:                             ; @.str.225
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.226
l__unnamed_cfstring_.226:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.225
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.228:                             ; @.str.228
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.229
l__unnamed_cfstring_.229:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.228
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.231
_OBJC_SELECTOR_REFERENCES_.231:
	.quad	l_OBJC_METH_VAR_NAME_.230

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.232:              ; @OBJC_METH_VAR_NAME_.232
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.233
_OBJC_SELECTOR_REFERENCES_.233:
	.quad	l_OBJC_METH_VAR_NAME_.232

	.section	__TEXT,__cstring,cstring_literals
l_.str.235:                             ; @.str.235
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.236
l__unnamed_cfstring_.236:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.235
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gWinIsPassive,1,0 ; @gWinIsPassive
	.section	__TEXT,__cstring,cstring_literals
l_.str.238:                             ; @.str.238
	.asciz	"AXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.239
l__unnamed_cfstring_.239:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.238
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.241:                             ; @.str.241
	.asciz	"EspDemoWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.242
l__unnamed_cfstring_.242:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.241
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.244:                             ; @.str.244
	.asciz	"remoteClass"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.245
l__unnamed_cfstring_.245:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.244
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.247:                             ; @.str.247
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.248
l__unnamed_cfstring_.248:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.247
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.250:                             ; @.str.250
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.251
l__unnamed_cfstring_.251:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.250
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gWinForcedHitTestNil,1,0 ; @gWinForcedHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.253:                             ; @.str.253
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.254
l__unnamed_cfstring_.254:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.253
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.256:                             ; @.str.256
	.asciz	"hitTestRemoteNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.257
l__unnamed_cfstring_.257:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.256
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.259:                             ; @.str.259
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.260
l__unnamed_cfstring_.260:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.259
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.262:                             ; @.str.262
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.263
l__unnamed_cfstring_.263:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.262
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.265:                             ; @.str.265
	.asciz	"hitTestImpl"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.266
l__unnamed_cfstring_.266:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.265
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gWinHitTestIMP,8,3 ; @gWinHitTestIMP
	.section	__TEXT,__cstring,cstring_literals
l_.str.268:                             ; @.str.268
	.asciz	"uiWindowHitTestImpl"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.269
l__unnamed_cfstring_.269:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.268
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,_gUIWindowHitTestIMP,8,3 ; @gUIWindowHitTestIMP
	.section	__TEXT,__cstring,cstring_literals
l_.str.271:                             ; @.str.271
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.272
l__unnamed_cfstring_.272:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.271
	.quad	18                              ; 0x12

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.274:                             ; @.str.274
	.asciz	"level"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.275
l__unnamed_cfstring_.275:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.274
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"windowLevel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

	.section	__TEXT,__cstring,cstring_literals
l_.str.279:                             ; @.str.279
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.280
l__unnamed_cfstring_.280:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.279
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.281:              ; @OBJC_METH_VAR_NAME_.281
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.282
_OBJC_SELECTOR_REFERENCES_.282:
	.quad	l_OBJC_METH_VAR_NAME_.281

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.283:              ; @OBJC_METH_VAR_NAME_.283
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.284
_OBJC_SELECTOR_REFERENCES_.284:
	.quad	l_OBJC_METH_VAR_NAME_.283

	.section	__TEXT,__cstring,cstring_literals
l_.str.286:                             ; @.str.286
	.asciz	"userInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.287
l__unnamed_cfstring_.287:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.286
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.289:                             ; @.str.289
	.asciz	"rootUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.290
l__unnamed_cfstring_.290:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.289
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.292:                             ; @.str.292
	.asciz	"webviewUserInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.293
l__unnamed_cfstring_.293:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.292
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.295:                             ; @.str.295
	.asciz	"webviewScrollEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.296
l__unnamed_cfstring_.296:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.295
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.298:                             ; @.str.298
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.299
l__unnamed_cfstring_.299:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.298
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.301:                             ; @.str.301
	.asciz	"name"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.302
l__unnamed_cfstring_.302:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.301
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.304:                             ; @.str.304
	.asciz	"available"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.305
l__unnamed_cfstring_.305:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.304
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.307:                             ; @.str.307
	.asciz	"note"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.308
l__unnamed_cfstring_.308:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.307
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.310:                             ; @.str.310
	.asciz	"WKWebView + HTML canvas; falls back to layers if WebKit cannot be loaded in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.311
l__unnamed_cfstring_.311:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.310
	.quad	87                              ; 0x57

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.313
__unnamed_array_storage.313:
	.quad	l__unnamed_cfstring_.305
	.quad	l__unnamed_cfstring_.302
	.quad	l__unnamed_cfstring_.308

	.p2align	3, 0x0                          ; @_unnamed_array_storage.314
__unnamed_array_storage.314:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.54
	.quad	l__unnamed_cfstring_.311

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.315
l__unnamed_nsdictionary_.315:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.313
	.quad	__unnamed_array_storage.314

	.section	__TEXT,__cstring,cstring_literals
l_.str.317:                             ; @.str.317
	.asciz	"per-entity SpringBoard UIView/UILabel/CAShapeLayer updated via the pump every frame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.318
l__unnamed_cfstring_.318:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.317
	.quad	83                              ; 0x53

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.320
__unnamed_array_storage.320:
	.quad	l__unnamed_cfstring_.305
	.quad	l__unnamed_cfstring_.302
	.quad	l__unnamed_cfstring_.308

	.p2align	3, 0x0                          ; @_unnamed_array_storage.321
__unnamed_array_storage.321:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.59
	.quad	l__unnamed_cfstring_.318

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.322
l__unnamed_nsdictionary_.322:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.320
	.quad	__unnamed_array_storage.321

	.section	__TEXT,__cstring,cstring_literals
l_.str.324:                             ; @.str.324
	.asciz	"app-side CoreGraphics bitmap + PNG, one CALayer.contents update per frame (Bridge NSData limit 256 KiB; auto-downscales)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.325
l__unnamed_cfstring_.325:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.324
	.quad	120                             ; 0x78

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.327
__unnamed_array_storage.327:
	.quad	l__unnamed_cfstring_.305
	.quad	l__unnamed_cfstring_.302
	.quad	l__unnamed_cfstring_.308

	.p2align	3, 0x0                          ; @_unnamed_array_storage.328
__unnamed_array_storage.328:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.62
	.quad	l__unnamed_cfstring_.325

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.329
l__unnamed_nsdictionary_.329:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.327
	.quad	__unnamed_array_storage.328

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.331
l_.str.331:
	.short	26410                           ; 0x672a
	.short	23455                           ; 0x5b9f
	.short	35013                           ; 0x88c5
	.short	65288                           ; 0xff08
	.short	35519                           ; 0x8abf
	.short	26619                           ; 0x67fb
	.short	12398                           ; 0x306e
	.short	12415                           ; 0x307f
	.short	65289                           ; 0xff09
	.short	32                              ; 0x20
	.short	47                              ; 0x2f
	.short	32                              ; 0x20
	.short	78                              ; 0x4e
	.short	79                              ; 0x4f
	.short	84                              ; 0x54
	.short	32                              ; 0x20
	.short	73                              ; 0x49
	.short	77                              ; 0x4d
	.short	80                              ; 0x50
	.short	76                              ; 0x4c
	.short	69                              ; 0x45
	.short	77                              ; 0x4d
	.short	69                              ; 0x45
	.short	78                              ; 0x4e
	.short	84                              ; 0x54
	.short	69                              ; 0x45
	.short	68                              ; 0x44
	.short	32                              ; 0x20
	.short	40                              ; 0x28
	.short	105                             ; 0x69
	.short	110                             ; 0x6e
	.short	118                             ; 0x76
	.short	101                             ; 0x65
	.short	115                             ; 0x73
	.short	116                             ; 0x74
	.short	105                             ; 0x69
	.short	103                             ; 0x67
	.short	97                              ; 0x61
	.short	116                             ; 0x74
	.short	105                             ; 0x69
	.short	111                             ; 0x6f
	.short	110                             ; 0x6e
	.short	45                              ; 0x2d
	.short	111                             ; 0x6f
	.short	110                             ; 0x6e
	.short	108                             ; 0x6c
	.short	121                             ; 0x79
	.short	32                              ; 0x20
	.short	115                             ; 0x73
	.short	116                             ; 0x74
	.short	117                             ; 0x75
	.short	98                              ; 0x62
	.short	59                              ; 0x3b
	.short	32                              ; 0x20
	.short	77                              ; 0x4d
	.short	105                             ; 0x69
	.short	108                             ; 0x6c
	.short	107                             ; 0x6b
	.short	121                             ; 0x79
	.short	87                              ; 0x57
	.short	97                              ; 0x61
	.short	121                             ; 0x79
	.short	45                              ; 0x2d
	.short	116                             ; 0x74
	.short	121                             ; 0x79
	.short	112                             ; 0x70
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	115                             ; 0x73
	.short	99                              ; 0x63
	.short	101                             ; 0x65
	.short	110                             ; 0x6e
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	104                             ; 0x68
	.short	111                             ; 0x6f
	.short	115                             ; 0x73
	.short	116                             ; 0x74
	.short	105                             ; 0x69
	.short	110                             ; 0x6e
	.short	103                             ; 0x67
	.short	32                              ; 0x20
	.short	105                             ; 0x69
	.short	115                             ; 0x73
	.short	32                              ; 0x20
	.short	112                             ; 0x70
	.short	108                             ; 0x6c
	.short	97                              ; 0x61
	.short	110                             ; 0x6e
	.short	110                             ; 0x6e
	.short	101                             ; 0x65
	.short	100                             ; 0x64
	.short	59                              ; 0x3b
	.short	32                              ; 0x20
	.short	115                             ; 0x73
	.short	101                             ; 0x65
	.short	101                             ; 0x65
	.short	32                              ; 0x20
	.short	69                              ; 0x45
	.short	83                              ; 0x53
	.short	80                              ; 0x50
	.short	68                              ; 0x44
	.short	69                              ; 0x45
	.short	77                              ; 0x4d
	.short	79                              ; 0x4f
	.short	46                              ; 0x2e
	.short	109                             ; 0x6d
	.short	100                             ; 0x64
	.short	41                              ; 0x29
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.332
l__unnamed_cfstring_.332:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.331
	.quad	109                             ; 0x6d

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.334
__unnamed_array_storage.334:
	.quad	l__unnamed_cfstring_.305
	.quad	l__unnamed_cfstring_.99
	.quad	l__unnamed_cfstring_.302
	.quad	l__unnamed_cfstring_.308

	.p2align	3, 0x0                          ; @_unnamed_array_storage.335
__unnamed_array_storage.335:
	.quad	___kCFBooleanFalse
	.quad	___kCFBooleanFalse
	.quad	l__unnamed_cfstring_.65
	.quad	l__unnamed_cfstring_.332

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.336
l__unnamed_nsdictionary_.336:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage.334
	.quad	__unnamed_array_storage.335

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.337
__unnamed_array_storage.337:
	.quad	l__unnamed_nsdictionary_.315
	.quad	l__unnamed_nsdictionary_.322
	.quad	l__unnamed_nsdictionary_.329
	.quad	l__unnamed_nsdictionary_.336

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage.337

	.section	__TEXT,__cstring,cstring_literals
l_.str.339:                             ; @.str.339
	.asciz	"modes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.340
l__unnamed_cfstring_.340:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.339
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.342:                             ; @.str.342
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.343
l__unnamed_cfstring_.343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.342
	.quad	9                               ; 0x9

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
	.asciz	"%s(0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.352
l__unnamed_cfstring_.352:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.351
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.353:                             ; @.str.353
	.asciz	"?"

l_.str.354:                             ; @.str.354
	.asciz	"mode"

l_.str.355:                             ; @.str.355
	.asciz	"entities"

l_.str.356:                             ; @.str.356
	.asciz	"fps"

l_.str.357:                             ; @.str.357
	.asciz	"stats"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.358:              ; @OBJC_METH_VAR_NAME_.358
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.359
_OBJC_SELECTOR_REFERENCES_.359:
	.quad	l_OBJC_METH_VAR_NAME_.358

	.section	__TEXT,__cstring,cstring_literals
l_.str.361:                             ; @.str.361
	.asciz	"[espdemo] stop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.362
l__unnamed_cfstring_.362:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.361
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.364:                             ; @.str.364
	.asciz	"true"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.365
l__unnamed_cfstring_.365:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.364
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.367:                             ; @.str.367
	.asciz	"yes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.368
l__unnamed_cfstring_.368:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.367
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.370:                             ; @.str.370
	.asciz	"on"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.371
l__unnamed_cfstring_.371:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.370
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.373:                             ; @.str.373
	.asciz	"1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.374
l__unnamed_cfstring_.374:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.373
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.376:                             ; @.str.376
	.asciz	"false"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.377
l__unnamed_cfstring_.377:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.376
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.379:                             ; @.str.379
	.asciz	"no"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.380
l__unnamed_cfstring_.380:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.379
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.382:                             ; @.str.382
	.asciz	"off"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.383
l__unnamed_cfstring_.383:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.382
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.385:                             ; @.str.385
	.asciz	"0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.386
l__unnamed_cfstring_.386:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.385
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.387:              ; @OBJC_METH_VAR_NAME_.387
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.388
_OBJC_SELECTOR_REFERENCES_.388:
	.quad	l_OBJC_METH_VAR_NAME_.387

.zerofill __DATA,__bss,_gEnts,17600,3   ; @gEnts
	.section	__TEXT,__cstring,cstring_literals
l_.str.390:                             ; @.str.390
	.asciz	"[espdemo] start mode=%@ requested=%@ entities=%d target_fps=%d stats=%d%@%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.391
l__unnamed_cfstring_.391:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.390
	.quad	75                              ; 0x4b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.392:              ; @OBJC_METH_VAR_NAME_.392
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.393
_OBJC_SELECTOR_REFERENCES_.393:
	.quad	l_OBJC_METH_VAR_NAME_.392

	.section	__TEXT,__cstring,cstring_literals
l_.str.395:                             ; @.str.395
	.asciz	"[espdemo] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.396
l__unnamed_cfstring_.396:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.395
	.quad	19                              ; 0x13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.397:              ; @OBJC_METH_VAR_NAME_.397
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.398
_OBJC_SELECTOR_REFERENCES_.398:
	.quad	l_OBJC_METH_VAR_NAME_.397

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.399:              ; @OBJC_METH_VAR_NAME_.399
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.400
_OBJC_SELECTOR_REFERENCES_.400:
	.quad	l_OBJC_METH_VAR_NAME_.399

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.401:              ; @OBJC_METH_VAR_NAME_.401
	.asciz	"removeFromSuperlayer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.402
_OBJC_SELECTOR_REFERENCES_.402:
	.quad	l_OBJC_METH_VAR_NAME_.401

	.section	__TEXT,__cstring,cstring_literals
l_.str.404:                             ; @.str.404
	.asciz	"[espdemo] layers teardown: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.405
l__unnamed_cfstring_.405:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.404
	.quad	29                              ; 0x1d

.zerofill __DATA,__bss,_gImageLayerRemote,8,3 ; @gImageLayerRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.406:                             ; @.str.406
	.asciz	"setContents:"

l_.str.408:                             ; @.str.408
	.asciz	"[espdemo] canvas teardown: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.409
l__unnamed_cfstring_.409:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.408
	.quad	29                              ; 0x1d

.zerofill __DATA,__bss,_gCanvasWebViewRemote,8,3 ; @gCanvasWebViewRemote
.zerofill __DATA,__bss,_gCanvasTitleSeen,1,0 ; @gCanvasTitleSeen
	.section	__TEXT,__cstring,cstring_literals
l_.str.411:                             ; @.str.411
	.asciz	"show window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.412
l__unnamed_cfstring_.412:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.411
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"canvas setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.417:                             ; @.str.417
	.asciz	"[espdemo] canvas unavailable: %@; falling back to layers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.418
l__unnamed_cfstring_.418:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.417
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.420:                             ; @.str.420
	.asciz	"image mode setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.421
l__unnamed_cfstring_.421:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.420
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.423:                             ; @.str.423
	.asciz	"layers mode setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.424
l__unnamed_cfstring_.424:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.423
	.quad	21                              ; 0x15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.425:              ; @OBJC_METH_VAR_NAME_.425
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.426
_OBJC_SELECTOR_REFERENCES_.426:
	.quad	l_OBJC_METH_VAR_NAME_.425

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.427:              ; @OBJC_METH_VAR_NAME_.427
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.428
_OBJC_SELECTOR_REFERENCES_.428:
	.quad	l_OBJC_METH_VAR_NAME_.427

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.429"
_OBJC_CLASSLIST_REFERENCES_$_.429:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.430:              ; @OBJC_METH_VAR_NAME_.430
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.431
_OBJC_SELECTOR_REFERENCES_.431:
	.quad	l_OBJC_METH_VAR_NAME_.430

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.432:              ; @OBJC_METH_VAR_NAME_.432
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.433
_OBJC_SELECTOR_REFERENCES_.433:
	.quad	l_OBJC_METH_VAR_NAME_.432

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.434:              ; @OBJC_METH_VAR_NAME_.434
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.435
_OBJC_SELECTOR_REFERENCES_.435:
	.quad	l_OBJC_METH_VAR_NAME_.434

	.section	__TEXT,__cstring,cstring_literals
l_.str.437:                             ; @.str.437
	.asciz	"[espdemo] AXUIPassiveWindow creation failed: %@; using EspDemoWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.438
l__unnamed_cfstring_.438:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.437
	.quad	68                              ; 0x44

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.439"
_OBJC_CLASSLIST_REFERENCES_$_.439:
	.quad	_OBJC_CLASS_$_EspDemoWindow

	.section	__TEXT,__cstring,cstring_literals
l_.str.441:                             ; @.str.441
	.asciz	"EspDemo overlay window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.442
l__unnamed_cfstring_.442:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.441
	.quad	43                              ; 0x2b

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.443"
_OBJC_CLASSLIST_REFERENCES_$_.443:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.444:              ; @OBJC_METH_VAR_NAME_.444
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.445
_OBJC_SELECTOR_REFERENCES_.445:
	.quad	l_OBJC_METH_VAR_NAME_.444

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.446:              ; @OBJC_METH_VAR_NAME_.446
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.447
_OBJC_SELECTOR_REFERENCES_.447:
	.quad	l_OBJC_METH_VAR_NAME_.446

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.448:              ; @OBJC_METH_VAR_NAME_.448
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.449
_OBJC_SELECTOR_REFERENCES_.449:
	.quad	l_OBJC_METH_VAR_NAME_.448

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.450:              ; @OBJC_METH_VAR_NAME_.450
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.451
_OBJC_SELECTOR_REFERENCES_.451:
	.quad	l_OBJC_METH_VAR_NAME_.450

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.452:              ; @OBJC_METH_VAR_NAME_.452
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.453
_OBJC_SELECTOR_REFERENCES_.453:
	.quad	l_OBJC_METH_VAR_NAME_.452

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.454"
_OBJC_CLASSLIST_REFERENCES_$_.454:
	.quad	_OBJC_CLASS_$_EspDemoRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.456:                             ; @.str.456
	.asciz	"EspDemo root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.457
l__unnamed_cfstring_.457:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.456
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.458:              ; @OBJC_METH_VAR_NAME_.458
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.459
_OBJC_SELECTOR_REFERENCES_.459:
	.quad	l_OBJC_METH_VAR_NAME_.458

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.460:              ; @OBJC_METH_VAR_NAME_.460
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.461
_OBJC_SELECTOR_REFERENCES_.461:
	.quad	l_OBJC_METH_VAR_NAME_.460

	.section	__TEXT,__cstring,cstring_literals
l_.str.463:                             ; @.str.463
	.asciz	"EspDemo window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.464
l__unnamed_cfstring_.464:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.463
	.quad	18                              ; 0x12

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.465"
_OBJC_CLASSLIST_REFERENCES_$_.465:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.466:              ; @OBJC_METH_VAR_NAME_.466
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.467
_OBJC_SELECTOR_REFERENCES_.467:
	.quad	l_OBJC_METH_VAR_NAME_.466

	.section	__TEXT,__cstring,cstring_literals
l_.str.469:                             ; @.str.469
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.470
l__unnamed_cfstring_.470:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.469
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.471:              ; @OBJC_METH_VAR_NAME_.471
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.472
_OBJC_SELECTOR_REFERENCES_.472:
	.quad	l_OBJC_METH_VAR_NAME_.471

	.section	__TEXT,__cstring,cstring_literals
l_.str.474:                             ; @.str.474
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.475
l__unnamed_cfstring_.475:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.474
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.477:                             ; @.str.477
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.478
l__unnamed_cfstring_.478:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.477
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.480
__unnamed_array_storage.480:
	.quad	l__unnamed_cfstring_.475
	.quad	l__unnamed_cfstring_.478

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.481
l__unnamed_nsarray_.481:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.480

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.482"
_OBJC_CLASSLIST_REFERENCES_$_.482:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.484:                             ; @.str.484
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.485
l__unnamed_cfstring_.485:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.484
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.486:              ; @OBJC_METH_VAR_NAME_.486
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.487
_OBJC_SELECTOR_REFERENCES_.487:
	.quad	l_OBJC_METH_VAR_NAME_.486

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.488:              ; @OBJC_METH_VAR_NAME_.488
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.489
_OBJC_SELECTOR_REFERENCES_.489:
	.quad	l_OBJC_METH_VAR_NAME_.488

	.section	__TEXT,__cstring,cstring_literals
l_.str.491:                             ; @.str.491
	.asciz	"[espdemo] active scene lookup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.492
l__unnamed_cfstring_.492:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.491
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.493:                             ; @.str.493
	.asciz	"object_getClass"

l_.str.494:                             ; @.str.494
	.asciz	"sched_yield"

l_.str.496:                             ; @.str.496
	.asciz	"[espdemo] forced hitTest nil failed: class=0x%llx zeroIMP=0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.497
l__unnamed_cfstring_.497:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.496
	.quad	64                              ; 0x40

	.section	__TEXT,__cstring,cstring_literals
l_.str.498:                             ; @.str.498
	.asciz	"hitTest:withEvent:"

l_.str.499:                             ; @.str.499
	.asciz	"pointInside:withEvent:"

l_.str.500:                             ; @.str.500
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.501:                             ; @.str.501
	.asciz	"class_replaceMethod"

l_.str.502:                             ; @.str.502
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.504:                             ; @.str.504
	.asciz	"[espdemo] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.505
l__unnamed_cfstring_.505:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.504
	.quad	99                              ; 0x63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.506:              ; @OBJC_METH_VAR_NAME_.506
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.507
_OBJC_SELECTOR_REFERENCES_.507:
	.quad	l_OBJC_METH_VAR_NAME_.506

	.section	__TEXT,__cstring,cstring_literals
l_.str.508:                             ; @.str.508
	.asciz	"class_getName"

l_.str.509:                             ; @.str.509
	.asciz	"class_getInstanceMethod"

l_.str.510:                             ; @.str.510
	.asciz	"method_getImplementation"

l_.str.511:                             ; @.str.511
	.asciz	"UIWindow"

l_.str.512:                             ; @.str.512
	.asciz	"class_getInstanceVariable"

l_.str.513:                             ; @.str.513
	.asciz	"_ignoresHitTest"

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
l_.str.515:                             ; @.str.515
	.asciz	"[espdemo] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@ hitTestIMP=0x%llx uiWindowIMP=0x%llx ignoresHitTestIvar=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.516
l__unnamed_cfstring_.516:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.515
	.quad	174                             ; 0xae

	.section	__TEXT,__cstring,cstring_literals
l_.str.518:                             ; @.str.518
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.519
l__unnamed_cfstring_.519:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.518
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.521:                             ; @.str.521
	.asciz	"WKWebView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.522
l__unnamed_cfstring_.522:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.521
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.524:                             ; @.str.524
	.asciz	"WKWebViewConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.525
l__unnamed_cfstring_.525:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.524
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.526:                             ; @.str.526
	.asciz	"dlopen"

l_.str.527:                             ; @.str.527
	.asciz	"/System/Library/Frameworks/WebKit.framework/WebKit"

l_.str.529:                             ; @.str.529
	.asciz	"[espdemo] canvas: WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	108                             ; 0x6c

	.section	__TEXT,__cstring,cstring_literals
l_.str.531:                             ; @.str.531
	.asciz	"yes"

l_.str.532:                             ; @.str.532
	.asciz	"no"

l_.str.534:                             ; @.str.534
	.asciz	"WKWebView is not available in SpringBoard (WebKit could not be loaded)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.535
l__unnamed_cfstring_.535:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.534
	.quad	70                              ; 0x46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.536:              ; @OBJC_METH_VAR_NAME_.536
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.537
_OBJC_SELECTOR_REFERENCES_.537:
	.quad	l_OBJC_METH_VAR_NAME_.536

	.section	__TEXT,__cstring,cstring_literals
l_.str.539:                             ; @.str.539
	.asciz	"WKWebViewConfiguration could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.540
l__unnamed_cfstring_.540:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.539
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.541:              ; @OBJC_METH_VAR_NAME_.541
	.asciz	"initWithFrame:configuration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.542
_OBJC_SELECTOR_REFERENCES_.542:
	.quad	l_OBJC_METH_VAR_NAME_.541

	.section	__TEXT,__cstring,cstring_literals
l_.str.544:                             ; @.str.544
	.asciz	"WKWebView -initWithFrame:configuration: returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.545
l__unnamed_cfstring_.545:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.544
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.546:              ; @OBJC_METH_VAR_NAME_.546
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.547
_OBJC_SELECTOR_REFERENCES_.547:
	.quad	l_OBJC_METH_VAR_NAME_.546

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.548:              ; @OBJC_METH_VAR_NAME_.548
	.asciz	"setScrollEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.549
_OBJC_SELECTOR_REFERENCES_.549:
	.quad	l_OBJC_METH_VAR_NAME_.548

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.550:              ; @OBJC_METH_VAR_NAME_.550
	.asciz	"panGestureRecognizer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.551
_OBJC_SELECTOR_REFERENCES_.551:
	.quad	l_OBJC_METH_VAR_NAME_.550

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.552:              ; @OBJC_METH_VAR_NAME_.552
	.asciz	"setEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.553
_OBJC_SELECTOR_REFERENCES_.553:
	.quad	l_OBJC_METH_VAR_NAME_.552

	.section	__TEXT,__cstring,cstring_literals
l_.str.555:                             ; @.str.555
	.asciz	"[espdemo] canvas: scrollView setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.556
l__unnamed_cfstring_.556:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.555
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gCanvasStartTime,8,3 ; @gCanvasStartTime
.zerofill __DATA,__bss,_gLastTitlePoll,8,3 ; @gLastTitlePoll
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.557:              ; @OBJC_METH_VAR_NAME_.557
	.asciz	"loadHTMLString:baseURL:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.558
_OBJC_SELECTOR_REFERENCES_.558:
	.quad	l_OBJC_METH_VAR_NAME_.557

	.section	__TEXT,__cstring,cstring_literals
l_.str.560:                             ; @.str.560
	.asciz	"[espdemo] canvas: WKWebView created id=0x%llx bounds=%.0fx%.0f html=%lu chars"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.561
l__unnamed_cfstring_.561:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.560
	.quad	77                              ; 0x4d

	.section	__TEXT,__cstring,cstring_literals
l_.str.563:                             ; @.str.563
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.564
l__unnamed_cfstring_.564:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.563
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.566:                             ; @.str.566
	.asciz	"<!doctype html><html><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1'><style>html,body{margin:0;padding:0;width:100%;height:100%;background:transparent;overflow:hidden}canvas{display:block;width:100vw;height:100vh;background:transparent}</style></head><body><canvas id='c'></canvas><script>var c=document.getElementById('c'),g=c.getContext('2d'),DPR=window.devicePixelRatio||1,W=0,H=0;function fit(){W=window.innerWidth;H=window.innerHeight;c.width=Math.max(1,Math.floor(W*DPR));c.height=Math.max(1,Math.floor(H*DPR));g.setTransform(DPR,0,0,DPR,0,0);}fit();window.addEventListener('resize',fit);var C=['#ff453a','#ff9f0a','#ffd60a','#30d158','#64d2ff','#bf5af2'];var E=[],raf=60,drawAvg=0,last=performance.now(),acc=0,cnt=0,titleT=0;window.__espDraw=function(a){E=a;};window.__espStats=function(){return {fps:raf,draw:drawAvg,n:E.length};};function frame(t){var dt=t-last;last=t;var t0=performance.now();g.clearRect(0,0,W,H);for(var i=0;i<E.length;i++){var e=E[i];g.lineWidth=1;g.strokeStyle='rgba(255,255,255,0.45)';g.beginPath();g.moveTo(W/2,H);g.lineTo(e.x+e.w/2,e.y+e.h);g.stroke();g.lineWidth=1.5;g.strokeStyle=C[i%C.length];g.strokeRect(e.x,e.y,e.w,e.h);g.fillStyle='rgba(0,0,0,0.55)';g.fillRect(e.x,e.y-7,e.w,4);g.fillStyle=e.hp>0.5?'#30d158':(e.hp>0.25?'#ffd60a':'#ff453a');g.fillRect(e.x,e.y-7,e.w*e.hp,4);g.font='bold 11px -apple-system,Helvetica';g.fillStyle='#ffffff';g.fillText('E'+(i+1)+' '+e.d+'m',e.x,e.y-10);}var t1=performance.now();var d=t1-t0;drawAvg=drawAvg?drawAvg*0.8+d*0.2:d;if(dt>0){acc+=dt;cnt++;}if(t-titleT>500){raf=acc>0?cnt*1000/acc:60;acc=0;cnt=0;titleT=t;document.title='fps='+raf.toFixed(1)+';draw='+drawAvg.toFixed(2)+';n='+E.length;}g.font='12px Menlo,monospace';g.fillStyle='#ffffff';g.fillText('ESP canvas '+raf.toFixed(1)+'fps draw '+drawAvg.toFixed(1)+'ms n='+E.length,10,76);requestAnimationFrame(frame);}requestAnimationFrame(frame);</script></body></html>"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.567
l__unnamed_cfstring_.567:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.566
	.quad	1959                            ; 0x7a7

.zerofill __DATA,__bss,_gImageColorSpace,8,3 ; @gImageColorSpace
.zerofill __DATA,__bss,_gImageTooBigWarned,1,0 ; @gImageTooBigWarned
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.568"
_OBJC_CLASSLIST_REFERENCES_$_.568:
	.quad	_OBJC_CLASS_$_CALayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.569:              ; @OBJC_METH_VAR_NAME_.569
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.570
_OBJC_SELECTOR_REFERENCES_.570:
	.quad	l_OBJC_METH_VAR_NAME_.569

	.section	__TEXT,__cstring,cstring_literals
l_.str.572:                             ; @.str.572
	.asciz	"resize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.573
l__unnamed_cfstring_.573:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.572
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.574:              ; @OBJC_METH_VAR_NAME_.574
	.asciz	"setContentsGravity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.575
_OBJC_SELECTOR_REFERENCES_.575:
	.quad	l_OBJC_METH_VAR_NAME_.574

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.576:              ; @OBJC_METH_VAR_NAME_.576
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.577
_OBJC_SELECTOR_REFERENCES_.577:
	.quad	l_OBJC_METH_VAR_NAME_.576

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.578:              ; @OBJC_METH_VAR_NAME_.578
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.579
_OBJC_SELECTOR_REFERENCES_.579:
	.quad	l_OBJC_METH_VAR_NAME_.578

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.580"
_OBJC_CLASSLIST_REFERENCES_$_.580:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.581:              ; @OBJC_METH_VAR_NAME_.581
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.582
_OBJC_SELECTOR_REFERENCES_.582:
	.quad	l_OBJC_METH_VAR_NAME_.581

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
l_OBJC_METH_VAR_NAME_.583:              ; @OBJC_METH_VAR_NAME_.583
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.584
_OBJC_SELECTOR_REFERENCES_.584:
	.quad	l_OBJC_METH_VAR_NAME_.583

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.585:              ; @OBJC_METH_VAR_NAME_.585
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.586
_OBJC_SELECTOR_REFERENCES_.586:
	.quad	l_OBJC_METH_VAR_NAME_.585

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.587:              ; @OBJC_METH_VAR_NAME_.587
	.asciz	"colorWithWhite:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.588
_OBJC_SELECTOR_REFERENCES_.588:
	.quad	l_OBJC_METH_VAR_NAME_.587

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.589:              ; @OBJC_METH_VAR_NAME_.589
	.asciz	"whiteColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.590
_OBJC_SELECTOR_REFERENCES_.590:
	.quad	l_OBJC_METH_VAR_NAME_.589

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.591"
_OBJC_CLASSLIST_REFERENCES_$_.591:
	.quad	_OBJC_CLASS_$_UILabel

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.592"
_OBJC_CLASSLIST_REFERENCES_$_.592:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.593:              ; @OBJC_METH_VAR_NAME_.593
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.594
_OBJC_SELECTOR_REFERENCES_.594:
	.quad	l_OBJC_METH_VAR_NAME_.593

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.595:              ; @OBJC_METH_VAR_NAME_.595
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.596
_OBJC_SELECTOR_REFERENCES_.596:
	.quad	l_OBJC_METH_VAR_NAME_.595

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.597:              ; @OBJC_METH_VAR_NAME_.597
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.598
_OBJC_SELECTOR_REFERENCES_.598:
	.quad	l_OBJC_METH_VAR_NAME_.597

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.599:              ; @OBJC_METH_VAR_NAME_.599
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.600
_OBJC_SELECTOR_REFERENCES_.600:
	.quad	l_OBJC_METH_VAR_NAME_.599

	.section	__TEXT,__cstring,cstring_literals
l_.str.602:                             ; @.str.602
	.asciz	"ESP layers waiting... n=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.603
l__unnamed_cfstring_.603:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.602
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.604:              ; @OBJC_METH_VAR_NAME_.604
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.605
_OBJC_SELECTOR_REFERENCES_.605:
	.quad	l_OBJC_METH_VAR_NAME_.604

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.606:              ; @OBJC_METH_VAR_NAME_.606
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.607
_OBJC_SELECTOR_REFERENCES_.607:
	.quad	l_OBJC_METH_VAR_NAME_.606

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.608:              ; @OBJC_METH_VAR_NAME_.608
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.609
_OBJC_SELECTOR_REFERENCES_.609:
	.quad	l_OBJC_METH_VAR_NAME_.608

	.section	__TEXT,__cstring,cstring_literals
l_.str.611:                             ; @.str.611
	.asciz	"layers setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.612
l__unnamed_cfstring_.612:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.611
	.quad	16                              ; 0x10

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.613"
_OBJC_CLASSLIST_REFERENCES_$_.613:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.614:              ; @OBJC_METH_VAR_NAME_.614
	.asciz	"setBorderWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.615
_OBJC_SELECTOR_REFERENCES_.615:
	.quad	l_OBJC_METH_VAR_NAME_.614

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.616:              ; @OBJC_METH_VAR_NAME_.616
	.asciz	"setBorderColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.617
_OBJC_SELECTOR_REFERENCES_.617:
	.quad	l_OBJC_METH_VAR_NAME_.616

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.618"
_OBJC_CLASSLIST_REFERENCES_$_.618:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.619:              ; @OBJC_METH_VAR_NAME_.619
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.620
_OBJC_SELECTOR_REFERENCES_.620:
	.quad	l_OBJC_METH_VAR_NAME_.619

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.621:              ; @OBJC_METH_VAR_NAME_.621
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.622
_OBJC_SELECTOR_REFERENCES_.622:
	.quad	l_OBJC_METH_VAR_NAME_.621

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.623:              ; @OBJC_METH_VAR_NAME_.623
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.624
_OBJC_SELECTOR_REFERENCES_.624:
	.quad	l_OBJC_METH_VAR_NAME_.623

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
l_.str.626:                             ; @.str.626
	.asciz	"could not create EspDemo timer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.627
l__unnamed_cfstring_.627:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.626
	.quad	30                              ; 0x1e

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.629
___block_literal_global.629:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___esp_schedule_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.631:                             ; @.str.631
	.asciz	"[espdemo] memory footprint %d MB exceeds safety limit %d MB: stopping demo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.632
l__unnamed_cfstring_.632:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.631
	.quad	74                              ; 0x4a

	.section	__TEXT,__cstring,cstring_literals
l_.str.634:                             ; @.str.634
	.asciz	"[espdemo] mode=layers fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d primitives=%d layers=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.635
l__unnamed_cfstring_.635:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.634
	.quad	93                              ; 0x5d

	.section	__TEXT,__cstring,cstring_literals
l_.str.637:                             ; @.str.637
	.asciz	"[espdemo] mode=image fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d render_ms=%.2f encode_ms=%.2f xfer_ms=%.2f png_bytes=%lu scale=%.2f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.638
l__unnamed_cfstring_.638:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.637
	.quad	136                             ; 0x88

	.section	__TEXT,__cstring,cstring_literals
l_.str.640:                             ; @.str.640
	.asciz	"[espdemo] mode=canvas fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d loop_fps=%.1f js_fps=%.1f js_draw_ms=%.2f send_ms=%.2f dropped_sends=%lu"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.641
l__unnamed_cfstring_.641:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.640
	.quad	142                             ; 0x8e

	.section	__TEXT,__cstring,cstring_literals
l_.str.643:                             ; @.str.643
	.asciz	"canvas WebContent did not report a title/ready state within 6 s (WebKit/WebContent may be unavailable in SpringBoard)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.644
l__unnamed_cfstring_.644:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.643
	.quad	117                             ; 0x75

	.section	__TEXT,__cstring,cstring_literals
l_.str.646:                             ; @.str.646
	.asciz	"[espdemo] canvas: %@; falling back to layers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.647
l__unnamed_cfstring_.647:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.646
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.649:                             ; @.str.649
	.asciz	"fallback from canvas to layers failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.650
l__unnamed_cfstring_.650:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.649
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.652:                             ; @.str.652
	.asciz	"[espdemo] mode switched: requested=canvas actual=layers fallback=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.653
l__unnamed_cfstring_.653:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.652
	.quad	67                              ; 0x43

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.654"
_OBJC_CLASSLIST_REFERENCES_$_.654:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.655:              ; @OBJC_METH_VAR_NAME_.655
	.asciz	"bezierPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.656
_OBJC_SELECTOR_REFERENCES_.656:
	.quad	l_OBJC_METH_VAR_NAME_.655

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.657:              ; @OBJC_METH_VAR_NAME_.657
	.asciz	"moveToPoint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.658
_OBJC_SELECTOR_REFERENCES_.658:
	.quad	l_OBJC_METH_VAR_NAME_.657

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.659:              ; @OBJC_METH_VAR_NAME_.659
	.asciz	"addLineToPoint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.660
_OBJC_SELECTOR_REFERENCES_.660:
	.quad	l_OBJC_METH_VAR_NAME_.659

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.661:              ; @OBJC_METH_VAR_NAME_.661
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.662
_OBJC_SELECTOR_REFERENCES_.662:
	.quad	l_OBJC_METH_VAR_NAME_.661

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.663:              ; @OBJC_METH_VAR_NAME_.663
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.664
_OBJC_SELECTOR_REFERENCES_.664:
	.quad	l_OBJC_METH_VAR_NAME_.663

	.section	__TEXT,__cstring,cstring_literals
l_.str.666:                             ; @.str.666
	.asciz	"E%02d %dm"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.667
l__unnamed_cfstring_.667:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.666
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.669:                             ; @.str.669
	.asciz	"layers frame: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.670
l__unnamed_cfstring_.670:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.669
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.671:                             ; @.str.671
	.asciz	"E%02d %dm"

l_.str.672:                             ; @.str.672
	.asciz	"ESP image %.1ffps draw %.1fms n=%d"

l_.str.674:                             ; @.str.674
	.asciz	"[espdemo] image: PNG %lu bytes exceeds Bridge NSData limit (%u); lowering bitmap scale to %.2f (content is stretched to the full window)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.675
l__unnamed_cfstring_.675:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.674
	.quad	136                             ; 0x88

	.section	__TEXT,__cstring,cstring_literals
l_.str.677:                             ; @.str.677
	.asciz	"[espdemo] image: PNG %lu bytes still exceeds Bridge NSData limit at scale %.2f; frame skipped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.678
l__unnamed_cfstring_.678:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.677
	.quad	93                              ; 0x5d

	.section	__TEXT,__cstring,cstring_literals
l_.str.679:                             ; @.str.679
	.asciz	"UIImage"

l_.str.680:                             ; @.str.680
	.asciz	"imageWithData:"

l_.str.681:                             ; @.str.681
	.asciz	"CGImage"

l_.str.683:                             ; @.str.683
	.asciz	"Helvetica-Bold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.684
l__unnamed_cfstring_.684:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.683
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.686:                             ; @.str.686
	.asciz	"[espdemo] canvas: starting per-frame data push after %.1f s (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.687
l__unnamed_cfstring_.687:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.686
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.689:                             ; @.str.689
	.asciz	"seen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.690
l__unnamed_cfstring_.690:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.689
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.692:                             ; @.str.692
	.asciz	"not yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.693
l__unnamed_cfstring_.693:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.692
	.quad	7                               ; 0x7

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.694"
_OBJC_CLASSLIST_REFERENCES_$_.694:
	.quad	_OBJC_CLASS_$_NSMutableString

	.section	__TEXT,__cstring,cstring_literals
l_.str.696:                             ; @.str.696
	.asciz	"__espDraw(["

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.697
l__unnamed_cfstring_.697:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.696
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.698:              ; @OBJC_METH_VAR_NAME_.698
	.asciz	"stringWithString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.699
_OBJC_SELECTOR_REFERENCES_.699:
	.quad	l_OBJC_METH_VAR_NAME_.698

	.section	__TEXT,__cstring,cstring_literals
l_.str.701:                             ; @.str.701
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.702
l__unnamed_cfstring_.702:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.701
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.703:              ; @OBJC_METH_VAR_NAME_.703
	.asciz	"appendString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.704
_OBJC_SELECTOR_REFERENCES_.704:
	.quad	l_OBJC_METH_VAR_NAME_.703

	.section	__TEXT,__cstring,cstring_literals
l_.str.706:                             ; @.str.706
	.asciz	"{\"x\":%.1f,\"y\":%.1f,\"w\":%.1f,\"h\":%.1f,\"d\":%d,\"hp\":%.2f}"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.707
l__unnamed_cfstring_.707:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.706
	.quad	54                              ; 0x36

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.708:              ; @OBJC_METH_VAR_NAME_.708
	.asciz	"appendFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.709
_OBJC_SELECTOR_REFERENCES_.709:
	.quad	l_OBJC_METH_VAR_NAME_.708

	.section	__TEXT,__cstring,cstring_literals
l_.str.711:                             ; @.str.711
	.asciz	"]);"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.712
l__unnamed_cfstring_.712:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.711
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.713:              ; @OBJC_METH_VAR_NAME_.713
	.asciz	"evaluateJavaScript:completionHandler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.714
_OBJC_SELECTOR_REFERENCES_.714:
	.quad	l_OBJC_METH_VAR_NAME_.713

	.section	__TEXT,__cstring,cstring_literals
l_.str.716:                             ; @.str.716
	.asciz	"evaluateJavaScript: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.717
l__unnamed_cfstring_.717:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.716
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.719:                             ; @.str.719
	.asciz	"[espdemo] canvas: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.720
l__unnamed_cfstring_.720:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.719
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.721:              ; @OBJC_METH_VAR_NAME_.721
	.asciz	"title"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.722
_OBJC_SELECTOR_REFERENCES_.722:
	.quad	l_OBJC_METH_VAR_NAME_.721

	.section	__TEXT,__cstring,cstring_literals
l_.str.724:                             ; @.str.724
	.asciz	"[espdemo] canvas: WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.725
l__unnamed_cfstring_.725:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.724
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.727:                             ; @.str.727
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.728
l__unnamed_cfstring_.728:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.727
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.729:              ; @OBJC_METH_VAR_NAME_.729
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.730
_OBJC_SELECTOR_REFERENCES_.730:
	.quad	l_OBJC_METH_VAR_NAME_.729

	.section	__TEXT,__cstring,cstring_literals
l_.str.732:                             ; @.str.732
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.733
l__unnamed_cfstring_.733:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.732
	.quad	1                               ; 0x1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.734"
_OBJC_CLASSLIST_REFERENCES_$_.734:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.735:              ; @OBJC_METH_VAR_NAME_.735
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.736
_OBJC_SELECTOR_REFERENCES_.736:
	.quad	l_OBJC_METH_VAR_NAME_.735

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.737:              ; @OBJC_METH_VAR_NAME_.737
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.738
_OBJC_SELECTOR_REFERENCES_.738:
	.quad	l_OBJC_METH_VAR_NAME_.737

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.739:              ; @OBJC_METH_VAR_NAME_.739
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.740
_OBJC_SELECTOR_REFERENCES_.740:
	.quad	l_OBJC_METH_VAR_NAME_.739

	.section	__TEXT,__cstring,cstring_literals
l_.str.742:                             ; @.str.742
	.asciz	"draw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.743
l__unnamed_cfstring_.743:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.742
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.745:                             ; @.str.745
	.asciz	"n"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.746
l__unnamed_cfstring_.746:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.745
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.748:                             ; @.str.748
	.asciz	"ESP layers %.1ffps draw %.1fms n=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.749
l__unnamed_cfstring_.749:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.748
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
