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
	tbz	x16, #62, Ltmp1063
	brk	#0xc471
Ltmp1063:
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
	tbz	x16, #62, Ltmp1064
	brk	#0xc471
Ltmp1064:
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
	adrp	x26, _gLastTitleChange@PAGE
	ldr	d0, [x26, _gLastTitleChange@PAGEOFF]
	fcmp	d0, #0.0
	b.le	LBB5_2
; %bb.1:
	ldr	x24, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_CACurrentMediaTime
	ldr	d1, [x26, _gLastTitleChange@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.172@PAGE
Lloh101:
	add	x3, x3, l__unnamed_cfstring_.172@PAGEOFF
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
	adrp	x3, l__unnamed_cfstring_.172@PAGE
Lloh105:
	add	x3, x3, l__unnamed_cfstring_.172@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
LBB5_3:
Lloh106:
	adrp	x8, _gCanvasError@PAGE
Lloh107:
	ldr	x8, [x8, _gCanvasError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x25, x8, eq
Lloh108:
	adrp	x3, l__unnamed_cfstring_.175@PAGE
Lloh109:
	add	x3, x3, l__unnamed_cfstring_.175@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh110:
	adrp	x8, _gFallbackNote@PAGE
Lloh111:
	ldr	x8, [x8, _gFallbackNote@PAGEOFF]
	cmp	x8, #0
	csel	x2, x25, x8, eq
Lloh112:
	adrp	x3, l__unnamed_cfstring_.178@PAGE
Lloh113:
	add	x3, x3, l__unnamed_cfstring_.178@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh114:
	adrp	x8, _gLastError@PAGE
Lloh115:
	ldr	x8, [x8, _gLastError@PAGEOFF]
	cmp	x8, #0
	csel	x2, x25, x8, eq
Lloh116:
	adrp	x3, l__unnamed_cfstring_.181@PAGE
Lloh117:
	add	x3, x3, l__unnamed_cfstring_.181@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.184@PAGE
Lloh121:
	add	x3, x3, l__unnamed_cfstring_.184@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.187@PAGE
Lloh125:
	add	x3, x3, l__unnamed_cfstring_.187@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.190@PAGE
Lloh129:
	add	x3, x3, l__unnamed_cfstring_.190@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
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
	adrp	x3, l__unnamed_cfstring_.193@PAGE
Lloh133:
	add	x3, x3, l__unnamed_cfstring_.193@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
Lloh134:
	adrp	x2, l__unnamed_nsconstantintegernumber_.195@PAGE
Lloh135:
	add	x2, x2, l__unnamed_nsconstantintegernumber_.195@PAGEOFF
Lloh136:
	adrp	x3, l__unnamed_cfstring_.198@PAGE
Lloh137:
	add	x3, x3, l__unnamed_cfstring_.198@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	adrp	x23, _gWin@PAGE
	ldr	x0, [x23, _gWin@PAGEOFF]
	cbz	x0, LBB5_29
; %bb.4:
Lloh138:
	adrp	x8, _gRoot@PAGE
Lloh139:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB5_29
; %bb.5:
Ltmp0:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp1:
; %bb.6:
Lloh140:
	adrp	x8, l__unnamed_cfstring_.201@PAGE
Lloh141:
	add	x8, x8, l__unnamed_cfstring_.201@PAGEOFF
	str	x8, [sp, #48]
Lloh142:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh143:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x0, LBB5_8
; %bb.7:
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh145:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
Ltmp2:
	bl	_objc_msgSend
Ltmp3:
LBB5_8:
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp4:
	str	x0, [sp]
Lloh148:
	adrp	x2, l__unnamed_cfstring_.204@PAGE
Lloh149:
	add	x2, x2, l__unnamed_cfstring_.204@PAGEOFF
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp5:
; %bb.9:
Lloh150:
	adrp	x8, l__unnamed_cfstring_.211@PAGE
Lloh151:
	add	x8, x8, l__unnamed_cfstring_.211@PAGEOFF
Lloh152:
	adrp	x9, l__unnamed_cfstring_.214@PAGE
Lloh153:
	add	x9, x9, l__unnamed_cfstring_.214@PAGEOFF
	ldr	x10, [sp, #32]                  ; 8-byte Folded Reload
	stp	x10, x9, [sp, #96]
Lloh154:
	adrp	x9, l__unnamed_cfstring_.217@PAGE
Lloh155:
	add	x9, x9, l__unnamed_cfstring_.217@PAGEOFF
	stp	x8, x9, [sp, #56]
	ldr	x25, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x23, _gWin@PAGEOFF]
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.219@PAGE
Lloh157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.219@PAGEOFF]
Ltmp6:
	bl	_objc_msgSend
Ltmp7:
; %bb.10:
Ltmp8:
	mov	x0, x25
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp9:
; %bb.11:
Lloh158:
	adrp	x8, l__unnamed_cfstring_.222@PAGE
Lloh159:
	add	x8, x8, l__unnamed_cfstring_.222@PAGEOFF
	ldr	x9, [sp, #24]                   ; 8-byte Folded Reload
	str	x9, [sp, #112]
	str	x8, [sp, #72]
	ldr	x25, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x23, _gWin@PAGEOFF]
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
Ltmp10:
	bl	_objc_msgSend
Ltmp11:
; %bb.12:
	mov	x2, x0
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh163:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
Ltmp12:
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp13:
; %bb.13:
Lloh164:
	adrp	x8, l__unnamed_cfstring_.229@PAGE
Lloh165:
	add	x8, x8, l__unnamed_cfstring_.229@PAGEOFF
	ldr	x9, [sp, #16]                   ; 8-byte Folded Reload
	str	x9, [sp, #120]
	str	x8, [sp, #80]
	ldr	x27, [x28, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [x23, _gWin@PAGEOFF]
Lloh166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
Ltmp14:
	bl	_objc_msgSend
Ltmp15:
; %bb.14:
Ltmp16:
	mov	x2, x0
	mov	x0, x27
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp17:
; %bb.15:
	mov	x26, x0
Lloh168:
	adrp	x8, l__unnamed_cfstring_.234@PAGE
Lloh169:
	add	x8, x8, l__unnamed_cfstring_.234@PAGEOFF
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
; %bb.16:
	mov.16b	v8, v0
	ldr	d0, [x23, _gBounds.0@PAGEOFF]
	ldr	d1, [x24, _gBounds.1@PAGEOFF]
	ldr	d2, [x22, _gBounds.2@PAGEOFF]
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
Ltmp20:
	bl	_CGRectGetMidY
Ltmp21:
; %bb.17:
	mov.16b	v1, v0
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.235@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.235@PAGEOFF]
Ltmp22:
	mov	x0, x27
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp23:
; %bb.18:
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
; %bb.19:
	mov	x21, x0
	str	x0, [sp, #136]
Lloh172:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh173:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
Ltmp26:
	add	x2, sp, #96
	add	x3, sp, #48
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp27:
; %bb.20:
Ltmp28:
	mov	x28, x0
Lloh176:
	adrp	x3, l__unnamed_cfstring_.238@PAGE
Lloh177:
	add	x3, x3, l__unnamed_cfstring_.238@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	mov	x2, x28
	bl	_objc_msgSend
Ltmp29:
; %bb.21:
Ltmp36:
	mov	x0, x28
	bl	_objc_release
Ltmp37:
; %bb.22:
Ltmp38:
	mov	x0, x21
	bl	_objc_release
Ltmp39:
; %bb.23:
Ltmp40:
	mov	x0, x27
	bl	_objc_release
Ltmp41:
; %bb.24:
Ltmp42:
	mov	x0, x26
	bl	_objc_release
Ltmp43:
; %bb.25:
Ltmp44:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp45:
; %bb.26:
Ltmp46:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp47:
; %bb.27:
Ltmp48:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp49:
; %bb.28:
Ltmp50:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp51:
	b	LBB5_30
LBB5_29:
Lloh178:
	adrp	x2, ___NSDictionary0__struct@GOTPAGE
Lloh179:
	ldr	x2, [x2, ___NSDictionary0__struct@GOTPAGEOFF]
Lloh180:
	adrp	x3, l__unnamed_cfstring_.238@PAGE
Lloh181:
	add	x3, x3, l__unnamed_cfstring_.238@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
LBB5_30:
Ltmp52:
Lloh182:
	adrp	x2, l__unnamed_nsarray_@PAGE
Lloh183:
	add	x2, x2, l__unnamed_nsarray_@PAGEOFF
Lloh184:
	adrp	x3, l__unnamed_cfstring_.279@PAGE
Lloh185:
	add	x3, x3, l__unnamed_cfstring_.279@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp53:
; %bb.31:
	ldur	x8, [x29, #-112]
Lloh186:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh187:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh188:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_33
; %bb.32:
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
	tbz	x16, #62, Ltmp1065
	brk	#0xc471
Ltmp1065:
	b	_objc_autoreleaseReturnValue
LBB5_33:
	bl	___stack_chk_fail
LBB5_34:
Ltmp30:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB5_40
; %bb.35:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp31:
Lloh189:
	adrp	x2, ___NSDictionary0__struct@GOTPAGE
Lloh190:
	ldr	x2, [x2, ___NSDictionary0__struct@GOTPAGEOFF]
Lloh191:
	adrp	x3, l__unnamed_cfstring_.238@PAGE
Lloh192:
	add	x3, x3, l__unnamed_cfstring_.238@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp32:
; %bb.36:
Ltmp34:
	mov	x0, x21
	bl	_objc_release
Ltmp35:
; %bb.37:
	bl	_objc_end_catch
	b	LBB5_30
LBB5_38:
Ltmp33:
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB5_40
LBB5_39:
Ltmp54:
	mov	x21, x0
LBB5_40:
	mov	x0, x21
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
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpAdd	Lloh148, Lloh149
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpAdd	Lloh154, Lloh155
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpAdd	Lloh150, Lloh151
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpAdd	Lloh158, Lloh159
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpAdd	Lloh164, Lloh165
	.loh AdrpAdd	Lloh168, Lloh169
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpAdrp	Lloh172, Lloh174
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpLdrGot	Lloh178, Lloh179
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpAdd	Lloh182, Lloh183
	.loh AdrpLdrGotLdr	Lloh186, Lloh187, Lloh188
	.loh AdrpAdd	Lloh191, Lloh192
	.loh AdrpLdrGot	Lloh189, Lloh190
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
Ltmp1066:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1066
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
Lloh193:
	adrp	x8, _esp_init_defaults.once@PAGE
Lloh194:
	ldr	x8, [x8, _esp_init_defaults.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB6_10
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB6_2:
Lloh195:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh196:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh197:
	ldr	w8, [x8]
	str	x8, [sp]
Lloh198:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh199:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp55:
Lloh200:
	adrp	x0, l_.str.5@PAGE
Lloh201:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh202:
	adrp	x1, ___block_literal_global@PAGE
Lloh203:
	add	x1, x1, ___block_literal_global@PAGEOFF
	bl	_rl_pref_changed
Ltmp56:
; %bb.3:
Ltmp57:
Lloh204:
	adrp	x0, l_.str.5@PAGE
Lloh205:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh206:
	adrp	x1, l_.str.7@PAGE
Lloh207:
	add	x1, x1, l_.str.7@PAGEOFF
	bl	_rl_pref_bool
Ltmp58:
; %bb.4:
	cbz	w0, LBB6_9
; %bb.5:
Ltmp59:
Lloh208:
	adrp	x0, l__unnamed_cfstring_.10@PAGE
Lloh209:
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
Lloh210:
	adrp	x0, ___block_literal_global.12@PAGE
Lloh211:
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
	tbz	x16, #62, Ltmp1067
	brk	#0xc471
Ltmp1067:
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
Lloh212:
	adrp	x0, l__unnamed_cfstring_.18@PAGE
Lloh213:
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
	tbz	x16, #62, Ltmp1068
	brk	#0xc471
Ltmp1068:
	b	_objc_end_catch
LBB6_14:
Ltmp68:
	mov	x19, x0
	bl	_objc_end_catch
LBB6_15:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpAdd	Lloh202, Lloh203
	.loh AdrpAdd	Lloh200, Lloh201
	.loh AdrpAdd	Lloh198, Lloh199
	.loh AdrpLdrGotLdr	Lloh195, Lloh196, Lloh197
	.loh AdrpAdd	Lloh206, Lloh207
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpAdd	Lloh208, Lloh209
	.loh AdrpAdd	Lloh210, Lloh211
	.loh AdrpAdd	Lloh212, Lloh213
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
Ltmp1069:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1069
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
Lloh214:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh215:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh216:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x8, _gRunning@PAGE
	ldrb	w8, [x8, _gRunning@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB7_5
; %bb.1:
Lloh217:
	adrp	x0, l_.str.5@PAGE
Lloh218:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh219:
	adrp	x1, l_.str.280@PAGE
Lloh220:
	add	x1, x1, l_.str.280@PAGEOFF
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh221:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh222:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB7_3
; %bb.2:
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbnz	x0, LBB7_4
LBB7_3:
Lloh225:
	adrp	x8, _gRequestedMode@PAGE
Lloh226:
	ldr	x8, [x8, _gRequestedMode@PAGEOFF]
Lloh227:
	adrp	x9, l__unnamed_cfstring_.54@PAGE
Lloh228:
	add	x9, x9, l__unnamed_cfstring_.54@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x20
	bl	_objc_release
	mov	x20, x19
LBB7_4:
Lloh229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh230:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh231:
	adrp	x20, l_.str.5@PAGE
Lloh232:
	add	x20, x20, l_.str.5@PAGEOFF
Lloh233:
	adrp	x1, l_.str.281@PAGE
Lloh234:
	add	x1, x1, l_.str.281@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_double
	fcvtzs	w8, d0
Lloh235:
	adrp	x9, _gEntities@PAGE
Lloh236:
	ldr	w9, [x9, _gEntities@PAGEOFF]
	cmp	w8, #1
	csel	w21, w9, w8, lt
Lloh237:
	adrp	x1, l_.str.282@PAGE
Lloh238:
	add	x1, x1, l_.str.282@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_double
	fcvtzs	w8, d0
Lloh239:
	adrp	x9, _gTargetFPS@PAGE
Lloh240:
	ldr	w9, [x9, _gTargetFPS@PAGEOFF]
	cmp	w8, #1
	csel	w22, w9, w8, lt
Lloh241:
	adrp	x1, l_.str.283@PAGE
Lloh242:
	add	x1, x1, l_.str.283@PAGEOFF
	mov	x0, x20
	bl	_rl_pref_bool
	mov	x20, x0
Lloh243:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh244:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
Lloh245:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh246:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh247:
	adrp	x10, l__unnamed_cfstring_.48@PAGE
Lloh248:
	add	x10, x10, l__unnamed_cfstring_.48@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh249:
	adrp	x8, l__unnamed_cfstring_.93@PAGE
Lloh250:
	add	x8, x8, l__unnamed_cfstring_.93@PAGEOFF
	stp	x9, x19, [sp, #48]
	str	x8, [sp, #24]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh252:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #64]
Lloh253:
	adrp	x8, l__unnamed_cfstring_.96@PAGE
Lloh254:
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
Lloh255:
	adrp	x8, l__unnamed_cfstring_.99@PAGE
Lloh256:
	add	x8, x8, l__unnamed_cfstring_.99@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh258:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #80]
Lloh259:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh260:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh262:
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
Lloh263:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh264:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh265:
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
	.loh AdrpLdrGotLdr	Lloh214, Lloh215, Lloh216
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpAdd	Lloh227, Lloh228
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpAdrp	Lloh259, Lloh261
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpAdd	Lloh255, Lloh256
	.loh AdrpAdd	Lloh253, Lloh254
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpAdd	Lloh249, Lloh250
	.loh AdrpAdd	Lloh247, Lloh248
	.loh AdrpLdrGot	Lloh245, Lloh246
	.loh AdrpAdd	Lloh243, Lloh244
	.loh AdrpAdd	Lloh241, Lloh242
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpAdd	Lloh237, Lloh238
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpAdd	Lloh233, Lloh234
	.loh AdrpAdd	Lloh231, Lloh232
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpLdrGotLdr	Lloh263, Lloh264, Lloh265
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
Lloh266:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh267:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh268:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
Ltmp69:
Lloh269:
	adrp	x0, l_.str.5@PAGE
Lloh270:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh271:
	adrp	x1, l_.str.280@PAGE
Lloh272:
	add	x1, x1, l_.str.280@PAGEOFF
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp70:
; %bb.1:
	mov	x20, x0
Lloh273:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh274:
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
Lloh275:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh276:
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
Lloh277:
	adrp	x20, l__unnamed_cfstring_.54@PAGE
Lloh278:
	add	x20, x20, l__unnamed_cfstring_.54@PAGEOFF
LBB8_7:
Lloh279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh280:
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
Lloh281:
	adrp	x0, l_.str.5@PAGE
Lloh282:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh283:
	adrp	x1, l_.str.281@PAGE
Lloh284:
	add	x1, x1, l_.str.281@PAGEOFF
	bl	_rl_pref_double
Ltmp80:
; %bb.9:
	fcvtzs	w8, d0
	cmp	w8, #1
	mov	w9, #50                         ; =0x32
	csel	w20, w9, w8, lt
Ltmp81:
Lloh285:
	adrp	x0, l_.str.5@PAGE
Lloh286:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh287:
	adrp	x1, l_.str.282@PAGE
Lloh288:
	add	x1, x1, l_.str.282@PAGEOFF
	bl	_rl_pref_double
Ltmp82:
; %bb.10:
	fcvtzs	w8, d0
	cmp	w8, #1
	mov	w9, #60                         ; =0x3c
	csel	w22, w9, w8, lt
Ltmp83:
Lloh289:
	adrp	x0, l_.str.5@PAGE
Lloh290:
	add	x0, x0, l_.str.5@PAGEOFF
Lloh291:
	adrp	x1, l_.str.283@PAGE
Lloh292:
	add	x1, x1, l_.str.283@PAGEOFF
	bl	_rl_pref_bool
Ltmp84:
; %bb.11:
	mov	x21, x0
Lloh293:
	adrp	x8, l__unnamed_cfstring_.21@PAGE
Lloh294:
	add	x8, x8, l__unnamed_cfstring_.21@PAGEOFF
Lloh295:
	adrp	x9, ___kCFBooleanTrue@GOTPAGE
Lloh296:
	ldr	x9, [x9, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh297:
	adrp	x10, l__unnamed_cfstring_.48@PAGE
Lloh298:
	add	x10, x10, l__unnamed_cfstring_.48@PAGEOFF
	stp	x8, x10, [sp, #8]
Lloh299:
	adrp	x8, l__unnamed_cfstring_.93@PAGE
Lloh300:
	add	x8, x8, l__unnamed_cfstring_.93@PAGEOFF
	stp	x9, x19, [sp, #48]
	str	x8, [sp, #24]
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh301:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh302:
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
Lloh303:
	adrp	x8, l__unnamed_cfstring_.96@PAGE
Lloh304:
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
Lloh305:
	adrp	x8, l__unnamed_cfstring_.99@PAGE
Lloh306:
	add	x8, x8, l__unnamed_cfstring_.99@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh307:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh308:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
Ltmp89:
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp90:
; %bb.14:
	mov	x23, x0
	str	x0, [sp, #80]
Lloh309:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh310:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh311:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh312:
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
Lloh313:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh314:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh315:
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
Lloh316:
	adrp	x0, l__unnamed_cfstring_.15@PAGE
Lloh317:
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
	.loh AdrpAdd	Lloh271, Lloh272
	.loh AdrpAdd	Lloh269, Lloh270
	.loh AdrpLdrGotLdr	Lloh266, Lloh267, Lloh268
	.loh AdrpLdr	Lloh273, Lloh274
	.loh AdrpLdr	Lloh275, Lloh276
	.loh AdrpAdd	Lloh277, Lloh278
	.loh AdrpLdr	Lloh279, Lloh280
	.loh AdrpAdd	Lloh283, Lloh284
	.loh AdrpAdd	Lloh281, Lloh282
	.loh AdrpAdd	Lloh287, Lloh288
	.loh AdrpAdd	Lloh285, Lloh286
	.loh AdrpAdd	Lloh291, Lloh292
	.loh AdrpAdd	Lloh289, Lloh290
	.loh AdrpLdr	Lloh301, Lloh302
	.loh AdrpAdd	Lloh299, Lloh300
	.loh AdrpAdd	Lloh297, Lloh298
	.loh AdrpLdrGot	Lloh295, Lloh296
	.loh AdrpAdd	Lloh293, Lloh294
	.loh AdrpAdd	Lloh303, Lloh304
	.loh AdrpLdr	Lloh307, Lloh308
	.loh AdrpAdd	Lloh305, Lloh306
	.loh AdrpLdr	Lloh311, Lloh312
	.loh AdrpAdrp	Lloh309, Lloh311
	.loh AdrpLdr	Lloh309, Lloh310
	.loh AdrpLdrGotLdr	Lloh313, Lloh314, Lloh315
	.loh AdrpAdd	Lloh316, Lloh317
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
Ltmp1070:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1070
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
Lloh318:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh319:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh320:
	ldr	w8, [x8]
	cbz	w8, LBB9_2
; %bb.1:
Lloh321:
	adrp	x0, l__unnamed_nsdictionary_@PAGE
Lloh322:
	add	x0, x0, l__unnamed_nsdictionary_@PAGEOFF
	bl	_esp_demo_handle
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh323:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh324:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh325:
	adrp	x2, l__unnamed_cfstring_.25@PAGE
Lloh326:
	add	x2, x2, l__unnamed_cfstring_.25@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh327:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh328:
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
	.loh AdrpLdrGotLdr	Lloh318, Lloh319, Lloh320
	.loh AdrpLdr	Lloh327, Lloh328
	.loh AdrpAdd	Lloh325, Lloh326
	.loh AdrpLdr	Lloh323, Lloh324
	.loh AdrpAdd	Lloh321, Lloh322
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
Lloh329:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh330:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh331:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	bl	_objc_retain
Lloh332:
	adrp	x8, _esp_init_defaults.once@PAGE
Lloh333:
	ldr	x8, [x8, _esp_init_defaults.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB10_104
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB10_2:
Lloh334:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh335:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh336:
	ldr	w8, [x8]
Lloh337:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh338:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh339:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB10_4
; %bb.3:
Lloh340:
	adrp	x8, l__unnamed_cfstring_.25@PAGE
Lloh341:
	add	x8, x8, l__unnamed_cfstring_.25@PAGEOFF
Lloh342:
	adrp	x21, ___kCFBooleanFalse@GOTPAGE
Lloh343:
	ldr	x21, [x21, ___kCFBooleanFalse@GOTPAGEOFF]
	sub	x22, x29, #128
Lloh344:
	adrp	x9, l__unnamed_cfstring_.31@PAGE
Lloh345:
	add	x9, x9, l__unnamed_cfstring_.31@PAGEOFF
Lloh346:
	adrp	x10, l__unnamed_cfstring_.34@PAGE
Lloh347:
	add	x10, x10, l__unnamed_cfstring_.34@PAGEOFF
	stp	x8, x9, [sp, #160]
	stp	x21, x10, [x29, #-128]
Lloh348:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh349:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	str	x8, [sp, #176]
Lloh350:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh351:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh352:
	adrp	x8, _gRunning@PAGE
	ldrb	w2, [x8, _gRunning@PAGEOFF]
Lloh353:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh354:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh355:
	adrp	x8, l__unnamed_cfstring_.42@PAGE
Lloh356:
	add	x8, x8, l__unnamed_cfstring_.42@PAGEOFF
	str	x8, [sp, #184]
	stp	x0, x21, [x22, #16]
Lloh357:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh358:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh359:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh360:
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
Lloh361:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh362:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB10_7
LBB10_6:
	mov	x0, x19
	bl	_objc_release
Lloh363:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh364:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
LBB10_7:
	adrp	x24, _gLastError@PAGE
	ldr	x0, [x24, _gLastError@PAGEOFF]
	str	xzr, [x24, _gLastError@PAGEOFF]
	bl	_objc_release
Lloh365:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh366:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh367:
	adrp	x2, l__unnamed_cfstring_.48@PAGE
Lloh368:
	add	x2, x2, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh369:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh370:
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
Lloh371:
	adrp	x21, l__unnamed_cfstring_.48@PAGE
Lloh372:
	add	x21, x21, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh376:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh377:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh378:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.9:
Lloh379:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh380:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.10:
Lloh381:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh382:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
; %bb.11:
Lloh383:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh384:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB10_102
LBB10_12:
Lloh385:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh386:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	cbz	w0, LBB10_14
; %bb.13:
	ldr	x0, [x24, _gLastError@PAGEOFF]
Lloh387:
	adrp	x22, l__unnamed_cfstring_.77@PAGE
Lloh388:
	add	x22, x22, l__unnamed_cfstring_.77@PAGEOFF
	str	x22, [x24, _gLastError@PAGEOFF]
	bl	_objc_release
	str	x22, [sp]
Lloh389:
	adrp	x0, l__unnamed_cfstring_.80@PAGE
Lloh390:
	add	x0, x0, l__unnamed_cfstring_.80@PAGEOFF
	bl	_rl_log
	bl	_esp_status_dict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh392:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Lloh393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh394:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh395:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh396:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh397:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh398:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Lloh399:
	adrp	x3, l__unnamed_cfstring_.31@PAGE
Lloh400:
	add	x3, x3, l__unnamed_cfstring_.31@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
Lloh401:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh402:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
Lloh403:
	adrp	x3, l__unnamed_cfstring_.71@PAGE
Lloh404:
	add	x3, x3, l__unnamed_cfstring_.71@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Lloh405:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh406:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh407:
	adrp	x3, l__unnamed_cfstring_.87@PAGE
Lloh408:
	add	x3, x3, l__unnamed_cfstring_.87@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	b	LBB10_51
LBB10_14:
Lloh409:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh410:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB10_16
; %bb.15:
Lloh411:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh412:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh413:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh414:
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
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh416:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	cbz	x0, LBB10_19
; %bb.18:
	mov	w21, #1                         ; =0x1
	b	LBB10_36
LBB10_19:
Lloh417:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh418:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB10_22
; %bb.20:
Lloh419:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh420:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh421:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh422:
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
Lloh423:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh424:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	cbz	x0, LBB10_26
; %bb.24:
Lloh425:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh426:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh427:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh428:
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
Lloh429:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh430:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_30
; %bb.28:
	mov	x27, x0
Lloh431:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh432:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x26, [sp, #56]                  ; 8-byte Folded Spill
	mov	x26, x28
	mov	x28, x0
Lloh433:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh434:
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
Lloh435:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh436:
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
Lloh437:
	adrp	x8, l__unnamed_cfstring_.54@PAGE
Lloh438:
	add	x8, x8, l__unnamed_cfstring_.54@PAGEOFF
	str	x8, [x28, _gRequestedMode@PAGEOFF]
	bl	_objc_release
LBB10_45:
Lloh439:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh440:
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
Lloh441:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh442:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh443:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh444:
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
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh446:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh448:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh449:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh450:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh451:
	adrp	x3, l__unnamed_cfstring_.102@PAGE
Lloh452:
	add	x3, x3, l__unnamed_cfstring_.102@PAGEOFF
	mov	x0, x21
LBB10_51:
	bl	_objc_msgSend
	b	LBB10_100
LBB10_52:
Lloh453:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh454:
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
Lloh455:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh456:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_56
; %bb.55:
	mov	x23, x0
Lloh457:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh458:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh459:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh460:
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
Lloh461:
	adrp	x8, _gTargetFPS@PAGE
Lloh462:
	ldr	w8, [x8, _gTargetFPS@PAGEOFF]
	cmp	w8, #0
	b.gt	LBB10_66
; %bb.57:
	mov	w8, #60                         ; =0x3c
	b	LBB10_65
LBB10_58:
Lloh463:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh464:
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
Lloh465:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh466:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB10_69
; %bb.67:
	mov	x23, x0
Lloh467:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh468:
	add	x2, x2, l__unnamed_cfstring_.99@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh469:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.88@PAGE
Lloh470:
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
Lloh471:
	adrp	x2, l__unnamed_cfstring_.99@PAGE
Lloh472:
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
Lloh473:
	adrp	x23, l__unnamed_cfstring_.74@PAGE
Lloh474:
	add	x23, x23, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x2, x23, x8, eq
Lloh475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh476:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	tbz	w0, #0, LBB10_86
LBB10_72:
	ldr	w8, [sp, #56]                   ; 4-byte Folded Reload
	cbz	w8, LBB10_93
; %bb.73:
Lloh477:
	adrp	x8, _gMode@PAGE
Lloh478:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh480:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh481:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh482:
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
Lloh483:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh484:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh485:
	ldr	w8, [x8]
	cbz	w8, LBB10_83
; %bb.76:
Lloh486:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh487:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh488:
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
Lloh489:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh490:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh491:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh492:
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
Lloh493:
	adrp	x9, l__unnamed_cfstring_.114@PAGE
Lloh494:
	add	x9, x9, l__unnamed_cfstring_.114@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
	cmp	x22, #0
	csel	x23, x9, x22, eq
Lloh495:
	adrp	x8, _gShowStats@PAGE
	ldrb	w24, [x8, _gShowStats@PAGEOFF]
	adrp	x25, _gFallbackNote@PAGE
	ldr	x0, [x25, _gFallbackNote@PAGEOFF]
	ldr	w21, [x28, _gEntities@PAGEOFF]
Lloh496:
	adrp	x8, _gTargetFPS@PAGE
Lloh497:
	ldr	w28, [x8, _gTargetFPS@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
Lloh498:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh499:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
Lloh500:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh501:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	ldr	x10, [x25, _gFallbackNote@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	stp	x8, x9, [sp, #40]
	stp	x28, x24, [sp, #24]
	stp	x23, x21, [sp, #8]
Lloh502:
	adrp	x0, l__unnamed_cfstring_.317@PAGE
Lloh503:
	add	x0, x0, l__unnamed_cfstring_.317@PAGEOFF
	ldr	x8, [sp, #64]                   ; 8-byte Folded Reload
	str	x8, [sp]
	bl	_rl_log
LBB10_82:
	mov	x0, x22
	bl	_objc_release
	b	LBB10_95
LBB10_83:
Lloh504:
	adrp	x0, l__unnamed_cfstring_.34@PAGE
Lloh505:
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
Lloh506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh507:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh508:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh509:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh510:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh511:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh512:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh513:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	ldr	x8, [x23, _gLastError@PAGEOFF]
Lloh514:
	adrp	x9, l__unnamed_cfstring_.105@PAGE
Lloh515:
	add	x9, x9, l__unnamed_cfstring_.105@PAGEOFF
LBB10_85:
	cmp	x8, #0
	csel	x2, x9, x8, eq
Lloh516:
	adrp	x3, l__unnamed_cfstring_.31@PAGE
Lloh517:
	add	x3, x3, l__unnamed_cfstring_.31@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	b	LBB10_98
LBB10_86:
	ldr	x0, [x24, _gMode@PAGEOFF]
Lloh518:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh519:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB10_89
; %bb.87:
Lloh520:
	adrp	x8, _gFallbackNote@PAGE
Lloh521:
	ldr	x0, [x8, _gFallbackNote@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	cbz	x0, LBB10_89
; %bb.88:
Lloh522:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh523:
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
Lloh524:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh525:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB10_92
; %bb.91:
	bl	_esp_layers_apply_count
LBB10_92:
	bl	_esp_reset_stats
	ldr	x8, [x24, _gMode@PAGEOFF]
Lloh526:
	adrp	x9, l__unnamed_cfstring_.114@PAGE
Lloh527:
	add	x9, x9, l__unnamed_cfstring_.114@PAGEOFF
	cmp	x8, #0
	csel	x21, x9, x8, eq
	adrp	x22, _gFallbackNote@PAGE
	ldr	x0, [x22, _gFallbackNote@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
Lloh528:
	adrp	x8, l__unnamed_cfstring_.117@PAGE
Lloh529:
	add	x8, x8, l__unnamed_cfstring_.117@PAGEOFF
	cmp	x0, #0
	csel	x8, x23, x8, eq
	ldr	x9, [x22, _gFallbackNote@PAGEOFF]
	cmp	x9, #0
	csel	x9, x23, x9, eq
	stp	x8, x9, [sp, #16]
	stp	x20, x21, [sp]
Lloh530:
	adrp	x0, l__unnamed_cfstring_.111@PAGE
Lloh531:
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
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh533:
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
Lloh534:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh535:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh536:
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
	tbz	x16, #62, Ltmp1071
	brk	#0xc471
Ltmp1071:
	b	_objc_autoreleaseReturnValue
LBB10_102:
Lloh537:
	adrp	x8, ___kCFBooleanFalse@GOTPAGE
Lloh538:
	ldr	x8, [x8, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh539:
	adrp	x9, l__unnamed_cfstring_.25@PAGE
Lloh540:
	add	x9, x9, l__unnamed_cfstring_.25@PAGEOFF
Lloh541:
	adrp	x10, l__unnamed_cfstring_.31@PAGE
Lloh542:
	add	x10, x10, l__unnamed_cfstring_.31@PAGEOFF
	stp	x9, x10, [sp, #80]
Lloh543:
	adrp	x9, l__unnamed_cfstring_.68@PAGE
Lloh544:
	add	x9, x9, l__unnamed_cfstring_.68@PAGEOFF
Lloh545:
	adrp	x10, l__unnamed_cfstring_.71@PAGE
Lloh546:
	add	x10, x10, l__unnamed_cfstring_.71@PAGEOFF
	stp	x8, x9, [sp, #120]
	str	x20, [sp, #136]
Lloh547:
	adrp	x8, l__unnamed_cfstring_.37@PAGE
Lloh548:
	add	x8, x8, l__unnamed_cfstring_.37@PAGEOFF
	stp	x10, x8, [sp, #96]
Lloh549:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh550:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh551:
	adrp	x8, _gRunning@PAGE
	ldrb	w2, [x8, _gRunning@PAGEOFF]
Lloh552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh553:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x21, [sp, #112]
Lloh554:
	adrp	x8, _gMode@PAGE
Lloh555:
	ldr	x8, [x8, _gMode@PAGEOFF]
Lloh556:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh557:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x8, x9, x8, eq
	stp	x0, x8, [sp, #144]
Lloh558:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh559:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh561:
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
Lloh562:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh563:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh564:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh565:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh566:
	adrp	x2, ___kCFBooleanFalse@GOTPAGE
Lloh567:
	ldr	x2, [x2, ___kCFBooleanFalse@GOTPAGEOFF]
Lloh568:
	adrp	x3, l__unnamed_cfstring_.25@PAGE
Lloh569:
	add	x3, x3, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	ldr	x8, [x25, _gLastError@PAGEOFF]
Lloh570:
	adrp	x9, l__unnamed_cfstring_.108@PAGE
Lloh571:
	add	x9, x9, l__unnamed_cfstring_.108@PAGEOFF
	b	LBB10_85
LBB10_104:
	bl	_esp_demo_handle.cold.1
	b	LBB10_2
LBB10_105:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdrGotLdr	Lloh329, Lloh330, Lloh331
	.loh AdrpLdrGotLdr	Lloh337, Lloh338, Lloh339
	.loh AdrpLdrGotLdr	Lloh334, Lloh335, Lloh336
	.loh AdrpLdr	Lloh359, Lloh360
	.loh AdrpAdrp	Lloh357, Lloh359
	.loh AdrpLdr	Lloh357, Lloh358
	.loh AdrpAdd	Lloh355, Lloh356
	.loh AdrpLdr	Lloh353, Lloh354
	.loh AdrpAdrp	Lloh352, Lloh353
	.loh AdrpAdrp	Lloh350, Lloh352
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdd	Lloh348, Lloh349
	.loh AdrpAdd	Lloh346, Lloh347
	.loh AdrpAdd	Lloh344, Lloh345
	.loh AdrpLdrGot	Lloh342, Lloh343
	.loh AdrpAdd	Lloh340, Lloh341
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpLdrGot	Lloh363, Lloh364
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpAdd	Lloh367, Lloh368
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpAdd	Lloh377, Lloh378
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpAdd	Lloh371, Lloh372
	.loh AdrpAdd	Lloh379, Lloh380
	.loh AdrpAdd	Lloh381, Lloh382
	.loh AdrpAdd	Lloh383, Lloh384
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpAdd	Lloh407, Lloh408
	.loh AdrpLdrGot	Lloh405, Lloh406
	.loh AdrpAdd	Lloh403, Lloh404
	.loh AdrpAdd	Lloh401, Lloh402
	.loh AdrpAdd	Lloh399, Lloh400
	.loh AdrpAdd	Lloh397, Lloh398
	.loh AdrpLdrGot	Lloh395, Lloh396
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpAdd	Lloh389, Lloh390
	.loh AdrpAdd	Lloh387, Lloh388
	.loh AdrpAdd	Lloh409, Lloh410
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpAdd	Lloh411, Lloh412
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpAdd	Lloh417, Lloh418
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpAdd	Lloh419, Lloh420
	.loh AdrpAdd	Lloh423, Lloh424
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpAdd	Lloh425, Lloh426
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpAdd	Lloh431, Lloh432
	.loh AdrpAdd	Lloh435, Lloh436
	.loh AdrpAdd	Lloh437, Lloh438
	.loh AdrpAdd	Lloh439, Lloh440
	.loh AdrpLdr	Lloh443, Lloh444
	.loh AdrpAdd	Lloh441, Lloh442
	.loh AdrpAdd	Lloh451, Lloh452
	.loh AdrpLdrGot	Lloh449, Lloh450
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpAdd	Lloh453, Lloh454
	.loh AdrpAdd	Lloh455, Lloh456
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpAdd	Lloh457, Lloh458
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpAdd	Lloh463, Lloh464
	.loh AdrpAdd	Lloh465, Lloh466
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpAdd	Lloh471, Lloh472
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpAdd	Lloh473, Lloh474
	.loh AdrpAdd	Lloh481, Lloh482
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpAdrp	Lloh477, Lloh479
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpLdrGotLdr	Lloh483, Lloh484, Lloh485
	.loh AdrpLdrGotLdr	Lloh486, Lloh487, Lloh488
	.loh AdrpAdd	Lloh491, Lloh492
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpAdd	Lloh498, Lloh499
	.loh AdrpLdr	Lloh496, Lloh497
	.loh AdrpAdrp	Lloh495, Lloh496
	.loh AdrpAdd	Lloh493, Lloh494
	.loh AdrpAdd	Lloh504, Lloh505
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpLdrGot	Lloh510, Lloh511
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpLdr	Lloh506, Lloh507
	.loh AdrpAdd	Lloh516, Lloh517
	.loh AdrpAdd	Lloh518, Lloh519
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpLdrGotLdr	Lloh534, Lloh535, Lloh536
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpAdrp	Lloh558, Lloh560
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpAdd	Lloh556, Lloh557
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpAdrp	Lloh551, Lloh552
	.loh AdrpAdrp	Lloh549, Lloh551
	.loh AdrpLdr	Lloh549, Lloh550
	.loh AdrpAdd	Lloh547, Lloh548
	.loh AdrpAdd	Lloh545, Lloh546
	.loh AdrpAdd	Lloh543, Lloh544
	.loh AdrpAdd	Lloh541, Lloh542
	.loh AdrpAdd	Lloh539, Lloh540
	.loh AdrpLdrGot	Lloh537, Lloh538
	.loh AdrpAdd	Lloh570, Lloh571
	.loh AdrpAdd	Lloh568, Lloh569
	.loh AdrpLdrGot	Lloh566, Lloh567
	.loh AdrpLdr	Lloh564, Lloh565
	.loh AdrpLdr	Lloh562, Lloh563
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
Lloh572:
	adrp	x8, _gWin@PAGE
Lloh573:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB12_2
; %bb.1:
Lloh574:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh575:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
Ltmp112:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp113:
LBB12_2:
Lloh576:
	adrp	x8, _gRunning@PAGE
	strb	wzr, [x8, _gRunning@PAGEOFF]
Lloh577:
	adrp	x8, _gFPS@PAGE
	str	xzr, [x8, _gFPS@PAGEOFF]
Lloh578:
	adrp	x8, _gFrameMs@PAGE
	str	xzr, [x8, _gFrameMs@PAGEOFF]
Lloh579:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh580:
	adrp	x8, _gLoopFps@PAGE
	str	xzr, [x8, _gLoopFps@PAGEOFF]
Lloh581:
	adrp	x0, l__unnamed_cfstring_.288@PAGE
Lloh582:
	add	x0, x0, l__unnamed_cfstring_.288@PAGEOFF
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1072
	brk	#0xc471
Ltmp1072:
	b	_rl_log
LBB12_3:
Ltmp114:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB12_2
	.loh AdrpLdr	Lloh572, Lloh573
	.loh AdrpLdr	Lloh574, Lloh575
	.loh AdrpAdd	Lloh581, Lloh582
	.loh AdrpAdrp	Lloh579, Lloh580
	.loh AdrpAdrp	Lloh578, Lloh579
	.loh AdrpAdrp	Lloh577, Lloh578
	.loh AdrpAdrp	Lloh576, Lloh577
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
Ltmp1073:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1073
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
Lloh583:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh584:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB13_2
; %bb.1:
Lloh585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh586:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	b	LBB13_9
LBB13_2:
Lloh587:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh588:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB13_9
; %bb.3:
Lloh589:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh590:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh591:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh592:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh593:
	adrp	x2, l__unnamed_cfstring_.291@PAGE
Lloh594:
	add	x2, x2, l__unnamed_cfstring_.291@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.4:
Lloh595:
	adrp	x2, l__unnamed_cfstring_.294@PAGE
Lloh596:
	add	x2, x2, l__unnamed_cfstring_.294@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.5:
Lloh597:
	adrp	x2, l__unnamed_cfstring_.297@PAGE
Lloh598:
	add	x2, x2, l__unnamed_cfstring_.297@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_7
; %bb.6:
Lloh599:
	adrp	x2, l__unnamed_cfstring_.300@PAGE
Lloh600:
	add	x2, x2, l__unnamed_cfstring_.300@PAGEOFF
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
Lloh601:
	adrp	x2, l__unnamed_cfstring_.303@PAGE
Lloh602:
	add	x2, x2, l__unnamed_cfstring_.303@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_13
; %bb.11:
Lloh603:
	adrp	x2, l__unnamed_cfstring_.306@PAGE
Lloh604:
	add	x2, x2, l__unnamed_cfstring_.306@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_13
; %bb.12:
Lloh605:
	adrp	x2, l__unnamed_cfstring_.309@PAGE
Lloh606:
	add	x2, x2, l__unnamed_cfstring_.309@PAGEOFF
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB13_14
LBB13_13:
	mov	w20, #0                         ; =0x0
	b	LBB13_8
LBB13_14:
Lloh607:
	adrp	x2, l__unnamed_cfstring_.312@PAGE
Lloh608:
	add	x2, x2, l__unnamed_cfstring_.312@PAGEOFF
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
	.loh AdrpLdr	Lloh583, Lloh584
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpLdr	Lloh587, Lloh588
	.loh AdrpAdd	Lloh593, Lloh594
	.loh AdrpLdr	Lloh591, Lloh592
	.loh AdrpLdr	Lloh589, Lloh590
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpAdd	Lloh597, Lloh598
	.loh AdrpAdd	Lloh599, Lloh600
	.loh AdrpAdd	Lloh601, Lloh602
	.loh AdrpAdd	Lloh603, Lloh604
	.loh AdrpAdd	Lloh605, Lloh606
	.loh AdrpAdd	Lloh607, Lloh608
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
Lloh609:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh610:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB14_2
; %bb.1:
Lloh611:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh612:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB14_3
LBB14_2:
Lloh613:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.314@PAGE
Lloh614:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.314@PAGEOFF]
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
	.loh AdrpLdr	Lloh609, Lloh610
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpLdr	Lloh613, Lloh614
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
Lloh615:
	adrp	x9, _gEnts@PAGE
Lloh616:
	add	x9, x9, _gEnts@PAGEOFF
	umaddl	x8, w19, w8, x9
	add	x21, x8, #40
	adrp	x22, _gBounds.2@PAGE
Lloh617:
	adrp	x8, lCPI15_0@PAGE
Lloh618:
	ldr	d0, [x8, lCPI15_0@PAGEOFF]
	str	d0, [sp, #56]                   ; 8-byte Folded Spill
	adrp	x23, _gBounds.3@PAGE
Lloh619:
	adrp	x8, lCPI15_1@PAGE
Lloh620:
	ldr	d0, [x8, lCPI15_1@PAGEOFF]
	str	d0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x9, #4629700416936869888        ; =0x4040000000000000
	mov	x8, #4633078116657397760        ; =0x404c000000000000
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
	mov	x8, #-4585227370616586240       ; =0xc05e000000000000
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
Lloh621:
	adrp	x8, lCPI15_2@PAGE
Lloh622:
	ldr	d13, [x8, lCPI15_2@PAGEOFF]
Lloh623:
	adrp	x8, lCPI15_3@PAGE
Lloh624:
	ldr	d8, [x8, lCPI15_3@PAGEOFF]
	mov	x9, #-4588042120383692800       ; =0xc054000000000000
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	fmov	d10, x8
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	stp	x8, x9, [sp, #8]                ; 16-byte Folded Spill
Lloh625:
	adrp	x8, lCPI15_4@PAGE
Lloh626:
	ldr	d11, [x8, lCPI15_4@PAGEOFF]
Lloh627:
	adrp	x8, lCPI15_5@PAGE
Lloh628:
	ldr	d12, [x8, lCPI15_5@PAGEOFF]
	mov	w24, #8                         ; =0x8
Lloh629:
	adrp	x8, lCPI15_7@PAGE
Lloh630:
	ldr	d15, [x8, lCPI15_7@PAGEOFF]
	mov	w25, #171                       ; =0xab
	mov	w26, #6                         ; =0x6
Lloh631:
	adrp	x27, lCPI15_6@PAGE
Lloh632:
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
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpLdr	Lloh629, Lloh630
	.loh AdrpAdrp	Lloh627, Lloh629
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpAdrp	Lloh625, Lloh627
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpAdrp	Lloh621, Lloh623
	.loh AdrpLdr	Lloh621, Lloh622
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdrp	Lloh617, Lloh619
	.loh AdrpLdr	Lloh617, Lloh618
	.loh AdrpAdd	Lloh615, Lloh616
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
Lloh633:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh634:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh635:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x23, _gMode@PAGE
	ldr	x0, [x23, _gMode@PAGEOFF]
Lloh636:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh637:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh638:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh639:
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
Lloh640:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.324@PAGE
Lloh641:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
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
Lloh642:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh643:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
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
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.324@PAGE
LBB16_7:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_8 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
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
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.328@PAGE
LBB16_18:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_19 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.328@PAGEOFF]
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
Lloh644:
	adrp	x8, _gLayerNames@PAGE
Lloh645:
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
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.324@PAGE
LBB16_29:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_30 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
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
Lloh646:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh647:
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
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.324@PAGE
LBB16_40:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_41 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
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
Lloh648:
	adrp	x8, _gLayerHpFills@PAGE
Lloh649:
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
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.324@PAGE
LBB16_51:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB16_52 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x25, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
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
Lloh650:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh651:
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
Lloh652:
	adrp	x1, l_.str.332@PAGE
Lloh653:
	add	x1, x1, l_.str.332@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp122:
LBB16_67:
	adrp	x21, _gImageLayer@PAGE
	ldr	x0, [x21, _gImageLayer@PAGEOFF]
	cbz	x0, LBB16_71
; %bb.68:
Lloh654:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh655:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
Ltmp124:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp125:
; %bb.69:
	ldr	x0, [x21, _gImageLayer@PAGEOFF]
Lloh656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.328@PAGE
Lloh657:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.328@PAGEOFF]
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
Lloh658:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh659:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x19
	bl	_objc_msgSend
	cbz	w0, LBB16_76
; %bb.73:
	adrp	x20, _gCanvasWebView@PAGE
	ldr	x0, [x20, _gCanvasWebView@PAGEOFF]
	cbz	x0, LBB16_75
; %bb.74:
Lloh660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.324@PAGE
Lloh661:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.324@PAGEOFF]
Ltmp115:
	bl	_objc_msgSend
Ltmp116:
LBB16_75:
	ldr	x0, [x20, _gCanvasWebView@PAGEOFF]
	str	xzr, [x20, _gCanvasWebView@PAGEOFF]
	bl	_objc_release
Lloh662:
	adrp	x8, _gCanvasWebViewRemote@PAGE
	str	xzr, [x8, _gCanvasWebViewRemote@PAGEOFF]
Lloh663:
	adrp	x8, _gCanvasHTML@PAGE
	ldr	x0, [x8, _gCanvasHTML@PAGEOFF]
	str	xzr, [x8, _gCanvasHTML@PAGEOFF]
	bl	_objc_release
Lloh664:
	adrp	x8, _gCanvasReady@PAGE
	strb	wzr, [x8, _gCanvasReady@PAGEOFF]
Lloh665:
	adrp	x8, _gCanvasTitleSeen@PAGE
	strb	wzr, [x8, _gCanvasTitleSeen@PAGEOFF]
Lloh666:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
LBB16_76:
	ldr	x0, [x23, _gMode@PAGEOFF]
	str	xzr, [x23, _gMode@PAGEOFF]
Ltmp212:
	bl	_objc_release
Ltmp213:
; %bb.77:
	ldur	x8, [x29, #-96]
Lloh667:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh668:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh669:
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
Lloh670:
	adrp	x0, l__unnamed_cfstring_.335@PAGE
Lloh671:
	add	x0, x0, l__unnamed_cfstring_.335@PAGEOFF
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
Lloh672:
	adrp	x0, l__unnamed_cfstring_.331@PAGE
Lloh673:
	add	x0, x0, l__unnamed_cfstring_.331@PAGEOFF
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
	.loh AdrpAdd	Lloh638, Lloh639
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpLdrGotLdr	Lloh633, Lloh634, Lloh635
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpLdr	Lloh644, Lloh645
	.loh AdrpLdr	Lloh646, Lloh647
	.loh AdrpLdr	Lloh648, Lloh649
	.loh AdrpAdd	Lloh650, Lloh651
	.loh AdrpAdd	Lloh652, Lloh653
	.loh AdrpLdr	Lloh654, Lloh655
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpAdd	Lloh658, Lloh659
	.loh AdrpLdr	Lloh660, Lloh661
	.loh AdrpAdrp	Lloh665, Lloh666
	.loh AdrpAdrp	Lloh664, Lloh665
	.loh AdrpAdrp	Lloh662, Lloh663
	.loh AdrpLdrGotLdr	Lloh667, Lloh668, Lloh669
	.loh AdrpAdd	Lloh670, Lloh671
	.loh AdrpAdd	Lloh672, Lloh673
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
Ltmp1074:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1074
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
Lloh674:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh675:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh676:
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
Lloh677:
	adrp	x8, _gWin@PAGE
Lloh678:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh679:
	adrp	x8, _gRoot@PAGE
Lloh680:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB17_4
; %bb.1:
Lloh681:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh682:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh683:
	ldr	w8, [x8]
Lloh684:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh685:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh686:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB17_50
; %bb.2:
Lloh687:
	adrp	x0, l__unnamed_cfstring_.34@PAGE
Lloh688:
	add	x0, x0, l__unnamed_cfstring_.34@PAGEOFF
	bl	_esp_set_error
LBB17_3:
	mov	w21, #0                         ; =0x0
	b	LBB17_277
LBB17_4:
Lloh689:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh690:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
LBB17_5:
Ltmp364:
	mov	x1, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp365:
; %bb.6:
Lloh691:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh692:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
Ltmp376:
	str	x19, [sp, #56]                  ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
Ltmp377:
; %bb.7:
Lloh693:
	adrp	x25, l__unnamed_cfstring_.54@PAGE
Lloh694:
	add	x25, x25, l__unnamed_cfstring_.54@PAGEOFF
	cmp	x0, #0
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	csel	x20, x25, x8, eq
	mov	x0, x20
	bl	_objc_retain
Lloh695:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh696:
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
Lloh697:
	adrp	x8, _gCanvasReady@PAGE
	strb	wzr, [x8, _gCanvasReady@PAGEOFF]
Lloh698:
	adrp	x8, _gCanvasTitleSeen@PAGE
	strb	wzr, [x8, _gCanvasTitleSeen@PAGEOFF]
Lloh699:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
Ltmp382:
	bl	_objc_release
Ltmp383:
; %bb.11:
Lloh700:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh701:
	adrp	x8, _gJsFps@PAGE
	str	xzr, [x8, _gJsFps@PAGEOFF]
Lloh702:
	adrp	x8, _gJsDrawMs@PAGE
	str	xzr, [x8, _gJsDrawMs@PAGEOFF]
Lloh703:
	adrp	x8, _gJsN@PAGE
	str	wzr, [x8, _gJsN@PAGEOFF]
Lloh704:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh705:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh706:
	ldr	w8, [x8]
	cbz	w8, LBB17_99
; %bb.12:
Lloh707:
	adrp	x8, _g_inj_ready@GOTPAGE
Lloh708:
	ldr	x8, [x8, _g_inj_ready@GOTPAGEOFF]
Lloh709:
	ldr	w8, [x8]
	cbz	w8, LBB17_99
; %bb.13:
Ltmp384:
Lloh710:
	adrp	x0, l__unnamed_cfstring_.419@PAGE
Lloh711:
	add	x0, x0, l__unnamed_cfstring_.419@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp385:
; %bb.14:
Ltmp387:
	mov	x27, x0
Lloh712:
	adrp	x0, l__unnamed_cfstring_.422@PAGE
Lloh713:
	add	x0, x0, l__unnamed_cfstring_.422@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp388:
; %bb.15:
	cbz	x27, LBB17_17
; %bb.16:
	mov	x26, x0
	cbnz	x0, LBB17_22
LBB17_17:
Ltmp390:
Lloh714:
	adrp	x0, l_.str.424@PAGE
Lloh715:
	add	x0, x0, l_.str.424@PAGEOFF
	bl	_rl_cstr
Ltmp391:
; %bb.18:
Ltmp392:
	mov	w8, #1                          ; =0x1
	stp	x0, x8, [sp]
Lloh716:
	adrp	x0, l_.str.423@PAGE
Lloh717:
	add	x0, x0, l_.str.423@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp393:
; %bb.19:
Ltmp394:
	mov	x28, x0
Lloh718:
	adrp	x0, l__unnamed_cfstring_.419@PAGE
Lloh719:
	add	x0, x0, l__unnamed_cfstring_.419@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp395:
; %bb.20:
Ltmp396:
	mov	x27, x0
Lloh720:
	adrp	x0, l__unnamed_cfstring_.422@PAGE
Lloh721:
	add	x0, x0, l__unnamed_cfstring_.422@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp397:
; %bb.21:
	mov	x26, x0
Lloh722:
	adrp	x8, l_.str.428@PAGE
Lloh723:
	add	x8, x8, l_.str.428@PAGEOFF
Lloh724:
	adrp	x9, l_.str.429@PAGE
Lloh725:
	add	x9, x9, l_.str.429@PAGEOFF
	cmp	x27, #0
	csel	x10, x9, x8, eq
	cmp	x0, #0
	csel	x8, x9, x8, eq
Ltmp398:
	stp	x10, x8, [sp, #8]
	str	x28, [sp]
Lloh726:
	adrp	x0, l__unnamed_cfstring_.427@PAGE
Lloh727:
	add	x0, x0, l__unnamed_cfstring_.427@PAGEOFF
	bl	_rl_log
Ltmp399:
LBB17_22:
	cbz	x27, LBB17_100
; %bb.23:
	cbz	x26, LBB17_100
; %bb.24:
Lloh728:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.434@PAGE
Lloh729:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.434@PAGEOFF]
Ltmp403:
	mov	x0, x26
	mov	x1, x28
	bl	_objc_msgSend
Ltmp404:
; %bb.25:
	mov	x19, x0
	bl	_objc_retain
Lloh730:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.436@PAGE
Lloh731:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.436@PAGEOFF]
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
Lloh732:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.441@PAGE
Lloh733:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.441@PAGEOFF]
	adrp	x26, _gBounds.0@PAGE
	ldr	d0, [x26, _gBounds.0@PAGEOFF]
	adrp	x27, _gBounds.1@PAGE
	ldr	d1, [x27, _gBounds.1@PAGEOFF]
Lloh734:
	adrp	x8, _gBounds.2@PAGE
Lloh735:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh736:
	adrp	x8, _gBounds.3@PAGE
Lloh737:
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
Lloh738:
	adrp	x8, _gClearColor@PAGE
Lloh739:
	ldr	x8, [x8, _gClearColor@PAGEOFF]
	cbnz	x8, LBB17_33
; %bb.31:
Lloh740:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGE
Lloh741:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
Lloh742:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh743:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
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
Lloh744:
	adrp	x8, _gBounds.2@PAGE
Lloh745:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh746:
	adrp	x8, _gBounds.3@PAGE
Lloh747:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Lloh748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh749:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp418:
	mov	x0, x28
	bl	_objc_msgSend
Ltmp419:
; %bb.34:
Lloh750:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.380@PAGE
Lloh751:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.380@PAGEOFF]
Ltmp420:
	mov	x0, x28
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp421:
; %bb.35:
Lloh752:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh753:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Ltmp422:
	mov	x0, x28
	mov	x21, x1
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp423:
; %bb.36:
Lloh754:
	adrp	x8, _gClearColor@PAGE
Lloh755:
	ldr	x2, [x8, _gClearColor@PAGEOFF]
Lloh756:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh757:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp424:
	mov	x0, x28
	mov	x1, x26
	bl	_objc_msgSend
Ltmp425:
; %bb.37:
Lloh758:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh759:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
Ltmp426:
	mov	x0, x28
	mov	x19, x1
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp427:
; %bb.38:
Lloh760:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.448@PAGE
Lloh761:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.448@PAGEOFF]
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
Lloh762:
	adrp	x8, _gClearColor@PAGE
Lloh763:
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
Lloh764:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh765:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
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
Lloh766:
	adrp	x8, _gRoot@PAGE
Lloh767:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh768:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh769:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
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
Lloh770:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh771:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
Ltmp453:
	mov	x0, x27
	bl	_objc_msgSend
Ltmp454:
	b	LBB17_149
LBB17_50:
Lloh772:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.386@PAGE
Lloh773:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.386@PAGEOFF]
Lloh774:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh775:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
Ltmp215:
	str	x19, [sp, #56]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp216:
; %bb.51:
Ltmp217:
	mov	x20, x0
Lloh776:
	adrp	x0, l__unnamed_cfstring_.391@PAGE
Lloh777:
	add	x0, x0, l__unnamed_cfstring_.391@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp218:
; %bb.52:
Ltmp219:
	mov	x0, x20
	bl	_objc_opt_respondsToSelector
Ltmp220:
; %bb.53:
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.326@PAGE
	str	x20, [sp, #40]                  ; 8-byte Folded Spill
	tbz	w0, #0, LBB17_76
; %bb.54:
Ltmp222:
Lloh778:
	adrp	x0, l__unnamed_cfstring_.391@PAGE
Lloh779:
	add	x0, x0, l__unnamed_cfstring_.391@PAGEOFF
	bl	_NSSelectorFromString
Ltmp223:
; %bb.55:
	mov	x2, x0
Lloh780:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.393@PAGE
Lloh781:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.393@PAGEOFF]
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
	ldr	x25, [x21, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp227:
Lloh782:
	adrp	x0, l__unnamed_nsarray_.402@PAGE
Lloh783:
	add	x0, x0, l__unnamed_nsarray_.402@PAGEOFF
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
Lloh784:
	adrp	x27, l__unnamed_nsarray_.402@PAGE
Lloh785:
	add	x27, x27, l__unnamed_nsarray_.402@PAGEOFF
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.403@PAGE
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
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.403@PAGEOFF]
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
Lloh786:
	adrp	x0, l__unnamed_cfstring_.406@PAGE
Lloh787:
	add	x0, x0, l__unnamed_cfstring_.406@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp253:
; %bb.77:
	mov	x24, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Lloh788:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.408@PAGE
Lloh789:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
Ltmp255:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp256:
; %bb.78:
	mov	x23, x0
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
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
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.403@PAGE
LBB17_81:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB17_82 Depth 2
	mov	x25, #0                         ; =0x0
Lloh790:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh791:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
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
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.403@PAGEOFF]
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
Lloh792:
	adrp	x8, l__unnamed_cfstring_.416@PAGE
Lloh793:
	add	x8, x8, l__unnamed_cfstring_.416@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
Ltmp491:
	bl	_objc_release
Ltmp492:
	b	LBB17_187
LBB17_100:
	adrp	x9, _gCanvasError@PAGE
	ldr	x0, [x9, _gCanvasError@PAGEOFF]
Lloh794:
	adrp	x8, l__unnamed_cfstring_.432@PAGE
Lloh795:
	add	x8, x8, l__unnamed_cfstring_.432@PAGEOFF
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
Lloh796:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.351@PAGE
Lloh797:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.351@PAGEOFF]
Ltmp286:
	bl	_objc_alloc
Ltmp287:
; %bb.106:
Lloh798:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.353@PAGE
Lloh799:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.353@PAGEOFF]
Ltmp288:
	mov	x2, x20
	bl	_objc_msgSend
Ltmp289:
; %bb.107:
	mov	x23, x0
	cbnz	x0, LBB17_114
LBB17_108:
Lloh800:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.351@PAGE
Lloh801:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.351@PAGEOFF]
Ltmp290:
	bl	_objc_alloc
Ltmp291:
; %bb.109:
	mov	x22, x0
Lloh802:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.354@PAGE
Lloh803:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.354@PAGEOFF]
Lloh804:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.356@PAGE
Lloh805:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.356@PAGEOFF]
Ltmp292:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp293:
; %bb.110:
	mov	x24, x0
Lloh806:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh807:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
Ltmp294:
	bl	_objc_msgSend
Ltmp295:
; %bb.111:
Lloh808:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh809:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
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
Lloh810:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGE
Lloh811:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
Lloh812:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh813:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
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
Lloh814:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh815:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp304:
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
Ltmp305:
; %bb.119:
Lloh816:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh817:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Ltmp306:
	mov	x0, x23
	mov	x1, x27
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp307:
; %bb.120:
Lloh818:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh819:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh820:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh821:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
Lloh822:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
Ltmp308:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp309:
; %bb.121:
Lloh823:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh824:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
Ltmp310:
	mov	x0, x23
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp311:
; %bb.122:
Lloh825:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh826:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
Ltmp312:
	mov	x0, x23
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp313:
; %bb.123:
Lloh827:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.375@PAGE
Lloh828:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.375@PAGEOFF]
Ltmp314:
	bl	_objc_alloc
Ltmp315:
; %bb.124:
	mov	x25, x0
Lloh829:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.358@PAGE
Lloh830:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.358@PAGEOFF]
Ltmp316:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp317:
; %bb.125:
Lloh831:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh832:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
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
Lloh833:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.380@PAGE
Lloh834:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.380@PAGEOFF]
Ltmp326:
	mov	x0, x25
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp327:
; %bb.131:
Lloh835:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh836:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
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
Lloh837:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh838:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh839:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh840:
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
Lloh841:
	adrp	x8, _gWin@PAGE
Lloh842:
	ldr	x0, [x8, _gWin@PAGEOFF]
	ldr	x19, [sp, #56]                  ; 8-byte Folded Reload
	b	LBB17_5
LBB17_139:
Ltmp343:
Lloh843:
	adrp	x0, l__unnamed_cfstring_.378@PAGE
Lloh844:
	add	x0, x0, l__unnamed_cfstring_.378@PAGEOFF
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
Lloh845:
	adrp	x0, l__unnamed_cfstring_.363@PAGE
Lloh846:
	add	x0, x0, l__unnamed_cfstring_.363@PAGEOFF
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
Lloh847:
	adrp	x8, l__unnamed_cfstring_.439@PAGE
Lloh848:
	add	x8, x8, l__unnamed_cfstring_.439@PAGEOFF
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
Lloh849:
	adrp	x8, l__unnamed_cfstring_.444@PAGE
Lloh850:
	add	x8, x8, l__unnamed_cfstring_.444@PAGEOFF
	str	x8, [x9, _gCanvasError@PAGEOFF]
	b	LBB17_154
LBB17_148:
	mov	x0, #0                          ; =0x0
LBB17_149:
	adrp	x26, _gCanvasWebViewRemote@PAGE
	str	x0, [x26, _gCanvasWebViewRemote@PAGEOFF]
	adrp	x19, _gCanvasHTML@PAGE
	ldr	x0, [x19, _gCanvasHTML@PAGEOFF]
Lloh851:
	adrp	x8, l__unnamed_cfstring_.464@PAGE
Lloh852:
	add	x8, x8, l__unnamed_cfstring_.464@PAGEOFF
	str	x8, [x19, _gCanvasHTML@PAGEOFF]
Ltmp455:
	bl	_objc_release
Ltmp456:
; %bb.150:
Ltmp457:
	bl	_CACurrentMediaTime
Ltmp458:
; %bb.151:
Lloh853:
	adrp	x8, _gCanvasStartTime@PAGE
	str	d0, [x8, _gCanvasStartTime@PAGEOFF]
Lloh854:
	adrp	x8, _gLastTitlePoll@PAGE
	str	xzr, [x8, _gLastTitlePoll@PAGEOFF]
	ldr	x2, [x19, _gCanvasHTML@PAGEOFF]
Lloh855:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.455@PAGE
Lloh856:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.455@PAGEOFF]
Ltmp459:
	mov	x0, x28
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp460:
; %bb.152:
	ldr	x26, [x26, _gCanvasWebViewRemote@PAGEOFF]
Lloh857:
	adrp	x8, _gBounds.2@PAGE
Lloh858:
	ldr	d8, [x8, _gBounds.2@PAGEOFF]
Lloh859:
	adrp	x8, _gBounds.3@PAGE
Lloh860:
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
Lloh861:
	adrp	x0, l__unnamed_cfstring_.458@PAGE
Lloh862:
	add	x0, x0, l__unnamed_cfstring_.458@PAGEOFF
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
Lloh863:
	adrp	x0, l__unnamed_cfstring_.453@PAGE
Lloh864:
	add	x0, x0, l__unnamed_cfstring_.453@PAGEOFF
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
Lloh865:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh866:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh867:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh868:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp466:
	str	x25, [sp]
Lloh869:
	adrp	x2, l__unnamed_cfstring_.461@PAGE
Lloh870:
	add	x2, x2, l__unnamed_cfstring_.461@PAGEOFF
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
Lloh871:
	adrp	x8, _gCanvasError@PAGE
Lloh872:
	ldr	x0, [x8, _gCanvasError@PAGEOFF]
Ltmp493:
	mov	x1, x24
	bl	_objc_msgSend
Ltmp494:
; %bb.188:
Lloh873:
	adrp	x8, _gCanvasError@PAGE
Lloh874:
	ldr	x8, [x8, _gCanvasError@PAGEOFF]
Lloh875:
	adrp	x9, l__unnamed_cfstring_.341@PAGE
Lloh876:
	add	x9, x9, l__unnamed_cfstring_.341@PAGEOFF
	cmp	x0, #0
	csel	x24, x9, x8, eq
	mov	x0, x24
	bl	_objc_retain
Ltmp495:
	str	x24, [sp]
Lloh877:
	adrp	x0, l__unnamed_cfstring_.344@PAGE
Lloh878:
	add	x0, x0, l__unnamed_cfstring_.344@PAGEOFF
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
Lloh879:
	adrp	x20, l__unnamed_cfstring_.59@PAGE
Lloh880:
	add	x20, x20, l__unnamed_cfstring_.59@PAGEOFF
LBB17_193:
Ltmp503:
Lloh881:
	adrp	x21, l__unnamed_cfstring_.62@PAGE
Lloh882:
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
Lloh883:
	adrp	x8, _gImageScale@PAGE
	mov	x9, #4607182418800017408        ; =0x3ff0000000000000
	str	x9, [x8, _gImageScale@PAGEOFF]
Lloh884:
	adrp	x8, _gImageTooBigWarned@PAGE
	strb	wzr, [x8, _gImageTooBigWarned@PAGEOFF]
Lloh885:
	adrp	x8, _gLastPNGBytes@PAGE
	str	xzr, [x8, _gLastPNGBytes@PAGEOFF]
Lloh886:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.465@PAGE
Lloh887:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.465@PAGEOFF]
Lloh888:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh889:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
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
Lloh890:
	adrp	x8, _gBounds.0@PAGE
Lloh891:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh892:
	adrp	x8, _gBounds.1@PAGE
Lloh893:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
Lloh894:
	adrp	x8, _gBounds.2@PAGE
Lloh895:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh896:
	adrp	x8, _gBounds.3@PAGE
Lloh897:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh898:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh899:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Ltmp622:
	bl	_objc_msgSend
Ltmp623:
; %bb.201:
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh900:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.472@PAGE
Lloh901:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.472@PAGEOFF]
Ltmp624:
Lloh902:
	adrp	x2, l__unnamed_cfstring_.470@PAGE
Lloh903:
	add	x2, x2, l__unnamed_cfstring_.470@PAGEOFF
	bl	_objc_msgSend
Ltmp625:
; %bb.202:
Lloh904:
	adrp	x8, _gClearColor@PAGE
Lloh905:
	ldr	x0, [x8, _gClearColor@PAGEOFF]
Lloh906:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.474@PAGE
Lloh907:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.474@PAGEOFF]
Ltmp626:
	bl	_objc_msgSend
Ltmp627:
; %bb.203:
	mov	x2, x0
	ldr	x0, [x19, _gImageLayer@PAGEOFF]
Lloh908:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh909:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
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
Lloh910:
	adrp	x8, _gRoot@PAGE
Lloh911:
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
Lloh912:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.476@PAGE
Lloh913:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.476@PAGEOFF]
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
Lloh914:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh915:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
Ltmp640:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp641:
	b	LBB17_272
LBB17_211:
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGE
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGEOFF]
Lloh916:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh917:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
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
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGEOFF]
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
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGEOFF]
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
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGEOFF]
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
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGEOFF]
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
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGE
	cbnz	x8, LBB17_224
; %bb.222:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
Lloh918:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh919:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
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
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGEOFF]
Ltmp529:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp530:
; %bb.226:
	mov	x21, x0
Lloh920:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.481@PAGE
Lloh921:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.481@PAGEOFF]
Lloh922:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh923:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
Lloh924:
	adrp	x19, _kEspPalette@PAGE+16
Lloh925:
	add	x19, x19, _kEspPalette@PAGEOFF+16
	mov	w28, #6                         ; =0x6
LBB17_227:                              ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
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
Lloh926:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.319@PAGE
Lloh927:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.319@PAGEOFF]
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
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.485@PAGE
	cbnz	x8, LBB17_237
; %bb.235:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
Ltmp544:
Lloh928:
	adrp	x8, lCPI17_0@PAGE
Lloh929:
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
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
Ltmp548:
Lloh930:
	adrp	x8, lCPI17_1@PAGE
Lloh931:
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
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
Lloh932:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.481@PAGE
Lloh933:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.481@PAGEOFF]
Ltmp552:
Lloh934:
	adrp	x8, lCPI17_2@PAGE
Lloh935:
	ldr	d0, [x8, lCPI17_2@PAGEOFF]
Lloh936:
	adrp	x8, lCPI17_3@PAGE
Lloh937:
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
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
Lloh938:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.481@PAGE
Lloh939:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.481@PAGEOFF]
Ltmp556:
Lloh940:
	adrp	x8, lCPI17_5@PAGE
Lloh941:
	ldr	d1, [x8, lCPI17_5@PAGEOFF]
Lloh942:
	adrp	x8, lCPI17_6@PAGE
Lloh943:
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
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
Lloh944:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.481@PAGE
Lloh945:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.481@PAGEOFF]
Ltmp560:
Lloh946:
	adrp	x8, lCPI17_7@PAGE
Lloh947:
	ldr	d1, [x8, lCPI17_7@PAGEOFF]
Lloh948:
	adrp	x8, lCPI17_8@PAGE
Lloh949:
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
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
Lloh950:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.487@PAGE
Lloh951:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.487@PAGEOFF]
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
Lloh952:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.488@PAGE
Lloh953:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.488@PAGEOFF]
Ltmp568:
	bl	_objc_alloc
Ltmp569:
; %bb.253:
Lloh954:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh955:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
Ltmp570:
	mov	x8, #4634204016564240384        ; =0x4050000000000000
	fmov	d1, x8
Lloh956:
	adrp	x8, lCPI17_9@PAGE
Lloh957:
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
Lloh958:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.489@PAGE
Lloh959:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.489@PAGEOFF]
Lloh960:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh961:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
Ltmp574:
	fmov	d0, #11.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp575:
; %bb.256:
	mov	x21, x0
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.493@PAGE
Lloh963:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.493@PAGEOFF]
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
Lloh964:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.495@PAGE
Lloh965:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.495@PAGEOFF]
Ltmp580:
	bl	_objc_msgSend
Ltmp581:
; %bb.259:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.364@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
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
Lloh966:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh967:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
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
Lloh968:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh969:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Ltmp588:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp589:
; %bb.263:
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh971:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
Ltmp590:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp591:
; %bb.264:
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh972:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.497@PAGE
Lloh973:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.497@PAGEOFF]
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
Lloh974:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh975:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh976:
	adrp	x8, _gEntities@PAGE
Lloh977:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh978:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Lloh979:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Ltmp596:
	str	x8, [sp]
Lloh980:
	adrp	x2, l__unnamed_cfstring_.500@PAGE
Lloh981:
	add	x2, x2, l__unnamed_cfstring_.500@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp597:
; %bb.267:
	mov	x21, x0
	ldr	x0, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh982:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh983:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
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
Lloh984:
	adrp	x8, _gRoot@PAGE
Lloh985:
	ldr	x0, [x8, _gRoot@PAGEOFF]
	ldr	x2, [x25, _gLayerStatsLabel@PAGEOFF]
Lloh986:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh987:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
Ltmp602:
	bl	_objc_msgSend
Ltmp603:
; %bb.270:
	adrp	x8, _gMode@PAGE
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh988:
	adrp	x9, l__unnamed_cfstring_.59@PAGE
Lloh989:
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
Lloh990:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh991:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh992:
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
Lloh993:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh994:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh995:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh996:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp367:
	str	x20, [sp]
Lloh997:
	adrp	x2, l__unnamed_cfstring_.338@PAGE
Lloh998:
	add	x2, x2, l__unnamed_cfstring_.338@PAGEOFF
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
Lloh999:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1000:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1001:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh1002:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp643:
	str	x21, [sp]
Lloh1003:
	adrp	x2, l__unnamed_cfstring_.347@PAGE
Lloh1004:
	add	x2, x2, l__unnamed_cfstring_.347@PAGEOFF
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
Lloh1005:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1006:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1007:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh1008:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp605:
	str	x21, [sp]
Lloh1009:
	adrp	x2, l__unnamed_cfstring_.350@PAGE
Lloh1010:
	add	x2, x2, l__unnamed_cfstring_.350@PAGEOFF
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
Lloh1011:
	adrp	x0, l__unnamed_cfstring_.413@PAGE
Lloh1012:
	add	x0, x0, l__unnamed_cfstring_.413@PAGEOFF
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
Lloh1013:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1014:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1015:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh1016:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp353:
	str	x20, [sp]
Lloh1017:
	adrp	x2, l__unnamed_cfstring_.385@PAGE
Lloh1018:
	add	x2, x2, l__unnamed_cfstring_.385@PAGEOFF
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
	.loh AdrpLdr	Lloh679, Lloh680
	.loh AdrpAdrp	Lloh677, Lloh679
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpLdrGotLdr	Lloh674, Lloh675, Lloh676
	.loh AdrpLdrGotLdr	Lloh684, Lloh685, Lloh686
	.loh AdrpLdrGotLdr	Lloh681, Lloh682, Lloh683
	.loh AdrpAdd	Lloh687, Lloh688
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpLdr	Lloh691, Lloh692
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpAdrp	Lloh698, Lloh699
	.loh AdrpAdrp	Lloh697, Lloh698
	.loh AdrpLdrGotLdr	Lloh704, Lloh705, Lloh706
	.loh AdrpAdrp	Lloh703, Lloh704
	.loh AdrpAdrp	Lloh702, Lloh703
	.loh AdrpAdrp	Lloh701, Lloh702
	.loh AdrpAdrp	Lloh700, Lloh701
	.loh AdrpLdrGotLdr	Lloh707, Lloh708, Lloh709
	.loh AdrpAdd	Lloh710, Lloh711
	.loh AdrpAdd	Lloh712, Lloh713
	.loh AdrpAdd	Lloh714, Lloh715
	.loh AdrpAdd	Lloh716, Lloh717
	.loh AdrpAdd	Lloh718, Lloh719
	.loh AdrpAdd	Lloh720, Lloh721
	.loh AdrpAdd	Lloh726, Lloh727
	.loh AdrpAdd	Lloh724, Lloh725
	.loh AdrpAdd	Lloh722, Lloh723
	.loh AdrpLdr	Lloh728, Lloh729
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpLdr	Lloh736, Lloh737
	.loh AdrpAdrp	Lloh734, Lloh736
	.loh AdrpLdr	Lloh734, Lloh735
	.loh AdrpAdrp	Lloh732, Lloh734
	.loh AdrpLdr	Lloh732, Lloh733
	.loh AdrpLdr	Lloh738, Lloh739
	.loh AdrpLdr	Lloh742, Lloh743
	.loh AdrpAdrp	Lloh740, Lloh742
	.loh AdrpLdr	Lloh740, Lloh741
	.loh AdrpLdr	Lloh748, Lloh749
	.loh AdrpAdrp	Lloh746, Lloh748
	.loh AdrpLdr	Lloh746, Lloh747
	.loh AdrpAdrp	Lloh744, Lloh746
	.loh AdrpLdr	Lloh744, Lloh745
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpLdr	Lloh752, Lloh753
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpAdrp	Lloh754, Lloh756
	.loh AdrpLdr	Lloh754, Lloh755
	.loh AdrpLdr	Lloh758, Lloh759
	.loh AdrpLdr	Lloh760, Lloh761
	.loh AdrpLdr	Lloh762, Lloh763
	.loh AdrpLdr	Lloh764, Lloh765
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpAdrp	Lloh766, Lloh768
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpLdr	Lloh770, Lloh771
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpAdrp	Lloh772, Lloh774
	.loh AdrpLdr	Lloh772, Lloh773
	.loh AdrpAdd	Lloh776, Lloh777
	.loh AdrpAdd	Lloh778, Lloh779
	.loh AdrpLdr	Lloh780, Lloh781
	.loh AdrpAdd	Lloh782, Lloh783
	.loh AdrpAdd	Lloh784, Lloh785
	.loh AdrpAdd	Lloh786, Lloh787
	.loh AdrpLdr	Lloh788, Lloh789
	.loh AdrpLdr	Lloh790, Lloh791
	.loh AdrpAdd	Lloh792, Lloh793
	.loh AdrpAdd	Lloh794, Lloh795
	.loh AdrpLdr	Lloh796, Lloh797
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpLdr	Lloh804, Lloh805
	.loh AdrpAdrp	Lloh802, Lloh804
	.loh AdrpLdr	Lloh802, Lloh803
	.loh AdrpLdr	Lloh806, Lloh807
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpLdr	Lloh812, Lloh813
	.loh AdrpAdrp	Lloh810, Lloh812
	.loh AdrpLdr	Lloh810, Lloh811
	.loh AdrpLdr	Lloh814, Lloh815
	.loh AdrpLdr	Lloh816, Lloh817
	.loh AdrpLdr	Lloh821, Lloh822
	.loh AdrpLdrGotLdr	Lloh818, Lloh819, Lloh820
	.loh AdrpLdr	Lloh823, Lloh824
	.loh AdrpLdr	Lloh825, Lloh826
	.loh AdrpLdr	Lloh827, Lloh828
	.loh AdrpLdr	Lloh829, Lloh830
	.loh AdrpLdr	Lloh831, Lloh832
	.loh AdrpLdr	Lloh833, Lloh834
	.loh AdrpLdr	Lloh835, Lloh836
	.loh AdrpAdrp	Lloh839, Lloh840
	.loh AdrpAdrp	Lloh838, Lloh839
	.loh AdrpAdrp	Lloh837, Lloh838
	.loh AdrpLdr	Lloh841, Lloh842
	.loh AdrpAdd	Lloh843, Lloh844
	.loh AdrpAdd	Lloh845, Lloh846
	.loh AdrpAdd	Lloh847, Lloh848
	.loh AdrpAdd	Lloh849, Lloh850
	.loh AdrpAdd	Lloh851, Lloh852
	.loh AdrpLdr	Lloh855, Lloh856
	.loh AdrpAdrp	Lloh854, Lloh855
	.loh AdrpAdrp	Lloh853, Lloh854
	.loh AdrpLdr	Lloh859, Lloh860
	.loh AdrpAdrp	Lloh857, Lloh859
	.loh AdrpLdr	Lloh857, Lloh858
	.loh AdrpAdd	Lloh861, Lloh862
	.loh AdrpAdd	Lloh863, Lloh864
	.loh AdrpAdd	Lloh869, Lloh870
	.loh AdrpLdr	Lloh867, Lloh868
	.loh AdrpAdrp	Lloh865, Lloh867
	.loh AdrpLdr	Lloh865, Lloh866
	.loh AdrpLdr	Lloh871, Lloh872
	.loh AdrpAdd	Lloh877, Lloh878
	.loh AdrpAdd	Lloh875, Lloh876
	.loh AdrpLdr	Lloh873, Lloh874
	.loh AdrpAdd	Lloh879, Lloh880
	.loh AdrpAdd	Lloh881, Lloh882
	.loh AdrpLdr	Lloh888, Lloh889
	.loh AdrpAdrp	Lloh886, Lloh888
	.loh AdrpLdr	Lloh886, Lloh887
	.loh AdrpAdrp	Lloh885, Lloh886
	.loh AdrpAdrp	Lloh884, Lloh885
	.loh AdrpAdrp	Lloh883, Lloh884
	.loh AdrpLdr	Lloh898, Lloh899
	.loh AdrpAdrp	Lloh896, Lloh898
	.loh AdrpLdr	Lloh896, Lloh897
	.loh AdrpAdrp	Lloh894, Lloh896
	.loh AdrpLdr	Lloh894, Lloh895
	.loh AdrpAdrp	Lloh892, Lloh894
	.loh AdrpLdr	Lloh892, Lloh893
	.loh AdrpAdrp	Lloh890, Lloh892
	.loh AdrpLdr	Lloh890, Lloh891
	.loh AdrpAdd	Lloh902, Lloh903
	.loh AdrpLdr	Lloh900, Lloh901
	.loh AdrpLdr	Lloh906, Lloh907
	.loh AdrpAdrp	Lloh904, Lloh906
	.loh AdrpLdr	Lloh904, Lloh905
	.loh AdrpLdr	Lloh908, Lloh909
	.loh AdrpLdr	Lloh910, Lloh911
	.loh AdrpLdr	Lloh912, Lloh913
	.loh AdrpLdr	Lloh914, Lloh915
	.loh AdrpLdr	Lloh916, Lloh917
	.loh AdrpLdr	Lloh918, Lloh919
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpLdr	Lloh922, Lloh923
	.loh AdrpAdrp	Lloh920, Lloh922
	.loh AdrpLdr	Lloh920, Lloh921
	.loh AdrpLdr	Lloh926, Lloh927
	.loh AdrpLdr	Lloh928, Lloh929
	.loh AdrpLdr	Lloh930, Lloh931
	.loh AdrpLdr	Lloh936, Lloh937
	.loh AdrpAdrp	Lloh934, Lloh936
	.loh AdrpLdr	Lloh934, Lloh935
	.loh AdrpAdrp	Lloh932, Lloh934
	.loh AdrpLdr	Lloh932, Lloh933
	.loh AdrpLdr	Lloh942, Lloh943
	.loh AdrpAdrp	Lloh940, Lloh942
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpAdrp	Lloh938, Lloh940
	.loh AdrpLdr	Lloh938, Lloh939
	.loh AdrpLdr	Lloh948, Lloh949
	.loh AdrpAdrp	Lloh946, Lloh948
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpAdrp	Lloh944, Lloh946
	.loh AdrpLdr	Lloh944, Lloh945
	.loh AdrpLdr	Lloh950, Lloh951
	.loh AdrpLdr	Lloh952, Lloh953
	.loh AdrpLdr	Lloh956, Lloh957
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpLdr	Lloh960, Lloh961
	.loh AdrpAdrp	Lloh958, Lloh960
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpLdr	Lloh964, Lloh965
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpLdr	Lloh970, Lloh971
	.loh AdrpLdr	Lloh972, Lloh973
	.loh AdrpAdd	Lloh980, Lloh981
	.loh AdrpLdr	Lloh977, Lloh978
	.loh AdrpLdr	Lloh976, Lloh979
	.loh AdrpAdrp	Lloh974, Lloh976
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpLdr	Lloh982, Lloh983
	.loh AdrpLdr	Lloh986, Lloh987
	.loh AdrpAdrp	Lloh984, Lloh986
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpAdd	Lloh988, Lloh989
	.loh AdrpLdrGotLdr	Lloh990, Lloh991, Lloh992
	.loh AdrpAdd	Lloh997, Lloh998
	.loh AdrpLdr	Lloh995, Lloh996
	.loh AdrpAdrp	Lloh993, Lloh995
	.loh AdrpLdr	Lloh993, Lloh994
	.loh AdrpAdd	Lloh1003, Lloh1004
	.loh AdrpLdr	Lloh1001, Lloh1002
	.loh AdrpAdrp	Lloh999, Lloh1001
	.loh AdrpLdr	Lloh999, Lloh1000
	.loh AdrpAdd	Lloh1009, Lloh1010
	.loh AdrpLdr	Lloh1007, Lloh1008
	.loh AdrpAdrp	Lloh1005, Lloh1007
	.loh AdrpLdr	Lloh1005, Lloh1006
	.loh AdrpAdd	Lloh1011, Lloh1012
	.loh AdrpAdd	Lloh1017, Lloh1018
	.loh AdrpLdr	Lloh1015, Lloh1016
	.loh AdrpAdrp	Lloh1013, Lloh1015
	.loh AdrpLdr	Lloh1013, Lloh1014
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
Ltmp1075:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1075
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
Lloh1019:
	adrp	x8, _gRoot@PAGE
Lloh1020:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB18_106
; %bb.1:
	adrp	x23, _gEntities@PAGE
	ldrsw	x19, [x23, _gEntities@PAGEOFF]
Lloh1021:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.504@PAGE
Lloh1022:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
	str	x8, [sp, #88]                   ; 8-byte Folded Spill
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.506@PAGE
	adrp	x24, _gLayerHpBgs@PAGE
	adrp	x25, _gLayerHpFills@PAGE
	cmp	w19, #0
	b.le	LBB18_63
; %bb.2:
	mov	x20, #0                         ; =0x0
Lloh1023:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
	ldr	x9, [x26, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Lloh1024:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
	stp	x9, x8, [sp, #64]               ; 16-byte Folded Spill
LBB18_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB18_6 Depth 2
                                        ;     Child Loop BB18_27 Depth 2
                                        ;     Child Loop BB18_44 Depth 2
Lloh1025:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1026:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp661:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp662:
; %bb.4:                                ;   in Loop: Header=BB18_3 Depth=1
	str	x20, [sp, #80]                  ; 8-byte Folded Spill
	cmp	x20, w0, sxtw
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.510@PAGE
	b.lt	LBB18_23
; %bb.5:                                ;   in Loop: Header=BB18_3 Depth=1
Lloh1027:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh1028:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
Lloh1029:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh1030:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh1031:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh1032:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh1033:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh1034:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
Lloh1035:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1036:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
Lloh1037:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh1038:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Lloh1039:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.512@PAGE
Lloh1040:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.512@PAGEOFF]
	stp	x8, x9, [sp, #16]               ; 16-byte Folded Spill
Lloh1041:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.474@PAGE
Lloh1042:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.474@PAGEOFF]
Lloh1043:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.514@PAGE
Lloh1044:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.514@PAGEOFF]
Lloh1045:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh1046:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
Lloh1047:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh1048:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
LBB18_6:                                ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1049:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1050:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp663:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp664:
; %bb.7:                                ;   in Loop: Header=BB18_6 Depth=2
	mov	x26, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.510@PAGEOFF]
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
Lloh1051:
	adrp	x8, _gClearColor@PAGE
Lloh1052:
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
Lloh1053:
	adrp	x8, _gPaletteColors@PAGE
Lloh1054:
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
Lloh1055:
	adrp	x8, _gRoot@PAGE
Lloh1056:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp689:
	mov	x1, x24
	mov	x2, x19
	bl	_objc_msgSend
Ltmp690:
; %bb.20:                               ;   in Loop: Header=BB18_6 Depth=2
Lloh1057:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1058:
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
Lloh1059:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1060:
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
Lloh1061:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1062:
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
Lloh1063:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1064:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp698:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp699:
; %bb.25:                               ;   in Loop: Header=BB18_3 Depth=1
	cmp	x19, w0, sxtw
	b.lt	LBB18_40
; %bb.26:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1065:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh1066:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Lloh1067:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.474@PAGE
Lloh1068:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.474@PAGEOFF]
Lloh1069:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.517@PAGE
Lloh1070:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.517@PAGEOFF]
Lloh1071:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.519@PAGE
Lloh1072:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.519@PAGEOFF]
Lloh1073:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.521@PAGE
Lloh1074:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.521@PAGEOFF]
Lloh1075:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1076:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
Lloh1077:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.476@PAGE
Lloh1078:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.476@PAGEOFF]
Lloh1079:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh1080:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
LBB18_27:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1081:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.515@PAGE
Lloh1082:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.515@PAGEOFF]
Ltmp700:
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp701:
; %bb.28:                               ;   in Loop: Header=BB18_27 Depth=2
	mov	x28, x0
Lloh1083:
	adrp	x8, _gBounds.0@PAGE
Lloh1084:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1085:
	adrp	x8, _gBounds.1@PAGE
Lloh1086:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
Lloh1087:
	adrp	x8, _gBounds.2@PAGE
Lloh1088:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
Lloh1089:
	adrp	x8, _gBounds.3@PAGE
Lloh1090:
	ldr	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp702:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp703:
; %bb.29:                               ;   in Loop: Header=BB18_27 Depth=2
Lloh1091:
	adrp	x8, _gClearColor@PAGE
Lloh1092:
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
Lloh1093:
	adrp	x8, _gSnapColor@PAGE
Lloh1094:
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
Lloh1095:
	adrp	x8, _gRoot@PAGE
Lloh1096:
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
Lloh1097:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1098:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp720:
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
Ltmp721:
; %bb.38:                               ;   in Loop: Header=BB18_27 Depth=2
	mov	x0, x28
	bl	_objc_release
Lloh1099:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1100:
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
Lloh1101:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1102:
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
Lloh1103:
	adrp	x8, _gLayerNames@PAGE
Lloh1104:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp727:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp728:
; %bb.42:                               ;   in Loop: Header=BB18_3 Depth=1
	cmp	x19, w0, sxtw
	b.lt	LBB18_58
; %bb.43:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh1106:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
Lloh1107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh1108:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
Lloh1109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.493@PAGE
Lloh1110:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.493@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh1111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.495@PAGE
Lloh1112:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.495@PAGEOFF]
Lloh1113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh1114:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Lloh1115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh1116:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh1117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh1118:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
Lloh1119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.497@PAGE
Lloh1120:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.497@PAGEOFF]
Lloh1121:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1122:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
Lloh1123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh1124:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
Lloh1125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh1126:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
LBB18_44:                               ;   Parent Loop BB18_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
Lloh1127:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.488@PAGE
Lloh1128:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.488@PAGEOFF]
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
Lloh1129:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.489@PAGE
Lloh1130:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.489@PAGEOFF]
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
Lloh1131:
	adrp	x8, _gTextColor@PAGE
Lloh1132:
	ldr	x2, [x8, _gTextColor@PAGEOFF]
Ltmp737:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp738:
; %bb.49:                               ;   in Loop: Header=BB18_44 Depth=2
Lloh1133:
	adrp	x8, _gClearColor@PAGE
Lloh1134:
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
Lloh1135:
	adrp	x8, _gRoot@PAGE
Lloh1136:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp749:
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
Ltmp750:
; %bb.55:                               ;   in Loop: Header=BB18_44 Depth=2
Lloh1137:
	adrp	x8, _gLayerNames@PAGE
Lloh1138:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp751:
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp752:
; %bb.56:                               ;   in Loop: Header=BB18_44 Depth=2
	mov	x0, x23
	bl	_objc_release
Lloh1139:
	adrp	x8, _gLayerNames@PAGE
Lloh1140:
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
Lloh1141:
	adrp	x8, _gLayerNames@PAGE
Lloh1142:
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
Lloh1143:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1144:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Lloh1145:
	adrp	x8, _gHpBgColor@PAGE
Lloh1146:
	ldr	x2, [x8, _gHpBgColor@PAGEOFF]
Ltmp758:
	mov	x1, x20
	bl	_esp_layer_hp_view
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Ltmp759:
; %bb.60:                               ;   in Loop: Header=BB18_3 Depth=1
Lloh1147:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1148:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Lloh1149:
	adrp	x8, _gHpGoodColor@PAGE
Lloh1150:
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
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.506@PAGE
LBB18_63:
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Lloh1151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1152:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
LBB18_64:                               ; =>This Inner Loop Header: Depth=1
Lloh1153:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1154:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp763:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp764:
; %bb.65:                               ;   in Loop: Header=BB18_64 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_69
; %bb.66:                               ;   in Loop: Header=BB18_64 Depth=1
Lloh1155:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1156:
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
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Lloh1157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1158:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
LBB18_70:                               ; =>This Inner Loop Header: Depth=1
Lloh1159:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1160:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp765:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp766:
; %bb.71:                               ;   in Loop: Header=BB18_70 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_75
; %bb.72:                               ;   in Loop: Header=BB18_70 Depth=1
Lloh1161:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1162:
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
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Lloh1163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1164:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
LBB18_76:                               ; =>This Inner Loop Header: Depth=1
Lloh1165:
	adrp	x8, _gLayerNames@PAGE
Lloh1166:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp767:
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp768:
; %bb.77:                               ;   in Loop: Header=BB18_76 Depth=1
	cmp	x19, w0, sxtw
	b.ge	LBB18_81
; %bb.78:                               ;   in Loop: Header=BB18_76 Depth=1
Lloh1167:
	adrp	x8, _gLayerNames@PAGE
Lloh1168:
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
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Lloh1169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1170:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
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
	ldr	x20, [x26, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Lloh1171:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1172:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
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
Lloh1173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1174:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
LBB18_95:                               ; =>This Inner Loop Header: Depth=1
Lloh1175:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1176:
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
Lloh1177:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1178:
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
Lloh1179:
	adrp	x8, _gLayerNames@PAGE
Lloh1180:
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
Lloh1181:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1182:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh1184:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp819:
	str	x19, [sp]
Lloh1185:
	adrp	x2, l__unnamed_cfstring_.509@PAGE
Lloh1186:
	add	x2, x2, l__unnamed_cfstring_.509@PAGEOFF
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
	tbz	x16, #62, Ltmp1076
	brk	#0xc471
Ltmp1076:
	b	_objc_end_catch
LBB18_121:
Ltmp823:
	mov	x19, x0
	bl	_objc_end_catch
LBB18_122:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1019, Lloh1020
	.loh AdrpLdr	Lloh1021, Lloh1022
	.loh AdrpLdr	Lloh1023, Lloh1024
	.loh AdrpLdr	Lloh1025, Lloh1026
	.loh AdrpLdr	Lloh1047, Lloh1048
	.loh AdrpAdrp	Lloh1045, Lloh1047
	.loh AdrpLdr	Lloh1045, Lloh1046
	.loh AdrpAdrp	Lloh1043, Lloh1045
	.loh AdrpLdr	Lloh1043, Lloh1044
	.loh AdrpAdrp	Lloh1041, Lloh1043
	.loh AdrpLdr	Lloh1041, Lloh1042
	.loh AdrpLdr	Lloh1039, Lloh1040
	.loh AdrpAdrp	Lloh1037, Lloh1039
	.loh AdrpLdr	Lloh1037, Lloh1038
	.loh AdrpAdrp	Lloh1035, Lloh1037
	.loh AdrpLdr	Lloh1035, Lloh1036
	.loh AdrpLdr	Lloh1033, Lloh1034
	.loh AdrpAdrp	Lloh1031, Lloh1033
	.loh AdrpLdr	Lloh1031, Lloh1032
	.loh AdrpLdr	Lloh1029, Lloh1030
	.loh AdrpAdrp	Lloh1027, Lloh1029
	.loh AdrpLdr	Lloh1027, Lloh1028
	.loh AdrpLdr	Lloh1049, Lloh1050
	.loh AdrpLdr	Lloh1051, Lloh1052
	.loh AdrpLdr	Lloh1053, Lloh1054
	.loh AdrpLdr	Lloh1055, Lloh1056
	.loh AdrpLdr	Lloh1057, Lloh1058
	.loh AdrpLdr	Lloh1059, Lloh1060
	.loh AdrpLdr	Lloh1061, Lloh1062
	.loh AdrpLdr	Lloh1063, Lloh1064
	.loh AdrpLdr	Lloh1079, Lloh1080
	.loh AdrpAdrp	Lloh1077, Lloh1079
	.loh AdrpLdr	Lloh1077, Lloh1078
	.loh AdrpAdrp	Lloh1075, Lloh1077
	.loh AdrpLdr	Lloh1075, Lloh1076
	.loh AdrpAdrp	Lloh1073, Lloh1075
	.loh AdrpLdr	Lloh1073, Lloh1074
	.loh AdrpAdrp	Lloh1071, Lloh1073
	.loh AdrpLdr	Lloh1071, Lloh1072
	.loh AdrpAdrp	Lloh1069, Lloh1071
	.loh AdrpLdr	Lloh1069, Lloh1070
	.loh AdrpAdrp	Lloh1067, Lloh1069
	.loh AdrpLdr	Lloh1067, Lloh1068
	.loh AdrpAdrp	Lloh1065, Lloh1067
	.loh AdrpLdr	Lloh1065, Lloh1066
	.loh AdrpLdr	Lloh1081, Lloh1082
	.loh AdrpLdr	Lloh1089, Lloh1090
	.loh AdrpAdrp	Lloh1087, Lloh1089
	.loh AdrpLdr	Lloh1087, Lloh1088
	.loh AdrpAdrp	Lloh1085, Lloh1087
	.loh AdrpLdr	Lloh1085, Lloh1086
	.loh AdrpAdrp	Lloh1083, Lloh1085
	.loh AdrpLdr	Lloh1083, Lloh1084
	.loh AdrpLdr	Lloh1091, Lloh1092
	.loh AdrpLdr	Lloh1093, Lloh1094
	.loh AdrpLdr	Lloh1095, Lloh1096
	.loh AdrpLdr	Lloh1097, Lloh1098
	.loh AdrpLdr	Lloh1099, Lloh1100
	.loh AdrpLdr	Lloh1101, Lloh1102
	.loh AdrpLdr	Lloh1103, Lloh1104
	.loh AdrpLdr	Lloh1125, Lloh1126
	.loh AdrpAdrp	Lloh1123, Lloh1125
	.loh AdrpLdr	Lloh1123, Lloh1124
	.loh AdrpAdrp	Lloh1121, Lloh1123
	.loh AdrpLdr	Lloh1121, Lloh1122
	.loh AdrpAdrp	Lloh1119, Lloh1121
	.loh AdrpLdr	Lloh1119, Lloh1120
	.loh AdrpAdrp	Lloh1117, Lloh1119
	.loh AdrpLdr	Lloh1117, Lloh1118
	.loh AdrpAdrp	Lloh1115, Lloh1117
	.loh AdrpLdr	Lloh1115, Lloh1116
	.loh AdrpAdrp	Lloh1113, Lloh1115
	.loh AdrpLdr	Lloh1113, Lloh1114
	.loh AdrpAdrp	Lloh1111, Lloh1113
	.loh AdrpLdr	Lloh1111, Lloh1112
	.loh AdrpLdr	Lloh1109, Lloh1110
	.loh AdrpLdr	Lloh1107, Lloh1108
	.loh AdrpAdrp	Lloh1105, Lloh1107
	.loh AdrpLdr	Lloh1105, Lloh1106
	.loh AdrpLdr	Lloh1127, Lloh1128
	.loh AdrpLdr	Lloh1129, Lloh1130
	.loh AdrpLdr	Lloh1131, Lloh1132
	.loh AdrpLdr	Lloh1133, Lloh1134
	.loh AdrpLdr	Lloh1135, Lloh1136
	.loh AdrpLdr	Lloh1137, Lloh1138
	.loh AdrpLdr	Lloh1139, Lloh1140
	.loh AdrpLdr	Lloh1141, Lloh1142
	.loh AdrpLdr	Lloh1145, Lloh1146
	.loh AdrpAdrp	Lloh1143, Lloh1145
	.loh AdrpLdr	Lloh1143, Lloh1144
	.loh AdrpLdr	Lloh1149, Lloh1150
	.loh AdrpAdrp	Lloh1147, Lloh1149
	.loh AdrpLdr	Lloh1147, Lloh1148
	.loh AdrpLdr	Lloh1151, Lloh1152
	.loh AdrpLdr	Lloh1153, Lloh1154
	.loh AdrpLdr	Lloh1155, Lloh1156
	.loh AdrpLdr	Lloh1157, Lloh1158
	.loh AdrpLdr	Lloh1159, Lloh1160
	.loh AdrpLdr	Lloh1161, Lloh1162
	.loh AdrpLdr	Lloh1163, Lloh1164
	.loh AdrpLdr	Lloh1165, Lloh1166
	.loh AdrpLdr	Lloh1167, Lloh1168
	.loh AdrpLdr	Lloh1169, Lloh1170
	.loh AdrpLdr	Lloh1171, Lloh1172
	.loh AdrpLdr	Lloh1173, Lloh1174
	.loh AdrpLdr	Lloh1175, Lloh1176
	.loh AdrpLdr	Lloh1177, Lloh1178
	.loh AdrpLdr	Lloh1179, Lloh1180
	.loh AdrpAdd	Lloh1185, Lloh1186
	.loh AdrpLdr	Lloh1183, Lloh1184
	.loh AdrpAdrp	Lloh1181, Lloh1183
	.loh AdrpLdr	Lloh1181, Lloh1182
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
Ltmp1077:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1077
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
Lloh1187:
	adrp	x8, _gLastTick@PAGE
	str	d0, [x8, _gLastTick@PAGEOFF]
Lloh1188:
	adrp	x8, _gStatStart@PAGE
	str	d0, [x8, _gStatStart@PAGEOFF]
Lloh1189:
	adrp	x8, _gStatFrames@PAGE
	str	xzr, [x8, _gStatFrames@PAGEOFF]
Lloh1190:
	adrp	x8, _gStatDrawSum@PAGE
	str	xzr, [x8, _gStatDrawSum@PAGEOFF]
Lloh1191:
	adrp	x8, _gStatRenderSum@PAGE
	str	xzr, [x8, _gStatRenderSum@PAGEOFF]
Lloh1192:
	adrp	x8, _gStatEncodeSum@PAGE
	str	xzr, [x8, _gStatEncodeSum@PAGEOFF]
Lloh1193:
	adrp	x8, _gStatXferSum@PAGE
	str	xzr, [x8, _gStatXferSum@PAGEOFF]
Lloh1194:
	adrp	x8, _gStatSendSum@PAGE
	str	xzr, [x8, _gStatSendSum@PAGEOFF]
Lloh1195:
	adrp	x8, _gFPS@PAGE
	str	xzr, [x8, _gFPS@PAGEOFF]
Lloh1196:
	adrp	x8, _gFrameMs@PAGE
	str	xzr, [x8, _gFrameMs@PAGEOFF]
Lloh1197:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh1198:
	adrp	x8, _gLoopFps@PAGE
	str	xzr, [x8, _gLoopFps@PAGEOFF]
Lloh1199:
	adrp	x8, _gRenderMs@PAGE
	str	xzr, [x8, _gRenderMs@PAGEOFF]
Lloh1200:
	adrp	x8, _gEncodeMs@PAGE
	str	xzr, [x8, _gEncodeMs@PAGEOFF]
Lloh1201:
	adrp	x8, _gXferMs@PAGE
	str	xzr, [x8, _gXferMs@PAGEOFF]
Lloh1202:
	adrp	x8, _gSendMs@PAGE
	str	xzr, [x8, _gSendMs@PAGEOFF]
Lloh1203:
	adrp	x8, _gJsFps@PAGE
	str	xzr, [x8, _gJsFps@PAGEOFF]
Lloh1204:
	adrp	x8, _gJsDrawMs@PAGE
	str	xzr, [x8, _gJsDrawMs@PAGEOFF]
Lloh1205:
	adrp	x8, _gJsN@PAGE
	str	wzr, [x8, _gJsN@PAGEOFF]
Lloh1206:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1207:
	adrp	x8, _gDroppedSends@PAGE
	str	xzr, [x8, _gDroppedSends@PAGEOFF]
Lloh1208:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Lloh1209:
	adrp	x8, _gFrames@PAGE
	str	xzr, [x8, _gFrames@PAGEOFF]
Lloh1210:
	adrp	x8, _gSimTime@PAGE
	str	xzr, [x8, _gSimTime@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpAdrp	Lloh1209, Lloh1210
	.loh AdrpAdrp	Lloh1208, Lloh1209
	.loh AdrpAdrp	Lloh1207, Lloh1208
	.loh AdrpAdrp	Lloh1206, Lloh1207
	.loh AdrpAdrp	Lloh1205, Lloh1206
	.loh AdrpAdrp	Lloh1204, Lloh1205
	.loh AdrpAdrp	Lloh1203, Lloh1204
	.loh AdrpAdrp	Lloh1202, Lloh1203
	.loh AdrpAdrp	Lloh1201, Lloh1202
	.loh AdrpAdrp	Lloh1200, Lloh1201
	.loh AdrpAdrp	Lloh1199, Lloh1200
	.loh AdrpAdrp	Lloh1198, Lloh1199
	.loh AdrpAdrp	Lloh1197, Lloh1198
	.loh AdrpAdrp	Lloh1196, Lloh1197
	.loh AdrpAdrp	Lloh1195, Lloh1196
	.loh AdrpAdrp	Lloh1194, Lloh1195
	.loh AdrpAdrp	Lloh1193, Lloh1194
	.loh AdrpAdrp	Lloh1192, Lloh1193
	.loh AdrpAdrp	Lloh1191, Lloh1192
	.loh AdrpAdrp	Lloh1190, Lloh1191
	.loh AdrpAdrp	Lloh1189, Lloh1190
	.loh AdrpAdrp	Lloh1188, Lloh1189
	.loh AdrpAdrp	Lloh1187, Lloh1188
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
Lloh1211:
	adrp	x8, _gTargetFPS@PAGE
Lloh1212:
	ldr	w21, [x8, _gTargetFPS@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1213:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh1214:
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
Lloh1215:
	adrp	x0, ___block_literal_global.526@PAGE
Lloh1216:
	add	x0, x0, ___block_literal_global.526@PAGEOFF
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
Lloh1217:
	adrp	x0, l__unnamed_cfstring_.524@PAGE
Lloh1218:
	add	x0, x0, l__unnamed_cfstring_.524@PAGEOFF
	bl	_esp_set_error
LBB20_3:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1078
	brk	#0xc471
Ltmp1078:
	b	_objc_release
	.loh AdrpLdrGot	Lloh1213, Lloh1214
	.loh AdrpLdr	Lloh1211, Lloh1212
	.loh AdrpAdd	Lloh1215, Lloh1216
	.loh AdrpAdd	Lloh1217, Lloh1218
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
Lloh1219:
	adrp	x9, l__unnamed_cfstring_.54@PAGE
Lloh1220:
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
	.loh AdrpAdd	Lloh1219, Lloh1220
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
	tbz	x16, #62, Ltmp1079
	brk	#0xc471
Ltmp1079:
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
Lloh1221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.319@PAGE
Lloh1222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.319@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh1223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB23_2
; %bb.1:
	str	x19, [sp]
Lloh1225:
	adrp	x0, l__unnamed_cfstring_.322@PAGE
Lloh1226:
	add	x0, x0, l__unnamed_cfstring_.322@PAGEOFF
	bl	_rl_log
LBB23_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1080
	brk	#0xc471
Ltmp1080:
	b	_objc_release
	.loh AdrpLdr	Lloh1223, Lloh1224
	.loh AdrpLdr	Lloh1221, Lloh1222
	.loh AdrpAdd	Lloh1225, Lloh1226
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
Lloh1227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.504@PAGE
Lloh1228:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cmp	w21, w0
	b.lt	LBB24_3
; %bb.1:
Lloh1229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.360@PAGE
Lloh1230:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.360@PAGEOFF]
	str	x8, [sp]                        ; 8-byte Folded Spill
Lloh1231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh1232:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Lloh1233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh1234:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Lloh1235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.374@PAGE
Lloh1236:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.374@PAGEOFF]
Lloh1237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1238:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
Lloh1239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh1240:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
Lloh1241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh1242:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
LBB24_2:                                ; =>This Inner Loop Header: Depth=1
Lloh1243:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.510@PAGE
Lloh1244:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.510@PAGEOFF]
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
Lloh1245:
	adrp	x8, _gRoot@PAGE
Lloh1246:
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
Lloh1247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.506@PAGE
Lloh1248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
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
	tbz	x16, #62, Ltmp1081
	brk	#0xc471
Ltmp1081:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh1227, Lloh1228
	.loh AdrpLdr	Lloh1241, Lloh1242
	.loh AdrpAdrp	Lloh1239, Lloh1241
	.loh AdrpLdr	Lloh1239, Lloh1240
	.loh AdrpAdrp	Lloh1237, Lloh1239
	.loh AdrpLdr	Lloh1237, Lloh1238
	.loh AdrpAdrp	Lloh1235, Lloh1237
	.loh AdrpLdr	Lloh1235, Lloh1236
	.loh AdrpAdrp	Lloh1233, Lloh1235
	.loh AdrpLdr	Lloh1233, Lloh1234
	.loh AdrpAdrp	Lloh1231, Lloh1233
	.loh AdrpLdr	Lloh1231, Lloh1232
	.loh AdrpLdr	Lloh1229, Lloh1230
	.loh AdrpLdr	Lloh1245, Lloh1246
	.loh AdrpLdr	Lloh1243, Lloh1244
	.loh AdrpLdr	Lloh1247, Lloh1248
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
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
lCPI25_13:
	.quad	0x3fe999999999999a              ; double 0.80000000000000004
lCPI25_14:
	.quad	0x3fdccccccccccccd              ; double 0.45000000000000001
lCPI25_15:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI25_16:
	.quad	0x3fd147ae147ae148              ; double 0.27000000000000002
lCPI25_17:
	.quad	0x3fcd70a3d70a3d71              ; double 0.23000000000000001
lCPI25_18:
	.quad	0x3feae147ae147ae1              ; double 0.83999999999999997
lCPI25_19:
	.quad	0x3fa47ae147ae147b              ; double 0.040000000000000001
lCPI25_20:
	.quad	0x3fc851eb851eb852              ; double 0.19
lCPI25_21:
	.quad	0x3fea3d70a3d70a3d              ; double 0.81999999999999995
lCPI25_22:
	.quad	0x3fd6666666666666              ; double 0.34999999999999998
lCPI25_23:
	.quad	0x4074a00000000000              ; double 330
lCPI25_24:
	.quad	0x4050800000000000              ; double 66
lCPI25_25:
	.quad	0x3fe000d1b71758e2              ; double 0.50009999999999999
lCPI25_26:
	.quad	0x4060400000000000              ; double 130
lCPI25_27:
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
Lloh1249:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1250:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1251:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x8, _gRunning@PAGE
	ldrb	w8, [x8, _gRunning@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB25_150
; %bb.1:
	bl	_objc_autoreleasePoolPush
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh1252:
	adrp	x8, _gMode@PAGE
Lloh1253:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh1254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh1255:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh1256:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1257:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x28
	bl	_objc_msgSend
	adrp	x19, _gCanvasTitleSeen@PAGE
	str	x28, [sp, #96]                  ; 8-byte Folded Spill
	cbz	w0, LBB25_11
; %bb.2:
	ldrb	w8, [x19, _gCanvasTitleSeen@PAGEOFF]
	tbnz	w8, #0, LBB25_11
; %bb.3:
Lloh1258:
	adrp	x8, _gCanvasStartTime@PAGE
Lloh1259:
	ldr	d0, [x8, _gCanvasStartTime@PAGEOFF]
	fsub	d0, d8, d0
	fmov	d1, #6.00000000
	fcmp	d0, d1
	b.le	LBB25_11
; %bb.4:
Lloh1260:
	adrp	x20, l__unnamed_cfstring_.541@PAGE
Lloh1261:
	add	x20, x20, l__unnamed_cfstring_.541@PAGEOFF
	str	x20, [sp]
Lloh1262:
	adrp	x0, l__unnamed_cfstring_.544@PAGE
Lloh1263:
	add	x0, x0, l__unnamed_cfstring_.544@PAGEOFF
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
Lloh1264:
	adrp	x0, l__unnamed_cfstring_.59@PAGE
Lloh1265:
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
Lloh1266:
	adrp	x8, _gMode@PAGE
Lloh1267:
	ldr	x0, [x8, _gMode@PAGEOFF]
Lloh1268:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1269:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	ldr	x28, [sp, #96]                  ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
	cbz	w0, LBB25_8
; %bb.7:
	bl	_esp_layers_apply_count
LBB25_8:
	bl	_esp_reset_stats
	str	x20, [sp]
Lloh1270:
	adrp	x0, l__unnamed_cfstring_.550@PAGE
Lloh1271:
	add	x0, x0, l__unnamed_cfstring_.550@PAGEOFF
	bl	_rl_log
	b	LBB25_10
LBB25_9:
Lloh1272:
	adrp	x0, l__unnamed_cfstring_.547@PAGE
Lloh1273:
	add	x0, x0, l__unnamed_cfstring_.547@PAGEOFF
	bl	_esp_set_error
	ldr	x28, [sp, #96]                  ; 8-byte Folded Reload
LBB25_10:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
LBB25_11:
Lloh1274:
	adrp	x8, _gLastTick@PAGE
	ldr	d0, [x8, _gLastTick@PAGEOFF]
	fsub	d0, d8, d0
	str	d8, [sp, #88]                   ; 8-byte Folded Spill
	str	d8, [x8, _gLastTick@PAGEOFF]
Lloh1275:
	adrp	x8, lCPI25_0@PAGE
Lloh1276:
	ldr	d1, [x8, lCPI25_0@PAGEOFF]
	fcmp	d0, d1
	b.hi	LBB25_13
; %bb.12:
Lloh1277:
	adrp	x8, _gTargetFPS@PAGE
Lloh1278:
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
Lloh1279:
	adrp	x8, _gBounds.3@PAGE
Lloh1280:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Lloh1281:
	adrp	x8, _gSimTime@PAGE
	ldr	d2, [x8, _gSimTime@PAGEOFF]
	fadd	d2, d8, d2
	str	d2, [x8, _gSimTime@PAGEOFF]
Lloh1282:
	adrp	x8, _gEntities@PAGE
Lloh1283:
	ldr	w21, [x8, _gEntities@PAGEOFF]
	cmp	w21, #1
	b.lt	LBB25_29
; %bb.14:
	mov	x22, #0                         ; =0x0
	fmov	d2, #-8.00000000
	fadd	d2, d1, d2
	fmov	d3, #1.00000000
	fcmp	d1, d3
Lloh1284:
	adrp	x8, lCPI25_1@PAGE
Lloh1285:
	ldr	d1, [x8, lCPI25_1@PAGEOFF]
	fcsel	d10, d2, d1, gt
	fmov	d1, #-30.00000000
	fadd	d1, d0, d1
	fcmp	d0, d3
Lloh1286:
	adrp	x8, lCPI25_2@PAGE
Lloh1287:
	ldr	d0, [x8, lCPI25_2@PAGEOFF]
	fcsel	d11, d1, d0, gt
Lloh1288:
	adrp	x23, _gEnts@PAGE+32
Lloh1289:
	add	x23, x23, _gEnts@PAGEOFF+32
Lloh1290:
	adrp	x8, lCPI25_3@PAGE
Lloh1291:
	ldr	d12, [x8, lCPI25_3@PAGEOFF]
Lloh1292:
	adrp	x8, lCPI25_4@PAGE
Lloh1293:
	ldr	d0, [x8, lCPI25_4@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
	mov	x24, #4620693217682128896       ; =0x4020000000000000
Lloh1294:
	adrp	x8, lCPI25_5@PAGE
Lloh1295:
	ldr	d14, [x8, lCPI25_5@PAGEOFF]
	mov	x25, #140737488355328           ; =0x800000000000
	movk	x25, #16465, lsl #48
Lloh1296:
	adrp	x8, lCPI25_6@PAGE
Lloh1297:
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
Lloh1298:
	adrp	x8, _gMode@PAGE
Lloh1299:
	ldr	x8, [x8, _gMode@PAGEOFF]
Lloh1300:
	adrp	x9, l__unnamed_cfstring_.74@PAGE
Lloh1301:
	add	x9, x9, l__unnamed_cfstring_.74@PAGEOFF
	cmp	x8, #0
	csel	x21, x9, x8, eq
	mov	x0, x21
	bl	_objc_retain
Lloh1302:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1303:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	mov	x0, x21
	mov	x1, x28
	bl	_objc_msgSend
	str	x21, [sp, #104]                 ; 8-byte Folded Spill
	str	d8, [sp, #72]                   ; 8-byte Folded Spill
	cbz	w0, LBB25_55
; %bb.30:
Lloh1304:
	adrp	x8, _gRoot@PAGE
Lloh1305:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	movi.2d	v12, #0000000000000000
	cbz	x8, LBB25_106
; %bb.31:
Lloh1306:
	adrp	x8, _gEntities@PAGE
Lloh1307:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB25_106
; %bb.32:
	mov	x23, #0                         ; =0x0
Lloh1308:
	adrp	x8, _gBounds.3@PAGE
Lloh1309:
	ldr	d1, [x8, _gBounds.3@PAGEOFF]
	ldr	d0, [x20, _gBounds.2@PAGEOFF]
Lloh1310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.506@PAGE
Lloh1311:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Lloh1312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.446@PAGE
Lloh1313:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.446@PAGEOFF]
Lloh1314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.553@PAGE
Lloh1315:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.553@PAGEOFF]
	stp	x8, x9, [sp, #208]              ; 16-byte Folded Spill
	fmov	d9, #0.50000000
	fmul	d0, d0, d9
	stp	d0, d1, [sp, #192]              ; 16-byte Folded Spill
Lloh1316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.555@PAGE
Lloh1317:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.555@PAGEOFF]
Lloh1318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.557@PAGE
Lloh1319:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.557@PAGEOFF]
	stp	x8, x9, [sp, #176]              ; 16-byte Folded Spill
Lloh1320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.559@PAGE
Lloh1321:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.559@PAGEOFF]
Lloh1322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.561@PAGE
Lloh1323:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.561@PAGEOFF]
	stp	x8, x9, [sp, #160]              ; 16-byte Folded Spill
Lloh1324:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh1325:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Lloh1326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh1327:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh1328:
	adrp	x25, _gEnts@PAGE
Lloh1329:
	add	x25, x25, _gEnts@PAGEOFF
Lloh1330:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
	stp	x8, x10, [sp, #120]             ; 16-byte Folded Spill
	fmov	d14, #1.00000000
Lloh1331:
	ldr	x8, [x9, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh1332:
	adrp	x8, lCPI25_7@PAGE
Lloh1333:
	adrp	x9, lCPI25_8@PAGE
Lloh1334:
	ldr	d0, [x8, lCPI25_7@PAGEOFF]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
Lloh1335:
	ldr	d0, [x9, lCPI25_8@PAGEOFF]
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
Lloh1336:
	adrp	x8, lCPI25_9@PAGE
Lloh1337:
	ldr	d13, [x8, lCPI25_9@PAGEOFF]
Lloh1338:
	adrp	x8, lCPI25_10@PAGE
Lloh1339:
	ldr	d10, [x8, lCPI25_10@PAGEOFF]
Lloh1340:
	adrp	x8, lCPI25_26@PAGE
Lloh1341:
	ldr	d12, [x8, lCPI25_26@PAGEOFF]
	fmov	d11, #-7.00000000
	str	x19, [sp, #136]                 ; 8-byte Folded Spill
LBB25_33:                               ; =>This Inner Loop Header: Depth=1
Lloh1342:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1343:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Ltmp920:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp921:
; %bb.34:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x21, x0
Lloh1344:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1345:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp923:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp924:
; %bb.35:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x22, x0
Lloh1346:
	adrp	x8, _gLayerNames@PAGE
Lloh1347:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp926:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp927:
; %bb.36:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x26, x0
Lloh1348:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1349:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Ltmp929:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp930:
; %bb.37:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x27, x0
Lloh1350:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1351:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Ltmp932:
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp933:
; %bb.38:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x28, x0
	ldp	d0, d1, [x25]
	ldp	d2, d3, [x25, #16]
Ltmp934:
	mov	x0, x21
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp935:
; %bb.39:                               ;   in Loop: Header=BB25_33 Depth=1
Lloh1352:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.551@PAGE
Lloh1353:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.551@PAGEOFF]
Ltmp937:
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp938:
; %bb.40:                               ;   in Loop: Header=BB25_33 Depth=1
Ltmp939:
	mov	x19, x0
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	ldp	d0, d1, [sp, #192]              ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp940:
; %bb.41:                               ;   in Loop: Header=BB25_33 Depth=1
	ldp	d0, d1, [x25, #16]
	fmul	d0, d0, d9
	ldp	d2, d3, [x25]
	fadd	d0, d2, d0
	fadd	d1, d3, d1
Ltmp941:
	mov	x0, x19
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp942:
; %bb.42:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp943:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp944:
; %bb.43:                               ;   in Loop: Header=BB25_33 Depth=1
Ltmp945:
	mov	x2, x0
	mov	x0, x22
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp946:
; %bb.44:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	w8, w23
	mov	w9, #52429                      ; =0xcccd
	movk	w9, #52428, lsl #16
	umull	x8, w8, w9
	lsr	x8, x8, #34
	add	w8, w8, w8, lsl #2
	neg	w8, w8
Lloh1354:
	adrp	x9, _gBounds.3@PAGE
Lloh1355:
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
Ltmp948:
	fmov	d3, #14.00000000
	mov	x0, x26
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	mov.16b	v2, v12
	bl	_objc_msgSend
Ltmp949:
; %bb.45:                               ;   in Loop: Header=BB25_33 Depth=1
	fcvtzs	w24, d15
	ldr	w8, [x25, #80]
	cmp	w8, w24
	b.eq	LBB25_49
; %bb.46:                               ;   in Loop: Header=BB25_33 Depth=1
Lloh1356:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1357:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	add	x8, x23, #1
Ltmp950:
	stp	x8, x24, [sp]
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
Lloh1358:
	adrp	x2, l__unnamed_cfstring_.564@PAGE
Lloh1359:
	add	x2, x2, l__unnamed_cfstring_.564@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp951:
; %bb.47:                               ;   in Loop: Header=BB25_33 Depth=1
Ltmp952:
	mov	x20, x0
	mov	x0, x26
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
Ltmp953:
; %bb.48:                               ;   in Loop: Header=BB25_33 Depth=1
	mov	x0, x20
	bl	_objc_release
	str	w24, [x25, #80]
LBB25_49:                               ;   in Loop: Header=BB25_33 Depth=1
	ldp	d0, d1, [x25]
	fadd	d1, d1, d11
	ldr	d2, [x25, #16]
Ltmp954:
	fmov	d3, #4.00000000
	mov	x0, x27
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp955:
; %bb.50:                               ;   in Loop: Header=BB25_33 Depth=1
	ldp	d0, d1, [x25]
	fadd	d1, d1, d11
	ldr	d2, [x25, #16]
	ldr	d3, [x25, #48]
	fmul	d2, d2, d3
Ltmp956:
	fmov	d3, #4.00000000
	mov	x0, x28
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp957:
; %bb.51:                               ;   in Loop: Header=BB25_33 Depth=1
	ldr	d0, [x25, #48]
	fmov	d1, #0.25000000
	fcmp	d0, d1
	cset	w8, gt
	fcmp	d0, d9
	mov	w9, #2                          ; =0x2
	csel	w8, w9, w8, gt
	ldr	w9, [x25, #76]
	cmp	w8, w9
	b.eq	LBB25_53
; %bb.52:                               ;   in Loop: Header=BB25_33 Depth=1
	str	w8, [x25, #76]
	fcmp	d0, d1
Lloh1360:
	adrp	x8, _gHpMidColor@PAGE
Lloh1361:
	add	x8, x8, _gHpMidColor@PAGEOFF
Lloh1362:
	adrp	x9, _gHpBadColor@PAGE
Lloh1363:
	add	x9, x9, _gHpBadColor@PAGEOFF
	csel	x8, x8, x9, gt
	fcmp	d0, d9
Lloh1364:
	adrp	x9, _gHpGoodColor@PAGE
Lloh1365:
	add	x9, x9, _gHpGoodColor@PAGEOFF
	csel	x8, x9, x8, gt
	ldr	x2, [x8]
Ltmp959:
	mov	x0, x28
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp960:
LBB25_53:                               ;   in Loop: Header=BB25_33 Depth=1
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
Lloh1366:
	adrp	x8, _gEntities@PAGE
Lloh1367:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	add	x25, x25, #88
	cmp	x23, x8
	ldr	x19, [sp, #136]                 ; 8-byte Folded Reload
	b.lt	LBB25_33
LBB25_54:
	movi.2d	v10, #0000000000000000
	movi.2d	v11, #0000000000000000
	movi.2d	v8, #0000000000000000
	movi.2d	v12, #0000000000000000
	b	LBB25_108
LBB25_55:
Lloh1368:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1369:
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
Lloh1370:
	adrp	x8, _gBounds.3@PAGE
Lloh1371:
	ldr	d11, [x8, _gBounds.3@PAGEOFF]
	fcmp	d11, d0
	b.mi	LBB25_106
; %bb.58:
Lloh1372:
	adrp	x8, _gImageScale@PAGE
Lloh1373:
	ldr	d2, [x8, _gImageScale@PAGEOFF]
	mov.16b	v0, v9
	mov.16b	v1, v11
	mov	w0, #0                          ; =0x0
	bl	_UIGraphicsBeginImageContextWithOptions
	bl	_UIGraphicsGetCurrentContext
	cbz	x0, LBB25_105
; %bb.59:
	mov	x22, x0
	str	d8, [sp, #136]                  ; 8-byte Folded Spill
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetShouldAntialias
	mov	x0, x22
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetAllowsAntialiasing
Lloh1374:
	adrp	x8, _gEntities@PAGE
Lloh1375:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	adrp	x19, lCPI25_22@PAGE
	cmp	w8, #1
	b.lt	LBB25_80
; %bb.60:
	mov	x20, #0                         ; =0x0
	fmov	d0, #0.50000000
Lloh1376:
	adrp	x26, _gEnts@PAGE
Lloh1377:
	add	x26, x26, _gEnts@PAGEOFF
	fmul	d0, d9, d0
	str	d0, [sp, #208]                  ; 8-byte Folded Spill
Lloh1378:
	adrp	x8, lCPI25_14@PAGE
Lloh1379:
	ldr	d0, [x8, lCPI25_14@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
Lloh1380:
	adrp	x27, _kEspPalette@PAGE
Lloh1381:
	add	x27, x27, _kEspPalette@PAGEOFF
Lloh1382:
	adrp	x8, lCPI25_15@PAGE
Lloh1383:
	ldr	d0, [x8, lCPI25_15@PAGEOFF]
	str	d0, [sp, #200]                  ; 8-byte Folded Spill
Lloh1384:
	adrp	x8, lCPI25_20@PAGE
Lloh1385:
	ldr	d0, [x8, lCPI25_20@PAGEOFF]
	str	d0, [sp, #192]                  ; 8-byte Folded Spill
	mov	w28, #24                        ; =0x18
	fmov	d15, #1.00000000
	fmov	d10, #-7.00000000
Lloh1386:
	adrp	x8, lCPI25_21@PAGE
Lloh1387:
	ldr	d0, [x8, lCPI25_21@PAGEOFF]
	str	d0, [sp, #184]                  ; 8-byte Folded Spill
	ldr	d0, [x19, lCPI25_22@PAGEOFF]
	str	d0, [sp, #176]                  ; 8-byte Folded Spill
Lloh1388:
	adrp	x8, lCPI25_7@PAGE
Lloh1389:
	ldr	d9, [x8, lCPI25_7@PAGEOFF]
Lloh1390:
	adrp	x8, lCPI25_8@PAGE
Lloh1391:
	ldr	d8, [x8, lCPI25_8@PAGEOFF]
Lloh1392:
	adrp	x8, lCPI25_9@PAGE
Lloh1393:
	ldr	d12, [x8, lCPI25_9@PAGEOFF]
Lloh1394:
	adrp	x8, lCPI25_10@PAGE
Lloh1395:
	ldr	d13, [x8, lCPI25_10@PAGEOFF]
Lloh1396:
	adrp	x8, lCPI25_18@PAGE
Lloh1397:
	ldr	d0, [x8, lCPI25_18@PAGEOFF]
	str	d0, [sp, #168]                  ; 8-byte Folded Spill
Lloh1398:
	adrp	x8, lCPI25_19@PAGE
Lloh1399:
	ldr	d0, [x8, lCPI25_19@PAGEOFF]
	str	d0, [sp, #160]                  ; 8-byte Folded Spill
Lloh1400:
	adrp	x8, lCPI25_16@PAGE
Lloh1401:
	ldr	d0, [x8, lCPI25_16@PAGEOFF]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
Lloh1402:
	adrp	x8, lCPI25_17@PAGE
Lloh1403:
	ldr	d0, [x8, lCPI25_17@PAGEOFF]
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
Lloh1404:
	adrp	x19, l_.str.568@PAGE
Lloh1405:
	add	x19, x19, l_.str.568@PAGEOFF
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
	mov	x0, x22
	ldr	d3, [sp, #216]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBStrokeColor
Ltmp837:
; %bb.62:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp838:
	fmov	d0, #1.00000000
	mov	x0, x22
	bl	_CGContextSetLineWidth
Ltmp839:
; %bb.63:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp840:
	mov	x0, x22
	ldr	d0, [sp, #208]                  ; 8-byte Folded Reload
	mov.16b	v1, v11
	bl	_CGContextMoveToPoint
Ltmp841:
; %bb.64:                               ;   in Loop: Header=BB25_61 Depth=1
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
Ltmp842:
	mov	x0, x22
	bl	_CGContextAddLineToPoint
Ltmp843:
; %bb.65:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp844:
	mov	x0, x22
	bl	_CGContextStrokePath
Ltmp845:
; %bb.66:                               ;   in Loop: Header=BB25_61 Depth=1
	ldp	d0, d1, [x25]
	ldr	d2, [x25, #16]
Ltmp846:
	fmov	d3, #1.00000000
	mov	x0, x22
	bl	_CGContextSetRGBStrokeColor
Ltmp847:
; %bb.67:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp848:
	fmov	d0, #1.50000000
	mov	x0, x22
	bl	_CGContextSetLineWidth
Ltmp849:
; %bb.68:                               ;   in Loop: Header=BB25_61 Depth=1
	ldr	d0, [x26]
	ldr	d1, [x23]
	ldr	d2, [x21]
	ldr	d3, [x24]
Ltmp850:
	mov	x0, x22
	bl	_CGContextStrokeRect
Ltmp851:
; %bb.69:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp852:
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	mov	x0, x22
	ldr	d3, [sp, #200]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp853:
; %bb.70:                               ;   in Loop: Header=BB25_61 Depth=1
	ldr	d0, [x26]
	ldr	d1, [x23]
	fadd	d1, d1, d10
	ldr	d2, [x21]
Ltmp854:
	fmov	d3, #4.00000000
	mov	x0, x22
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
	mov	x0, x22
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
	mov	x0, x22
	ldp	d2, d1, [sp, #160]              ; 16-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp859:
	b	LBB25_76
LBB25_75:                               ;   in Loop: Header=BB25_61 Depth=1
Ltmp856:
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	mov	x0, x22
	ldp	d2, d1, [sp, #144]              ; 16-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp857:
LBB25_76:                               ;   in Loop: Header=BB25_61 Depth=1
	ldr	d0, [x26]
	mov	x21, x26
	ldr	d1, [x21, #8]!
	fadd	d1, d1, d10
	ldr	d2, [x26, #16]
	fmul	d2, d14, d2
Ltmp862:
	fmov	d3, #4.00000000
	mov	x0, x22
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
Lloh1406:
	adrp	x9, _gBounds.3@PAGE
Lloh1407:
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
Ltmp864:
	fmov	d2, #11.00000000
	add	x1, sp, #224
	mov	x0, x22
	bl	_esp_text_ct
Ltmp865:
; %bb.78:                               ;   in Loop: Header=BB25_61 Depth=1
Lloh1408:
	adrp	x8, _gEntities@PAGE
Lloh1409:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	mov	x20, x23
	cmp	x23, x8
	b.lt	LBB25_61
; %bb.79:
                                        ; kill: def $w8 killed $w8 killed $x8 def $x8
	adrp	x19, lCPI25_22@PAGE
LBB25_80:
	adrp	x9, _gShowStats@PAGE
	ldrb	w9, [x9, _gShowStats@PAGEOFF]
	tbz	w9, #0, LBB25_84
; %bb.81:
Lloh1410:
	adrp	x9, _gFPS@PAGE
Lloh1411:
	ldr	d0, [x9, _gFPS@PAGEOFF]
Lloh1412:
	adrp	x9, _gDrawMs@PAGE
Lloh1413:
	ldr	d1, [x9, _gDrawMs@PAGEOFF]
	str	x8, [sp, #16]
	stp	d0, d1, [sp]
Lloh1414:
	adrp	x2, l_.str.569@PAGE
Lloh1415:
	add	x2, x2, l_.str.569@PAGEOFF
	add	x0, sp, #224
	mov	w1, #160                        ; =0xa0
	bl	_snprintf
Ltmp866:
	ldr	d3, [x19, lCPI25_22@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	movi.2d	v2, #0000000000000000
	mov	x0, x22
	bl	_CGContextSetRGBFillColor
Ltmp867:
; %bb.82:
Ltmp868:
	mov	x8, #4633922541587529728        ; =0x404f000000000000
	fmov	d1, x8
Lloh1416:
	adrp	x8, lCPI25_23@PAGE
Lloh1417:
	ldr	d2, [x8, lCPI25_23@PAGEOFF]
	fmov	d0, #8.00000000
	fmov	d3, #20.00000000
	mov	x0, x22
	bl	_CGContextFillRect
Ltmp869:
; %bb.83:
Ltmp870:
Lloh1418:
	adrp	x8, lCPI25_24@PAGE
Lloh1419:
	ldr	d1, [x8, lCPI25_24@PAGEOFF]
	fmov	d0, #12.00000000
	fmov	d2, #12.00000000
	add	x1, sp, #224
	mov	x0, x22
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
	cbz	x19, LBB25_152
; %bb.88:
Ltmp878:
	mov	x0, x19
	bl	_rl_UIImagePNGRepresentation
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp879:
; %bb.89:
	mov	x20, x0
	b	LBB25_153
LBB25_90:
Lloh1420:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1421:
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
Lloh1422:
	adrp	x9, lCPI25_6@PAGE
Lloh1423:
	ldr	d1, [x9, lCPI25_6@PAGEOFF]
	fcmp	d0, d1
	b.lt	LBB25_95
; %bb.94:
	str	d9, [x8, _gLastTitlePoll@PAGEOFF]
	bl	_esp_canvas_poll_title
LBB25_95:
Lloh1424:
	adrp	x8, _gCanvasStartTime@PAGE
Lloh1425:
	ldr	d0, [x8, _gCanvasStartTime@PAGEOFF]
	fsub	d0, d9, d0
	fmov	d1, #1.50000000
	fcmp	d0, d1
	b.lt	LBB25_106
; %bb.96:
	mov	w8, #1                          ; =0x1
	strb	w8, [x20, _gCanvasReady@PAGEOFF]
	ldrb	w8, [x19, _gCanvasTitleSeen@PAGEOFF]
Lloh1426:
	adrp	x9, l__unnamed_cfstring_.590@PAGE
Lloh1427:
	add	x9, x9, l__unnamed_cfstring_.590@PAGEOFF
Lloh1428:
	adrp	x10, l__unnamed_cfstring_.587@PAGE
Lloh1429:
	add	x10, x10, l__unnamed_cfstring_.587@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
	str	x8, [sp, #8]
	str	d0, [sp]
Lloh1430:
	adrp	x0, l__unnamed_cfstring_.584@PAGE
Lloh1431:
	add	x0, x0, l__unnamed_cfstring_.584@PAGEOFF
	bl	_rl_log
LBB25_97:
Lloh1432:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.591@PAGE
Lloh1433:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.591@PAGEOFF]
Lloh1434:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.596@PAGE
Lloh1435:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.596@PAGEOFF]
Lloh1436:
	adrp	x2, l__unnamed_cfstring_.594@PAGE
Lloh1437:
	add	x2, x2, l__unnamed_cfstring_.594@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1438:
	adrp	x8, _gEntities@PAGE
Lloh1439:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Lloh1440:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.601@PAGE
Lloh1441:
	ldr	x20, [x9, _OBJC_SELECTOR_REFERENCES_.601@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB25_102
; %bb.98:
	mov	x25, #0                         ; =0x0
Lloh1442:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.606@PAGE
Lloh1443:
	adrp	x26, _gEnts@PAGE
Lloh1444:
	add	x26, x26, _gEnts@PAGEOFF
Lloh1445:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.606@PAGEOFF]
	mov	w27, #52429                     ; =0xcccd
	movk	w27, #52428, lsl #16
	fmov	d8, #1.00000000
Lloh1446:
	adrp	x8, lCPI25_7@PAGE
Lloh1447:
	ldr	d0, [x8, lCPI25_7@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
Lloh1448:
	adrp	x8, lCPI25_8@PAGE
Lloh1449:
	ldr	d0, [x8, lCPI25_8@PAGEOFF]
	str	d0, [sp, #208]                  ; 8-byte Folded Spill
Lloh1450:
	adrp	x8, lCPI25_9@PAGE
Lloh1451:
	ldr	d13, [x8, lCPI25_9@PAGEOFF]
Lloh1452:
	adrp	x8, lCPI25_10@PAGE
Lloh1453:
	ldr	d15, [x8, lCPI25_10@PAGEOFF]
Lloh1454:
	adrp	x22, l__unnamed_cfstring_.604@PAGE
Lloh1455:
	add	x22, x22, l__unnamed_cfstring_.604@PAGEOFF
Lloh1456:
	adrp	x23, l__unnamed_cfstring_.599@PAGE
Lloh1457:
	add	x23, x23, l__unnamed_cfstring_.599@PAGEOFF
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
Lloh1458:
	adrp	x9, _gBounds.3@PAGE
Lloh1459:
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
Lloh1460:
	adrp	x8, _gEntities@PAGE
Lloh1461:
	ldrsw	x8, [x8, _gEntities@PAGEOFF]
	add	x26, x26, #88
	cmp	x25, x8
	b.lt	LBB25_99
LBB25_102:
Lloh1462:
	adrp	x2, l__unnamed_cfstring_.609@PAGE
Lloh1463:
	add	x2, x2, l__unnamed_cfstring_.609@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Lloh1464:
	adrp	x8, _gTargetFPS@PAGE
Lloh1465:
	ldr	w8, [x8, _gTargetFPS@PAGEOFF]
	cmp	w8, #0
	mov	w9, #60                         ; =0x3c
	csel	w8, w8, w9, gt
	scvtf	d0, w8
Lloh1466:
	adrp	x8, lCPI25_11@PAGE
Lloh1467:
	ldr	d8, [x8, lCPI25_11@PAGEOFF]
	fdiv	d0, d8, d0
	adrp	x23, _gSendEwmaMs@PAGE
	ldr	d1, [x23, _gSendEwmaMs@PAGEOFF]
	fmov	d2, #0.50000000
	fmul	d0, d0, d2
	fcmp	d1, d0
	b.gt	LBB25_104
; %bb.103:
Lloh1468:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1469:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #16, lsl #12                ; =65536
	b.ls	LBB25_164
LBB25_104:
	adrp	x8, _gDroppedSends@PAGE
	ldr	x9, [x8, _gDroppedSends@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDroppedSends@PAGEOFF]
	movi.2d	v8, #0000000000000000
	movi.2d	v12, #0000000000000000
	b	LBB25_166
LBB25_105:
	bl	_UIGraphicsEndImageContext
LBB25_106:
	movi.2d	v10, #0000000000000000
	movi.2d	v11, #0000000000000000
LBB25_107:
	movi.2d	v8, #0000000000000000
LBB25_108:
Ltmp967:
	bl	_CACurrentMediaTime
Ltmp968:
; %bb.109:
Ltmp969:
	mov.16b	v9, v0
Lloh1470:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1471:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	ldp	x1, x0, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp970:
; %bb.110:
	cbz	w0, LBB25_112
; %bb.111:
	fadd	d0, d12, d10
	fadd	d0, d0, d11
	b	LBB25_116
LBB25_112:
Ltmp971:
Lloh1472:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1473:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	ldp	x1, x0, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp972:
; %bb.113:
	cbz	w0, LBB25_115
; %bb.114:
Lloh1474:
	adrp	x8, _gJsDrawMs@PAGE
Lloh1475:
	ldr	d0, [x8, _gJsDrawMs@PAGEOFF]
	fcmp	d0, #0.0
	fcsel	d0, d0, d8, gt
	b	LBB25_116
LBB25_115:
	ldr	d0, [sp, #72]                   ; 8-byte Folded Reload
	fsub	d0, d9, d0
Lloh1476:
	adrp	x8, lCPI25_11@PAGE
Lloh1477:
	ldr	d1, [x8, lCPI25_11@PAGEOFF]
	fmul	d0, d0, d1
LBB25_116:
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
Lloh1478:
	adrp	x8, _gFrames@PAGE
	ldr	x9, [x8, _gFrames@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gFrames@PAGEOFF]
Lloh1479:
	adrp	x8, _gStatStart@PAGE
Lloh1480:
	ldr	d0, [x8, _gStatStart@PAGEOFF]
	ldr	d1, [sp, #88]                   ; 8-byte Folded Reload
	fsub	d8, d1, d0
	fcmp	d8, d2
	b.lt	LBB25_148
; %bb.117:
Ltmp973:
	bl	_jinsb_phys_footprint_mb
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp974:
; %bb.118:
	adrp	x8, _gFootprintMB@PAGE
	str	w0, [x8, _gFootprintMB@PAGEOFF]
	cmp	w0, #1025
	b.lt	LBB25_121
; %bb.119:
Ltmp1008:
	mov	w8, #1024                       ; =0x400
	stp	x0, x8, [sp]
Lloh1481:
	adrp	x0, l__unnamed_cfstring_.529@PAGE
Lloh1482:
	add	x0, x0, l__unnamed_cfstring_.529@PAGEOFF
	bl	_rl_log
Ltmp1009:
; %bb.120:
Ltmp1010:
	bl	_esp_stop_internal
Ltmp1011:
	b	LBB25_148
LBB25_121:
	ldr	d0, [x24, _gStatFrames@PAGEOFF]
	fdiv	d0, d0, d8
	fcmp	d0, #0.0
Lloh1483:
	adrp	x8, lCPI25_27@PAGE
Lloh1484:
	ldr	d1, [x8, lCPI25_27@PAGEOFF]
	fcsel	d8, d0, d1, hi
Ltmp975:
Lloh1485:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh1486:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	ldp	x1, x0, [sp, #96]               ; 16-byte Folded Reload
	bl	_objc_msgSend
Ltmp976:
; %bb.122:
	cbz	w0, LBB25_126
; %bb.123:
Ltmp977:
	bl	_esp_canvas_poll_title
Ltmp978:
; %bb.124:
Lloh1487:
	adrp	x8, _gJsFps@PAGE
Lloh1488:
	ldr	d0, [x8, _gJsFps@PAGEOFF]
	fcmp	d0, #0.0
	fcsel	d0, d0, d8, gt
Lloh1489:
	adrp	x8, _gJsN@PAGE
Lloh1490:
	ldr	w8, [x8, _gJsN@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB25_127
; %bb.125:
Lloh1491:
	adrp	x8, _gJsDrawMs@PAGE
Lloh1492:
	ldr	d2, [x8, _gJsDrawMs@PAGEOFF]
	ldr	d1, [x20, _gStatSendSum@PAGEOFF]
	ldr	d3, [x24, _gStatFrames@PAGEOFF]
	fdiv	d1, d1, d3
	b	LBB25_128
LBB25_126:
Lloh1493:
	adrp	x8, _gFPS@PAGE
	str	d8, [x8, _gFPS@PAGEOFF]
Lloh1494:
	adrp	x8, lCPI25_11@PAGE
Lloh1495:
	ldr	d0, [x8, lCPI25_11@PAGEOFF]
	fdiv	d0, d0, d8
Lloh1496:
	adrp	x8, _gFrameMs@PAGE
	str	d0, [x8, _gFrameMs@PAGEOFF]
	ldr	d0, [x25, _gStatDrawSum@PAGEOFF]
	ldr	d1, [x24, _gStatFrames@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1497:
	adrp	x8, _gDrawMs@PAGE
	str	d0, [x8, _gDrawMs@PAGEOFF]
Lloh1498:
	adrp	x8, _gLoopFps@PAGE
	str	d8, [x8, _gLoopFps@PAGEOFF]
	ldr	d0, [x26, _gStatRenderSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1499:
	adrp	x8, _gRenderMs@PAGE
	str	d0, [x8, _gRenderMs@PAGEOFF]
	ldr	d0, [x27, _gStatEncodeSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1500:
	adrp	x8, _gEncodeMs@PAGE
	str	d0, [x8, _gEncodeMs@PAGEOFF]
	ldr	d0, [x28, _gStatXferSum@PAGEOFF]
	fdiv	d0, d0, d1
Lloh1501:
	adrp	x8, _gXferMs@PAGE
	str	d0, [x8, _gXferMs@PAGEOFF]
	ldr	d0, [x20, _gStatSendSum@PAGEOFF]
	fdiv	d1, d0, d1
	b	LBB25_129
LBB25_127:
	ldr	d1, [x20, _gStatSendSum@PAGEOFF]
	ldr	d2, [x24, _gStatFrames@PAGEOFF]
	fdiv	d1, d1, d2
	mov.16b	v2, v1
LBB25_128:
Lloh1502:
	adrp	x8, _gFPS@PAGE
	str	d0, [x8, _gFPS@PAGEOFF]
Lloh1503:
	adrp	x8, lCPI25_11@PAGE
Lloh1504:
	ldr	d3, [x8, lCPI25_11@PAGEOFF]
	fdiv	d0, d3, d0
Lloh1505:
	adrp	x8, _gFrameMs@PAGE
	str	d0, [x8, _gFrameMs@PAGEOFF]
Lloh1506:
	adrp	x8, _gDrawMs@PAGE
	str	d2, [x8, _gDrawMs@PAGEOFF]
Lloh1507:
	adrp	x8, _gLoopFps@PAGE
	str	d8, [x8, _gLoopFps@PAGEOFF]
LBB25_129:
	adrp	x19, _gSendMs@PAGE
	str	d1, [x19, _gSendMs@PAGEOFF]
Lloh1508:
	adrp	x8, _gMode@PAGE
Lloh1509:
	ldr	x0, [x8, _gMode@PAGEOFF]
Ltmp979:
Lloh1510:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh1511:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp980:
; %bb.130:
	cbz	w0, LBB25_143
; %bb.131:
Lloh1512:
	adrp	x8, _gLayerStatsLabel@PAGE
Lloh1513:
	ldr	x0, [x8, _gLayerStatsLabel@PAGEOFF]
	cbz	x0, LBB25_137
; %bb.132:
	adrp	x19, _gShowStats@PAGE
	ldrb	w8, [x19, _gShowStats@PAGEOFF]
Lloh1514:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh1515:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
	mov	w9, #1                          ; =0x1
Ltmp987:
	bic	w2, w9, w8
	bl	_objc_msgSend
Ltmp988:
; %bb.133:
	ldrb	w8, [x19, _gShowStats@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB25_137
; %bb.134:
Lloh1516:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1517:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1518:
	adrp	x8, _gFPS@PAGE
Lloh1519:
	ldr	d0, [x8, _gFPS@PAGEOFF]
Lloh1520:
	adrp	x8, _gDrawMs@PAGE
Lloh1521:
	ldr	d1, [x8, _gDrawMs@PAGEOFF]
Lloh1522:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh1523:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Lloh1524:
	adrp	x8, _gEntities@PAGE
Lloh1525:
	ldr	w8, [x8, _gEntities@PAGEOFF]
Ltmp989:
	str	x8, [sp, #16]
	stp	d0, d1, [sp]
Lloh1526:
	adrp	x2, l__unnamed_cfstring_.646@PAGE
Lloh1527:
	add	x2, x2, l__unnamed_cfstring_.646@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp990:
; %bb.135:
	mov	x19, x0
Lloh1528:
	adrp	x8, _gLayerStatsLabel@PAGE
Lloh1529:
	ldr	x0, [x8, _gLayerStatsLabel@PAGEOFF]
Lloh1530:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.502@PAGE
Lloh1531:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.502@PAGEOFF]
Ltmp991:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp992:
; %bb.136:
Ltmp994:
	mov	x0, x19
	bl	_objc_release
Ltmp995:
LBB25_137:
Lloh1532:
	adrp	x8, _gLayerBoxes@PAGE
Lloh1533:
	ldr	x0, [x8, _gLayerBoxes@PAGEOFF]
Lloh1534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.504@PAGE
Lloh1535:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
Ltmp996:
	mov	x1, x19
	bl	_objc_msgSend
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp997:
; %bb.138:
Lloh1536:
	adrp	x8, _gLayerSnaps@PAGE
Lloh1537:
	ldr	x0, [x8, _gLayerSnaps@PAGEOFF]
Ltmp998:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp999:
; %bb.139:
	mov	x21, x0
Lloh1538:
	adrp	x8, _gLayerNames@PAGE
Lloh1539:
	ldr	x0, [x8, _gLayerNames@PAGEOFF]
Ltmp1000:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1001:
; %bb.140:
	mov	x22, x0
Lloh1540:
	adrp	x8, _gLayerHpBgs@PAGE
Lloh1541:
	ldr	x0, [x8, _gLayerHpBgs@PAGEOFF]
Ltmp1002:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1003:
; %bb.141:
	mov	x23, x0
Lloh1542:
	adrp	x8, _gLayerHpFills@PAGE
Lloh1543:
	ldr	x0, [x8, _gLayerHpFills@PAGEOFF]
Ltmp1004:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp1005:
; %bb.142:
	ldr	x8, [sp, #216]                  ; 8-byte Folded Reload
	add	x8, x21, x8
	add	x8, x8, x22
	add	x8, x8, x23
	add	x8, x8, x0
Lloh1544:
	adrp	x9, _gLayerStatsLabel@PAGE
Lloh1545:
	ldr	x9, [x9, _gLayerStatsLabel@PAGEOFF]
	cmp	x9, #0
	cinc	x8, x8, ne
Lloh1546:
	adrp	x9, _gFPS@PAGE
Lloh1547:
	ldr	d0, [x9, _gFPS@PAGEOFF]
Lloh1548:
	adrp	x9, _gFrameMs@PAGE
Lloh1549:
	ldr	d1, [x9, _gFrameMs@PAGEOFF]
Lloh1550:
	adrp	x9, _gDrawMs@PAGE
Lloh1551:
	ldr	d2, [x9, _gDrawMs@PAGEOFF]
Lloh1552:
	adrp	x9, _gEntities@PAGE
Lloh1553:
	ldr	w9, [x9, _gEntities@PAGEOFF]
	add	w10, w9, w9, lsl #2
	adrp	x11, _gShowStats@PAGE
	ldrb	w11, [x11, _gShowStats@PAGEOFF]
	add	w10, w10, w11
Ltmp1006:
	stp	x10, x8, [sp, #32]
	stp	d1, d2, [sp, #8]
	str	d0, [sp]
	str	x9, [sp, #24]
Lloh1554:
	adrp	x0, l__unnamed_cfstring_.532@PAGE
Lloh1555:
	add	x0, x0, l__unnamed_cfstring_.532@PAGEOFF
	bl	_rl_log
Ltmp1007:
	b	LBB25_147
LBB25_143:
Lloh1556:
	adrp	x8, _gMode@PAGE
Lloh1557:
	ldr	x0, [x8, _gMode@PAGEOFF]
Ltmp981:
Lloh1558:
	adrp	x2, l__unnamed_cfstring_.62@PAGE
Lloh1559:
	add	x2, x2, l__unnamed_cfstring_.62@PAGEOFF
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp982:
; %bb.144:
Lloh1560:
	adrp	x8, _gFPS@PAGE
Lloh1561:
	ldr	d0, [x8, _gFPS@PAGEOFF]
Lloh1562:
	adrp	x8, _gFrameMs@PAGE
Lloh1563:
	ldr	d1, [x8, _gFrameMs@PAGEOFF]
Lloh1564:
	adrp	x8, _gDrawMs@PAGE
Lloh1565:
	ldr	d2, [x8, _gDrawMs@PAGEOFF]
Lloh1566:
	adrp	x8, _gEntities@PAGE
Lloh1567:
	ldr	w8, [x8, _gEntities@PAGEOFF]
	cbz	w0, LBB25_146
; %bb.145:
Lloh1568:
	adrp	x9, _gRenderMs@PAGE
Lloh1569:
	ldr	d3, [x9, _gRenderMs@PAGEOFF]
Lloh1570:
	adrp	x9, _gEncodeMs@PAGE
Lloh1571:
	ldr	d4, [x9, _gEncodeMs@PAGEOFF]
Lloh1572:
	adrp	x9, _gXferMs@PAGE
Lloh1573:
	ldr	d5, [x9, _gXferMs@PAGEOFF]
Lloh1574:
	adrp	x9, _gLastPNGBytes@PAGE
Lloh1575:
	ldr	x9, [x9, _gLastPNGBytes@PAGEOFF]
Lloh1576:
	adrp	x10, _gImageScale@PAGE
Lloh1577:
	ldr	d6, [x10, _gImageScale@PAGEOFF]
Ltmp985:
	str	d6, [sp, #64]
	str	x9, [sp, #56]
	stp	d4, d5, [sp, #40]
	str	d3, [sp, #32]
	str	x8, [sp, #24]
	stp	d1, d2, [sp, #8]
Lloh1578:
	adrp	x0, l__unnamed_cfstring_.535@PAGE
Lloh1579:
	add	x0, x0, l__unnamed_cfstring_.535@PAGEOFF
	str	d0, [sp]
	bl	_rl_log
Ltmp986:
	b	LBB25_147
LBB25_146:
Lloh1580:
	adrp	x9, _gLoopFps@PAGE
Lloh1581:
	ldr	d3, [x9, _gLoopFps@PAGEOFF]
Lloh1582:
	adrp	x9, _gJsFps@PAGE
Lloh1583:
	ldr	d4, [x9, _gJsFps@PAGEOFF]
Lloh1584:
	adrp	x9, _gJsDrawMs@PAGE
Lloh1585:
	ldr	d5, [x9, _gJsDrawMs@PAGEOFF]
	ldr	d6, [x19, _gSendMs@PAGEOFF]
Lloh1586:
	adrp	x9, _gDroppedSends@PAGE
Lloh1587:
	ldr	x9, [x9, _gDroppedSends@PAGEOFF]
Ltmp983:
	str	x9, [sp, #64]
	stp	d5, d6, [sp, #48]
	stp	d3, d4, [sp, #32]
	str	x8, [sp, #24]
	stp	d1, d2, [sp, #8]
Lloh1588:
	adrp	x0, l__unnamed_cfstring_.538@PAGE
Lloh1589:
	add	x0, x0, l__unnamed_cfstring_.538@PAGEOFF
	str	d0, [sp]
	bl	_rl_log
Ltmp984:
LBB25_147:
	ldr	d0, [sp, #88]                   ; 8-byte Folded Reload
	adrp	x8, _gStatStart@PAGE
	str	d0, [x8, _gStatStart@PAGEOFF]
	str	xzr, [x24, _gStatFrames@PAGEOFF]
	str	xzr, [x25, _gStatDrawSum@PAGEOFF]
	str	xzr, [x26, _gStatRenderSum@PAGEOFF]
	str	xzr, [x27, _gStatEncodeSum@PAGEOFF]
	str	xzr, [x28, _gStatXferSum@PAGEOFF]
	str	xzr, [x20, _gStatSendSum@PAGEOFF]
LBB25_148:
Ltmp1012:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1013:
; %bb.149:
Ltmp1014:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_autoreleasePoolPop
Ltmp1015:
LBB25_150:
	ldur	x8, [x29, #-160]
Lloh1590:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1591:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1592:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB25_188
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
LBB25_152:
	mov	x20, #0                         ; =0x0
LBB25_153:
Ltmp880:
	bl	_CACurrentMediaTime
Ltmp881:
; %bb.154:
	mov.16b	v10, v0
Lloh1593:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1594:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
Ltmp882:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp883:
; %bb.155:
Lloh1595:
	adrp	x8, lCPI25_11@PAGE
Lloh1596:
	ldr	d8, [x8, lCPI25_11@PAGEOFF]
	movi.2d	v11, #0000000000000000
	cbz	x0, LBB25_185
; %bb.156:
	adrp	x24, _gImageLayerRemote@PAGE
	ldr	x8, [x24, _gImageLayerRemote@PAGEOFF]
	cbz	x8, LBB25_185
; %bb.157:
Ltmp884:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp885:
; %bb.158:
	adrp	x8, _gLastPNGBytes@PAGE
	str	x0, [x8, _gLastPNGBytes@PAGEOFF]
Ltmp886:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp887:
; %bb.159:
	cmp	x0, #62, lsl #12                ; =253952
	b.ls	LBB25_167
; %bb.160:
	adrp	x9, _gImageScale@PAGE
	ldr	d0, [x9, _gImageScale@PAGEOFF]
Lloh1597:
	adrp	x8, lCPI25_25@PAGE
Lloh1598:
	ldr	d1, [x8, lCPI25_25@PAGEOFF]
	fcmp	d0, d1
Lloh1599:
	adrp	x8, _gImageTooBigWarned@PAGE
	b.le	LBB25_182
; %bb.161:
	fmov	d1, #0.75000000
	fmul	d0, d0, d1
	fmov	d1, #0.50000000
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
	str	d0, [x9, _gImageScale@PAGEOFF]
	ldrb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
	tbnz	w9, #0, LBB25_185
; %bb.162:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
Ltmp912:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp913:
; %bb.163:
Lloh1600:
	adrp	x8, _gImageScale@PAGE
Lloh1601:
	ldr	d0, [x8, _gImageScale@PAGEOFF]
Ltmp914:
	str	d0, [sp, #16]
	mov	w8, #253952                     ; =0x3e000
	stp	x0, x8, [sp]
Lloh1602:
	adrp	x0, l__unnamed_cfstring_.572@PAGE
Lloh1603:
	add	x0, x0, l__unnamed_cfstring_.572@PAGEOFF
	bl	_rl_log
Ltmp915:
	b	LBB25_185
LBB25_164:
	bl	_CACurrentMediaTime
	mov.16b	v9, v0
	ldr	x0, [x24, _gCanvasWebView@PAGEOFF]
Lloh1604:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.611@PAGE
Lloh1605:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.611@PAGEOFF]
Ltmp826:
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	movi.2d	v12, #0000000000000000
	bl	_objc_msgSend
Ltmp827:
LBB25_165:
	bl	_CACurrentMediaTime
	fsub	d0, d0, d9
	fmul	d8, d0, d8
	ldr	d0, [x23, _gSendEwmaMs@PAGEOFF]
Lloh1606:
	adrp	x8, lCPI25_12@PAGE
Lloh1607:
	ldr	d1, [x8, lCPI25_12@PAGEOFF]
	fmul	d1, d8, d1
Lloh1608:
	adrp	x8, lCPI25_13@PAGE
Lloh1609:
	ldr	d2, [x8, lCPI25_13@PAGEOFF]
	fmadd	d1, d0, d2, d1
	fcmp	d0, #0.0
	fcsel	d0, d1, d8, gt
	str	d0, [x23, _gSendEwmaMs@PAGEOFF]
LBB25_166:
	mov	x0, x19
	bl	_objc_release
	movi.2d	v10, #0000000000000000
	movi.2d	v11, #0000000000000000
	b	LBB25_108
LBB25_167:
Lloh1610:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGE
Lloh1611:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.477@PAGEOFF]
Lloh1612:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh1613:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
Ltmp888:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp889:
; %bb.168:
Ltmp890:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_rl_export
Ltmp891:
; %bb.169:
	mov	x22, x0
	cbz	x0, LBB25_178
; %bb.170:
	ldr	x8, [x24, _gImageLayerRemote@PAGEOFF]
	cbz	x8, LBB25_178
; %bb.171:
Ltmp892:
Lloh1614:
	adrp	x0, l_.str.576@PAGE
Lloh1615:
	add	x0, x0, l_.str.576@PAGEOFF
	bl	_rl_class
Ltmp893:
; %bb.172:
Ltmp894:
	str	x22, [sp]
Lloh1616:
	adrp	x1, l_.str.577@PAGE
Lloh1617:
	add	x1, x1, l_.str.577@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m_retained
Ltmp895:
; %bb.173:
	mov	x22, x0
	cbz	x0, LBB25_178
; %bb.174:
Ltmp896:
Lloh1618:
	adrp	x1, l_.str.578@PAGE
Lloh1619:
	add	x1, x1, l_.str.578@PAGEOFF
	mov	x0, x22
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp897:
; %bb.175:
	cbz	x0, LBB25_177
; %bb.176:
	ldr	x8, [x24, _gImageLayerRemote@PAGEOFF]
Ltmp898:
	str	x0, [sp]
Lloh1620:
	adrp	x1, l_.str.332@PAGE
Lloh1621:
	add	x1, x1, l_.str.332@PAGEOFF
	mov	x0, x8
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp899:
LBB25_177:
Ltmp900:
	mov	x0, x22
	bl	_rl_release_later
Ltmp901:
LBB25_178:
Ltmp902:
	mov	x0, x21
	bl	_rl_release_owned
Ltmp903:
; %bb.179:
Ltmp904:
	bl	_CACurrentMediaTime
Ltmp905:
; %bb.180:
Ltmp906:
	mov.16b	v11, v0
	mov	x0, x21
	bl	_objc_release
Ltmp907:
; %bb.181:
	fsub	d0, d11, d10
	fmul	d11, d0, d8
	b	LBB25_185
LBB25_182:
	ldrb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
	tbnz	w9, #0, LBB25_185
; %bb.183:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gImageTooBigWarned@PAGEOFF]
Ltmp908:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp909:
; %bb.184:
Lloh1622:
	adrp	x8, _gImageScale@PAGE
Lloh1623:
	ldr	d0, [x8, _gImageScale@PAGEOFF]
Ltmp910:
	str	d0, [sp, #8]
	str	x0, [sp]
Lloh1624:
	adrp	x0, l__unnamed_cfstring_.575@PAGE
Lloh1625:
	add	x0, x0, l__unnamed_cfstring_.575@PAGEOFF
	bl	_rl_log
Ltmp911:
LBB25_185:
Ltmp916:
	mov	x0, x20
	bl	_objc_release
Ltmp917:
; %bb.186:
Ltmp918:
	mov	x0, x19
	bl	_objc_release
Ltmp919:
; %bb.187:
	ldr	d0, [sp, #136]                  ; 8-byte Folded Reload
	fsub	d0, d9, d0
	fmul	d12, d0, d8
	fsub	d0, d10, d9
	fmul	d10, d0, d8
	b	LBB25_107
LBB25_188:
	bl	___stack_chk_fail
LBB25_189:
Ltmp828:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB25_206
; %bb.190:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x22, _gCanvasError@PAGE
	ldr	x0, [x22, _gCanvasError@PAGEOFF]
Ltmp829:
	mov	x1, x21
	bl	_objc_msgSend
Ltmp830:
; %bb.191:
	cbnz	x0, LBB25_194
; %bb.192:
Lloh1626:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1627:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Lloh1628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.208@PAGE
Lloh1629:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.208@PAGEOFF]
Ltmp831:
	str	x20, [sp]
Lloh1630:
	adrp	x2, l__unnamed_cfstring_.614@PAGE
Lloh1631:
	add	x2, x2, l__unnamed_cfstring_.614@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp832:
; %bb.193:
	ldr	x8, [x22, _gCanvasError@PAGEOFF]
	str	x0, [x22, _gCanvasError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x22, _gCanvasError@PAGEOFF]
Ltmp833:
	str	x8, [sp]
Lloh1632:
	adrp	x0, l__unnamed_cfstring_.617@PAGE
Lloh1633:
	add	x0, x0, l__unnamed_cfstring_.617@PAGEOFF
	bl	_rl_log
Ltmp834:
LBB25_194:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	movi.2d	v12, #0000000000000000
	b	LBB25_165
LBB25_195:
Ltmp835:
	b	LBB25_214
LBB25_196:
Ltmp993:
	mov	x22, x0
	cbz	w1, LBB25_206
; %bb.197:
	cmp	w1, #1
	b.ne	LBB25_206
; %bb.198:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB25_137
LBB25_199:
Ltmp961:
	b	LBB25_209
LBB25_200:
Ltmp922:
	b	LBB25_209
LBB25_201:
Ltmp925:
	b	LBB25_209
LBB25_202:
Ltmp928:
	b	LBB25_209
LBB25_203:
Ltmp931:
	b	LBB25_209
LBB25_204:
Ltmp936:
	b	LBB25_209
LBB25_205:
Ltmp1016:
	mov	x22, x0
LBB25_206:
	mov	x0, x22
	bl	__Unwind_Resume
LBB25_207:
Ltmp958:
	b	LBB25_209
LBB25_208:
Ltmp947:
LBB25_209:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB25_206
; %bb.210:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Lloh1634:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1635:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
Ltmp962:
	str	x19, [sp]
Lloh1636:
	adrp	x2, l__unnamed_cfstring_.567@PAGE
Lloh1637:
	add	x2, x2, l__unnamed_cfstring_.567@PAGEOFF
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp963:
; %bb.211:
Ltmp964:
	mov	x20, x0
	bl	_esp_set_error
Ltmp965:
; %bb.212:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB25_54
LBB25_213:
Ltmp966:
LBB25_214:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB25_206
	.loh AdrpLdrGotLdr	Lloh1249, Lloh1250, Lloh1251
	.loh AdrpAdd	Lloh1256, Lloh1257
	.loh AdrpLdr	Lloh1254, Lloh1255
	.loh AdrpAdrp	Lloh1252, Lloh1254
	.loh AdrpLdr	Lloh1252, Lloh1253
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpAdd	Lloh1264, Lloh1265
	.loh AdrpAdd	Lloh1262, Lloh1263
	.loh AdrpAdd	Lloh1260, Lloh1261
	.loh AdrpAdd	Lloh1268, Lloh1269
	.loh AdrpLdr	Lloh1266, Lloh1267
	.loh AdrpAdd	Lloh1270, Lloh1271
	.loh AdrpAdd	Lloh1272, Lloh1273
	.loh AdrpLdr	Lloh1275, Lloh1276
	.loh AdrpAdrp	Lloh1274, Lloh1275
	.loh AdrpLdr	Lloh1277, Lloh1278
	.loh AdrpLdr	Lloh1282, Lloh1283
	.loh AdrpAdrp	Lloh1281, Lloh1282
	.loh AdrpAdrp	Lloh1279, Lloh1281
	.loh AdrpLdr	Lloh1279, Lloh1280
	.loh AdrpLdr	Lloh1296, Lloh1297
	.loh AdrpAdrp	Lloh1294, Lloh1296
	.loh AdrpLdr	Lloh1294, Lloh1295
	.loh AdrpAdrp	Lloh1292, Lloh1294
	.loh AdrpLdr	Lloh1292, Lloh1293
	.loh AdrpAdrp	Lloh1290, Lloh1292
	.loh AdrpLdr	Lloh1290, Lloh1291
	.loh AdrpAdd	Lloh1288, Lloh1289
	.loh AdrpAdrp	Lloh1286, Lloh1290
	.loh AdrpLdr	Lloh1286, Lloh1287
	.loh AdrpAdrp	Lloh1284, Lloh1286
	.loh AdrpLdr	Lloh1284, Lloh1285
	.loh AdrpAdd	Lloh1302, Lloh1303
	.loh AdrpAdd	Lloh1300, Lloh1301
	.loh AdrpLdr	Lloh1298, Lloh1299
	.loh AdrpLdr	Lloh1304, Lloh1305
	.loh AdrpLdr	Lloh1306, Lloh1307
	.loh AdrpLdr	Lloh1340, Lloh1341
	.loh AdrpAdrp	Lloh1338, Lloh1340
	.loh AdrpLdr	Lloh1338, Lloh1339
	.loh AdrpAdrp	Lloh1336, Lloh1338
	.loh AdrpLdr	Lloh1336, Lloh1337
	.loh AdrpLdr	Lloh1333, Lloh1335
	.loh AdrpAdrp	Lloh1332, Lloh1336
	.loh AdrpLdr	Lloh1332, Lloh1334
	.loh AdrpAdd	Lloh1328, Lloh1329
	.loh AdrpAdrp	Lloh1327, Lloh1333
	.loh AdrpLdr	Lloh1327, Lloh1331
	.loh AdrpLdr	Lloh1326, Lloh1330
	.loh AdrpAdrp	Lloh1324, Lloh1326
	.loh AdrpLdr	Lloh1324, Lloh1325
	.loh AdrpLdr	Lloh1322, Lloh1323
	.loh AdrpAdrp	Lloh1320, Lloh1322
	.loh AdrpLdr	Lloh1320, Lloh1321
	.loh AdrpLdr	Lloh1318, Lloh1319
	.loh AdrpAdrp	Lloh1316, Lloh1318
	.loh AdrpLdr	Lloh1316, Lloh1317
	.loh AdrpLdr	Lloh1314, Lloh1315
	.loh AdrpAdrp	Lloh1312, Lloh1314
	.loh AdrpLdr	Lloh1312, Lloh1313
	.loh AdrpAdrp	Lloh1310, Lloh1312
	.loh AdrpLdr	Lloh1310, Lloh1311
	.loh AdrpAdrp	Lloh1308, Lloh1310
	.loh AdrpLdr	Lloh1308, Lloh1309
	.loh AdrpLdr	Lloh1342, Lloh1343
	.loh AdrpLdr	Lloh1344, Lloh1345
	.loh AdrpLdr	Lloh1346, Lloh1347
	.loh AdrpLdr	Lloh1348, Lloh1349
	.loh AdrpLdr	Lloh1350, Lloh1351
	.loh AdrpLdr	Lloh1352, Lloh1353
	.loh AdrpLdr	Lloh1354, Lloh1355
	.loh AdrpAdd	Lloh1358, Lloh1359
	.loh AdrpLdr	Lloh1356, Lloh1357
	.loh AdrpAdd	Lloh1364, Lloh1365
	.loh AdrpAdd	Lloh1362, Lloh1363
	.loh AdrpAdd	Lloh1360, Lloh1361
	.loh AdrpLdr	Lloh1366, Lloh1367
	.loh AdrpAdd	Lloh1368, Lloh1369
	.loh AdrpLdr	Lloh1370, Lloh1371
	.loh AdrpLdr	Lloh1372, Lloh1373
	.loh AdrpLdr	Lloh1374, Lloh1375
	.loh AdrpAdd	Lloh1404, Lloh1405
	.loh AdrpLdr	Lloh1402, Lloh1403
	.loh AdrpAdrp	Lloh1400, Lloh1402
	.loh AdrpLdr	Lloh1400, Lloh1401
	.loh AdrpAdrp	Lloh1398, Lloh1400
	.loh AdrpLdr	Lloh1398, Lloh1399
	.loh AdrpAdrp	Lloh1396, Lloh1398
	.loh AdrpLdr	Lloh1396, Lloh1397
	.loh AdrpAdrp	Lloh1394, Lloh1396
	.loh AdrpLdr	Lloh1394, Lloh1395
	.loh AdrpAdrp	Lloh1392, Lloh1394
	.loh AdrpLdr	Lloh1392, Lloh1393
	.loh AdrpAdrp	Lloh1390, Lloh1392
	.loh AdrpLdr	Lloh1390, Lloh1391
	.loh AdrpAdrp	Lloh1388, Lloh1390
	.loh AdrpLdr	Lloh1388, Lloh1389
	.loh AdrpAdrp	Lloh1386, Lloh1388
	.loh AdrpLdr	Lloh1386, Lloh1387
	.loh AdrpAdrp	Lloh1384, Lloh1386
	.loh AdrpLdr	Lloh1384, Lloh1385
	.loh AdrpAdrp	Lloh1382, Lloh1384
	.loh AdrpLdr	Lloh1382, Lloh1383
	.loh AdrpAdd	Lloh1380, Lloh1381
	.loh AdrpAdrp	Lloh1378, Lloh1382
	.loh AdrpLdr	Lloh1378, Lloh1379
	.loh AdrpAdd	Lloh1376, Lloh1377
	.loh AdrpLdr	Lloh1406, Lloh1407
	.loh AdrpLdr	Lloh1408, Lloh1409
	.loh AdrpAdd	Lloh1414, Lloh1415
	.loh AdrpLdr	Lloh1412, Lloh1413
	.loh AdrpAdrp	Lloh1410, Lloh1412
	.loh AdrpLdr	Lloh1410, Lloh1411
	.loh AdrpLdr	Lloh1416, Lloh1417
	.loh AdrpLdr	Lloh1418, Lloh1419
	.loh AdrpAdd	Lloh1420, Lloh1421
	.loh AdrpLdr	Lloh1422, Lloh1423
	.loh AdrpLdr	Lloh1424, Lloh1425
	.loh AdrpAdd	Lloh1430, Lloh1431
	.loh AdrpAdd	Lloh1428, Lloh1429
	.loh AdrpAdd	Lloh1426, Lloh1427
	.loh AdrpLdr	Lloh1440, Lloh1441
	.loh AdrpLdr	Lloh1438, Lloh1439
	.loh AdrpAdd	Lloh1436, Lloh1437
	.loh AdrpLdr	Lloh1434, Lloh1435
	.loh AdrpAdrp	Lloh1432, Lloh1434
	.loh AdrpLdr	Lloh1432, Lloh1433
	.loh AdrpAdd	Lloh1456, Lloh1457
	.loh AdrpAdd	Lloh1454, Lloh1455
	.loh AdrpLdr	Lloh1452, Lloh1453
	.loh AdrpAdrp	Lloh1450, Lloh1452
	.loh AdrpLdr	Lloh1450, Lloh1451
	.loh AdrpAdrp	Lloh1448, Lloh1450
	.loh AdrpLdr	Lloh1448, Lloh1449
	.loh AdrpAdrp	Lloh1446, Lloh1448
	.loh AdrpLdr	Lloh1446, Lloh1447
	.loh AdrpAdd	Lloh1443, Lloh1444
	.loh AdrpAdrp	Lloh1442, Lloh1446
	.loh AdrpLdr	Lloh1442, Lloh1445
	.loh AdrpLdr	Lloh1460, Lloh1461
	.loh AdrpLdr	Lloh1458, Lloh1459
	.loh AdrpLdr	Lloh1466, Lloh1467
	.loh AdrpLdr	Lloh1464, Lloh1465
	.loh AdrpAdd	Lloh1462, Lloh1463
	.loh AdrpLdr	Lloh1468, Lloh1469
	.loh AdrpAdd	Lloh1470, Lloh1471
	.loh AdrpAdd	Lloh1472, Lloh1473
	.loh AdrpLdr	Lloh1474, Lloh1475
	.loh AdrpLdr	Lloh1476, Lloh1477
	.loh AdrpLdr	Lloh1479, Lloh1480
	.loh AdrpAdrp	Lloh1478, Lloh1479
	.loh AdrpAdd	Lloh1481, Lloh1482
	.loh AdrpAdd	Lloh1485, Lloh1486
	.loh AdrpLdr	Lloh1483, Lloh1484
	.loh AdrpLdr	Lloh1489, Lloh1490
	.loh AdrpAdrp	Lloh1487, Lloh1489
	.loh AdrpLdr	Lloh1487, Lloh1488
	.loh AdrpLdr	Lloh1491, Lloh1492
	.loh AdrpAdrp	Lloh1500, Lloh1501
	.loh AdrpAdrp	Lloh1499, Lloh1500
	.loh AdrpAdrp	Lloh1498, Lloh1499
	.loh AdrpAdrp	Lloh1497, Lloh1498
	.loh AdrpAdrp	Lloh1496, Lloh1497
	.loh AdrpAdrp	Lloh1494, Lloh1496
	.loh AdrpLdr	Lloh1494, Lloh1495
	.loh AdrpAdrp	Lloh1493, Lloh1494
	.loh AdrpAdrp	Lloh1506, Lloh1507
	.loh AdrpAdrp	Lloh1505, Lloh1506
	.loh AdrpAdrp	Lloh1503, Lloh1505
	.loh AdrpLdr	Lloh1503, Lloh1504
	.loh AdrpAdrp	Lloh1502, Lloh1503
	.loh AdrpAdd	Lloh1510, Lloh1511
	.loh AdrpLdr	Lloh1508, Lloh1509
	.loh AdrpLdr	Lloh1512, Lloh1513
	.loh AdrpLdr	Lloh1514, Lloh1515
	.loh AdrpAdd	Lloh1526, Lloh1527
	.loh AdrpLdr	Lloh1524, Lloh1525
	.loh AdrpAdrp	Lloh1522, Lloh1524
	.loh AdrpLdr	Lloh1522, Lloh1523
	.loh AdrpAdrp	Lloh1520, Lloh1522
	.loh AdrpLdr	Lloh1520, Lloh1521
	.loh AdrpAdrp	Lloh1518, Lloh1520
	.loh AdrpLdr	Lloh1518, Lloh1519
	.loh AdrpAdrp	Lloh1516, Lloh1518
	.loh AdrpLdr	Lloh1516, Lloh1517
	.loh AdrpLdr	Lloh1530, Lloh1531
	.loh AdrpAdrp	Lloh1528, Lloh1530
	.loh AdrpLdr	Lloh1528, Lloh1529
	.loh AdrpLdr	Lloh1534, Lloh1535
	.loh AdrpAdrp	Lloh1532, Lloh1534
	.loh AdrpLdr	Lloh1532, Lloh1533
	.loh AdrpLdr	Lloh1536, Lloh1537
	.loh AdrpLdr	Lloh1538, Lloh1539
	.loh AdrpLdr	Lloh1540, Lloh1541
	.loh AdrpLdr	Lloh1542, Lloh1543
	.loh AdrpAdd	Lloh1554, Lloh1555
	.loh AdrpLdr	Lloh1552, Lloh1553
	.loh AdrpAdrp	Lloh1550, Lloh1552
	.loh AdrpLdr	Lloh1550, Lloh1551
	.loh AdrpAdrp	Lloh1548, Lloh1550
	.loh AdrpLdr	Lloh1548, Lloh1549
	.loh AdrpAdrp	Lloh1546, Lloh1548
	.loh AdrpLdr	Lloh1546, Lloh1547
	.loh AdrpLdr	Lloh1544, Lloh1545
	.loh AdrpAdd	Lloh1558, Lloh1559
	.loh AdrpLdr	Lloh1556, Lloh1557
	.loh AdrpLdr	Lloh1566, Lloh1567
	.loh AdrpAdrp	Lloh1564, Lloh1566
	.loh AdrpLdr	Lloh1564, Lloh1565
	.loh AdrpAdrp	Lloh1562, Lloh1564
	.loh AdrpLdr	Lloh1562, Lloh1563
	.loh AdrpAdrp	Lloh1560, Lloh1562
	.loh AdrpLdr	Lloh1560, Lloh1561
	.loh AdrpAdd	Lloh1578, Lloh1579
	.loh AdrpLdr	Lloh1576, Lloh1577
	.loh AdrpLdr	Lloh1574, Lloh1575
	.loh AdrpAdrp	Lloh1572, Lloh1574
	.loh AdrpLdr	Lloh1572, Lloh1573
	.loh AdrpAdrp	Lloh1570, Lloh1572
	.loh AdrpLdr	Lloh1570, Lloh1571
	.loh AdrpAdrp	Lloh1568, Lloh1570
	.loh AdrpLdr	Lloh1568, Lloh1569
	.loh AdrpAdd	Lloh1588, Lloh1589
	.loh AdrpLdr	Lloh1586, Lloh1587
	.loh AdrpAdrp	Lloh1584, Lloh1586
	.loh AdrpLdr	Lloh1584, Lloh1585
	.loh AdrpAdrp	Lloh1582, Lloh1584
	.loh AdrpLdr	Lloh1582, Lloh1583
	.loh AdrpAdrp	Lloh1580, Lloh1582
	.loh AdrpLdr	Lloh1580, Lloh1581
	.loh AdrpLdrGotLdr	Lloh1590, Lloh1591, Lloh1592
	.loh AdrpLdr	Lloh1593, Lloh1594
	.loh AdrpLdr	Lloh1595, Lloh1596
	.loh AdrpAdrp	Lloh1597, Lloh1599
	.loh AdrpLdr	Lloh1597, Lloh1598
	.loh AdrpAdd	Lloh1602, Lloh1603
	.loh AdrpLdr	Lloh1600, Lloh1601
	.loh AdrpLdr	Lloh1604, Lloh1605
	.loh AdrpLdr	Lloh1608, Lloh1609
	.loh AdrpAdrp	Lloh1606, Lloh1608
	.loh AdrpLdr	Lloh1606, Lloh1607
	.loh AdrpLdr	Lloh1612, Lloh1613
	.loh AdrpAdrp	Lloh1610, Lloh1612
	.loh AdrpLdr	Lloh1610, Lloh1611
	.loh AdrpAdd	Lloh1614, Lloh1615
	.loh AdrpAdd	Lloh1616, Lloh1617
	.loh AdrpAdd	Lloh1618, Lloh1619
	.loh AdrpAdd	Lloh1620, Lloh1621
	.loh AdrpAdd	Lloh1624, Lloh1625
	.loh AdrpLdr	Lloh1622, Lloh1623
	.loh AdrpAdd	Lloh1630, Lloh1631
	.loh AdrpLdr	Lloh1628, Lloh1629
	.loh AdrpAdrp	Lloh1626, Lloh1628
	.loh AdrpLdr	Lloh1626, Lloh1627
	.loh AdrpAdd	Lloh1632, Lloh1633
	.loh AdrpAdd	Lloh1636, Lloh1637
	.loh AdrpLdr	Lloh1634, Lloh1635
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
	.uleb128 Ltmp1016-Lfunc_begin7          ;     jumps to Ltmp1016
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
	.uleb128 Ltmp1016-Lfunc_begin7          ;     jumps to Ltmp1016
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp863-Lfunc_begin7           ; >> Call Site 19 <<
	.uleb128 Ltmp864-Ltmp863                ;   Call between Ltmp863 and Ltmp864
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp864-Lfunc_begin7           ; >> Call Site 20 <<
	.uleb128 Ltmp879-Ltmp864                ;   Call between Ltmp864 and Ltmp879
	.uleb128 Ltmp1016-Lfunc_begin7          ;     jumps to Ltmp1016
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp879-Lfunc_begin7           ; >> Call Site 21 <<
	.uleb128 Ltmp967-Ltmp879                ;   Call between Ltmp879 and Ltmp967
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp967-Lfunc_begin7           ; >> Call Site 22 <<
	.uleb128 Ltmp988-Ltmp967                ;   Call between Ltmp967 and Ltmp988
	.uleb128 Ltmp1016-Lfunc_begin7          ;     jumps to Ltmp1016
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp989-Lfunc_begin7           ; >> Call Site 23 <<
	.uleb128 Ltmp992-Ltmp989                ;   Call between Ltmp989 and Ltmp992
	.uleb128 Ltmp993-Lfunc_begin7           ;     jumps to Ltmp993
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp994-Lfunc_begin7           ; >> Call Site 24 <<
	.uleb128 Ltmp915-Ltmp994                ;   Call between Ltmp994 and Ltmp915
	.uleb128 Ltmp1016-Lfunc_begin7          ;     jumps to Ltmp1016
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp915-Lfunc_begin7           ; >> Call Site 25 <<
	.uleb128 Ltmp826-Ltmp915                ;   Call between Ltmp915 and Ltmp826
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp826-Lfunc_begin7           ; >> Call Site 26 <<
	.uleb128 Ltmp827-Ltmp826                ;   Call between Ltmp826 and Ltmp827
	.uleb128 Ltmp828-Lfunc_begin7           ;     jumps to Ltmp828
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp827-Lfunc_begin7           ; >> Call Site 27 <<
	.uleb128 Ltmp888-Ltmp827                ;   Call between Ltmp827 and Ltmp888
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp888-Lfunc_begin7           ; >> Call Site 28 <<
	.uleb128 Ltmp919-Ltmp888                ;   Call between Ltmp888 and Ltmp919
	.uleb128 Ltmp1016-Lfunc_begin7          ;     jumps to Ltmp1016
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp919-Lfunc_begin7           ; >> Call Site 29 <<
	.uleb128 Ltmp829-Ltmp919                ;   Call between Ltmp919 and Ltmp829
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp829-Lfunc_begin7           ; >> Call Site 30 <<
	.uleb128 Ltmp832-Ltmp829                ;   Call between Ltmp829 and Ltmp832
	.uleb128 Ltmp835-Lfunc_begin7           ;     jumps to Ltmp835
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp832-Lfunc_begin7           ; >> Call Site 31 <<
	.uleb128 Ltmp833-Ltmp832                ;   Call between Ltmp832 and Ltmp833
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp833-Lfunc_begin7           ; >> Call Site 32 <<
	.uleb128 Ltmp834-Ltmp833                ;   Call between Ltmp833 and Ltmp834
	.uleb128 Ltmp835-Lfunc_begin7           ;     jumps to Ltmp835
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp834-Lfunc_begin7           ; >> Call Site 33 <<
	.uleb128 Ltmp962-Ltmp834                ;   Call between Ltmp834 and Ltmp962
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp962-Lfunc_begin7           ; >> Call Site 34 <<
	.uleb128 Ltmp965-Ltmp962                ;   Call between Ltmp962 and Ltmp965
	.uleb128 Ltmp966-Lfunc_begin7           ;     jumps to Ltmp966
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp965-Lfunc_begin7           ; >> Call Site 35 <<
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
Ltmp1082:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1082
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
Lloh1638:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1639:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1640:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
Lloh1641:
	adrp	x8, _gCanvasWebView@PAGE
Lloh1642:
	ldr	x0, [x8, _gCanvasWebView@PAGEOFF]
	cbz	x0, LBB26_47
; %bb.1:
Lloh1643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.619@PAGE
Lloh1644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.619@PAGEOFF]
Ltmp1017:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1018:
; %bb.2:
	mov	x20, x0
Lloh1645:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGE
Lloh1646:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.49@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB26_46
; %bb.3:
Lloh1647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh1648:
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
Lloh1649:
	adrp	x0, l__unnamed_cfstring_.622@PAGE
Lloh1650:
	add	x0, x0, l__unnamed_cfstring_.622@PAGEOFF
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
Lloh1651:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.319@PAGE
Lloh1652:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.319@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	ldr	x8, [x19, _gTitleLast@PAGEOFF]
	str	x0, [x19, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
Lloh1653:
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
Lloh1654:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.627@PAGE
Lloh1655:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.627@PAGEOFF]
Lloh1656:
	adrp	x2, l__unnamed_cfstring_.625@PAGE
Lloh1657:
	add	x2, x2, l__unnamed_cfstring_.625@PAGEOFF
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	mov	x0, x20
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1658:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.326@PAGE
Lloh1659:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.326@PAGEOFF]
Ltmp1020:
	add	x2, sp, #64
	add	x3, sp, #128
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1021:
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
Lloh1660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.504@PAGE
Lloh1661:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.504@PAGEOFF]
Lloh1662:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.506@PAGE
Lloh1663:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.506@PAGEOFF]
Lloh1664:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.633@PAGE
Lloh1665:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.633@PAGEOFF]
Lloh1666:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh1667:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
	stp	x8, x9, [sp, #32]               ; 16-byte Folded Spill
Lloh1668:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh1669:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
Lloh1670:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh1671:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
LBB26_12:                               ;   Parent Loop BB26_11 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB26_14
; %bb.13:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1022:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp1023:
LBB26_14:                               ;   in Loop: Header=BB26_12 Depth=2
	ldr	x8, [sp, #72]
	add	x8, x8, x20, lsl #3
	ldr	x0, [x8]
Ltmp1024:
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
Lloh1672:
	adrp	x2, l__unnamed_cfstring_.630@PAGE
Lloh1673:
	add	x2, x2, l__unnamed_cfstring_.630@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1025:
; %bb.15:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1026:
	mov	x21, x0
	mov	x1, x28
	bl	_objc_msgSend
Ltmp1027:
; %bb.16:                               ;   in Loop: Header=BB26_12 Depth=2
	cmp	x0, #2
	b.lo	LBB26_34
; %bb.17:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1028:
	mov	x0, x21
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1029:
; %bb.18:                               ;   in Loop: Header=BB26_12 Depth=2
	mov	x22, x0
Lloh1674:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.631@PAGE
Lloh1675:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.631@PAGEOFF]
Ltmp1030:
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1031:
; %bb.19:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1032:
	mov	x27, x0
	mov	x0, x22
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1033:
; %bb.20:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1034:
	mov	x24, x0
	mov	x0, x27
	bl	_objc_release
Ltmp1035:
; %bb.21:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1036:
	mov	x0, x22
	bl	_objc_release
Ltmp1037:
; %bb.22:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1038:
	mov	x0, x21
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1039:
; %bb.23:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1040:
	mov	x22, x0
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1041:
; %bb.24:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1042:
	mov.16b	v8, v0
	mov	x0, x22
	bl	_objc_release
Ltmp1043:
; %bb.25:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1044:
	mov	x0, x24
	mov	x1, x25
Lloh1676:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh1677:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	bl	_objc_msgSend
Ltmp1045:
; %bb.26:                               ;   in Loop: Header=BB26_12 Depth=2
	tbz	w0, #0, LBB26_28
; %bb.27:                               ;   in Loop: Header=BB26_12 Depth=2
	mov.16b	v11, v8
	b	LBB26_33
LBB26_28:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1046:
	mov	x0, x24
	mov	x1, x25
Lloh1678:
	adrp	x2, l__unnamed_cfstring_.640@PAGE
Lloh1679:
	add	x2, x2, l__unnamed_cfstring_.640@PAGEOFF
	bl	_objc_msgSend
Ltmp1047:
; %bb.29:                               ;   in Loop: Header=BB26_12 Depth=2
	tbz	w0, #0, LBB26_31
; %bb.30:                               ;   in Loop: Header=BB26_12 Depth=2
	mov.16b	v10, v8
	b	LBB26_33
LBB26_31:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1048:
	mov	x0, x24
	mov	x1, x25
Lloh1680:
	adrp	x2, l__unnamed_cfstring_.643@PAGE
Lloh1681:
	add	x2, x2, l__unnamed_cfstring_.643@PAGEOFF
	bl	_objc_msgSend
Ltmp1049:
; %bb.32:                               ;   in Loop: Header=BB26_12 Depth=2
	cmp	w0, #0
	fcsel	d9, d8, d9, ne
LBB26_33:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1050:
	mov	x0, x24
	bl	_objc_release
Ltmp1051:
LBB26_34:                               ;   in Loop: Header=BB26_12 Depth=2
Ltmp1052:
	mov	x0, x21
	bl	_objc_release
Ltmp1053:
; %bb.35:                               ;   in Loop: Header=BB26_12 Depth=2
	add	x20, x20, #1
	cmp	x23, x20
	b.ne	LBB26_12
; %bb.36:                               ;   in Loop: Header=BB26_11 Depth=1
Ltmp1054:
	add	x2, sp, #64
	add	x3, sp, #128
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1055:
; %bb.37:                               ;   in Loop: Header=BB26_11 Depth=1
	mov	x23, x0
	cbnz	x0, LBB26_11
; %bb.38:
Ltmp1056:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1057:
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
Ltmp1058:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1059:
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
Ltmp1060:
	mov	x0, x20
	bl	_objc_release
Ltmp1061:
LBB26_47:
	ldur	x8, [x29, #-128]
Lloh1682:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1683:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1684:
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
Ltmp1019:
	cmp	w1, #1
	b.ne	LBB26_53
; %bb.51:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB26_46
LBB26_52:
Ltmp1062:
LBB26_53:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1641, Lloh1642
	.loh AdrpLdrGotLdr	Lloh1638, Lloh1639, Lloh1640
	.loh AdrpLdr	Lloh1643, Lloh1644
	.loh AdrpLdr	Lloh1645, Lloh1646
	.loh AdrpLdr	Lloh1647, Lloh1648
	.loh AdrpAdd	Lloh1649, Lloh1650
	.loh AdrpLdr	Lloh1658, Lloh1659
	.loh AdrpAdd	Lloh1656, Lloh1657
	.loh AdrpLdr	Lloh1654, Lloh1655
	.loh AdrpAdrp	Lloh1653, Lloh1654
	.loh AdrpLdr	Lloh1651, Lloh1652
	.loh AdrpLdr	Lloh1670, Lloh1671
	.loh AdrpLdr	Lloh1668, Lloh1669
	.loh AdrpLdr	Lloh1666, Lloh1667
	.loh AdrpAdrp	Lloh1664, Lloh1666
	.loh AdrpLdr	Lloh1664, Lloh1665
	.loh AdrpAdrp	Lloh1662, Lloh1664
	.loh AdrpLdr	Lloh1662, Lloh1663
	.loh AdrpAdrp	Lloh1660, Lloh1662
	.loh AdrpLdr	Lloh1660, Lloh1661
	.loh AdrpAdd	Lloh1672, Lloh1673
	.loh AdrpLdr	Lloh1674, Lloh1675
	.loh AdrpAdd	Lloh1676, Lloh1677
	.loh AdrpAdd	Lloh1678, Lloh1679
	.loh AdrpAdd	Lloh1680, Lloh1681
	.loh AdrpLdrGotLdr	Lloh1682, Lloh1683, Lloh1684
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
	.uleb128 Ltmp1017-Lfunc_begin8          ; >> Call Site 1 <<
	.uleb128 Ltmp1018-Ltmp1017              ;   Call between Ltmp1017 and Ltmp1018
	.uleb128 Ltmp1019-Lfunc_begin8          ;     jumps to Ltmp1019
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1018-Lfunc_begin8          ; >> Call Site 2 <<
	.uleb128 Ltmp1020-Ltmp1018              ;   Call between Ltmp1018 and Ltmp1020
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1020-Lfunc_begin8          ; >> Call Site 3 <<
	.uleb128 Ltmp1061-Ltmp1020              ;   Call between Ltmp1020 and Ltmp1061
	.uleb128 Ltmp1062-Lfunc_begin8          ;     jumps to Ltmp1062
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1061-Lfunc_begin8          ; >> Call Site 4 <<
	.uleb128 Lfunc_end8-Ltmp1061            ;   Call between Ltmp1061 and Lfunc_end8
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
Ltmp1083:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1083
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
Lloh1685:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1686:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1687:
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
Lloh1688:
	adrp	x0, l__unnamed_cfstring_.581@PAGE
Lloh1689:
	add	x0, x0, l__unnamed_cfstring_.581@PAGEOFF
	mov.16b	v0, v9
	mov	x1, #0                          ; =0x0
	bl	_CTFontCreateWithName
	mov	x20, x0
	fmov.2d	v0, #1.00000000
	stp	q0, q0, [sp, #80]
Lloh1690:
	adrp	x8, _gImageColorSpace@PAGE
Lloh1691:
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
Lloh1692:
	adrp	x8, _kCTFontAttributeName@GOTPAGE
Lloh1693:
	ldr	x8, [x8, _kCTFontAttributeName@GOTPAGEOFF]
Lloh1694:
	adrp	x9, _kCTForegroundColorAttributeName@GOTPAGE
Lloh1695:
	ldr	x9, [x9, _kCTForegroundColorAttributeName@GOTPAGEOFF]
Lloh1696:
	ldr	x8, [x8]
Lloh1697:
	ldr	x9, [x9]
	stp	x8, x9, [sp, #64]
	stp	x20, x22, [sp, #48]
Lloh1698:
	adrp	x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGE
Lloh1699:
	ldr	x4, [x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGEOFF]
Lloh1700:
	adrp	x5, _kCFTypeDictionaryValueCallBacks@GOTPAGE
Lloh1701:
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
Lloh1702:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh1703:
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
Lloh1704:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1705:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1706:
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
	.loh AdrpLdrGotLdr	Lloh1685, Lloh1686, Lloh1687
	.loh AdrpLdr	Lloh1690, Lloh1691
	.loh AdrpAdd	Lloh1688, Lloh1689
	.loh AdrpLdrGot	Lloh1700, Lloh1701
	.loh AdrpLdrGot	Lloh1698, Lloh1699
	.loh AdrpLdrGotLdr	Lloh1694, Lloh1695, Lloh1697
	.loh AdrpLdrGotLdr	Lloh1692, Lloh1693, Lloh1696
	.loh AdrpLdrGot	Lloh1702, Lloh1703
	.loh AdrpLdrGotLdr	Lloh1704, Lloh1705, Lloh1706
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

.zerofill __DATA,__bss,_gLastTitleChange,8,3 ; @gLastTitleChange
	.section	__TEXT,__cstring,cstring_literals
l_.str.169:                             ; @.str.169
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.169
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.171:                             ; @.str.171
	.asciz	"canvas_title_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.172
l__unnamed_cfstring_.172:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.171
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.174:                             ; @.str.174
	.asciz	"canvas_error"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.175
l__unnamed_cfstring_.175:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.174
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"fallback"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.178
l__unnamed_cfstring_.178:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.177
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.180:                             ; @.str.180
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.181
l__unnamed_cfstring_.181:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.180
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gFrames,8,3     ; @gFrames
	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"frames"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.184
l__unnamed_cfstring_.184:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.183
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gDroppedSends,8,3 ; @gDroppedSends
	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"dropped_sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.187
l__unnamed_cfstring_.187:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.186
	.quad	13                              ; 0xd

.zerofill __DATA,__bss,_gSendEwmaMs,8,3 ; @gSendEwmaMs
	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.190
l__unnamed_cfstring_.190:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.189
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_gFootprintMB,4,2 ; @gFootprintMB
	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"footprint_mb"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	12                              ; 0xc

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.195
l__unnamed_nsconstantintegernumber_.195:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.169
	.quad	1024                            ; 0x400

	.section	__TEXT,__cstring,cstring_literals
l_.str.197:                             ; @.str.197
	.asciz	"footprint_limit_mb"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.198
l__unnamed_cfstring_.198:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.197
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.200:                             ; @.str.200
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.201
l__unnamed_cfstring_.201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.200
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.203:                             ; @.str.203
	.asciz	"0x%llx"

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
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.206
_OBJC_SELECTOR_REFERENCES_.206:
	.quad	l_OBJC_METH_VAR_NAME_.205

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.207:              ; @OBJC_METH_VAR_NAME_.207
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.208
_OBJC_SELECTOR_REFERENCES_.208:
	.quad	l_OBJC_METH_VAR_NAME_.207

	.section	__TEXT,__cstring,cstring_literals
l_.str.210:                             ; @.str.210
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.211
l__unnamed_cfstring_.211:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.210
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.213:                             ; @.str.213
	.asciz	"EspDemoWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.214
l__unnamed_cfstring_.214:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.213
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.216:                             ; @.str.216
	.asciz	"level"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.217
l__unnamed_cfstring_.217:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.216
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.218:              ; @OBJC_METH_VAR_NAME_.218
	.asciz	"windowLevel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.219
_OBJC_SELECTOR_REFERENCES_.219:
	.quad	l_OBJC_METH_VAR_NAME_.218

	.section	__TEXT,__cstring,cstring_literals
l_.str.221:                             ; @.str.221
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.222
l__unnamed_cfstring_.222:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.221
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.224
_OBJC_SELECTOR_REFERENCES_.224:
	.quad	l_OBJC_METH_VAR_NAME_.223

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.225:              ; @OBJC_METH_VAR_NAME_.225
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.226
_OBJC_SELECTOR_REFERENCES_.226:
	.quad	l_OBJC_METH_VAR_NAME_.225

	.section	__TEXT,__cstring,cstring_literals
l_.str.228:                             ; @.str.228
	.asciz	"userInteractionEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.229
l__unnamed_cfstring_.229:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.228
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"isUserInteractionEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.231
_OBJC_SELECTOR_REFERENCES_.231:
	.quad	l_OBJC_METH_VAR_NAME_.230

	.section	__TEXT,__cstring,cstring_literals
l_.str.233:                             ; @.str.233
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.234
l__unnamed_cfstring_.234:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.233
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.235
_OBJC_SELECTOR_REFERENCES_.235:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.237:                             ; @.str.237
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.238
l__unnamed_cfstring_.238:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.237
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.240:                             ; @.str.240
	.asciz	"name"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.241
l__unnamed_cfstring_.241:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.240
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.243:                             ; @.str.243
	.asciz	"available"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.244
l__unnamed_cfstring_.244:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.243
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.246:                             ; @.str.246
	.asciz	"note"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.247
l__unnamed_cfstring_.247:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.246
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.249:                             ; @.str.249
	.asciz	"WKWebView + HTML canvas; falls back to layers if WebKit cannot be loaded in SpringBoard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.250
l__unnamed_cfstring_.250:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.249
	.quad	87                              ; 0x57

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.252
__unnamed_array_storage.252:
	.quad	l__unnamed_cfstring_.244
	.quad	l__unnamed_cfstring_.241
	.quad	l__unnamed_cfstring_.247

	.p2align	3, 0x0                          ; @_unnamed_array_storage.253
__unnamed_array_storage.253:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.54
	.quad	l__unnamed_cfstring_.250

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.254
l__unnamed_nsdictionary_.254:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.252
	.quad	__unnamed_array_storage.253

	.section	__TEXT,__cstring,cstring_literals
l_.str.256:                             ; @.str.256
	.asciz	"per-entity SpringBoard UIView/UILabel/CAShapeLayer updated via the pump every frame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.257
l__unnamed_cfstring_.257:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.256
	.quad	83                              ; 0x53

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.259
__unnamed_array_storage.259:
	.quad	l__unnamed_cfstring_.244
	.quad	l__unnamed_cfstring_.241
	.quad	l__unnamed_cfstring_.247

	.p2align	3, 0x0                          ; @_unnamed_array_storage.260
__unnamed_array_storage.260:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.59
	.quad	l__unnamed_cfstring_.257

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.261
l__unnamed_nsdictionary_.261:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.259
	.quad	__unnamed_array_storage.260

	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"app-side CoreGraphics bitmap + PNG, one CALayer.contents update per frame (Bridge NSData limit 256 KiB; auto-downscales)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.264
l__unnamed_cfstring_.264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.263
	.quad	120                             ; 0x78

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.266
__unnamed_array_storage.266:
	.quad	l__unnamed_cfstring_.244
	.quad	l__unnamed_cfstring_.241
	.quad	l__unnamed_cfstring_.247

	.p2align	3, 0x0                          ; @_unnamed_array_storage.267
__unnamed_array_storage.267:
	.quad	___kCFBooleanTrue
	.quad	l__unnamed_cfstring_.62
	.quad	l__unnamed_cfstring_.264

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.268
l__unnamed_nsdictionary_.268:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.266
	.quad	__unnamed_array_storage.267

	.section	__TEXT,__cstring,cstring_literals
l_.str.270:                             ; @.str.270
	.asciz	"investigation only (MilkyWay-type scene hosting; see ESPDEMO.md)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.271
l__unnamed_cfstring_.271:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.270
	.quad	64                              ; 0x40

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.273
__unnamed_array_storage.273:
	.quad	l__unnamed_cfstring_.244
	.quad	l__unnamed_cfstring_.241
	.quad	l__unnamed_cfstring_.247

	.p2align	3, 0x0                          ; @_unnamed_array_storage.274
__unnamed_array_storage.274:
	.quad	___kCFBooleanFalse
	.quad	l__unnamed_cfstring_.65
	.quad	l__unnamed_cfstring_.271

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.275
l__unnamed_nsdictionary_.275:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage.273
	.quad	__unnamed_array_storage.274

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.276
__unnamed_array_storage.276:
	.quad	l__unnamed_nsdictionary_.254
	.quad	l__unnamed_nsdictionary_.261
	.quad	l__unnamed_nsdictionary_.268
	.quad	l__unnamed_nsdictionary_.275

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	4                               ; 0x4
	.quad	__unnamed_array_storage.276

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"modes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.280:                             ; @.str.280
	.asciz	"mode"

l_.str.281:                             ; @.str.281
	.asciz	"entities"

l_.str.282:                             ; @.str.282
	.asciz	"fps"

l_.str.283:                             ; @.str.283
	.asciz	"stats"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.284:              ; @OBJC_METH_VAR_NAME_.284
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.285
_OBJC_SELECTOR_REFERENCES_.285:
	.quad	l_OBJC_METH_VAR_NAME_.284

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"[espdemo] stop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"true"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.293:                             ; @.str.293
	.asciz	"yes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.294
l__unnamed_cfstring_.294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.293
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.296:                             ; @.str.296
	.asciz	"on"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.297
l__unnamed_cfstring_.297:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.296
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.299:                             ; @.str.299
	.asciz	"1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.300
l__unnamed_cfstring_.300:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.299
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.302:                             ; @.str.302
	.asciz	"false"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.303
l__unnamed_cfstring_.303:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.302
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"no"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.308:                             ; @.str.308
	.asciz	"off"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.311:                             ; @.str.311
	.asciz	"0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.312
l__unnamed_cfstring_.312:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.311
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.313:              ; @OBJC_METH_VAR_NAME_.313
	.asciz	"integerValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.314
_OBJC_SELECTOR_REFERENCES_.314:
	.quad	l_OBJC_METH_VAR_NAME_.313

.zerofill __DATA,__bss,_gEnts,17600,3   ; @gEnts
	.section	__TEXT,__cstring,cstring_literals
l_.str.316:                             ; @.str.316
	.asciz	"[espdemo] start mode=%@ requested=%@ entities=%d target_fps=%d stats=%d%@%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.317
l__unnamed_cfstring_.317:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.316
	.quad	75                              ; 0x4b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.318:              ; @OBJC_METH_VAR_NAME_.318
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.319
_OBJC_SELECTOR_REFERENCES_.319:
	.quad	l_OBJC_METH_VAR_NAME_.318

	.section	__TEXT,__cstring,cstring_literals
l_.str.321:                             ; @.str.321
	.asciz	"[espdemo] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.322
l__unnamed_cfstring_.322:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.321
	.quad	19                              ; 0x13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.323:              ; @OBJC_METH_VAR_NAME_.323
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.324
_OBJC_SELECTOR_REFERENCES_.324:
	.quad	l_OBJC_METH_VAR_NAME_.323

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.325:              ; @OBJC_METH_VAR_NAME_.325
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.326
_OBJC_SELECTOR_REFERENCES_.326:
	.quad	l_OBJC_METH_VAR_NAME_.325

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.327:              ; @OBJC_METH_VAR_NAME_.327
	.asciz	"removeFromSuperlayer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.328
_OBJC_SELECTOR_REFERENCES_.328:
	.quad	l_OBJC_METH_VAR_NAME_.327

	.section	__TEXT,__cstring,cstring_literals
l_.str.330:                             ; @.str.330
	.asciz	"[espdemo] layers teardown: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.331
l__unnamed_cfstring_.331:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.330
	.quad	29                              ; 0x1d

.zerofill __DATA,__bss,_gImageLayerRemote,8,3 ; @gImageLayerRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.332:                             ; @.str.332
	.asciz	"setContents:"

l_.str.334:                             ; @.str.334
	.asciz	"[espdemo] canvas teardown: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.335
l__unnamed_cfstring_.335:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.334
	.quad	29                              ; 0x1d

.zerofill __DATA,__bss,_gCanvasWebViewRemote,8,3 ; @gCanvasWebViewRemote
.zerofill __DATA,__bss,_gCanvasTitleSeen,1,0 ; @gCanvasTitleSeen
	.section	__TEXT,__cstring,cstring_literals
l_.str.337:                             ; @.str.337
	.asciz	"show window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.338
l__unnamed_cfstring_.338:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.337
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.340:                             ; @.str.340
	.asciz	"canvas setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.341
l__unnamed_cfstring_.341:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.340
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.343:                             ; @.str.343
	.asciz	"[espdemo] canvas unavailable: %@; falling back to layers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.344
l__unnamed_cfstring_.344:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.343
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.346:                             ; @.str.346
	.asciz	"image mode setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.347
l__unnamed_cfstring_.347:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.346
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.349:                             ; @.str.349
	.asciz	"layers mode setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.350
l__unnamed_cfstring_.350:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.349
	.quad	21                              ; 0x15

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.351"
_OBJC_CLASSLIST_REFERENCES_$_.351:
	.quad	_OBJC_CLASS_$_EspDemoWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.352:              ; @OBJC_METH_VAR_NAME_.352
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.353
_OBJC_SELECTOR_REFERENCES_.353:
	.quad	l_OBJC_METH_VAR_NAME_.352

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.354"
_OBJC_CLASSLIST_REFERENCES_$_.354:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.355:              ; @OBJC_METH_VAR_NAME_.355
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.356
_OBJC_SELECTOR_REFERENCES_.356:
	.quad	l_OBJC_METH_VAR_NAME_.355

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.357:              ; @OBJC_METH_VAR_NAME_.357
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.358
_OBJC_SELECTOR_REFERENCES_.358:
	.quad	l_OBJC_METH_VAR_NAME_.357

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.359:              ; @OBJC_METH_VAR_NAME_.359
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.360
_OBJC_SELECTOR_REFERENCES_.360:
	.quad	l_OBJC_METH_VAR_NAME_.359

	.section	__TEXT,__cstring,cstring_literals
l_.str.362:                             ; @.str.362
	.asciz	"EspDemo overlay window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.363
l__unnamed_cfstring_.363:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.362
	.quad	43                              ; 0x2b

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.364"
_OBJC_CLASSLIST_REFERENCES_$_.364:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.366
_OBJC_SELECTOR_REFERENCES_.366:
	.quad	l_OBJC_METH_VAR_NAME_.365

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.372
_OBJC_SELECTOR_REFERENCES_.372:
	.quad	l_OBJC_METH_VAR_NAME_.371

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.373:              ; @OBJC_METH_VAR_NAME_.373
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.374
_OBJC_SELECTOR_REFERENCES_.374:
	.quad	l_OBJC_METH_VAR_NAME_.373

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.375"
_OBJC_CLASSLIST_REFERENCES_$_.375:
	.quad	_OBJC_CLASS_$_EspDemoRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.377:                             ; @.str.377
	.asciz	"EspDemo root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.378
l__unnamed_cfstring_.378:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.377
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.379:              ; @OBJC_METH_VAR_NAME_.379
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.380
_OBJC_SELECTOR_REFERENCES_.380:
	.quad	l_OBJC_METH_VAR_NAME_.379

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.381:              ; @OBJC_METH_VAR_NAME_.381
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.382
_OBJC_SELECTOR_REFERENCES_.382:
	.quad	l_OBJC_METH_VAR_NAME_.381

	.section	__TEXT,__cstring,cstring_literals
l_.str.384:                             ; @.str.384
	.asciz	"EspDemo window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.385
l__unnamed_cfstring_.385:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.384
	.quad	18                              ; 0x12

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.386"
_OBJC_CLASSLIST_REFERENCES_$_.386:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.387:              ; @OBJC_METH_VAR_NAME_.387
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.388
_OBJC_SELECTOR_REFERENCES_.388:
	.quad	l_OBJC_METH_VAR_NAME_.387

	.section	__TEXT,__cstring,cstring_literals
l_.str.390:                             ; @.str.390
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.391
l__unnamed_cfstring_.391:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.390
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.392:              ; @OBJC_METH_VAR_NAME_.392
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.393
_OBJC_SELECTOR_REFERENCES_.393:
	.quad	l_OBJC_METH_VAR_NAME_.392

	.section	__TEXT,__cstring,cstring_literals
l_.str.395:                             ; @.str.395
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.396
l__unnamed_cfstring_.396:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.395
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.398:                             ; @.str.398
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.399
l__unnamed_cfstring_.399:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.398
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.401
__unnamed_array_storage.401:
	.quad	l__unnamed_cfstring_.396
	.quad	l__unnamed_cfstring_.399

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.402
l__unnamed_nsarray_.402:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.401

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.403"
_OBJC_CLASSLIST_REFERENCES_$_.403:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.405:                             ; @.str.405
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.406
l__unnamed_cfstring_.406:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.405
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.407:              ; @OBJC_METH_VAR_NAME_.407
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.408
_OBJC_SELECTOR_REFERENCES_.408:
	.quad	l_OBJC_METH_VAR_NAME_.407

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.409:              ; @OBJC_METH_VAR_NAME_.409
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.410
_OBJC_SELECTOR_REFERENCES_.410:
	.quad	l_OBJC_METH_VAR_NAME_.409

	.section	__TEXT,__cstring,cstring_literals
l_.str.412:                             ; @.str.412
	.asciz	"[espdemo] active scene lookup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.413
l__unnamed_cfstring_.413:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.412
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.415:                             ; @.str.415
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.416
l__unnamed_cfstring_.416:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.415
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.418:                             ; @.str.418
	.asciz	"WKWebView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.419
l__unnamed_cfstring_.419:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.418
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.421:                             ; @.str.421
	.asciz	"WKWebViewConfiguration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.422
l__unnamed_cfstring_.422:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.421
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.423:                             ; @.str.423
	.asciz	"dlopen"

l_.str.424:                             ; @.str.424
	.asciz	"/System/Library/Frameworks/WebKit.framework/WebKit"

l_.str.426:                             ; @.str.426
	.asciz	"[espdemo] canvas: WebKit was not loaded in SpringBoard; dlopen=0x%llx WKWebView=%s WKWebViewConfiguration=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.427
l__unnamed_cfstring_.427:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.426
	.quad	108                             ; 0x6c

	.section	__TEXT,__cstring,cstring_literals
l_.str.428:                             ; @.str.428
	.asciz	"yes"

l_.str.429:                             ; @.str.429
	.asciz	"no"

l_.str.431:                             ; @.str.431
	.asciz	"WKWebView is not available in SpringBoard (WebKit could not be loaded)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.432
l__unnamed_cfstring_.432:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.431
	.quad	70                              ; 0x46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.433:              ; @OBJC_METH_VAR_NAME_.433
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.434
_OBJC_SELECTOR_REFERENCES_.434:
	.quad	l_OBJC_METH_VAR_NAME_.433

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.435:              ; @OBJC_METH_VAR_NAME_.435
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.436
_OBJC_SELECTOR_REFERENCES_.436:
	.quad	l_OBJC_METH_VAR_NAME_.435

	.section	__TEXT,__cstring,cstring_literals
l_.str.438:                             ; @.str.438
	.asciz	"WKWebViewConfiguration could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.439
l__unnamed_cfstring_.439:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.438
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.440:              ; @OBJC_METH_VAR_NAME_.440
	.asciz	"initWithFrame:configuration:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.441
_OBJC_SELECTOR_REFERENCES_.441:
	.quad	l_OBJC_METH_VAR_NAME_.440

	.section	__TEXT,__cstring,cstring_literals
l_.str.443:                             ; @.str.443
	.asciz	"WKWebView -initWithFrame:configuration: returned nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.444
l__unnamed_cfstring_.444:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.443
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.445:              ; @OBJC_METH_VAR_NAME_.445
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.446
_OBJC_SELECTOR_REFERENCES_.446:
	.quad	l_OBJC_METH_VAR_NAME_.445

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.447:              ; @OBJC_METH_VAR_NAME_.447
	.asciz	"scrollView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.448
_OBJC_SELECTOR_REFERENCES_.448:
	.quad	l_OBJC_METH_VAR_NAME_.447

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.449:              ; @OBJC_METH_VAR_NAME_.449
	.asciz	"setScrollEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.450
_OBJC_SELECTOR_REFERENCES_.450:
	.quad	l_OBJC_METH_VAR_NAME_.449

	.section	__TEXT,__cstring,cstring_literals
l_.str.452:                             ; @.str.452
	.asciz	"[espdemo] canvas: scrollView setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.453
l__unnamed_cfstring_.453:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.452
	.quad	38                              ; 0x26

.zerofill __DATA,__bss,_gCanvasStartTime,8,3 ; @gCanvasStartTime
.zerofill __DATA,__bss,_gLastTitlePoll,8,3 ; @gLastTitlePoll
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.454:              ; @OBJC_METH_VAR_NAME_.454
	.asciz	"loadHTMLString:baseURL:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.455
_OBJC_SELECTOR_REFERENCES_.455:
	.quad	l_OBJC_METH_VAR_NAME_.454

	.section	__TEXT,__cstring,cstring_literals
l_.str.457:                             ; @.str.457
	.asciz	"[espdemo] canvas: WKWebView created id=0x%llx bounds=%.0fx%.0f html=%lu chars"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.458
l__unnamed_cfstring_.458:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.457
	.quad	77                              ; 0x4d

	.section	__TEXT,__cstring,cstring_literals
l_.str.460:                             ; @.str.460
	.asciz	"canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.461
l__unnamed_cfstring_.461:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.460
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.463:                             ; @.str.463
	.asciz	"<!doctype html><html><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1'><style>html,body{margin:0;padding:0;width:100%;height:100%;background:transparent;overflow:hidden}canvas{display:block;width:100vw;height:100vh;background:transparent}</style></head><body><canvas id='c'></canvas><script>var c=document.getElementById('c'),g=c.getContext('2d'),DPR=window.devicePixelRatio||1,W=0,H=0;function fit(){W=window.innerWidth;H=window.innerHeight;c.width=Math.max(1,Math.floor(W*DPR));c.height=Math.max(1,Math.floor(H*DPR));g.setTransform(DPR,0,0,DPR,0,0);}fit();window.addEventListener('resize',fit);var C=['#ff453a','#ff9f0a','#ffd60a','#30d158','#64d2ff','#bf5af2'];var E=[],raf=60,drawAvg=0,last=performance.now(),acc=0,cnt=0,titleT=0;window.__espDraw=function(a){E=a;};window.__espStats=function(){return {fps:raf,draw:drawAvg,n:E.length};};function frame(t){var dt=t-last;last=t;var t0=performance.now();g.clearRect(0,0,W,H);for(var i=0;i<E.length;i++){var e=E[i];g.lineWidth=1;g.strokeStyle='rgba(255,255,255,0.45)';g.beginPath();g.moveTo(W/2,H);g.lineTo(e.x+e.w/2,e.y+e.h);g.stroke();g.lineWidth=1.5;g.strokeStyle=C[i%C.length];g.strokeRect(e.x,e.y,e.w,e.h);g.fillStyle='rgba(0,0,0,0.55)';g.fillRect(e.x,e.y-7,e.w,4);g.fillStyle=e.hp>0.5?'#30d158':(e.hp>0.25?'#ffd60a':'#ff453a');g.fillRect(e.x,e.y-7,e.w*e.hp,4);g.font='bold 11px -apple-system,Helvetica';g.fillStyle='#ffffff';g.fillText('E'+(i+1)+' '+e.d+'m',e.x,e.y-10);}var t1=performance.now();var d=t1-t0;drawAvg=drawAvg?drawAvg*0.8+d*0.2:d;if(dt>0){acc+=dt;cnt++;}if(t-titleT>500){raf=acc>0?cnt*1000/acc:60;acc=0;cnt=0;titleT=t;document.title='fps='+raf.toFixed(1)+';draw='+drawAvg.toFixed(2)+';n='+E.length;}g.font='12px Menlo,monospace';g.fillStyle='#ffffff';g.fillText('ESP canvas '+raf.toFixed(1)+'fps draw '+drawAvg.toFixed(1)+'ms n='+E.length,10,76);requestAnimationFrame(frame);}requestAnimationFrame(frame);</script></body></html>"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.464
l__unnamed_cfstring_.464:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.463
	.quad	1959                            ; 0x7a7

.zerofill __DATA,__bss,_gImageColorSpace,8,3 ; @gImageColorSpace
.zerofill __DATA,__bss,_gImageTooBigWarned,1,0 ; @gImageTooBigWarned
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.465"
_OBJC_CLASSLIST_REFERENCES_$_.465:
	.quad	_OBJC_CLASS_$_CALayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.466:              ; @OBJC_METH_VAR_NAME_.466
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.467
_OBJC_SELECTOR_REFERENCES_.467:
	.quad	l_OBJC_METH_VAR_NAME_.466

	.section	__TEXT,__cstring,cstring_literals
l_.str.469:                             ; @.str.469
	.asciz	"resize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.470
l__unnamed_cfstring_.470:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.469
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.471:              ; @OBJC_METH_VAR_NAME_.471
	.asciz	"setContentsGravity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.472
_OBJC_SELECTOR_REFERENCES_.472:
	.quad	l_OBJC_METH_VAR_NAME_.471

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.473:              ; @OBJC_METH_VAR_NAME_.473
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.474
_OBJC_SELECTOR_REFERENCES_.474:
	.quad	l_OBJC_METH_VAR_NAME_.473

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.475:              ; @OBJC_METH_VAR_NAME_.475
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.476
_OBJC_SELECTOR_REFERENCES_.476:
	.quad	l_OBJC_METH_VAR_NAME_.475

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.477"
_OBJC_CLASSLIST_REFERENCES_$_.477:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.478:              ; @OBJC_METH_VAR_NAME_.478
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.479
_OBJC_SELECTOR_REFERENCES_.479:
	.quad	l_OBJC_METH_VAR_NAME_.478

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
l_OBJC_METH_VAR_NAME_.480:              ; @OBJC_METH_VAR_NAME_.480
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.481
_OBJC_SELECTOR_REFERENCES_.481:
	.quad	l_OBJC_METH_VAR_NAME_.480

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.482:              ; @OBJC_METH_VAR_NAME_.482
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.483
_OBJC_SELECTOR_REFERENCES_.483:
	.quad	l_OBJC_METH_VAR_NAME_.482

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.484:              ; @OBJC_METH_VAR_NAME_.484
	.asciz	"colorWithWhite:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.485
_OBJC_SELECTOR_REFERENCES_.485:
	.quad	l_OBJC_METH_VAR_NAME_.484

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.486:              ; @OBJC_METH_VAR_NAME_.486
	.asciz	"whiteColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.487
_OBJC_SELECTOR_REFERENCES_.487:
	.quad	l_OBJC_METH_VAR_NAME_.486

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.488"
_OBJC_CLASSLIST_REFERENCES_$_.488:
	.quad	_OBJC_CLASS_$_UILabel

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.489"
_OBJC_CLASSLIST_REFERENCES_$_.489:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.490:              ; @OBJC_METH_VAR_NAME_.490
	.asciz	"boldSystemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.491
_OBJC_SELECTOR_REFERENCES_.491:
	.quad	l_OBJC_METH_VAR_NAME_.490

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.492:              ; @OBJC_METH_VAR_NAME_.492
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.493
_OBJC_SELECTOR_REFERENCES_.493:
	.quad	l_OBJC_METH_VAR_NAME_.492

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.494:              ; @OBJC_METH_VAR_NAME_.494
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.495
_OBJC_SELECTOR_REFERENCES_.495:
	.quad	l_OBJC_METH_VAR_NAME_.494

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.496:              ; @OBJC_METH_VAR_NAME_.496
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.497
_OBJC_SELECTOR_REFERENCES_.497:
	.quad	l_OBJC_METH_VAR_NAME_.496

	.section	__TEXT,__cstring,cstring_literals
l_.str.499:                             ; @.str.499
	.asciz	"ESP layers waiting... n=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.500
l__unnamed_cfstring_.500:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.499
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.501:              ; @OBJC_METH_VAR_NAME_.501
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.502
_OBJC_SELECTOR_REFERENCES_.502:
	.quad	l_OBJC_METH_VAR_NAME_.501

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.503:              ; @OBJC_METH_VAR_NAME_.503
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.504
_OBJC_SELECTOR_REFERENCES_.504:
	.quad	l_OBJC_METH_VAR_NAME_.503

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.505:              ; @OBJC_METH_VAR_NAME_.505
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.506
_OBJC_SELECTOR_REFERENCES_.506:
	.quad	l_OBJC_METH_VAR_NAME_.505

	.section	__TEXT,__cstring,cstring_literals
l_.str.508:                             ; @.str.508
	.asciz	"layers setup: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.509
l__unnamed_cfstring_.509:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.508
	.quad	16                              ; 0x10

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.510"
_OBJC_CLASSLIST_REFERENCES_$_.510:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.511:              ; @OBJC_METH_VAR_NAME_.511
	.asciz	"setBorderWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.512
_OBJC_SELECTOR_REFERENCES_.512:
	.quad	l_OBJC_METH_VAR_NAME_.511

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.513:              ; @OBJC_METH_VAR_NAME_.513
	.asciz	"setBorderColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.514
_OBJC_SELECTOR_REFERENCES_.514:
	.quad	l_OBJC_METH_VAR_NAME_.513

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.515"
_OBJC_CLASSLIST_REFERENCES_$_.515:
	.quad	_OBJC_CLASS_$_CAShapeLayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.516:              ; @OBJC_METH_VAR_NAME_.516
	.asciz	"setFillColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.517
_OBJC_SELECTOR_REFERENCES_.517:
	.quad	l_OBJC_METH_VAR_NAME_.516

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.518:              ; @OBJC_METH_VAR_NAME_.518
	.asciz	"setStrokeColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.519
_OBJC_SELECTOR_REFERENCES_.519:
	.quad	l_OBJC_METH_VAR_NAME_.518

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.520:              ; @OBJC_METH_VAR_NAME_.520
	.asciz	"setLineWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.521
_OBJC_SELECTOR_REFERENCES_.521:
	.quad	l_OBJC_METH_VAR_NAME_.520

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
l_.str.523:                             ; @.str.523
	.asciz	"could not create EspDemo timer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.523
	.quad	30                              ; 0x1e

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.526
___block_literal_global.526:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___esp_schedule_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.528:                             ; @.str.528
	.asciz	"[espdemo] memory footprint %d MB exceeds safety limit %d MB: stopping demo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.529
l__unnamed_cfstring_.529:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.528
	.quad	74                              ; 0x4a

	.section	__TEXT,__cstring,cstring_literals
l_.str.531:                             ; @.str.531
	.asciz	"[espdemo] mode=layers fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d primitives=%d layers=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.532
l__unnamed_cfstring_.532:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.531
	.quad	93                              ; 0x5d

	.section	__TEXT,__cstring,cstring_literals
l_.str.534:                             ; @.str.534
	.asciz	"[espdemo] mode=image fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d render_ms=%.2f encode_ms=%.2f xfer_ms=%.2f png_bytes=%lu scale=%.2f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.535
l__unnamed_cfstring_.535:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.534
	.quad	136                             ; 0x88

	.section	__TEXT,__cstring,cstring_literals
l_.str.537:                             ; @.str.537
	.asciz	"[espdemo] mode=canvas fps=%.1f frame_ms=%.2f draw_ms=%.2f entities=%d loop_fps=%.1f js_fps=%.1f js_draw_ms=%.2f send_ms=%.2f dropped_sends=%lu"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.538
l__unnamed_cfstring_.538:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.537
	.quad	142                             ; 0x8e

	.section	__TEXT,__cstring,cstring_literals
l_.str.540:                             ; @.str.540
	.asciz	"canvas WebContent did not report a title/ready state within 6 s (WebKit/WebContent may be unavailable in SpringBoard)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.541
l__unnamed_cfstring_.541:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.540
	.quad	117                             ; 0x75

	.section	__TEXT,__cstring,cstring_literals
l_.str.543:                             ; @.str.543
	.asciz	"[espdemo] canvas: %@; falling back to layers"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.544
l__unnamed_cfstring_.544:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.543
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.546:                             ; @.str.546
	.asciz	"fallback from canvas to layers failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.547
l__unnamed_cfstring_.547:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.546
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.549:                             ; @.str.549
	.asciz	"[espdemo] mode switched: requested=canvas actual=layers fallback=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.550
l__unnamed_cfstring_.550:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.549
	.quad	67                              ; 0x43

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.551"
_OBJC_CLASSLIST_REFERENCES_$_.551:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.552:              ; @OBJC_METH_VAR_NAME_.552
	.asciz	"bezierPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.553
_OBJC_SELECTOR_REFERENCES_.553:
	.quad	l_OBJC_METH_VAR_NAME_.552

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.554:              ; @OBJC_METH_VAR_NAME_.554
	.asciz	"moveToPoint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.555
_OBJC_SELECTOR_REFERENCES_.555:
	.quad	l_OBJC_METH_VAR_NAME_.554

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.556:              ; @OBJC_METH_VAR_NAME_.556
	.asciz	"addLineToPoint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.557
_OBJC_SELECTOR_REFERENCES_.557:
	.quad	l_OBJC_METH_VAR_NAME_.556

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.558:              ; @OBJC_METH_VAR_NAME_.558
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.559
_OBJC_SELECTOR_REFERENCES_.559:
	.quad	l_OBJC_METH_VAR_NAME_.558

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.560:              ; @OBJC_METH_VAR_NAME_.560
	.asciz	"setPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.561
_OBJC_SELECTOR_REFERENCES_.561:
	.quad	l_OBJC_METH_VAR_NAME_.560

	.section	__TEXT,__cstring,cstring_literals
l_.str.563:                             ; @.str.563
	.asciz	"E%02d %dm"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.564
l__unnamed_cfstring_.564:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.563
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.566:                             ; @.str.566
	.asciz	"layers frame: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.567
l__unnamed_cfstring_.567:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.566
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.568:                             ; @.str.568
	.asciz	"E%02d %dm"

l_.str.569:                             ; @.str.569
	.asciz	"ESP image %.1ffps draw %.1fms n=%d"

l_.str.571:                             ; @.str.571
	.asciz	"[espdemo] image: PNG %lu bytes exceeds Bridge NSData limit (%u); lowering bitmap scale to %.2f (content is stretched to the full window)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.572
l__unnamed_cfstring_.572:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.571
	.quad	136                             ; 0x88

	.section	__TEXT,__cstring,cstring_literals
l_.str.574:                             ; @.str.574
	.asciz	"[espdemo] image: PNG %lu bytes still exceeds Bridge NSData limit at scale %.2f; frame skipped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.575
l__unnamed_cfstring_.575:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.574
	.quad	93                              ; 0x5d

	.section	__TEXT,__cstring,cstring_literals
l_.str.576:                             ; @.str.576
	.asciz	"UIImage"

l_.str.577:                             ; @.str.577
	.asciz	"imageWithData:"

l_.str.578:                             ; @.str.578
	.asciz	"CGImage"

l_.str.580:                             ; @.str.580
	.asciz	"Helvetica-Bold"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.581
l__unnamed_cfstring_.581:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.580
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.583:                             ; @.str.583
	.asciz	"[espdemo] canvas: starting per-frame data push after %.1f s (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.584
l__unnamed_cfstring_.584:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.583
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.586:                             ; @.str.586
	.asciz	"seen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.587
l__unnamed_cfstring_.587:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.586
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.589:                             ; @.str.589
	.asciz	"not yet"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.590
l__unnamed_cfstring_.590:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.589
	.quad	7                               ; 0x7

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.591"
_OBJC_CLASSLIST_REFERENCES_$_.591:
	.quad	_OBJC_CLASS_$_NSMutableString

	.section	__TEXT,__cstring,cstring_literals
l_.str.593:                             ; @.str.593
	.asciz	"__espDraw(["

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.594
l__unnamed_cfstring_.594:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.593
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.595:              ; @OBJC_METH_VAR_NAME_.595
	.asciz	"stringWithString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.596
_OBJC_SELECTOR_REFERENCES_.596:
	.quad	l_OBJC_METH_VAR_NAME_.595

	.section	__TEXT,__cstring,cstring_literals
l_.str.598:                             ; @.str.598
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.599
l__unnamed_cfstring_.599:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.598
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.600:              ; @OBJC_METH_VAR_NAME_.600
	.asciz	"appendString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.601
_OBJC_SELECTOR_REFERENCES_.601:
	.quad	l_OBJC_METH_VAR_NAME_.600

	.section	__TEXT,__cstring,cstring_literals
l_.str.603:                             ; @.str.603
	.asciz	"{\"x\":%.1f,\"y\":%.1f,\"w\":%.1f,\"h\":%.1f,\"d\":%d,\"hp\":%.2f}"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.604
l__unnamed_cfstring_.604:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.603
	.quad	54                              ; 0x36

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.605:              ; @OBJC_METH_VAR_NAME_.605
	.asciz	"appendFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.606
_OBJC_SELECTOR_REFERENCES_.606:
	.quad	l_OBJC_METH_VAR_NAME_.605

	.section	__TEXT,__cstring,cstring_literals
l_.str.608:                             ; @.str.608
	.asciz	"]);"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.609
l__unnamed_cfstring_.609:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.608
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.610:              ; @OBJC_METH_VAR_NAME_.610
	.asciz	"evaluateJavaScript:completionHandler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.611
_OBJC_SELECTOR_REFERENCES_.611:
	.quad	l_OBJC_METH_VAR_NAME_.610

	.section	__TEXT,__cstring,cstring_literals
l_.str.613:                             ; @.str.613
	.asciz	"evaluateJavaScript: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.614
l__unnamed_cfstring_.614:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.613
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.616:                             ; @.str.616
	.asciz	"[espdemo] canvas: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.617
l__unnamed_cfstring_.617:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.616
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.618:              ; @OBJC_METH_VAR_NAME_.618
	.asciz	"title"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.619
_OBJC_SELECTOR_REFERENCES_.619:
	.quad	l_OBJC_METH_VAR_NAME_.618

	.section	__TEXT,__cstring,cstring_literals
l_.str.621:                             ; @.str.621
	.asciz	"[espdemo] canvas: WebContent ready (title=%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.622
l__unnamed_cfstring_.622:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.621
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.624:                             ; @.str.624
	.asciz	";"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.625
l__unnamed_cfstring_.625:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.624
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.626:              ; @OBJC_METH_VAR_NAME_.626
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.627
_OBJC_SELECTOR_REFERENCES_.627:
	.quad	l_OBJC_METH_VAR_NAME_.626

	.section	__TEXT,__cstring,cstring_literals
l_.str.629:                             ; @.str.629
	.asciz	"="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.630
l__unnamed_cfstring_.630:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.629
	.quad	1                               ; 0x1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.631"
_OBJC_CLASSLIST_REFERENCES_$_.631:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.632:              ; @OBJC_METH_VAR_NAME_.632
	.asciz	"whitespaceCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.633
_OBJC_SELECTOR_REFERENCES_.633:
	.quad	l_OBJC_METH_VAR_NAME_.632

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.634:              ; @OBJC_METH_VAR_NAME_.634
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.635
_OBJC_SELECTOR_REFERENCES_.635:
	.quad	l_OBJC_METH_VAR_NAME_.634

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.636:              ; @OBJC_METH_VAR_NAME_.636
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.637
_OBJC_SELECTOR_REFERENCES_.637:
	.quad	l_OBJC_METH_VAR_NAME_.636

	.section	__TEXT,__cstring,cstring_literals
l_.str.639:                             ; @.str.639
	.asciz	"draw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.640
l__unnamed_cfstring_.640:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.639
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.642:                             ; @.str.642
	.asciz	"n"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.643
l__unnamed_cfstring_.643:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.642
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.645:                             ; @.str.645
	.asciz	"ESP layers %.1ffps draw %.1fms n=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.646
l__unnamed_cfstring_.646:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.645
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
