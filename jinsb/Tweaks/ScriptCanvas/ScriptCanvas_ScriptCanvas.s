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
	.p2align	2                               ; -- Begin function -[ScriptCanvasRootView sc_displayTick:]
"-[ScriptCanvasRootView sc_displayTick:]": ; @"\01-[ScriptCanvasRootView sc_displayTick:]"
	.cfi_startproc
; %bb.0:
	b	_sc_display_tick
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function sc_display_tick
lCPI5_0:
	.long	0                               ; 0x0
	.long	90                              ; 0x5a
	.long	180                             ; 0xb4
	.long	270                             ; 0x10e
lCPI5_1:
	.long	1                               ; 0x1
	.long	2                               ; 0x2
	.long	4                               ; 0x4
	.long	8                               ; 0x8
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0
lCPI5_2:
	.quad	0xbf30624dd2f1a9fc              ; double -2.5000000000000001E-4
lCPI5_3:
	.quad	0x3fa999999999999a              ; double 0.050000000000000003
lCPI5_4:
	.quad	0x400921fb54442d18              ; double 3.1415926535897931
lCPI5_5:
	.quad	0xbff921fb54442d18              ; double -1.5707963267948966
lCPI5_6:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI5_7:
	.quad	0x3fd3333333333333              ; double 0.29999999999999999
lCPI5_8:
	.quad	0x3fc47ae147ae147b              ; double 0.16
lCPI5_9:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI5_10:
	.quad	0x407f400000000000              ; double 500
lCPI5_11:
	.quad	0x4082c00000000000              ; double 600
lCPI5_12:
	.quad	0x3fcc28f5c28f5c29              ; double 0.22
lCPI5_13:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI5_14:
	.quad	0x408f400000000000              ; double 1000
lCPI5_15:
	.quad	0x40ed4c0000000000              ; double 6.0E+4
lCPI5_16:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
lCPI5_17:
	.quad	0x3fe999999999999a              ; double 0.80000000000000004
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_display_tick:                       ; @sc_display_tick
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
	sub	sp, sp, #704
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
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh3:
	adrp	x8, _gScreenRemote@PAGE
Lloh4:
	ldr	x8, [x8, _gScreenRemote@PAGEOFF]
	cbz	x8, LBB5_3
; %bb.1:
	adrp	x8, _gLastCapturePoll@PAGE
	ldr	d0, [x8, _gLastCapturePoll@PAGEOFF]
	fsub	d0, d8, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.lt	LBB5_3
; %bb.2:
	str	d8, [x8, _gLastCapturePoll@PAGEOFF]
	mov	w0, #0                          ; =0x0
	bl	_sc_refresh_capture_state
LBB5_3:
Lloh5:
	adrp	x0, _gRenderLock@PAGE
Lloh6:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	adrp	x9, _gLastTickTime@PAGE
	ldr	d0, [x9, _gLastTickTime@PAGEOFF]
	fcmp	d0, #0.0
	b.le	LBB5_6
; %bb.4:
	fsub	d0, d8, d0
	fcmp	d0, #0.0
	fmov	d1, #1.00000000
	fccmp	d0, d1, #0, gt
	b.pl	LBB5_6
; %bb.5:
Lloh7:
	adrp	x10, _gTickAcc@PAGE
	ldr	d1, [x10, _gTickAcc@PAGEOFF]
	fadd	d0, d0, d1
	str	d0, [x10, _gTickAcc@PAGEOFF]
Lloh8:
	adrp	x10, _gTickCnt@PAGE
	ldr	w11, [x10, _gTickCnt@PAGEOFF]
	add	w11, w11, #1
	str	w11, [x10, _gTickCnt@PAGEOFF]
LBB5_6:
	str	d8, [x9, _gLastTickTime@PAGEOFF]
	adrp	x9, _gTotalTicks@PAGE
	ldr	w10, [x9, _gTotalTicks@PAGEOFF]
	add	w10, w10, #1
	str	w10, [x9, _gTotalTicks@PAGEOFF]
	adrp	x22, _gNativeReady@PAGE
	ldrb	w9, [x22, _gNativeReady@PAGEOFF]
	and	w8, w8, w9
	cmp	w8, #1
	b.ne	LBB5_13
; %bb.7:
	adrp	x20, _gPendingScene@PAGE
	ldr	x19, [x20, _gPendingScene@PAGEOFF]
	adrp	x25, _gActiveScene@PAGE
	adrp	x23, _gNeedsDraw@PAGE
	adrp	x24, _gTargetFps@PAGE
	str	d8, [sp, #184]                  ; 8-byte Folded Spill
	cbz	x19, LBB5_15
; %bb.8:
	mov	x0, x19
	bl	_objc_retain
	ldr	x0, [x20, _gPendingScene@PAGEOFF]
	str	xzr, [x20, _gPendingScene@PAGEOFF]
	bl	_objc_release
	mov	x0, x19
	bl	_objc_retain
	ldr	x0, [x25, _gActiveScene@PAGEOFF]
	str	x19, [x25, _gActiveScene@PAGEOFF]
	bl	_objc_release
	mov	w8, #1                          ; =0x1
	strb	w8, [x23, _gNeedsDraw@PAGEOFF]
	ldr	d9, [x24, _gTargetFps@PAGEOFF]
Lloh9:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh10:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh11:
	adrp	x2, l__unnamed_cfstring_.256@PAGE
Lloh12:
	add	x2, x2, l__unnamed_cfstring_.256@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [x24, _gTargetFps@PAGEOFF]
	mov	x0, x21
	bl	_objc_release
	ldr	d0, [x24, _gTargetFps@PAGEOFF]
	fcmp	d0, #0.0
	b.gt	LBB5_10
; %bb.9:
	str	xzr, [x24, _gTargetFps@PAGEOFF]
LBB5_10:
Lloh13:
	adrp	x2, l__unnamed_cfstring_.139@PAGE
Lloh14:
	add	x2, x2, l__unnamed_cfstring_.139@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	fcvtzs	w26, d0
	mov	x0, x21
	bl	_objc_release
	dup.4s	v0, w26
Lloh15:
	adrp	x8, lCPI5_0@PAGE
Lloh16:
	ldr	q1, [x8, lCPI5_0@PAGEOFF]
	cmeq.4s	v0, v0, v1
Lloh17:
	adrp	x8, lCPI5_1@PAGE
Lloh18:
	ldr	q1, [x8, lCPI5_1@PAGEOFF]
	and.16b	v0, v0, v1
	addv.4s	s0, v0
	fmov	w8, s0
	tst	w8, #0xf
	csel	w8, wzr, w26, eq
	adrp	x9, _gRenderRot@PAGE
	str	w8, [x9, _gRenderRot@PAGEOFF]
Lloh19:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh20:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh21:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh22:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	tbz	w8, #0, LBB5_12
; %bb.11:
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh24:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
LBB5_12:
	adrp	x8, _gOpsCount@PAGE
	str	w0, [x8, _gOpsCount@PAGEOFF]
	ldr	d8, [x24, _gTargetFps@PAGEOFF]
	fabd	d0, d9, d8
	fmov	d1, #0.50000000
	fcmp	d0, d1
	cset	w21, gt
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	b	LBB5_16
LBB5_13:
Lloh25:
	adrp	x0, _gRenderLock@PAGE
Lloh26:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
LBB5_14:
	mov	x0, #0                          ; =0x0
	b	LBB5_386
LBB5_15:
	mov	w21, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
LBB5_16:
	str	xzr, [sp, #176]                 ; 8-byte Folded Spill
	ldr	x19, [x25, _gActiveScene@PAGEOFF]
	cbz	x19, LBB5_24
; %bb.17:
	ldrb	w8, [x23, _gNeedsDraw@PAGEOFF]
	cbz	w8, LBB5_24
; %bb.18:
	adrp	x8, _gHiddenForRecording@PAGE
	ldrb	w8, [x8, _gHiddenForRecording@PAGEOFF]
	tbnz	w8, #0, LBB5_24
; %bb.19:
	ldr	d0, [x24, _gTargetFps@PAGEOFF]
	fcmp	d0, #0.0
	b.le	LBB5_22
; %bb.20:
Lloh27:
	adrp	x8, _gLastDrawTime@PAGE
Lloh28:
	ldr	d1, [x8, _gLastDrawTime@PAGEOFF]
	fcmp	d1, #0.0
	b.le	LBB5_22
; %bb.21:
	ldr	d2, [sp, #184]                  ; 8-byte Folded Reload
	fsub	d1, d2, d1
	fmov	d2, #1.00000000
	fdiv	d0, d2, d0
Lloh29:
	adrp	x8, lCPI5_2@PAGE
Lloh30:
	ldr	d2, [x8, lCPI5_2@PAGEOFF]
	fadd	d0, d0, d2
	fcmp	d1, d0
	b.mi	LBB5_23
LBB5_22:
	mov	x0, x19
	bl	_objc_retain
	strb	wzr, [x23, _gNeedsDraw@PAGEOFF]
	str	x19, [sp, #176]                 ; 8-byte Folded Spill
	b	LBB5_24
LBB5_23:
	str	xzr, [sp, #176]                 ; 8-byte Folded Spill
LBB5_24:
	adrp	x8, _gFpsWindowStart@PAGE
	ldr	d0, [x8, _gFpsWindowStart@PAGEOFF]
	ldr	d1, [sp, #184]                  ; 8-byte Folded Reload
	fsub	d0, d1, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.lt	LBB5_30
; %bb.25:
Lloh31:
	adrp	x9, lCPI5_3@PAGE
Lloh32:
	ldr	d1, [x9, lCPI5_3@PAGEOFF]
	fcmp	d0, d1
	adrp	x10, _gTickAcc@PAGE
Lloh33:
	adrp	x9, _gFpsWindowDraws@PAGE
	adrp	x11, _gTickCnt@PAGE
	b.le	LBB5_29
; %bb.26:
	ldr	d2, [x10, _gTickAcc@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcmp	d2, #0.0
	b.le	LBB5_28
; %bb.27:
	ldr	w12, [x11, _gTickCnt@PAGEOFF]
	scvtf	d1, w12
	fdiv	d1, d1, d2
LBB5_28:
	adrp	x12, _gFps@PAGE
	str	d1, [x12, _gFps@PAGEOFF]
	ldr	w12, [x9, _gFpsWindowDraws@PAGEOFF]
	scvtf	d1, w12
	fdiv	d0, d1, d0
	adrp	x12, _gDrawFps@PAGE
	str	d0, [x12, _gDrawFps@PAGEOFF]
LBB5_29:
	str	xzr, [x10, _gTickAcc@PAGEOFF]
	str	wzr, [x11, _gTickCnt@PAGEOFF]
	str	wzr, [x9, _gFpsWindowDraws@PAGEOFF]
	ldr	d9, [sp, #184]                  ; 8-byte Folded Reload
	str	d9, [x8, _gFpsWindowStart@PAGEOFF]
	bl	_sc_build_title_locked
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, _gTitleLast@PAGE
	ldr	x8, [x9, _gTitleLast@PAGEOFF]
	str	x0, [x9, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	adrp	x8, _gLastTitleChange@PAGE
	str	d9, [x8, _gLastTitleChange@PAGEOFF]
LBB5_30:
Lloh34:
	adrp	x0, _gRenderLock@PAGE
Lloh35:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	ldrb	w8, [x22, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB5_385
; %bb.31:
	ldr	x19, [sp, #176]                 ; 8-byte Folded Reload
	cbz	w21, LBB5_33
; %bb.32:
	mov.16b	v0, v8
	mov	w0, #0                          ; =0x0
	bl	_sc_update_display_link_rate
LBB5_33:
	cbz	x19, LBB5_14
; %bb.34:
	bl	_CACurrentMediaTime
	str	d0, [sp, #96]                   ; 8-byte Folded Spill
Lloh36:
	adrp	x0, _gExecLock@PAGE
Lloh37:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbz	w0, LBB5_36
; %bb.35:
	mov	w19, #0                         ; =0x0
	b	LBB5_381
LBB5_36:
	ldrb	w8, [x22, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB5_42
; %bb.37:
	mov	x0, x19
	bl	_objc_retain
	mov	w19, #0                         ; =0x0
	ldrb	w8, [x22, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB5_379
; %bb.38:
Lloh38:
	adrp	x8, _gSlotCtx@PAGE
Lloh39:
	ldr	x8, [x8, _gSlotCtx@PAGEOFF]
	cbz	x8, LBB5_379
; %bb.39:
Lloh40:
	adrp	x8, _gSlotIndex@PAGE
Lloh41:
	ldr	w8, [x8, _gSlotIndex@PAGEOFF]
	add	w8, w8, #1
	mov	w9, #43691                      ; =0xaaab
	movk	w9, #43690, lsl #16
	umull	x9, w8, w9
	lsr	x9, x9, #33
	add	w9, w9, w9, lsl #1
	sub	w9, w8, w9
Lloh42:
	adrp	x8, _gSlotCtx@PAGE
Lloh43:
	add	x8, x8, _gSlotCtx@PAGEOFF
	ldr	x22, [x8, w9, uxtw #3]
	cbz	x22, LBB5_43
; %bb.40:
	str	x9, [sp, #64]                   ; 8-byte Folded Spill
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh45:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh46:
	adrp	x2, l__unnamed_cfstring_.139@PAGE
Lloh47:
	add	x2, x2, l__unnamed_cfstring_.139@PAGEOFF
	ldr	x21, [sp, #176]                 ; 8-byte Folded Reload
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	fcvtzs	w20, d0
	mov	x0, x19
	bl	_objc_release
	cmp	w20, #90
	ccmp	w20, #0, #4, ne
	mov	w8, #180                        ; =0xb4
	ccmp	w20, w8, #4, ne
	mov	w8, #270                        ; =0x10e
	ccmp	w20, w8, #4, ne
	csel	w20, w20, wzr, eq
Lloh48:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh49:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh50:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh51:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB5_44
; %bb.41:
Lloh52:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh53:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
	b	LBB5_45
LBB5_42:
	mov	w19, #0                         ; =0x0
	b	LBB5_380
LBB5_43:
	mov	w19, #0                         ; =0x0
	b	LBB5_379
LBB5_44:
Lloh54:
	adrp	x8, ___NSArray0__struct@GOTPAGE
Lloh55:
	ldr	x8, [x8, ___NSArray0__struct@GOTPAGEOFF]
	str	x8, [sp, #248]                  ; 8-byte Folded Spill
LBB5_45:
	mov	x0, x19
	bl	_objc_release
	adrp	x21, _gBufW@PAGE
	ldr	w19, [x21, _gBufW@PAGEOFF]
	adrp	x24, _gBufH@PAGE
	ldr	w8, [x24, _gBufH@PAGEOFF]
	scvtf	d8, w8
	mov	x0, x22
	bl	_CGContextSaveGState
	ldr	w8, [x21, _gBufW@PAGEOFF]
	scvtf	d2, w8
	ldr	w8, [x24, _gBufH@PAGEOFF]
	scvtf	d3, w8
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x22
	bl	_CGContextClearRect
	mov	x0, x22
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetShouldAntialias
	mov	x0, x22
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetAllowsAntialiasing
	mov	x0, x22
	mov	w1, #0                          ; =0x0
	bl	_CGContextSetLineCap
	mov	x0, x22
	mov	w1, #0                          ; =0x0
	bl	_CGContextSetLineJoin
	movi.2d	v0, #0000000000000000
	mov	x0, x22
	mov.16b	v1, v8
	bl	_CGContextTranslateCTM
	fmov	d0, #1.00000000
	fmov	d1, #-1.00000000
	mov	x0, x22
	bl	_CGContextScaleCTM
	cmp	w20, #270
	b.eq	LBB5_50
; %bb.46:
	scvtf	d0, w19
	cmp	w20, #180
	b.eq	LBB5_49
; %bb.47:
	cmp	w20, #90
	b.ne	LBB5_52
; %bb.48:
	movi.2d	v1, #0000000000000000
	mov	x0, x22
	bl	_CGContextTranslateCTM
Lloh56:
	adrp	x8, lCPI5_6@PAGE
Lloh57:
	ldr	d0, [x8, lCPI5_6@PAGEOFF]
	b	LBB5_51
LBB5_49:
	mov	x0, x22
	mov.16b	v1, v8
	bl	_CGContextTranslateCTM
Lloh58:
	adrp	x8, lCPI5_4@PAGE
Lloh59:
	ldr	d0, [x8, lCPI5_4@PAGEOFF]
	b	LBB5_51
LBB5_50:
	movi.2d	v0, #0000000000000000
	mov	x0, x22
	mov.16b	v1, v8
	bl	_CGContextTranslateCTM
Lloh60:
	adrp	x8, lCPI5_5@PAGE
Lloh61:
	ldr	d0, [x8, lCPI5_5@PAGEOFF]
LBB5_51:
	mov	x0, x22
	bl	_CGContextRotateCTM
LBB5_52:
	stp	x23, x22, [sp, #312]            ; 16-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #368]
	stp	q0, q0, [sp, #336]
	ldr	x19, [sp, #248]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.492@PAGE
Lloh63:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.492@PAGEOFF]
Ltmp0:
	add	x2, sp, #336
	add	x3, sp, #464
	mov	x0, x19
	str	x1, [sp, #88]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp1:
; %bb.53:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	cbz	x8, LBB5_364
; %bb.54:
Lloh64:
	adrp	x8, _kCTFontAttributeName@GOTPAGE
Lloh65:
	ldr	x8, [x8, _kCTFontAttributeName@GOTPAGEOFF]
Lloh66:
	adrp	x9, _kCTForegroundColorAttributeName@GOTPAGE
Lloh67:
	ldr	x9, [x9, _kCTForegroundColorAttributeName@GOTPAGEOFF]
Lloh68:
	adrp	x10, _kCTStrokeWidthAttributeName@GOTPAGE
Lloh69:
	ldr	x10, [x10, _kCTStrokeWidthAttributeName@GOTPAGEOFF]
	ldr	x11, [sp, #352]
	ldr	x11, [x11]
	str	x11, [sp, #288]                 ; 8-byte Folded Spill
Lloh70:
	ldr	x11, [x8]
Lloh71:
	ldr	x8, [x9]
	stp	x8, x11, [sp, #232]             ; 16-byte Folded Spill
Lloh72:
	ldr	x8, [x10]
	str	x8, [sp, #144]                  ; 8-byte Folded Spill
Lloh73:
	adrp	x8, lCPI5_10@PAGE
Lloh74:
	ldr	d0, [x8, lCPI5_10@PAGEOFF]
	str	d0, [sp, #128]                  ; 8-byte Folded Spill
Lloh75:
	adrp	x8, lCPI5_11@PAGE
Lloh76:
	ldr	d0, [x8, lCPI5_11@PAGEOFF]
	str	d0, [sp, #120]                  ; 8-byte Folded Spill
Lloh77:
	adrp	x8, lCPI5_12@PAGE
Lloh78:
	ldr	d0, [x8, lCPI5_12@PAGEOFF]
	str	d0, [sp, #72]                   ; 8-byte Folded Spill
Lloh79:
	adrp	x8, lCPI5_13@PAGE
Lloh80:
	ldr	d0, [x8, lCPI5_13@PAGEOFF]
	str	d0, [sp, #264]                  ; 8-byte Folded Spill
Lloh81:
	adrp	x8, lCPI5_9@PAGE
Lloh82:
	ldr	d0, [x8, lCPI5_9@PAGEOFF]
	str	d0, [sp, #80]                   ; 8-byte Folded Spill
LBB5_55:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_56 Depth 2
                                        ;       Child Loop BB5_297 Depth 3
                                        ;       Child Loop BB5_198 Depth 3
	mov	x28, #0                         ; =0x0
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh84:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	str	x8, [sp, #280]                  ; 8-byte Folded Spill
Lloh85:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.536@PAGE
Lloh86:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.536@PAGEOFF]
	str	x8, [sp, #136]                  ; 8-byte Folded Spill
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh88:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.531@PAGE
Lloh90:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.531@PAGEOFF]
	str	x8, [sp, #200]                  ; 8-byte Folded Spill
Lloh91:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh92:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Lloh93:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh94:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	stp	x8, x9, [sp, #152]              ; 16-byte Folded Spill
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh96:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
	stp	x8, x10, [sp, #104]             ; 16-byte Folded Spill
LBB5_56:                                ;   Parent Loop BB5_55 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB5_297 Depth 3
                                        ;       Child Loop BB5_198 Depth 3
	ldr	x8, [sp, #352]
	ldr	x8, [x8]
	ldr	x9, [sp, #288]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB5_58
; %bb.57:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp2:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp3:
LBB5_58:                                ;   in Loop: Header=BB5_56 Depth=2
	ldr	x8, [sp, #344]
	ldr	x27, [x8, x28, lsl #3]
	mov	x0, x27
	bl	_objc_retain
Lloh97:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh98:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Ltmp4:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp5:
; %bb.59:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp6:
	mov	x0, x27
	bl	_objc_opt_isKindOfClass
Ltmp7:
; %bb.60:                               ;   in Loop: Header=BB5_56 Depth=2
	tbz	w0, #0, LBB5_248
; %bb.61:                               ;   in Loop: Header=BB5_56 Depth=2
	mov	x0, x27
	bl	_objc_retain
Ltmp8:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh99:
	adrp	x2, l__unnamed_cfstring_.499@PAGE
Lloh100:
	add	x2, x2, l__unnamed_cfstring_.499@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp9:
; %bb.62:                               ;   in Loop: Header=BB5_56 Depth=2
Lloh101:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh102:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp10:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp11:
; %bb.63:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp12:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp13:
; %bb.64:                               ;   in Loop: Header=BB5_56 Depth=2
	tbz	w0, #0, LBB5_246
; %bb.65:                               ;   in Loop: Header=BB5_56 Depth=2
	ldr	x19, [sp, #328]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Ltmp14:
	mov	x0, x19
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh103:
	adrp	x2, l__unnamed_cfstring_.502@PAGE
Lloh104:
	add	x2, x2, l__unnamed_cfstring_.502@PAGEOFF
	bl	_objc_msgSend
Ltmp15:
; %bb.66:                               ;   in Loop: Header=BB5_56 Depth=2
	cbz	w0, LBB5_74
; %bb.67:                               ;   in Loop: Header=BB5_56 Depth=2
	mov	x0, x27
	bl	_objc_retain
Ltmp315:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh105:
	adrp	x2, l__unnamed_cfstring_.569@PAGE
Lloh106:
	add	x2, x2, l__unnamed_cfstring_.569@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp316:
; %bb.68:                               ;   in Loop: Header=BB5_56 Depth=2
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	cbz	x8, LBB5_110
; %bb.69:                               ;   in Loop: Header=BB5_56 Depth=2
Lloh107:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh108:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp317:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp318:
; %bb.70:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp319:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp320:
; %bb.71:                               ;   in Loop: Header=BB5_56 Depth=2
	ldr	x19, [sp, #304]                 ; 8-byte Folded Reload
	tbnz	w0, #0, LBB5_111
; %bb.72:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp321:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp322:
; %bb.73:                               ;   in Loop: Header=BB5_56 Depth=2
	mov	x19, x0
	b	LBB5_112
LBB5_74:                                ;   in Loop: Header=BB5_56 Depth=2
Ltmp16:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh109:
	adrp	x2, l__unnamed_cfstring_.505@PAGE
Lloh110:
	add	x2, x2, l__unnamed_cfstring_.505@PAGEOFF
	bl	_objc_msgSend
Ltmp17:
; %bb.75:                               ;   in Loop: Header=BB5_56 Depth=2
	cbz	w0, LBB5_101
; %bb.76:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp265:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh111:
	adrp	x2, l__unnamed_cfstring_.508@PAGE
Lloh112:
	add	x2, x2, l__unnamed_cfstring_.508@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp266:
; %bb.77:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp267:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp268:
; %bb.78:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp269:
	mov.16b	v8, v0
	mov	x0, x19
	bl	_objc_release
Ltmp270:
; %bb.79:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp271:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh113:
	adrp	x2, l__unnamed_cfstring_.511@PAGE
Lloh114:
	add	x2, x2, l__unnamed_cfstring_.511@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp272:
; %bb.80:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp273:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp274:
; %bb.81:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp275:
	mov.16b	v10, v0
	mov	x0, x19
	bl	_objc_release
Ltmp276:
; %bb.82:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp277:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh115:
	adrp	x2, l__unnamed_cfstring_.514@PAGE
Lloh116:
	add	x2, x2, l__unnamed_cfstring_.514@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp278:
; %bb.83:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp279:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp280:
; %bb.84:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp281:
	mov	x0, x19
	bl	_objc_release
Ltmp282:
; %bb.85:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp283:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh117:
	adrp	x2, l__unnamed_cfstring_.517@PAGE
Lloh118:
	add	x2, x2, l__unnamed_cfstring_.517@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp284:
; %bb.86:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp285:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp286:
; %bb.87:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp287:
	mov.16b	v9, v0
	mov	x0, x19
	bl	_objc_release
Ltmp288:
; %bb.88:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp289:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh119:
	adrp	x2, l__unnamed_cfstring_.520@PAGE
Lloh120:
	add	x2, x2, l__unnamed_cfstring_.520@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp290:
; %bb.89:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp291:
	mov	x19, x0
	bl	_sc_parse_color
Ltmp292:
; %bb.90:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp293:
	mov.16b	v11, v0
	mov.16b	v13, v1
	mov.16b	v14, v2
	mov.16b	v15, v3
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh121:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh122:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp294:
; %bb.91:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp295:
	mov	x20, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp296:
; %bb.92:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp297:
	mov.16b	v12, v0
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v11
	mov.16b	v1, v13
	mov.16b	v2, v14
	mov.16b	v3, v15
	bl	_CGContextSetRGBStrokeColor
Ltmp298:
; %bb.93:                               ;   in Loop: Header=BB5_56 Depth=2
	fcmp	d12, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d12, d0, gt
Ltmp299:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextSetLineWidth
Ltmp300:
; %bb.94:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp301:
	mov	x0, x20
	bl	_objc_release
Ltmp302:
; %bb.95:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp303:
	mov	x0, x19
	bl	_objc_release
Ltmp304:
; %bb.96:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp305:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_sc_apply_dash
Ltmp306:
; %bb.97:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp307:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v10
	bl	_CGContextMoveToPoint
Ltmp308:
LBB5_98:                                ;   in Loop: Header=BB5_56 Depth=2
Ltmp309:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #304]                  ; 8-byte Folded Reload
	mov.16b	v1, v9
	bl	_CGContextAddLineToPoint
Ltmp310:
LBB5_99:                                ;   in Loop: Header=BB5_56 Depth=2
Ltmp311:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextStrokePath
Ltmp312:
LBB5_100:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp313:
	movi.2d	v0, #0000000000000000
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	bl	_CGContextSetLineDash
Ltmp314:
	b	LBB5_245
LBB5_101:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp18:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh123:
	adrp	x2, l__unnamed_cfstring_.526@PAGE
Lloh124:
	add	x2, x2, l__unnamed_cfstring_.526@PAGEOFF
	bl	_objc_msgSend
Ltmp19:
; %bb.102:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	w0, LBB5_139
; %bb.103:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp196:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh125:
	adrp	x2, l__unnamed_cfstring_.529@PAGE
Lloh126:
	add	x2, x2, l__unnamed_cfstring_.529@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp197:
; %bb.104:                              ;   in Loop: Header=BB5_56 Depth=2
Lloh127:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh128:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
Ltmp198:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp199:
; %bb.105:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp200:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp201:
; %bb.106:                              ;   in Loop: Header=BB5_56 Depth=2
	tbz	w0, #0, LBB5_109
; %bb.107:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp202:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp203:
; %bb.108:                              ;   in Loop: Header=BB5_56 Depth=2
	cmp	x0, #4
	b.hs	LBB5_285
LBB5_109:                               ;   in Loop: Header=BB5_56 Depth=2
	ldr	x19, [sp, #304]                 ; 8-byte Folded Reload
	b	LBB5_244
LBB5_110:                               ;   in Loop: Header=BB5_56 Depth=2
Lloh129:
	adrp	x19, l__unnamed_cfstring_.51@PAGE
Lloh130:
	add	x19, x19, l__unnamed_cfstring_.51@PAGEOFF
LBB5_111:                               ;   in Loop: Header=BB5_56 Depth=2
	mov	x0, x19
	bl	_objc_retain
LBB5_112:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp323:
	str	x19, [sp, #208]                 ; 8-byte Folded Spill
	mov	x0, x19
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp324:
; %bb.113:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	x0, LBB5_241
; %bb.114:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp325:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh131:
	adrp	x2, l__unnamed_cfstring_.574@PAGE
Lloh132:
	add	x2, x2, l__unnamed_cfstring_.574@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp326:
; %bb.115:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp327:
	mov	x19, x0
	fmov	d0, #11.00000000
	bl	_sc_num
Ltmp328:
; %bb.116:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp329:
	mov.16b	v8, v0
	mov	x0, x19
	bl	_objc_release
Ltmp330:
; %bb.117:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x8, #4643211215818981376        ; =0x4070000000000000
	fmov	d0, x8
	fcmp	d8, d0
	fmov	d0, #1.00000000
	fccmp	d8, d0, #8, ls
	fmov	d0, #11.00000000
	fcsel	d13, d8, d0, ge
Ltmp331:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh133:
	adrp	x2, l__unnamed_cfstring_.577@PAGE
Lloh134:
	add	x2, x2, l__unnamed_cfstring_.577@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp332:
; %bb.118:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp333:
	mov	x19, x0
	ldr	d0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_sc_num
Ltmp334:
; %bb.119:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp335:
	mov.16b	v15, v0
	mov	x0, x19
	bl	_objc_release
Ltmp336:
; %bb.120:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp337:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh135:
	adrp	x2, l__unnamed_cfstring_.580@PAGE
Lloh136:
	add	x2, x2, l__unnamed_cfstring_.580@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp338:
; %bb.121:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x19, x0
Lloh137:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
Lloh138:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp339:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp340:
; %bb.122:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp341:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp342:
; %bb.123:                              ;   in Loop: Header=BB5_56 Depth=2
	tbz	w0, #0, LBB5_128
; %bb.124:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp343:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh139:
	adrp	x2, l__unnamed_cfstring_.580@PAGE
Lloh140:
	add	x2, x2, l__unnamed_cfstring_.580@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp344:
; %bb.125:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp345:
	mov	x20, x0
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp346:
; %bb.126:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp347:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
Ltmp348:
; %bb.127:                              ;   in Loop: Header=BB5_56 Depth=2
	eor	w23, w21, #0x1
	b	LBB5_129
LBB5_128:                               ;   in Loop: Header=BB5_56 Depth=2
	mov	w23, #1                         ; =0x1
LBB5_129:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp349:
	mov	x0, x19
	bl	_objc_release
Ltmp350:
; %bb.130:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp351:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh141:
	adrp	x2, l__unnamed_cfstring_.583@PAGE
Lloh142:
	add	x2, x2, l__unnamed_cfstring_.583@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp352:
; %bb.131:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x20, x0
	cbz	x0, LBB5_166
; %bb.132:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp353:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh143:
	adrp	x2, l__unnamed_cfstring_.583@PAGE
Lloh144:
	add	x2, x2, l__unnamed_cfstring_.583@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp354:
; %bb.133:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x21, x0
Lloh145:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
Lloh146:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp355:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp356:
; %bb.134:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp357:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp358:
; %bb.135:                              ;   in Loop: Header=BB5_56 Depth=2
	tbz	w0, #0, LBB5_167
; %bb.136:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp359:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh147:
	adrp	x2, l__unnamed_cfstring_.583@PAGE
Lloh148:
	add	x2, x2, l__unnamed_cfstring_.583@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp360:
; %bb.137:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp361:
	mov	x22, x0
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	str	w0, [sp, #272]                  ; 4-byte Folded Spill
Ltmp362:
; %bb.138:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp363:
	mov	x0, x22
	bl	_objc_release
Ltmp364:
	b	LBB5_168
LBB5_139:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp20:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh149:
	adrp	x2, l__unnamed_cfstring_.539@PAGE
Lloh150:
	add	x2, x2, l__unnamed_cfstring_.539@PAGEOFF
	bl	_objc_msgSend
Ltmp21:
; %bb.140:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	w0, LBB5_250
; %bb.141:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp134:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh151:
	adrp	x2, l__unnamed_cfstring_.542@PAGE
Lloh152:
	add	x2, x2, l__unnamed_cfstring_.542@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp135:
; %bb.142:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp136:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp137:
; %bb.143:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp138:
	mov.16b	v8, v0
	mov	x0, x19
	bl	_objc_release
Ltmp139:
; %bb.144:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp140:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh153:
	adrp	x2, l__unnamed_cfstring_.545@PAGE
Lloh154:
	add	x2, x2, l__unnamed_cfstring_.545@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp141:
; %bb.145:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp142:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp143:
; %bb.146:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp144:
	mov.16b	v13, v0
	mov	x0, x19
	bl	_objc_release
Ltmp145:
; %bb.147:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp146:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh155:
	adrp	x2, l__unnamed_cfstring_.548@PAGE
Lloh156:
	add	x2, x2, l__unnamed_cfstring_.548@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp147:
; %bb.148:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp148:
	mov	x19, x0
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_sc_num
Ltmp149:
; %bb.149:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp150:
	mov.16b	v9, v0
	mov	x0, x19
	bl	_objc_release
Ltmp151:
; %bb.150:                              ;   in Loop: Header=BB5_56 Depth=2
	ldr	d0, [sp, #80]                   ; 8-byte Folded Reload
	fcmp	d9, d0
	fcsel	d14, d0, d9, mi
Ltmp152:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh157:
	adrp	x2, l__unnamed_cfstring_.520@PAGE
Lloh158:
	add	x2, x2, l__unnamed_cfstring_.520@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp153:
; %bb.151:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp154:
	mov	x19, x0
	bl	_sc_parse_color
Ltmp155:
; %bb.152:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp156:
	mov.16b	v12, v0
	mov.16b	v11, v1
	mov.16b	v10, v2
	mov.16b	v9, v3
	mov	x0, x19
	bl	_objc_release
Ltmp157:
; %bb.153:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp158:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh159:
	adrp	x2, l__unnamed_cfstring_.551@PAGE
Lloh160:
	add	x2, x2, l__unnamed_cfstring_.551@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp159:
; %bb.154:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x19, x0
Lloh161:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
Lloh162:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp160:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp161:
; %bb.155:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp162:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp163:
; %bb.156:                              ;   in Loop: Header=BB5_56 Depth=2
	tbz	w0, #0, LBB5_318
; %bb.157:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp170:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh163:
	adrp	x2, l__unnamed_cfstring_.551@PAGE
Lloh164:
	add	x2, x2, l__unnamed_cfstring_.551@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp171:
; %bb.158:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp172:
	mov	x21, x0
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp173:
; %bb.159:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp174:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp175:
; %bb.160:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp176:
	mov	x0, x19
	bl	_objc_release
Ltmp177:
; %bb.161:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp178:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_sc_apply_dash
Ltmp179:
; %bb.162:                              ;   in Loop: Header=BB5_56 Depth=2
	fsub	d0, d8, d14
	fsub	d1, d13, d14
	fadd	d2, d14, d14
Ltmp180:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_CGContextAddEllipseInRect
Ltmp181:
; %bb.163:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	w20, LBB5_321
; %bb.164:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp192:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v12
	mov.16b	v1, v11
	mov.16b	v2, v10
	mov.16b	v3, v9
	bl	_CGContextSetRGBFillColor
Ltmp193:
; %bb.165:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp194:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextFillPath
Ltmp195:
	b	LBB5_100
LBB5_166:                               ;   in Loop: Header=BB5_56 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #272]                  ; 4-byte Folded Spill
	b	LBB5_169
LBB5_167:                               ;   in Loop: Header=BB5_56 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #272]                  ; 4-byte Folded Spill
LBB5_168:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp365:
	mov	x0, x21
	bl	_objc_release
Ltmp366:
LBB5_169:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp367:
	mov	x0, x20
	bl	_objc_release
Ltmp368:
; %bb.170:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp369:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh165:
	adrp	x2, l__unnamed_cfstring_.586@PAGE
Lloh166:
	add	x2, x2, l__unnamed_cfstring_.586@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp370:
; %bb.171:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp371:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp372:
; %bb.172:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp373:
	mov.16b	v12, v0
	mov	x0, x20
	bl	_objc_release
Ltmp374:
; %bb.173:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp375:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh167:
	adrp	x2, l__unnamed_cfstring_.542@PAGE
Lloh168:
	add	x2, x2, l__unnamed_cfstring_.542@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp376:
; %bb.174:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp377:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #224]                  ; 8-byte Folded Spill
Ltmp378:
; %bb.175:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp379:
	mov	x0, x20
	bl	_objc_release
Ltmp380:
; %bb.176:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp381:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh169:
	adrp	x2, l__unnamed_cfstring_.545@PAGE
Lloh170:
	add	x2, x2, l__unnamed_cfstring_.545@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp382:
; %bb.177:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp383:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
Ltmp384:
; %bb.178:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp385:
	mov	x0, x20
	bl	_objc_release
Ltmp386:
; %bb.179:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp387:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh171:
	adrp	x2, l__unnamed_cfstring_.589@PAGE
Lloh172:
	add	x2, x2, l__unnamed_cfstring_.589@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp388:
; %bb.180:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x21, x0
Lloh173:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh174:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp389:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp390:
; %bb.181:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp391:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp392:
; %bb.182:                              ;   in Loop: Header=BB5_56 Depth=2
Lloh175:
	adrp	x8, l__unnamed_cfstring_.592@PAGE
Lloh176:
	add	x8, x8, l__unnamed_cfstring_.592@PAGEOFF
	str	x8, [sp, #256]                  ; 8-byte Folded Spill
	tbz	w0, #0, LBB5_184
; %bb.183:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp393:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh177:
	adrp	x2, l__unnamed_cfstring_.589@PAGE
Lloh178:
	add	x2, x2, l__unnamed_cfstring_.589@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp394:
LBB5_184:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp395:
	mov	x0, x21
	bl	_objc_release
Ltmp396:
; %bb.185:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp397:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh179:
	adrp	x2, l__unnamed_cfstring_.520@PAGE
Lloh180:
	add	x2, x2, l__unnamed_cfstring_.520@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp398:
; %bb.186:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp399:
	mov	x21, x0
	bl	_sc_parse_color
Ltmp400:
; %bb.187:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp401:
	mov.16b	v9, v0
	mov.16b	v11, v1
	mov.16b	v10, v2
	mov.16b	v8, v3
	mov	x0, x21
	bl	_objc_release
Ltmp402:
; %bb.188:                              ;   in Loop: Header=BB5_56 Depth=2
	ldr	d0, [sp, #120]                  ; 8-byte Folded Reload
	fcmp	d15, d0
Lloh181:
	adrp	x8, l_.str.594@PAGE
Lloh182:
	add	x8, x8, l_.str.594@PAGEOFF
Lloh183:
	adrp	x9, l_.str.593@PAGE
Lloh184:
	add	x9, x9, l_.str.593@PAGEOFF
	csel	x8, x9, x8, ge
Lloh185:
	adrp	x9, l_.str.596@PAGE
Lloh186:
	add	x9, x9, l_.str.596@PAGEOFF
Lloh187:
	adrp	x10, l_.str.595@PAGE
Lloh188:
	add	x10, x10, l_.str.595@PAGEOFF
	csel	x9, x10, x9, ge
	cmp	w23, #0
	csel	x1, x9, x8, ne
Ltmp403:
	mov	x0, #0                          ; =0x0
	mov	w2, #256                        ; =0x100
	movk	w2, #2048, lsl #16
	bl	_CFStringCreateWithCString
Ltmp404:
; %bb.189:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x21, x0
	cbz	x0, LBB5_240
; %bb.190:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp405:
	mov	x0, x21
	mov.16b	v0, v13
	mov	x1, #0                          ; =0x0
	bl	_CTFontCreateWithName
Ltmp406:
; %bb.191:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp407:
	mov	x19, x0
	mov	x0, x21
	bl	_CFRelease
Ltmp408:
; %bb.192:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	x19, LBB5_240
; %bb.193:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp409:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_retainAutorelease
Ltmp410:
; %bb.194:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp411:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp412:
; %bb.195:                              ;   in Loop: Header=BB5_56 Depth=2
	cmp	x0, #0
Lloh189:
	adrp	x8, l_.str.480@PAGE
Lloh190:
	add	x8, x8, l_.str.480@PAGEOFF
	csel	x1, x8, x0, eq
Ltmp413:
	mov	x0, #0                          ; =0x0
	mov	w2, #256                        ; =0x100
	movk	w2, #2048, lsl #16
	bl	_CFStringCreateWithCString
Ltmp414:
; %bb.196:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	x0, LBB5_239
; %bb.197:                              ;   in Loop: Header=BB5_56 Depth=2
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
	mov	x23, #0                         ; =0x0
	ldr	d0, [sp, #72]                   ; 8-byte Folded Reload
	fmul	d0, d13, d0
	fmov	d1, #2.00000000
	fmaxnm	d0, d0, d1
	mov	x8, #-4586634745500139520       ; =0xc059000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	fdiv	d0, d0, d13
	str	d0, [sp, #168]                  ; 8-byte Folded Spill
	mov	w8, #1                          ; =0x1
LBB5_198:                               ;   Parent Loop BB5_55 Depth=1
                                        ;     Parent Loop BB5_56 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	w9, [sp, #272]                  ; 4-byte Folded Reload
	ands	w20, w9, w8
	movi.2d	v2, #0000000000000000
	fcsel	d0, d2, d9, ne
	fcsel	d1, d2, d11, ne
	movi.2d	v13, #0000000000000000
	fcsel	d2, d2, d10, ne
	ldr	d3, [sp, #264]                  ; 8-byte Folded Reload
	fcsel	d3, d3, d8, ne
	stp	d0, d1, [x29, #-192]
	stp	d2, d3, [x29, #-176]
Lloh191:
	adrp	x8, _gLocalColorSpace@PAGE
Lloh192:
	ldr	x0, [x8, _gLocalColorSpace@PAGEOFF]
Ltmp415:
	sub	x1, x29, #192
	bl	_CGColorCreate
Ltmp416:
; %bb.199:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x21, x0
	cbz	x0, LBB5_237
; %bb.200:                              ;   in Loop: Header=BB5_198 Depth=3
	ldp	x8, x9, [sp, #232]              ; 16-byte Folded Reload
	stp	x9, x8, [x29, #-224]
	stp	x19, x21, [x29, #-256]
	tbz	w20, #0, LBB5_204
; %bb.201:                              ;   in Loop: Header=BB5_198 Depth=3
	ldr	d0, [sp, #168]                  ; 8-byte Folded Reload
	str	d0, [sp, #456]
Ltmp417:
	add	x2, sp, #456
	mov	x0, #0                          ; =0x0
	mov	w1, #13                         ; =0xd
	bl	_CFNumberCreate
Ltmp418:
; %bb.202:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x25, x0
	cbz	x0, LBB5_205
; %bb.203:                              ;   in Loop: Header=BB5_198 Depth=3
	ldr	x8, [sp, #144]                  ; 8-byte Folded Reload
	stur	x8, [x29, #-208]
	stur	x25, [x29, #-240]
	mov	w3, #3                          ; =0x3
	b	LBB5_206
LBB5_204:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	x25, #0                         ; =0x0
LBB5_205:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	w3, #2                          ; =0x2
LBB5_206:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp419:
	sub	x1, x29, #224
	sub	x2, x29, #256
	mov	x0, #0                          ; =0x0
Lloh193:
	adrp	x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGE
Lloh194:
	ldr	x4, [x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGEOFF]
Lloh195:
	adrp	x5, _kCFTypeDictionaryValueCallBacks@GOTPAGE
Lloh196:
	ldr	x5, [x5, _kCFTypeDictionaryValueCallBacks@GOTPAGEOFF]
	bl	_CFDictionaryCreate
Ltmp420:
; %bb.207:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x24, x0
	cbz	x0, LBB5_214
; %bb.208:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp421:
	mov	x0, #0                          ; =0x0
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x24
	bl	_CFAttributedStringCreate
Ltmp422:
; %bb.209:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x26, x0
	cbz	x0, LBB5_215
; %bb.210:                              ;   in Loop: Header=BB5_198 Depth=3
	cbz	x23, LBB5_212
; %bb.211:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp423:
	mov	x0, x23
	bl	_CFRelease
Ltmp424:
LBB5_212:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp425:
	mov	x0, x26
	bl	_CTLineCreateWithAttributedString
Ltmp426:
; %bb.213:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x22, x0
	mov	x23, x26
	b	LBB5_216
LBB5_214:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	x22, #0                         ; =0x0
	b	LBB5_217
LBB5_215:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	x22, #0                         ; =0x0
LBB5_216:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp427:
	mov	x0, x24
	bl	_CFRelease
Ltmp428:
LBB5_217:                               ;   in Loop: Header=BB5_198 Depth=3
	cbz	x25, LBB5_219
; %bb.218:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp429:
	mov	x0, x25
	bl	_CFRelease
Ltmp430:
LBB5_219:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp431:
	mov	x0, x21
	bl	_CGColorRelease
Ltmp432:
; %bb.220:                              ;   in Loop: Header=BB5_198 Depth=3
	cbz	x22, LBB5_237
; %bb.221:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp433:
	mov	x0, x22
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_CTLineGetTypographicBounds
Ltmp434:
; %bb.222:                              ;   in Loop: Header=BB5_198 Depth=3
	fmov	d1, #0.50000000
	fcmp	d12, d1
	cset	w8, gt
	fcmp	d0, d12
	cset	w9, gt
	fdiv	d1, d12, d0
	tst	w8, w9
	fcsel	d14, d12, d0, ne
	fmov	d0, #1.00000000
	fcsel	d15, d1, d0, ne
Ltmp435:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh197:
	adrp	x2, l__unnamed_cfstring_.599@PAGE
Lloh198:
	add	x2, x2, l__unnamed_cfstring_.599@PAGEOFF
	bl	_objc_msgSend
Ltmp436:
; %bb.223:                              ;   in Loop: Header=BB5_198 Depth=3
	cbz	w0, LBB5_225
; %bb.224:                              ;   in Loop: Header=BB5_198 Depth=3
	fmov	d0, #-0.50000000
	fmul	d14, d14, d0
	b	LBB5_227
LBB5_225:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp437:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh199:
	adrp	x2, l__unnamed_cfstring_.602@PAGE
Lloh200:
	add	x2, x2, l__unnamed_cfstring_.602@PAGEOFF
	bl	_objc_msgSend
Ltmp438:
; %bb.226:                              ;   in Loop: Header=BB5_198 Depth=3
	fneg	d0, d14
	cmp	w0, #0
	fcsel	d14, d0, d13, ne
LBB5_227:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp439:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextSaveGState
Ltmp440:
; %bb.228:                              ;   in Loop: Header=BB5_198 Depth=3
	ldp	d1, d0, [sp, #216]              ; 16-byte Folded Reload
	fadd	d0, d0, d14
Ltmp441:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextTranslateCTM
Ltmp442:
; %bb.229:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp443:
	fmov	d1, #-1.00000000
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	bl	_CGContextScaleCTM
Ltmp444:
; %bb.230:                              ;   in Loop: Header=BB5_198 Depth=3
Lloh201:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh202:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #400]
	ldr	q0, [x8, #32]
	str	q0, [sp, #432]
Ltmp445:
	add	x1, sp, #400
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextSetTextMatrix
Ltmp446:
; %bb.231:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp447:
	mov	x0, x22
	ldr	x1, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CTLineDraw
Ltmp448:
; %bb.232:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp449:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextRestoreGState
Ltmp450:
; %bb.233:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp451:
	mov	x0, x22
	bl	_CFRelease
Ltmp452:
; %bb.234:                              ;   in Loop: Header=BB5_198 Depth=3
	cbz	x23, LBB5_237
; %bb.235:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp453:
	mov	x0, x23
	bl	_CFRelease
Ltmp454:
; %bb.236:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x23, #0                         ; =0x0
LBB5_237:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	w8, #0                          ; =0x0
	tbnz	w20, #0, LBB5_198
; %bb.238:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp456:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_CFRelease
Ltmp457:
LBB5_239:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp458:
	mov	x0, x19
	bl	_CFRelease
Ltmp459:
LBB5_240:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp461:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp462:
LBB5_241:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp463:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp464:
; %bb.242:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x19, x27
LBB5_243:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp465:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp466:
LBB5_244:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp467:
	mov	x0, x19
	bl	_objc_release
Ltmp468:
LBB5_245:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp469:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp470:
LBB5_246:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp471:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp472:
; %bb.247:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp473:
	mov	x0, x27
	bl	_objc_release
Ltmp474:
LBB5_248:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp475:
	mov	x0, x27
	bl	_objc_release
Ltmp476:
LBB5_249:                               ;   in Loop: Header=BB5_56 Depth=2
	add	x28, x28, #1
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	cmp	x28, x8
	b.ne	LBB5_56
	b	LBB5_362
LBB5_250:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp22:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh203:
	adrp	x2, l__unnamed_cfstring_.554@PAGE
Lloh204:
	add	x2, x2, l__unnamed_cfstring_.554@PAGEOFF
	bl	_objc_msgSend
Ltmp23:
; %bb.251:                              ;   in Loop: Header=BB5_56 Depth=2
	tbnz	w0, #0, LBB5_254
; %bb.252:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp24:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh205:
	adrp	x2, l__unnamed_cfstring_.557@PAGE
Lloh206:
	add	x2, x2, l__unnamed_cfstring_.557@PAGEOFF
	bl	_objc_msgSend
Ltmp25:
; %bb.253:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	w0, LBB5_245
LBB5_254:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp26:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh207:
	adrp	x2, l__unnamed_cfstring_.542@PAGE
Lloh208:
	add	x2, x2, l__unnamed_cfstring_.542@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp27:
; %bb.255:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp28:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp29:
; %bb.256:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp30:
	mov	x0, x19
	bl	_objc_release
Ltmp31:
; %bb.257:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp32:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh209:
	adrp	x2, l__unnamed_cfstring_.545@PAGE
Lloh210:
	add	x2, x2, l__unnamed_cfstring_.545@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.258:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp34:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp35:
; %bb.259:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp36:
	mov	x0, x19
	bl	_objc_release
Ltmp37:
; %bb.260:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp38:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh211:
	adrp	x2, l__unnamed_cfstring_.560@PAGE
Lloh212:
	add	x2, x2, l__unnamed_cfstring_.560@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp39:
; %bb.261:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp40:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp41:
; %bb.262:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp42:
	mov.16b	v9, v0
	mov	x0, x19
	bl	_objc_release
Ltmp43:
; %bb.263:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp44:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh213:
	adrp	x2, l__unnamed_cfstring_.563@PAGE
Lloh214:
	add	x2, x2, l__unnamed_cfstring_.563@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp45:
; %bb.264:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp46:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp47:
; %bb.265:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp48:
	mov.16b	v8, v0
	mov	x0, x19
	bl	_objc_release
Ltmp49:
; %bb.266:                              ;   in Loop: Header=BB5_56 Depth=2
	fcmp	d9, #0.0
	b.ls	LBB5_245
; %bb.267:                              ;   in Loop: Header=BB5_56 Depth=2
	fcmp	d8, #0.0
	b.ls	LBB5_245
; %bb.268:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp50:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh215:
	adrp	x2, l__unnamed_cfstring_.520@PAGE
Lloh216:
	add	x2, x2, l__unnamed_cfstring_.520@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp51:
; %bb.269:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp52:
	mov	x19, x0
	bl	_sc_parse_color
Ltmp53:
; %bb.270:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp54:
	mov.16b	v15, v0
	mov.16b	v14, v1
	mov.16b	v11, v2
	mov.16b	v10, v3
	mov	x0, x19
	bl	_objc_release
Ltmp55:
; %bb.271:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp56:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
Lloh217:
	adrp	x2, l__unnamed_cfstring_.554@PAGE
Lloh218:
	add	x2, x2, l__unnamed_cfstring_.554@PAGEOFF
	bl	_objc_msgSend
Ltmp57:
; %bb.272:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	w0, LBB5_326
; %bb.273:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp98:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh219:
	adrp	x2, l__unnamed_cfstring_.551@PAGE
Lloh220:
	add	x2, x2, l__unnamed_cfstring_.551@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp99:
; %bb.274:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x19, x0
Lloh221:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
Lloh222:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp100:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp101:
; %bb.275:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp102:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp103:
; %bb.276:                              ;   in Loop: Header=BB5_56 Depth=2
	tbz	w0, #0, LBB5_349
; %bb.277:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp108:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh223:
	adrp	x2, l__unnamed_cfstring_.551@PAGE
Lloh224:
	add	x2, x2, l__unnamed_cfstring_.551@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp109:
; %bb.278:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp110:
	mov	x21, x0
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp111:
; %bb.279:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp112:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp113:
; %bb.280:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp114:
	mov	x0, x19
	bl	_objc_release
Ltmp115:
; %bb.281:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp116:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_sc_apply_dash
Ltmp117:
; %bb.282:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	w20, LBB5_351
; %bb.283:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp130:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	mov.16b	v1, v14
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_CGContextSetRGBFillColor
Ltmp131:
; %bb.284:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp132:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_CGContextFillRect
Ltmp133:
	b	LBB5_100
LBB5_285:                               ;   in Loop: Header=BB5_56 Depth=2
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_retain
Ltmp204:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh225:
	adrp	x2, l__unnamed_cfstring_.520@PAGE
Lloh226:
	add	x2, x2, l__unnamed_cfstring_.520@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp205:
; %bb.286:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp206:
	mov	x19, x0
	bl	_sc_parse_color
Ltmp207:
; %bb.287:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp208:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh227:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh228:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp209:
; %bb.288:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp210:
	mov	x20, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp211:
; %bb.289:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp212:
	mov.16b	v12, v0
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_CGContextSetRGBStrokeColor
Ltmp213:
; %bb.290:                              ;   in Loop: Header=BB5_56 Depth=2
	fcmp	d12, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d12, d0, gt
Ltmp214:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextSetLineWidth
Ltmp215:
; %bb.291:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp216:
	mov	x0, x20
	bl	_objc_release
Ltmp217:
; %bb.292:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp218:
	mov	x0, x19
	bl	_objc_release
Ltmp219:
; %bb.293:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp220:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_sc_apply_dash
Ltmp221:
; %bb.294:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp222:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp223:
; %bb.295:                              ;   in Loop: Header=BB5_56 Depth=2
	cmp	x0, #2
	b.lo	LBB5_348
; %bb.296:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	w21, #0                         ; =0x0
	mov	x19, #0                         ; =0x0
LBB5_297:                               ;   Parent Loop BB5_55 Depth=1
                                        ;     Parent Loop BB5_56 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
Ltmp224:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp225:
; %bb.298:                              ;   in Loop: Header=BB5_297 Depth=3
Ltmp226:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp227:
; %bb.299:                              ;   in Loop: Header=BB5_297 Depth=3
Ltmp228:
	mov.16b	v8, v0
	mov	x0, x20
	bl	_objc_release
Ltmp229:
; %bb.300:                              ;   in Loop: Header=BB5_297 Depth=3
	add	x19, x19, #1
Ltmp230:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp231:
; %bb.301:                              ;   in Loop: Header=BB5_297 Depth=3
Ltmp232:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp233:
; %bb.302:                              ;   in Loop: Header=BB5_297 Depth=3
Ltmp234:
	mov.16b	v9, v0
	mov	x0, x20
	bl	_objc_release
Ltmp235:
; %bb.303:                              ;   in Loop: Header=BB5_297 Depth=3
	tbz	w21, #0, LBB5_305
; %bb.304:                              ;   in Loop: Header=BB5_297 Depth=3
Ltmp238:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_CGContextAddLineToPoint
Ltmp239:
	b	LBB5_306
LBB5_305:                               ;   in Loop: Header=BB5_297 Depth=3
Ltmp236:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_CGContextMoveToPoint
Ltmp237:
LBB5_306:                               ;   in Loop: Header=BB5_297 Depth=3
Ltmp240:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp241:
; %bb.307:                              ;   in Loop: Header=BB5_297 Depth=3
	add	x8, x19, #2
	add	x19, x19, #1
	mov	w21, #1                         ; =0x1
	cmp	x8, x0
	b.lo	LBB5_297
; %bb.308:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp243:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh229:
	adrp	x2, l__unnamed_cfstring_.534@PAGE
Lloh230:
	add	x2, x2, l__unnamed_cfstring_.534@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.309:                              ;   in Loop: Header=BB5_56 Depth=2
	mov	x19, x0
Lloh231:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
Lloh232:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp245:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp246:
; %bb.310:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp247:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp248:
; %bb.311:                              ;   in Loop: Header=BB5_56 Depth=2
	tbz	w0, #0, LBB5_346
; %bb.312:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp251:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh233:
	adrp	x2, l__unnamed_cfstring_.534@PAGE
Lloh234:
	add	x2, x2, l__unnamed_cfstring_.534@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp252:
; %bb.313:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp253:
	mov	x21, x0
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp254:
; %bb.314:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp255:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp256:
; %bb.315:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp257:
	mov	x0, x19
	bl	_objc_release
Ltmp258:
; %bb.316:                              ;   in Loop: Header=BB5_56 Depth=2
	cbz	w20, LBB5_347
; %bb.317:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp259:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextClosePath
Ltmp260:
	b	LBB5_347
LBB5_318:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp164:
	mov	x0, x19
	bl	_objc_release
Ltmp165:
; %bb.319:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp166:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_sc_apply_dash
Ltmp167:
; %bb.320:                              ;   in Loop: Header=BB5_56 Depth=2
	fsub	d0, d8, d14
	fsub	d1, d13, d14
	fadd	d2, d14, d14
Ltmp168:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v3, v2
	bl	_CGContextAddEllipseInRect
Ltmp169:
LBB5_321:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp182:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh235:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh236:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp183:
; %bb.322:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp184:
	mov	x19, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp185:
; %bb.323:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp186:
	mov.16b	v8, v0
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v12
	mov.16b	v1, v11
	mov.16b	v2, v10
	mov.16b	v3, v9
	bl	_CGContextSetRGBStrokeColor
Ltmp187:
; %bb.324:                              ;   in Loop: Header=BB5_56 Depth=2
	fcmp	d8, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d8, d0, gt
Ltmp188:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextSetLineWidth
Ltmp189:
; %bb.325:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp190:
	mov	x0, x19
	bl	_objc_release
Ltmp191:
	b	LBB5_99
LBB5_326:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp58:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh237:
	adrp	x2, l__unnamed_cfstring_.566@PAGE
Lloh238:
	add	x2, x2, l__unnamed_cfstring_.566@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp59:
; %bb.327:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp60:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp61:
; %bb.328:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp62:
	mov.16b	v12, v0
	mov	x0, x19
	bl	_objc_release
Ltmp63:
; %bb.329:                              ;   in Loop: Header=BB5_56 Depth=2
Lloh239:
	adrp	x8, lCPI5_7@PAGE
Lloh240:
	ldr	d0, [x8, lCPI5_7@PAGEOFF]
	fmul	d0, d9, d0
Lloh241:
	adrp	x8, lCPI5_8@PAGE
Lloh242:
	ldr	d1, [x8, lCPI5_8@PAGEOFF]
	fmul	d1, d8, d1
	fminnm	d0, d0, d1
	fcmp	d12, #0.0
	fcsel	d0, d12, d0, gt
	fmov	d1, #3.00000000
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
	fminnm	d1, d9, d8
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fcmp	d0, d1
	fcsel	d13, d1, d0, gt
Ltmp64:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh243:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh244:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp65:
; %bb.330:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp66:
	mov	x19, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp67:
; %bb.331:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp68:
	mov.16b	v12, v0
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	mov.16b	v1, v14
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_CGContextSetRGBStrokeColor
Ltmp69:
; %bb.332:                              ;   in Loop: Header=BB5_56 Depth=2
	fcmp	d12, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d12, d0, gt
Ltmp70:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextSetLineWidth
Ltmp71:
; %bb.333:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp72:
	mov	x0, x19
	bl	_objc_release
Ltmp73:
; %bb.334:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp74:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_sc_apply_dash
Ltmp75:
; %bb.335:                              ;   in Loop: Header=BB5_56 Depth=2
	ldr	d0, [sp, #272]                  ; 8-byte Folded Reload
	fadd	d11, d0, d13
Ltmp76:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #304]                  ; 8-byte Folded Reload
	mov.16b	v1, v11
	bl	_CGContextMoveToPoint
Ltmp77:
; %bb.336:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp78:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_CGContextAddLineToPoint
Ltmp79:
; %bb.337:                              ;   in Loop: Header=BB5_56 Depth=2
	ldr	d0, [sp, #304]                  ; 8-byte Folded Reload
	fadd	d10, d0, d13
Ltmp80:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	ldr	d1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_CGContextAddLineToPoint
Ltmp81:
; %bb.338:                              ;   in Loop: Header=BB5_56 Depth=2
	ldr	d0, [sp, #304]                  ; 8-byte Folded Reload
	fadd	d15, d0, d9
	fsub	d14, d15, d13
Ltmp82:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v14
	ldr	d1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_CGContextMoveToPoint
Ltmp83:
; %bb.339:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp84:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	ldr	d1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_CGContextAddLineToPoint
Ltmp85:
; %bb.340:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp86:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	mov.16b	v1, v11
	bl	_CGContextAddLineToPoint
Ltmp87:
; %bb.341:                              ;   in Loop: Header=BB5_56 Depth=2
	ldr	d0, [sp, #272]                  ; 8-byte Folded Reload
	fadd	d8, d0, d8
	fsub	d9, d8, d13
Ltmp88:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	mov.16b	v1, v9
	bl	_CGContextMoveToPoint
Ltmp89:
; %bb.342:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp90:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp91:
; %bb.343:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp92:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v14
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp93:
; %bb.344:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp94:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v10
	mov.16b	v1, v8
	bl	_CGContextMoveToPoint
Ltmp95:
; %bb.345:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp96:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #304]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp97:
	b	LBB5_98
LBB5_346:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp249:
	mov	x0, x19
	bl	_objc_release
Ltmp250:
LBB5_347:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp261:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextStrokePath
Ltmp262:
LBB5_348:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp263:
	movi.2d	v0, #0000000000000000
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	bl	_CGContextSetLineDash
Ltmp264:
	ldr	x19, [sp, #304]                 ; 8-byte Folded Reload
	b	LBB5_243
LBB5_349:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp104:
	mov	x0, x19
	bl	_objc_release
Ltmp105:
; %bb.350:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp106:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_sc_apply_dash
Ltmp107:
LBB5_351:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp118:
	mov	x0, x27
	ldr	x1, [sp, #312]                  ; 8-byte Folded Reload
Lloh245:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh246:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp119:
; %bb.352:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp120:
	mov	x19, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp121:
; %bb.353:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp122:
	mov.16b	v12, v0
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	mov.16b	v0, v15
	mov.16b	v1, v14
	mov.16b	v2, v11
	mov.16b	v3, v10
	bl	_CGContextSetRGBStrokeColor
Ltmp123:
; %bb.354:                              ;   in Loop: Header=BB5_56 Depth=2
	fcmp	d12, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d12, d0, gt
Ltmp124:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextSetLineWidth
Ltmp125:
; %bb.355:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp126:
	mov	x0, x19
	bl	_objc_release
Ltmp127:
; %bb.356:                              ;   in Loop: Header=BB5_56 Depth=2
Ltmp128:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #304]                  ; 8-byte Folded Reload
	ldr	d1, [sp, #272]                  ; 8-byte Folded Reload
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_CGContextStrokeRect
Ltmp129:
	b	LBB5_100
LBB5_357:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp242:
	b	LBB5_360
LBB5_358:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp455:
	b	LBB5_360
LBB5_359:                               ;   in Loop: Header=BB5_56 Depth=2
Ltmp460:
LBB5_360:                               ;   in Loop: Header=BB5_56 Depth=2
	cmp	w1, #1
	b.ne	LBB5_391
; %bb.361:                              ;   in Loop: Header=BB5_56 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB5_249
LBB5_362:                               ;   in Loop: Header=BB5_55 Depth=1
Ltmp477:
	add	x2, sp, #336
	add	x3, sp, #464
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp478:
; %bb.363:                              ;   in Loop: Header=BB5_55 Depth=1
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	cbnz	x8, LBB5_55
LBB5_364:
Ltmp479:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp480:
; %bb.365:
Ltmp481:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_CGContextRestoreGState
Ltmp482:
; %bb.366:
	mov	w19, #0                         ; =0x0
	ldr	x11, [sp, #64]                  ; 8-byte Folded Reload
Lloh247:
	adrp	x8, _gSlotIndex@PAGE
	str	w11, [x8, _gSlotIndex@PAGEOFF]
	dmb	ish
Lloh248:
	adrp	x8, _gShmRemoteBase@PAGE
Lloh249:
	ldr	x9, [x8, _gShmRemoteBase@PAGEOFF]
	cbz	x9, LBB5_378
; %bb.367:
	adrp	x21, _gLayerRemote@PAGE
	ldr	x8, [x21, _gLayerRemote@PAGEOFF]
	cbz	x8, LBB5_378
; %bb.368:
Lloh250:
	adrp	x8, _gShmColorSpace@PAGE
Lloh251:
	ldr	x8, [x8, _gShmColorSpace@PAGEOFF]
	cbz	x8, LBB5_378
; %bb.369:
Lloh252:
	adrp	x10, _gSlotSize@PAGE
Lloh253:
	ldr	x10, [x10, _gSlotSize@PAGEOFF]
	madd	x9, x10, x11, x9
Lloh254:
	adrp	x10, _gBufW@PAGE
Lloh255:
	ldrsw	x10, [x10, _gBufW@PAGEOFF]
Lloh256:
	adrp	x11, _gBufH@PAGE
Lloh257:
	ldrsw	x11, [x11, _gBufH@PAGEOFF]
Lloh258:
	adrp	x12, _gBufStride@PAGE
Lloh259:
	ldrsw	x12, [x12, _gBufStride@PAGEOFF]
Ltmp483:
	mov	w13, #16385                     ; =0x4001
	stp	x8, x13, [sp, #40]
	mov	w8, #8                          ; =0x8
	stp	x8, x12, [sp, #24]
	stp	x10, x11, [sp, #8]
Lloh260:
	adrp	x0, l_.str.493@PAGE
Lloh261:
	add	x0, x0, l_.str.493@PAGEOFF
	str	x9, [sp]
	mov	w1, #7                          ; =0x7
	bl	_rl_c
Ltmp484:
; %bb.370:
	mov	x20, x0
	cbz	x0, LBB5_377
; %bb.371:
Ltmp485:
	str	x20, [sp]
Lloh262:
	adrp	x0, l_.str.494@PAGE
Lloh263:
	add	x0, x0, l_.str.494@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp486:
; %bb.372:
Ltmp487:
	mov	x19, x0
	str	x20, [sp]
Lloh264:
	adrp	x0, l_.str.495@PAGE
Lloh265:
	add	x0, x0, l_.str.495@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp488:
; %bb.373:
	cbz	x19, LBB5_378
; %bb.374:
	ldr	x0, [x21, _gLayerRemote@PAGEOFF]
Ltmp489:
	str	x19, [sp]
Lloh266:
	adrp	x1, l_.str.372@PAGE
Lloh267:
	add	x1, x1, l_.str.372@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp490:
; %bb.375:
Ltmp491:
	str	x19, [sp]
Lloh268:
	adrp	x0, l_.str.496@PAGE
Lloh269:
	add	x0, x0, l_.str.496@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp492:
; %bb.376:
	mov	w19, #1                         ; =0x1
	b	LBB5_378
LBB5_377:
	mov	w19, #0                         ; =0x0
LBB5_378:
Ltmp493:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp494:
LBB5_379:
Ltmp495:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp496:
LBB5_380:
Ltmp497:
Lloh270:
	adrp	x0, _gExecLock@PAGE
Lloh271:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp498:
LBB5_381:
Ltmp499:
	bl	_CACurrentMediaTime
Ltmp500:
; %bb.382:
	ldr	d1, [sp, #96]                   ; 8-byte Folded Reload
	fsub	d0, d0, d1
Lloh272:
	adrp	x8, lCPI5_14@PAGE
Lloh273:
	ldr	d1, [x8, lCPI5_14@PAGEOFF]
	fmul	d8, d0, d1
	fcmp	d8, #0.0
	cset	w8, ge
Lloh274:
	adrp	x9, lCPI5_15@PAGE
Lloh275:
	ldr	d0, [x9, lCPI5_15@PAGEOFF]
	fcmp	d8, d0
	csel	w8, wzr, w8, pl
	and	w8, w19, w8
	cmp	w8, #1
	b.ne	LBB5_385
; %bb.383:
Ltmp501:
Lloh276:
	adrp	x0, _gRenderLock@PAGE
Lloh277:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp502:
; %bb.384:
Lloh278:
	adrp	x8, _gLastDrawTime@PAGE
	ldr	d0, [sp, #184]                  ; 8-byte Folded Reload
	str	d0, [x8, _gLastDrawTime@PAGEOFF]
Lloh279:
	adrp	x8, _gFpsWindowDraws@PAGE
	ldr	w9, [x8, _gFpsWindowDraws@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh280:
	adrp	x8, _gDrawMs@PAGE
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Lloh281:
	adrp	x9, lCPI5_16@PAGE
Lloh282:
	ldr	d1, [x9, lCPI5_16@PAGEOFF]
	fmul	d1, d8, d1
Lloh283:
	adrp	x9, lCPI5_17@PAGE
Lloh284:
	ldr	d2, [x9, lCPI5_17@PAGEOFF]
	fmadd	d1, d0, d2, d1
	fcmp	d0, #0.0
	fcsel	d0, d1, d8, gt
	str	d0, [x8, _gDrawMs@PAGEOFF]
Ltmp503:
Lloh285:
	adrp	x0, _gRenderLock@PAGE
Lloh286:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp504:
LBB5_385:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
LBB5_386:
Ltmp505:
	bl	_objc_release
Ltmp506:
; %bb.387:
	ldur	x8, [x29, #-160]
Lloh287:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh288:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh289:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_389
; %bb.388:
	add	sp, sp, #704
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
LBB5_389:
	bl	___stack_chk_fail
LBB5_390:
Ltmp507:
LBB5_391:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpAdd	Lloh5, Lloh6
	.loh AdrpAdrp	Lloh7, Lloh8
	.loh AdrpAdd	Lloh11, Lloh12
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpAdrp	Lloh15, Lloh17
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpAdd	Lloh13, Lloh14
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdrp	Lloh31, Lloh33
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpAdd	Lloh48, Lloh49
	.loh AdrpAdd	Lloh46, Lloh47
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpAdd	Lloh52, Lloh53
	.loh AdrpLdrGot	Lloh54, Lloh55
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpAdrp	Lloh79, Lloh81
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpAdrp	Lloh77, Lloh79
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpAdrp	Lloh75, Lloh77
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpAdrp	Lloh73, Lloh75
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdrGotLdr	Lloh68, Lloh69, Lloh72
	.loh AdrpLdrGotLdr	Lloh66, Lloh67, Lloh71
	.loh AdrpLdrGotLdr	Lloh64, Lloh65, Lloh70
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpAdrp	Lloh91, Lloh93
	.loh AdrpLdr	Lloh91, Lloh92
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpAdrp	Lloh87, Lloh89
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpAdd	Lloh99, Lloh100
	.loh AdrpLdr	Lloh101, Lloh102
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh105, Lloh106
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdd	Lloh111, Lloh112
	.loh AdrpAdd	Lloh113, Lloh114
	.loh AdrpAdd	Lloh115, Lloh116
	.loh AdrpAdd	Lloh117, Lloh118
	.loh AdrpAdd	Lloh119, Lloh120
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpAdd	Lloh131, Lloh132
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpAdd	Lloh135, Lloh136
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpAdd	Lloh163, Lloh164
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpAdd	Lloh167, Lloh168
	.loh AdrpAdd	Lloh169, Lloh170
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdd	Lloh175, Lloh176
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpAdd	Lloh179, Lloh180
	.loh AdrpAdd	Lloh187, Lloh188
	.loh AdrpAdd	Lloh185, Lloh186
	.loh AdrpAdd	Lloh183, Lloh184
	.loh AdrpAdd	Lloh181, Lloh182
	.loh AdrpAdd	Lloh189, Lloh190
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdrGot	Lloh195, Lloh196
	.loh AdrpLdrGot	Lloh193, Lloh194
	.loh AdrpAdd	Lloh197, Lloh198
	.loh AdrpAdd	Lloh199, Lloh200
	.loh AdrpLdrGot	Lloh201, Lloh202
	.loh AdrpAdd	Lloh203, Lloh204
	.loh AdrpAdd	Lloh205, Lloh206
	.loh AdrpAdd	Lloh207, Lloh208
	.loh AdrpAdd	Lloh209, Lloh210
	.loh AdrpAdd	Lloh211, Lloh212
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpAdd	Lloh215, Lloh216
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpAdd	Lloh223, Lloh224
	.loh AdrpAdd	Lloh225, Lloh226
	.loh AdrpAdd	Lloh227, Lloh228
	.loh AdrpAdd	Lloh229, Lloh230
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpAdd	Lloh233, Lloh234
	.loh AdrpAdd	Lloh235, Lloh236
	.loh AdrpAdd	Lloh237, Lloh238
	.loh AdrpAdd	Lloh243, Lloh244
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpAdrp	Lloh239, Lloh241
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpAdd	Lloh245, Lloh246
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpAdrp	Lloh247, Lloh248
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpAdd	Lloh260, Lloh261
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpAdd	Lloh262, Lloh263
	.loh AdrpAdd	Lloh264, Lloh265
	.loh AdrpAdd	Lloh266, Lloh267
	.loh AdrpAdd	Lloh268, Lloh269
	.loh AdrpAdd	Lloh270, Lloh271
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpAdd	Lloh285, Lloh286
	.loh AdrpLdr	Lloh283, Lloh284
	.loh AdrpAdrp	Lloh281, Lloh283
	.loh AdrpLdr	Lloh281, Lloh282
	.loh AdrpAdrp	Lloh279, Lloh280
	.loh AdrpAdrp	Lloh278, Lloh279
	.loh AdrpLdrGotLdr	Lloh287, Lloh288, Lloh289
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
	.uleb128 Ltmp3-Ltmp0                    ;   Call between Ltmp0 and Ltmp3
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp7-Ltmp4                    ;   Call between Ltmp4 and Ltmp7
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp8-Ltmp7                    ;   Call between Ltmp7 and Ltmp8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp8-Lfunc_begin0             ; >> Call Site 6 <<
	.uleb128 Ltmp13-Ltmp8                   ;   Call between Ltmp8 and Ltmp13
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp315-Ltmp15                 ;   Call between Ltmp15 and Ltmp315
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp315-Lfunc_begin0           ; >> Call Site 10 <<
	.uleb128 Ltmp268-Ltmp315                ;   Call between Ltmp315 and Ltmp268
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp269-Lfunc_begin0           ; >> Call Site 11 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp271-Lfunc_begin0           ; >> Call Site 12 <<
	.uleb128 Ltmp274-Ltmp271                ;   Call between Ltmp271 and Ltmp274
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp275-Lfunc_begin0           ; >> Call Site 13 <<
	.uleb128 Ltmp276-Ltmp275                ;   Call between Ltmp275 and Ltmp276
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp277-Lfunc_begin0           ; >> Call Site 14 <<
	.uleb128 Ltmp280-Ltmp277                ;   Call between Ltmp277 and Ltmp280
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp281-Lfunc_begin0           ; >> Call Site 15 <<
	.uleb128 Ltmp282-Ltmp281                ;   Call between Ltmp281 and Ltmp282
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp283-Lfunc_begin0           ; >> Call Site 16 <<
	.uleb128 Ltmp286-Ltmp283                ;   Call between Ltmp283 and Ltmp286
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp287-Lfunc_begin0           ; >> Call Site 17 <<
	.uleb128 Ltmp288-Ltmp287                ;   Call between Ltmp287 and Ltmp288
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin0           ; >> Call Site 18 <<
	.uleb128 Ltmp300-Ltmp289                ;   Call between Ltmp289 and Ltmp300
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp301-Lfunc_begin0           ; >> Call Site 19 <<
	.uleb128 Ltmp304-Ltmp301                ;   Call between Ltmp301 and Ltmp304
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp305-Lfunc_begin0           ; >> Call Site 20 <<
	.uleb128 Ltmp203-Ltmp305                ;   Call between Ltmp305 and Ltmp203
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp203-Lfunc_begin0           ; >> Call Site 21 <<
	.uleb128 Ltmp323-Ltmp203                ;   Call between Ltmp203 and Ltmp323
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp323-Lfunc_begin0           ; >> Call Site 22 <<
	.uleb128 Ltmp328-Ltmp323                ;   Call between Ltmp323 and Ltmp328
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp329-Lfunc_begin0           ; >> Call Site 23 <<
	.uleb128 Ltmp330-Ltmp329                ;   Call between Ltmp329 and Ltmp330
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp331-Lfunc_begin0           ; >> Call Site 24 <<
	.uleb128 Ltmp334-Ltmp331                ;   Call between Ltmp331 and Ltmp334
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp335-Lfunc_begin0           ; >> Call Site 25 <<
	.uleb128 Ltmp336-Ltmp335                ;   Call between Ltmp335 and Ltmp336
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp337-Lfunc_begin0           ; >> Call Site 26 <<
	.uleb128 Ltmp346-Ltmp337                ;   Call between Ltmp337 and Ltmp346
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp347-Lfunc_begin0           ; >> Call Site 27 <<
	.uleb128 Ltmp350-Ltmp347                ;   Call between Ltmp347 and Ltmp350
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp362-Ltmp351                ;   Call between Ltmp351 and Ltmp362
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp363-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp364-Ltmp363                ;   Call between Ltmp363 and Ltmp364
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 30 <<
	.uleb128 Ltmp137-Ltmp20                 ;   Call between Ltmp20 and Ltmp137
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp138-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp139-Ltmp138                ;   Call between Ltmp138 and Ltmp139
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp140-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp143-Ltmp140                ;   Call between Ltmp140 and Ltmp143
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp144-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp146-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp149-Ltmp146                ;   Call between Ltmp146 and Ltmp149
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp150-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp152-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp155-Ltmp152                ;   Call between Ltmp152 and Ltmp155
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp156-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp157-Ltmp156                ;   Call between Ltmp156 and Ltmp157
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp158-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp173-Ltmp158                ;   Call between Ltmp158 and Ltmp173
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp174-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp177-Ltmp174                ;   Call between Ltmp174 and Ltmp177
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp178-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp195-Ltmp178                ;   Call between Ltmp178 and Ltmp195
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp365-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp368-Ltmp365                ;   Call between Ltmp365 and Ltmp368
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp369-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp372-Ltmp369                ;   Call between Ltmp369 and Ltmp372
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp373-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp374-Ltmp373                ;   Call between Ltmp373 and Ltmp374
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp375-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp378-Ltmp375                ;   Call between Ltmp375 and Ltmp378
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp379-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp380-Ltmp379                ;   Call between Ltmp379 and Ltmp380
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp381-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp384-Ltmp381                ;   Call between Ltmp381 and Ltmp384
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp385-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp386-Ltmp385                ;   Call between Ltmp385 and Ltmp386
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp387-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp394-Ltmp387                ;   Call between Ltmp387 and Ltmp394
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp395-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp396-Ltmp395                ;   Call between Ltmp395 and Ltmp396
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp397-Lfunc_begin0           ; >> Call Site 50 <<
	.uleb128 Ltmp400-Ltmp397                ;   Call between Ltmp397 and Ltmp400
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp401-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp402-Ltmp401                ;   Call between Ltmp401 and Ltmp402
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp403-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp408-Ltmp403                ;   Call between Ltmp403 and Ltmp408
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp409-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp410-Ltmp409                ;   Call between Ltmp409 and Ltmp410
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp411-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp414-Ltmp411                ;   Call between Ltmp411 and Ltmp414
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp415-Lfunc_begin0           ; >> Call Site 55 <<
	.uleb128 Ltmp454-Ltmp415                ;   Call between Ltmp415 and Ltmp454
	.uleb128 Ltmp455-Lfunc_begin0           ;     jumps to Ltmp455
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp456-Lfunc_begin0           ; >> Call Site 56 <<
	.uleb128 Ltmp459-Ltmp456                ;   Call between Ltmp456 and Ltmp459
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp461-Lfunc_begin0           ; >> Call Site 57 <<
	.uleb128 Ltmp476-Ltmp461                ;   Call between Ltmp461 and Ltmp476
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin0            ; >> Call Site 58 <<
	.uleb128 Ltmp29-Ltmp22                  ;   Call between Ltmp22 and Ltmp29
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp30-Lfunc_begin0            ; >> Call Site 59 <<
	.uleb128 Ltmp31-Ltmp30                  ;   Call between Ltmp30 and Ltmp31
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp32-Lfunc_begin0            ; >> Call Site 60 <<
	.uleb128 Ltmp35-Ltmp32                  ;   Call between Ltmp32 and Ltmp35
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 61 <<
	.uleb128 Ltmp37-Ltmp36                  ;   Call between Ltmp36 and Ltmp37
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp38-Lfunc_begin0            ; >> Call Site 62 <<
	.uleb128 Ltmp41-Ltmp38                  ;   Call between Ltmp38 and Ltmp41
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp42-Lfunc_begin0            ; >> Call Site 63 <<
	.uleb128 Ltmp43-Ltmp42                  ;   Call between Ltmp42 and Ltmp43
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin0            ; >> Call Site 64 <<
	.uleb128 Ltmp47-Ltmp44                  ;   Call between Ltmp44 and Ltmp47
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp48-Lfunc_begin0            ; >> Call Site 65 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp50-Lfunc_begin0            ; >> Call Site 66 <<
	.uleb128 Ltmp53-Ltmp50                  ;   Call between Ltmp50 and Ltmp53
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp54-Lfunc_begin0            ; >> Call Site 67 <<
	.uleb128 Ltmp55-Ltmp54                  ;   Call between Ltmp54 and Ltmp55
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp56-Lfunc_begin0            ; >> Call Site 68 <<
	.uleb128 Ltmp111-Ltmp56                 ;   Call between Ltmp56 and Ltmp111
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp112-Lfunc_begin0           ; >> Call Site 69 <<
	.uleb128 Ltmp115-Ltmp112                ;   Call between Ltmp112 and Ltmp115
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp116-Lfunc_begin0           ; >> Call Site 70 <<
	.uleb128 Ltmp133-Ltmp116                ;   Call between Ltmp116 and Ltmp133
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin0           ; >> Call Site 71 <<
	.uleb128 Ltmp204-Ltmp133                ;   Call between Ltmp133 and Ltmp204
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp204-Lfunc_begin0           ; >> Call Site 72 <<
	.uleb128 Ltmp215-Ltmp204                ;   Call between Ltmp204 and Ltmp215
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp216-Lfunc_begin0           ; >> Call Site 73 <<
	.uleb128 Ltmp219-Ltmp216                ;   Call between Ltmp216 and Ltmp219
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp220-Lfunc_begin0           ; >> Call Site 74 <<
	.uleb128 Ltmp223-Ltmp220                ;   Call between Ltmp220 and Ltmp223
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp224-Lfunc_begin0           ; >> Call Site 75 <<
	.uleb128 Ltmp227-Ltmp224                ;   Call between Ltmp224 and Ltmp227
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp228-Lfunc_begin0           ; >> Call Site 76 <<
	.uleb128 Ltmp229-Ltmp228                ;   Call between Ltmp228 and Ltmp229
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp230-Lfunc_begin0           ; >> Call Site 77 <<
	.uleb128 Ltmp233-Ltmp230                ;   Call between Ltmp230 and Ltmp233
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp234-Lfunc_begin0           ; >> Call Site 78 <<
	.uleb128 Ltmp235-Ltmp234                ;   Call between Ltmp234 and Ltmp235
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp238-Lfunc_begin0           ; >> Call Site 79 <<
	.uleb128 Ltmp241-Ltmp238                ;   Call between Ltmp238 and Ltmp241
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp243-Lfunc_begin0           ; >> Call Site 80 <<
	.uleb128 Ltmp254-Ltmp243                ;   Call between Ltmp243 and Ltmp254
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp255-Lfunc_begin0           ; >> Call Site 81 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp259-Lfunc_begin0           ; >> Call Site 82 <<
	.uleb128 Ltmp260-Ltmp259                ;   Call between Ltmp259 and Ltmp260
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp164-Lfunc_begin0           ; >> Call Site 83 <<
	.uleb128 Ltmp165-Ltmp164                ;   Call between Ltmp164 and Ltmp165
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp166-Lfunc_begin0           ; >> Call Site 84 <<
	.uleb128 Ltmp189-Ltmp166                ;   Call between Ltmp166 and Ltmp189
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp190-Lfunc_begin0           ; >> Call Site 85 <<
	.uleb128 Ltmp191-Ltmp190                ;   Call between Ltmp190 and Ltmp191
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin0            ; >> Call Site 86 <<
	.uleb128 Ltmp61-Ltmp58                  ;   Call between Ltmp58 and Ltmp61
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp62-Lfunc_begin0            ; >> Call Site 87 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp64-Lfunc_begin0            ; >> Call Site 88 <<
	.uleb128 Ltmp71-Ltmp64                  ;   Call between Ltmp64 and Ltmp71
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp72-Lfunc_begin0            ; >> Call Site 89 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin0            ; >> Call Site 90 <<
	.uleb128 Ltmp97-Ltmp74                  ;   Call between Ltmp74 and Ltmp97
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp249-Lfunc_begin0           ; >> Call Site 91 <<
	.uleb128 Ltmp250-Ltmp249                ;   Call between Ltmp249 and Ltmp250
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin0           ; >> Call Site 92 <<
	.uleb128 Ltmp264-Ltmp261                ;   Call between Ltmp261 and Ltmp264
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp104-Lfunc_begin0           ; >> Call Site 93 <<
	.uleb128 Ltmp105-Ltmp104                ;   Call between Ltmp104 and Ltmp105
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin0           ; >> Call Site 94 <<
	.uleb128 Ltmp125-Ltmp106                ;   Call between Ltmp106 and Ltmp125
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp126-Lfunc_begin0           ; >> Call Site 95 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin0           ; >> Call Site 96 <<
	.uleb128 Ltmp129-Ltmp128                ;   Call between Ltmp128 and Ltmp129
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp129-Lfunc_begin0           ; >> Call Site 97 <<
	.uleb128 Ltmp477-Ltmp129                ;   Call between Ltmp129 and Ltmp477
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp477-Lfunc_begin0           ; >> Call Site 98 <<
	.uleb128 Ltmp506-Ltmp477                ;   Call between Ltmp477 and Ltmp506
	.uleb128 Ltmp507-Lfunc_begin0           ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp506-Lfunc_begin0           ; >> Call Site 99 <<
	.uleb128 Lfunc_end0-Ltmp506             ;   Call between Ltmp506 and Lfunc_end0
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
Ltmp1320:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1320
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[ScriptCanvasRootView sc_capturedDidChange:]
"-[ScriptCanvasRootView sc_capturedDidChange:]": ; @"\01-[ScriptCanvasRootView sc_capturedDidChange:]"
	.cfi_startproc
; %bb.0:
	mov	w0, #0                          ; =0x0
	b	_sc_refresh_capture_state
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_set_record_mode  ; -- Begin function script_canvas_set_record_mode
	.p2align	2
_script_canvas_set_record_mode:         ; @script_canvas_set_record_mode
	.cfi_startproc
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
	mov	x19, x0
	bl	_objc_retain
Lloh290:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh291:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Lloh292:
	adrp	x20, l__unnamed_cfstring_@PAGE
Lloh293:
	add	x20, x20, l__unnamed_cfstring_@PAGEOFF
	tbz	w0, #0, LBB7_2
; %bb.1:
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
	csel	x20, x20, x19, eq
LBB7_2:
	mov	x0, x20
	bl	_objc_retain
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh297:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh298:
	adrp	x2, l__unnamed_cfstring_.11@PAGE
Lloh299:
	add	x2, x2, l__unnamed_cfstring_.11@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB7_4
; %bb.3:
Lloh300:
	adrp	x2, l__unnamed_cfstring_.16@PAGE
Lloh301:
	add	x2, x2, l__unnamed_cfstring_.16@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbz	w0, #0, LBB7_9
LBB7_4:
Lloh302:
	adrp	x22, l__unnamed_cfstring_.19@PAGE
Lloh303:
	add	x22, x22, l__unnamed_cfstring_.19@PAGEOFF
LBB7_5:
	mov	x0, x20
	bl	_objc_release
	adrp	x20, _gRecordMode@PAGE
	ldr	x0, [x20, _gRecordMode@PAGEOFF]
	cbz	x0, LBB7_7
; %bb.6:
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB7_8
LBB7_7:
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	ldr	x8, [x20, _gRecordMode@PAGEOFF]
	str	x0, [x20, _gRecordMode@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x20, _gRecordMode@PAGEOFF]
	str	x8, [sp]
Lloh306:
	adrp	x0, l__unnamed_cfstring_.27@PAGE
Lloh307:
	add	x0, x0, l__unnamed_cfstring_.27@PAGEOFF
	bl	_rl_log
	mov	w0, #1                          ; =0x1
	bl	_sc_refresh_capture_state
LBB7_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1321
	brk	#0xc471
Ltmp1321:
	b	_objc_release
LBB7_9:
Lloh308:
	adrp	x22, l__unnamed_cfstring_.19@PAGE
Lloh309:
	add	x22, x22, l__unnamed_cfstring_.19@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB7_5
; %bb.10:
Lloh310:
	adrp	x2, l__unnamed_cfstring_.22@PAGE
Lloh311:
	add	x2, x2, l__unnamed_cfstring_.22@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Lloh312:
	adrp	x22, l__unnamed_cfstring_@PAGE
Lloh313:
	add	x22, x22, l__unnamed_cfstring_@PAGEOFF
	tbnz	w0, #0, LBB7_5
; %bb.11:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	b	LBB7_5
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpAdd	Lloh302, Lloh303
	.loh AdrpAdd	Lloh306, Lloh307
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpAdd	Lloh312, Lloh313
	.loh AdrpAdd	Lloh310, Lloh311
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_refresh_capture_state
_sc_refresh_capture_state:              ; @sc_refresh_capture_state
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	sub	sp, sp, #112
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
	mov	x20, x0
	adrp	x24, _gCaptured@PAGE
	ldrb	w19, [x24, _gCaptured@PAGEOFF]
Lloh314:
	adrp	x8, _gScreenRemote@PAGE
Lloh315:
	ldr	x0, [x8, _gScreenRemote@PAGEOFF]
	adrp	x23, _gRecordMode@PAGE
Lloh316:
	adrp	x22, l__unnamed_cfstring_@PAGE
Lloh317:
	add	x22, x22, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB8_4
; %bb.1:
Ltmp508:
Lloh318:
	adrp	x1, l_.str.367@PAGE
Lloh319:
	add	x1, x1, l_.str.367@PAGEOFF
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp509:
; %bb.2:
	tst	x0, #0xff
	b.ne	LBB8_5
LBB8_3:
	mov	w21, #0                         ; =0x0
	mov	w19, #0                         ; =0x0
	b	LBB8_11
LBB8_4:
	cbz	w19, LBB8_8
LBB8_5:
	ldr	x8, [x23, _gRecordMode@PAGEOFF]
	cmp	x8, #0
	csel	x21, x22, x8, eq
	mov	x0, x21
	bl	_objc_retain
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh321:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh322:
	adrp	x2, l__unnamed_cfstring_.19@PAGE
Lloh323:
	add	x2, x2, l__unnamed_cfstring_.19@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB8_7
; %bb.6:
Lloh324:
	adrp	x2, l__unnamed_cfstring_.11@PAGE
Lloh325:
	add	x2, x2, l__unnamed_cfstring_.11@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	tbz	w0, #0, LBB8_9
LBB8_7:
	mov	w19, #1                         ; =0x1
	b	LBB8_10
LBB8_8:
	mov	w21, #0                         ; =0x0
	b	LBB8_11
LBB8_9:
Lloh326:
	adrp	x2, l__unnamed_cfstring_.16@PAGE
Lloh327:
	add	x2, x2, l__unnamed_cfstring_.16@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x19, x0
LBB8_10:
	mov	x0, x21
	bl	_objc_release
	mov	w21, #1                         ; =0x1
LBB8_11:
	and	w26, w19, #0x1
Lloh328:
	adrp	x0, _gRenderLock@PAGE
Lloh329:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
	ldrb	w8, [x24, _gCaptured@PAGEOFF]
	cmp	w8, w21
	adrp	x8, _gHiddenForRecording@PAGE
	ldrb	w9, [x8, _gHiddenForRecording@PAGEOFF]
	and	w10, w9, #0xff
	ccmp	w26, w10, #0, eq
	cset	w25, ne
	strb	w21, [x24, _gCaptured@PAGEOFF]
	strb	w26, [x8, _gHiddenForRecording@PAGEOFF]
	tbz	w9, #0, LBB8_15
; %bb.12:
	cbnz	w19, LBB8_15
; %bb.13:
Lloh330:
	adrp	x8, _gActiveScene@PAGE
Lloh331:
	ldr	x8, [x8, _gActiveScene@PAGEOFF]
	cbz	x8, LBB8_15
; %bb.14:
	adrp	x8, _gNeedsDraw@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gNeedsDraw@PAGEOFF]
LBB8_15:
Lloh332:
	adrp	x0, _gRenderLock@PAGE
Lloh333:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	orr	w8, w20, w25
	cmp	w8, #1
	b.ne	LBB8_25
; %bb.16:
Lloh334:
	adrp	x0, _gExecLock@PAGE
Lloh335:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbnz	w0, LBB8_24
; %bb.17:
	adrp	x20, _gLayerRemote@PAGE
	ldr	x0, [x20, _gLayerRemote@PAGEOFF]
	cbz	x0, LBB8_23
; %bb.18:
	cbz	w19, LBB8_21
; %bb.19:
Ltmp511:
	mov	w8, #1                          ; =0x1
	str	x8, [sp]
Lloh336:
	adrp	x1, l_.str.371@PAGE
Lloh337:
	add	x1, x1, l_.str.371@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp512:
; %bb.20:
	ldr	x0, [x20, _gLayerRemote@PAGEOFF]
Lloh338:
	adrp	x1, l_.str.372@PAGE
Lloh339:
	add	x1, x1, l_.str.372@PAGEOFF
	b	LBB8_22
LBB8_21:
Lloh340:
	adrp	x1, l_.str.371@PAGE
Lloh341:
	add	x1, x1, l_.str.371@PAGEOFF
LBB8_22:
Ltmp513:
	str	xzr, [sp]
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp514:
LBB8_23:
Lloh342:
	adrp	x0, _gExecLock@PAGE
Lloh343:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_unlock
LBB8_24:
	ldr	x8, [x23, _gRecordMode@PAGEOFF]
	cmp	x8, #0
	csel	x8, x22, x8, eq
	adrp	x9, _gCaptureObserverRegistered@PAGE
	ldrb	w9, [x9, _gCaptureObserverRegistered@PAGEOFF]
	stp	x19, x9, [sp, #16]
	stp	x21, x8, [sp]
Lloh344:
	adrp	x0, l__unnamed_cfstring_.370@PAGE
Lloh345:
	add	x0, x0, l__unnamed_cfstring_.370@PAGEOFF
	bl	_rl_log
LBB8_25:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB8_26:
Ltmp515:
	cmp	w1, #1
	b.ne	LBB8_30
; %bb.27:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_23
LBB8_28:
Ltmp510:
	cmp	w1, #1
	b.ne	LBB8_30
; %bb.29:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	tbz	w19, #0, LBB8_3
	b	LBB8_5
LBB8_30:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh316, Lloh317
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdd	Lloh318, Lloh319
	.loh AdrpAdd	Lloh322, Lloh323
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpAdd	Lloh326, Lloh327
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpAdd	Lloh332, Lloh333
	.loh AdrpAdd	Lloh334, Lloh335
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpAdd	Lloh338, Lloh339
	.loh AdrpAdd	Lloh340, Lloh341
	.loh AdrpAdd	Lloh342, Lloh343
	.loh AdrpAdd	Lloh344, Lloh345
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp508-Lfunc_begin1           ; >> Call Site 1 <<
	.uleb128 Ltmp509-Ltmp508                ;   Call between Ltmp508 and Ltmp509
	.uleb128 Ltmp510-Lfunc_begin1           ;     jumps to Ltmp510
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp509-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Ltmp511-Ltmp509                ;   Call between Ltmp509 and Ltmp511
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp511-Lfunc_begin1           ; >> Call Site 3 <<
	.uleb128 Ltmp514-Ltmp511                ;   Call between Ltmp511 and Ltmp514
	.uleb128 Ltmp515-Lfunc_begin1           ;     jumps to Ltmp515
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp514-Lfunc_begin1           ; >> Call Site 4 <<
	.uleb128 Lfunc_end1-Ltmp514             ;   Call between Ltmp514 and Lfunc_end1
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1322:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1322
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_record_mode      ; -- Begin function script_canvas_record_mode
	.p2align	2
_script_canvas_record_mode:             ; @script_canvas_record_mode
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
Lloh346:
	adrp	x8, _gRecordMode@PAGE
Lloh347:
	ldr	x8, [x8, _gRecordMode@PAGEOFF]
Lloh348:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh349:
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
	tbz	x16, #62, Ltmp1323
	brk	#0xc471
Ltmp1323:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh348, Lloh349
	.loh AdrpLdr	Lloh346, Lloh347
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_set_capture_protection ; -- Begin function script_canvas_set_capture_protection
	.p2align	2
_script_canvas_set_capture_protection:  ; @script_canvas_set_capture_protection
	.cfi_startproc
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
	mov	x19, x0
	bl	_objc_retain
Lloh350:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh351:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Lloh352:
	adrp	x23, l__unnamed_cfstring_.30@PAGE
Lloh353:
	add	x23, x23, l__unnamed_cfstring_.30@PAGEOFF
	mov	x22, x23
	tbz	w0, #0, LBB10_2
; %bb.1:
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
	csel	x22, x23, x19, eq
LBB10_2:
	mov	x0, x22
	bl	_objc_retain
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh357:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh358:
	adrp	x21, l__unnamed_cfstring_.33@PAGE
Lloh359:
	add	x21, x21, l__unnamed_cfstring_.33@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_6
; %bb.3:
Lloh360:
	adrp	x2, l__unnamed_cfstring_.36@PAGE
Lloh361:
	add	x2, x2, l__unnamed_cfstring_.36@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_6
; %bb.4:
Lloh362:
	adrp	x2, l__unnamed_cfstring_.39@PAGE
Lloh363:
	add	x2, x2, l__unnamed_cfstring_.39@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_6
; %bb.5:
Lloh364:
	adrp	x2, l__unnamed_cfstring_.42@PAGE
Lloh365:
	add	x2, x2, l__unnamed_cfstring_.42@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	cmp	w0, #0
	csel	x21, x21, x23, ne
LBB10_6:
	mov	x0, x22
	bl	_objc_release
	adrp	x22, _gCaptureProtection@PAGE
	ldr	x0, [x22, _gCaptureProtection@PAGEOFF]
	cbz	x0, LBB10_8
; %bb.7:
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
LBB10_8:
Lloh366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh367:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	ldr	x8, [x22, _gCaptureProtection@PAGEOFF]
	str	x0, [x22, _gCaptureProtection@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x22, _gCaptureProtection@PAGEOFF]
	str	x8, [sp]
Lloh368:
	adrp	x0, l__unnamed_cfstring_.45@PAGE
Lloh369:
	add	x0, x0, l__unnamed_cfstring_.45@PAGEOFF
	bl	_rl_log
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB10_12
; %bb.9:
Lloh370:
	adrp	x2, l__unnamed_cfstring_.33@PAGE
Lloh371:
	add	x2, x2, l__unnamed_cfstring_.33@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x20, x0
	bl	_sc_apply_capture_protection
	cbz	w20, LBB10_12
; %bb.10:
	cbnz	w0, LBB10_12
; %bb.11:
Lloh372:
	adrp	x0, l__unnamed_cfstring_.48@PAGE
Lloh373:
	add	x0, x0, l__unnamed_cfstring_.48@PAGEOFF
	bl	_rl_log
LBB10_12:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1324
	brk	#0xc471
Ltmp1324:
	b	_objc_release
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpAdd	Lloh358, Lloh359
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpAdd	Lloh360, Lloh361
	.loh AdrpAdd	Lloh362, Lloh363
	.loh AdrpAdd	Lloh364, Lloh365
	.loh AdrpAdd	Lloh368, Lloh369
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpAdd	Lloh370, Lloh371
	.loh AdrpAdd	Lloh372, Lloh373
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_apply_capture_protection
_sc_apply_capture_protection:           ; @sc_apply_capture_protection
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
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
	adrp	x28, _gCaptureProtectedActive@PAGE
	ldrb	w8, [x28, _gCaptureProtectedActive@PAGEOFF]
	tbz	w0, #0, LBB11_4
; %bb.1:
	tbnz	w8, #0, LBB11_9
; %bb.2:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	adrp	x19, _gWin@PAGE
	ldr	x0, [x19, _gWin@PAGEOFF]
	adrp	x20, _gRoot@PAGE
	ldr	x9, [x20, _gRoot@PAGEOFF]
	cmp	w8, #1
	ccmp	x0, #0, #4, eq
	ccmp	x9, #0, #4, ne
	b.ne	LBB11_11
; %bb.3:
	mov	w21, #0                         ; =0x0
	b	LBB11_10
LBB11_4:
	adrp	x9, _gCaptureUsedField@PAGE
	ldrb	w9, [x9, _gCaptureUsedField@PAGEOFF]
	orr	w8, w8, w9
	tbnz	w8, #0, LBB11_7
; %bb.5:
	adrp	x8, _gCaptureWinSetter@PAGE
	ldrb	w8, [x8, _gCaptureWinSetter@PAGEOFF]
	cbnz	w8, LBB11_7
; %bb.6:
	adrp	x8, _gCaptureLayerSetter@PAGE
	ldrb	w19, [x8, _gCaptureLayerSetter@PAGEOFF]
	bl	_sc_capture_protection_undo
	cbnz	w19, LBB11_8
	b	LBB11_9
LBB11_7:
	bl	_sc_capture_protection_undo
LBB11_8:
Lloh374:
	adrp	x0, l__unnamed_cfstring_.375@PAGE
Lloh375:
	add	x0, x0, l__unnamed_cfstring_.375@PAGEOFF
	bl	_rl_log
LBB11_9:
	mov	w21, #1                         ; =0x1
LBB11_10:
	mov	x0, x21
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB11_11:
	adrp	x8, _gCaptureProbeDone@PAGE
	ldrb	w9, [x8, _gCaptureProbeDone@PAGEOFF]
	adrp	x21, _gLayer@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.377@PAGE
	adrp	x26, _gCaptureProbeSummary@PAGE
	tbnz	w9, #0, LBB11_30
; %bb.12:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCaptureProbeDone@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, _gRoot@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x21, _gLayer@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x22, [sp, #40]                  ; 8-byte Folded Spill
	cbz	x22, LBB11_14
; %bb.13:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x22, x0
LBB11_14:
	cbz	x20, LBB11_17
; %bb.15:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x23, x0
	cbz	x21, LBB11_18
LBB11_16:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x24, x0
	b	LBB11_19
LBB11_17:
	mov	x23, #0                         ; =0x0
	cbnz	x21, LBB11_16
LBB11_18:
	mov	x24, #0                         ; =0x0
LBB11_19:
	ldr	x0, [x19, _gWin@PAGEOFF]
Lloh376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.394@PAGE
Lloh377:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.394@PAGEOFF]
Ltmp516:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp517:
; %bb.20:
Ltmp519:
	mov	x25, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp520:
; %bb.21:
	mov	x27, x0
	cbz	x0, LBB11_24
; %bb.22:
Lloh378:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh379:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp521:
	mov	x0, x27
	bl	_objc_msgSend
Ltmp522:
; %bb.23:
	mov	x26, x0
	b	LBB11_25
LBB11_24:
	mov	x26, #0                         ; =0x0
LBB11_25:
	mov	x0, x27
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
LBB11_26:
Lloh380:
	adrp	x0, l_.str.396@PAGE
Lloh381:
	add	x0, x0, l_.str.396@PAGEOFF
	bl	_rl_cstr
	str	x0, [sp]
Lloh382:
	adrp	x0, l_.str.395@PAGE
Lloh383:
	add	x0, x0, l_.str.395@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Lloh384:
	adrp	x27, l__unnamed_cfstring_.196@PAGE
Lloh385:
	add	x27, x27, l__unnamed_cfstring_.196@PAGEOFF
	cbz	x0, LBB11_28
; %bb.27:
	str	x0, [sp]
Lloh386:
	adrp	x0, l_.str.397@PAGE
Lloh387:
	add	x0, x0, l_.str.397@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	LBB11_29
LBB11_28:
	mov	x25, x27
LBB11_29:
	mov	x0, x22
	bl	_sc_probe_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_sc_probe_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	bl	_sc_probe_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	bl	_sc_probe_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh388:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh389:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	cmp	x25, #0
	csel	x8, x27, x25, eq
Lloh390:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh391:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	stp	x26, x24, [sp, #24]
	stp	x22, x23, [sp, #8]
	str	x8, [sp]
Lloh392:
	adrp	x2, l__unnamed_cfstring_.400@PAGE
Lloh393:
	add	x2, x2, l__unnamed_cfstring_.400@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x27, _gCaptureProbeSummary@PAGE
	ldr	x8, [x27, _gCaptureProbeSummary@PAGEOFF]
	str	x0, [x27, _gCaptureProbeSummary@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x27, _gCaptureProbeSummary@PAGEOFF]
	str	x8, [sp]
Lloh394:
	adrp	x0, l__unnamed_cfstring_.403@PAGE
Lloh395:
	add	x0, x0, l__unnamed_cfstring_.403@PAGEOFF
	bl	_rl_log
	mov	x0, x24
	bl	_objc_release
	mov	x0, x26
	mov	x26, x27
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [x19, _gWin@PAGEOFF]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.377@PAGE
	adrp	x21, _gLayer@PAGE
LBB11_30:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x21, _gLayer@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x19, LBB11_33
; %bb.31:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x23, x0
	cbz	x20, LBB11_34
LBB11_32:
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x22, x0
	b	LBB11_35
LBB11_33:
	mov	x23, #0                         ; =0x0
	cbnz	x20, LBB11_32
LBB11_34:
	mov	x22, #0                         ; =0x0
LBB11_35:
Lloh396:
	adrp	x21, _gCaptureWinSetter@PAGE
Lloh397:
	add	x21, x21, _gCaptureWinSetter@PAGEOFF
	mov	x0, x23
	mov	x1, x21
	bl	_sc_find_bool_setter
Lloh398:
	adrp	x24, _gCaptureMethod@PAGE
Lloh399:
	add	x24, x24, _gCaptureMethod@PAGEOFF
	cbz	w0, LBB11_44
; %bb.36:
	mov	w25, #1                         ; =0x1
Ltmp524:
	str	x25, [sp]
Lloh400:
	adrp	x1, _gCaptureWinSetter@PAGE
Lloh401:
	add	x1, x1, _gCaptureWinSetter@PAGEOFF
	mov	x0, x23
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp525:
LBB11_37:
Ltmp527:
Lloh402:
	adrp	x0, l_.str.379@PAGE
Lloh403:
	add	x0, x0, l_.str.379@PAGEOFF
	bl	_rl_sel
Ltmp528:
; %bb.38:
Ltmp529:
	str	x0, [sp]
Lloh404:
	adrp	x1, l_.str.378@PAGE
Lloh405:
	add	x1, x1, l_.str.378@PAGEOFF
	mov	x0, x23
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp530:
; %bb.39:
	tbnz	w0, #0, LBB11_45
; %bb.40:
Ltmp533:
Lloh406:
	adrp	x0, l_.str.380@PAGE
Lloh407:
	add	x0, x0, l_.str.380@PAGEOFF
	bl	_rl_sel
Ltmp534:
; %bb.41:
Ltmp535:
	str	x0, [sp]
Lloh408:
	adrp	x1, l_.str.378@PAGE
Lloh409:
	add	x1, x1, l_.str.378@PAGEOFF
	mov	x0, x23
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp536:
; %bb.42:
	tbnz	w0, #0, LBB11_46
; %bb.43:
	tbnz	w25, #0, LBB11_64
LBB11_44:
	mov	w23, #0                         ; =0x0
	b	LBB11_48
LBB11_45:
Ltmp531:
Lloh410:
	adrp	x1, l_.str.379@PAGE
Lloh411:
	add	x1, x1, l_.str.379@PAGEOFF
	mov	x0, x23
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp532:
	b	LBB11_47
LBB11_46:
Ltmp537:
Lloh412:
	adrp	x1, l_.str.380@PAGE
Lloh413:
	add	x1, x1, l_.str.380@PAGEOFF
	mov	x0, x23
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp538:
LBB11_47:
	mov	x23, x0
	tbnz	w25, #0, LBB11_50
LBB11_48:
Lloh414:
	adrp	x1, _gCaptureLayerSetter@PAGE
Lloh415:
	add	x1, x1, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x22
	bl	_sc_find_bool_setter
	cbz	w0, LBB11_54
; %bb.49:
Ltmp540:
	mov	w8, #1                          ; =0x1
	str	x8, [sp]
Lloh416:
	adrp	x1, _gCaptureLayerSetter@PAGE
Lloh417:
	add	x1, x1, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x22
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp541:
LBB11_50:
	tbz	w23, #0, LBB11_64
; %bb.51:
	adrp	x8, _gCaptureUsedField@PAGE
	ldrb	w22, [x8, _gCaptureUsedField@PAGEOFF]
	mov	w23, #1                         ; =0x1
	b	LBB11_65
LBB11_52:
Ltmp542:
	cmp	w1, #1
	b.ne	LBB11_76
; %bb.53:
	bl	_objc_begin_catch
	adrp	x8, _gCaptureLayerSetter@PAGE
	strb	wzr, [x8, _gCaptureLayerSetter@PAGEOFF]
	bl	_objc_end_catch
LBB11_54:
	mov	w22, #1                         ; =0x1
	mov	w0, #1                          ; =0x1
	bl	_sc_add_secure_field
	adrp	x8, _gCaptureUsedField@PAGE
	ldrb	w8, [x8, _gCaptureUsedField@PAGEOFF]
	cmp	w8, #1
	b.eq	LBB11_65
; %bb.55:
Lloh418:
	adrp	x0, _gCaptureMethod@PAGE
Lloh419:
	add	x0, x0, _gCaptureMethod@PAGEOFF
Lloh420:
	adrp	x1, l_.str.385@PAGE
Lloh421:
	add	x1, x1, l_.str.385@PAGEOFF
	mov	w2, #160                        ; =0xa0
	mov	w3, #160                        ; =0xa0
	bl	___strlcpy_chk
	b	LBB11_73
LBB11_56:
Ltmp526:
	cmp	w1, #1
	b.ne	LBB11_76
; %bb.57:
	bl	_objc_begin_catch
	adrp	x8, _gCaptureWinSetter@PAGE
	strb	wzr, [x8, _gCaptureWinSetter@PAGEOFF]
	bl	_objc_end_catch
	mov	w25, #0                         ; =0x0
	b	LBB11_37
LBB11_58:
Ltmp518:
	b	LBB11_60
LBB11_59:
Ltmp523:
LBB11_60:
	cmp	w1, #1
	b.ne	LBB11_76
; %bb.61:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x26, #0                         ; =0x0
	b	LBB11_26
LBB11_62:
Ltmp539:
	cmp	w1, #1
	b.ne	LBB11_76
; %bb.63:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	tbz	w25, #0, LBB11_44
LBB11_64:
	mov	w0, #1                          ; =0x1
	bl	_sc_add_secure_field
	mov	w23, #0                         ; =0x0
	adrp	x8, _gCaptureUsedField@PAGE
	ldrb	w22, [x8, _gCaptureUsedField@PAGEOFF]
LBB11_65:
	mov	w8, #1                          ; =0x1
	strb	w8, [x28, _gCaptureProtectedActive@PAGEOFF]
	adrp	x8, _gCaptureWinSetter@PAGE
	ldrb	w8, [x8, _gCaptureWinSetter@PAGEOFF]
	cbz	w8, LBB11_68
; %bb.66:
	cbz	w22, LBB11_68
; %bb.67:
Lloh422:
	adrp	x0, _gCaptureMethod@PAGE
Lloh423:
	add	x0, x0, _gCaptureMethod@PAGEOFF
	str	x21, [sp]
Lloh424:
	adrp	x2, l_.str.381@PAGE
Lloh425:
	add	x2, x2, l_.str.381@PAGEOFF
	b	LBB11_72
LBB11_68:
	cbz	w8, LBB11_70
; %bb.69:
	mov	x8, x23
	and	x8, x8, #0x1
Lloh426:
	adrp	x0, _gCaptureMethod@PAGE
Lloh427:
	add	x0, x0, _gCaptureMethod@PAGEOFF
	stp	x21, x8, [sp]
Lloh428:
	adrp	x2, l_.str.382@PAGE
Lloh429:
	add	x2, x2, l_.str.382@PAGEOFF
	b	LBB11_72
LBB11_70:
	adrp	x8, _gCaptureLayerSetter@PAGE
	ldrb	w8, [x8, _gCaptureLayerSetter@PAGEOFF]
	cbz	w8, LBB11_74
; %bb.71:
Lloh430:
	adrp	x8, _gCaptureLayerSetter@PAGE
Lloh431:
	add	x8, x8, _gCaptureLayerSetter@PAGEOFF
Lloh432:
	adrp	x0, _gCaptureMethod@PAGE
Lloh433:
	add	x0, x0, _gCaptureMethod@PAGEOFF
	str	x8, [sp]
Lloh434:
	adrp	x2, l_.str.383@PAGE
Lloh435:
	add	x2, x2, l_.str.383@PAGEOFF
LBB11_72:
	mov	w1, #160                        ; =0xa0
	bl	_snprintf
LBB11_73:
	ldrb	w8, [x28, _gCaptureProtectedActive@PAGEOFF]
Lloh436:
	adrp	x9, l_.str.390@PAGE
Lloh437:
	add	x9, x9, l_.str.390@PAGEOFF
Lloh438:
	adrp	x10, l_.str.389@PAGE
Lloh439:
	add	x10, x10, l_.str.389@PAGEOFF
	cmp	w8, #0
	csel	x9, x10, x9, ne
	ldr	x10, [x26, _gCaptureProbeSummary@PAGEOFF]
Lloh440:
	adrp	x11, l__unnamed_cfstring_.51@PAGE
Lloh441:
	add	x11, x11, l__unnamed_cfstring_.51@PAGEOFF
	cmp	x10, #0
	csel	x10, x11, x10, eq
	str	x10, [sp, #32]
	and	x10, x23, #0x1
	stp	x24, x10, [sp, #16]
	stp	x9, x8, [sp]
Lloh442:
	adrp	x0, l__unnamed_cfstring_.388@PAGE
Lloh443:
	add	x0, x0, l__unnamed_cfstring_.388@PAGEOFF
	bl	_rl_log
	ldrb	w21, [x28, _gCaptureProtectedActive@PAGEOFF]
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	b	LBB11_10
LBB11_74:
	cbz	w22, LBB11_73
; %bb.75:
	mov	w8, #100                        ; =0x64
	strh	w8, [x24, #16]
Lloh444:
	adrp	x8, l_.str.384@PAGE
Lloh445:
	add	x8, x8, l_.str.384@PAGEOFF
Lloh446:
	ldr	q0, [x8]
	str	q0, [x24]
	b	LBB11_73
LBB11_76:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh374, Lloh375
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpLdr	Lloh378, Lloh379
	.loh AdrpAdd	Lloh384, Lloh385
	.loh AdrpAdd	Lloh382, Lloh383
	.loh AdrpAdd	Lloh380, Lloh381
	.loh AdrpAdd	Lloh386, Lloh387
	.loh AdrpAdd	Lloh394, Lloh395
	.loh AdrpAdd	Lloh392, Lloh393
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpLdr	Lloh388, Lloh389
	.loh AdrpAdd	Lloh398, Lloh399
	.loh AdrpAdd	Lloh396, Lloh397
	.loh AdrpAdd	Lloh400, Lloh401
	.loh AdrpAdd	Lloh402, Lloh403
	.loh AdrpAdd	Lloh404, Lloh405
	.loh AdrpAdd	Lloh406, Lloh407
	.loh AdrpAdd	Lloh408, Lloh409
	.loh AdrpAdd	Lloh410, Lloh411
	.loh AdrpAdd	Lloh412, Lloh413
	.loh AdrpAdd	Lloh414, Lloh415
	.loh AdrpAdd	Lloh416, Lloh417
	.loh AdrpAdd	Lloh420, Lloh421
	.loh AdrpAdd	Lloh418, Lloh419
	.loh AdrpAdd	Lloh424, Lloh425
	.loh AdrpAdd	Lloh422, Lloh423
	.loh AdrpAdd	Lloh428, Lloh429
	.loh AdrpAdd	Lloh426, Lloh427
	.loh AdrpAdd	Lloh434, Lloh435
	.loh AdrpAdd	Lloh432, Lloh433
	.loh AdrpAdd	Lloh430, Lloh431
	.loh AdrpAdd	Lloh442, Lloh443
	.loh AdrpAdd	Lloh440, Lloh441
	.loh AdrpAdd	Lloh438, Lloh439
	.loh AdrpAdd	Lloh436, Lloh437
	.loh AdrpAddLdr	Lloh444, Lloh445, Lloh446
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp516-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp516
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp516-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp517-Ltmp516                ;   Call between Ltmp516 and Ltmp517
	.uleb128 Ltmp518-Lfunc_begin2           ;     jumps to Ltmp518
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp519-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp522-Ltmp519                ;   Call between Ltmp519 and Ltmp522
	.uleb128 Ltmp523-Lfunc_begin2           ;     jumps to Ltmp523
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp522-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp524-Ltmp522                ;   Call between Ltmp522 and Ltmp524
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp524-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Ltmp525-Ltmp524                ;   Call between Ltmp524 and Ltmp525
	.uleb128 Ltmp526-Lfunc_begin2           ;     jumps to Ltmp526
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp527-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Ltmp538-Ltmp527                ;   Call between Ltmp527 and Ltmp538
	.uleb128 Ltmp539-Lfunc_begin2           ;     jumps to Ltmp539
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp538-Lfunc_begin2           ; >> Call Site 7 <<
	.uleb128 Ltmp540-Ltmp538                ;   Call between Ltmp538 and Ltmp540
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp540-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp541-Ltmp540                ;   Call between Ltmp540 and Ltmp541
	.uleb128 Ltmp542-Lfunc_begin2           ;     jumps to Ltmp542
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp541-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Lfunc_end2-Ltmp541             ;   Call between Ltmp541 and Lfunc_end2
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
Ltmp1325:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1325
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_capture_protection ; -- Begin function script_canvas_capture_protection
	.p2align	2
_script_canvas_capture_protection:      ; @script_canvas_capture_protection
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
Lloh447:
	adrp	x8, _gCaptureProtection@PAGE
Lloh448:
	ldr	x8, [x8, _gCaptureProtection@PAGEOFF]
Lloh449:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh450:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1326
	brk	#0xc471
Ltmp1326:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh449, Lloh450
	.loh AdrpLdr	Lloh447, Lloh448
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
Lloh451:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh452:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	bl	_objc_msgSend
	adrp	x9, _gOwner@PAGE
	ldr	x8, [x9, _gOwner@PAGEOFF]
	str	x0, [x9, _gOwner@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1327
	brk	#0xc471
Ltmp1327:
	b	_objc_release
	.loh AdrpLdr	Lloh451, Lloh452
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
Lloh453:
	adrp	x8, _gOwner@PAGE
Lloh454:
	ldr	x8, [x8, _gOwner@PAGEOFF]
Lloh455:
	adrp	x9, l__unnamed_cfstring_.51@PAGE
Lloh456:
	add	x9, x9, l__unnamed_cfstring_.51@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1328
	brk	#0xc471
Ltmp1328:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh455, Lloh456
	.loh AdrpLdr	Lloh453, Lloh454
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_show             ; -- Begin function script_canvas_show
	.p2align	2
_script_canvas_show:                    ; @script_canvas_show
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #224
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
	mov	x19, x0
Lloh457:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh458:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh459:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh460:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
	cbz	x0, LBB15_3
; %bb.1:
	str	xzr, [x19]
	ldr	w8, [x8]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB15_4
; %bb.2:
	mov	w20, #0                         ; =0x0
Lloh461:
	adrp	x8, l__unnamed_cfstring_.54@PAGE
Lloh462:
	add	x8, x8, l__unnamed_cfstring_.54@PAGEOFF
	str	x8, [x19]
	b	LBB15_107
LBB15_3:
	ldr	w8, [x8]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB15_106
LBB15_4:
Lloh463:
	adrp	x8, _gWin@PAGE
Lloh464:
	ldr	x8, [x8, _gWin@PAGEOFF]
	adrp	x20, _gRoot@PAGE
	ldr	x9, [x20, _gRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB15_91
; %bb.5:
Ltmp543:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Ltmp544:
; %bb.6:
Lloh465:
	adrp	x8, _gWinIsPassive@PAGE
	strb	wzr, [x8, _gWinIsPassive@PAGEOFF]
Lloh466:
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	wzr, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp546:
Lloh467:
	adrp	x0, l__unnamed_cfstring_.617@PAGE
Lloh468:
	add	x0, x0, l__unnamed_cfstring_.617@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp547:
; %bb.7:
	cbz	x0, LBB15_22
; %bb.8:
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.619@PAGE
Lloh470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.619@PAGEOFF]
Ltmp548:
	bl	_objc_msgSend
Ltmp549:
; %bb.9:
	mov	x22, x0
	bl	_objc_retain
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	cbz	x2, LBB15_12
; %bb.10:
Lloh471:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.621@PAGE
Lloh472:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
Ltmp550:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp551:
; %bb.11:
	mov	x21, x0
	b	LBB15_16
LBB15_12:
Lloh473:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh474:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh476:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
Ltmp552:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp553:
; %bb.13:
	mov	x23, x0
Lloh477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.626@PAGE
Lloh478:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.626@PAGEOFF]
Ltmp554:
	bl	_objc_msgSend
Ltmp555:
; %bb.14:
Lloh479:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh480:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
Ltmp556:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp557:
; %bb.15:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	mov	x22, x23
LBB15_16:
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB15_22
; %bb.17:
	mov	w8, #1                          ; =0x1
	adrp	x9, _gWinIsPassive@PAGE
	strb	w8, [x9, _gWinIsPassive@PAGEOFF]
	b	LBB15_31
LBB15_18:
Ltmp545:
	b	LBB15_256
LBB15_19:
Ltmp558:
	mov	x22, x1
	mov	x21, x0
	cmp	w22, #1
	b.ne	LBB15_257
; %bb.20:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp559:
	str	x21, [sp]
Lloh481:
	adrp	x0, l__unnamed_cfstring_.629@PAGE
Lloh482:
	add	x0, x0, l__unnamed_cfstring_.629@PAGEOFF
	bl	_rl_log
Ltmp560:
; %bb.21:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
LBB15_22:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGE
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	cbz	x8, LBB15_26
; %bb.23:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGEOFF]
Ltmp562:
	bl	_objc_alloc
Ltmp563:
; %bb.24:
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.621@PAGE
Lloh484:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
Ltmp564:
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp565:
; %bb.25:
	mov	x21, x0
	cbnz	x0, LBB15_31
LBB15_26:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.630@PAGEOFF]
Ltmp566:
	bl	_objc_alloc
Ltmp567:
; %bb.27:
	mov	x21, x0
Lloh485:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh486:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh487:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh488:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
Ltmp568:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp569:
; %bb.28:
	mov	x22, x0
Lloh489:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.626@PAGE
Lloh490:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.626@PAGEOFF]
Ltmp570:
	bl	_objc_msgSend
Ltmp571:
; %bb.29:
Lloh491:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh492:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
Ltmp572:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp573:
; %bb.30:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB15_134
LBB15_31:
Lloh493:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGE
Lloh494:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGEOFF]
Lloh495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh496:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
Ltmp575:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp576:
; %bb.32:
	mov	x22, x0
Lloh497:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh498:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp577:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	_objc_msgSend
Ltmp578:
; %bb.33:
	mov	x0, x22
	bl	_objc_release
Lloh499:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.632@PAGE
Lloh500:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.632@PAGEOFF]
Ltmp579:
	mov	x0, x21
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp580:
; %bb.34:
Lloh501:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh502:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh503:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh504:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.634@PAGE
Lloh505:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.634@PAGEOFF]
Ltmp581:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp582:
; %bb.35:
Lloh506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh507:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Ltmp583:
	mov	x0, x21
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp584:
; %bb.36:
Lloh508:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh509:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp585:
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp586:
; %bb.37:
	adrp	x8, _gWinIsPassive@PAGE
	ldrb	w8, [x8, _gWinIsPassive@PAGEOFF]
	tbnz	w8, #0, LBB15_56
; %bb.38:
Ltmp587:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp588:
; %bb.39:
	mov	x22, x0
	cbz	x0, LBB15_54
; %bb.40:
Lloh510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh511:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp589:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp590:
; %bb.41:
	cbz	x0, LBB15_54
; %bb.42:
Ltmp591:
	str	x0, [sp]
Lloh512:
	adrp	x0, l_.str.669@PAGE
Lloh513:
	add	x0, x0, l_.str.669@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Ltmp592:
; %bb.43:
Ltmp593:
Lloh514:
	adrp	x0, l_.str.670@PAGE
Lloh515:
	add	x0, x0, l_.str.670@PAGEOFF
	bl	_rl_fn
Ltmp594:
; %bb.44:
	mov	x27, x20
	mov	w20, #0                         ; =0x0
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	cbz	x8, LBB15_55
; %bb.45:
	mov	x28, x0
	cbz	x0, LBB15_55
; %bb.46:
Ltmp595:
Lloh516:
	adrp	x0, l_.str.671@PAGE
Lloh517:
	add	x0, x0, l_.str.671@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp596:
; %bb.47:
Ltmp597:
Lloh518:
	adrp	x0, l_.str.672@PAGE
Lloh519:
	add	x0, x0, l_.str.672@PAGEOFF
	bl	_rl_sel
Ltmp598:
; %bb.48:
Ltmp599:
	mov	x20, x0
Lloh520:
	adrp	x0, l_.str.673@PAGE
Lloh521:
	add	x0, x0, l_.str.673@PAGEOFF
	bl	_rl_cstr
Ltmp600:
; %bb.49:
Ltmp601:
	stp	x28, x0, [sp, #16]
	ldp	x9, x8, [sp, #80]               ; 16-byte Folded Reload
	stp	x8, x9, [sp]
Lloh522:
	adrp	x0, l_.str.674@PAGE
Lloh523:
	add	x0, x0, l_.str.674@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Ltmp602:
; %bb.50:
Ltmp603:
Lloh524:
	adrp	x0, l_.str.675@PAGE
Lloh525:
	add	x0, x0, l_.str.675@PAGEOFF
	bl	_rl_cstr
Ltmp604:
; %bb.51:
Ltmp605:
	stp	x28, x0, [sp, #16]
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stp	x8, x20, [sp]
Lloh526:
	adrp	x0, l_.str.674@PAGE
Lloh527:
	add	x0, x0, l_.str.674@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp606:
; %bb.52:
Ltmp607:
	ldp	x9, x8, [sp, #80]               ; 16-byte Folded Reload
	stp	x9, x0, [sp, #8]
	str	x8, [sp]
Lloh528:
	adrp	x0, l__unnamed_cfstring_.678@PAGE
Lloh529:
	add	x0, x0, l__unnamed_cfstring_.678@PAGEOFF
	bl	_rl_log
Ltmp608:
; %bb.53:
	mov	w20, #1                         ; =0x1
	b	LBB15_55
LBB15_54:
	mov	x27, x20
	mov	w20, #0                         ; =0x0
LBB15_55:
	mov	x0, x22
	bl	_objc_release
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	w20, [x8, _gWinForcedHitTestNil@PAGEOFF]
	mov	x20, x27
LBB15_56:
Lloh530:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.635@PAGE
Lloh531:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.635@PAGEOFF]
Ltmp609:
	bl	_objc_alloc
Ltmp610:
; %bb.57:
	mov	x22, x0
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.626@PAGE
Lloh533:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.626@PAGEOFF]
Ltmp611:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
Ltmp612:
; %bb.58:
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh535:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
Ltmp613:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp614:
; %bb.59:
	mov	x22, x0
	cbz	x0, LBB15_132
; %bb.60:
Lloh536:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGE
Lloh537:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGEOFF]
Ltmp615:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp616:
; %bb.61:
Ltmp617:
	mov	x23, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
Ltmp618:
; %bb.62:
	mov	x0, x23
	bl	_objc_release
Ltmp619:
	mov	x0, x22
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp620:
; %bb.63:
Ltmp621:
	mov	x0, x22
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp622:
; %bb.64:
Lloh538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.640@PAGE
Lloh539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.640@PAGEOFF]
Ltmp623:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp624:
; %bb.65:
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp625:
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Ltmp626:
; %bb.66:
	mov	x0, x21
	bl	_objc_retain
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	x21, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_retain
	ldr	x0, [x20, _gRoot@PAGEOFF]
	str	x22, [x20, _gRoot@PAGEOFF]
	bl	_objc_release
Ltmp627:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
Ltmp628:
; %bb.67:
Lloh542:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh543:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh544:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh545:
	adrp	x8, _gBounds.3@PAGE
	str	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp630:
	mov	x0, x22
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp631:
; %bb.68:
	mov	x0, x21
	bl	_objc_retain
	adrp	x25, _gWinRemoteClass@PAGE
	ldr	x0, [x25, _gWinRemoteClass@PAGEOFF]
	str	xzr, [x25, _gWinRemoteClass@PAGEOFF]
	bl	_objc_release
	adrp	x27, _gWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp632:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp633:
; %bb.69:
	mov	x23, x0
	cbz	x0, LBB15_88
; %bb.70:
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp634:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp635:
; %bb.71:
	cbz	x0, LBB15_88
; %bb.72:
Ltmp636:
	str	x0, [sp]
Lloh548:
	adrp	x0, l_.str.669@PAGE
Lloh549:
	add	x0, x0, l_.str.669@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp637:
; %bb.73:
	mov	x24, x0
	cbz	x0, LBB15_88
; %bb.74:
Ltmp638:
	str	x24, [sp]
Lloh550:
	adrp	x0, l_.str.397@PAGE
Lloh551:
	add	x0, x0, l_.str.397@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp639:
; %bb.75:
Ltmp640:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp641:
; %bb.76:
	ldr	x8, [x25, _gWinRemoteClass@PAGEOFF]
	str	x0, [x25, _gWinRemoteClass@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp642:
Lloh552:
	adrp	x0, l_.str.671@PAGE
Lloh553:
	add	x0, x0, l_.str.671@PAGEOFF
	bl	_rl_sel
Ltmp643:
; %bb.77:
Ltmp644:
	mov	x25, x0
	stp	x24, x0, [sp]
Lloh554:
	adrp	x0, l_.str.681@PAGE
Lloh555:
	add	x0, x0, l_.str.681@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp645:
; %bb.78:
	cbz	x0, LBB15_80
; %bb.79:
Ltmp646:
	str	x0, [sp]
Lloh556:
	adrp	x0, l_.str.682@PAGE
Lloh557:
	add	x0, x0, l_.str.682@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp647:
LBB15_80:
Ltmp648:
Lloh558:
	adrp	x0, l_.str.683@PAGE
Lloh559:
	add	x0, x0, l_.str.683@PAGEOFF
	bl	_rl_class
Ltmp649:
; %bb.81:
	cbz	x0, LBB15_85
; %bb.82:
Ltmp650:
	stp	x0, x25, [sp]
Lloh560:
	adrp	x0, l_.str.681@PAGE
Lloh561:
	add	x0, x0, l_.str.681@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp651:
; %bb.83:
	cbz	x0, LBB15_85
; %bb.84:
Ltmp652:
	str	x0, [sp]
Lloh562:
	adrp	x0, l_.str.682@PAGE
Lloh563:
	add	x0, x0, l_.str.682@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp653:
LBB15_85:
Ltmp654:
Lloh564:
	adrp	x0, l_.str.685@PAGE
Lloh565:
	add	x0, x0, l_.str.685@PAGEOFF
	bl	_rl_cstr
Ltmp655:
; %bb.86:
Ltmp656:
	stp	x24, x0, [sp]
Lloh566:
	adrp	x0, l_.str.684@PAGE
Lloh567:
	add	x0, x0, l_.str.684@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp657:
; %bb.87:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB15_88:
Lloh568:
	adrp	x27, l__unnamed_cfstring_.688@PAGE
Lloh569:
	add	x27, x27, l__unnamed_cfstring_.688@PAGEOFF
	str	x27, [sp, #104]
Ltmp658:
	add	x1, sp, #104
	mov	x0, x21
	bl	_sc_probe_remote_hit_test
Ltmp659:
; %bb.89:
	mov	x25, x0
	ldr	x24, [sp, #104]
	mov	x0, x24
	bl	_objc_retain
	adrp	x26, _gWinRemoteHitTestNil@PAGE
	strb	w25, [x26, _gWinRemoteHitTestNil@PAGEOFF]
	cmp	x24, #0
	csel	x25, x27, x24, eq
	mov	x0, x25
	bl	_objc_retain
	adrp	x28, _gWinHitTestTarget@PAGE
	ldr	x0, [x28, _gWinHitTestTarget@PAGEOFF]
	str	x25, [x28, _gWinHitTestTarget@PAGEOFF]
	bl	_objc_release
Lloh570:
	adrp	x8, _gWinRemoteClass@PAGE
Lloh571:
	ldr	x8, [x8, _gWinRemoteClass@PAGEOFF]
	cmp	x8, #0
	csel	x8, x27, x8, eq
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w9, [x9, _gWinIsPassive@PAGEOFF]
	adrp	x10, _gWinForcedHitTestNil@PAGE
	ldrb	w10, [x10, _gWinForcedHitTestNil@PAGEOFF]
	ldrb	w11, [x26, _gWinRemoteHitTestNil@PAGEOFF]
	ldr	x12, [x28, _gWinHitTestTarget@PAGEOFF]
Ltmp660:
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh572:
	adrp	x0, l__unnamed_cfstring_.691@PAGE
Lloh573:
	add	x0, x0, l__unnamed_cfstring_.691@PAGEOFF
	bl	_rl_log
Ltmp661:
; %bb.90:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB15_91:
	adrp	x24, _gNativeReady@PAGE
	ldrb	w8, [x24, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB15_99
LBB15_92:
	adrp	x20, _gShown@PAGE
	ldrb	w19, [x20, _gShown@PAGEOFF]
Lloh574:
	adrp	x8, _gWin@PAGE
Lloh575:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh577:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	w8, #1                          ; =0x1
	strb	w8, [x20, _gShown@PAGEOFF]
	ldrb	w8, [x24, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB15_94
; %bb.93:
	mov	w0, #0                          ; =0x0
	bl	_sc_refresh_capture_state
LBB15_94:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	tbnz	w8, #0, LBB15_97
; %bb.95:
Lloh578:
	adrp	x8, _gDisplayLink@PAGE
Lloh579:
	ldr	x0, [x8, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB15_97
; %bb.96:
Lloh580:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh581:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp824:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp825:
LBB15_97:
	mov	w20, #1                         ; =0x1
	tbnz	w19, #0, LBB15_107
; %bb.98:
Lloh582:
	adrp	x19, _gRenderLock@PAGE
Lloh583:
	add	x19, x19, _gRenderLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh584:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh585:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh586:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh587:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh588:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh589:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh590:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh591:
	adrp	x8, _gNeedsDraw@PAGE
	strb	w20, [x8, _gNeedsDraw@PAGEOFF]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	b	LBB15_107
LBB15_99:
Lloh592:
	adrp	x8, _g_rl_ready@GOTPAGE
Lloh593:
	ldr	x8, [x8, _g_rl_ready@GOTPAGEOFF]
Lloh594:
	ldr	w8, [x8]
Lloh595:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh596:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh597:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB15_108
; %bb.100:
Lloh598:
	adrp	x22, l__unnamed_cfstring_.708@PAGE
Lloh599:
	add	x22, x22, l__unnamed_cfstring_.708@PAGEOFF
LBB15_101:
	mov	x0, x22
	bl	_objc_retain
LBB15_102:
	cbz	x19, LBB15_104
; %bb.103:
Lloh600:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh601:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	cmp	x22, #0
	csel	x0, x8, x22, eq
	bl	_objc_retainAutorelease
	str	x0, [x19]
LBB15_104:
Lloh602:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh603:
	adrp	x8, _gWin@PAGE
Lloh604:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh605:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh606:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp821:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp822:
LBB15_105:
	mov	x0, x22
	bl	_objc_release
LBB15_106:
	mov	w20, #0                         ; =0x0
LBB15_107:
	mov	x0, x20
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #160]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #144]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #128]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #112]              ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
LBB15_108:
Lloh607:
	adrp	x8, _gWin@PAGE
Lloh608:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh609:
	adrp	x22, l__unnamed_cfstring_.711@PAGE
Lloh610:
	add	x22, x22, l__unnamed_cfstring_.711@PAGEOFF
	cbz	x8, LBB15_101
; %bb.109:
	ldr	x8, [x20, _gRoot@PAGEOFF]
	cbz	x8, LBB15_101
; %bb.110:
	adrp	x8, _gRecordMode@PAGE
	ldr	x9, [x8, _gRecordMode@PAGEOFF]
	cbnz	x9, LBB15_112
; %bb.111:
Lloh611:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh612:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x9, [x8, _gRecordMode@PAGEOFF]
LBB15_112:
	adrp	x9, _gCaptureProtection@PAGE
	ldr	x8, [x9, _gCaptureProtection@PAGEOFF]
	cbnz	x8, LBB15_114
; %bb.113:
Lloh613:
	adrp	x8, l__unnamed_cfstring_.30@PAGE
Lloh614:
	add	x8, x8, l__unnamed_cfstring_.30@PAGEOFF
	str	x8, [x9, _gCaptureProtection@PAGEOFF]
LBB15_114:
	adrp	x21, _gBounds.2@PAGE
	ldr	d8, [x21, _gBounds.2@PAGEOFF]
Lloh615:
	adrp	x22, l__unnamed_cfstring_.714@PAGE
Lloh616:
	add	x22, x22, l__unnamed_cfstring_.714@PAGEOFF
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.lt	LBB15_101
; %bb.115:
	adrp	x23, _gBounds.3@PAGE
	ldr	d9, [x23, _gBounds.3@PAGEOFF]
	fcmp	d9, d0
	b.lt	LBB15_101
; %bb.116:
Ltmp673:
	bl	_sc_device_max_fps
Ltmp674:
; %bb.117:
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
	fcvtas	x9, d8
	adrp	x10, _gBufW@PAGE
	str	w9, [x10, _gBufW@PAGEOFF]
	fcvtas	x8, d9
	adrp	x11, _gBufH@PAGE
	str	w8, [x11, _gBufH@PAGEOFF]
	cmp	w9, #0
	b.gt	LBB15_119
; %bb.118:
	mov	w9, #1                          ; =0x1
	str	w9, [x10, _gBufW@PAGEOFF]
LBB15_119:
	cmp	w8, #0
	b.gt	LBB15_121
; %bb.120:
	mov	w8, #1                          ; =0x1
	str	w8, [x11, _gBufH@PAGEOFF]
LBB15_121:
	lsl	w9, w9, #2
	adrp	x10, _gBufStride@PAGE
	str	w9, [x10, _gBufStride@PAGEOFF]
	mov	w10, w8
	umull	x8, w8, w9
	adrp	x25, _gSlotSize@PAGE
	str	x8, [x25, _gSlotSize@PAGEOFF]
	lsl	x8, x8, #1
	umaddl	x8, w10, w9, x8
	adrp	x27, _gShmTotal@PAGE
	str	x8, [x27, _gShmTotal@PAGEOFF]
Lloh617:
	adrp	x8, _gCanvasSeq@PAGE
Lloh618:
	add	x8, x8, _gCanvasSeq@PAGEOFF
	mov	w9, #1                          ; =0x1
	ldaddal	w9, w20, [x8]
Ltmp676:
	bl	_getpid
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp677:
; %bb.122:
	add	w9, w20, #1
Ltmp678:
Lloh619:
	adrp	x8, _gShmPath@PAGE
Lloh620:
	add	x8, x8, _gShmPath@PAGEOFF
Lloh621:
	adrp	x4, l_.str.715@PAGE
Lloh622:
	add	x4, x4, l_.str.715@PAGEOFF
	stp	x0, x9, [sp]
	mov	x0, x8
	mov	w1, #200                        ; =0xc8
	mov	w2, #0                          ; =0x0
	mov	w3, #200                        ; =0xc8
	bl	___snprintf_chk
Ltmp679:
; %bb.123:
Lloh623:
	adrp	x20, _gShmPath@PAGE
Lloh624:
	add	x20, x20, _gShmPath@PAGEOFF
	mov	x0, x20
	bl	_unlink
Ltmp680:
	mov	w8, #438                        ; =0x1b6
	str	x8, [sp]
	mov	x0, x20
	mov	w1, #1538                       ; =0x602
	bl	_open
Ltmp681:
; %bb.124:
	adrp	x28, _gShmFD@PAGE
	str	w0, [x28, _gShmFD@PAGEOFF]
	tbnz	w0, #31, LBB15_137
; %bb.125:
Ltmp682:
	mov	w1, #438                        ; =0x1b6
	bl	_fchmod
Ltmp683:
; %bb.126:
	ldr	w0, [x28, _gShmFD@PAGEOFF]
	ldr	x1, [x27, _gShmTotal@PAGEOFF]
Ltmp684:
	bl	_ftruncate
Ltmp685:
; %bb.127:
	cbz	w0, LBB15_140
; %bb.128:
Lloh625:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh626:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp686:
	bl	___error
Ltmp687:
; %bb.129:
Lloh627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh628:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	ldr	w8, [x0]
Ltmp688:
	str	x8, [sp]
Lloh629:
	adrp	x2, l__unnamed_cfstring_.721@PAGE
Lloh630:
	add	x2, x2, l__unnamed_cfstring_.721@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp689:
; %bb.130:
	mov	x22, x0
	bl	_objc_autorelease
	ldr	w0, [x28, _gShmFD@PAGEOFF]
Ltmp690:
	bl	_close
Ltmp691:
LBB15_131:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x28, _gShmFD@PAGEOFF]
Lloh631:
	adrp	x0, _gShmPath@PAGE
Lloh632:
	add	x0, x0, _gShmPath@PAGEOFF
	bl	_unlink
	b	LBB15_101
LBB15_132:
Ltmp662:
Lloh633:
	adrp	x0, l__unnamed_cfstring_.638@PAGE
Lloh634:
	add	x0, x0, l__unnamed_cfstring_.638@PAGEOFF
	bl	_sc_error
Ltmp663:
; %bb.133:
	mov	x0, x21
	bl	_objc_release
	b	LBB15_135
LBB15_134:
Ltmp665:
Lloh635:
	adrp	x0, l__unnamed_cfstring_.57@PAGE
Lloh636:
	add	x0, x0, l__unnamed_cfstring_.57@PAGEOFF
	bl	_sc_error
Ltmp666:
LBB15_135:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
	cbz	x19, LBB15_106
LBB15_136:
Lloh637:
	adrp	x8, _gLastError@PAGE
Lloh638:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh639:
	adrp	x9, l__unnamed_cfstring_.57@PAGE
Lloh640:
	add	x9, x9, l__unnamed_cfstring_.57@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	bl	_objc_retainAutorelease
	mov	w20, #0                         ; =0x0
	str	x0, [x19]
	b	LBB15_107
LBB15_137:
Lloh641:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh642:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp811:
	bl	___error
Ltmp812:
; %bb.138:
Lloh643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	ldr	w8, [x0]
Ltmp813:
	stp	x20, x8, [sp]
Lloh645:
	adrp	x2, l__unnamed_cfstring_.718@PAGE
Lloh646:
	add	x2, x2, l__unnamed_cfstring_.718@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp814:
; %bb.139:
	mov	x22, x0
	bl	_objc_autorelease
	b	LBB15_101
LBB15_140:
	ldr	x1, [x27, _gShmTotal@PAGEOFF]
	ldr	w4, [x28, _gShmFD@PAGEOFF]
Ltmp692:
	mov	x0, #0                          ; =0x0
	mov	w2, #3                          ; =0x3
	mov	w3, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_mmap
Ltmp693:
; %bb.141:
	adrp	x22, _gShmLocal@PAGE
	str	x0, [x22, _gShmLocal@PAGEOFF]
	cmn	x0, #1
	b.eq	LBB15_149
; %bb.142:
	ldr	x1, [x27, _gShmTotal@PAGEOFF]
	bl	_bzero
Ltmp694:
	mov	x0, x20
	bl	_rl_cstr
Ltmp695:
; %bb.143:
Ltmp697:
	mov	w8, #2                          ; =0x2
	stp	x8, xzr, [sp, #8]
	str	x0, [sp]
Lloh647:
	adrp	x0, l_.str.725@PAGE
Lloh648:
	add	x0, x0, l_.str.725@PAGEOFF
	mov	w1, #3                          ; =0x3
	bl	_rl_c
Ltmp698:
; %bb.144:
	cmp	x0, #0
	b.le	LBB15_152
; %bb.145:
	adrp	x8, _gShmRemoteFD@PAGE
	str	w0, [x8, _gShmRemoteFD@PAGEOFF]
	ldr	x8, [x27, _gShmTotal@PAGEOFF]
	sxtw	x9, w0
Ltmp699:
	stp	x9, xzr, [sp, #32]
	mov	w9, #1                          ; =0x1
	mov	w10, #3                         ; =0x3
	stp	x10, x9, [sp, #16]
	stp	xzr, x8, [sp]
Lloh649:
	adrp	x0, l_.str.729@PAGE
Lloh650:
	add	x0, x0, l_.str.729@PAGEOFF
	mov	w1, #6                          ; =0x6
	bl	_rl_c
Ltmp700:
; %bb.146:
	add	x8, x0, #1
	cmp	x8, #1
	b.hi	LBB15_154
; %bb.147:
Lloh651:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh652:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh653:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh654:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Ltmp795:
	str	x0, [sp]
Lloh655:
	adrp	x2, l__unnamed_cfstring_.732@PAGE
Lloh656:
	add	x2, x2, l__unnamed_cfstring_.732@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp796:
; %bb.148:
	mov	x22, x0
	bl	_objc_autorelease
	b	LBB15_185
LBB15_149:
	mov	x8, #-1                         ; =0xffffffffffffffff
	str	x8, [x22, _gShmLocal@PAGEOFF]
Lloh657:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh658:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp805:
	bl	___error
Ltmp806:
; %bb.150:
Lloh659:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh660:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	ldr	w8, [x0]
Ltmp807:
	str	x8, [sp]
Lloh661:
	adrp	x2, l__unnamed_cfstring_.724@PAGE
Lloh662:
	add	x2, x2, l__unnamed_cfstring_.724@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp808:
; %bb.151:
	mov	x22, x0
	bl	_objc_autorelease
	ldr	w0, [x28, _gShmFD@PAGEOFF]
Ltmp809:
	bl	_close
Ltmp810:
	b	LBB15_131
LBB15_152:
Lloh663:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh664:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh665:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh666:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Ltmp800:
	stp	x20, x0, [sp]
Lloh667:
	adrp	x2, l__unnamed_cfstring_.728@PAGE
Lloh668:
	add	x2, x2, l__unnamed_cfstring_.728@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp801:
; %bb.153:
	mov	x22, x0
	bl	_objc_autorelease
Ltmp802:
	bl	_sc_teardown_native
Ltmp803:
	b	LBB15_101
LBB15_154:
	adrp	x8, _gShmRemoteBase@PAGE
	str	x0, [x8, _gShmRemoteBase@PAGEOFF]
Ltmp701:
Lloh669:
	adrp	x0, l_.str.733@PAGE
Lloh670:
	add	x0, x0, l_.str.733@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_rl_c
Ltmp702:
; %bb.155:
	adrp	x8, _gShmColorSpace@PAGE
	str	x0, [x8, _gShmColorSpace@PAGEOFF]
	cbz	x0, LBB15_181
; %bb.156:
Ltmp703:
	bl	_CGColorSpaceCreateDeviceRGB
Ltmp704:
; %bb.157:
	mov	x20, #0                         ; =0x0
	adrp	x27, _gLocalColorSpace@PAGE
	str	x0, [x27, _gLocalColorSpace@PAGEOFF]
Lloh671:
	adrp	x28, _gSlotCtx@PAGE
Lloh672:
	add	x28, x28, _gSlotCtx@PAGEOFF
LBB15_158:                              ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x22, _gShmLocal@PAGEOFF]
	ldr	x9, [x25, _gSlotSize@PAGEOFF]
	mul	x9, x9, x20
	add	x0, x8, x9
Lloh673:
	adrp	x8, _gBufW@PAGE
Lloh674:
	ldrsw	x1, [x8, _gBufW@PAGEOFF]
Lloh675:
	adrp	x8, _gBufH@PAGE
Lloh676:
	ldrsw	x2, [x8, _gBufH@PAGEOFF]
Lloh677:
	adrp	x8, _gBufStride@PAGE
Lloh678:
	ldrsw	x4, [x8, _gBufStride@PAGEOFF]
	ldr	x5, [x27, _gLocalColorSpace@PAGEOFF]
Ltmp705:
	mov	w3, #8                          ; =0x8
	mov	w6, #16385                      ; =0x4001
	bl	_CGBitmapContextCreate
Ltmp706:
; %bb.159:                              ;   in Loop: Header=BB15_158 Depth=1
	add	x26, x28, x20, lsl #3
	str	x0, [x26]
	cbz	x0, LBB15_182
; %bb.160:                              ;   in Loop: Header=BB15_158 Depth=1
Ltmp707:
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetShouldAntialias
Ltmp708:
; %bb.161:                              ;   in Loop: Header=BB15_158 Depth=1
	ldr	x0, [x26]
Ltmp709:
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetAllowsAntialiasing
Ltmp710:
; %bb.162:                              ;   in Loop: Header=BB15_158 Depth=1
	add	x20, x20, #1
	cmp	x20, #3
	b.ne	LBB15_158
; %bb.163:
Lloh679:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.740@PAGE
Lloh680:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.740@PAGEOFF]
Lloh681:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.742@PAGE
Lloh682:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.742@PAGEOFF]
Ltmp712:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp713:
; %bb.164:
	adrp	x22, _gLayer@PAGE
	ldr	x8, [x22, _gLayer@PAGEOFF]
	str	x0, [x22, _gLayer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _gLayer@PAGEOFF]
	cbz	x0, LBB15_184
; %bb.165:
Lloh683:
	adrp	x8, _gBounds.0@PAGE
Lloh684:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh685:
	adrp	x8, _gBounds.1@PAGE
Lloh686:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x21, _gBounds.2@PAGEOFF]
	ldr	d3, [x23, _gBounds.3@PAGEOFF]
Lloh687:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.747@PAGE
Lloh688:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.747@PAGEOFF]
Ltmp714:
	bl	_objc_msgSend
Ltmp715:
; %bb.166:
	ldr	x0, [x22, _gLayer@PAGEOFF]
Lloh689:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.752@PAGE
Lloh690:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.752@PAGEOFF]
Ltmp716:
Lloh691:
	adrp	x2, l__unnamed_cfstring_.750@PAGE
Lloh692:
	add	x2, x2, l__unnamed_cfstring_.750@PAGEOFF
	bl	_objc_msgSend
Ltmp717:
; %bb.167:
	ldr	x0, [x22, _gLayer@PAGEOFF]
Lloh693:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.632@PAGE
Lloh694:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.632@PAGEOFF]
Ltmp718:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp719:
; %bb.168:
Lloh695:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGE
Lloh696:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGEOFF]
Lloh697:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh698:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
Ltmp720:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp721:
; %bb.169:
	mov	x21, x0
	bl	_objc_retainAutorelease
Lloh699:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.754@PAGE
Lloh700:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.754@PAGEOFF]
Ltmp722:
	bl	_objc_msgSend
Ltmp723:
; %bb.170:
	mov	x2, x0
	ldr	x0, [x22, _gLayer@PAGEOFF]
Lloh701:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh702:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp724:
	bl	_objc_msgSend
Ltmp725:
; %bb.171:
	mov	x0, x21
	bl	_objc_release
Lloh703:
	adrp	x8, _gRoot@PAGE
Lloh704:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp726:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp727:
; %bb.172:
	mov	x20, x0
	ldr	x2, [x22, _gLayer@PAGEOFF]
Lloh705:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.756@PAGE
Lloh706:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.756@PAGEOFF]
Ltmp728:
	bl	_objc_msgSend
Ltmp729:
; %bb.173:
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x22, _gLayer@PAGEOFF]
Ltmp730:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp731:
; %bb.174:
	mov	x26, x0
	cbz	x0, LBB15_186
; %bb.175:
Lloh707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh708:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp732:
	mov	x0, x26
	mov	x1, x21
	bl	_objc_msgSend
Ltmp733:
; %bb.176:
	adrp	x22, _gLayerRemote@PAGE
	str	x0, [x22, _gLayerRemote@PAGEOFF]
	cbz	x0, LBB15_187
; %bb.177:
	mov	x27, x19
Lloh709:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh710:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh711:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh712:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
Ltmp734:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp735:
; %bb.178:
Ltmp737:
	mov	x20, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp738:
; %bb.179:
	mov	x23, x0
	cbz	x0, LBB15_189
; %bb.180:
Ltmp739:
	mov	x0, x23
	mov	x1, x21
	bl	_objc_msgSend
Ltmp740:
	b	LBB15_190
LBB15_181:
Lloh713:
	adrp	x22, l__unnamed_cfstring_.736@PAGE
Lloh714:
	add	x22, x22, l__unnamed_cfstring_.736@PAGEOFF
	b	LBB15_185
LBB15_182:
Ltmp792:
	bl	_sc_teardown_native
Ltmp793:
; %bb.183:
Lloh715:
	adrp	x22, l__unnamed_cfstring_.739@PAGE
Lloh716:
	add	x22, x22, l__unnamed_cfstring_.739@PAGEOFF
	b	LBB15_101
LBB15_184:
Lloh717:
	adrp	x22, l__unnamed_cfstring_.745@PAGE
Lloh718:
	add	x22, x22, l__unnamed_cfstring_.745@PAGEOFF
LBB15_185:
Ltmp797:
	bl	_sc_teardown_native
Ltmp798:
	b	LBB15_101
LBB15_186:
	adrp	x8, _gLayerRemote@PAGE
	str	xzr, [x8, _gLayerRemote@PAGEOFF]
LBB15_187:
Ltmp789:
	bl	_sc_teardown_native
Ltmp790:
; %bb.188:
	mov	w20, #0                         ; =0x0
Lloh719:
	adrp	x22, l__unnamed_cfstring_.759@PAGE
Lloh720:
	add	x22, x22, l__unnamed_cfstring_.759@PAGEOFF
	b	LBB15_229
LBB15_189:
	mov	x0, #0                          ; =0x0
LBB15_190:
	adrp	x8, _gScreenRemote@PAGE
	str	x0, [x8, _gScreenRemote@PAGEOFF]
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB15_191:
Lloh721:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.760@PAGE
Lloh722:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.760@PAGEOFF]
Lloh723:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.762@PAGE
Lloh724:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.762@PAGEOFF]
Ltmp742:
	adrp	x20, _gRoot@PAGE
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp743:
; %bb.192:
	mov	x21, x0
	ldr	x2, [x20, _gRoot@PAGEOFF]
Lloh725:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.763@PAGE
Lloh726:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.763@PAGEOFF]
Lloh727:
	adrp	x8, _UIScreenCapturedDidChangeNotification@GOTPAGE
Lloh728:
	ldr	x8, [x8, _UIScreenCapturedDidChangeNotification@GOTPAGEOFF]
Lloh729:
	ldr	x4, [x8]
Lloh730:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.765@PAGE
Lloh731:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.765@PAGEOFF]
Ltmp744:
	mov	x5, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp745:
; %bb.193:
	mov	x0, x21
	bl	_objc_release
	adrp	x8, _gCaptureObserverRegistered@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCaptureObserverRegistered@PAGEOFF]
LBB15_194:
Lloh732:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh733:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
Ltmp750:
	mov	x19, x27
	bl	_CACurrentMediaTime
Ltmp751:
; %bb.195:
	adrp	x8, _gLastCapturePoll@PAGE
	str	d0, [x8, _gLastCapturePoll@PAGEOFF]
Ltmp752:
	mov	w0, #1                          ; =0x1
	bl	_sc_refresh_capture_state
Ltmp753:
; %bb.196:
Ltmp754:
	bl	_sc_reinforce_passthrough
Ltmp755:
; %bb.197:
Ltmp756:
Lloh734:
	adrp	x0, _gRenderLock@PAGE
Lloh735:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp757:
; %bb.198:
	adrp	x8, _gPendingScene@PAGE
	ldr	x0, [x8, _gPendingScene@PAGEOFF]
	str	xzr, [x8, _gPendingScene@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gActiveScene@PAGE
	ldr	x0, [x8, _gActiveScene@PAGEOFF]
	str	xzr, [x8, _gActiveScene@PAGEOFF]
	bl	_objc_release
Lloh736:
	adrp	x8, _gNeedsDraw@PAGE
	strb	wzr, [x8, _gNeedsDraw@PAGEOFF]
Lloh737:
	adrp	x8, _gPendingGen@PAGE
	str	wzr, [x8, _gPendingGen@PAGEOFF]
Lloh738:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh739:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh740:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh741:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh742:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh743:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh744:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh745:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh746:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh747:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh748:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh749:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh750:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh751:
	adrp	x8, _gViewW@PAGE
	str	d8, [x8, _gViewW@PAGEOFF]
Lloh752:
	adrp	x8, _gViewH@PAGE
	str	d9, [x8, _gViewH@PAGEOFF]
Lloh753:
	adrp	x8, _gDpr@PAGE
	mov	x9, #4607182418800017408        ; =0x3ff0000000000000
	str	x9, [x8, _gDpr@PAGEOFF]
Lloh754:
	adrp	x8, _gVH@PAGE
	str	d9, [x8, _gVH@PAGEOFF]
Lloh755:
	adrp	x8, _gLastTickTime@PAGE
	str	xzr, [x8, _gLastTickTime@PAGEOFF]
Lloh756:
	adrp	x8, _gTickAcc@PAGE
	str	xzr, [x8, _gTickAcc@PAGEOFF]
Lloh757:
	adrp	x8, _gTickCnt@PAGE
	str	wzr, [x8, _gTickCnt@PAGEOFF]
Lloh758:
	adrp	x8, _gFpsWindowDraws@PAGE
	str	wzr, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh759:
	adrp	x8, _gTotalTicks@PAGE
	str	wzr, [x8, _gTotalTicks@PAGEOFF]
Lloh760:
	adrp	x8, _gLastDrawTime@PAGE
	str	xzr, [x8, _gLastDrawTime@PAGEOFF]
Ltmp758:
	bl	_CACurrentMediaTime
Ltmp759:
; %bb.199:
Lloh761:
	adrp	x8, _gFpsWindowStart@PAGE
	str	d0, [x8, _gFpsWindowStart@PAGEOFF]
Lloh762:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh763:
	adrp	x8, _gTitleSeen@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gTitleSeen@PAGEOFF]
Lloh764:
	adrp	x8, _gTitleReady@PAGE
	strb	w9, [x8, _gTitleReady@PAGEOFF]
Lloh765:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Ltmp760:
Lloh766:
	adrp	x0, _gRenderLock@PAGE
Lloh767:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp761:
; %bb.200:
Ltmp762:
	bl	_CACurrentMediaTime
Ltmp763:
; %bb.201:
Lloh768:
	adrp	x8, _gSetupTime@PAGE
	str	d0, [x8, _gSetupTime@PAGEOFF]
Lloh769:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh770:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh771:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh772:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh773:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Ltmp764:
	bl	_sc_device_max_fps
Ltmp765:
; %bb.202:
Lloh774:
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
Lloh775:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.769@PAGE
Lloh776:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.769@PAGEOFF]
Lloh777:
	adrp	x8, _gRoot@PAGE
Lloh778:
	ldr	x2, [x8, _gRoot@PAGEOFF]
Lloh779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.770@PAGE
Lloh780:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.770@PAGEOFF]
Lloh781:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.772@PAGE
Lloh782:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.772@PAGEOFF]
Ltmp766:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp767:
; %bb.203:
	adrp	x20, _gDisplayLink@PAGE
	ldr	x8, [x20, _gDisplayLink@PAGEOFF]
	str	x0, [x20, _gDisplayLink@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x21, [x20, _gDisplayLink@PAGEOFF]
	cbz	x21, LBB15_219
; %bb.204:
Lloh783:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.773@PAGE
Lloh784:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.773@PAGEOFF]
Lloh785:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.775@PAGE
Lloh786:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.775@PAGEOFF]
Ltmp768:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp769:
; %bb.205:
	mov	x20, x0
Lloh787:
	adrp	x8, _NSRunLoopCommonModes@GOTPAGE
Lloh788:
	ldr	x8, [x8, _NSRunLoopCommonModes@GOTPAGEOFF]
Lloh789:
	ldr	x3, [x8]
Lloh790:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.777@PAGE
Lloh791:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.777@PAGEOFF]
Ltmp770:
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Ltmp771:
; %bb.206:
	mov	x0, x20
	bl	_objc_release
	mov	w20, #1                         ; =0x1
	b	LBB15_220
LBB15_207:
Ltmp561:
	mov	x22, x1
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB15_257
LBB15_208:
Ltmp736:
	b	LBB15_210
LBB15_209:
Ltmp741:
LBB15_210:
	mov	x23, x1
	mov	x21, x0
	cmp	w23, #1
	b.ne	LBB15_246
; %bb.211:
	mov	x0, x21
	bl	_objc_begin_catch
	adrp	x8, _gScreenRemote@PAGE
	str	xzr, [x8, _gScreenRemote@PAGEOFF]
	bl	_objc_end_catch
	b	LBB15_191
LBB15_212:
Ltmp746:
	mov	x23, x1
	mov	x21, x0
	cmp	w23, #1
	b.ne	LBB15_246
; %bb.213:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp747:
	str	x21, [sp]
Lloh792:
	adrp	x0, l__unnamed_cfstring_.768@PAGE
Lloh793:
	add	x0, x0, l__unnamed_cfstring_.768@PAGEOFF
	bl	_rl_log
Ltmp748:
; %bb.214:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB15_194
LBB15_215:
Ltmp749:
	b	LBB15_231
LBB15_216:
Ltmp772:
	mov	x23, x1
	mov	x21, x0
	cmp	w23, #1
	b.ne	LBB15_246
; %bb.217:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp773:
	str	x21, [sp]
Lloh794:
	adrp	x0, l__unnamed_cfstring_.780@PAGE
Lloh795:
	add	x0, x0, l__unnamed_cfstring_.780@PAGEOFF
	bl	_rl_log
Ltmp774:
; %bb.218:
	adrp	x8, _gDisplayLink@PAGE
	ldr	x0, [x8, _gDisplayLink@PAGEOFF]
	str	xzr, [x8, _gDisplayLink@PAGEOFF]
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
LBB15_219:
	mov	w20, #0                         ; =0x0
LBB15_220:
Ltmp776:
	movi.2d	v0, #0000000000000000
	mov	w0, #1                          ; =0x1
	bl	_sc_update_display_link_rate
Ltmp777:
; %bb.221:
	tbnz	w20, #0, LBB15_223
; %bb.222:
Ltmp778:
Lloh796:
	adrp	x0, l__unnamed_cfstring_.783@PAGE
Lloh797:
	add	x0, x0, l__unnamed_cfstring_.783@PAGEOFF
	bl	_sc_use_timer_driver
Ltmp779:
LBB15_223:
	mov	w8, #1                          ; =0x1
	strb	w8, [x24, _gNativeReady@PAGEOFF]
Lloh798:
	adrp	x8, _gCaptureProtection@PAGE
Lloh799:
	ldr	x0, [x8, _gCaptureProtection@PAGEOFF]
Lloh800:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh801:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp780:
Lloh802:
	adrp	x2, l__unnamed_cfstring_.33@PAGE
Lloh803:
	add	x2, x2, l__unnamed_cfstring_.33@PAGEOFF
	bl	_objc_msgSend
Ltmp781:
; %bb.224:
	cbz	w0, LBB15_226
; %bb.225:
Ltmp782:
	mov	w0, #1                          ; =0x1
	bl	_sc_apply_capture_protection
Ltmp783:
LBB15_226:
	ldr	x20, [x22, _gLayerRemote@PAGEOFF]
Lloh804:
	adrp	x8, _gBufW@PAGE
Lloh805:
	ldr	w22, [x8, _gBufW@PAGEOFF]
Lloh806:
	adrp	x8, _gBufH@PAGE
Lloh807:
	ldr	w23, [x8, _gBufH@PAGEOFF]
Lloh808:
	adrp	x8, _gBufStride@PAGE
Lloh809:
	ldr	w25, [x8, _gBufStride@PAGEOFF]
Lloh810:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh811:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh812:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh813:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Ltmp784:
Lloh814:
	adrp	x2, _gShmPath@PAGE
Lloh815:
	add	x2, x2, _gShmPath@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp785:
; %bb.227:
	mov	x21, x0
	adrp	x8, _gUseTimerDriver@PAGE
Lloh816:
	adrp	x9, l__unnamed_cfstring_.193@PAGE
Lloh817:
	add	x9, x9, l__unnamed_cfstring_.193@PAGEOFF
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
Lloh818:
	adrp	x10, l__unnamed_cfstring_.190@PAGE
Lloh819:
	add	x10, x10, l__unnamed_cfstring_.190@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
Lloh820:
	adrp	x9, _gDeviceMaxFps@PAGE
Lloh821:
	ldr	w9, [x9, _gDeviceMaxFps@PAGEOFF]
Ltmp786:
	stp	x8, x9, [sp, #64]
	stp	x25, x0, [sp, #48]
	mov	w8, #3                          ; =0x3
	stp	x23, x8, [sp, #32]
	str	x22, [sp, #24]
	stp	d8, d9, [sp, #8]
Lloh822:
	adrp	x0, l__unnamed_cfstring_.786@PAGE
Lloh823:
	add	x0, x0, l__unnamed_cfstring_.786@PAGEOFF
	str	x20, [sp]
	bl	_rl_log
Ltmp787:
; %bb.228:
	mov	x0, x21
	bl	_objc_release
	mov	x22, #0                         ; =0x0
	mov	w20, #1                         ; =0x1
	mov	x19, x27
LBB15_229:
	mov	x0, x26
	bl	_objc_release
	tbnz	w20, #0, LBB15_92
	b	LBB15_102
LBB15_230:
Ltmp775:
LBB15_231:
	mov	x23, x1
	mov	x21, x0
	bl	_objc_end_catch
	b	LBB15_246
LBB15_232:
Ltmp794:
	b	LBB15_244
LBB15_233:
Ltmp788:
	b	LBB15_245
LBB15_234:
Ltmp791:
	b	LBB15_244
LBB15_235:
Ltmp696:
	b	LBB15_244
LBB15_236:
Ltmp804:
	b	LBB15_244
LBB15_237:
Ltmp799:
	b	LBB15_244
LBB15_238:
Ltmp675:
	b	LBB15_244
LBB15_239:
Ltmp711:
	b	LBB15_244
LBB15_240:
Ltmp826:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB15_263
; %bb.241:
	mov	x0, x21
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_97
LBB15_242:
Ltmp629:
	b	LBB15_256
LBB15_243:
Ltmp815:
LBB15_244:
	mov	x27, x19
LBB15_245:
	mov	x23, x1
	mov	x21, x0
LBB15_246:
	cmp	w23, #1
	b.ne	LBB15_263
; %bb.247:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh824:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh825:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh826:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh827:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Ltmp816:
	str	x20, [sp]
Lloh828:
	adrp	x2, l__unnamed_cfstring_.789@PAGE
Lloh829:
	add	x2, x2, l__unnamed_cfstring_.789@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp817:
; %bb.248:
	mov	x22, x0
	bl	_objc_autorelease
Ltmp818:
	bl	_sc_teardown_native
Ltmp819:
; %bb.249:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	mov	x19, x27
	b	LBB15_101
LBB15_250:
Ltmp820:
	b	LBB15_262
LBB15_251:
Ltmp823:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB15_263
; %bb.252:
	mov	x0, x21
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB15_105
LBB15_253:
Ltmp574:
	b	LBB15_256
LBB15_254:
Ltmp667:
	b	LBB15_256
LBB15_255:
Ltmp664:
LBB15_256:
	mov	x22, x1
	mov	x21, x0
LBB15_257:
	cmp	w22, #1
	b.ne	LBB15_263
; %bb.258:
	mov	x0, x21
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh830:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh831:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh832:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh833:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Ltmp668:
	str	x20, [sp]
Lloh834:
	adrp	x2, l__unnamed_cfstring_.643@PAGE
Lloh835:
	add	x2, x2, l__unnamed_cfstring_.643@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp669:
; %bb.259:
Ltmp670:
	mov	x21, x0
	bl	_sc_error
Ltmp671:
; %bb.260:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	cbz	x19, LBB15_106
	b	LBB15_136
LBB15_261:
Ltmp672:
LBB15_262:
	mov	x21, x0
	bl	_objc_end_catch
LBB15_263:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh459, Lloh460
	.loh AdrpLdrGot	Lloh457, Lloh458
	.loh AdrpAdd	Lloh461, Lloh462
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpAdd	Lloh467, Lloh468
	.loh AdrpAdrp	Lloh465, Lloh466
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpAdrp	Lloh473, Lloh475
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpAdd	Lloh481, Lloh482
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpAdrp	Lloh485, Lloh487
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpAdrp	Lloh493, Lloh495
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpLdrGotLdr	Lloh501, Lloh502, Lloh503
	.loh AdrpLdr	Lloh506, Lloh507
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpLdr	Lloh510, Lloh511
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh516, Lloh517
	.loh AdrpAdd	Lloh518, Lloh519
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpLdr	Lloh530, Lloh531
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpAdrp	Lloh544, Lloh545
	.loh AdrpAdrp	Lloh543, Lloh544
	.loh AdrpAdrp	Lloh542, Lloh543
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpAdd	Lloh548, Lloh549
	.loh AdrpAdd	Lloh550, Lloh551
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpAdd	Lloh554, Lloh555
	.loh AdrpAdd	Lloh556, Lloh557
	.loh AdrpAdd	Lloh558, Lloh559
	.loh AdrpAdd	Lloh560, Lloh561
	.loh AdrpAdd	Lloh562, Lloh563
	.loh AdrpAdd	Lloh564, Lloh565
	.loh AdrpAdd	Lloh566, Lloh567
	.loh AdrpAdd	Lloh568, Lloh569
	.loh AdrpAdd	Lloh572, Lloh573
	.loh AdrpLdr	Lloh570, Lloh571
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpAdrp	Lloh574, Lloh576
	.loh AdrpLdr	Lloh574, Lloh575
	.loh AdrpLdr	Lloh578, Lloh579
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpAdrp	Lloh590, Lloh591
	.loh AdrpAdrp	Lloh589, Lloh590
	.loh AdrpAdrp	Lloh588, Lloh589
	.loh AdrpAdrp	Lloh587, Lloh588
	.loh AdrpAdrp	Lloh585, Lloh586
	.loh AdrpAdrp	Lloh584, Lloh585
	.loh AdrpAdd	Lloh582, Lloh583
	.loh AdrpLdrGotLdr	Lloh595, Lloh596, Lloh597
	.loh AdrpLdrGotLdr	Lloh592, Lloh593, Lloh594
	.loh AdrpAdd	Lloh598, Lloh599
	.loh AdrpAdd	Lloh600, Lloh601
	.loh AdrpLdr	Lloh605, Lloh606
	.loh AdrpAdrp	Lloh603, Lloh605
	.loh AdrpLdr	Lloh603, Lloh604
	.loh AdrpAdrp	Lloh602, Lloh603
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpLdr	Lloh607, Lloh608
	.loh AdrpAdd	Lloh611, Lloh612
	.loh AdrpAdd	Lloh613, Lloh614
	.loh AdrpAdd	Lloh615, Lloh616
	.loh AdrpAdd	Lloh617, Lloh618
	.loh AdrpAdd	Lloh621, Lloh622
	.loh AdrpAdd	Lloh619, Lloh620
	.loh AdrpAdd	Lloh623, Lloh624
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpAdd	Lloh629, Lloh630
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpAdd	Lloh631, Lloh632
	.loh AdrpAdd	Lloh633, Lloh634
	.loh AdrpAdd	Lloh635, Lloh636
	.loh AdrpAdd	Lloh639, Lloh640
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpLdr	Lloh641, Lloh642
	.loh AdrpAdd	Lloh645, Lloh646
	.loh AdrpLdr	Lloh643, Lloh644
	.loh AdrpAdd	Lloh647, Lloh648
	.loh AdrpAdd	Lloh649, Lloh650
	.loh AdrpAdd	Lloh655, Lloh656
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpLdr	Lloh651, Lloh652
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpAdd	Lloh661, Lloh662
	.loh AdrpLdr	Lloh659, Lloh660
	.loh AdrpAdd	Lloh667, Lloh668
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpAdd	Lloh669, Lloh670
	.loh AdrpAdd	Lloh671, Lloh672
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpAdrp	Lloh675, Lloh677
	.loh AdrpLdr	Lloh675, Lloh676
	.loh AdrpAdrp	Lloh673, Lloh675
	.loh AdrpLdr	Lloh673, Lloh674
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpAdrp	Lloh679, Lloh681
	.loh AdrpLdr	Lloh679, Lloh680
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpAdrp	Lloh685, Lloh687
	.loh AdrpLdr	Lloh685, Lloh686
	.loh AdrpAdrp	Lloh683, Lloh685
	.loh AdrpLdr	Lloh683, Lloh684
	.loh AdrpAdd	Lloh691, Lloh692
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpLdr	Lloh693, Lloh694
	.loh AdrpLdr	Lloh697, Lloh698
	.loh AdrpAdrp	Lloh695, Lloh697
	.loh AdrpLdr	Lloh695, Lloh696
	.loh AdrpLdr	Lloh699, Lloh700
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpLdr	Lloh711, Lloh712
	.loh AdrpAdrp	Lloh709, Lloh711
	.loh AdrpLdr	Lloh709, Lloh710
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpAdd	Lloh715, Lloh716
	.loh AdrpAdd	Lloh717, Lloh718
	.loh AdrpAdd	Lloh719, Lloh720
	.loh AdrpLdr	Lloh723, Lloh724
	.loh AdrpAdrp	Lloh721, Lloh723
	.loh AdrpLdr	Lloh721, Lloh722
	.loh AdrpLdr	Lloh730, Lloh731
	.loh AdrpLdrGotLdr	Lloh727, Lloh728, Lloh729
	.loh AdrpAdrp	Lloh725, Lloh727
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpAdrp	Lloh732, Lloh733
	.loh AdrpAdd	Lloh734, Lloh735
	.loh AdrpAdrp	Lloh759, Lloh760
	.loh AdrpAdrp	Lloh758, Lloh759
	.loh AdrpAdrp	Lloh757, Lloh758
	.loh AdrpAdrp	Lloh756, Lloh757
	.loh AdrpAdrp	Lloh755, Lloh756
	.loh AdrpAdrp	Lloh754, Lloh755
	.loh AdrpAdrp	Lloh753, Lloh754
	.loh AdrpAdrp	Lloh752, Lloh753
	.loh AdrpAdrp	Lloh751, Lloh752
	.loh AdrpAdrp	Lloh750, Lloh751
	.loh AdrpAdrp	Lloh749, Lloh750
	.loh AdrpAdrp	Lloh748, Lloh749
	.loh AdrpAdrp	Lloh747, Lloh748
	.loh AdrpAdrp	Lloh745, Lloh746
	.loh AdrpAdrp	Lloh744, Lloh745
	.loh AdrpAdrp	Lloh743, Lloh744
	.loh AdrpAdrp	Lloh742, Lloh743
	.loh AdrpAdrp	Lloh741, Lloh742
	.loh AdrpAdrp	Lloh740, Lloh741
	.loh AdrpAdrp	Lloh739, Lloh740
	.loh AdrpAdrp	Lloh738, Lloh739
	.loh AdrpAdrp	Lloh737, Lloh738
	.loh AdrpAdrp	Lloh736, Lloh737
	.loh AdrpAdd	Lloh766, Lloh767
	.loh AdrpAdrp	Lloh764, Lloh765
	.loh AdrpAdrp	Lloh763, Lloh764
	.loh AdrpAdrp	Lloh761, Lloh762
	.loh AdrpAdrp	Lloh772, Lloh773
	.loh AdrpAdrp	Lloh771, Lloh772
	.loh AdrpAdrp	Lloh770, Lloh771
	.loh AdrpAdrp	Lloh769, Lloh770
	.loh AdrpAdrp	Lloh768, Lloh769
	.loh AdrpLdr	Lloh781, Lloh782
	.loh AdrpAdrp	Lloh779, Lloh781
	.loh AdrpLdr	Lloh779, Lloh780
	.loh AdrpAdrp	Lloh777, Lloh779
	.loh AdrpLdr	Lloh777, Lloh778
	.loh AdrpAdrp	Lloh775, Lloh777
	.loh AdrpLdr	Lloh775, Lloh776
	.loh AdrpAdrp	Lloh774, Lloh775
	.loh AdrpLdr	Lloh785, Lloh786
	.loh AdrpAdrp	Lloh783, Lloh785
	.loh AdrpLdr	Lloh783, Lloh784
	.loh AdrpLdr	Lloh790, Lloh791
	.loh AdrpLdrGotLdr	Lloh787, Lloh788, Lloh789
	.loh AdrpAdd	Lloh792, Lloh793
	.loh AdrpAdd	Lloh794, Lloh795
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpAdd	Lloh802, Lloh803
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpAdrp	Lloh798, Lloh800
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpAdd	Lloh814, Lloh815
	.loh AdrpLdr	Lloh812, Lloh813
	.loh AdrpAdrp	Lloh810, Lloh812
	.loh AdrpLdr	Lloh810, Lloh811
	.loh AdrpAdrp	Lloh808, Lloh810
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpAdrp	Lloh806, Lloh808
	.loh AdrpLdr	Lloh806, Lloh807
	.loh AdrpAdrp	Lloh804, Lloh806
	.loh AdrpLdr	Lloh804, Lloh805
	.loh AdrpAdd	Lloh822, Lloh823
	.loh AdrpLdr	Lloh820, Lloh821
	.loh AdrpAdd	Lloh818, Lloh819
	.loh AdrpAdd	Lloh816, Lloh817
	.loh AdrpAdd	Lloh828, Lloh829
	.loh AdrpLdr	Lloh826, Lloh827
	.loh AdrpAdrp	Lloh824, Lloh826
	.loh AdrpLdr	Lloh824, Lloh825
	.loh AdrpAdd	Lloh834, Lloh835
	.loh AdrpLdr	Lloh832, Lloh833
	.loh AdrpAdrp	Lloh830, Lloh832
	.loh AdrpLdr	Lloh830, Lloh831
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table15:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Ltmp543-Lfunc_begin3           ; >> Call Site 1 <<
	.uleb128 Ltmp544-Ltmp543                ;   Call between Ltmp543 and Ltmp544
	.uleb128 Ltmp545-Lfunc_begin3           ;     jumps to Ltmp545
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp546-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp547-Ltmp546                ;   Call between Ltmp546 and Ltmp547
	.uleb128 Ltmp667-Lfunc_begin3           ;     jumps to Ltmp667
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp548-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp549-Ltmp548                ;   Call between Ltmp548 and Ltmp549
	.uleb128 Ltmp558-Lfunc_begin3           ;     jumps to Ltmp558
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp549-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp550-Ltmp549                ;   Call between Ltmp549 and Ltmp550
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp550-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp557-Ltmp550                ;   Call between Ltmp550 and Ltmp557
	.uleb128 Ltmp558-Lfunc_begin3           ;     jumps to Ltmp558
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp557-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp559-Ltmp557                ;   Call between Ltmp557 and Ltmp559
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp559-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp560-Ltmp559                ;   Call between Ltmp559 and Ltmp560
	.uleb128 Ltmp561-Lfunc_begin3           ;     jumps to Ltmp561
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp560-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp562-Ltmp560                ;   Call between Ltmp560 and Ltmp562
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp562-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Ltmp573-Ltmp562                ;   Call between Ltmp562 and Ltmp573
	.uleb128 Ltmp574-Lfunc_begin3           ;     jumps to Ltmp574
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp573-Lfunc_begin3           ; >> Call Site 10 <<
	.uleb128 Ltmp575-Ltmp573                ;   Call between Ltmp573 and Ltmp575
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp575-Lfunc_begin3           ; >> Call Site 11 <<
	.uleb128 Ltmp578-Ltmp575                ;   Call between Ltmp575 and Ltmp578
	.uleb128 Ltmp667-Lfunc_begin3           ;     jumps to Ltmp667
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp578-Lfunc_begin3           ; >> Call Site 12 <<
	.uleb128 Ltmp579-Ltmp578                ;   Call between Ltmp578 and Ltmp579
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp579-Lfunc_begin3           ; >> Call Site 13 <<
	.uleb128 Ltmp608-Ltmp579                ;   Call between Ltmp579 and Ltmp608
	.uleb128 Ltmp667-Lfunc_begin3           ;     jumps to Ltmp667
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp608-Lfunc_begin3           ; >> Call Site 14 <<
	.uleb128 Ltmp609-Ltmp608                ;   Call between Ltmp608 and Ltmp609
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp609-Lfunc_begin3           ; >> Call Site 15 <<
	.uleb128 Ltmp618-Ltmp609                ;   Call between Ltmp609 and Ltmp618
	.uleb128 Ltmp664-Lfunc_begin3           ;     jumps to Ltmp664
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp618-Lfunc_begin3           ; >> Call Site 16 <<
	.uleb128 Ltmp619-Ltmp618                ;   Call between Ltmp618 and Ltmp619
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp619-Lfunc_begin3           ; >> Call Site 17 <<
	.uleb128 Ltmp626-Ltmp619                ;   Call between Ltmp619 and Ltmp626
	.uleb128 Ltmp664-Lfunc_begin3           ;     jumps to Ltmp664
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp626-Lfunc_begin3           ; >> Call Site 18 <<
	.uleb128 Ltmp627-Ltmp626                ;   Call between Ltmp626 and Ltmp627
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp627-Lfunc_begin3           ; >> Call Site 19 <<
	.uleb128 Ltmp628-Ltmp627                ;   Call between Ltmp627 and Ltmp628
	.uleb128 Ltmp629-Lfunc_begin3           ;     jumps to Ltmp629
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp630-Lfunc_begin3           ; >> Call Site 20 <<
	.uleb128 Ltmp631-Ltmp630                ;   Call between Ltmp630 and Ltmp631
	.uleb128 Ltmp664-Lfunc_begin3           ;     jumps to Ltmp664
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp631-Lfunc_begin3           ; >> Call Site 21 <<
	.uleb128 Ltmp632-Ltmp631                ;   Call between Ltmp631 and Ltmp632
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp632-Lfunc_begin3           ; >> Call Site 22 <<
	.uleb128 Ltmp641-Ltmp632                ;   Call between Ltmp632 and Ltmp641
	.uleb128 Ltmp664-Lfunc_begin3           ;     jumps to Ltmp664
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp641-Lfunc_begin3           ; >> Call Site 23 <<
	.uleb128 Ltmp642-Ltmp641                ;   Call between Ltmp641 and Ltmp642
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp642-Lfunc_begin3           ; >> Call Site 24 <<
	.uleb128 Ltmp659-Ltmp642                ;   Call between Ltmp642 and Ltmp659
	.uleb128 Ltmp664-Lfunc_begin3           ;     jumps to Ltmp664
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp659-Lfunc_begin3           ; >> Call Site 25 <<
	.uleb128 Ltmp660-Ltmp659                ;   Call between Ltmp659 and Ltmp660
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp660-Lfunc_begin3           ; >> Call Site 26 <<
	.uleb128 Ltmp661-Ltmp660                ;   Call between Ltmp660 and Ltmp661
	.uleb128 Ltmp664-Lfunc_begin3           ;     jumps to Ltmp664
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp661-Lfunc_begin3           ; >> Call Site 27 <<
	.uleb128 Ltmp824-Ltmp661                ;   Call between Ltmp661 and Ltmp824
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp824-Lfunc_begin3           ; >> Call Site 28 <<
	.uleb128 Ltmp825-Ltmp824                ;   Call between Ltmp824 and Ltmp825
	.uleb128 Ltmp826-Lfunc_begin3           ;     jumps to Ltmp826
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp825-Lfunc_begin3           ; >> Call Site 29 <<
	.uleb128 Ltmp821-Ltmp825                ;   Call between Ltmp825 and Ltmp821
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp821-Lfunc_begin3           ; >> Call Site 30 <<
	.uleb128 Ltmp822-Ltmp821                ;   Call between Ltmp821 and Ltmp822
	.uleb128 Ltmp823-Lfunc_begin3           ;     jumps to Ltmp823
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp822-Lfunc_begin3           ; >> Call Site 31 <<
	.uleb128 Ltmp673-Ltmp822                ;   Call between Ltmp822 and Ltmp673
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp673-Lfunc_begin3           ; >> Call Site 32 <<
	.uleb128 Ltmp674-Ltmp673                ;   Call between Ltmp673 and Ltmp674
	.uleb128 Ltmp675-Lfunc_begin3           ;     jumps to Ltmp675
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp676-Lfunc_begin3           ; >> Call Site 33 <<
	.uleb128 Ltmp689-Ltmp676                ;   Call between Ltmp676 and Ltmp689
	.uleb128 Ltmp815-Lfunc_begin3           ;     jumps to Ltmp815
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp689-Lfunc_begin3           ; >> Call Site 34 <<
	.uleb128 Ltmp690-Ltmp689                ;   Call between Ltmp689 and Ltmp690
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp690-Lfunc_begin3           ; >> Call Site 35 <<
	.uleb128 Ltmp691-Ltmp690                ;   Call between Ltmp690 and Ltmp691
	.uleb128 Ltmp815-Lfunc_begin3           ;     jumps to Ltmp815
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp662-Lfunc_begin3           ; >> Call Site 36 <<
	.uleb128 Ltmp663-Ltmp662                ;   Call between Ltmp662 and Ltmp663
	.uleb128 Ltmp664-Lfunc_begin3           ;     jumps to Ltmp664
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp663-Lfunc_begin3           ; >> Call Site 37 <<
	.uleb128 Ltmp665-Ltmp663                ;   Call between Ltmp663 and Ltmp665
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp665-Lfunc_begin3           ; >> Call Site 38 <<
	.uleb128 Ltmp666-Ltmp665                ;   Call between Ltmp665 and Ltmp666
	.uleb128 Ltmp667-Lfunc_begin3           ;     jumps to Ltmp667
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp666-Lfunc_begin3           ; >> Call Site 39 <<
	.uleb128 Ltmp811-Ltmp666                ;   Call between Ltmp666 and Ltmp811
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp811-Lfunc_begin3           ; >> Call Site 40 <<
	.uleb128 Ltmp814-Ltmp811                ;   Call between Ltmp811 and Ltmp814
	.uleb128 Ltmp815-Lfunc_begin3           ;     jumps to Ltmp815
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp814-Lfunc_begin3           ; >> Call Site 41 <<
	.uleb128 Ltmp692-Ltmp814                ;   Call between Ltmp814 and Ltmp692
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp692-Lfunc_begin3           ; >> Call Site 42 <<
	.uleb128 Ltmp693-Ltmp692                ;   Call between Ltmp692 and Ltmp693
	.uleb128 Ltmp815-Lfunc_begin3           ;     jumps to Ltmp815
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp693-Lfunc_begin3           ; >> Call Site 43 <<
	.uleb128 Ltmp694-Ltmp693                ;   Call between Ltmp693 and Ltmp694
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp694-Lfunc_begin3           ; >> Call Site 44 <<
	.uleb128 Ltmp695-Ltmp694                ;   Call between Ltmp694 and Ltmp695
	.uleb128 Ltmp696-Lfunc_begin3           ;     jumps to Ltmp696
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp697-Lfunc_begin3           ; >> Call Site 45 <<
	.uleb128 Ltmp698-Ltmp697                ;   Call between Ltmp697 and Ltmp698
	.uleb128 Ltmp804-Lfunc_begin3           ;     jumps to Ltmp804
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp699-Lfunc_begin3           ; >> Call Site 46 <<
	.uleb128 Ltmp796-Ltmp699                ;   Call between Ltmp699 and Ltmp796
	.uleb128 Ltmp799-Lfunc_begin3           ;     jumps to Ltmp799
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp796-Lfunc_begin3           ; >> Call Site 47 <<
	.uleb128 Ltmp805-Ltmp796                ;   Call between Ltmp796 and Ltmp805
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp805-Lfunc_begin3           ; >> Call Site 48 <<
	.uleb128 Ltmp808-Ltmp805                ;   Call between Ltmp805 and Ltmp808
	.uleb128 Ltmp815-Lfunc_begin3           ;     jumps to Ltmp815
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp808-Lfunc_begin3           ; >> Call Site 49 <<
	.uleb128 Ltmp809-Ltmp808                ;   Call between Ltmp808 and Ltmp809
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp809-Lfunc_begin3           ; >> Call Site 50 <<
	.uleb128 Ltmp810-Ltmp809                ;   Call between Ltmp809 and Ltmp810
	.uleb128 Ltmp815-Lfunc_begin3           ;     jumps to Ltmp815
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp800-Lfunc_begin3           ; >> Call Site 51 <<
	.uleb128 Ltmp801-Ltmp800                ;   Call between Ltmp800 and Ltmp801
	.uleb128 Ltmp804-Lfunc_begin3           ;     jumps to Ltmp804
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp801-Lfunc_begin3           ; >> Call Site 52 <<
	.uleb128 Ltmp802-Ltmp801                ;   Call between Ltmp801 and Ltmp802
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp802-Lfunc_begin3           ; >> Call Site 53 <<
	.uleb128 Ltmp803-Ltmp802                ;   Call between Ltmp802 and Ltmp803
	.uleb128 Ltmp804-Lfunc_begin3           ;     jumps to Ltmp804
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp701-Lfunc_begin3           ; >> Call Site 54 <<
	.uleb128 Ltmp704-Ltmp701                ;   Call between Ltmp701 and Ltmp704
	.uleb128 Ltmp799-Lfunc_begin3           ;     jumps to Ltmp799
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp705-Lfunc_begin3           ; >> Call Site 55 <<
	.uleb128 Ltmp710-Ltmp705                ;   Call between Ltmp705 and Ltmp710
	.uleb128 Ltmp711-Lfunc_begin3           ;     jumps to Ltmp711
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp712-Lfunc_begin3           ; >> Call Site 56 <<
	.uleb128 Ltmp713-Ltmp712                ;   Call between Ltmp712 and Ltmp713
	.uleb128 Ltmp799-Lfunc_begin3           ;     jumps to Ltmp799
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp713-Lfunc_begin3           ; >> Call Site 57 <<
	.uleb128 Ltmp714-Ltmp713                ;   Call between Ltmp713 and Ltmp714
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp714-Lfunc_begin3           ; >> Call Site 58 <<
	.uleb128 Ltmp721-Ltmp714                ;   Call between Ltmp714 and Ltmp721
	.uleb128 Ltmp799-Lfunc_begin3           ;     jumps to Ltmp799
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp721-Lfunc_begin3           ; >> Call Site 59 <<
	.uleb128 Ltmp722-Ltmp721                ;   Call between Ltmp721 and Ltmp722
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp722-Lfunc_begin3           ; >> Call Site 60 <<
	.uleb128 Ltmp725-Ltmp722                ;   Call between Ltmp722 and Ltmp725
	.uleb128 Ltmp799-Lfunc_begin3           ;     jumps to Ltmp799
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp725-Lfunc_begin3           ; >> Call Site 61 <<
	.uleb128 Ltmp726-Ltmp725                ;   Call between Ltmp725 and Ltmp726
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp726-Lfunc_begin3           ; >> Call Site 62 <<
	.uleb128 Ltmp729-Ltmp726                ;   Call between Ltmp726 and Ltmp729
	.uleb128 Ltmp799-Lfunc_begin3           ;     jumps to Ltmp799
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp729-Lfunc_begin3           ; >> Call Site 63 <<
	.uleb128 Ltmp730-Ltmp729                ;   Call between Ltmp729 and Ltmp730
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp730-Lfunc_begin3           ; >> Call Site 64 <<
	.uleb128 Ltmp733-Ltmp730                ;   Call between Ltmp730 and Ltmp733
	.uleb128 Ltmp791-Lfunc_begin3           ;     jumps to Ltmp791
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp734-Lfunc_begin3           ; >> Call Site 65 <<
	.uleb128 Ltmp735-Ltmp734                ;   Call between Ltmp734 and Ltmp735
	.uleb128 Ltmp736-Lfunc_begin3           ;     jumps to Ltmp736
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp737-Lfunc_begin3           ; >> Call Site 66 <<
	.uleb128 Ltmp740-Ltmp737                ;   Call between Ltmp737 and Ltmp740
	.uleb128 Ltmp741-Lfunc_begin3           ;     jumps to Ltmp741
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp792-Lfunc_begin3           ; >> Call Site 67 <<
	.uleb128 Ltmp793-Ltmp792                ;   Call between Ltmp792 and Ltmp793
	.uleb128 Ltmp794-Lfunc_begin3           ;     jumps to Ltmp794
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp797-Lfunc_begin3           ; >> Call Site 68 <<
	.uleb128 Ltmp798-Ltmp797                ;   Call between Ltmp797 and Ltmp798
	.uleb128 Ltmp799-Lfunc_begin3           ;     jumps to Ltmp799
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp789-Lfunc_begin3           ; >> Call Site 69 <<
	.uleb128 Ltmp790-Ltmp789                ;   Call between Ltmp789 and Ltmp790
	.uleb128 Ltmp791-Lfunc_begin3           ;     jumps to Ltmp791
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp790-Lfunc_begin3           ; >> Call Site 70 <<
	.uleb128 Ltmp742-Ltmp790                ;   Call between Ltmp790 and Ltmp742
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp742-Lfunc_begin3           ; >> Call Site 71 <<
	.uleb128 Ltmp745-Ltmp742                ;   Call between Ltmp742 and Ltmp745
	.uleb128 Ltmp746-Lfunc_begin3           ;     jumps to Ltmp746
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp745-Lfunc_begin3           ; >> Call Site 72 <<
	.uleb128 Ltmp750-Ltmp745                ;   Call between Ltmp745 and Ltmp750
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp750-Lfunc_begin3           ; >> Call Site 73 <<
	.uleb128 Ltmp757-Ltmp750                ;   Call between Ltmp750 and Ltmp757
	.uleb128 Ltmp791-Lfunc_begin3           ;     jumps to Ltmp791
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp757-Lfunc_begin3           ; >> Call Site 74 <<
	.uleb128 Ltmp758-Ltmp757                ;   Call between Ltmp757 and Ltmp758
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp758-Lfunc_begin3           ; >> Call Site 75 <<
	.uleb128 Ltmp759-Ltmp758                ;   Call between Ltmp758 and Ltmp759
	.uleb128 Ltmp791-Lfunc_begin3           ;     jumps to Ltmp791
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp759-Lfunc_begin3           ; >> Call Site 76 <<
	.uleb128 Ltmp760-Ltmp759                ;   Call between Ltmp759 and Ltmp760
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp760-Lfunc_begin3           ; >> Call Site 77 <<
	.uleb128 Ltmp765-Ltmp760                ;   Call between Ltmp760 and Ltmp765
	.uleb128 Ltmp791-Lfunc_begin3           ;     jumps to Ltmp791
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp766-Lfunc_begin3           ; >> Call Site 78 <<
	.uleb128 Ltmp767-Ltmp766                ;   Call between Ltmp766 and Ltmp767
	.uleb128 Ltmp772-Lfunc_begin3           ;     jumps to Ltmp772
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp767-Lfunc_begin3           ; >> Call Site 79 <<
	.uleb128 Ltmp768-Ltmp767                ;   Call between Ltmp767 and Ltmp768
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp768-Lfunc_begin3           ; >> Call Site 80 <<
	.uleb128 Ltmp771-Ltmp768                ;   Call between Ltmp768 and Ltmp771
	.uleb128 Ltmp772-Lfunc_begin3           ;     jumps to Ltmp772
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp771-Lfunc_begin3           ; >> Call Site 81 <<
	.uleb128 Ltmp747-Ltmp771                ;   Call between Ltmp771 and Ltmp747
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp747-Lfunc_begin3           ; >> Call Site 82 <<
	.uleb128 Ltmp748-Ltmp747                ;   Call between Ltmp747 and Ltmp748
	.uleb128 Ltmp749-Lfunc_begin3           ;     jumps to Ltmp749
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp748-Lfunc_begin3           ; >> Call Site 83 <<
	.uleb128 Ltmp773-Ltmp748                ;   Call between Ltmp748 and Ltmp773
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp773-Lfunc_begin3           ; >> Call Site 84 <<
	.uleb128 Ltmp774-Ltmp773                ;   Call between Ltmp773 and Ltmp774
	.uleb128 Ltmp775-Lfunc_begin3           ;     jumps to Ltmp775
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp774-Lfunc_begin3           ; >> Call Site 85 <<
	.uleb128 Ltmp776-Ltmp774                ;   Call between Ltmp774 and Ltmp776
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp776-Lfunc_begin3           ; >> Call Site 86 <<
	.uleb128 Ltmp787-Ltmp776                ;   Call between Ltmp776 and Ltmp787
	.uleb128 Ltmp788-Lfunc_begin3           ;     jumps to Ltmp788
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp787-Lfunc_begin3           ; >> Call Site 87 <<
	.uleb128 Ltmp816-Ltmp787                ;   Call between Ltmp787 and Ltmp816
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp816-Lfunc_begin3           ; >> Call Site 88 <<
	.uleb128 Ltmp817-Ltmp816                ;   Call between Ltmp816 and Ltmp817
	.uleb128 Ltmp820-Lfunc_begin3           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp817-Lfunc_begin3           ; >> Call Site 89 <<
	.uleb128 Ltmp818-Ltmp817                ;   Call between Ltmp817 and Ltmp818
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp818-Lfunc_begin3           ; >> Call Site 90 <<
	.uleb128 Ltmp819-Ltmp818                ;   Call between Ltmp818 and Ltmp819
	.uleb128 Ltmp820-Lfunc_begin3           ;     jumps to Ltmp820
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp819-Lfunc_begin3           ; >> Call Site 91 <<
	.uleb128 Ltmp668-Ltmp819                ;   Call between Ltmp819 and Ltmp668
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp668-Lfunc_begin3           ; >> Call Site 92 <<
	.uleb128 Ltmp671-Ltmp668                ;   Call between Ltmp668 and Ltmp671
	.uleb128 Ltmp672-Lfunc_begin3           ;     jumps to Ltmp672
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp671-Lfunc_begin3           ; >> Call Site 93 <<
	.uleb128 Lfunc_end3-Ltmp671             ;   Call between Ltmp671 and Lfunc_end3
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
Ltmp1329:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1329
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_hide             ; -- Begin function script_canvas_hide
	.p2align	2
_script_canvas_hide:                    ; @script_canvas_hide
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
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
Lloh836:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh837:
	adrp	x8, _gWin@PAGE
Lloh838:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB16_2
; %bb.1:
Lloh839:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh840:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp827:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp828:
LBB16_2:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	tbnz	w8, #0, LBB16_5
; %bb.3:
Lloh841:
	adrp	x8, _gDisplayLink@PAGE
Lloh842:
	ldr	x0, [x8, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB16_5
; %bb.4:
Lloh843:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh844:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp830:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp831:
LBB16_5:
Lloh845:
	adrp	x19, _gRenderLock@PAGE
Lloh846:
	add	x19, x19, _gRenderLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh847:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh848:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh849:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh850:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh851:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh852:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh853:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1330
	brk	#0xc471
Ltmp1330:
	b	_pthread_mutex_unlock
LBB16_6:
Ltmp832:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB16_5
LBB16_7:
Ltmp829:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB16_2
	.loh AdrpLdr	Lloh837, Lloh838
	.loh AdrpAdrp	Lloh836, Lloh837
	.loh AdrpLdr	Lloh839, Lloh840
	.loh AdrpLdr	Lloh841, Lloh842
	.loh AdrpLdr	Lloh843, Lloh844
	.loh AdrpAdrp	Lloh852, Lloh853
	.loh AdrpAdrp	Lloh851, Lloh852
	.loh AdrpAdrp	Lloh850, Lloh851
	.loh AdrpAdrp	Lloh848, Lloh849
	.loh AdrpAdrp	Lloh847, Lloh848
	.loh AdrpAdd	Lloh845, Lloh846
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
	.uleb128 Ltmp827-Lfunc_begin4           ; >> Call Site 1 <<
	.uleb128 Ltmp828-Ltmp827                ;   Call between Ltmp827 and Ltmp828
	.uleb128 Ltmp829-Lfunc_begin4           ;     jumps to Ltmp829
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp830-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp831-Ltmp830                ;   Call between Ltmp830 and Ltmp831
	.uleb128 Ltmp832-Lfunc_begin4           ;     jumps to Ltmp832
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp831-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp831             ;   Call between Ltmp831 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1331:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1331
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_reset            ; -- Begin function script_canvas_reset
	.p2align	2
_script_canvas_reset:                   ; @script_canvas_reset
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	_script_canvas_hide
	bl	_sc_teardown_native
	adrp	x8, _gRecordMode@PAGE
	ldr	x0, [x8, _gRecordMode@PAGEOFF]
Lloh854:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh855:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x9, [x8, _gRecordMode@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gCaptureProtection@PAGE
	ldr	x0, [x8, _gCaptureProtection@PAGEOFF]
Lloh856:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh857:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	str	x9, [x8, _gCaptureProtection@PAGEOFF]
	bl	_objc_release
Lloh858:
	adrp	x8, _gCaptureProtectedActive@PAGE
	strb	wzr, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh859:
	adrp	x8, _gCaptureProbeDone@PAGE
	strb	wzr, [x8, _gCaptureProbeDone@PAGEOFF]
Lloh860:
	adrp	x8, _gCaptureProbeSummary@PAGE
	ldr	x0, [x8, _gCaptureProbeSummary@PAGEOFF]
	str	xzr, [x8, _gCaptureProbeSummary@PAGEOFF]
	bl	_objc_release
Lloh861:
	adrp	x8, _gCaptureMethod@PAGE
	strb	wzr, [x8, _gCaptureMethod@PAGEOFF]
Lloh862:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh863:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
Lloh864:
	adrp	x8, _gLastCapturePoll@PAGE
	str	xzr, [x8, _gLastCapturePoll@PAGEOFF]
Lloh865:
	adrp	x8, _gCustomHTML@PAGE
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
	str	xzr, [x8, _gCustomHTML@PAGEOFF]
	bl	_objc_release
Lloh866:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh867:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh868:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh869:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh870:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh871:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh872:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh873:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh874:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh875:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh876:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Lloh877:
	adrp	x8, _gLastError@PAGE
	ldr	x0, [x8, _gLastError@PAGEOFF]
	str	xzr, [x8, _gLastError@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gOwner@PAGE
	ldr	x0, [x8, _gOwner@PAGEOFF]
	str	xzr, [x8, _gOwner@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1332
	brk	#0xc471
Ltmp1332:
	b	_objc_release
	.loh AdrpAdrp	Lloh876, Lloh877
	.loh AdrpAdrp	Lloh875, Lloh876
	.loh AdrpAdrp	Lloh874, Lloh875
	.loh AdrpAdrp	Lloh873, Lloh874
	.loh AdrpAdrp	Lloh872, Lloh873
	.loh AdrpAdrp	Lloh871, Lloh872
	.loh AdrpAdrp	Lloh870, Lloh871
	.loh AdrpAdrp	Lloh869, Lloh870
	.loh AdrpAdrp	Lloh868, Lloh869
	.loh AdrpAdrp	Lloh867, Lloh868
	.loh AdrpAdrp	Lloh866, Lloh867
	.loh AdrpAdrp	Lloh864, Lloh865
	.loh AdrpAdrp	Lloh863, Lloh864
	.loh AdrpAdrp	Lloh862, Lloh863
	.loh AdrpAdrp	Lloh861, Lloh862
	.loh AdrpAdrp	Lloh859, Lloh860
	.loh AdrpAdrp	Lloh858, Lloh859
	.loh AdrpAdd	Lloh856, Lloh857
	.loh AdrpAdd	Lloh854, Lloh855
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_teardown_native
_sc_teardown_native:                    ; @sc_teardown_native
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
Lloh878:
	adrp	x0, _gExecLock@PAGE
Lloh879:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gNativeReady@PAGE
	strb	wzr, [x8, _gNativeReady@PAGEOFF]
	bl	_sc_capture_protection_undo
	adrp	x19, _gFallbackTimer@PAGE
	ldr	x0, [x19, _gFallbackTimer@PAGEOFF]
	cbz	x0, LBB18_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFallbackTimer@PAGEOFF]
	str	xzr, [x19, _gFallbackTimer@PAGEOFF]
	bl	_objc_release
LBB18_2:
	adrp	x19, _gDisplayLink@PAGE
	ldr	x0, [x19, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB18_5
; %bb.3:
Lloh880:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh881:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp833:
	bl	_objc_msgSend
Ltmp834:
LBB18_4:
	ldr	x0, [x19, _gDisplayLink@PAGEOFF]
	str	xzr, [x19, _gDisplayLink@PAGEOFF]
	bl	_objc_release
LBB18_5:
	adrp	x20, _gUseTimerDriver@PAGE
	strb	wzr, [x20, _gUseTimerDriver@PAGEOFF]
	adrp	x21, _gCaptureObserverRegistered@PAGE
	ldrb	w8, [x21, _gCaptureObserverRegistered@PAGEOFF]
	adrp	x22, _gRoot@PAGE
	ldr	x9, [x22, _gRoot@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.eq	LBB18_9
; %bb.6:
Lloh882:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.760@PAGE
Lloh883:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.760@PAGEOFF]
Lloh884:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.762@PAGE
Lloh885:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.762@PAGEOFF]
Ltmp836:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp837:
; %bb.7:
	mov	x19, x0
	ldr	x2, [x22, _gRoot@PAGEOFF]
Lloh886:
	adrp	x8, _UIScreenCapturedDidChangeNotification@GOTPAGE
Lloh887:
	ldr	x8, [x8, _UIScreenCapturedDidChangeNotification@GOTPAGEOFF]
Lloh888:
	ldr	x3, [x8]
Lloh889:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.800@PAGE
Lloh890:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.800@PAGEOFF]
Ltmp838:
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp839:
; %bb.8:
	mov	x0, x19
	bl	_objc_release
LBB18_9:
	strb	wzr, [x21, _gCaptureObserverRegistered@PAGEOFF]
Lloh891:
	adrp	x8, _gScreenRemote@PAGE
	str	xzr, [x8, _gScreenRemote@PAGEOFF]
Lloh892:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh893:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
	adrp	x19, _gLayer@PAGE
	ldr	x0, [x19, _gLayer@PAGEOFF]
	cbz	x0, LBB18_12
; %bb.10:
Lloh894:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.802@PAGE
Lloh895:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.802@PAGEOFF]
Ltmp841:
	bl	_objc_msgSend
Ltmp842:
; %bb.11:
	ldr	x0, [x19, _gLayer@PAGEOFF]
	str	xzr, [x19, _gLayer@PAGEOFF]
	bl	_objc_release
LBB18_12:
	mov	x19, #0                         ; =0x0
	adrp	x8, _gLayerRemote@PAGE
	str	xzr, [x8, _gLayerRemote@PAGEOFF]
Lloh896:
	adrp	x21, _gSlotCtx@PAGE
Lloh897:
	add	x21, x21, _gSlotCtx@PAGEOFF
LBB18_13:                               ; =>This Inner Loop Header: Depth=1
	add	x22, x21, x19
	ldr	x0, [x22]
	cbz	x0, LBB18_15
; %bb.14:                               ;   in Loop: Header=BB18_13 Depth=1
	bl	_CGContextRelease
	str	xzr, [x22]
LBB18_15:                               ;   in Loop: Header=BB18_13 Depth=1
	add	x19, x19, #8
	cmp	x19, #24
	b.ne	LBB18_13
; %bb.16:
	adrp	x19, _gLocalColorSpace@PAGE
	ldr	x0, [x19, _gLocalColorSpace@PAGEOFF]
	cbz	x0, LBB18_18
; %bb.17:
	bl	_CGColorSpaceRelease
	str	xzr, [x19, _gLocalColorSpace@PAGEOFF]
LBB18_18:
	adrp	x21, _gShmRemoteBase@PAGE
	ldr	x8, [x21, _gShmRemoteBase@PAGEOFF]
	adrp	x19, _gShmTotal@PAGE
	cbz	x8, LBB18_20
; %bb.19:
	ldr	x9, [x19, _gShmTotal@PAGEOFF]
Ltmp844:
	stp	x8, x9, [sp]
Lloh898:
	adrp	x0, l_.str.803@PAGE
Lloh899:
	add	x0, x0, l_.str.803@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp845:
LBB18_20:
	adrp	x22, _gShmRemoteFD@PAGE
	ldr	w8, [x22, _gShmRemoteFD@PAGEOFF]
	tbnz	w8, #31, LBB18_22
; %bb.21:
Ltmp847:
	str	x8, [sp]
Lloh900:
	adrp	x0, l_.str.804@PAGE
Lloh901:
	add	x0, x0, l_.str.804@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp848:
LBB18_22:
	adrp	x23, _gShmColorSpace@PAGE
	ldr	x8, [x23, _gShmColorSpace@PAGEOFF]
	cbz	x8, LBB18_24
; %bb.23:
Ltmp850:
	str	x8, [sp]
Lloh902:
	adrp	x0, l_.str.805@PAGE
Lloh903:
	add	x0, x0, l_.str.805@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp851:
LBB18_24:
	str	xzr, [x21, _gShmRemoteBase@PAGEOFF]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x22, _gShmRemoteFD@PAGEOFF]
	str	xzr, [x23, _gShmColorSpace@PAGEOFF]
	adrp	x21, _gShmLocal@PAGE
	ldr	x0, [x21, _gShmLocal@PAGEOFF]
	cmn	x0, #1
	b.eq	LBB18_26
; %bb.25:
	ldr	x1, [x19, _gShmTotal@PAGEOFF]
	bl	_munmap
	mov	x8, #-1                         ; =0xffffffffffffffff
	str	x8, [x21, _gShmLocal@PAGEOFF]
LBB18_26:
	adrp	x19, _gShmFD@PAGE
	ldr	w0, [x19, _gShmFD@PAGEOFF]
	tbnz	w0, #31, LBB18_28
; %bb.27:
	bl	_close
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x19, _gShmFD@PAGEOFF]
LBB18_28:
	adrp	x8, _gShmPath@PAGE
	ldrb	w8, [x8, _gShmPath@PAGEOFF]
	cbz	w8, LBB18_30
; %bb.29:
Lloh904:
	adrp	x19, _gShmPath@PAGE
Lloh905:
	add	x19, x19, _gShmPath@PAGEOFF
	mov	x0, x19
	bl	_unlink
	strb	wzr, [x19]
LBB18_30:
Lloh906:
	adrp	x19, _gRenderLock@PAGE
Lloh907:
	add	x19, x19, _gRenderLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
	adrp	x8, _gPendingScene@PAGE
	ldr	x0, [x8, _gPendingScene@PAGEOFF]
	str	xzr, [x8, _gPendingScene@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gActiveScene@PAGE
	ldr	x0, [x8, _gActiveScene@PAGEOFF]
	str	xzr, [x8, _gActiveScene@PAGEOFF]
	bl	_objc_release
Lloh908:
	adrp	x8, _gNeedsDraw@PAGE
	strb	wzr, [x8, _gNeedsDraw@PAGEOFF]
Lloh909:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh910:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh911:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh912:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh913:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh914:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh915:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh916:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh917:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	strb	wzr, [x20, _gUseTimerDriver@PAGEOFF]
Lloh918:
	adrp	x8, _gLastTickTime@PAGE
	str	xzr, [x8, _gLastTickTime@PAGEOFF]
Lloh919:
	adrp	x8, _gTickAcc@PAGE
	str	xzr, [x8, _gTickAcc@PAGEOFF]
Lloh920:
	adrp	x8, _gTickCnt@PAGE
	str	wzr, [x8, _gTickCnt@PAGEOFF]
Lloh921:
	adrp	x8, _gFpsWindowDraws@PAGE
	str	wzr, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh922:
	adrp	x8, _gTotalTicks@PAGE
	str	wzr, [x8, _gTotalTicks@PAGEOFF]
Lloh923:
	adrp	x8, _gLastDrawTime@PAGE
	str	xzr, [x8, _gLastDrawTime@PAGEOFF]
Lloh924:
	adrp	x0, _gExecLock@PAGE
Lloh925:
	add	x0, x0, _gExecLock@PAGEOFF
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1333
	brk	#0xc471
Ltmp1333:
	b	_pthread_mutex_unlock
LBB18_31:
Ltmp852:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB18_24
LBB18_32:
Ltmp849:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB18_22
LBB18_33:
Ltmp846:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB18_20
LBB18_34:
Ltmp843:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB18_12
LBB18_35:
Ltmp835:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB18_4
LBB18_36:
Ltmp840:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB18_9
	.loh AdrpAdd	Lloh878, Lloh879
	.loh AdrpLdr	Lloh880, Lloh881
	.loh AdrpLdr	Lloh884, Lloh885
	.loh AdrpAdrp	Lloh882, Lloh884
	.loh AdrpLdr	Lloh882, Lloh883
	.loh AdrpLdr	Lloh889, Lloh890
	.loh AdrpLdrGotLdr	Lloh886, Lloh887, Lloh888
	.loh AdrpAdrp	Lloh892, Lloh893
	.loh AdrpAdrp	Lloh891, Lloh892
	.loh AdrpLdr	Lloh894, Lloh895
	.loh AdrpAdd	Lloh896, Lloh897
	.loh AdrpAdd	Lloh898, Lloh899
	.loh AdrpAdd	Lloh900, Lloh901
	.loh AdrpAdd	Lloh902, Lloh903
	.loh AdrpAdd	Lloh904, Lloh905
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpAdrp	Lloh922, Lloh923
	.loh AdrpAdrp	Lloh921, Lloh922
	.loh AdrpAdrp	Lloh920, Lloh921
	.loh AdrpAdrp	Lloh919, Lloh920
	.loh AdrpAdrp	Lloh918, Lloh919
	.loh AdrpAdrp	Lloh916, Lloh917
	.loh AdrpAdrp	Lloh914, Lloh915
	.loh AdrpAdrp	Lloh913, Lloh914
	.loh AdrpAdrp	Lloh912, Lloh913
	.loh AdrpAdrp	Lloh911, Lloh912
	.loh AdrpAdrp	Lloh910, Lloh911
	.loh AdrpAdrp	Lloh909, Lloh910
	.loh AdrpAdrp	Lloh908, Lloh909
	.loh AdrpAdd	Lloh906, Lloh907
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp833-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp833
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp833-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp834-Ltmp833                ;   Call between Ltmp833 and Ltmp834
	.uleb128 Ltmp835-Lfunc_begin5           ;     jumps to Ltmp835
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp834-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp836-Ltmp834                ;   Call between Ltmp834 and Ltmp836
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp836-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp839-Ltmp836                ;   Call between Ltmp836 and Ltmp839
	.uleb128 Ltmp840-Lfunc_begin5           ;     jumps to Ltmp840
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp839-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp841-Ltmp839                ;   Call between Ltmp839 and Ltmp841
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp841-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp842-Ltmp841                ;   Call between Ltmp841 and Ltmp842
	.uleb128 Ltmp843-Lfunc_begin5           ;     jumps to Ltmp843
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp842-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp844-Ltmp842                ;   Call between Ltmp842 and Ltmp844
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp844-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp845-Ltmp844                ;   Call between Ltmp844 and Ltmp845
	.uleb128 Ltmp846-Lfunc_begin5           ;     jumps to Ltmp846
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp847-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp848-Ltmp847                ;   Call between Ltmp847 and Ltmp848
	.uleb128 Ltmp849-Lfunc_begin5           ;     jumps to Ltmp849
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp850-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp851-Ltmp850                ;   Call between Ltmp850 and Ltmp851
	.uleb128 Ltmp852-Lfunc_begin5           ;     jumps to Ltmp852
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp851-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Lfunc_end5-Ltmp851             ;   Call between Ltmp851 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1334:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1334
Lttbase5:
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
lCPI20_0:
	.quad	0x408f400000000000              ; double 1000
lCPI20_1:
	.quad	0x40ed4c0000000000              ; double 6.0E+4
lCPI20_2:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
lCPI20_3:
	.quad	0x3fe999999999999a              ; double 0.80000000000000004
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_draw_json
	.p2align	2
_script_canvas_draw_json:               ; @script_canvas_draw_json
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x20, x1
	mov	x19, x0
	bl	_objc_retain
	adrp	x9, _gShown@PAGE
	adrp	x8, _gNativeReady@PAGE
	cbz	x20, LBB20_4
; %bb.1:
	str	xzr, [x20]
	ldrb	w9, [x9, _gShown@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB20_3
; %bb.2:
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbnz	w8, #0, LBB20_6
LBB20_3:
	mov	w23, #0                         ; =0x0
Lloh926:
	adrp	x8, l__unnamed_cfstring_.67@PAGE
Lloh927:
	add	x8, x8, l__unnamed_cfstring_.67@PAGEOFF
	b	LBB20_13
LBB20_4:
	mov	w23, #0                         ; =0x0
	ldrb	w9, [x9, _gShown@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB20_38
; %bb.5:
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB20_38
LBB20_6:
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB20_11
; %bb.7:
Lloh928:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh929:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cbz	x0, LBB20_11
; %bb.8:
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cmp	x0, #16, lsl #12                ; =65536
	b.ls	LBB20_15
; %bb.9:
Lloh930:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh931:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh932:
	adrp	x9, l__unnamed_cfstring_.73@PAGE
Lloh933:
	add	x9, x9, l__unnamed_cfstring_.73@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB20_14
; %bb.10:
	ldr	x21, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
Lloh934:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh935:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh936:
	adrp	x2, l__unnamed_cfstring_.76@PAGE
Lloh937:
	add	x2, x2, l__unnamed_cfstring_.76@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB20_38
LBB20_11:
	cbz	x20, LBB20_14
; %bb.12:
	mov	w23, #0                         ; =0x0
Lloh938:
	adrp	x8, l__unnamed_cfstring_.70@PAGE
Lloh939:
	add	x8, x8, l__unnamed_cfstring_.70@PAGEOFF
LBB20_13:
	str	x8, [x20]
	b	LBB20_38
LBB20_14:
	mov	w23, #0                         ; =0x0
	b	LBB20_38
LBB20_15:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh940:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh941:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
Ltmp853:
	mov	x0, x19
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp854:
; %bb.16:
	mov	x24, x0
	cbz	x0, LBB20_19
; %bb.17:
Lloh942:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.81@PAGE
Lloh943:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.81@PAGEOFF]
	str	xzr, [sp, #24]
Lloh944:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.83@PAGE
Lloh945:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.83@PAGEOFF]
Ltmp855:
	add	x4, sp, #24
	mov	x2, x24
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp856:
; %bb.18:
	mov	x21, x0
	ldr	x22, [sp, #24]
	mov	x0, x22
	bl	_objc_retain
	b	LBB20_20
LBB20_19:
	mov	x21, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
LBB20_20:
	mov	x0, x24
	bl	_objc_release
LBB20_21:
Lloh946:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh947:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB20_28
; %bb.22:
	mov	x0, x21
	bl	_objc_retain
Lloh948:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh949:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh950:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh951:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
	cbz	x0, LBB20_24
; %bb.23:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB20_32
LBB20_24:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB20_30
; %bb.25:
Lloh952:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh953:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
	cmp	x0, #1, lsl #12                 ; =4096
	b.ls	LBB20_30
; %bb.26:
	cbz	x20, LBB20_34
; %bb.27:
	ldr	x23, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
Lloh954:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh955:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	mov	w8, #4096                       ; =0x1000
	stp	x0, x8, [sp]
Lloh956:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh957:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB20_35
LBB20_28:
	cbz	x20, LBB20_31
; %bb.29:
	ldr	x23, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh958:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh959:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh960:
	adrp	x8, l__unnamed_cfstring_.92@PAGE
Lloh961:
	add	x8, x8, l__unnamed_cfstring_.92@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Lloh962:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh963:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	str	x8, [sp]
Lloh964:
	adrp	x2, l__unnamed_cfstring_.87@PAGE
Lloh965:
	add	x2, x2, l__unnamed_cfstring_.87@PAGEOFF
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB20_36
LBB20_30:
	bl	_CACurrentMediaTime
	fsub	d0, d0, d8
Lloh966:
	adrp	x8, lCPI20_0@PAGE
Lloh967:
	ldr	d1, [x8, lCPI20_0@PAGEOFF]
	fmul	d0, d0, d1
Lloh968:
	adrp	x8, lCPI20_1@PAGE
Lloh969:
	ldr	d1, [x8, lCPI20_1@PAGEOFF]
	fcmp	d0, d1
	movi.2d	v1, #0000000000000000
	fccmp	d0, d1, #8, le
	fcsel	d8, d1, d0, lt
Lloh970:
	adrp	x20, _gRenderLock@PAGE
Lloh971:
	add	x20, x20, _gRenderLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
	mov	x0, x21
	bl	_objc_retain
	adrp	x8, _gPendingScene@PAGE
	ldr	x0, [x8, _gPendingScene@PAGEOFF]
	str	x21, [x8, _gPendingScene@PAGEOFF]
	bl	_objc_release
Lloh972:
	adrp	x8, _gPendingGen@PAGE
	ldr	w9, [x8, _gPendingGen@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _gPendingGen@PAGEOFF]
Lloh973:
	adrp	x8, _gPushes@PAGE
	ldr	x9, [x8, _gPushes@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gPushes@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
Lloh974:
	adrp	x8, _gLastBytes@PAGE
	str	x0, [x8, _gLastBytes@PAGEOFF]
Lloh975:
	adrp	x8, _gLastSendMs@PAGE
	str	d8, [x8, _gLastSendMs@PAGEOFF]
	bl	_CACurrentMediaTime
Lloh976:
	adrp	x8, _gLastSendAt@PAGE
	str	d0, [x8, _gLastSendAt@PAGEOFF]
Lloh977:
	adrp	x8, _gSendEwmaMs@PAGE
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Lloh978:
	adrp	x9, lCPI20_2@PAGE
Lloh979:
	ldr	d1, [x9, lCPI20_2@PAGEOFF]
	fmul	d1, d8, d1
Lloh980:
	adrp	x9, lCPI20_3@PAGE
Lloh981:
	ldr	d2, [x9, lCPI20_3@PAGEOFF]
	fmadd	d1, d0, d2, d1
	fcmp	d0, #0.0
	fcsel	d0, d1, d8, gt
	str	d0, [x8, _gSendEwmaMs@PAGEOFF]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	mov	w23, #1                         ; =0x1
	b	LBB20_35
LBB20_31:
	mov	w23, #0                         ; =0x0
	b	LBB20_37
LBB20_32:
	cbz	x20, LBB20_34
; %bb.33:
	mov	w23, #0                         ; =0x0
Lloh982:
	adrp	x8, l__unnamed_cfstring_.101@PAGE
Lloh983:
	add	x8, x8, l__unnamed_cfstring_.101@PAGEOFF
	str	x8, [x20]
	b	LBB20_35
LBB20_34:
	mov	w23, #0                         ; =0x0
LBB20_35:
	mov	x0, x24
	bl	_objc_release
	mov	x24, x21
LBB20_36:
	mov	x0, x24
	bl	_objc_release
LBB20_37:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB20_38:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB20_39:
Ltmp857:
	cmp	w1, #1
	b.ne	LBB20_41
; %bb.40:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
	b	LBB20_21
LBB20_41:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh926, Lloh927
	.loh AdrpLdr	Lloh928, Lloh929
	.loh AdrpAdd	Lloh932, Lloh933
	.loh AdrpAdrp	Lloh930, Lloh931
	.loh AdrpAdd	Lloh936, Lloh937
	.loh AdrpLdr	Lloh934, Lloh935
	.loh AdrpAdd	Lloh938, Lloh939
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpLdr	Lloh944, Lloh945
	.loh AdrpAdrp	Lloh942, Lloh944
	.loh AdrpLdr	Lloh942, Lloh943
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpAdd	Lloh950, Lloh951
	.loh AdrpLdr	Lloh948, Lloh949
	.loh AdrpLdr	Lloh952, Lloh953
	.loh AdrpAdd	Lloh956, Lloh957
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpAdd	Lloh960, Lloh961
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpLdr	Lloh980, Lloh981
	.loh AdrpAdrp	Lloh978, Lloh980
	.loh AdrpLdr	Lloh978, Lloh979
	.loh AdrpAdrp	Lloh976, Lloh977
	.loh AdrpAdrp	Lloh974, Lloh975
	.loh AdrpAdrp	Lloh972, Lloh973
	.loh AdrpAdd	Lloh970, Lloh971
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpAdrp	Lloh966, Lloh968
	.loh AdrpLdr	Lloh966, Lloh967
	.loh AdrpAdd	Lloh982, Lloh983
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table20:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp853-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp853
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp853-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp856-Ltmp853                ;   Call between Ltmp853 and Ltmp856
	.uleb128 Ltmp857-Lfunc_begin6           ;     jumps to Ltmp857
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp856-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Lfunc_end6-Ltmp856             ;   Call between Ltmp856 and Lfunc_end6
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
Ltmp1335:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1335
Lttbase6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_load_html        ; -- Begin function script_canvas_load_html
	.p2align	2
_script_canvas_load_html:               ; @script_canvas_load_html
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
	mov	x21, x1
	mov	x19, x0
	bl	_objc_retain
	cbz	x21, LBB21_2
; %bb.1:
	str	xzr, [x21]
LBB21_2:
Lloh984:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh985:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB21_4
; %bb.3:
	mov	x0, x19
	bl	_objc_release
	mov	x19, #0                         ; =0x0
LBB21_4:
Lloh986:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh987:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x20, x0
	cmp	x0, #128, lsl #12               ; =524288
	b.hi	LBB21_10
; %bb.5:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB21_7
; %bb.6:
Lloh988:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh989:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB21_7:
	adrp	x21, _gCustomHTML@PAGE
	ldr	x8, [x21, _gCustomHTML@PAGEOFF]
	str	x0, [x21, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _gCustomHTML@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB21_12
; %bb.8:
	adrp	x8, _script_canvas_load_html.logged@PAGE
	ldrb	w9, [x8, _script_canvas_load_html.logged@PAGEOFF]
	tbnz	w9, #0, LBB21_12
; %bb.9:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _script_canvas_load_html.logged@PAGEOFF]
Lloh990:
	adrp	x0, l__unnamed_cfstring_.112@PAGE
Lloh991:
	add	x0, x0, l__unnamed_cfstring_.112@PAGEOFF
	bl	_rl_log
	b	LBB21_12
LBB21_10:
	cbz	x21, LBB21_12
; %bb.11:
Lloh992:
	adrp	x8, l__unnamed_cfstring_.109@PAGE
Lloh993:
	add	x8, x8, l__unnamed_cfstring_.109@PAGEOFF
	str	x8, [x21]
LBB21_12:
	cmp	x20, #128, lsl #12              ; =524288
	cset	w20, ls
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh984, Lloh985
	.loh AdrpLdr	Lloh986, Lloh987
	.loh AdrpLdr	Lloh988, Lloh989
	.loh AdrpAdd	Lloh990, Lloh991
	.loh AdrpAdd	Lloh992, Lloh993
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_eval             ; -- Begin function script_canvas_eval
	.p2align	2
_script_canvas_eval:                    ; @script_canvas_eval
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
	cbz	x20, LBB22_5
; %bb.1:
	str	xzr, [x20]
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB22_3
; %bb.2:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbnz	w8, #0, LBB22_7
LBB22_3:
	mov	w21, #0                         ; =0x0
Lloh994:
	adrp	x8, l__unnamed_cfstring_.67@PAGE
Lloh995:
	add	x8, x8, l__unnamed_cfstring_.67@PAGEOFF
LBB22_4:
	str	x8, [x20]
	b	LBB22_15
LBB22_5:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB22_15
; %bb.6:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB22_15
LBB22_7:
Lloh996:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh997:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB22_14
; %bb.8:
Lloh998:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh999:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB22_14
; %bb.9:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #128, lsl #12               ; =524288
	b.ls	LBB22_12
; %bb.10:
	mov	w21, #0                         ; =0x0
	cbz	x20, LBB22_15
; %bb.11:
Lloh1000:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh1001:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	b	LBB22_4
LBB22_12:
	adrp	x8, _gEvalIgnores@PAGE
	ldr	w9, [x8, _gEvalIgnores@PAGEOFF]
	add	w10, w9, #1
	str	w10, [x8, _gEvalIgnores@PAGEOFF]
	cbnz	w9, LBB22_14
; %bb.13:
Lloh1002:
	adrp	x0, l__unnamed_cfstring_.118@PAGE
Lloh1003:
	add	x0, x0, l__unnamed_cfstring_.118@PAGEOFF
	bl	_rl_log
LBB22_14:
	mov	w21, #1                         ; =0x1
LBB22_15:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh994, Lloh995
	.loh AdrpLdr	Lloh996, Lloh997
	.loh AdrpLdr	Lloh998, Lloh999
	.loh AdrpAdd	Lloh1000, Lloh1001
	.loh AdrpAdd	Lloh1002, Lloh1003
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_title            ; -- Begin function script_canvas_title
	.p2align	2
_script_canvas_title:                   ; @script_canvas_title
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
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB23_5
; %bb.1:
	bl	_sc_check_driver_health
Lloh1004:
	adrp	x0, _gRenderLock@PAGE
Lloh1005:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
	bl	_sc_build_title_locked
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x20, _gTitleLast@PAGE
	ldr	x0, [x20, _gTitleLast@PAGEOFF]
	cbz	x0, LBB23_3
; %bb.2:
Lloh1006:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh1007:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB23_4
LBB23_3:
Lloh1008:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1009:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x8, [x20, _gTitleLast@PAGEOFF]
	str	x0, [x20, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_CACurrentMediaTime
	adrp	x8, _gLastTitleChange@PAGE
	str	d0, [x8, _gLastTitleChange@PAGEOFF]
LBB23_4:
Lloh1010:
	adrp	x0, _gRenderLock@PAGE
Lloh1011:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB23_6
LBB23_5:
Lloh1012:
	adrp	x19, l__unnamed_cfstring_.51@PAGE
Lloh1013:
	add	x19, x19, l__unnamed_cfstring_.51@PAGEOFF
LBB23_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1336
	brk	#0xc471
Ltmp1336:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh1004, Lloh1005
	.loh AdrpLdr	Lloh1006, Lloh1007
	.loh AdrpLdr	Lloh1008, Lloh1009
	.loh AdrpAdd	Lloh1010, Lloh1011
	.loh AdrpAdd	Lloh1012, Lloh1013
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_check_driver_health
lCPI24_0:
	.quad	0x3ff3333333333333              ; double 1.2
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_check_driver_health:                ; @sc_check_driver_health
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	adrp	x9, _gNativeReady@PAGE
	ldrb	w9, [x9, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	b.eq	LBB24_7
; %bb.1:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	tbnz	w8, #0, LBB24_7
; %bb.2:
	bl	_CACurrentMediaTime
Lloh1014:
	adrp	x8, _gDisplayLink@PAGE
Lloh1015:
	ldr	x8, [x8, _gDisplayLink@PAGEOFF]
	cbz	x8, LBB24_8
; %bb.3:
Lloh1016:
	adrp	x8, _gTotalTicks@PAGE
Lloh1017:
	ldr	w8, [x8, _gTotalTicks@PAGEOFF]
	cbnz	w8, LBB24_6
; %bb.4:
Lloh1018:
	adrp	x8, _gSetupTime@PAGE
Lloh1019:
	ldr	d1, [x8, _gSetupTime@PAGEOFF]
	fsub	d1, d0, d1
Lloh1020:
	adrp	x8, lCPI24_0@PAGE
Lloh1021:
	ldr	d2, [x8, lCPI24_0@PAGEOFF]
	fcmp	d1, d2
	b.le	LBB24_6
; %bb.5:
Lloh1022:
	adrp	x0, l__unnamed_cfstring_.811@PAGE
Lloh1023:
	add	x0, x0, l__unnamed_cfstring_.811@PAGEOFF
	b	LBB24_10
LBB24_6:
Lloh1024:
	adrp	x8, _gLastTickTime@PAGE
Lloh1025:
	ldr	d1, [x8, _gLastTickTime@PAGEOFF]
	fsub	d0, d0, d1
	fcmp	d1, #0.0
	fmov	d1, #1.50000000
	fccmp	d0, d1, #4, gt
	b.gt	LBB24_9
LBB24_7:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB24_8:
Lloh1026:
	adrp	x0, l__unnamed_cfstring_.808@PAGE
Lloh1027:
	add	x0, x0, l__unnamed_cfstring_.808@PAGEOFF
	b	LBB24_10
LBB24_9:
Lloh1028:
	adrp	x0, l__unnamed_cfstring_.814@PAGE
Lloh1029:
	add	x0, x0, l__unnamed_cfstring_.814@PAGEOFF
LBB24_10:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1337
	brk	#0xc471
Ltmp1337:
	b	_sc_use_timer_driver
	.loh AdrpLdr	Lloh1014, Lloh1015
	.loh AdrpLdr	Lloh1016, Lloh1017
	.loh AdrpLdr	Lloh1020, Lloh1021
	.loh AdrpAdrp	Lloh1018, Lloh1020
	.loh AdrpLdr	Lloh1018, Lloh1019
	.loh AdrpAdd	Lloh1022, Lloh1023
	.loh AdrpLdr	Lloh1024, Lloh1025
	.loh AdrpAdd	Lloh1026, Lloh1027
	.loh AdrpAdd	Lloh1028, Lloh1029
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_build_title_locked
_sc_build_title_locked:                 ; @sc_build_title_locked
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh1030:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1031:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1032:
	adrp	x8, _gFps@PAGE
Lloh1033:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh1034:
	adrp	x8, _gDrawFps@PAGE
Lloh1035:
	ldr	d1, [x8, _gDrawFps@PAGEOFF]
Lloh1036:
	adrp	x8, _gTargetFps@PAGE
Lloh1037:
	ldr	d2, [x8, _gTargetFps@PAGEOFF]
Lloh1038:
	adrp	x8, _gDrawMs@PAGE
Lloh1039:
	ldr	d3, [x8, _gDrawMs@PAGEOFF]
Lloh1040:
	adrp	x8, _gOpsCount@PAGE
Lloh1041:
	adrp	x9, _gRenderRot@PAGE
Lloh1042:
	adrp	x10, _gViewW@PAGE
Lloh1043:
	ldr	d4, [x10, _gViewW@PAGEOFF]
Lloh1044:
	adrp	x10, _gViewH@PAGE
Lloh1045:
	ldr	d5, [x10, _gViewH@PAGEOFF]
Lloh1046:
	adrp	x10, _gDpr@PAGE
Lloh1047:
	ldr	d6, [x10, _gDpr@PAGEOFF]
Lloh1048:
	adrp	x10, _gVH@PAGE
Lloh1049:
	ldr	d7, [x10, _gVH@PAGEOFF]
Lloh1050:
	adrp	x10, _gUseTimerDriver@PAGE
	ldrb	w10, [x10, _gUseTimerDriver@PAGEOFF]
Lloh1051:
	adrp	x11, l__unnamed_cfstring_.820@PAGE
Lloh1052:
	add	x11, x11, l__unnamed_cfstring_.820@PAGEOFF
Lloh1053:
	adrp	x12, l__unnamed_cfstring_.190@PAGE
Lloh1054:
	add	x12, x12, l__unnamed_cfstring_.190@PAGEOFF
	cmp	w10, #0
	csel	x10, x12, x11, ne
Lloh1055:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh1056:
	ldr	x1, [x11, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Lloh1057:
	ldr	w8, [x8, _gOpsCount@PAGEOFF]
Lloh1058:
	ldr	w9, [x9, _gRenderRot@PAGEOFF]
	stp	xzr, xzr, [sp, #72]
	str	x10, [sp, #96]
	str	d7, [sp, #88]
	stp	d5, d6, [sp, #56]
	str	d4, [sp, #48]
	stp	x8, x9, [sp, #32]
Lloh1059:
	adrp	x2, l__unnamed_cfstring_.817@PAGE
Lloh1060:
	add	x2, x2, l__unnamed_cfstring_.817@PAGEOFF
	stp	d2, d3, [sp, #16]
	stp	d0, d1, [sp]
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
	.loh AdrpAdd	Lloh1059, Lloh1060
	.loh AdrpLdr	Lloh1055, Lloh1056
	.loh AdrpAdd	Lloh1053, Lloh1054
	.loh AdrpAdd	Lloh1051, Lloh1052
	.loh AdrpAdrp	Lloh1048, Lloh1050
	.loh AdrpLdr	Lloh1048, Lloh1049
	.loh AdrpAdrp	Lloh1046, Lloh1048
	.loh AdrpLdr	Lloh1046, Lloh1047
	.loh AdrpAdrp	Lloh1044, Lloh1046
	.loh AdrpLdr	Lloh1044, Lloh1045
	.loh AdrpAdrp	Lloh1042, Lloh1044
	.loh AdrpLdr	Lloh1042, Lloh1043
	.loh AdrpLdr	Lloh1041, Lloh1058
	.loh AdrpLdr	Lloh1040, Lloh1057
	.loh AdrpAdrp	Lloh1038, Lloh1040
	.loh AdrpLdr	Lloh1038, Lloh1039
	.loh AdrpAdrp	Lloh1036, Lloh1038
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpAdrp	Lloh1034, Lloh1036
	.loh AdrpLdr	Lloh1034, Lloh1035
	.loh AdrpAdrp	Lloh1032, Lloh1034
	.loh AdrpLdr	Lloh1032, Lloh1033
	.loh AdrpAdrp	Lloh1030, Lloh1032
	.loh AdrpLdr	Lloh1030, Lloh1031
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_orientation      ; -- Begin function script_canvas_orientation
	.p2align	2
_script_canvas_orientation:             ; @script_canvas_orientation
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #368
	stp	d9, d8, [sp, #256]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #272]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #288]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #304]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #320]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #336]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #352]            ; 16-byte Folded Spill
	add	x29, sp, #352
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
Lloh1061:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1062:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1063:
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
Lloh1064:
	adrp	x8, l__unnamed_cfstring_.121@PAGE
Lloh1065:
	add	x8, x8, l__unnamed_cfstring_.121@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1066:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh1067:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh1068:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh1069:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #136]
Lloh1070:
	adrp	x8, l__unnamed_cfstring_.127@PAGE
Lloh1071:
	add	x8, x8, l__unnamed_cfstring_.127@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1072:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh1073:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #144]
Lloh1074:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh1075:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1076:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh1077:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #152]
Lloh1078:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh1079:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1080:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh1081:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #160]
Lloh1082:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh1083:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1084:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh1085:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #168]
Lloh1086:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh1087:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh1088:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh1089:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x0, [sp, #176]
	str	x8, [sp, #80]
Lloh1090:
	adrp	x8, _gRotationSource@PAGE
Lloh1091:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB26_2
; %bb.1:
Lloh1092:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh1093:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB26_3
LBB26_2:
Lloh1094:
	adrp	x8, l__unnamed_cfstring_.196@PAGE
Lloh1095:
	add	x8, x8, l__unnamed_cfstring_.196@PAGEOFF
LBB26_3:
	cmp	w26, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w26, w9, #4, ne
	fcvtzs	w9, d8
	csel	w19, w10, w9, eq
	csel	w28, w9, w10, eq
	str	x8, [sp, #184]
Lloh1096:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh1097:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1098:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh1099:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #192]
Lloh1100:
	adrp	x8, l__unnamed_cfstring_.150@PAGE
Lloh1101:
	add	x8, x8, l__unnamed_cfstring_.150@PAGEOFF
	str	x8, [sp, #96]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #200]
Lloh1102:
	adrp	x8, l__unnamed_cfstring_.153@PAGE
Lloh1103:
	add	x8, x8, l__unnamed_cfstring_.153@PAGEOFF
	str	x8, [sp, #104]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #208]
Lloh1104:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh1105:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
	str	x8, [sp, #112]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #216]
Lloh1106:
	adrp	x8, l__unnamed_cfstring_.159@PAGE
Lloh1107:
	add	x8, x8, l__unnamed_cfstring_.159@PAGEOFF
	str	x8, [sp, #120]
	ldr	x20, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	bl	_sc_device_max_fps
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1108:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh1109:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
	str	x8, [sp, #128]
Lloh1110:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh1111:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	stp	x0, x8, [sp, #224]
Lloh1112:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh1113:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh1114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.167@PAGE
Lloh1115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.167@PAGEOFF]
	add	x2, sp, #136
	add	x3, sp, #32
	mov	w4, #13                         ; =0xd
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x28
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
Lloh1116:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1117:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1118:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB26_5
; %bb.4:
	mov	x0, x23
	ldp	x29, x30, [sp, #352]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #336]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #320]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #304]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #288]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #272]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #256]              ; 16-byte Folded Reload
	add	sp, sp, #368
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1338
	brk	#0xc471
Ltmp1338:
	b	_objc_autoreleaseReturnValue
LBB26_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh1090, Lloh1091
	.loh AdrpAdd	Lloh1088, Lloh1089
	.loh AdrpAdd	Lloh1086, Lloh1087
	.loh AdrpLdr	Lloh1084, Lloh1085
	.loh AdrpAdd	Lloh1082, Lloh1083
	.loh AdrpLdr	Lloh1080, Lloh1081
	.loh AdrpAdd	Lloh1078, Lloh1079
	.loh AdrpLdr	Lloh1076, Lloh1077
	.loh AdrpAdd	Lloh1074, Lloh1075
	.loh AdrpLdr	Lloh1072, Lloh1073
	.loh AdrpAdd	Lloh1070, Lloh1071
	.loh AdrpLdr	Lloh1068, Lloh1069
	.loh AdrpAdrp	Lloh1066, Lloh1068
	.loh AdrpLdr	Lloh1066, Lloh1067
	.loh AdrpAdd	Lloh1064, Lloh1065
	.loh AdrpLdrGotLdr	Lloh1061, Lloh1062, Lloh1063
	.loh AdrpAdd	Lloh1092, Lloh1093
	.loh AdrpAdd	Lloh1094, Lloh1095
	.loh AdrpLdrGotLdr	Lloh1116, Lloh1117, Lloh1118
	.loh AdrpLdr	Lloh1114, Lloh1115
	.loh AdrpAdrp	Lloh1112, Lloh1114
	.loh AdrpLdr	Lloh1112, Lloh1113
	.loh AdrpAdd	Lloh1110, Lloh1111
	.loh AdrpAdd	Lloh1108, Lloh1109
	.loh AdrpAdd	Lloh1106, Lloh1107
	.loh AdrpAdd	Lloh1104, Lloh1105
	.loh AdrpAdd	Lloh1102, Lloh1103
	.loh AdrpAdd	Lloh1100, Lloh1101
	.loh AdrpLdr	Lloh1098, Lloh1099
	.loh AdrpAdd	Lloh1096, Lloh1097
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
	b.ge	LBB27_2
; %bb.1:
Lloh1119:
	adrp	x8, _gLastRotation@PAGE
Lloh1120:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB27_60
LBB27_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1121:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.823@PAGE
Lloh1122:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.823@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.821@PAGE
	tbnz	w9, #0, LBB27_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.821@PAGEOFF]
Ltmp858:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp859:
; %bb.4:
	mov	x20, x0
Lloh1123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.825@PAGE
Lloh1124:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.825@PAGEOFF]
Ltmp860:
	bl	_objc_msgSend
Ltmp861:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB27_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.821@PAGEOFF]
Ltmp863:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp864:
; %bb.7:
	mov	x19, x0
Lloh1125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.827@PAGE
Lloh1126:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.827@PAGEOFF]
Ltmp865:
	bl	_objc_msgSend
Ltmp866:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB27_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.647@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.647@PAGEOFF]
Lloh1127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.649@PAGE
Lloh1128:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.649@PAGEOFF]
Ltmp868:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp869:
; %bb.10:
	mov	x22, x0
Lloh1129:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.829@PAGE
Lloh1130:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.829@PAGEOFF]
Ltmp870:
	bl	_objc_msgSend
Ltmp871:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB27_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.647@PAGEOFF]
Ltmp873:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp874:
; %bb.13:
	mov	x22, x0
	cbz	x0, LBB27_18
; %bb.14:
Lloh1131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.831@PAGE
Lloh1132:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.831@PAGEOFF]
Ltmp875:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp876:
; %bb.15:
	tbz	w0, #0, LBB27_18
; %bb.16:
Ltmp877:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp878:
; %bb.17:
	mov	x19, x0
	b	LBB27_19
LBB27_18:
	mov	w19, #0                         ; =0x0
LBB27_19:
	mov	x0, x22
	bl	_objc_release
LBB27_20:
Ltmp880:
Lloh1133:
	adrp	x0, l__unnamed_cfstring_.834@PAGE
Lloh1134:
	add	x0, x0, l__unnamed_cfstring_.834@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp881:
; %bb.21:
	cbz	x0, LBB27_36
; %bb.22:
Ltmp883:
	bl	_objc_alloc_init
Ltmp884:
; %bb.23:
	mov	x23, x0
	cbz	x0, LBB27_28
; %bb.24:
Lloh1135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.831@PAGE
Lloh1136:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.831@PAGEOFF]
Ltmp885:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp886:
; %bb.25:
	tbz	w0, #0, LBB27_28
; %bb.26:
Ltmp887:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp888:
; %bb.27:
	mov	x22, x0
	b	LBB27_29
LBB27_28:
	mov	w22, #0                         ; =0x0
LBB27_29:
	mov	x0, x23
	bl	_objc_release
	b	LBB27_37
LBB27_30:
Ltmp862:
	cmp	w1, #1
	b.ne	LBB27_93
; %bb.31:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB27_6
LBB27_32:
Ltmp882:
	b	LBB27_34
LBB27_33:
Ltmp889:
LBB27_34:
	cmp	w1, #1
	b.ne	LBB27_93
; %bb.35:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB27_36:
	mov	w22, #0                         ; =0x0
LBB27_37:
Ltmp890:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp891:
; %bb.38:
	mov	x24, x0
	cbz	x0, LBB27_41
; %bb.39:
Lloh1137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.836@PAGE
Lloh1138:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.836@PAGEOFF]
Ltmp892:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp893:
; %bb.40:
	mov	x23, x0
	b	LBB27_42
LBB27_41:
	mov	w23, #0                         ; =0x0
LBB27_42:
	mov	x0, x24
	bl	_objc_release
LBB27_43:
Lloh1139:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh1140:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh1141:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh1142:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh1143:
	adrp	x8, _gFbsOrientRaw@PAGE
	str	w22, [x8, _gFbsOrientRaw@PAGEOFF]
	cmp	w19, #2
	b.gt	LBB27_48
; %bb.44:
	cmp	w19, #1
	b.eq	LBB27_56
; %bb.45:
	cmp	w19, #2
	b.ne	LBB27_52
; %bb.46:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB27_47:
	mov	w9, #180                        ; =0xb4
	b	LBB27_59
LBB27_48:
	cmp	w19, #3
	b.eq	LBB27_57
; %bb.49:
	cmp	w19, #4
	b.ne	LBB27_52
; %bb.50:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB27_51:
	mov	w9, #270                        ; =0x10e
	b	LBB27_59
LBB27_52:
	cmp	w20, #2
	b.gt	LBB27_61
; %bb.53:
	cmp	w20, #1
	b.eq	LBB27_68
; %bb.54:
	cmp	w20, #2
	b.ne	LBB27_64
; %bb.55:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB27_47
LBB27_56:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	b	LBB27_59
LBB27_57:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB27_58:
	mov	w9, #90                         ; =0x5a
LBB27_59:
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
LBB27_60:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB27_61:
	cmp	w20, #3
	b.eq	LBB27_69
; %bb.62:
	cmp	w20, #4
	b.ne	LBB27_64
; %bb.63:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB27_51
LBB27_64:
	cmp	w22, #2
	b.gt	LBB27_70
; %bb.65:
	cmp	w22, #1
	b.eq	LBB27_77
; %bb.66:
	cmp	w22, #2
	b.ne	LBB27_73
; %bb.67:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB27_47
LBB27_68:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB27_59
LBB27_69:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB27_58
LBB27_70:
	cmp	w22, #3
	b.eq	LBB27_78
; %bb.71:
	cmp	w22, #4
	b.ne	LBB27_73
; %bb.72:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB27_51
LBB27_73:
	cmp	w23, #2
	b.gt	LBB27_79
; %bb.74:
	cmp	w23, #1
	b.eq	LBB27_83
; %bb.75:
	cmp	w23, #2
	b.ne	LBB27_82
; %bb.76:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB27_47
LBB27_77:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB27_59
LBB27_78:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB27_58
LBB27_79:
	cmp	w23, #3
	b.eq	LBB27_84
; %bb.80:
	cmp	w23, #4
	b.ne	LBB27_82
; %bb.81:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB27_51
LBB27_82:
	mov	w19, #4                         ; =0x4
	mov	w9, #-1                         ; =0xffffffff
	mov	w8, #1                          ; =0x1
	b	LBB27_59
LBB27_83:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB27_59
LBB27_84:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB27_58
LBB27_85:
Ltmp894:
	cmp	w1, #1
	b.ne	LBB27_93
; %bb.86:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB27_43
LBB27_87:
Ltmp879:
	cmp	w1, #1
	b.ne	LBB27_93
; %bb.88:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB27_20
LBB27_89:
Ltmp872:
	cmp	w1, #1
	b.ne	LBB27_93
; %bb.90:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB27_12
LBB27_91:
Ltmp867:
	cmp	w1, #1
	b.ne	LBB27_93
; %bb.92:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB27_9
LBB27_93:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1119, Lloh1120
	.loh AdrpLdr	Lloh1121, Lloh1122
	.loh AdrpLdr	Lloh1123, Lloh1124
	.loh AdrpLdr	Lloh1125, Lloh1126
	.loh AdrpLdr	Lloh1127, Lloh1128
	.loh AdrpLdr	Lloh1129, Lloh1130
	.loh AdrpLdr	Lloh1131, Lloh1132
	.loh AdrpAdd	Lloh1133, Lloh1134
	.loh AdrpLdr	Lloh1135, Lloh1136
	.loh AdrpLdr	Lloh1137, Lloh1138
	.loh AdrpAdrp	Lloh1142, Lloh1143
	.loh AdrpAdrp	Lloh1141, Lloh1142
	.loh AdrpAdrp	Lloh1140, Lloh1141
	.loh AdrpAdrp	Lloh1139, Lloh1140
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table27:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Ltmp858-Lfunc_begin7           ; >> Call Site 1 <<
	.uleb128 Ltmp861-Ltmp858                ;   Call between Ltmp858 and Ltmp861
	.uleb128 Ltmp862-Lfunc_begin7           ;     jumps to Ltmp862
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp861-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp863-Ltmp861                ;   Call between Ltmp861 and Ltmp863
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp863-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp866-Ltmp863                ;   Call between Ltmp863 and Ltmp866
	.uleb128 Ltmp867-Lfunc_begin7           ;     jumps to Ltmp867
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp866-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp868-Ltmp866                ;   Call between Ltmp866 and Ltmp868
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp868-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp871-Ltmp868                ;   Call between Ltmp868 and Ltmp871
	.uleb128 Ltmp872-Lfunc_begin7           ;     jumps to Ltmp872
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp871-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp873-Ltmp871                ;   Call between Ltmp871 and Ltmp873
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp873-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp878-Ltmp873                ;   Call between Ltmp873 and Ltmp878
	.uleb128 Ltmp879-Lfunc_begin7           ;     jumps to Ltmp879
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp878-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp880-Ltmp878                ;   Call between Ltmp878 and Ltmp880
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp880-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp881-Ltmp880                ;   Call between Ltmp880 and Ltmp881
	.uleb128 Ltmp882-Lfunc_begin7           ;     jumps to Ltmp882
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp883-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp888-Ltmp883                ;   Call between Ltmp883 and Ltmp888
	.uleb128 Ltmp889-Lfunc_begin7           ;     jumps to Ltmp889
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp888-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp890-Ltmp888                ;   Call between Ltmp888 and Ltmp890
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp890-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp893-Ltmp890                ;   Call between Ltmp890 and Ltmp893
	.uleb128 Ltmp894-Lfunc_begin7           ;     jumps to Ltmp894
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp893-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Lfunc_end7-Ltmp893             ;   Call between Ltmp893 and Lfunc_end7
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
Ltmp1339:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1339
Lttbase7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_window_size
lCPI28_0:
	.quad	0x408b500000000000              ; double 874
lCPI28_1:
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
Lloh1144:
	adrp	x8, _gWin@PAGE
Lloh1145:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh1146:
	adrp	x9, _gBounds.2@PAGE
Lloh1147:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh1148:
	adrp	x9, _gBounds.3@PAGE
Lloh1149:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB28_5
; %bb.1:
Lloh1150:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh1151:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh1152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh1153:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
Ltmp895:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp896:
; %bb.2:
	mov	x21, x0
Lloh1154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.626@PAGE
Lloh1155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.626@PAGEOFF]
Ltmp897:
	bl	_objc_msgSend
Ltmp898:
; %bb.3:
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x21
	bl	_objc_release
LBB28_4:
	fmov	d0, #1.00000000
	fcmp	d9, d0
Lloh1156:
	adrp	x8, lCPI28_1@PAGE
Lloh1157:
	ldr	d1, [x8, lCPI28_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh1158:
	adrp	x8, lCPI28_0@PAGE
Lloh1159:
	ldr	d0, [x8, lCPI28_0@PAGEOFF]
	fcsel	d0, d8, d0, gt
	b	LBB28_6
LBB28_5:
	str	d1, [x20]
LBB28_6:
	str	d0, [x19]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB28_7:
Ltmp899:
	cmp	w1, #1
	b.ne	LBB28_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh1160:
	adrp	x8, lCPI28_0@PAGE
Lloh1161:
	ldr	d8, [x8, lCPI28_0@PAGEOFF]
Lloh1162:
	adrp	x8, lCPI28_1@PAGE
Lloh1163:
	ldr	d9, [x8, lCPI28_1@PAGEOFF]
	b	LBB28_4
LBB28_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1148, Lloh1149
	.loh AdrpAdrp	Lloh1146, Lloh1148
	.loh AdrpLdr	Lloh1146, Lloh1147
	.loh AdrpLdr	Lloh1144, Lloh1145
	.loh AdrpLdr	Lloh1152, Lloh1153
	.loh AdrpAdrp	Lloh1150, Lloh1152
	.loh AdrpLdr	Lloh1150, Lloh1151
	.loh AdrpLdr	Lloh1154, Lloh1155
	.loh AdrpLdr	Lloh1158, Lloh1159
	.loh AdrpAdrp	Lloh1156, Lloh1158
	.loh AdrpLdr	Lloh1156, Lloh1157
	.loh AdrpLdr	Lloh1162, Lloh1163
	.loh AdrpAdrp	Lloh1160, Lloh1162
	.loh AdrpLdr	Lloh1160, Lloh1161
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table28:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp895-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp898-Ltmp895                ;   Call between Ltmp895 and Ltmp898
	.uleb128 Ltmp899-Lfunc_begin8           ;     jumps to Ltmp899
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp898-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Lfunc_end8-Ltmp898             ;   Call between Ltmp898 and Lfunc_end8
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
Ltmp1340:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1340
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
Lloh1164:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGE
Lloh1165:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.622@PAGEOFF]
Lloh1166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.624@PAGE
Lloh1167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.624@PAGEOFF]
Ltmp900:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp901:
; %bb.1:
	mov	x19, x0
Lloh1168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.853@PAGE
Lloh1169:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.853@PAGEOFF]
Ltmp902:
	bl	_objc_msgSend
Ltmp903:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	w0, #60                         ; =0x3c
	cmp	x20, #0
	b.le	LBB29_4
; %bb.3:
	cmp	w20, #0
	csel	w0, w20, w0, gt
LBB29_4:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB29_5:
Ltmp904:
	cmp	w1, #1
	b.ne	LBB29_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w0, #60                         ; =0x3c
	b	LBB29_4
LBB29_7:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1166, Lloh1167
	.loh AdrpAdrp	Lloh1164, Lloh1166
	.loh AdrpLdr	Lloh1164, Lloh1165
	.loh AdrpLdr	Lloh1168, Lloh1169
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table29:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp900-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp903-Ltmp900                ;   Call between Ltmp900 and Ltmp903
	.uleb128 Ltmp904-Lfunc_begin9           ;     jumps to Ltmp904
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp903-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Lfunc_end9-Ltmp903             ;   Call between Ltmp903 and Lfunc_end9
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
Ltmp1341:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1341
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function script_canvas_status
lCPI30_0:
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
	sub	sp, sp, #1888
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
Lloh1170:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1171:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1172:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	bl	_sc_check_driver_health
	mov.16b	v0, v8
	bl	_sc_detect_rotation
	mov	x20, x0
	stp	xzr, xzr, [sp, #504]
Ltmp905:
	add	x0, sp, #512
	add	x1, sp, #504
	bl	_sc_window_size
Ltmp906:
; %bb.1:
	cmp	w20, #90
	mov	w8, #270                        ; =0x10e
	ldp	d1, d0, [sp, #504]
	fcvtzs	w9, d1
	ccmp	w20, w8, #4, ne
	fcvtzs	w8, d0
	csel	w10, w9, w8, eq
	str	w10, [sp, #248]                 ; 4-byte Folded Spill
	csel	w8, w8, w9, eq
	str	w8, [sp, #240]                  ; 4-byte Folded Spill
Lloh1173:
	adrp	x0, _gRenderLock@PAGE
Lloh1174:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x19, _gNativeReady@PAGE
	ldrb	w8, [x19, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB30_3
; %bb.2:
	bl	_sc_build_title_locked
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #488]                  ; 8-byte Folded Spill
	b	LBB30_4
LBB30_3:
Lloh1175:
	adrp	x8, l__unnamed_cfstring_.51@PAGE
Lloh1176:
	add	x8, x8, l__unnamed_cfstring_.51@PAGEOFF
	str	x8, [sp, #488]                  ; 8-byte Folded Spill
LBB30_4:
	str	w20, [sp, #320]                 ; 4-byte Folded Spill
	ldrb	w8, [x19, _gNativeReady@PAGEOFF]
	adrp	x19, _gLastTitleChange@PAGE
	cmp	w8, #1
	b.ne	LBB30_8
; %bb.5:
	adrp	x20, _gTitleLast@PAGE
	ldr	x0, [x20, _gTitleLast@PAGEOFF]
	cbz	x0, LBB30_7
; %bb.6:
Lloh1177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh1178:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	ldr	x2, [sp, #488]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	tbnz	w0, #0, LBB30_8
LBB30_7:
Lloh1179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1180:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	ldr	x0, [sp, #488]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x8, [x20, _gTitleLast@PAGEOFF]
	str	x0, [x20, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	str	d8, [x19, _gLastTitleChange@PAGEOFF]
LBB30_8:
Lloh1181:
	adrp	x8, _gFps@PAGE
Lloh1182:
	ldr	d14, [x8, _gFps@PAGEOFF]
Lloh1183:
	adrp	x8, _gDrawFps@PAGE
Lloh1184:
	ldr	d13, [x8, _gDrawFps@PAGEOFF]
Lloh1185:
	adrp	x8, _gTargetFps@PAGE
Lloh1186:
	ldr	d12, [x8, _gTargetFps@PAGEOFF]
Lloh1187:
	adrp	x8, _gDrawMs@PAGE
Lloh1188:
	ldr	d11, [x8, _gDrawMs@PAGEOFF]
Lloh1189:
	adrp	x8, _gOpsCount@PAGE
Lloh1190:
	ldr	w8, [x8, _gOpsCount@PAGEOFF]
	str	w8, [sp, #464]                  ; 4-byte Folded Spill
Lloh1191:
	adrp	x8, _gRenderRot@PAGE
Lloh1192:
	ldr	w8, [x8, _gRenderRot@PAGEOFF]
	str	w8, [sp, #456]                  ; 4-byte Folded Spill
Lloh1193:
	adrp	x8, _gPushes@PAGE
Lloh1194:
	ldr	x9, [x8, _gPushes@PAGEOFF]
Lloh1195:
	adrp	x8, _gDropped@PAGE
Lloh1196:
	ldr	x8, [x8, _gDropped@PAGEOFF]
	stp	x8, x9, [sp, #384]              ; 16-byte Folded Spill
Lloh1197:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh1198:
	ldr	d10, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1199:
	adrp	x8, _gLastSendMs@PAGE
Lloh1200:
	ldr	d9, [x8, _gLastSendMs@PAGEOFF]
Lloh1201:
	adrp	x8, _gLastSendAt@PAGE
Lloh1202:
	ldr	d0, [x8, _gLastSendAt@PAGEOFF]
	str	d0, [sp, #216]                  ; 8-byte Folded Spill
Lloh1203:
	adrp	x8, _gLastBytes@PAGE
Lloh1204:
	ldr	x8, [x8, _gLastBytes@PAGEOFF]
	str	x8, [sp, #336]                  ; 8-byte Folded Spill
	ldr	d15, [x19, _gLastTitleChange@PAGEOFF]
Lloh1205:
	adrp	x8, _gLastDropReason@PAGE
Lloh1206:
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1207:
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w22, [x8, _gTitleSeen@PAGEOFF]
Lloh1208:
	adrp	x8, _gTitleReady@PAGE
	ldrb	w19, [x8, _gTitleReady@PAGEOFF]
Lloh1209:
	adrp	x8, _gCaptured@PAGE
	ldrb	w28, [x8, _gCaptured@PAGEOFF]
Lloh1210:
	adrp	x8, _gHiddenForRecording@PAGE
	ldrb	w27, [x8, _gHiddenForRecording@PAGEOFF]
Lloh1211:
	adrp	x8, _gCaptureProtectedActive@PAGE
	ldrb	w8, [x8, _gCaptureProtectedActive@PAGEOFF]
	str	w8, [sp, #496]                  ; 4-byte Folded Spill
Lloh1212:
	adrp	x0, _gRenderLock@PAGE
Lloh1213:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh1214:
	adrp	x8, _gRecordMode@PAGE
Lloh1215:
	ldr	x8, [x8, _gRecordMode@PAGEOFF]
Lloh1216:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh1217:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1218:
	adrp	x8, _gCaptureProtection@PAGE
Lloh1219:
	ldr	x8, [x8, _gCaptureProtection@PAGEOFF]
Lloh1220:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh1221:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
	bl	_objc_retain
	adrp	x8, _gCaptureMethod@PAGE
	ldrb	w8, [x8, _gCaptureMethod@PAGEOFF]
Lloh1222:
	adrp	x21, l__unnamed_cfstring_.51@PAGE
Lloh1223:
	add	x21, x21, l__unnamed_cfstring_.51@PAGEOFF
	adrp	x9, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.169@PAGE
	cbz	w8, LBB30_10
; %bb.9:
	ldr	x0, [x9, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Lloh1224:
	adrp	x2, _gCaptureMethod@PAGE
Lloh1225:
	add	x2, x2, _gCaptureMethod@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	b	LBB30_11
LBB30_10:
	mov	x25, x21
LBB30_11:
Lloh1226:
	adrp	x8, _gCaptureProbeSummary@PAGE
Lloh1227:
	ldr	x8, [x8, _gCaptureProbeSummary@PAGEOFF]
	cmp	x8, #0
	csel	x21, x21, x8, eq
	mov	x0, x21
	bl	_objc_retain
Lloh1228:
	adrp	x8, l__unnamed_cfstring_.172@PAGE
Lloh1229:
	add	x8, x8, l__unnamed_cfstring_.172@PAGEOFF
	str	x8, [sp, #880]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1230:
	adrp	x24, _gShown@PAGE
	ldrb	w2, [x24, _gShown@PAGEOFF]
Lloh1231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh1232:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	str	x0, [sp, #1264]
Lloh1233:
	adrp	x8, l__unnamed_cfstring_.175@PAGE
Lloh1234:
	add	x8, x8, l__unnamed_cfstring_.175@PAGEOFF
	str	x8, [sp, #888]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	str	x0, [sp, #1272]
Lloh1235:
	adrp	x8, l__unnamed_cfstring_.178@PAGE
Lloh1236:
	add	x8, x8, l__unnamed_cfstring_.178@PAGEOFF
	str	x8, [sp, #896]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1237:
	adrp	x8, l__unnamed_cfstring_.181@PAGE
Lloh1238:
	add	x8, x8, l__unnamed_cfstring_.181@PAGEOFF
Lloh1239:
	adrp	x9, l__unnamed_cfstring_.165@PAGE
Lloh1240:
	add	x9, x9, l__unnamed_cfstring_.165@PAGEOFF
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	str	x0, [sp, #1280]
	str	x9, [sp, #1288]
Lloh1241:
	adrp	x10, l__unnamed_cfstring_.162@PAGE
Lloh1242:
	add	x10, x10, l__unnamed_cfstring_.162@PAGEOFF
	str	x8, [sp, #904]
	str	x10, [sp, #912]
Lloh1243:
	adrp	x8, l__unnamed_cfstring_.184@PAGE
Lloh1244:
	add	x8, x8, l__unnamed_cfstring_.184@PAGEOFF
	str	x9, [sp, #1296]
	str	x9, [sp, #1304]
Lloh1245:
	adrp	x9, l__unnamed_cfstring_.187@PAGE
Lloh1246:
	add	x9, x9, l__unnamed_cfstring_.187@PAGEOFF
	str	x8, [sp, #920]
	str	x9, [sp, #928]
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
Lloh1247:
	adrp	x9, _gDisplayLink@PAGE
Lloh1248:
	ldr	x9, [x9, _gDisplayLink@PAGEOFF]
Lloh1249:
	adrp	x10, l__unnamed_cfstring_.193@PAGE
Lloh1250:
	add	x10, x10, l__unnamed_cfstring_.193@PAGEOFF
Lloh1251:
	adrp	x11, l__unnamed_cfstring_.196@PAGE
Lloh1252:
	add	x11, x11, l__unnamed_cfstring_.196@PAGEOFF
	cmp	x9, #0
	csel	x9, x11, x10, eq
Lloh1253:
	adrp	x10, l__unnamed_cfstring_.190@PAGE
Lloh1254:
	add	x10, x10, l__unnamed_cfstring_.190@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
Lloh1255:
	adrp	x9, l__unnamed_cfstring_.199@PAGE
Lloh1256:
	add	x9, x9, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #1312]
	str	x9, [sp, #936]
Lloh1257:
	adrp	x26, _gCustomHTML@PAGE
	ldr	x0, [x26, _gCustomHTML@PAGEOFF]
Lloh1258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1259:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
Lloh1260:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh1261:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
Lloh1262:
	adrp	x9, l__unnamed_cfstring_.205@PAGE
Lloh1263:
	add	x9, x9, l__unnamed_cfstring_.205@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	str	x8, [sp, #1320]
Lloh1264:
	adrp	x8, l__unnamed_cfstring_.208@PAGE
Lloh1265:
	add	x8, x8, l__unnamed_cfstring_.208@PAGEOFF
	str	x8, [sp, #944]
	ldr	x22, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	ldr	x0, [x26, _gCustomHTML@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cmp	x0, #0
	cset	w2, ne
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
	str	x0, [sp, #1328]
Lloh1266:
	adrp	x8, l__unnamed_cfstring_.211@PAGE
Lloh1267:
	add	x8, x8, l__unnamed_cfstring_.211@PAGEOFF
	str	x8, [sp, #952]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1268:
	adrp	x8, l__unnamed_cfstring_.214@PAGE
Lloh1269:
	add	x8, x8, l__unnamed_cfstring_.214@PAGEOFF
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	str	x0, [sp, #1336]
	ldr	x9, [sp, #312]                  ; 8-byte Folded Reload
	str	x9, [sp, #1344]
Lloh1270:
	adrp	x9, l__unnamed_cfstring_.217@PAGE
Lloh1271:
	add	x9, x9, l__unnamed_cfstring_.217@PAGEOFF
	str	x8, [sp, #960]
	str	x9, [sp, #968]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x23
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	str	x0, [sp, #1352]
Lloh1272:
	adrp	x8, l__unnamed_cfstring_.220@PAGE
Lloh1273:
	add	x8, x8, l__unnamed_cfstring_.220@PAGEOFF
	str	x8, [sp, #976]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	ldrb	w8, [x24, _gShown@PAGEOFF]
Lloh1274:
	adrp	x24, l__unnamed_cfstring_.51@PAGE
Lloh1275:
	add	x24, x24, l__unnamed_cfstring_.51@PAGEOFF
	eor	w9, w27, #0x1
	cmp	w8, #0
	csel	w2, w9, wzr, ne
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1276:
	adrp	x8, l__unnamed_cfstring_.223@PAGE
Lloh1277:
	add	x8, x8, l__unnamed_cfstring_.223@PAGEOFF
Lloh1278:
	adrp	x9, l__unnamed_cfstring_.226@PAGE
Lloh1279:
	add	x9, x9, l__unnamed_cfstring_.226@PAGEOFF
Lloh1280:
	adrp	x10, l__unnamed_cfstring_.229@PAGE
Lloh1281:
	add	x10, x10, l__unnamed_cfstring_.229@PAGEOFF
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	str	x0, [sp, #1360]
	str	x9, [sp, #1368]
	str	x8, [sp, #984]
	str	x10, [sp, #992]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	adrp	x8, _gCaptureObserverRegistered@PAGE
	ldrb	w2, [x8, _gCaptureObserverRegistered@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1282:
	adrp	x8, l__unnamed_cfstring_.232@PAGE
Lloh1283:
	add	x8, x8, l__unnamed_cfstring_.232@PAGEOFF
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
	str	x0, [sp, #1376]
	ldr	x9, [sp, #328]                  ; 8-byte Folded Reload
	str	x9, [sp, #1384]
Lloh1284:
	adrp	x9, l__unnamed_cfstring_.235@PAGE
Lloh1285:
	add	x9, x9, l__unnamed_cfstring_.235@PAGEOFF
	str	x8, [sp, #1000]
	str	x9, [sp, #1008]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp, #496]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1286:
	adrp	x8, l__unnamed_cfstring_.238@PAGE
Lloh1287:
	add	x8, x8, l__unnamed_cfstring_.238@PAGEOFF
Lloh1288:
	adrp	x9, l__unnamed_cfstring_.241@PAGE
Lloh1289:
	add	x9, x9, l__unnamed_cfstring_.241@PAGEOFF
	str	x8, [sp, #1016]
	str	x9, [sp, #1024]
Lloh1290:
	adrp	x8, _gOwner@PAGE
Lloh1291:
	ldr	x8, [x8, _gOwner@PAGEOFF]
Lloh1292:
	adrp	x9, l__unnamed_cfstring_.244@PAGE
Lloh1293:
	add	x9, x9, l__unnamed_cfstring_.244@PAGEOFF
	cmp	x8, #0
	csel	x8, x24, x8, eq
	stp	x25, x21, [sp, #56]             ; 16-byte Folded Spill
	str	x21, [sp, #1408]
	str	x8, [sp, #1416]
Lloh1294:
	adrp	x8, l__unnamed_cfstring_.247@PAGE
Lloh1295:
	add	x8, x8, l__unnamed_cfstring_.247@PAGEOFF
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
	str	x0, [sp, #1392]
	str	x25, [sp, #1400]
	str	x9, [sp, #1032]
	str	x8, [sp, #1040]
	ldr	x8, [sp, #488]                  ; 8-byte Folded Reload
	cmp	x8, #0
	csel	x8, x24, x8, eq
	str	x8, [sp, #1424]
Lloh1296:
	adrp	x8, l__unnamed_cfstring_.250@PAGE
Lloh1297:
	add	x8, x8, l__unnamed_cfstring_.250@PAGEOFF
	str	x8, [sp, #1048]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh1299:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	str	x0, [sp, #1432]
Lloh1300:
	adrp	x8, l__unnamed_cfstring_.253@PAGE
Lloh1301:
	add	x8, x8, l__unnamed_cfstring_.253@PAGEOFF
	str	x8, [sp, #1056]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	str	x0, [sp, #1440]
Lloh1302:
	adrp	x8, l__unnamed_cfstring_.256@PAGE
Lloh1303:
	add	x8, x8, l__unnamed_cfstring_.256@PAGEOFF
	str	x8, [sp, #1064]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
	str	x0, [sp, #1448]
Lloh1304:
	adrp	x8, l__unnamed_cfstring_.159@PAGE
Lloh1305:
	add	x8, x8, l__unnamed_cfstring_.159@PAGEOFF
	str	x8, [sp, #1072]
	ldr	x19, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	bl	_sc_device_max_fps
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
	str	x0, [sp, #1456]
Lloh1306:
	adrp	x8, l__unnamed_cfstring_.259@PAGE
Lloh1307:
	add	x8, x8, l__unnamed_cfstring_.259@PAGEOFF
	str	x8, [sp, #1080]
Lloh1308:
	adrp	x8, l__unnamed_cfstring_.262@PAGE
Lloh1309:
	add	x8, x8, l__unnamed_cfstring_.262@PAGEOFF
	str	x8, [sp, #800]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1310:
	adrp	x8, _gPrefFpsMin@PAGE
Lloh1311:
	ldr	s0, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.264@PAGE
Lloh1313:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.264@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
	str	x0, [sp, #840]
Lloh1314:
	adrp	x8, l__unnamed_cfstring_.267@PAGE
Lloh1315:
	add	x8, x8, l__unnamed_cfstring_.267@PAGEOFF
	str	x8, [sp, #808]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1316:
	adrp	x8, _gPrefFpsMax@PAGE
Lloh1317:
	ldr	s0, [x8, _gPrefFpsMax@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
	str	x0, [sp, #848]
Lloh1318:
	adrp	x8, l__unnamed_cfstring_.270@PAGE
Lloh1319:
	add	x8, x8, l__unnamed_cfstring_.270@PAGEOFF
	str	x8, [sp, #816]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1320:
	adrp	x8, _gPrefFpsPreferred@PAGE
Lloh1321:
	ldr	s0, [x8, _gPrefFpsPreferred@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
	str	x0, [sp, #856]
Lloh1322:
	adrp	x8, l__unnamed_cfstring_.273@PAGE
Lloh1323:
	add	x8, x8, l__unnamed_cfstring_.273@PAGEOFF
	str	x8, [sp, #824]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	adrp	x8, _gPrefFpsApplied@PAGE
	ldrb	w2, [x8, _gPrefFpsApplied@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	str	x0, [sp, #864]
Lloh1324:
	adrp	x8, l__unnamed_cfstring_.276@PAGE
Lloh1325:
	add	x8, x8, l__unnamed_cfstring_.276@PAGEOFF
	str	x8, [sp, #832]
Lloh1326:
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1327:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh1328:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Lloh1329:
	adrp	x2, _gPrefFpsSelector@PAGE
Lloh1330:
	add	x2, x2, _gPrefFpsSelector@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
	str	x0, [sp, #872]
Lloh1331:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh1332:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Lloh1333:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.167@PAGE
Lloh1334:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.167@PAGEOFF]
Ltmp907:
	add	x2, sp, #840
	add	x3, sp, #800
	str	x1, [sp, #496]                  ; 8-byte Folded Spill
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #480]                  ; 8-byte Folded Spill
Ltmp908:
	ldr	d12, [sp, #216]                 ; 8-byte Folded Reload
	ldr	w22, [sp, #320]                 ; 4-byte Folded Reload
; %bb.12:
	add	x19, sp, #1264
	ldr	x8, [sp, #480]                  ; 8-byte Folded Reload
	stur	x8, [x19, #200]
Lloh1335:
	adrp	x8, l__unnamed_cfstring_.279@PAGE
Lloh1336:
	add	x8, x8, l__unnamed_cfstring_.279@PAGEOFF
	str	x8, [sp, #1088]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp909:
	mov	x1, x27
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #472]                  ; 8-byte Folded Spill
Ltmp910:
; %bb.13:
	ldr	x8, [sp, #472]                  ; 8-byte Folded Reload
	stur	x8, [x19, #208]
Lloh1337:
	adrp	x8, l__unnamed_cfstring_.95@PAGE
Lloh1338:
	add	x8, x8, l__unnamed_cfstring_.95@PAGEOFF
	str	x8, [sp, #1096]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp911:
	mov	x1, x23
	ldr	w2, [sp, #464]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #464]                  ; 8-byte Folded Spill
Ltmp912:
; %bb.14:
	add	x19, sp, #1264
	ldr	x8, [sp, #464]                  ; 8-byte Folded Reload
	stur	x8, [x19, #216]
Lloh1339:
	adrp	x8, l__unnamed_cfstring_.282@PAGE
Lloh1340:
	add	x8, x8, l__unnamed_cfstring_.282@PAGEOFF
	str	x8, [sp, #1104]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp913:
	mov	x1, x23
	ldr	w2, [sp, #456]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #456]                  ; 8-byte Folded Spill
Ltmp914:
; %bb.15:
Lloh1341:
	adrp	x8, l__unnamed_cfstring_.285@PAGE
Lloh1342:
	add	x8, x8, l__unnamed_cfstring_.285@PAGEOFF
Lloh1343:
	adrp	x9, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh1344:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_@PAGEOFF
	ldr	x10, [sp, #456]                 ; 8-byte Folded Reload
	stur	x10, [x19, #224]
	str	x9, [sp, #1496]
Lloh1345:
	adrp	x9, l__unnamed_cfstring_.288@PAGE
Lloh1346:
	add	x9, x9, l__unnamed_cfstring_.288@PAGEOFF
	str	x8, [sp, #1112]
	str	x9, [sp, #1120]
Lloh1347:
	adrp	x8, l__unnamed_cfstring_.291@PAGE
Lloh1348:
	add	x8, x8, l__unnamed_cfstring_.291@PAGEOFF
	str	x8, [sp, #704]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1349:
	adrp	x8, _gViewW@PAGE
Lloh1350:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp915:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #448]                  ; 8-byte Folded Spill
Ltmp916:
; %bb.16:
	ldr	x8, [sp, #448]                  ; 8-byte Folded Reload
	str	x8, [sp, #752]
Lloh1351:
	adrp	x8, l__unnamed_cfstring_.294@PAGE
Lloh1352:
	add	x8, x8, l__unnamed_cfstring_.294@PAGEOFF
	str	x8, [sp, #712]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1353:
	adrp	x8, _gViewH@PAGE
Lloh1354:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp917:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]                  ; 8-byte Folded Spill
Ltmp918:
; %bb.17:
	add	x19, sp, #752
	ldr	x8, [sp, #440]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
Lloh1355:
	adrp	x8, l__unnamed_cfstring_.297@PAGE
Lloh1356:
	add	x8, x8, l__unnamed_cfstring_.297@PAGEOFF
	str	x8, [sp, #720]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1357:
	adrp	x8, _gDpr@PAGE
Lloh1358:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp919:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #432]                  ; 8-byte Folded Spill
Ltmp920:
; %bb.18:
	ldr	x8, [sp, #432]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1359:
	adrp	x8, l__unnamed_cfstring_.300@PAGE
Lloh1360:
	add	x8, x8, l__unnamed_cfstring_.300@PAGEOFF
	str	x8, [sp, #728]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp921:
	movi.2d	v0, #0000000000000000
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]                  ; 8-byte Folded Spill
Ltmp922:
; %bb.19:
	add	x19, sp, #752
	ldr	x8, [sp, #424]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1361:
	adrp	x8, l__unnamed_cfstring_.303@PAGE
Lloh1362:
	add	x8, x8, l__unnamed_cfstring_.303@PAGEOFF
	str	x8, [sp, #736]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp923:
	movi.2d	v0, #0000000000000000
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]                  ; 8-byte Folded Spill
Ltmp924:
; %bb.20:
	ldr	x8, [sp, #416]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh1363:
	adrp	x8, l__unnamed_cfstring_.306@PAGE
Lloh1364:
	add	x8, x8, l__unnamed_cfstring_.306@PAGEOFF
	str	x8, [sp, #744]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1365:
	adrp	x8, _gVH@PAGE
Lloh1366:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp925:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]                  ; 8-byte Folded Spill
Ltmp926:
; %bb.21:
	add	x8, sp, #752
	ldr	x9, [sp, #408]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh1367:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh1368:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Ltmp927:
	add	x2, sp, #752
	add	x3, sp, #704
	ldr	x1, [sp, #496]                  ; 8-byte Folded Reload
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]                  ; 8-byte Folded Spill
Ltmp928:
; %bb.22:
	add	x8, sp, #1264
	ldp	x2, x9, [sp, #392]              ; 16-byte Folded Reload
	stur	x9, [x8, #240]
Lloh1369:
	adrp	x8, l__unnamed_cfstring_.309@PAGE
Lloh1370:
	add	x8, x8, l__unnamed_cfstring_.309@PAGEOFF
	str	x8, [sp, #1128]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.311@PAGE
Lloh1372:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.311@PAGEOFF]
Ltmp929:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp930:
; %bb.23:
	add	x19, sp, #1264
	ldp	x2, x8, [sp, #384]              ; 16-byte Folded Reload
	stur	x8, [x19, #248]
Lloh1373:
	adrp	x8, l__unnamed_cfstring_.314@PAGE
Lloh1374:
	add	x8, x8, l__unnamed_cfstring_.314@PAGEOFF
	str	x8, [sp, #1136]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp931:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp932:
; %bb.24:
	ldr	x8, [sp, #384]                  ; 8-byte Folded Reload
	str	x8, [x19, #256]
Lloh1375:
	adrp	x8, l__unnamed_cfstring_.317@PAGE
Lloh1376:
	add	x8, x8, l__unnamed_cfstring_.317@PAGEOFF
	str	x8, [sp, #1144]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp933:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp934:
; %bb.25:
	add	x19, sp, #1264
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	str	x8, [x19, #264]
Lloh1377:
	adrp	x8, l__unnamed_cfstring_.320@PAGE
Lloh1378:
	add	x8, x8, l__unnamed_cfstring_.320@PAGEOFF
	str	x8, [sp, #1152]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp935:
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp936:
; %bb.26:
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	str	x8, [x19, #272]
Lloh1379:
	adrp	x8, l__unnamed_cfstring_.323@PAGE
Lloh1380:
	add	x8, x8, l__unnamed_cfstring_.323@PAGEOFF
	str	x8, [sp, #1160]
Lloh1381:
	adrp	x19, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1382:
	add	x19, x19, l__unnamed_nsconstantintegernumber_@PAGEOFF
	fcmp	d12, #0.0
	b.le	LBB30_28
; %bb.27:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	fsub	d0, d8, d12
Lloh1383:
	adrp	x8, lCPI30_0@PAGE
Lloh1384:
	ldr	d1, [x8, lCPI30_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp937:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp938:
	b	LBB30_29
LBB30_28:
	mov	x0, x19
LBB30_29:
Lloh1385:
	adrp	x8, l__unnamed_cfstring_.327@PAGE
Lloh1386:
	add	x8, x8, l__unnamed_cfstring_.327@PAGEOFF
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #1544]
	str	x19, [sp, #1552]
Lloh1387:
	adrp	x9, l__unnamed_cfstring_.330@PAGE
Lloh1388:
	add	x9, x9, l__unnamed_cfstring_.330@PAGEOFF
	str	x8, [sp, #1168]
	str	x9, [sp, #1176]
	ldr	x8, [sp, #224]                  ; 8-byte Folded Reload
	cmp	x8, #0
	csel	x8, x24, x8, eq
	str	x8, [sp, #1560]
Lloh1389:
	adrp	x8, l__unnamed_cfstring_.333@PAGE
Lloh1390:
	add	x8, x8, l__unnamed_cfstring_.333@PAGEOFF
	str	x8, [sp, #1184]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp939:
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp940:
; %bb.30:
	add	x19, sp, #1264
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	str	x8, [x19, #304]
Lloh1391:
	adrp	x8, l__unnamed_cfstring_.336@PAGE
Lloh1392:
	add	x8, x8, l__unnamed_cfstring_.336@PAGEOFF
	str	x8, [sp, #1192]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp941:
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp942:
; %bb.31:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [x19, #312]
Lloh1393:
	adrp	x8, l__unnamed_cfstring_.339@PAGE
Lloh1394:
	add	x8, x8, l__unnamed_cfstring_.339@PAGEOFF
	str	x8, [sp, #1200]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp943:
	mov	x1, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp944:
; %bb.32:
	add	x19, sp, #1264
	ldp	x2, x8, [sp, #336]              ; 16-byte Folded Reload
	str	x8, [x19, #320]
Lloh1395:
	adrp	x8, l__unnamed_cfstring_.342@PAGE
Lloh1396:
	add	x8, x8, l__unnamed_cfstring_.342@PAGEOFF
Lloh1397:
	adrp	x9, l__unnamed_nsconstantdoublenumber_.344@PAGE
Lloh1398:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_.344@PAGEOFF
Lloh1399:
	adrp	x10, l__unnamed_cfstring_.347@PAGE
Lloh1400:
	add	x10, x10, l__unnamed_cfstring_.347@PAGEOFF
	str	x8, [sp, #1208]
	str	x10, [sp, #1216]
Lloh1401:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.349@PAGE
Lloh1402:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.349@PAGEOFF
	str	x9, [sp, #1592]
	str	x8, [sp, #1600]
Lloh1403:
	adrp	x8, l__unnamed_cfstring_.352@PAGE
Lloh1404:
	add	x8, x8, l__unnamed_cfstring_.352@PAGEOFF
	str	x8, [sp, #1224]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1405:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.354@PAGE
Lloh1406:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.354@PAGEOFF]
Ltmp945:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp946:
; %bb.33:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [x19, #344]
Lloh1407:
	adrp	x8, l__unnamed_cfstring_.357@PAGE
Lloh1408:
	add	x8, x8, l__unnamed_cfstring_.357@PAGEOFF
	str	x8, [sp, #1232]
	fcmp	d15, #0.0
	b.le	LBB30_35
; %bb.34:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	fsub	d0, d8, d15
Lloh1409:
	adrp	x8, lCPI30_0@PAGE
Lloh1410:
	ldr	d1, [x8, lCPI30_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp947:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp948:
	b	LBB30_36
LBB30_35:
Lloh1411:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1412:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB30_36:
Lloh1413:
	adrp	x8, l__unnamed_cfstring_.360@PAGE
Lloh1414:
	add	x8, x8, l__unnamed_cfstring_.360@PAGEOFF
Lloh1415:
	adrp	x9, _gLastError@PAGE
Lloh1416:
	ldr	x9, [x9, _gLastError@PAGEOFF]
	cmp	x9, #0
	csel	x9, x24, x9, eq
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #1616]
	str	x9, [sp, #1624]
Lloh1417:
	adrp	x9, l__unnamed_cfstring_.363@PAGE
Lloh1418:
	add	x9, x9, l__unnamed_cfstring_.363@PAGEOFF
	str	x8, [sp, #1240]
	str	x9, [sp, #1248]
Lloh1419:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh1420:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #528]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp949:
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp950:
; %bb.37:
Lloh1421:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh1422:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	ldr	x9, [sp, #320]                  ; 8-byte Folded Reload
	str	x9, [sp, #616]
	str	x8, [sp, #536]
Lloh1423:
	adrp	x8, _gRotationSource@PAGE
Lloh1424:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB30_39
; %bb.38:
Lloh1425:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh1426:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB30_40
LBB30_39:
Lloh1427:
	adrp	x8, l__unnamed_cfstring_.196@PAGE
Lloh1428:
	add	x8, x8, l__unnamed_cfstring_.196@PAGEOFF
LBB30_40:
	str	x8, [sp, #624]
Lloh1429:
	adrp	x8, l__unnamed_cfstring_.121@PAGE
Lloh1430:
	add	x8, x8, l__unnamed_cfstring_.121@PAGEOFF
	str	x8, [sp, #544]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1431:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh1432:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp951:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp952:
; %bb.41:
	add	x19, sp, #616
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1433:
	adrp	x8, l__unnamed_cfstring_.127@PAGE
Lloh1434:
	add	x8, x8, l__unnamed_cfstring_.127@PAGEOFF
	str	x8, [sp, #552]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1435:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh1436:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp953:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp954:
; %bb.42:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1437:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh1438:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	str	x8, [sp, #560]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1439:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh1440:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp955:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp956:
; %bb.43:
	add	x19, sp, #616
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh1441:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh1442:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #568]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1443:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh1444:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp957:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp958:
; %bb.44:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	stur	x8, [x19, #40]
Lloh1445:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh1446:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #576]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1447:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh1448:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp959:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp960:
; %bb.45:
	add	x19, sp, #616
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh1449:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh1450:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #584]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	ldr	d0, [sp, #512]
Ltmp961:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp962:
; %bb.46:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh1451:
	adrp	x8, l__unnamed_cfstring_.150@PAGE
Lloh1452:
	add	x8, x8, l__unnamed_cfstring_.150@PAGEOFF
	str	x8, [sp, #592]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	ldr	d0, [sp, #504]
Ltmp963:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp964:
; %bb.47:
	add	x19, sp, #616
	ldr	x8, [sp, #256]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh1453:
	adrp	x8, l__unnamed_cfstring_.153@PAGE
Lloh1454:
	add	x8, x8, l__unnamed_cfstring_.153@PAGEOFF
	str	x8, [sp, #600]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp965:
	mov	x1, x23
	ldr	w2, [sp, #248]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp966:
; %bb.48:
	ldr	x8, [sp, #248]                  ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh1455:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh1456:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
	str	x8, [sp, #608]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp967:
	mov	x1, x23
	ldr	w2, [sp, #240]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp968:
; %bb.49:
	add	x8, sp, #616
	ldr	x9, [sp, #240]                  ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh1457:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh1458:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Ltmp969:
	add	x2, sp, #616
	add	x3, sp, #528
	ldr	x1, [sp, #496]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
Ltmp970:
; %bb.50:
Lloh1459:
	adrp	x8, l__unnamed_cfstring_.366@PAGE
Lloh1460:
	add	x8, x8, l__unnamed_cfstring_.366@PAGEOFF
	ldr	x9, [sp, #232]                  ; 8-byte Folded Reload
	str	x9, [sp, #1632]
	str	x8, [sp, #1256]
	adrp	x24, _gWin@PAGE
	ldr	x0, [x24, _gWin@PAGEOFF]
Lloh1461:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh1462:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB30_84
; %bb.51:
Lloh1463:
	adrp	x8, _gRoot@PAGE
Lloh1464:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB30_84
; %bb.52:
Ltmp971:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp972:
; %bb.53:
	ldr	x0, [x24, _gWin@PAGEOFF]
	str	xzr, [sp, #520]
Ltmp974:
	add	x1, sp, #520
	bl	_sc_probe_remote_hit_test
Ltmp975:
; %bb.54:
	mov	x21, x0
	ldr	x0, [sp, #520]
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_retain
	ldr	x19, [x24, _gWin@PAGEOFF]
	adrp	x22, _gBounds.0@PAGE
	ldr	d0, [x22, _gBounds.0@PAGEOFF]
	adrp	x25, _gBounds.1@PAGE
	ldr	d1, [x25, _gBounds.1@PAGEOFF]
Lloh1465:
	adrp	x8, _gBounds.2@PAGE
Lloh1466:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
	adrp	x28, _gBounds.3@PAGE
	ldr	d3, [x28, _gBounds.3@PAGEOFF]
Ltmp977:
	bl	_CGRectGetMidX
Ltmp978:
; %bb.55:
	mov.16b	v8, v0
	ldr	d0, [x22, _gBounds.0@PAGEOFF]
	ldr	d1, [x25, _gBounds.1@PAGEOFF]
Lloh1467:
	adrp	x8, _gBounds.2@PAGE
Lloh1468:
	ldr	d2, [x8, _gBounds.2@PAGEOFF]
	ldr	d3, [x28, _gBounds.3@PAGEOFF]
Ltmp979:
	bl	_CGRectGetMidY
Ltmp980:
; %bb.56:
	mov.16b	v1, v0
Lloh1469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.695@PAGE
Lloh1470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.695@PAGEOFF]
Ltmp981:
	mov	x0, x19
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp982:
; %bb.57:
	cmp	x0, #0
	cset	w28, eq
Ltmp984:
	bl	_objc_release
Ltmp985:
LBB30_58:
Lloh1471:
	adrp	x8, l__unnamed_cfstring_.856@PAGE
Lloh1472:
	add	x8, x8, l__unnamed_cfstring_.856@PAGEOFF
	str	x8, [sp, #1648]
	mov	x25, x26
	ldr	x22, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB30_60
; %bb.59:
Lloh1473:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh1474:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp986:
	bl	_objc_msgSend
Ltmp987:
LBB30_60:
Lloh1475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh1476:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Ltmp988:
	str	x0, [sp]
Lloh1477:
	adrp	x2, l__unnamed_cfstring_.859@PAGE
Lloh1478:
	add	x2, x2, l__unnamed_cfstring_.859@PAGEOFF
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp989:
; %bb.61:
Lloh1479:
	adrp	x8, l__unnamed_cfstring_.862@PAGE
Lloh1480:
	add	x8, x8, l__unnamed_cfstring_.862@PAGEOFF
Lloh1481:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh1482:
	adrp	x9, l__unnamed_cfstring_.865@PAGE
Lloh1483:
	add	x9, x9, l__unnamed_cfstring_.865@PAGEOFF
Lloh1484:
	adrp	x10, l__unnamed_cfstring_.617@PAGE
Lloh1485:
	add	x10, x10, l__unnamed_cfstring_.617@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh1486:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh1487:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #24]                  ; 8-byte Folded Reload
	str	x10, [sp, #1760]
	str	x9, [sp, #1768]
Lloh1488:
	adrp	x9, l__unnamed_cfstring_.868@PAGE
Lloh1489:
	add	x9, x9, l__unnamed_cfstring_.868@PAGEOFF
	str	x8, [sp, #1656]
	str	x9, [sp, #1664]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp990:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp991:
; %bb.62:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	str	x8, [sp, #1776]
Lloh1490:
	adrp	x8, l__unnamed_cfstring_.871@PAGE
Lloh1491:
	add	x8, x8, l__unnamed_cfstring_.871@PAGEOFF
	str	x8, [sp, #1672]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp992:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp993:
; %bb.63:
	mov	x26, x0
	str	x0, [sp, #1784]
Lloh1492:
	adrp	x8, l__unnamed_cfstring_.874@PAGE
Lloh1493:
	add	x8, x8, l__unnamed_cfstring_.874@PAGEOFF
	str	x8, [sp, #1680]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp994:
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp995:
; %bb.64:
	mov	x21, x0
	str	x0, [sp, #1792]
Lloh1494:
	adrp	x8, l__unnamed_cfstring_.877@PAGE
Lloh1495:
	add	x8, x8, l__unnamed_cfstring_.877@PAGEOFF
	str	x8, [sp, #1688]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Ltmp996:
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp997:
; %bb.65:
	mov	x28, x0
Lloh1496:
	adrp	x8, l__unnamed_cfstring_.880@PAGE
Lloh1497:
	add	x8, x8, l__unnamed_cfstring_.880@PAGEOFF
Lloh1498:
	adrp	x9, l__unnamed_cfstring_.688@PAGE
Lloh1499:
	add	x9, x9, l__unnamed_cfstring_.688@PAGEOFF
	ldr	x10, [sp, #8]                   ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh1500:
	adrp	x10, l__unnamed_cfstring_.883@PAGE
Lloh1501:
	add	x10, x10, l__unnamed_cfstring_.883@PAGEOFF
	str	x0, [sp, #1800]
	str	x9, [sp, #1808]
	str	x8, [sp, #1696]
	str	x10, [sp, #1704]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp998:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp999:
; %bb.66:
	mov	x23, x0
Lloh1502:
	adrp	x8, l__unnamed_cfstring_.886@PAGE
Lloh1503:
	add	x8, x8, l__unnamed_cfstring_.886@PAGEOFF
	str	x0, [sp, #1816]
	str	x8, [sp, #1712]
	ldr	x22, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	ldr	x0, [x24, _gWin@PAGEOFF]
Lloh1504:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.888@PAGE
Lloh1505:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.888@PAGEOFF]
Ltmp1000:
	bl	_objc_msgSend
Ltmp1001:
; %bb.67:
	mov	x2, x0
Lloh1506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.890@PAGE
Lloh1507:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.890@PAGEOFF]
Ltmp1002:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1003:
; %bb.68:
	mov	x24, x0
Lloh1508:
	adrp	x8, l__unnamed_cfstring_.893@PAGE
Lloh1509:
	add	x8, x8, l__unnamed_cfstring_.893@PAGEOFF
Lloh1510:
	adrp	x9, l__unnamed_cfstring_.896@PAGE
Lloh1511:
	add	x9, x9, l__unnamed_cfstring_.896@PAGEOFF
Lloh1512:
	adrp	x10, l__unnamed_cfstring_.899@PAGE
Lloh1513:
	add	x10, x10, l__unnamed_cfstring_.899@PAGEOFF
	str	x0, [sp, #1824]
	str	x9, [sp, #1832]
	str	x8, [sp, #1720]
	str	x10, [sp, #1728]
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1514:
	adrp	x8, _gLayerRemote@PAGE
Lloh1515:
	ldr	x8, [x8, _gLayerRemote@PAGEOFF]
Ltmp1004:
	str	x8, [sp]
Lloh1516:
	adrp	x2, l__unnamed_cfstring_.859@PAGE
Lloh1517:
	add	x2, x2, l__unnamed_cfstring_.859@PAGEOFF
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1005:
; %bb.69:
	mov	x25, x0
	str	x0, [sp, #1840]
Lloh1518:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh1519:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #1848]
Lloh1520:
	adrp	x8, l__unnamed_cfstring_.902@PAGE
Lloh1521:
	add	x8, x8, l__unnamed_cfstring_.902@PAGEOFF
Lloh1522:
	adrp	x9, l__unnamed_cfstring_.162@PAGE
Lloh1523:
	add	x9, x9, l__unnamed_cfstring_.162@PAGEOFF
	str	x9, [sp, #1736]
	str	x8, [sp, #1744]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1524:
	adrp	x8, _gBounds.2@PAGE
Lloh1525:
	ldr	d0, [x8, _gBounds.2@PAGEOFF]
Ltmp1006:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1007:
; %bb.70:
	mov	x22, x0
	str	x0, [sp, #1856]
Lloh1526:
	adrp	x8, l__unnamed_cfstring_.905@PAGE
Lloh1527:
	add	x8, x8, l__unnamed_cfstring_.905@PAGEOFF
	str	x8, [sp, #1752]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
Lloh1528:
	adrp	x8, _gBounds.3@PAGE
Lloh1529:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp1008:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1009:
; %bb.71:
	mov	x27, x0
	str	x0, [sp, #1864]
Lloh1530:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh1531:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Ltmp1010:
	add	x2, sp, #1760
	add	x3, sp, #1648
	ldr	x1, [sp, #496]                  ; 8-byte Folded Reload
	mov	w4, #14                         ; =0xe
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1011:
; %bb.72:
Ltmp1013:
	mov	x19, x0
	mov	x0, x27
	bl	_objc_release
Ltmp1014:
; %bb.73:
Ltmp1015:
	mov	x0, x22
	bl	_objc_release
Ltmp1016:
; %bb.74:
Ltmp1017:
	mov	x0, x25
	bl	_objc_release
Ltmp1018:
; %bb.75:
Ltmp1019:
	mov	x0, x24
	bl	_objc_release
Ltmp1020:
; %bb.76:
Ltmp1021:
	mov	x0, x23
	bl	_objc_release
Ltmp1022:
; %bb.77:
Ltmp1023:
	mov	x0, x28
	bl	_objc_release
Ltmp1024:
; %bb.78:
Ltmp1025:
	mov	x0, x21
	bl	_objc_release
Ltmp1026:
; %bb.79:
Ltmp1027:
	mov	x0, x26
	bl	_objc_release
Ltmp1028:
; %bb.80:
Ltmp1029:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1030:
; %bb.81:
Ltmp1031:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1032:
; %bb.82:
Ltmp1033:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1034:
; %bb.83:
Ltmp1035:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1036:
LBB30_84:
	fcmp	d15, #0.0
	cset	w20, gt
	str	x19, [sp, #1640]
Lloh1532:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGE
Lloh1533:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.84@PAGEOFF]
Ltmp1037:
	add	x2, sp, #1264
	add	x3, sp, #880
	ldr	x1, [sp, #496]                  ; 8-byte Folded Reload
	mov	w4, #48                         ; =0x30
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1038:
; %bb.85:
Ltmp1039:
	mov	x21, x0
	mov	x0, x19
	bl	_objc_release
Ltmp1040:
; %bb.86:
Ltmp1041:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1042:
; %bb.87:
Ltmp1043:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1044:
; %bb.88:
Ltmp1045:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1046:
; %bb.89:
Ltmp1047:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1048:
; %bb.90:
Ltmp1049:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1050:
; %bb.91:
Ltmp1051:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1052:
; %bb.92:
Ltmp1053:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1054:
; %bb.93:
Ltmp1055:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1056:
; %bb.94:
Ltmp1057:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1058:
; %bb.95:
Ltmp1059:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1060:
; %bb.96:
Ltmp1061:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1062:
; %bb.97:
	cbz	w20, LBB30_99
; %bb.98:
Ltmp1063:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1064:
LBB30_99:
	fcmp	d12, #0.0
	cset	w19, gt
Ltmp1065:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1066:
; %bb.100:
Ltmp1067:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1068:
; %bb.101:
Ltmp1069:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1070:
; %bb.102:
Ltmp1071:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1072:
; %bb.103:
	cbz	w19, LBB30_105
; %bb.104:
Ltmp1073:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1074:
LBB30_105:
Ltmp1075:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1076:
; %bb.106:
Ltmp1077:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1078:
; %bb.107:
Ltmp1079:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1080:
; %bb.108:
Ltmp1081:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1082:
; %bb.109:
Ltmp1083:
	ldr	x0, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1084:
; %bb.110:
Ltmp1085:
	ldr	x0, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1086:
; %bb.111:
Ltmp1087:
	ldr	x0, [sp, #416]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1088:
; %bb.112:
Ltmp1089:
	ldr	x0, [sp, #424]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1090:
; %bb.113:
Ltmp1091:
	ldr	x0, [sp, #432]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1092:
; %bb.114:
Ltmp1093:
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1094:
; %bb.115:
Ltmp1095:
	ldr	x0, [sp, #448]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1096:
; %bb.116:
Ltmp1097:
	ldr	x0, [sp, #456]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1098:
; %bb.117:
Ltmp1099:
	ldr	x0, [sp, #464]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1100:
; %bb.118:
Ltmp1101:
	ldr	x0, [sp, #472]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1102:
; %bb.119:
Ltmp1103:
	ldr	x0, [sp, #480]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1104:
; %bb.120:
Ltmp1105:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1106:
; %bb.121:
Ltmp1107:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1108:
; %bb.122:
Ltmp1109:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1110:
; %bb.123:
Ltmp1111:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1112:
; %bb.124:
Ltmp1113:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1114:
; %bb.125:
Ltmp1115:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1116:
; %bb.126:
Ltmp1117:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1118:
; %bb.127:
Ltmp1119:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1120:
; %bb.128:
Ltmp1121:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1122:
; %bb.129:
Ltmp1123:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1124:
; %bb.130:
Ltmp1125:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1126:
; %bb.131:
Ltmp1127:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1128:
; %bb.132:
Ltmp1129:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1130:
; %bb.133:
Ltmp1131:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1132:
; %bb.134:
Ltmp1133:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1134:
; %bb.135:
Ltmp1135:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1136:
; %bb.136:
Ltmp1137:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1138:
; %bb.137:
Ltmp1139:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1140:
; %bb.138:
Ltmp1141:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1142:
; %bb.139:
Ltmp1143:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1144:
; %bb.140:
Ltmp1145:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1146:
; %bb.141:
Ltmp1147:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1148:
; %bb.142:
Ltmp1149:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1150:
; %bb.143:
Ltmp1151:
	ldr	x0, [sp, #488]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1152:
; %bb.144:
	ldur	x8, [x29, #-160]
Lloh1534:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1535:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1536:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB30_146
; %bb.145:
	mov	x0, x21
	add	sp, sp, #1888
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
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1342
	brk	#0xc471
Ltmp1342:
	b	_objc_autoreleaseReturnValue
LBB30_146:
	bl	___stack_chk_fail
LBB30_147:
Ltmp976:
	b	LBB30_152
LBB30_148:
Ltmp973:
	b	LBB30_152
LBB30_149:
Ltmp983:
	cmp	w1, #1
	b.ne	LBB30_152
; %bb.150:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w28, #1                         ; =0x1
	ldr	d12, [sp, #216]                 ; 8-byte Folded Reload
	b	LBB30_58
LBB30_151:
Ltmp1012:
LBB30_152:
	cmp	w1, #1
	b.ne	LBB30_155
; %bb.153:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh1537:
	adrp	x19, ___NSDictionary0__struct@GOTPAGE
Lloh1538:
	ldr	x19, [x19, ___NSDictionary0__struct@GOTPAGEOFF]
	ldr	d12, [sp, #216]                 ; 8-byte Folded Reload
	b	LBB30_84
LBB30_154:
Ltmp1153:
LBB30_155:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1170, Lloh1171, Lloh1172
	.loh AdrpAdd	Lloh1173, Lloh1174
	.loh AdrpAdd	Lloh1175, Lloh1176
	.loh AdrpLdr	Lloh1177, Lloh1178
	.loh AdrpLdr	Lloh1179, Lloh1180
	.loh AdrpAdd	Lloh1222, Lloh1223
	.loh AdrpAdd	Lloh1220, Lloh1221
	.loh AdrpLdr	Lloh1218, Lloh1219
	.loh AdrpAdd	Lloh1216, Lloh1217
	.loh AdrpLdr	Lloh1214, Lloh1215
	.loh AdrpAdd	Lloh1212, Lloh1213
	.loh AdrpAdrp	Lloh1210, Lloh1211
	.loh AdrpAdrp	Lloh1209, Lloh1210
	.loh AdrpAdrp	Lloh1208, Lloh1209
	.loh AdrpAdrp	Lloh1207, Lloh1208
	.loh AdrpLdr	Lloh1205, Lloh1206
	.loh AdrpLdr	Lloh1203, Lloh1204
	.loh AdrpAdrp	Lloh1201, Lloh1203
	.loh AdrpLdr	Lloh1201, Lloh1202
	.loh AdrpAdrp	Lloh1199, Lloh1201
	.loh AdrpLdr	Lloh1199, Lloh1200
	.loh AdrpAdrp	Lloh1197, Lloh1199
	.loh AdrpLdr	Lloh1197, Lloh1198
	.loh AdrpLdr	Lloh1195, Lloh1196
	.loh AdrpAdrp	Lloh1193, Lloh1195
	.loh AdrpLdr	Lloh1193, Lloh1194
	.loh AdrpLdr	Lloh1191, Lloh1192
	.loh AdrpLdr	Lloh1189, Lloh1190
	.loh AdrpAdrp	Lloh1187, Lloh1189
	.loh AdrpLdr	Lloh1187, Lloh1188
	.loh AdrpAdrp	Lloh1185, Lloh1187
	.loh AdrpLdr	Lloh1185, Lloh1186
	.loh AdrpAdrp	Lloh1183, Lloh1185
	.loh AdrpLdr	Lloh1183, Lloh1184
	.loh AdrpAdrp	Lloh1181, Lloh1183
	.loh AdrpLdr	Lloh1181, Lloh1182
	.loh AdrpAdd	Lloh1224, Lloh1225
	.loh AdrpLdr	Lloh1333, Lloh1334
	.loh AdrpAdrp	Lloh1331, Lloh1333
	.loh AdrpLdr	Lloh1331, Lloh1332
	.loh AdrpAdd	Lloh1329, Lloh1330
	.loh AdrpLdr	Lloh1327, Lloh1328
	.loh AdrpAdd	Lloh1324, Lloh1325
	.loh AdrpAdd	Lloh1322, Lloh1323
	.loh AdrpLdr	Lloh1320, Lloh1321
	.loh AdrpAdd	Lloh1318, Lloh1319
	.loh AdrpLdr	Lloh1316, Lloh1317
	.loh AdrpAdd	Lloh1314, Lloh1315
	.loh AdrpLdr	Lloh1312, Lloh1313
	.loh AdrpAdrp	Lloh1310, Lloh1312
	.loh AdrpLdr	Lloh1310, Lloh1311
	.loh AdrpAdd	Lloh1308, Lloh1309
	.loh AdrpAdd	Lloh1306, Lloh1307
	.loh AdrpAdd	Lloh1304, Lloh1305
	.loh AdrpAdd	Lloh1302, Lloh1303
	.loh AdrpAdd	Lloh1300, Lloh1301
	.loh AdrpLdr	Lloh1298, Lloh1299
	.loh AdrpAdd	Lloh1296, Lloh1297
	.loh AdrpAdd	Lloh1294, Lloh1295
	.loh AdrpAdd	Lloh1292, Lloh1293
	.loh AdrpLdr	Lloh1290, Lloh1291
	.loh AdrpAdd	Lloh1288, Lloh1289
	.loh AdrpAdd	Lloh1286, Lloh1287
	.loh AdrpAdd	Lloh1284, Lloh1285
	.loh AdrpAdd	Lloh1282, Lloh1283
	.loh AdrpAdd	Lloh1280, Lloh1281
	.loh AdrpAdd	Lloh1278, Lloh1279
	.loh AdrpAdd	Lloh1276, Lloh1277
	.loh AdrpAdd	Lloh1274, Lloh1275
	.loh AdrpAdd	Lloh1272, Lloh1273
	.loh AdrpAdd	Lloh1270, Lloh1271
	.loh AdrpAdd	Lloh1268, Lloh1269
	.loh AdrpAdd	Lloh1266, Lloh1267
	.loh AdrpAdd	Lloh1264, Lloh1265
	.loh AdrpAdd	Lloh1262, Lloh1263
	.loh AdrpAdd	Lloh1260, Lloh1261
	.loh AdrpLdr	Lloh1258, Lloh1259
	.loh AdrpAdrp	Lloh1257, Lloh1326
	.loh AdrpAdd	Lloh1255, Lloh1256
	.loh AdrpAdd	Lloh1253, Lloh1254
	.loh AdrpAdd	Lloh1251, Lloh1252
	.loh AdrpAdd	Lloh1249, Lloh1250
	.loh AdrpLdr	Lloh1247, Lloh1248
	.loh AdrpAdd	Lloh1245, Lloh1246
	.loh AdrpAdd	Lloh1243, Lloh1244
	.loh AdrpAdd	Lloh1241, Lloh1242
	.loh AdrpAdd	Lloh1239, Lloh1240
	.loh AdrpAdd	Lloh1237, Lloh1238
	.loh AdrpAdd	Lloh1235, Lloh1236
	.loh AdrpAdd	Lloh1233, Lloh1234
	.loh AdrpLdr	Lloh1231, Lloh1232
	.loh AdrpAdrp	Lloh1230, Lloh1274
	.loh AdrpAdd	Lloh1228, Lloh1229
	.loh AdrpLdr	Lloh1226, Lloh1227
	.loh AdrpAdd	Lloh1335, Lloh1336
	.loh AdrpAdd	Lloh1337, Lloh1338
	.loh AdrpAdd	Lloh1339, Lloh1340
	.loh AdrpLdr	Lloh1349, Lloh1350
	.loh AdrpAdd	Lloh1347, Lloh1348
	.loh AdrpAdd	Lloh1345, Lloh1346
	.loh AdrpAdd	Lloh1343, Lloh1344
	.loh AdrpAdd	Lloh1341, Lloh1342
	.loh AdrpLdr	Lloh1353, Lloh1354
	.loh AdrpAdd	Lloh1351, Lloh1352
	.loh AdrpLdr	Lloh1357, Lloh1358
	.loh AdrpAdd	Lloh1355, Lloh1356
	.loh AdrpAdd	Lloh1359, Lloh1360
	.loh AdrpAdd	Lloh1361, Lloh1362
	.loh AdrpLdr	Lloh1365, Lloh1366
	.loh AdrpAdd	Lloh1363, Lloh1364
	.loh AdrpLdr	Lloh1367, Lloh1368
	.loh AdrpLdr	Lloh1371, Lloh1372
	.loh AdrpAdd	Lloh1369, Lloh1370
	.loh AdrpAdd	Lloh1373, Lloh1374
	.loh AdrpAdd	Lloh1375, Lloh1376
	.loh AdrpAdd	Lloh1377, Lloh1378
	.loh AdrpAdd	Lloh1381, Lloh1382
	.loh AdrpAdd	Lloh1379, Lloh1380
	.loh AdrpLdr	Lloh1383, Lloh1384
	.loh AdrpAdd	Lloh1389, Lloh1390
	.loh AdrpAdd	Lloh1387, Lloh1388
	.loh AdrpAdd	Lloh1385, Lloh1386
	.loh AdrpAdd	Lloh1391, Lloh1392
	.loh AdrpAdd	Lloh1393, Lloh1394
	.loh AdrpLdr	Lloh1405, Lloh1406
	.loh AdrpAdd	Lloh1403, Lloh1404
	.loh AdrpAdd	Lloh1401, Lloh1402
	.loh AdrpAdd	Lloh1399, Lloh1400
	.loh AdrpAdd	Lloh1397, Lloh1398
	.loh AdrpAdd	Lloh1395, Lloh1396
	.loh AdrpAdd	Lloh1407, Lloh1408
	.loh AdrpLdr	Lloh1409, Lloh1410
	.loh AdrpAdd	Lloh1411, Lloh1412
	.loh AdrpAdd	Lloh1419, Lloh1420
	.loh AdrpAdd	Lloh1417, Lloh1418
	.loh AdrpLdr	Lloh1415, Lloh1416
	.loh AdrpAdd	Lloh1413, Lloh1414
	.loh AdrpLdr	Lloh1423, Lloh1424
	.loh AdrpAdd	Lloh1421, Lloh1422
	.loh AdrpAdd	Lloh1425, Lloh1426
	.loh AdrpAdd	Lloh1427, Lloh1428
	.loh AdrpLdr	Lloh1431, Lloh1432
	.loh AdrpAdd	Lloh1429, Lloh1430
	.loh AdrpLdr	Lloh1435, Lloh1436
	.loh AdrpAdd	Lloh1433, Lloh1434
	.loh AdrpLdr	Lloh1439, Lloh1440
	.loh AdrpAdd	Lloh1437, Lloh1438
	.loh AdrpLdr	Lloh1443, Lloh1444
	.loh AdrpAdd	Lloh1441, Lloh1442
	.loh AdrpLdr	Lloh1447, Lloh1448
	.loh AdrpAdd	Lloh1445, Lloh1446
	.loh AdrpAdd	Lloh1449, Lloh1450
	.loh AdrpAdd	Lloh1451, Lloh1452
	.loh AdrpAdd	Lloh1453, Lloh1454
	.loh AdrpAdd	Lloh1455, Lloh1456
	.loh AdrpLdr	Lloh1457, Lloh1458
	.loh AdrpLdrGot	Lloh1461, Lloh1462
	.loh AdrpAdd	Lloh1459, Lloh1460
	.loh AdrpLdr	Lloh1463, Lloh1464
	.loh AdrpLdr	Lloh1465, Lloh1466
	.loh AdrpLdr	Lloh1467, Lloh1468
	.loh AdrpLdr	Lloh1469, Lloh1470
	.loh AdrpAdd	Lloh1471, Lloh1472
	.loh AdrpLdr	Lloh1473, Lloh1474
	.loh AdrpAdd	Lloh1477, Lloh1478
	.loh AdrpLdr	Lloh1475, Lloh1476
	.loh AdrpAdd	Lloh1488, Lloh1489
	.loh AdrpLdr	Lloh1486, Lloh1487
	.loh AdrpAdd	Lloh1484, Lloh1485
	.loh AdrpAdd	Lloh1482, Lloh1483
	.loh AdrpAdrp	Lloh1481, Lloh1482
	.loh AdrpAdd	Lloh1479, Lloh1480
	.loh AdrpAdd	Lloh1490, Lloh1491
	.loh AdrpAdd	Lloh1492, Lloh1493
	.loh AdrpAdd	Lloh1494, Lloh1495
	.loh AdrpAdd	Lloh1500, Lloh1501
	.loh AdrpAdd	Lloh1498, Lloh1499
	.loh AdrpAdd	Lloh1496, Lloh1497
	.loh AdrpLdr	Lloh1504, Lloh1505
	.loh AdrpAdd	Lloh1502, Lloh1503
	.loh AdrpLdr	Lloh1506, Lloh1507
	.loh AdrpAdd	Lloh1516, Lloh1517
	.loh AdrpLdr	Lloh1514, Lloh1515
	.loh AdrpAdd	Lloh1512, Lloh1513
	.loh AdrpAdd	Lloh1510, Lloh1511
	.loh AdrpAdd	Lloh1508, Lloh1509
	.loh AdrpLdr	Lloh1524, Lloh1525
	.loh AdrpAdd	Lloh1522, Lloh1523
	.loh AdrpAdd	Lloh1520, Lloh1521
	.loh AdrpAdd	Lloh1518, Lloh1519
	.loh AdrpLdr	Lloh1528, Lloh1529
	.loh AdrpAdd	Lloh1526, Lloh1527
	.loh AdrpLdr	Lloh1530, Lloh1531
	.loh AdrpLdr	Lloh1532, Lloh1533
	.loh AdrpLdrGotLdr	Lloh1534, Lloh1535, Lloh1536
	.loh AdrpLdrGot	Lloh1537, Lloh1538
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table30:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp905-Lfunc_begin10          ;   Call between Lfunc_begin10 and Ltmp905
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp905-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp906-Ltmp905                ;   Call between Ltmp905 and Ltmp906
	.uleb128 Ltmp1153-Lfunc_begin10         ;     jumps to Ltmp1153
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp906-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp907-Ltmp906                ;   Call between Ltmp906 and Ltmp907
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp907-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp970-Ltmp907                ;   Call between Ltmp907 and Ltmp970
	.uleb128 Ltmp1153-Lfunc_begin10         ;     jumps to Ltmp1153
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp971-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp972-Ltmp971                ;   Call between Ltmp971 and Ltmp972
	.uleb128 Ltmp973-Lfunc_begin10          ;     jumps to Ltmp973
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp974-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp975-Ltmp974                ;   Call between Ltmp974 and Ltmp975
	.uleb128 Ltmp976-Lfunc_begin10          ;     jumps to Ltmp976
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp975-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp977-Ltmp975                ;   Call between Ltmp975 and Ltmp977
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp977-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp982-Ltmp977                ;   Call between Ltmp977 and Ltmp982
	.uleb128 Ltmp983-Lfunc_begin10          ;     jumps to Ltmp983
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp984-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp985-Ltmp984                ;   Call between Ltmp984 and Ltmp985
	.uleb128 Ltmp1153-Lfunc_begin10         ;     jumps to Ltmp1153
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp986-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp1011-Ltmp986               ;   Call between Ltmp986 and Ltmp1011
	.uleb128 Ltmp1012-Lfunc_begin10         ;     jumps to Ltmp1012
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1013-Lfunc_begin10         ; >> Call Site 11 <<
	.uleb128 Ltmp1152-Ltmp1013              ;   Call between Ltmp1013 and Ltmp1152
	.uleb128 Ltmp1153-Lfunc_begin10         ;     jumps to Ltmp1153
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1152-Lfunc_begin10         ; >> Call Site 12 <<
	.uleb128 Lfunc_end10-Ltmp1152           ;   Call between Ltmp1152 and Lfunc_end10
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
Ltmp1343:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1343
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_capture_protection_undo
_sc_capture_protection_undo:            ; @sc_capture_protection_undo
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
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
Lloh1539:
	adrp	x8, _gWin@PAGE
Lloh1540:
	ldr	x0, [x8, _gWin@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1541:
	adrp	x8, _gLayer@PAGE
Lloh1542:
	ldr	x0, [x8, _gLayer@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.377@PAGE
	cbz	x19, LBB31_3
; %bb.1:
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x22, x0
	cbz	x20, LBB31_4
LBB31_2:
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB31_5
LBB31_3:
	mov	x22, #0                         ; =0x0
	cbnz	x20, LBB31_2
LBB31_4:
	mov	x21, #0                         ; =0x0
LBB31_5:
	adrp	x23, _gCaptureWinSetter@PAGE
	ldrb	w8, [x23, _gCaptureWinSetter@PAGEOFF]
	cmp	w8, #0
	ccmp	x22, #0, #4, ne
	b.eq	LBB31_7
; %bb.6:
Ltmp1154:
	str	xzr, [sp]
Lloh1543:
	adrp	x1, _gCaptureWinSetter@PAGE
Lloh1544:
	add	x1, x1, _gCaptureWinSetter@PAGEOFF
	mov	x0, x22
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1155:
LBB31_7:
	adrp	x22, _gCaptureLayerSetter@PAGE
	ldrb	w8, [x22, _gCaptureLayerSetter@PAGEOFF]
	cbz	w8, LBB31_10
; %bb.8:
	cbz	x21, LBB31_10
; %bb.9:
Ltmp1157:
	str	xzr, [sp]
Lloh1545:
	adrp	x1, _gCaptureLayerSetter@PAGE
Lloh1546:
	add	x1, x1, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1158:
LBB31_10:
	mov	w0, #0                          ; =0x0
	bl	_sc_add_secure_field
	strb	wzr, [x23, _gCaptureWinSetter@PAGEOFF]
	strb	wzr, [x22, _gCaptureLayerSetter@PAGEOFF]
Lloh1547:
	adrp	x8, _gCaptureProtectedActive@PAGE
	strb	wzr, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh1548:
	adrp	x8, _gCaptureMethod@PAGE
	strb	wzr, [x8, _gCaptureMethod@PAGEOFF]
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1344
	brk	#0xc471
Ltmp1344:
	b	_objc_release
LBB31_11:
Ltmp1159:
	cmp	w1, #1
	b.ne	LBB31_15
; %bb.12:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB31_10
LBB31_13:
Ltmp1156:
	cmp	w1, #1
	b.ne	LBB31_15
; %bb.14:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB31_7
LBB31_15:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1541, Lloh1542
	.loh AdrpLdr	Lloh1539, Lloh1540
	.loh AdrpAdd	Lloh1543, Lloh1544
	.loh AdrpAdd	Lloh1545, Lloh1546
	.loh AdrpAdrp	Lloh1547, Lloh1548
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table31:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp1154-Lfunc_begin11         ;   Call between Lfunc_begin11 and Ltmp1154
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1154-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1155-Ltmp1154              ;   Call between Ltmp1154 and Ltmp1155
	.uleb128 Ltmp1156-Lfunc_begin11         ;     jumps to Ltmp1156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1157-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1158-Ltmp1157              ;   Call between Ltmp1157 and Ltmp1158
	.uleb128 Ltmp1159-Lfunc_begin11         ;     jumps to Ltmp1159
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1158-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Lfunc_end11-Ltmp1158           ;   Call between Ltmp1158 and Lfunc_end11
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
Ltmp1345:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1345
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_find_bool_setter
_sc_find_bool_setter:                   ; @sc_find_bool_setter
	.cfi_startproc
; %bb.0:
	cbz	x0, LBB32_7
; %bb.1:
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
	mov	x19, x1
	mov	x20, x0
	mov	x22, #0                         ; =0x0
Lloh1549:
	adrp	x23, _kCapBoolSetters@PAGE
Lloh1550:
	add	x23, x23, _kCapBoolSetters@PAGEOFF
Lloh1551:
	adrp	x21, l_.str.378@PAGE
Lloh1552:
	add	x21, x21, l_.str.378@PAGEOFF
LBB32_2:                                ; =>This Inner Loop Header: Depth=1
	add	x24, x23, x22
	ldr	x0, [x24]
	bl	_rl_sel
	str	x0, [sp]
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_m
	tbnz	w0, #0, LBB32_5
; %bb.3:                                ;   in Loop: Header=BB32_2 Depth=1
	add	x22, x22, #8
	cmp	x22, #128
	b.ne	LBB32_2
; %bb.4:
	mov	w0, #0                          ; =0x0
	b	LBB32_6
LBB32_5:
	ldr	x1, [x24]
	mov	x0, x19
	mov	w2, #72                         ; =0x48
	bl	_strlcpy
	mov	w0, #1                          ; =0x1
LBB32_6:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
LBB32_7:
	ret
	.loh AdrpAdd	Lloh1551, Lloh1552
	.loh AdrpAdd	Lloh1549, Lloh1550
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_add_secure_field
lCPI33_0:
	.quad	0x3f847ae147ae147b              ; double 0.01
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_add_secure_field:                   ; @sc_add_secure_field
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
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
	cbz	w0, LBB33_14
; %bb.1:
	adrp	x21, _gCaptureUsedField@PAGE
	ldrb	w8, [x21, _gCaptureUsedField@PAGEOFF]
	adrp	x22, _gSecureField@PAGE
	ldr	x9, [x22, _gSecureField@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB33_18
; %bb.2:
Lloh1553:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.448@PAGE
Lloh1554:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.448@PAGEOFF]
Ltmp1165:
	bl	_objc_alloc
Ltmp1166:
; %bb.3:
Lloh1555:
	adrp	x8, _gBounds.2@PAGE
Lloh1556:
	ldr	d0, [x8, _gBounds.2@PAGEOFF]
	fmov	d1, #0.50000000
	fmul	d0, d0, d1
Lloh1557:
	adrp	x8, _gBounds.3@PAGE
Lloh1558:
	ldr	d2, [x8, _gBounds.3@PAGEOFF]
	fmul	d1, d2, d1
Lloh1559:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.450@PAGE
Lloh1560:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.450@PAGEOFF]
Ltmp1167:
	fmov	d2, #2.00000000
	fmov	d3, #2.00000000
	bl	_objc_msgSend
Ltmp1168:
; %bb.4:
	mov	x19, x0
	cbz	x0, LBB33_13
; %bb.5:
Lloh1561:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.452@PAGE
Lloh1562:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.452@PAGEOFF]
Ltmp1169:
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1170:
; %bb.6:
Lloh1563:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh1564:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Ltmp1171:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1172:
; %bb.7:
Lloh1565:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
Lloh1566:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
Ltmp1173:
Lloh1567:
	adrp	x8, lCPI33_0@PAGE
Lloh1568:
	ldr	d0, [x8, lCPI33_0@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1174:
; %bb.8:
Lloh1569:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGE
Lloh1570:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.457@PAGEOFF]
Lloh1571:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.459@PAGE
Lloh1572:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.459@PAGEOFF]
Ltmp1175:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1176:
; %bb.9:
	mov	x20, x0
Lloh1573:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.461@PAGE
Lloh1574:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.461@PAGEOFF]
Ltmp1177:
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1178:
; %bb.10:
	mov	x0, x20
	bl	_objc_release
Lloh1575:
	adrp	x8, _gRoot@PAGE
Lloh1576:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Lloh1577:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh1578:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp1179:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1180:
; %bb.11:
Lloh1579:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh1580:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Ltmp1182:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1183:
; %bb.12:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_retain
	ldr	x0, [x22, _gSecureField@PAGEOFF]
	str	x19, [x22, _gSecureField@PAGEOFF]
	bl	_objc_release
	mov	w8, #1                          ; =0x1
	strb	w8, [x21, _gCaptureUsedField@PAGEOFF]
Ltmp1184:
	str	x20, [sp]
Lloh1581:
	adrp	x0, l__unnamed_cfstring_.468@PAGE
Lloh1582:
	add	x0, x0, l__unnamed_cfstring_.468@PAGEOFF
	bl	_rl_log
Ltmp1185:
LBB33_13:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1346
	brk	#0xc471
Ltmp1346:
	b	_objc_release
LBB33_14:
	adrp	x20, _gSecureField@PAGE
	ldr	x0, [x20, _gSecureField@PAGEOFF]
	cbz	x0, LBB33_18
; %bb.15:
Lloh1583:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.473@PAGE
Lloh1584:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.473@PAGEOFF]
Ltmp1160:
	bl	_objc_msgSend
Ltmp1161:
; %bb.16:
	ldr	x0, [x20, _gSecureField@PAGEOFF]
Lloh1585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.475@PAGE
Lloh1586:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.475@PAGEOFF]
Ltmp1162:
	bl	_objc_msgSend
Ltmp1163:
LBB33_17:
	ldr	x0, [x20, _gSecureField@PAGEOFF]
	str	xzr, [x20, _gSecureField@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gCaptureUsedField@PAGE
	strb	wzr, [x8, _gCaptureUsedField@PAGEOFF]
LBB33_18:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB33_19:
Ltmp1186:
	b	LBB33_23
LBB33_20:
Ltmp1164:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB33_27
; %bb.21:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB33_17
LBB33_22:
Ltmp1181:
LBB33_23:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB33_27
; %bb.24:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp1187:
	str	x19, [sp]
Lloh1587:
	adrp	x0, l__unnamed_cfstring_.471@PAGE
Lloh1588:
	add	x0, x0, l__unnamed_cfstring_.471@PAGEOFF
	bl	_rl_log
Ltmp1188:
; %bb.25:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1347
	brk	#0xc471
Ltmp1347:
	b	_objc_end_catch
LBB33_26:
Ltmp1189:
	mov	x19, x0
	bl	_objc_end_catch
LBB33_27:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1553, Lloh1554
	.loh AdrpLdr	Lloh1559, Lloh1560
	.loh AdrpAdrp	Lloh1557, Lloh1559
	.loh AdrpLdr	Lloh1557, Lloh1558
	.loh AdrpAdrp	Lloh1555, Lloh1557
	.loh AdrpLdr	Lloh1555, Lloh1556
	.loh AdrpLdr	Lloh1561, Lloh1562
	.loh AdrpLdr	Lloh1563, Lloh1564
	.loh AdrpLdr	Lloh1567, Lloh1568
	.loh AdrpAdrp	Lloh1565, Lloh1567
	.loh AdrpLdr	Lloh1565, Lloh1566
	.loh AdrpLdr	Lloh1571, Lloh1572
	.loh AdrpAdrp	Lloh1569, Lloh1571
	.loh AdrpLdr	Lloh1569, Lloh1570
	.loh AdrpLdr	Lloh1573, Lloh1574
	.loh AdrpLdr	Lloh1577, Lloh1578
	.loh AdrpAdrp	Lloh1575, Lloh1577
	.loh AdrpLdr	Lloh1575, Lloh1576
	.loh AdrpLdr	Lloh1579, Lloh1580
	.loh AdrpAdd	Lloh1581, Lloh1582
	.loh AdrpLdr	Lloh1583, Lloh1584
	.loh AdrpLdr	Lloh1585, Lloh1586
	.loh AdrpAdd	Lloh1587, Lloh1588
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Ltmp1165-Lfunc_begin12         ; >> Call Site 1 <<
	.uleb128 Ltmp1178-Ltmp1165              ;   Call between Ltmp1165 and Ltmp1178
	.uleb128 Ltmp1181-Lfunc_begin12         ;     jumps to Ltmp1181
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1178-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1179-Ltmp1178              ;   Call between Ltmp1178 and Ltmp1179
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1179-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1180-Ltmp1179              ;   Call between Ltmp1179 and Ltmp1180
	.uleb128 Ltmp1181-Lfunc_begin12         ;     jumps to Ltmp1181
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1182-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1183-Ltmp1182              ;   Call between Ltmp1182 and Ltmp1183
	.uleb128 Ltmp1186-Lfunc_begin12         ;     jumps to Ltmp1186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1183-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1184-Ltmp1183              ;   Call between Ltmp1183 and Ltmp1184
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1184-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1185-Ltmp1184              ;   Call between Ltmp1184 and Ltmp1185
	.uleb128 Ltmp1186-Lfunc_begin12         ;     jumps to Ltmp1186
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1185-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1160-Ltmp1185              ;   Call between Ltmp1185 and Ltmp1160
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1160-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1163-Ltmp1160              ;   Call between Ltmp1160 and Ltmp1163
	.uleb128 Ltmp1164-Lfunc_begin12         ;     jumps to Ltmp1164
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1163-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1187-Ltmp1163              ;   Call between Ltmp1163 and Ltmp1187
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1187-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1188-Ltmp1187              ;   Call between Ltmp1187 and Ltmp1188
	.uleb128 Ltmp1189-Lfunc_begin12         ;     jumps to Ltmp1189
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1188-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Lfunc_end12-Ltmp1188           ;   Call between Ltmp1188 and Lfunc_end12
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1348:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1348
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_probe_methods
_sc_probe_methods:                      ; @sc_probe_methods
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
	cbz	x0, LBB34_8
; %bb.1:
	mov	x20, x0
Lloh1589:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGE
Lloh1590:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.404@PAGEOFF]
Lloh1591:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh1592:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x25, #0                         ; =0x0
Lloh1593:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh1594:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
Lloh1595:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.408@PAGE
Lloh1596:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
Lloh1597:
	adrp	x26, _kCapProbe@PAGE
Lloh1598:
	add	x26, x26, _kCapProbe@PAGEOFF
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1599:
	adrp	x23, l_.str.378@PAGE
Lloh1600:
	add	x23, x23, l_.str.378@PAGEOFF
LBB34_2:                                ; =>This Inner Loop Header: Depth=1
	add	x24, x26, x25
	ldr	x0, [x24]
	bl	_rl_sel
	str	x0, [sp]
	mov	x0, x20
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_rl_m
	tbz	w0, #0, LBB34_6
; %bb.3:                                ;   in Loop: Header=BB34_2 Depth=1
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x2, [x24]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB34_5
; %bb.4:                                ;   in Loop: Header=BB34_2 Depth=1
	mov	x0, x19
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
LBB34_5:                                ;   in Loop: Header=BB34_2 Depth=1
	mov	x0, x24
	bl	_objc_release
LBB34_6:                                ;   in Loop: Header=BB34_2 Depth=1
	add	x25, x25, #8
	cmp	x25, #288
	b.ne	LBB34_2
; %bb.7:
Lloh1601:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.413@PAGE
Lloh1602:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.413@PAGEOFF]
Lloh1603:
	adrp	x2, l__unnamed_cfstring_.411@PAGE
Lloh1604:
	add	x2, x2, l__unnamed_cfstring_.411@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	b	LBB34_9
LBB34_8:
Lloh1605:
	adrp	x20, l__unnamed_cfstring_.51@PAGE
Lloh1606:
	add	x20, x20, l__unnamed_cfstring_.51@PAGEOFF
LBB34_9:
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
	tbz	x16, #62, Ltmp1349
	brk	#0xc471
Ltmp1349:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh1599, Lloh1600
	.loh AdrpAdd	Lloh1597, Lloh1598
	.loh AdrpLdr	Lloh1595, Lloh1596
	.loh AdrpAdrp	Lloh1593, Lloh1595
	.loh AdrpLdr	Lloh1593, Lloh1594
	.loh AdrpLdr	Lloh1591, Lloh1592
	.loh AdrpAdrp	Lloh1589, Lloh1591
	.loh AdrpLdr	Lloh1589, Lloh1590
	.loh AdrpAdd	Lloh1603, Lloh1604
	.loh AdrpLdr	Lloh1601, Lloh1602
	.loh AdrpAdd	Lloh1605, Lloh1606
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_num
_sc_num:                                ; @sc_num
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov.16b	v8, v0
	mov	x19, x0
	bl	_objc_retain
Lloh1607:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGE
Lloh1608:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.122@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB35_2
; %bb.1:
Lloh1609:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh1610:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v8, v0
	b	LBB35_5
LBB35_2:
Lloh1611:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1612:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB35_5
; %bb.3:
	str	xzr, [sp, #8]
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh1613:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh1614:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
	bl	_objc_msgSend
Lloh1615:
	adrp	x8, l_.str.480@PAGE
Lloh1616:
	add	x8, x8, l_.str.480@PAGEOFF
	cmp	x0, #0
	csel	x0, x8, x0, eq
	add	x8, sp, #8
	str	x8, [sp]
Lloh1617:
	adrp	x1, l_.str.481@PAGE
Lloh1618:
	add	x1, x1, l_.str.481@PAGEOFF
	bl	_sscanf
	cmp	w0, #1
	b.ne	LBB35_5
; %bb.4:
	ldr	d8, [sp, #8]
LBB35_5:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
	.loh AdrpLdr	Lloh1607, Lloh1608
	.loh AdrpLdr	Lloh1609, Lloh1610
	.loh AdrpLdr	Lloh1611, Lloh1612
	.loh AdrpAdd	Lloh1617, Lloh1618
	.loh AdrpAdd	Lloh1615, Lloh1616
	.loh AdrpLdr	Lloh1613, Lloh1614
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_update_display_link_rate
_sc_update_display_link_rate:           ; @sc_update_display_link_rate
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception13
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-112]!          ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	sub	sp, sp, #528
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	.cfi_offset b10, -104
	.cfi_offset b11, -112
	mov	x20, x0
	mov.16b	v8, v0
Lloh1619:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1620:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1621:
	ldr	x8, [x8]
	stur	x8, [x29, #-104]
	bl	_sc_device_max_fps
	mov	x19, x0
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
	ucvtf	d0, w0
	fcmp	d8, #0.0
	fcsel	d1, d8, d0, gt
	fmov	d2, #15.00000000
	fcmp	d1, d2
	fcsel	d1, d2, d1, mi
	fcmp	d1, d0
	fcsel	d8, d0, d1, gt
	fcvt	s0, d8
	mov	x8, #4633641066610819072        ; =0x404e000000000000
	fmov	d1, x8
	fcmp	d8, d1
	fcsel	d1, d1, d8, ge
	fcvt	s9, d1
	ucvtf	s1, w0
	fcmp	s1, s9
	fcsel	s10, s9, s1, mi
	fcmp	s0, s9
	fcsel	s0, s9, s0, mi
	fcmp	s0, s10
	fcsel	s11, s10, s0, gt
	adrp	x8, _gPrefFpsMin@PAGE
	ldr	s0, [x8, _gPrefFpsMin@PAGEOFF]
	fabd	s1, s0, s9
	fmov	s0, #0.50000000
	fcmp	s1, s0
	adrp	x9, _gPrefFpsMax@PAGE
	adrp	x10, _gPrefFpsPreferred@PAGE
	b.gt	LBB36_2
; %bb.1:
	ldr	s1, [x9, _gPrefFpsMax@PAGEOFF]
	fabd	s1, s1, s10
	fcmp	s1, s0
	b.le	LBB36_3
LBB36_2:
	mov	w24, #1                         ; =0x1
	b	LBB36_4
LBB36_3:
	ldr	s0, [x10, _gPrefFpsPreferred@PAGEOFF]
	fabd	s0, s0, s11
	fmov	s1, #0.50000000
	fcmp	s0, s1
	cset	w24, gt
LBB36_4:
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
	str	s10, [x9, _gPrefFpsMax@PAGEOFF]
	str	s11, [x10, _gPrefFpsPreferred@PAGEOFF]
Lloh1622:
	adrp	x8, _gDisplayLink@PAGE
Lloh1623:
	ldr	x21, [x8, _gDisplayLink@PAGEOFF]
	cbz	x21, LBB36_19
; %bb.5:
	mov	x0, x21
	bl	_objc_retain
Ltmp1190:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1191:
; %bb.6:
	mov	x22, x0
	cbz	x0, LBB36_18
; %bb.7:
Lloh1624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh1625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp1192:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp1193:
; %bb.8:
	mov	x23, x0
	cbz	x0, LBB36_18
; %bb.9:
Lloh1626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.489@PAGE
Lloh1627:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.489@PAGEOFF]
Ltmp1194:
	mov	x0, x21
	bl	_objc_opt_respondsToSelector
Ltmp1195:
; %bb.10:
	tbz	w0, #0, LBB36_18
; %bb.11:
	add	x8, sp, #296
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #16]
	stp	q0, q0, [x8, #48]
	stp	q0, q0, [x8, #80]
	stp	q0, q0, [x8, #112]
	stp	q0, q0, [x8, #144]
	stp	q0, q0, [x8, #176]
	str	q0, [x8, #208]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #224]
	stp	q0, q0, [sp, #256]
	str	x23, [sp, #296]
Ltmp1196:
Lloh1628:
	adrp	x0, l_.str.482@PAGE
Lloh1629:
	add	x0, x0, l_.str.482@PAGEOFF
	bl	_rl_sel
Ltmp1197:
; %bb.12:
	str	x0, [sp, #304]
	str	s9, [sp, #376]
	str	s10, [sp, #392]
	str	s11, [sp, #408]
Ltmp1198:
Lloh1630:
	adrp	x0, l_.str.490@PAGE
Lloh1631:
	add	x0, x0, l_.str.490@PAGEOFF
	bl	_pump_fn
Ltmp1199:
; %bb.13:
Ltmp1200:
	add	x1, sp, #296
	add	x3, sp, #64
	mov	w2, #224                        ; =0xe0
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
Ltmp1201:
; %bb.14:
	cmp	w0, #0
	cset	w23, eq
Ltmp1203:
	mov	x0, x22
	bl	_objc_release
Ltmp1204:
; %bb.15:
Ltmp1205:
	mov	x0, x21
	bl	_objc_release
Ltmp1206:
; %bb.16:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	w23, [x8, _gPrefFpsApplied@PAGEOFF]
	tbz	w23, #0, LBB36_20
; %bb.17:
Lloh1632:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh1633:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
Lloh1634:
	adrp	x1, l_.str.482@PAGE
Lloh1635:
	add	x1, x1, l_.str.482@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
	mov	w21, #1                         ; =0x1
	b	LBB36_21
LBB36_18:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB36_19:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
LBB36_20:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
LBB36_21:
Ltmp1207:
	bl	_CACurrentMediaTime
Ltmp1208:
; %bb.22:
	tbz	w20, #0, LBB36_24
LBB36_23:
Lloh1636:
	adrp	x8, _gLastRateLog@PAGE
	str	d0, [x8, _gLastRateLog@PAGEOFF]
	fcvt	d0, s9
	fcvt	d1, s10
	fcvt	d2, s11
Lloh1637:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
Lloh1638:
	adrp	x9, l_.str.487@PAGE
Lloh1639:
	add	x9, x9, l_.str.487@PAGEOFF
Lloh1640:
	adrp	x10, l_.str.486@PAGE
Lloh1641:
	add	x10, x10, l_.str.486@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
Ltmp1209:
	stp	x21, x8, [sp, #40]
	stp	d1, d2, [sp, #24]
	str	d0, [sp, #16]
	str	x19, [sp, #8]
Lloh1642:
	adrp	x0, l__unnamed_cfstring_.485@PAGE
Lloh1643:
	add	x0, x0, l__unnamed_cfstring_.485@PAGEOFF
	str	d8, [sp]
	bl	_rl_log
Ltmp1210:
	b	LBB36_26
LBB36_24:
	cbz	w24, LBB36_26
; %bb.25:
Lloh1644:
	adrp	x8, _gLastRateLog@PAGE
Lloh1645:
	ldr	d1, [x8, _gLastRateLog@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #1.00000000
	fcmp	d1, d2
	b.gt	LBB36_23
LBB36_26:
	ldur	x8, [x29, #-104]
Lloh1646:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1647:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1648:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB36_28
; %bb.27:
	add	sp, sp, #528
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #112            ; 16-byte Folded Reload
	retab
LBB36_28:
	bl	___stack_chk_fail
LBB36_29:
Ltmp1202:
	cmp	w1, #1
	b.ne	LBB36_32
; %bb.30:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB36_19
LBB36_31:
Ltmp1211:
LBB36_32:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1619, Lloh1620, Lloh1621
	.loh AdrpLdr	Lloh1622, Lloh1623
	.loh AdrpLdr	Lloh1624, Lloh1625
	.loh AdrpLdr	Lloh1626, Lloh1627
	.loh AdrpAdd	Lloh1628, Lloh1629
	.loh AdrpAdd	Lloh1630, Lloh1631
	.loh AdrpAdd	Lloh1634, Lloh1635
	.loh AdrpAdd	Lloh1632, Lloh1633
	.loh AdrpAdd	Lloh1642, Lloh1643
	.loh AdrpAdd	Lloh1640, Lloh1641
	.loh AdrpAdd	Lloh1638, Lloh1639
	.loh AdrpAdrp	Lloh1636, Lloh1637
	.loh AdrpLdr	Lloh1644, Lloh1645
	.loh AdrpLdrGotLdr	Lloh1646, Lloh1647, Lloh1648
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table36:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp1190-Lfunc_begin13         ;   Call between Lfunc_begin13 and Ltmp1190
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1190-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1201-Ltmp1190              ;   Call between Ltmp1190 and Ltmp1201
	.uleb128 Ltmp1202-Lfunc_begin13         ;     jumps to Ltmp1202
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1203-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1206-Ltmp1203              ;   Call between Ltmp1203 and Ltmp1206
	.uleb128 Ltmp1211-Lfunc_begin13         ;     jumps to Ltmp1211
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1206-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1207-Ltmp1206              ;   Call between Ltmp1206 and Ltmp1207
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1207-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1210-Ltmp1207              ;   Call between Ltmp1207 and Ltmp1210
	.uleb128 Ltmp1211-Lfunc_begin13         ;     jumps to Ltmp1211
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1210-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Lfunc_end13-Ltmp1210           ;   Call between Ltmp1210 and Lfunc_end13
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
Ltmp1350:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1350
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_parse_color
lCPI37_0:
	.quad	0x406fe00000000000              ; double 255
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_parse_color:                        ; @sc_parse_color
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	d11, d10, [sp, #64]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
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
	mov	x19, x0
	bl	_objc_retain
Lloh1649:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1650:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	fmov	d8, #1.00000000
	tbz	w0, #0, LBB37_5
; %bb.1:
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh1651:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh1652:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB37_5
; %bb.2:
	mov	x20, x0
LBB37_3:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w21, [x20]
	cmp	w21, #32
	ccmp	w21, #9, #4, ne
	b.ne	LBB37_7
; %bb.4:                                ;   in Loop: Header=BB37_3 Depth=1
	add	x20, x20, #1
	b	LBB37_3
LBB37_5:
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
LBB37_6:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB37_7:
Lloh1653:
	adrp	x1, l_.str.603@PAGE
Lloh1654:
	add	x1, x1, l_.str.603@PAGEOFF
	mov	x0, x20
	mov	w2, #5                          ; =0x5
	bl	_strncmp
	cbz	w0, LBB37_12
; %bb.8:
Lloh1655:
	adrp	x1, l_.str.604@PAGE
Lloh1656:
	add	x1, x1, l_.str.604@PAGEOFF
	mov	x0, x20
	mov	w2, #4                          ; =0x4
	bl	_strncmp
	cbz	w0, LBB37_12
; %bb.9:
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
	cmp	w21, #35
	b.ne	LBB37_6
; %bb.10:
	mov	x0, x20
	bl	_strlen
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #56]
	str	w8, [sp, #48]
	str	w8, [sp, #40]
	str	w8, [sp, #32]
	adrp	x22, lCPI37_0@PAGE
	cmp	x0, #4
	b.ne	LBB37_15
; %bb.11:
	add	x8, sp, #40
	str	x8, [sp, #16]
	add	x8, sp, #48
	add	x9, sp, #56
	stp	x9, x8, [sp]
Lloh1657:
	adrp	x1, l_.str.606@PAGE
Lloh1658:
	add	x1, x1, l_.str.606@PAGEOFF
	add	x0, x20, #1
	bl	_sscanf
	ldr	w8, [sp, #56]
	add	w8, w8, w8, lsl #4
	str	w8, [sp, #56]
	ldr	w8, [sp, #48]
	add	w8, w8, w8, lsl #4
	str	w8, [sp, #48]
	ldr	w8, [sp, #40]
	add	w8, w8, w8, lsl #4
	str	w8, [sp, #40]
	ldr	d11, [x22, lCPI37_0@PAGEOFF]
	b	LBB37_18
LBB37_12:
	mov	x0, x20
	mov	w1, #40                         ; =0x28
	bl	_strchr
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
	cbz	x0, LBB37_6
; %bb.13:
	stp	xzr, xzr, [sp, #48]
	mov	x8, #4607182418800017408        ; =0x3ff0000000000000
	stp	x8, xzr, [sp, #32]
	add	x8, sp, #32
	add	x9, sp, #40
	stp	x9, x8, [sp, #16]
	add	x8, sp, #48
	add	x9, sp, #56
	stp	x9, x8, [sp]
Lloh1659:
	adrp	x1, l_.str.605@PAGE
Lloh1660:
	add	x1, x1, l_.str.605@PAGEOFF
	add	x0, x0, #1
	bl	_sscanf
	fmov	d8, #1.00000000
	cmp	w0, #3
	b.lt	LBB37_6
; %bb.14:
	ldp	d0, d4, [sp, #48]
Lloh1661:
	adrp	x8, lCPI37_0@PAGE
Lloh1662:
	ldr	d1, [x8, lCPI37_0@PAGEOFF]
	fdiv	d2, d4, d1
	fmov	d3, #1.00000000
	fcmp	d4, d3
	fcsel	d8, d2, d4, gt
	fdiv	d2, d0, d1
	fcmp	d0, d3
	fcsel	d9, d2, d0, gt
	ldp	d0, d2, [sp, #32]
	fdiv	d1, d2, d1
	fcmp	d2, d3
	fcsel	d10, d1, d2, gt
	cmp	w0, #3
	fcsel	d11, d3, d0, eq
	b	LBB37_6
LBB37_15:
	mov	x21, x0
	ldr	d11, [x22, lCPI37_0@PAGEOFF]
	cmp	x0, #7
	b.lo	LBB37_18
; %bb.16:
	add	x8, sp, #40
	str	x8, [sp, #16]
	add	x8, sp, #48
	add	x9, sp, #56
	stp	x9, x8, [sp]
Lloh1663:
	adrp	x1, l_.str.607@PAGE
Lloh1664:
	add	x1, x1, l_.str.607@PAGEOFF
	add	x0, x20, #1
	bl	_sscanf
	cmp	x21, #9
	b.lo	LBB37_18
; %bb.17:
	add	x8, sp, #32
	str	x8, [sp]
Lloh1665:
	adrp	x1, l_.str.608@PAGE
Lloh1666:
	add	x1, x1, l_.str.608@PAGEOFF
	add	x0, x20, #7
	bl	_sscanf
	ldr	s0, [sp, #32]
	ucvtf	d11, d0
LBB37_18:
	ldr	s0, [sp, #56]
	ucvtf	d0, d0
	ldr	d1, [x22, lCPI37_0@PAGEOFF]
	fdiv	d8, d0, d1
	ldr	s0, [sp, #48]
	ucvtf	d0, d0
	fdiv	d9, d0, d1
	ldr	s0, [sp, #40]
	ucvtf	d0, d0
	fdiv	d10, d0, d1
	fdiv	d11, d11, d1
	b	LBB37_6
	.loh AdrpLdr	Lloh1649, Lloh1650
	.loh AdrpLdr	Lloh1651, Lloh1652
	.loh AdrpAdd	Lloh1653, Lloh1654
	.loh AdrpAdd	Lloh1655, Lloh1656
	.loh AdrpAdd	Lloh1657, Lloh1658
	.loh AdrpAdd	Lloh1659, Lloh1660
	.loh AdrpLdr	Lloh1661, Lloh1662
	.loh AdrpAdd	Lloh1663, Lloh1664
	.loh AdrpAdd	Lloh1665, Lloh1666
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_apply_dash
_sc_apply_dash:                         ; @sc_apply_dash
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #240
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
	mov	x8, x1
	mov	x19, x0
Lloh1667:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1668:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1669:
	ldr	x9, [x9]
	stur	x9, [x29, #-88]
Lloh1670:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh1671:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Lloh1672:
	adrp	x2, l__unnamed_cfstring_.611@PAGE
Lloh1673:
	add	x2, x2, l__unnamed_cfstring_.611@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1674:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGE
Lloh1675:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.98@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB38_6
; %bb.1:
Lloh1676:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh1677:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB38_6
; %bb.2:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #16
	mov	w8, #16                         ; =0x10
	csel	x21, x0, x8, lo
	cbz	x0, LBB38_5
; %bb.3:
	mov	x22, #0                         ; =0x0
Lloh1678:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.531@PAGE
Lloh1679:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.531@PAGEOFF]
	fmov	d9, #1.00000000
	add	x25, sp, #8
LBB38_4:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	mov.16b	v8, v0
	mov	x0, x24
	bl	_objc_release
	fcmp	d8, #0.0
	fcsel	d0, d8, d9, gt
	add	x8, x25, x22, lsl #3
	str	d0, [x8]
	add	x22, x22, #1
	cmp	x21, x22
	b.ne	LBB38_4
LBB38_5:
	movi.2d	v0, #0000000000000000
	add	x1, sp, #8
	mov	x0, x19
	mov	x2, x21
	b	LBB38_7
LBB38_6:
	movi.2d	v0, #0000000000000000
	mov	x0, x19
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
LBB38_7:
	bl	_CGContextSetLineDash
	mov	x0, x20
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh1680:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1681:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1682:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB38_9
; %bb.8:
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	add	sp, sp, #240
	retab
LBB38_9:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh1674, Lloh1675
	.loh AdrpAdd	Lloh1672, Lloh1673
	.loh AdrpLdr	Lloh1670, Lloh1671
	.loh AdrpLdrGotLdr	Lloh1667, Lloh1668, Lloh1669
	.loh AdrpLdr	Lloh1676, Lloh1677
	.loh AdrpLdr	Lloh1678, Lloh1679
	.loh AdrpLdrGotLdr	Lloh1680, Lloh1681, Lloh1682
	.cfi_endproc
                                        ; -- End function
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
Lloh1683:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1684:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh1685:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1686:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB39_2
; %bb.1:
	str	x19, [sp]
Lloh1687:
	adrp	x0, l__unnamed_cfstring_.646@PAGE
Lloh1688:
	add	x0, x0, l__unnamed_cfstring_.646@PAGEOFF
	bl	_rl_log
LBB39_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1351
	brk	#0xc471
Ltmp1351:
	b	_objc_release
	.loh AdrpLdr	Lloh1685, Lloh1686
	.loh AdrpLdr	Lloh1683, Lloh1684
	.loh AdrpAdd	Lloh1687, Lloh1688
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_active_scene
_sc_active_scene:                       ; @sc_active_scene
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception14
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
Lloh1689:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1690:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1691:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh1692:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.647@PAGE
Lloh1693:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.647@PAGEOFF]
Lloh1694:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.649@PAGE
Lloh1695:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.649@PAGEOFF]
Ltmp1212:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1213:
; %bb.1:
Ltmp1214:
	mov	x19, x0
Lloh1696:
	adrp	x0, l__unnamed_cfstring_.652@PAGE
Lloh1697:
	add	x0, x0, l__unnamed_cfstring_.652@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1215:
; %bb.2:
Ltmp1216:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1217:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.492@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB40_26
; %bb.4:
Ltmp1219:
Lloh1698:
	adrp	x0, l__unnamed_cfstring_.652@PAGE
Lloh1699:
	add	x0, x0, l__unnamed_cfstring_.652@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1220:
; %bb.5:
	mov	x2, x0
Lloh1700:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.654@PAGE
Lloh1701:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.654@PAGEOFF]
Ltmp1221:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1222:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.492@PAGEOFF]
Ltmp1224:
Lloh1702:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh1703:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1225:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB40_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh1704:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh1705:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.661@PAGE
LBB40_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB40_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB40_10:                               ;   Parent Loop BB40_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB40_12
; %bb.11:                               ;   in Loop: Header=BB40_10 Depth=2
Ltmp1227:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1228:
LBB40_12:                               ;   in Loop: Header=BB40_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1230:
	bl	_NSSelectorFromString
Ltmp1231:
; %bb.13:                               ;   in Loop: Header=BB40_10 Depth=2
	cbz	x28, LBB40_21
; %bb.14:                               ;   in Loop: Header=BB40_10 Depth=2
Ltmp1232:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1233:
; %bb.15:                               ;   in Loop: Header=BB40_10 Depth=2
	tbz	w0, #0, LBB40_21
; %bb.16:                               ;   in Loop: Header=BB40_10 Depth=2
Ltmp1235:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1236:
; %bb.17:                               ;   in Loop: Header=BB40_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.661@PAGEOFF]
Ltmp1237:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1238:
; %bb.18:                               ;   in Loop: Header=BB40_10 Depth=2
Ltmp1239:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1240:
; %bb.19:                               ;   in Loop: Header=BB40_10 Depth=2
	tbnz	w0, #0, LBB40_50
; %bb.20:                               ;   in Loop: Header=BB40_10 Depth=2
Ltmp1242:
	mov	x0, x21
	bl	_objc_release
Ltmp1243:
LBB40_21:                               ;   in Loop: Header=BB40_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB40_10
; %bb.22:                               ;   in Loop: Header=BB40_9 Depth=1
Ltmp1244:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1245:
; %bb.23:                               ;   in Loop: Header=BB40_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB40_9
LBB40_24:
Ltmp1247:
	mov	x0, x28
	bl	_objc_release
Ltmp1248:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB40_26:
Ltmp1249:
Lloh1706:
	adrp	x0, l__unnamed_cfstring_.664@PAGE
Lloh1707:
	add	x0, x0, l__unnamed_cfstring_.664@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1250:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh1708:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.666@PAGE
Lloh1709:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.666@PAGEOFF]
Ltmp1252:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1253:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.492@PAGEOFF]
Ltmp1254:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1255:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB40_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.661@PAGE
LBB40_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB40_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh1710:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.668@PAGE
Lloh1711:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.668@PAGEOFF]
LBB40_32:                               ;   Parent Loop BB40_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB40_34
; %bb.33:                               ;   in Loop: Header=BB40_32 Depth=2
Ltmp1257:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1258:
LBB40_34:                               ;   in Loop: Header=BB40_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.661@PAGEOFF]
Ltmp1259:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1260:
; %bb.35:                               ;   in Loop: Header=BB40_32 Depth=2
Ltmp1261:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1262:
; %bb.36:                               ;   in Loop: Header=BB40_32 Depth=2
	tbz	w0, #0, LBB40_45
; %bb.37:                               ;   in Loop: Header=BB40_32 Depth=2
	cbz	x22, LBB40_40
; %bb.38:                               ;   in Loop: Header=BB40_32 Depth=2
Ltmp1264:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1265:
; %bb.39:                               ;   in Loop: Header=BB40_32 Depth=2
	mov	x27, x0
	b	LBB40_41
LBB40_40:                               ;   in Loop: Header=BB40_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB40_41:                               ;   in Loop: Header=BB40_32 Depth=2
Ltmp1266:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1267:
; %bb.42:                               ;   in Loop: Header=BB40_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB40_45
; %bb.43:                               ;   in Loop: Header=BB40_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1269:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1270:
; %bb.44:                               ;   in Loop: Header=BB40_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB40_45:                               ;   in Loop: Header=BB40_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB40_32
; %bb.46:                               ;   in Loop: Header=BB40_31 Depth=1
Ltmp1271:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1272:
; %bb.47:                               ;   in Loop: Header=BB40_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB40_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB40_50
LBB40_49:
	mov	x21, #0                         ; =0x0
LBB40_50:
Ltmp1274:
	mov	x0, x28
	bl	_objc_release
Ltmp1275:
; %bb.51:
Ltmp1276:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1277:
LBB40_52:
	ldur	x8, [x29, #-96]
Lloh1712:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1713:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1714:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB40_54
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
	tbz	x16, #62, Ltmp1352
	brk	#0xc471
Ltmp1352:
	b	_objc_autoreleaseReturnValue
LBB40_54:
	bl	___stack_chk_fail
LBB40_55:
Ltmp1226:
	b	LBB40_69
LBB40_56:
Ltmp1251:
	b	LBB40_69
LBB40_57:
Ltmp1246:
	b	LBB40_69
LBB40_58:
Ltmp1223:
	b	LBB40_69
LBB40_59:
Ltmp1256:
	b	LBB40_69
LBB40_60:
Ltmp1218:
	b	LBB40_69
LBB40_61:
Ltmp1273:
	b	LBB40_69
LBB40_62:
Ltmp1229:
	b	LBB40_69
LBB40_63:
Ltmp1241:
	b	LBB40_69
LBB40_64:
Ltmp1234:
	b	LBB40_69
LBB40_65:
Ltmp1278:
LBB40_66:
	bl	__Unwind_Resume
LBB40_67:
Ltmp1268:
	b	LBB40_69
LBB40_68:
Ltmp1263:
LBB40_69:
	cmp	w1, #1
	b.ne	LBB40_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB40_52
	.loh AdrpLdr	Lloh1694, Lloh1695
	.loh AdrpAdrp	Lloh1692, Lloh1694
	.loh AdrpLdr	Lloh1692, Lloh1693
	.loh AdrpLdrGotLdr	Lloh1689, Lloh1690, Lloh1691
	.loh AdrpAdd	Lloh1696, Lloh1697
	.loh AdrpAdd	Lloh1698, Lloh1699
	.loh AdrpLdr	Lloh1700, Lloh1701
	.loh AdrpAdd	Lloh1702, Lloh1703
	.loh AdrpAdd	Lloh1704, Lloh1705
	.loh AdrpAdd	Lloh1706, Lloh1707
	.loh AdrpLdr	Lloh1708, Lloh1709
	.loh AdrpLdr	Lloh1710, Lloh1711
	.loh AdrpLdrGotLdr	Lloh1712, Lloh1713, Lloh1714
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table40:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Ltmp1212-Lfunc_begin14         ; >> Call Site 1 <<
	.uleb128 Ltmp1217-Ltmp1212              ;   Call between Ltmp1212 and Ltmp1217
	.uleb128 Ltmp1218-Lfunc_begin14         ;     jumps to Ltmp1218
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1219-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1222-Ltmp1219              ;   Call between Ltmp1219 and Ltmp1222
	.uleb128 Ltmp1223-Lfunc_begin14         ;     jumps to Ltmp1223
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1224-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1225-Ltmp1224              ;   Call between Ltmp1224 and Ltmp1225
	.uleb128 Ltmp1226-Lfunc_begin14         ;     jumps to Ltmp1226
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1227-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1228-Ltmp1227              ;   Call between Ltmp1227 and Ltmp1228
	.uleb128 Ltmp1229-Lfunc_begin14         ;     jumps to Ltmp1229
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1230-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1233-Ltmp1230              ;   Call between Ltmp1230 and Ltmp1233
	.uleb128 Ltmp1234-Lfunc_begin14         ;     jumps to Ltmp1234
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1235-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Ltmp1240-Ltmp1235              ;   Call between Ltmp1235 and Ltmp1240
	.uleb128 Ltmp1241-Lfunc_begin14         ;     jumps to Ltmp1241
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1242-Lfunc_begin14         ; >> Call Site 7 <<
	.uleb128 Ltmp1243-Ltmp1242              ;   Call between Ltmp1242 and Ltmp1243
	.uleb128 Ltmp1278-Lfunc_begin14         ;     jumps to Ltmp1278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1244-Lfunc_begin14         ; >> Call Site 8 <<
	.uleb128 Ltmp1245-Ltmp1244              ;   Call between Ltmp1244 and Ltmp1245
	.uleb128 Ltmp1246-Lfunc_begin14         ;     jumps to Ltmp1246
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1247-Lfunc_begin14         ; >> Call Site 9 <<
	.uleb128 Ltmp1248-Ltmp1247              ;   Call between Ltmp1247 and Ltmp1248
	.uleb128 Ltmp1278-Lfunc_begin14         ;     jumps to Ltmp1278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1249-Lfunc_begin14         ; >> Call Site 10 <<
	.uleb128 Ltmp1250-Ltmp1249              ;   Call between Ltmp1249 and Ltmp1250
	.uleb128 Ltmp1251-Lfunc_begin14         ;     jumps to Ltmp1251
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1252-Lfunc_begin14         ; >> Call Site 11 <<
	.uleb128 Ltmp1255-Ltmp1252              ;   Call between Ltmp1252 and Ltmp1255
	.uleb128 Ltmp1256-Lfunc_begin14         ;     jumps to Ltmp1256
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1257-Lfunc_begin14         ; >> Call Site 12 <<
	.uleb128 Ltmp1262-Ltmp1257              ;   Call between Ltmp1257 and Ltmp1262
	.uleb128 Ltmp1263-Lfunc_begin14         ;     jumps to Ltmp1263
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1264-Lfunc_begin14         ; >> Call Site 13 <<
	.uleb128 Ltmp1267-Ltmp1264              ;   Call between Ltmp1264 and Ltmp1267
	.uleb128 Ltmp1268-Lfunc_begin14         ;     jumps to Ltmp1268
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1267-Lfunc_begin14         ; >> Call Site 14 <<
	.uleb128 Ltmp1269-Ltmp1267              ;   Call between Ltmp1267 and Ltmp1269
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1269-Lfunc_begin14         ; >> Call Site 15 <<
	.uleb128 Ltmp1270-Ltmp1269              ;   Call between Ltmp1269 and Ltmp1270
	.uleb128 Ltmp1278-Lfunc_begin14         ;     jumps to Ltmp1278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1271-Lfunc_begin14         ; >> Call Site 16 <<
	.uleb128 Ltmp1272-Ltmp1271              ;   Call between Ltmp1271 and Ltmp1272
	.uleb128 Ltmp1273-Lfunc_begin14         ;     jumps to Ltmp1273
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1274-Lfunc_begin14         ; >> Call Site 17 <<
	.uleb128 Ltmp1277-Ltmp1274              ;   Call between Ltmp1274 and Ltmp1277
	.uleb128 Ltmp1278-Lfunc_begin14         ;     jumps to Ltmp1278
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1277-Lfunc_begin14         ; >> Call Site 18 <<
	.uleb128 Lfunc_end14-Ltmp1277           ;   Call between Ltmp1277 and Lfunc_end14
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
Ltmp1353:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1353
Lttbase14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_disable_interaction_recursive
_sc_disable_interaction_recursive:      ; @sc_disable_interaction_recursive
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception15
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
Lloh1715:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1716:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1717:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB41_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB41_17
; %bb.2:
Lloh1718:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh1719:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Ltmp1279:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1280:
LBB41_3:
Lloh1720:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.680@PAGE
Lloh1721:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.680@PAGEOFF]
Ltmp1282:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1283:
; %bb.4:
	mov	x21, x0
LBB41_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh1722:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.492@PAGE
Lloh1723:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.492@PAGEOFF]
Ltmp1285:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1286:
; %bb.6:
	mov	x23, x0
	cbz	x0, LBB41_15
; %bb.7:
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
LBB41_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB41_9 Depth 2
	mov	x25, #0                         ; =0x0
LBB41_9:                                ;   Parent Loop BB41_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB41_11
; %bb.10:                               ;   in Loop: Header=BB41_9 Depth=2
Ltmp1287:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1288:
LBB41_11:                               ;   in Loop: Header=BB41_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp1289:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp1290:
; %bb.12:                               ;   in Loop: Header=BB41_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB41_9
; %bb.13:                               ;   in Loop: Header=BB41_8 Depth=1
Ltmp1291:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1292:
; %bb.14:                               ;   in Loop: Header=BB41_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB41_8
LBB41_15:
Ltmp1293:
	mov	x0, x21
	bl	_objc_release
Ltmp1294:
; %bb.16:
Ltmp1295:
	mov	x0, x21
	bl	_objc_release
Ltmp1296:
LBB41_17:
Ltmp1297:
	mov	x0, x19
	bl	_objc_release
Ltmp1298:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh1724:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1725:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1726:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB41_20
; %bb.19:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
LBB41_20:
	bl	___stack_chk_fail
LBB41_21:
Ltmp1284:
	cmp	w1, #1
	b.ne	LBB41_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB41_5
LBB41_23:
Ltmp1281:
	cbz	w1, LBB41_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB41_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB41_3
LBB41_26:
Ltmp1299:
LBB41_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1715, Lloh1716, Lloh1717
	.loh AdrpLdr	Lloh1718, Lloh1719
	.loh AdrpLdr	Lloh1720, Lloh1721
	.loh AdrpLdr	Lloh1722, Lloh1723
	.loh AdrpLdrGotLdr	Lloh1724, Lloh1725, Lloh1726
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table41:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp1279-Lfunc_begin15         ;   Call between Lfunc_begin15 and Ltmp1279
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1279-Lfunc_begin15         ; >> Call Site 2 <<
	.uleb128 Ltmp1280-Ltmp1279              ;   Call between Ltmp1279 and Ltmp1280
	.uleb128 Ltmp1281-Lfunc_begin15         ;     jumps to Ltmp1281
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1282-Lfunc_begin15         ; >> Call Site 3 <<
	.uleb128 Ltmp1283-Ltmp1282              ;   Call between Ltmp1282 and Ltmp1283
	.uleb128 Ltmp1284-Lfunc_begin15         ;     jumps to Ltmp1284
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1283-Lfunc_begin15         ; >> Call Site 4 <<
	.uleb128 Ltmp1285-Ltmp1283              ;   Call between Ltmp1283 and Ltmp1285
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1285-Lfunc_begin15         ; >> Call Site 5 <<
	.uleb128 Ltmp1298-Ltmp1285              ;   Call between Ltmp1285 and Ltmp1298
	.uleb128 Ltmp1299-Lfunc_begin15         ;     jumps to Ltmp1299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1298-Lfunc_begin15         ; >> Call Site 6 <<
	.uleb128 Lfunc_end15-Ltmp1298           ;   Call between Ltmp1298 and Lfunc_end15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end15:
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
Ltmp1354:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1354
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_probe_remote_hit_test
lCPI42_0:
	.quad	0x4069200000000000              ; double 201
lCPI42_1:
	.quad	0x407b500000000000              ; double 437
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_probe_remote_hit_test:              ; @sc_probe_remote_hit_test
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception16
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
	cbz	x0, LBB42_5
; %bb.1:
Lloh1727:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh1728:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB42_5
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
	b.le	LBB42_6
; %bb.3:
Lloh1729:
	adrp	x8, _gBounds.0@PAGE
Lloh1730:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1731:
	adrp	x8, _gBounds.1@PAGE
Lloh1732:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp1300:
	bl	_CGRectGetMidX
Ltmp1301:
; %bb.4:
	mov.16b	v8, v0
	b	LBB42_7
LBB42_5:
Lloh1733:
	adrp	x8, l__unnamed_cfstring_.694@PAGE
Lloh1734:
	add	x8, x8, l__unnamed_cfstring_.694@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB42_17
LBB42_6:
Lloh1735:
	adrp	x8, lCPI42_0@PAGE
Lloh1736:
	ldr	d8, [x8, lCPI42_0@PAGEOFF]
LBB42_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB42_10
; %bb.8:
Lloh1737:
	adrp	x8, _gBounds.0@PAGE
Lloh1738:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1739:
	adrp	x8, _gBounds.1@PAGE
Lloh1740:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp1303:
	bl	_CGRectGetMidY
Ltmp1304:
; %bb.9:
	mov.16b	v1, v0
	b	LBB42_11
LBB42_10:
Lloh1741:
	adrp	x8, lCPI42_1@PAGE
Lloh1742:
	ldr	d1, [x8, lCPI42_1@PAGEOFF]
LBB42_11:
Lloh1743:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.695@PAGE
Lloh1744:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.695@PAGEOFF]
Ltmp1305:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1306:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB42_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh1745:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1746:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1747:
	adrp	x9, l_.str.705@PAGE
Lloh1748:
	add	x9, x9, l_.str.705@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh1749:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh1750:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
	str	x9, [sp]
Lloh1751:
	adrp	x2, l__unnamed_cfstring_.704@PAGE
Lloh1752:
	add	x2, x2, l__unnamed_cfstring_.704@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	mov	w21, #0                         ; =0x0
	b	LBB42_16
LBB42_14:
Lloh1753:
	adrp	x8, l__unnamed_cfstring_.701@PAGE
Lloh1754:
	add	x8, x8, l__unnamed_cfstring_.701@PAGEOFF
	str	x8, [x21]
LBB42_15:
	mov	w21, #1                         ; =0x1
LBB42_16:
	mov	x0, x22
	bl	_objc_release
LBB42_17:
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
LBB42_18:
Ltmp1302:
	b	LBB42_20
LBB42_19:
Ltmp1307:
LBB42_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB42_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh1755:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1756:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1757:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh1758:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Ltmp1308:
	str	x23, [sp]
Lloh1759:
	adrp	x2, l__unnamed_cfstring_.698@PAGE
Lloh1760:
	add	x2, x2, l__unnamed_cfstring_.698@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1309:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB42_15
LBB42_23:
Ltmp1310:
	mov	x23, x0
	bl	_objc_end_catch
LBB42_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1727, Lloh1728
	.loh AdrpLdr	Lloh1731, Lloh1732
	.loh AdrpAdrp	Lloh1729, Lloh1731
	.loh AdrpLdr	Lloh1729, Lloh1730
	.loh AdrpAdd	Lloh1733, Lloh1734
	.loh AdrpLdr	Lloh1735, Lloh1736
	.loh AdrpLdr	Lloh1739, Lloh1740
	.loh AdrpAdrp	Lloh1737, Lloh1739
	.loh AdrpLdr	Lloh1737, Lloh1738
	.loh AdrpLdr	Lloh1741, Lloh1742
	.loh AdrpLdr	Lloh1743, Lloh1744
	.loh AdrpAdd	Lloh1751, Lloh1752
	.loh AdrpLdr	Lloh1749, Lloh1750
	.loh AdrpAdd	Lloh1747, Lloh1748
	.loh AdrpLdr	Lloh1745, Lloh1746
	.loh AdrpAdd	Lloh1753, Lloh1754
	.loh AdrpAdd	Lloh1759, Lloh1760
	.loh AdrpLdr	Lloh1757, Lloh1758
	.loh AdrpAdrp	Lloh1755, Lloh1757
	.loh AdrpLdr	Lloh1755, Lloh1756
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table42:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp1300-Lfunc_begin16         ;   Call between Lfunc_begin16 and Ltmp1300
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1300-Lfunc_begin16         ; >> Call Site 2 <<
	.uleb128 Ltmp1301-Ltmp1300              ;   Call between Ltmp1300 and Ltmp1301
	.uleb128 Ltmp1302-Lfunc_begin16         ;     jumps to Ltmp1302
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1303-Lfunc_begin16         ; >> Call Site 3 <<
	.uleb128 Ltmp1306-Ltmp1303              ;   Call between Ltmp1303 and Ltmp1306
	.uleb128 Ltmp1307-Lfunc_begin16         ;     jumps to Ltmp1307
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1306-Lfunc_begin16         ; >> Call Site 4 <<
	.uleb128 Ltmp1308-Ltmp1306              ;   Call between Ltmp1306 and Ltmp1308
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1308-Lfunc_begin16         ; >> Call Site 5 <<
	.uleb128 Ltmp1309-Ltmp1308              ;   Call between Ltmp1308 and Ltmp1309
	.uleb128 Ltmp1310-Lfunc_begin16         ;     jumps to Ltmp1310
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1309-Lfunc_begin16         ; >> Call Site 6 <<
	.uleb128 Lfunc_end16-Ltmp1309           ;   Call between Ltmp1309 and Lfunc_end16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end16:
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
Ltmp1355:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1355
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_reinforce_passthrough
_sc_reinforce_passthrough:              ; @sc_reinforce_passthrough
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception17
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
Lloh1761:
	adrp	x8, _gWin@PAGE
Lloh1762:
	ldr	x0, [x8, _gWin@PAGEOFF]
	adrp	x20, _gRoot@PAGE
	ldr	x8, [x20, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB43_2
; %bb.1:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB43_2:
Lloh1763:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh1764:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Ltmp1311:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1312:
LBB43_3:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp1314:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1315:
LBB43_4:
	ldr	x0, [x20, _gRoot@PAGEOFF]
	mov	w1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1356
	brk	#0xc471
Ltmp1356:
	b	_sc_disable_interaction_recursive
LBB43_5:
Ltmp1316:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB43_4
LBB43_6:
Ltmp1313:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB43_3
	.loh AdrpLdr	Lloh1761, Lloh1762
	.loh AdrpLdr	Lloh1763, Lloh1764
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table43:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase17-Lttbaseref17
Lttbaseref17:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp1311-Lfunc_begin17         ; >> Call Site 1 <<
	.uleb128 Ltmp1312-Ltmp1311              ;   Call between Ltmp1311 and Ltmp1312
	.uleb128 Ltmp1313-Lfunc_begin17         ;     jumps to Ltmp1313
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1314-Lfunc_begin17         ; >> Call Site 2 <<
	.uleb128 Ltmp1315-Ltmp1314              ;   Call between Ltmp1314 and Ltmp1315
	.uleb128 Ltmp1316-Lfunc_begin17         ;     jumps to Ltmp1316
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1315-Lfunc_begin17         ; >> Call Site 3 <<
	.uleb128 Lfunc_end17-Ltmp1315           ;   Call between Ltmp1315 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1357:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1357
Lttbase17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_use_timer_driver
_sc_use_timer_driver:                   ; @sc_use_timer_driver
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception18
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
	mov	x19, x0
	bl	_objc_retain
	adrp	x23, _gFallbackTimer@PAGE
	ldr	x8, [x23, _gFallbackTimer@PAGEOFF]
	cbnz	x8, LBB44_8
; %bb.1:
	adrp	x20, _gDisplayLink@PAGE
	ldr	x0, [x20, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB44_4
; %bb.2:
Lloh1765:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.791@PAGE
Lloh1766:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.791@PAGEOFF]
Ltmp1317:
	bl	_objc_msgSend
Ltmp1318:
LBB44_3:
	ldr	x0, [x20, _gDisplayLink@PAGEOFF]
	str	xzr, [x20, _gDisplayLink@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x23, _gFallbackTimer@PAGEOFF]
	cbnz	x8, LBB44_7
LBB44_4:
Lloh1767:
	adrp	x8, _gUseTimerDriver@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gUseTimerDriver@PAGEOFF]
Lloh1768:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh1769:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1770:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh1771:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	ldr	x8, [x23, _gFallbackTimer@PAGEOFF]
	str	x0, [x23, _gFallbackTimer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x21, [x23, _gFallbackTimer@PAGEOFF]
	cbz	x21, LBB44_6
; %bb.5:
	mov	x0, #0                          ; =0x0
	mov	w1, #20522                      ; =0x502a
	movk	w1, #254, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x21
	mov	w2, #20522                      ; =0x502a
	movk	w2, #254, lsl #16
	mov	w3, #50880                      ; =0xc6c0
	movk	w3, #45, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x21, [x23, _gFallbackTimer@PAGEOFF]
Lloh1772:
	adrp	x0, ___block_literal_global@PAGE
Lloh1773:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x22
	bl	_jinsb_timer_handler
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23, _gFallbackTimer@PAGEOFF]
	bl	_dispatch_resume
LBB44_6:
	mov	x0, x20
	bl	_objc_release
LBB44_7:
Lloh1774:
	adrp	x8, l__unnamed_cfstring_.797@PAGE
Lloh1775:
	add	x8, x8, l__unnamed_cfstring_.797@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh1776:
	adrp	x0, l__unnamed_cfstring_.794@PAGE
Lloh1777:
	add	x0, x0, l__unnamed_cfstring_.794@PAGEOFF
	bl	_rl_log
LBB44_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1358
	brk	#0xc471
Ltmp1358:
	b	_objc_release
LBB44_9:
Ltmp1319:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB44_3
	.loh AdrpLdr	Lloh1765, Lloh1766
	.loh AdrpLdrGot	Lloh1770, Lloh1771
	.loh AdrpAdrp	Lloh1768, Lloh1769
	.loh AdrpAdrp	Lloh1767, Lloh1768
	.loh AdrpAdd	Lloh1772, Lloh1773
	.loh AdrpAdd	Lloh1776, Lloh1777
	.loh AdrpAdd	Lloh1774, Lloh1775
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table44:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase18-Lttbaseref18
Lttbaseref18:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Lfunc_begin18-Lfunc_begin18    ; >> Call Site 1 <<
	.uleb128 Ltmp1317-Lfunc_begin18         ;   Call between Lfunc_begin18 and Ltmp1317
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1317-Lfunc_begin18         ; >> Call Site 2 <<
	.uleb128 Ltmp1318-Ltmp1317              ;   Call between Ltmp1317 and Ltmp1318
	.uleb128 Ltmp1319-Lfunc_begin18         ;     jumps to Ltmp1319
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1318-Lfunc_begin18         ; >> Call Site 3 <<
	.uleb128 Lfunc_end18-Ltmp1318           ;   Call between Ltmp1318 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1359:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1359
Lttbase18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __sc_start_fallback_timer_block_invoke
___sc_start_fallback_timer_block_invoke: ; @__sc_start_fallback_timer_block_invoke
	.cfi_startproc
; %bb.0:
	b	_sc_display_tick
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

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"sc_displayTick:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.6:                ; @OBJC_METH_VAR_TYPE_.6
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"sc_capturedDidChange:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ScriptCanvasRootView"
__OBJC_$_INSTANCE_METHODS_ScriptCanvasRootView:
	.long	24                              ; 0x18
	.long	4                               ; 0x4
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ScriptCanvasRootView hitTest:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.1
	.quad	l_OBJC_METH_VAR_TYPE_.2
	.quad	"-[ScriptCanvasRootView pointInside:withEvent:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.5
	.quad	l_OBJC_METH_VAR_TYPE_.6
	.quad	"-[ScriptCanvasRootView sc_displayTick:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.7
	.quad	l_OBJC_METH_VAR_TYPE_.6
	.quad	"-[ScriptCanvasRootView sc_capturedDidChange:]"@AUTH(ia,0,addr)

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

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str
l_.str:
	.short	35211                           ; 0x898b
	.short	12379                           ; 0x305b
	.short	12427                           ; 0x308b
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"hide"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.11
l__unnamed_cfstring_.11:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.10
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.section	__TEXT,__cstring,cstring_literals
l_.str.15:                              ; @.str.15
	.asciz	"hideDuringRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.16
l__unnamed_cfstring_.16:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.15
	.quad	19                              ; 0x13

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.18
l_.str.18:
	.short	37682                           ; 0x9332
	.short	30011                           ; 0x753b
	.short	20013                           ; 0x4e2d
	.short	12399                           ; 0x306f
	.short	38560                           ; 0x96a0
	.short	12377                           ; 0x3059
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.19
l__unnamed_cfstring_.19:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.18
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.21:                              ; @.str.21
	.asciz	"show"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.22
l__unnamed_cfstring_.22:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.21
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gRecordMode,8,3 ; @gRecordMode
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__cstring,cstring_literals
l_.str.26:                              ; @.str.26
	.asciz	"[scriptcanvas] recordMode=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.27
l__unnamed_cfstring_.27:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.26
	.quad	28                              ; 0x1c

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.29
l_.str.29:
	.short	36890                           ; 0x901a
	.short	24120                           ; 0x5e38
	.short	65288                           ; 0xff08
	.short	12473                           ; 0x30b9
	.short	12463                           ; 0x30af
	.short	12471                           ; 0x30b7
	.short	12519                           ; 0x30e7
	.short	12539                           ; 0x30fb
	.short	37682                           ; 0x9332
	.short	30011                           ; 0x753b
	.short	12395                           ; 0x306b
	.short	26144                           ; 0x6620
	.short	12427                           ; 0x308b
	.short	65289                           ; 0xff09
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.30
l__unnamed_cfstring_.30:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.29
	.quad	14                              ; 0xe

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.32
l_.str.32:
	.short	20445                           ; 0x4fdd
	.short	35703                           ; 0x8b77
	.short	65288                           ; 0xff08
	.short	12473                           ; 0x30b9
	.short	12463                           ; 0x30af
	.short	12471                           ; 0x30b7
	.short	12519                           ; 0x30e7
	.short	12539                           ; 0x30fb
	.short	30011                           ; 0x753b
	.short	38754                           ; 0x9762
	.short	37682                           ; 0x9332
	.short	30011                           ; 0x753b
	.short	12395                           ; 0x306b
	.short	26144                           ; 0x6620
	.short	12425                           ; 0x3089
	.short	12394                           ; 0x306a
	.short	12356                           ; 0x3044
	.short	65289                           ; 0xff09
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.33
l__unnamed_cfstring_.33:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.32
	.quad	18                              ; 0x12

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.35
l_.str.35:
	.short	20445                           ; 0x4fdd
	.short	35703                           ; 0x8b77
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.36
l__unnamed_cfstring_.36:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.35
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"protect"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.39
l__unnamed_cfstring_.39:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.38
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"protected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gCaptureProtection,8,3 ; @gCaptureProtection
	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"[scriptcanvas] captureProtection=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	35                              ; 0x23

.zerofill __DATA,__bss,_gNativeReady,1,0 ; @gNativeReady
	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"[scriptcanvas] capture protection unavailable; keeping normal rendering (visible in capture)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.48
l__unnamed_cfstring_.48:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.47
	.quad	92                              ; 0x5c

.zerofill __DATA,__bss,_gOwner,8,3      ; @gOwner
	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.51
l__unnamed_cfstring_.51:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.50
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.53:                              ; @.str.53
	.asciz	"not injected: tap Inject on the Log tab first"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.54
l__unnamed_cfstring_.54:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.53
	.quad	45                              ; 0x2d

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.56:                              ; @.str.56
	.asciz	"overlay window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.57
l__unnamed_cfstring_.57:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.56
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.asciz	"native canvas setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.60
l__unnamed_cfstring_.60:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.59
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_gShown,1,0      ; @gShown
.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

.zerofill __DATA,__bss,_gUseTimerDriver,1,0 ; @gUseTimerDriver
.zerofill __DATA,__bss,_gDisplayLink,8,3 ; @gDisplayLink
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"setPaused:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gRenderLock
_gRenderLock:
	.quad	850045863                       ; 0x32aaaba7
	.space	56

.zerofill __DATA,__bss,_gPushes,8,3     ; @gPushes
.zerofill __DATA,__bss,_gDropped,8,3    ; @gDropped
.zerofill __DATA,__bss,_gLastDropReason,8,3 ; @gLastDropReason
.zerofill __DATA,__bss,_gLastBytes,8,3  ; @gLastBytes
.zerofill __DATA,__bss,_gSendEwmaMs,8,3 ; @gSendEwmaMs
.zerofill __DATA,__bss,_gLastSendMs,8,3 ; @gLastSendMs
.zerofill __DATA,__bss,_gLastSendAt,8,3 ; @gLastSendAt
.zerofill __DATA,__bss,_gNeedsDraw,1,0  ; @gNeedsDraw
.zerofill __DATA,__bss,_gCaptureProtectedActive,1,0 ; @gCaptureProtectedActive
.zerofill __DATA,__bss,_gCaptureProbeDone,1,0 ; @gCaptureProbeDone
.zerofill __DATA,__bss,_gCaptureProbeSummary,8,3 ; @gCaptureProbeSummary
.zerofill __DATA,__bss,_gCaptureMethod,160,0 ; @gCaptureMethod
.zerofill __DATA,__bss,_gCaptured,1,0   ; @gCaptured
.zerofill __DATA,__bss,_gHiddenForRecording,1,0 ; @gHiddenForRecording
.zerofill __DATA,__bss,_gLastCapturePoll,8,3 ; @gLastCapturePoll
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
l_.str.66:                              ; @.str.66
	.asciz	"overlay is not shown (call overlay.show first)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.67
l__unnamed_cfstring_.67:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.66
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.69:                              ; @.str.69
	.asciz	"scene is empty"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.70
l__unnamed_cfstring_.70:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.69
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.72:                              ; @.str.72
	.asciz	"scene too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.73
l__unnamed_cfstring_.73:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.72
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.75:                              ; @.str.75
	.asciz	"scene too large (%lu bytes > %u)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.76
l__unnamed_cfstring_.76:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.75
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.77:               ; @OBJC_METH_VAR_NAME_.77
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.78
_OBJC_SELECTOR_REFERENCES_.78:
	.quad	l_OBJC_METH_VAR_NAME_.77

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"dataUsingEncoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.80
_OBJC_SELECTOR_REFERENCES_.80:
	.quad	l_OBJC_METH_VAR_NAME_.79

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.81"
_OBJC_CLASSLIST_REFERENCES_$_.81:
	.quad	_OBJC_CLASS_$_NSJSONSerialization

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"JSONObjectWithData:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.83
_OBJC_SELECTOR_REFERENCES_.83:
	.quad	l_OBJC_METH_VAR_NAME_.82

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.84"
_OBJC_CLASSLIST_REFERENCES_$_.84:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"invalid scene JSON: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.87
l__unnamed_cfstring_.87:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.86
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"localizedDescription"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__cstring,cstring_literals
l_.str.91:                              ; @.str.91
	.asciz	"not an object"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.92
l__unnamed_cfstring_.92:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.91
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.94:                              ; @.str.94
	.asciz	"ops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.95
l__unnamed_cfstring_.95:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.94
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.98"
_OBJC_CLASSLIST_REFERENCES_$_.98:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__cstring,cstring_literals
l_.str.100:                             ; @.str.100
	.asciz	"scene ops must be an array"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.100
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__cstring,cstring_literals
l_.str.105:                             ; @.str.105
	.asciz	"scene has too many ops (%lu > %u)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.106
l__unnamed_cfstring_.106:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.105
	.quad	33                              ; 0x21

.zerofill __DATA,__bss,_gPendingScene,8,3 ; @gPendingScene
.zerofill __DATA,__bss,_gPendingGen,4,2 ; @gPendingGen
	.section	__TEXT,__cstring,cstring_literals
l_.str.108:                             ; @.str.108
	.asciz	"HTML too large (max 512 KiB)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.109
l__unnamed_cfstring_.109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.108
	.quad	28                              ; 0x1c

.zerofill __DATA,__bss,_script_canvas_load_html.logged,1,2 ; @script_canvas_load_html.logged
	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"[scriptcanvas] loadHTML: custom HTML is ignored by the native CoreGraphics renderer (API kept for compatibility)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	112                             ; 0x70

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"script too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gEvalIgnores,4,2 ; @gEvalIgnores
	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"[scriptcanvas] eval: JavaScript evaluation is a no-op in the native renderer (API kept for compatibility)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	105                             ; 0x69

.zerofill __DATA,__bss,_gTitleLast,8,3  ; @gTitleLast
.zerofill __DATA,__bss,_gLastTitleChange,8,3 ; @gLastTitleChange
	.section	__TEXT,__cstring,cstring_literals
l_.str.120:                             ; @.str.120
	.asciz	"deviceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.121
l__unnamed_cfstring_.121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.120
	.quad	17                              ; 0x11

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.122"
_OBJC_CLASSLIST_REFERENCES_$_.122:
	.quad	_OBJC_CLASS_$_NSNumber

.zerofill __DATA,__bss,_gDevOrientRaw,4,2 ; @gDevOrientRaw
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.123:              ; @OBJC_METH_VAR_NAME_.123
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.124
_OBJC_SELECTOR_REFERENCES_.124:
	.quad	l_OBJC_METH_VAR_NAME_.123

	.section	__TEXT,__cstring,cstring_literals
l_.str.126:                             ; @.str.126
	.asciz	"statusBarOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.127
l__unnamed_cfstring_.127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.126
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gStatusBarOrientRaw,4,2 ; @gStatusBarOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"sceneOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gSceneOrientRaw,4,2 ; @gSceneOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.132:                             ; @.str.132
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.133
l__unnamed_cfstring_.133:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.132
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_gActiveOrientRaw,4,2 ; @gActiveOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"fbsOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gFbsOrientRaw,4,2 ; @gFbsOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.asciz	"rotation"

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
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__cstring,cstring_literals
l_.str.149:                             ; @.str.149
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.150
l__unnamed_cfstring_.150:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.149
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.152:                             ; @.str.152
	.asciz	"logicalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.153
l__unnamed_cfstring_.153:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.152
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.155:                             ; @.str.155
	.asciz	"logicalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.156
l__unnamed_cfstring_.156:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.155
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.159
l__unnamed_cfstring_.159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.158
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.161:                             ; @.str.161
	.asciz	"renderer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.162
l__unnamed_cfstring_.162:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.161
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"native"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.166:              ; @OBJC_METH_VAR_NAME_.166
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.167
_OBJC_SELECTOR_REFERENCES_.167:
	.quad	l_OBJC_METH_VAR_NAME_.166

.zerofill __DATA,__bss,_gTitleSeen,1,0  ; @gTitleSeen
.zerofill __DATA,__bss,_gTitleReady,1,0 ; @gTitleReady
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.168:              ; @OBJC_METH_VAR_NAME_.168
	.asciz	"stringWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.169
_OBJC_SELECTOR_REFERENCES_.169:
	.quad	l_OBJC_METH_VAR_NAME_.168

	.section	__TEXT,__cstring,cstring_literals
l_.str.171:                             ; @.str.171
	.asciz	"shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.172
l__unnamed_cfstring_.172:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.171
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.174:                             ; @.str.174
	.asciz	"ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.175
l__unnamed_cfstring_.175:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.174
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"titleSeen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.178
l__unnamed_cfstring_.178:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.177
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.180:                             ; @.str.180
	.asciz	"mode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.181
l__unnamed_cfstring_.181:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.180
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"rendererMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.184
l__unnamed_cfstring_.184:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.183
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"driver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.187
l__unnamed_cfstring_.187:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.186
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"timer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.190
l__unnamed_cfstring_.190:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.189
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"CADisplayLink"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"htmlMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.201:                             ; @.str.201
	.asciz	"custom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.202
l__unnamed_cfstring_.202:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.201
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.204:                             ; @.str.204
	.asciz	"default"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.205
l__unnamed_cfstring_.205:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.204
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.207:                             ; @.str.207
	.asciz	"htmlIgnored"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.208
l__unnamed_cfstring_.208:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.207
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.210:                             ; @.str.210
	.asciz	"recording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.211
l__unnamed_cfstring_.211:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.210
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.213:                             ; @.str.213
	.asciz	"recordMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.214
l__unnamed_cfstring_.214:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.213
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.216:                             ; @.str.216
	.asciz	"hiddenForRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.217
l__unnamed_cfstring_.217:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.216
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.219:                             ; @.str.219
	.asciz	"visible"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.220
l__unnamed_cfstring_.220:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.219
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.222:                             ; @.str.222
	.asciz	"recordMethod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.223
l__unnamed_cfstring_.223:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.222
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.225:                             ; @.str.225
	.asciz	"UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+layer.hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.226
l__unnamed_cfstring_.226:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.225
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.228:                             ; @.str.228
	.asciz	"captureObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.229
l__unnamed_cfstring_.229:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.228
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gCaptureObserverRegistered,1,0 ; @gCaptureObserverRegistered
	.section	__TEXT,__cstring,cstring_literals
l_.str.231:                             ; @.str.231
	.asciz	"captureProtection"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.232
l__unnamed_cfstring_.232:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.231
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.234:                             ; @.str.234
	.asciz	"captureProtected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.235
l__unnamed_cfstring_.235:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.234
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.237:                             ; @.str.237
	.asciz	"captureMethod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.238
l__unnamed_cfstring_.238:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.237
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.240:                             ; @.str.240
	.asciz	"captureCandidates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.241
l__unnamed_cfstring_.241:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.240
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.243:                             ; @.str.243
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.244
l__unnamed_cfstring_.244:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.243
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.246:                             ; @.str.246
	.asciz	"title"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.247
l__unnamed_cfstring_.247:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.246
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.249:                             ; @.str.249
	.asciz	"fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.250
l__unnamed_cfstring_.250:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.249
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.252:                             ; @.str.252
	.asciz	"drawFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.253
l__unnamed_cfstring_.253:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.252
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.255:                             ; @.str.255
	.asciz	"targetFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.256
l__unnamed_cfstring_.256:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.255
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.258:                             ; @.str.258
	.asciz	"preferredFrameRateRange"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.259
l__unnamed_cfstring_.259:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.258
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.261:                             ; @.str.261
	.asciz	"min"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.262
l__unnamed_cfstring_.262:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.261
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.263:              ; @OBJC_METH_VAR_NAME_.263
	.asciz	"numberWithFloat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.264
_OBJC_SELECTOR_REFERENCES_.264:
	.quad	l_OBJC_METH_VAR_NAME_.263

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"max"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.269:                             ; @.str.269
	.asciz	"preferred"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.270
l__unnamed_cfstring_.270:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.269
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.272:                             ; @.str.272
	.asciz	"applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.273
l__unnamed_cfstring_.273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.272
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"selector"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.276
l__unnamed_cfstring_.276:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.275
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"renderRotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.284:                             ; @.str.284
	.asciz	"rendererScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.285
l__unnamed_cfstring_.285:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.284
	.quad	13                              ; 0xd

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x3ff0000000000000              ; double 1

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"viewport"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"innerWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gViewW,8,3      ; @gViewW
	.section	__TEXT,__cstring,cstring_literals
l_.str.293:                             ; @.str.293
	.asciz	"innerHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.294
l__unnamed_cfstring_.294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.293
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gViewH,8,3      ; @gViewH
	.section	__TEXT,__cstring,cstring_literals
l_.str.296:                             ; @.str.296
	.asciz	"dpr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.297
l__unnamed_cfstring_.297:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.296
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDpr,8,3        ; @gDpr
	.section	__TEXT,__cstring,cstring_literals
l_.str.299:                             ; @.str.299
	.asciz	"visualViewportOffsetTop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.300
l__unnamed_cfstring_.300:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.299
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.302:                             ; @.str.302
	.asciz	"visualViewportOffsetLeft"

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
	.asciz	"visualViewportHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gVH,8,3         ; @gVH
	.section	__TEXT,__cstring,cstring_literals
l_.str.308:                             ; @.str.308
	.asciz	"pushes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.310:              ; @OBJC_METH_VAR_NAME_.310
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.311
_OBJC_SELECTOR_REFERENCES_.311:
	.quad	l_OBJC_METH_VAR_NAME_.310

	.section	__TEXT,__cstring,cstring_literals
l_.str.313:                             ; @.str.313
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.314
l__unnamed_cfstring_.314:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.313
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.316:                             ; @.str.316
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.317
l__unnamed_cfstring_.317:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.316
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.319:                             ; @.str.319
	.asciz	"last_send_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.320
l__unnamed_cfstring_.320:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.319
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.322:                             ; @.str.322
	.asciz	"last_send_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.323
l__unnamed_cfstring_.323:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.322
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.324:                             ; @.str.324
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.324
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.326:                             ; @.str.326
	.asciz	"last_drop_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.327
l__unnamed_cfstring_.327:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.326
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.329:                             ; @.str.329
	.asciz	"last_drop_reason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.330
l__unnamed_cfstring_.330:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.329
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.332:                             ; @.str.332
	.asciz	"backpressured"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.333
l__unnamed_cfstring_.333:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.332
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
	.asciz	"probe_sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.336
l__unnamed_cfstring_.336:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.335
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.338:                             ; @.str.338
	.asciz	"backpressure_drops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.339
l__unnamed_cfstring_.339:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.338
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.341:                             ; @.str.341
	.asciz	"max_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.342
l__unnamed_cfstring_.342:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.341
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.344
l__unnamed_nsconstantdoublenumber_.344:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4054000000000000              ; double 80

	.section	__TEXT,__cstring,cstring_literals
l_.str.346:                             ; @.str.346
	.asciz	"probe_interval_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.347
l__unnamed_cfstring_.347:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.346
	.quad	17                              ; 0x11

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.349
l__unnamed_nsconstantdoublenumber_.349:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4087700000000000              ; double 750

	.section	__TEXT,__cstring,cstring_literals
l_.str.351:                             ; @.str.351
	.asciz	"last_scene_bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.352
l__unnamed_cfstring_.352:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.351
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.353:              ; @OBJC_METH_VAR_NAME_.353
	.asciz	"numberWithLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.354
_OBJC_SELECTOR_REFERENCES_.354:
	.quad	l_OBJC_METH_VAR_NAME_.353

	.section	__TEXT,__cstring,cstring_literals
l_.str.356:                             ; @.str.356
	.asciz	"title_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.357
l__unnamed_cfstring_.357:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.356
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.359:                             ; @.str.359
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.360
l__unnamed_cfstring_.360:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.359
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.362:                             ; @.str.362
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.363
l__unnamed_cfstring_.363:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.362
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.365:                             ; @.str.365
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.366
l__unnamed_cfstring_.366:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.365
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gLayer,8,3      ; @gLayer
.zerofill __DATA,__bss,_gFallbackTimer,8,3 ; @gFallbackTimer
.zerofill __DATA,__bss,_gWinRemoteClass,8,3 ; @gWinRemoteClass
.zerofill __DATA,__bss,_gWinHitTestTarget,8,3 ; @gWinHitTestTarget
.zerofill __DATA,__bss,_gActiveScene,8,3 ; @gActiveScene
.zerofill __DATA,__bss,_gSecureField,8,3 ; @gSecureField
.zerofill __DATA,__bss,_gScreenRemote,8,3 ; @gScreenRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.367:                             ; @.str.367
	.asciz	"isCaptured"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gExecLock
_gExecLock:
	.quad	850045863                       ; 0x32aaaba7
	.space	56

	.section	__TEXT,__cstring,cstring_literals
l_.str.369:                             ; @.str.369
	.asciz	"[scriptcanvas] screen capture state: isCaptured=%d recordMode=%@ hiddenForRecording=%d method=UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+layer.hidden observer=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.370
l__unnamed_cfstring_.370:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.369
	.quad	176                             ; 0xb0

.zerofill __DATA,__bss,_gLayerRemote,8,3 ; @gLayerRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.371:                             ; @.str.371
	.asciz	"setHidden:"

l_.str.372:                             ; @.str.372
	.asciz	"setContents:"

.zerofill __DATA,__bss,_gCaptureUsedField,1,0 ; @gCaptureUsedField
.zerofill __DATA,__bss,_gCaptureWinSetter,72,0 ; @gCaptureWinSetter
.zerofill __DATA,__bss,_gCaptureLayerSetter,72,0 ; @gCaptureLayerSetter
l_.str.374:                             ; @.str.374
	.asciz	"[scriptcanvas] capture protection disabled -> normal rendering (method=none)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.375
l__unnamed_cfstring_.375:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.374
	.quad	76                              ; 0x4c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.377
_OBJC_SELECTOR_REFERENCES_.377:
	.quad	l_OBJC_METH_VAR_NAME_.376

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @kCapBoolSetters
_kCapBoolSetters:
	.quad	l_.str.414
	.quad	l_.str.415
	.quad	l_.str.421
	.quad	l_.str.422
	.quad	l_.str.423
	.quad	l_.str.424
	.quad	l_.str.426
	.quad	l_.str.427
	.quad	l_.str.428
	.quad	l_.str.429
	.quad	l_.str.430
	.quad	l_.str.431
	.quad	l_.str.432
	.quad	l_.str.433
	.quad	l_.str.434
	.quad	l_.str.435

	.section	__TEXT,__cstring,cstring_literals
l_.str.378:                             ; @.str.378
	.asciz	"respondsToSelector:"

l_.str.379:                             ; @.str.379
	.asciz	"isSecure"

l_.str.380:                             ; @.str.380
	.asciz	"_isSecure"

l_.str.381:                             ; @.str.381
	.asciz	"UIWindow.%s+secureUITextField"

l_.str.382:                             ; @.str.382
	.asciz	"UIWindow.%s(verified=%d)"

l_.str.383:                             ; @.str.383
	.asciz	"CALayer.%s"

l_.str.384:                             ; @.str.384
	.asciz	"secureUITextField"

l_.str.385:                             ; @.str.385
	.asciz	"none (fallback: normal rendering)"

l_.str.387:                             ; @.str.387
	.asciz	"[scriptcanvas] capture protection %s: active=%d method=%s verified=%d candidates=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.388
l__unnamed_cfstring_.388:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.387
	.quad	83                              ; 0x53

	.section	__TEXT,__cstring,cstring_literals
l_.str.389:                             ; @.str.389
	.asciz	"applied"

l_.str.390:                             ; @.str.390
	.asciz	"fallback-normal"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.391:              ; @OBJC_METH_VAR_NAME_.391
	.asciz	"setFilters:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.392
_OBJC_SELECTOR_REFERENCES_.392:
	.quad	l_OBJC_METH_VAR_NAME_.391

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.393:              ; @OBJC_METH_VAR_NAME_.393
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.394
_OBJC_SELECTOR_REFERENCES_.394:
	.quad	l_OBJC_METH_VAR_NAME_.393

	.section	__TEXT,__cstring,cstring_literals
l_.str.395:                             ; @.str.395
	.asciz	"objc_getClass"

l_.str.396:                             ; @.str.396
	.asciz	"_UISecureWindow"

l_.str.397:                             ; @.str.397
	.asciz	"class_getName"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @kCapProbe
_kCapProbe:
	.quad	l_.str.414
	.quad	l_.str.415
	.quad	l_.str.379
	.quad	l_.str.380
	.quad	l_.str.416
	.quad	l_.str.417
	.quad	l_.str.418
	.quad	l_.str.419
	.quad	l_.str.420
	.quad	l_.str.421
	.quad	l_.str.422
	.quad	l_.str.423
	.quad	l_.str.424
	.quad	l_.str.425
	.quad	l_.str.426
	.quad	l_.str.427
	.quad	l_.str.428
	.quad	l_.str.429
	.quad	l_.str.430
	.quad	l_.str.431
	.quad	l_.str.432
	.quad	l_.str.433
	.quad	l_.str.434
	.quad	l_.str.435
	.quad	l_.str.436
	.quad	l_.str.437
	.quad	l_.str.438
	.quad	l_.str.439
	.quad	l_.str.440
	.quad	l_.str.441
	.quad	l_.str.442
	.quad	l_.str.443
	.quad	l_.str.444
	.quad	l_.str.445
	.quad	l_.str.446
	.quad	l_.str.447

	.section	__TEXT,__cstring,cstring_literals
l_.str.399:                             ; @.str.399
	.asciz	"_UISecureWindow=%@ UIWindow[%@] UIView[%@] UIWindowScene[%@] CALayer[%@]"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.400
l__unnamed_cfstring_.400:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.399
	.quad	72                              ; 0x48

	.section	__TEXT,__cstring,cstring_literals
l_.str.402:                             ; @.str.402
	.asciz	"[scriptcanvas] capture protection candidates: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.403
l__unnamed_cfstring_.403:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.402
	.quad	48                              ; 0x30

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.404"
_OBJC_CLASSLIST_REFERENCES_$_.404:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.405:              ; @OBJC_METH_VAR_NAME_.405
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.406
_OBJC_SELECTOR_REFERENCES_.406:
	.quad	l_OBJC_METH_VAR_NAME_.405

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.407:              ; @OBJC_METH_VAR_NAME_.407
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.408
_OBJC_SELECTOR_REFERENCES_.408:
	.quad	l_OBJC_METH_VAR_NAME_.407

	.section	__TEXT,__cstring,cstring_literals
l_.str.410:                             ; @.str.410
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.411
l__unnamed_cfstring_.411:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.410
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.412:              ; @OBJC_METH_VAR_NAME_.412
	.asciz	"componentsJoinedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.413
_OBJC_SELECTOR_REFERENCES_.413:
	.quad	l_OBJC_METH_VAR_NAME_.412

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"_setSecure:"

l_.str.415:                             ; @.str.415
	.asciz	"setSecure:"

l_.str.416:                             ; @.str.416
	.asciz	"secure"

l_.str.417:                             ; @.str.417
	.asciz	"setSecureTextEntry:"

l_.str.418:                             ; @.str.418
	.asciz	"secureTextEntry"

l_.str.419:                             ; @.str.419
	.asciz	"_setSecureWindow:"

l_.str.420:                             ; @.str.420
	.asciz	"setSecureWindow:"

l_.str.421:                             ; @.str.421
	.asciz	"_setSecureMode:"

l_.str.422:                             ; @.str.422
	.asciz	"setSecureMode:"

l_.str.423:                             ; @.str.423
	.asciz	"_setCaptureProtected:"

l_.str.424:                             ; @.str.424
	.asciz	"setCaptureProtected:"

l_.str.425:                             ; @.str.425
	.asciz	"isCaptureProtected"

l_.str.426:                             ; @.str.426
	.asciz	"_setScreenCaptureProtected:"

l_.str.427:                             ; @.str.427
	.asciz	"setScreenCaptureProtected:"

l_.str.428:                             ; @.str.428
	.asciz	"_setPreventsScreenCapture:"

l_.str.429:                             ; @.str.429
	.asciz	"setPreventsScreenCapture:"

l_.str.430:                             ; @.str.430
	.asciz	"_setDisableCapture:"

l_.str.431:                             ; @.str.431
	.asciz	"setDisableCapture:"

l_.str.432:                             ; @.str.432
	.asciz	"_setSnapshotProtected:"

l_.str.433:                             ; @.str.433
	.asciz	"setSnapshotProtected:"

l_.str.434:                             ; @.str.434
	.asciz	"_setRecordProtected:"

l_.str.435:                             ; @.str.435
	.asciz	"setRecordProtected:"

l_.str.436:                             ; @.str.436
	.asciz	"_setCaptureProtection:"

l_.str.437:                             ; @.str.437
	.asciz	"setCaptureProtection:"

l_.str.438:                             ; @.str.438
	.asciz	"_setAllowsScreenCapture:"

l_.str.439:                             ; @.str.439
	.asciz	"setAllowsScreenCapture:"

l_.str.440:                             ; @.str.440
	.asciz	"_setContentProtection:"

l_.str.441:                             ; @.str.441
	.asciz	"setContentProtection:"

l_.str.442:                             ; @.str.442
	.asciz	"_setSecureContent:"

l_.str.443:                             ; @.str.443
	.asciz	"setSecureContent:"

l_.str.444:                             ; @.str.444
	.asciz	"_setLayerSecure:"

l_.str.445:                             ; @.str.445
	.asciz	"setLayerSecure:"

l_.str.446:                             ; @.str.446
	.asciz	"setFilters:"

l_.str.447:                             ; @.str.447
	.asciz	"filters"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.448"
_OBJC_CLASSLIST_REFERENCES_$_.448:
	.quad	_OBJC_CLASS_$_UITextField

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.449:              ; @OBJC_METH_VAR_NAME_.449
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.450
_OBJC_SELECTOR_REFERENCES_.450:
	.quad	l_OBJC_METH_VAR_NAME_.449

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.451:              ; @OBJC_METH_VAR_NAME_.451
	.asciz	"setSecureTextEntry:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.452
_OBJC_SELECTOR_REFERENCES_.452:
	.quad	l_OBJC_METH_VAR_NAME_.451

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.453:              ; @OBJC_METH_VAR_NAME_.453
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.454
_OBJC_SELECTOR_REFERENCES_.454:
	.quad	l_OBJC_METH_VAR_NAME_.453

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.455:              ; @OBJC_METH_VAR_NAME_.455
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.456
_OBJC_SELECTOR_REFERENCES_.456:
	.quad	l_OBJC_METH_VAR_NAME_.455

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.457"
_OBJC_CLASSLIST_REFERENCES_$_.457:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.458:              ; @OBJC_METH_VAR_NAME_.458
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.459
_OBJC_SELECTOR_REFERENCES_.459:
	.quad	l_OBJC_METH_VAR_NAME_.458

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.460:              ; @OBJC_METH_VAR_NAME_.460
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.461
_OBJC_SELECTOR_REFERENCES_.461:
	.quad	l_OBJC_METH_VAR_NAME_.460

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.462:              ; @OBJC_METH_VAR_NAME_.462
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.463
_OBJC_SELECTOR_REFERENCES_.463:
	.quad	l_OBJC_METH_VAR_NAME_.462

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.464:              ; @OBJC_METH_VAR_NAME_.464
	.asciz	"becomeFirstResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.465
_OBJC_SELECTOR_REFERENCES_.465:
	.quad	l_OBJC_METH_VAR_NAME_.464

	.section	__TEXT,__cstring,cstring_literals
l_.str.467:                             ; @.str.467
	.asciz	"[scriptcanvas] capture protection fallback: secure UITextField added (becomeFirstResponder=%d)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.468
l__unnamed_cfstring_.468:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.467
	.quad	94                              ; 0x5e

	.section	__TEXT,__cstring,cstring_literals
l_.str.470:                             ; @.str.470
	.asciz	"[scriptcanvas] secure UITextField setup failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.471
l__unnamed_cfstring_.471:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.470
	.quad	50                              ; 0x32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.472:              ; @OBJC_METH_VAR_NAME_.472
	.asciz	"resignFirstResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.473
_OBJC_SELECTOR_REFERENCES_.473:
	.quad	l_OBJC_METH_VAR_NAME_.472

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.474:              ; @OBJC_METH_VAR_NAME_.474
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.475
_OBJC_SELECTOR_REFERENCES_.475:
	.quad	l_OBJC_METH_VAR_NAME_.474

.zerofill __DATA,__bss,_gLastTickTime,8,3 ; @gLastTickTime
.zerofill __DATA,__bss,_gTickAcc,8,3    ; @gTickAcc
.zerofill __DATA,__bss,_gTickCnt,4,2    ; @gTickCnt
.zerofill __DATA,__bss,_gTotalTicks,4,2 ; @gTotalTicks
.zerofill __DATA,__bss,_gLastDrawTime,8,3 ; @gLastDrawTime
.zerofill __DATA,__bss,_gFpsWindowStart,8,3 ; @gFpsWindowStart
.zerofill __DATA,__bss,_gFpsWindowDraws,4,2 ; @gFpsWindowDraws
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.476:              ; @OBJC_METH_VAR_NAME_.476
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.477
_OBJC_SELECTOR_REFERENCES_.477:
	.quad	l_OBJC_METH_VAR_NAME_.476

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.478:              ; @OBJC_METH_VAR_NAME_.478
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.479
_OBJC_SELECTOR_REFERENCES_.479:
	.quad	l_OBJC_METH_VAR_NAME_.478

	.section	__TEXT,__cstring,cstring_literals
l_.str.480:                             ; @.str.480
	.space	1

l_.str.481:                             ; @.str.481
	.asciz	"%lf"

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gDeviceMaxFps
_gDeviceMaxFps:
	.long	60                              ; 0x3c

	.section	__TEXT,__cstring,cstring_literals
l_.str.482:                             ; @.str.482
	.asciz	"setPreferredFrameRateRange:"

.zerofill __DATA,__bss,_gLastRateLog,8,3 ; @gLastRateLog
l_.str.484:                             ; @.str.484
	.asciz	"[scriptcanvas] frame rate request: targetFps=%.0f deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d driver=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.485
l__unnamed_cfstring_.485:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.484
	.quad	122                             ; 0x7a

	.section	__TEXT,__cstring,cstring_literals
l_.str.486:                             ; @.str.486
	.asciz	"timer"

l_.str.487:                             ; @.str.487
	.asciz	"CADisplayLink"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.488:              ; @OBJC_METH_VAR_NAME_.488
	.asciz	"setPreferredFrameRateRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.489
_OBJC_SELECTOR_REFERENCES_.489:
	.quad	l_OBJC_METH_VAR_NAME_.488

	.section	__TEXT,__cstring,cstring_literals
l_.str.490:                             ; @.str.490
	.asciz	"objc_msgSend"

.zerofill __DATA,__bss,_gSlotCtx,24,3   ; @gSlotCtx
.zerofill __DATA,__bss,_gSlotIndex,4,2  ; @gSlotIndex
.zerofill __DATA,__bss,_gBufW,4,2       ; @gBufW
.zerofill __DATA,__bss,_gBufH,4,2       ; @gBufH
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.491:              ; @OBJC_METH_VAR_NAME_.491
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.492
_OBJC_SELECTOR_REFERENCES_.492:
	.quad	l_OBJC_METH_VAR_NAME_.491

.zerofill __DATA,__bss,_gShmRemoteBase,8,3 ; @gShmRemoteBase
.zerofill __DATA,__bss,_gShmColorSpace,8,3 ; @gShmColorSpace
.zerofill __DATA,__bss,_gSlotSize,8,3   ; @gSlotSize
	.section	__TEXT,__cstring,cstring_literals
l_.str.493:                             ; @.str.493
	.asciz	"CGBitmapContextCreate"

.zerofill __DATA,__bss,_gBufStride,4,2  ; @gBufStride
l_.str.494:                             ; @.str.494
	.asciz	"CGBitmapContextCreateImage"

l_.str.495:                             ; @.str.495
	.asciz	"CGContextRelease"

l_.str.496:                             ; @.str.496
	.asciz	"CGImageRelease"

l_.str.498:                             ; @.str.498
	.asciz	"t"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.499
l__unnamed_cfstring_.499:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.498
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.501:                             ; @.str.501
	.asciz	"text"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.502
l__unnamed_cfstring_.502:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.501
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.504:                             ; @.str.504
	.asciz	"line"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.505
l__unnamed_cfstring_.505:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.504
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.507:                             ; @.str.507
	.asciz	"x1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.508
l__unnamed_cfstring_.508:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.507
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.510:                             ; @.str.510
	.asciz	"y1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.511
l__unnamed_cfstring_.511:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.510
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.513:                             ; @.str.513
	.asciz	"x2"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.514
l__unnamed_cfstring_.514:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.513
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.516:                             ; @.str.516
	.asciz	"y2"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.517
l__unnamed_cfstring_.517:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.516
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.519:                             ; @.str.519
	.asciz	"c"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.520
l__unnamed_cfstring_.520:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.519
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.522:                             ; @.str.522
	.asciz	"lw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.523
l__unnamed_cfstring_.523:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.522
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.525:                             ; @.str.525
	.asciz	"poly"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.526
l__unnamed_cfstring_.526:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.525
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.528:                             ; @.str.528
	.asciz	"pts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.529
l__unnamed_cfstring_.529:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.528
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.530:              ; @OBJC_METH_VAR_NAME_.530
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.531
_OBJC_SELECTOR_REFERENCES_.531:
	.quad	l_OBJC_METH_VAR_NAME_.530

	.section	__TEXT,__cstring,cstring_literals
l_.str.533:                             ; @.str.533
	.asciz	"closed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.534
l__unnamed_cfstring_.534:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.533
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.535:              ; @OBJC_METH_VAR_NAME_.535
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.536
_OBJC_SELECTOR_REFERENCES_.536:
	.quad	l_OBJC_METH_VAR_NAME_.535

	.section	__TEXT,__cstring,cstring_literals
l_.str.538:                             ; @.str.538
	.asciz	"circle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.541:                             ; @.str.541
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.542
l__unnamed_cfstring_.542:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.541
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.544:                             ; @.str.544
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.545
l__unnamed_cfstring_.545:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.544
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.547:                             ; @.str.547
	.asciz	"r"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.548
l__unnamed_cfstring_.548:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.547
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.550:                             ; @.str.550
	.asciz	"fill"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.551
l__unnamed_cfstring_.551:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.550
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.553:                             ; @.str.553
	.asciz	"rect"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.554
l__unnamed_cfstring_.554:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.553
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.556:                             ; @.str.556
	.asciz	"corners"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.557
l__unnamed_cfstring_.557:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.556
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.559:                             ; @.str.559
	.asciz	"w"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.560
l__unnamed_cfstring_.560:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.559
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.562:                             ; @.str.562
	.asciz	"h"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.563
l__unnamed_cfstring_.563:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.562
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.565:                             ; @.str.565
	.asciz	"len"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.566
l__unnamed_cfstring_.566:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.565
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.568:                             ; @.str.568
	.asciz	"s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.569
l__unnamed_cfstring_.569:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.568
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.570:              ; @OBJC_METH_VAR_NAME_.570
	.asciz	"description"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.571
_OBJC_SELECTOR_REFERENCES_.571:
	.quad	l_OBJC_METH_VAR_NAME_.570

	.section	__TEXT,__cstring,cstring_literals
l_.str.573:                             ; @.str.573
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.574
l__unnamed_cfstring_.574:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.573
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.576:                             ; @.str.576
	.asciz	"weight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.577
l__unnamed_cfstring_.577:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.576
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.579:                             ; @.str.579
	.asciz	"mono"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.580
l__unnamed_cfstring_.580:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.579
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.582:                             ; @.str.582
	.asciz	"shadow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.583
l__unnamed_cfstring_.583:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.582
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.585:                             ; @.str.585
	.asciz	"maxw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.586
l__unnamed_cfstring_.586:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.585
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.588:                             ; @.str.588
	.asciz	"align"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.589
l__unnamed_cfstring_.589:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.588
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.591:                             ; @.str.591
	.asciz	"left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.592
l__unnamed_cfstring_.592:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.591
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.593:                             ; @.str.593
	.asciz	"Menlo-Bold"

l_.str.594:                             ; @.str.594
	.asciz	"Menlo-Regular"

l_.str.595:                             ; @.str.595
	.asciz	"Helvetica-Bold"

l_.str.596:                             ; @.str.596
	.asciz	"Helvetica"

.zerofill __DATA,__bss,_gLocalColorSpace,8,3 ; @gLocalColorSpace
l_.str.598:                             ; @.str.598
	.asciz	"center"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.599
l__unnamed_cfstring_.599:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.598
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.601:                             ; @.str.601
	.asciz	"right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.602
l__unnamed_cfstring_.602:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.601
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.603:                             ; @.str.603
	.asciz	"rgba("

l_.str.604:                             ; @.str.604
	.asciz	"rgb("

l_.str.605:                             ; @.str.605
	.asciz	"%lf , %lf , %lf , %lf"

l_.str.606:                             ; @.str.606
	.asciz	"%1x%1x%1x"

l_.str.607:                             ; @.str.607
	.asciz	"%2x%2x%2x"

l_.str.608:                             ; @.str.608
	.asciz	"%2x"

l_.str.610:                             ; @.str.610
	.asciz	"dash"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.611
l__unnamed_cfstring_.611:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.610
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gWinIsPassive,1,0 ; @gWinIsPassive
.zerofill __DATA,__bss,_gWinForcedHitTestNil,1,0 ; @gWinForcedHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.616:                             ; @.str.616
	.asciz	"AXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.617
l__unnamed_cfstring_.617:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.616
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.618:              ; @OBJC_METH_VAR_NAME_.618
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.619
_OBJC_SELECTOR_REFERENCES_.619:
	.quad	l_OBJC_METH_VAR_NAME_.618

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.620:              ; @OBJC_METH_VAR_NAME_.620
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.621
_OBJC_SELECTOR_REFERENCES_.621:
	.quad	l_OBJC_METH_VAR_NAME_.620

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.622"
_OBJC_CLASSLIST_REFERENCES_$_.622:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.623:              ; @OBJC_METH_VAR_NAME_.623
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.624
_OBJC_SELECTOR_REFERENCES_.624:
	.quad	l_OBJC_METH_VAR_NAME_.623

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.625:              ; @OBJC_METH_VAR_NAME_.625
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.626
_OBJC_SELECTOR_REFERENCES_.626:
	.quad	l_OBJC_METH_VAR_NAME_.625

	.section	__TEXT,__cstring,cstring_literals
l_.str.628:                             ; @.str.628
	.asciz	"[scriptcanvas] AXUIPassiveWindow creation failed: %@; using ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.629
l__unnamed_cfstring_.629:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.628
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.630"
_OBJC_CLASSLIST_REFERENCES_$_.630:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.631:              ; @OBJC_METH_VAR_NAME_.631
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.632
_OBJC_SELECTOR_REFERENCES_.632:
	.quad	l_OBJC_METH_VAR_NAME_.631

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.633:              ; @OBJC_METH_VAR_NAME_.633
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.634
_OBJC_SELECTOR_REFERENCES_.634:
	.quad	l_OBJC_METH_VAR_NAME_.633

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.635"
_OBJC_CLASSLIST_REFERENCES_$_.635:
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.637:                             ; @.str.637
	.asciz	"overlay root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.638
l__unnamed_cfstring_.638:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.637
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.639:              ; @OBJC_METH_VAR_NAME_.639
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.640
_OBJC_SELECTOR_REFERENCES_.640:
	.quad	l_OBJC_METH_VAR_NAME_.639

	.section	__TEXT,__cstring,cstring_literals
l_.str.642:                             ; @.str.642
	.asciz	"overlay window: %@"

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
	.asciz	"[scriptcanvas] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.646
l__unnamed_cfstring_.646:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.645
	.quad	24                              ; 0x18

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.647"
_OBJC_CLASSLIST_REFERENCES_$_.647:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.648:              ; @OBJC_METH_VAR_NAME_.648
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.649
_OBJC_SELECTOR_REFERENCES_.649:
	.quad	l_OBJC_METH_VAR_NAME_.648

	.section	__TEXT,__cstring,cstring_literals
l_.str.651:                             ; @.str.651
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.652
l__unnamed_cfstring_.652:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.651
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.653:              ; @OBJC_METH_VAR_NAME_.653
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.654
_OBJC_SELECTOR_REFERENCES_.654:
	.quad	l_OBJC_METH_VAR_NAME_.653

	.section	__TEXT,__cstring,cstring_literals
l_.str.656:                             ; @.str.656
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.657
l__unnamed_cfstring_.657:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.656
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.659:                             ; @.str.659
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.660
l__unnamed_cfstring_.660:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.659
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.657
	.quad	l__unnamed_cfstring_.660

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.661"
_OBJC_CLASSLIST_REFERENCES_$_.661:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.663:                             ; @.str.663
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.664
l__unnamed_cfstring_.664:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.663
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.665:              ; @OBJC_METH_VAR_NAME_.665
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.666
_OBJC_SELECTOR_REFERENCES_.666:
	.quad	l_OBJC_METH_VAR_NAME_.665

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.667:              ; @OBJC_METH_VAR_NAME_.667
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.668
_OBJC_SELECTOR_REFERENCES_.668:
	.quad	l_OBJC_METH_VAR_NAME_.667

	.section	__TEXT,__cstring,cstring_literals
l_.str.669:                             ; @.str.669
	.asciz	"object_getClass"

l_.str.670:                             ; @.str.670
	.asciz	"sched_yield"

l_.str.671:                             ; @.str.671
	.asciz	"hitTest:withEvent:"

l_.str.672:                             ; @.str.672
	.asciz	"pointInside:withEvent:"

l_.str.673:                             ; @.str.673
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.674:                             ; @.str.674
	.asciz	"class_replaceMethod"

l_.str.675:                             ; @.str.675
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.677:                             ; @.str.677
	.asciz	"[scriptcanvas] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.678
l__unnamed_cfstring_.678:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.677
	.quad	104                             ; 0x68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.679:              ; @OBJC_METH_VAR_NAME_.679
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.680
_OBJC_SELECTOR_REFERENCES_.680:
	.quad	l_OBJC_METH_VAR_NAME_.679

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.681:                             ; @.str.681
	.asciz	"class_getInstanceMethod"

l_.str.682:                             ; @.str.682
	.asciz	"method_getImplementation"

l_.str.683:                             ; @.str.683
	.asciz	"UIWindow"

l_.str.684:                             ; @.str.684
	.asciz	"class_getInstanceVariable"

l_.str.685:                             ; @.str.685
	.asciz	"_ignoresHitTest"

l_.str.687:                             ; @.str.687
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.688
l__unnamed_cfstring_.688:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.687
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.690:                             ; @.str.690
	.asciz	"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.691
l__unnamed_cfstring_.691:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.690
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.693:                             ; @.str.693
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.694
l__unnamed_cfstring_.694:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.693
	.quad	9                               ; 0x9

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.695
_OBJC_SELECTOR_REFERENCES_.695:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.697:                             ; @.str.697
	.asciz	"probe-exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.698
l__unnamed_cfstring_.698:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.697
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.700:                             ; @.str.700
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.701
l__unnamed_cfstring_.701:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.700
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.703:                             ; @.str.703
	.asciz	"%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.704
l__unnamed_cfstring_.704:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.703
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.705:                             ; @.str.705
	.asciz	"?"

l_.str.707:                             ; @.str.707
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.708
l__unnamed_cfstring_.708:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.707
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.710:                             ; @.str.710
	.asciz	"overlay window is missing"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.711
l__unnamed_cfstring_.711:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.710
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.713:                             ; @.str.713
	.asciz	"overlay bounds are empty"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.714
l__unnamed_cfstring_.714:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.713
	.quad	24                              ; 0x18

.zerofill __DATA,__bss,_gShmTotal,8,3   ; @gShmTotal
.zerofill __DATA,__bss,_gCanvasSeq,4,2  ; @gCanvasSeq
.zerofill __DATA,__bss,_gShmPath,200,0  ; @gShmPath
	.section	__TEXT,__cstring,cstring_literals
l_.str.715:                             ; @.str.715
	.asciz	"/private/var/tmp/jinsb_canvas_%d_%u.bin"

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gShmFD
_gShmFD:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.717:                             ; @.str.717
	.asciz	"canvas shared file open(%s) failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.718
l__unnamed_cfstring_.718:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.717
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.720:                             ; @.str.720
	.asciz	"canvas shared file ftruncate failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.721
l__unnamed_cfstring_.721:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.720
	.quad	44                              ; 0x2c

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gShmLocal
_gShmLocal:
	.quad	-1

	.section	__TEXT,__cstring,cstring_literals
l_.str.723:                             ; @.str.723
	.asciz	"canvas shared file mmap failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.724
l__unnamed_cfstring_.724:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.723
	.quad	39                              ; 0x27

	.section	__TEXT,__cstring,cstring_literals
l_.str.725:                             ; @.str.725
	.asciz	"open"

l_.str.727:                             ; @.str.727
	.asciz	"SpringBoard could not open canvas shared file %s (ret=%lld)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.728
l__unnamed_cfstring_.728:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.727
	.quad	59                              ; 0x3b

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gShmRemoteFD
_gShmRemoteFD:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.729:                             ; @.str.729
	.asciz	"mmap"

l_.str.731:                             ; @.str.731
	.asciz	"SpringBoard could not mmap canvas shared file (ret=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.732
l__unnamed_cfstring_.732:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.731
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.733:                             ; @.str.733
	.asciz	"CGColorSpaceCreateDeviceRGB"

l_.str.735:                             ; @.str.735
	.asciz	"SpringBoard CGColorSpaceCreateDeviceRGB failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.736
l__unnamed_cfstring_.736:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.735
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.738:                             ; @.str.738
	.asciz	"CGBitmapContextCreate failed for native canvas slot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.739
l__unnamed_cfstring_.739:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.738
	.quad	51                              ; 0x33

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.740"
_OBJC_CLASSLIST_REFERENCES_$_.740:
	.quad	_OBJC_CLASS_$_CALayer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.741:              ; @OBJC_METH_VAR_NAME_.741
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.742
_OBJC_SELECTOR_REFERENCES_.742:
	.quad	l_OBJC_METH_VAR_NAME_.741

	.section	__TEXT,__cstring,cstring_literals
l_.str.744:                             ; @.str.744
	.asciz	"SpringBoard CALayer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.745
l__unnamed_cfstring_.745:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.744
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.746:              ; @OBJC_METH_VAR_NAME_.746
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.747
_OBJC_SELECTOR_REFERENCES_.747:
	.quad	l_OBJC_METH_VAR_NAME_.746

	.section	__TEXT,__cstring,cstring_literals
l_.str.749:                             ; @.str.749
	.asciz	"resize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.750
l__unnamed_cfstring_.750:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.749
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.751:              ; @OBJC_METH_VAR_NAME_.751
	.asciz	"setContentsGravity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.752
_OBJC_SELECTOR_REFERENCES_.752:
	.quad	l_OBJC_METH_VAR_NAME_.751

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.753:              ; @OBJC_METH_VAR_NAME_.753
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.754
_OBJC_SELECTOR_REFERENCES_.754:
	.quad	l_OBJC_METH_VAR_NAME_.753

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.755:              ; @OBJC_METH_VAR_NAME_.755
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.756
_OBJC_SELECTOR_REFERENCES_.756:
	.quad	l_OBJC_METH_VAR_NAME_.755

	.section	__TEXT,__cstring,cstring_literals
l_.str.758:                             ; @.str.758
	.asciz	"native canvas layer has no remote object"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.759
l__unnamed_cfstring_.759:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.758
	.quad	40                              ; 0x28

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.760"
_OBJC_CLASSLIST_REFERENCES_$_.760:
	.quad	_OBJC_CLASS_$_NSNotificationCenter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.761:              ; @OBJC_METH_VAR_NAME_.761
	.asciz	"defaultCenter"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.762
_OBJC_SELECTOR_REFERENCES_.762:
	.quad	l_OBJC_METH_VAR_NAME_.761

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.763
_OBJC_SELECTOR_REFERENCES_.763:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.764:              ; @OBJC_METH_VAR_NAME_.764
	.asciz	"addObserver:selector:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.765
_OBJC_SELECTOR_REFERENCES_.765:
	.quad	l_OBJC_METH_VAR_NAME_.764

	.section	__TEXT,__cstring,cstring_literals
l_.str.767:                             ; @.str.767
	.asciz	"[scriptcanvas] UIScreenCapturedDidChangeNotification observer failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.768
l__unnamed_cfstring_.768:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.767
	.quad	72                              ; 0x48

.zerofill __DATA,__bss,_gSetupTime,8,3  ; @gSetupTime
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.769"
_OBJC_CLASSLIST_REFERENCES_$_.769:
	.quad	_OBJC_CLASS_$_CADisplayLink

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.770
_OBJC_SELECTOR_REFERENCES_.770:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.771:              ; @OBJC_METH_VAR_NAME_.771
	.asciz	"displayLinkWithTarget:selector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.772
_OBJC_SELECTOR_REFERENCES_.772:
	.quad	l_OBJC_METH_VAR_NAME_.771

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.773"
_OBJC_CLASSLIST_REFERENCES_$_.773:
	.quad	_OBJC_CLASS_$_NSRunLoop

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.774:              ; @OBJC_METH_VAR_NAME_.774
	.asciz	"mainRunLoop"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.775
_OBJC_SELECTOR_REFERENCES_.775:
	.quad	l_OBJC_METH_VAR_NAME_.774

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.776:              ; @OBJC_METH_VAR_NAME_.776
	.asciz	"addToRunLoop:forMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.777
_OBJC_SELECTOR_REFERENCES_.777:
	.quad	l_OBJC_METH_VAR_NAME_.776

	.section	__TEXT,__cstring,cstring_literals
l_.str.779:                             ; @.str.779
	.asciz	"[scriptcanvas] CADisplayLink setup failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.780
l__unnamed_cfstring_.780:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.779
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.782:                             ; @.str.782
	.asciz	"CADisplayLink creation/add failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.783
l__unnamed_cfstring_.783:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.782
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.785:                             ; @.str.785
	.asciz	"[scriptcanvas] native renderer ready: mode=native layer=0x%llx bounds=%.0fx%.0f buffer=%dx%d slots=%d stride=%d shared=%@ driver=%@ deviceMax=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.786
l__unnamed_cfstring_.786:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.785
	.quad	144                             ; 0x90

	.section	__TEXT,__cstring,cstring_literals
l_.str.788:                             ; @.str.788
	.asciz	"native canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.789
l__unnamed_cfstring_.789:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.788
	.quad	33                              ; 0x21

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.790:              ; @OBJC_METH_VAR_NAME_.790
	.asciz	"invalidate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.791
_OBJC_SELECTOR_REFERENCES_.791:
	.quad	l_OBJC_METH_VAR_NAME_.790

	.section	__TEXT,__cstring,cstring_literals
l_.str.793:                             ; @.str.793
	.asciz	"[scriptcanvas] display driver: fallback 60 Hz timer (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.794
l__unnamed_cfstring_.794:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.793
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.796:                             ; @.str.796
	.asciz	"CADisplayLink unavailable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.797
l__unnamed_cfstring_.797:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.796
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.798:                             ; @.str.798
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.798
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___sc_start_fallback_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.799:              ; @OBJC_METH_VAR_NAME_.799
	.asciz	"removeObserver:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.800
_OBJC_SELECTOR_REFERENCES_.800:
	.quad	l_OBJC_METH_VAR_NAME_.799

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.801:              ; @OBJC_METH_VAR_NAME_.801
	.asciz	"removeFromSuperlayer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.802
_OBJC_SELECTOR_REFERENCES_.802:
	.quad	l_OBJC_METH_VAR_NAME_.801

	.section	__TEXT,__cstring,cstring_literals
l_.str.803:                             ; @.str.803
	.asciz	"munmap"

l_.str.804:                             ; @.str.804
	.asciz	"close"

l_.str.805:                             ; @.str.805
	.asciz	"CGColorSpaceRelease"

l_.str.807:                             ; @.str.807
	.asciz	"no display link"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.808
l__unnamed_cfstring_.808:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.807
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.810:                             ; @.str.810
	.asciz	"CADisplayLink produced no ticks within 1.2 s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.811
l__unnamed_cfstring_.811:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.810
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.813:                             ; @.str.813
	.asciz	"CADisplayLink stopped ticking"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.814
l__unnamed_cfstring_.814:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.813
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.816:                             ; @.str.816
	.asciz	"rdy=1;fps=%.1f;dfps=%.1f;tfps=%.0f;draw=%.2f;ops=%d;rot=%d;vw=%.0f;vh=%.0f;dpr=%.2f;vvo=%.0f,%.0f;vvh=%.0f;mode=native;driver=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.817
l__unnamed_cfstring_.817:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.816
	.quad	128                             ; 0x80

	.section	__TEXT,__cstring,cstring_literals
l_.str.819:                             ; @.str.819
	.asciz	"displaylink"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.820
l__unnamed_cfstring_.820:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.819
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.821"
_OBJC_CLASSLIST_REFERENCES_$_.821:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.822:              ; @OBJC_METH_VAR_NAME_.822
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.823
_OBJC_SELECTOR_REFERENCES_.823:
	.quad	l_OBJC_METH_VAR_NAME_.822

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.824:              ; @OBJC_METH_VAR_NAME_.824
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.825
_OBJC_SELECTOR_REFERENCES_.825:
	.quad	l_OBJC_METH_VAR_NAME_.824

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.826:              ; @OBJC_METH_VAR_NAME_.826
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.827
_OBJC_SELECTOR_REFERENCES_.827:
	.quad	l_OBJC_METH_VAR_NAME_.826

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.828:              ; @OBJC_METH_VAR_NAME_.828
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.829
_OBJC_SELECTOR_REFERENCES_.829:
	.quad	l_OBJC_METH_VAR_NAME_.828

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.830:              ; @OBJC_METH_VAR_NAME_.830
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.831
_OBJC_SELECTOR_REFERENCES_.831:
	.quad	l_OBJC_METH_VAR_NAME_.830

	.section	__TEXT,__cstring,cstring_literals
l_.str.833:                             ; @.str.833
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.834
l__unnamed_cfstring_.834:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.833
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.835:              ; @OBJC_METH_VAR_NAME_.835
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.836
_OBJC_SELECTOR_REFERENCES_.836:
	.quad	l_OBJC_METH_VAR_NAME_.835

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.838:                             ; @.str.838
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.839
l__unnamed_cfstring_.839:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.838
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.841:                             ; @.str.841
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.842
l__unnamed_cfstring_.842:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.841
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.844:                             ; @.str.844
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.845
l__unnamed_cfstring_.845:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.844
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.847:                             ; @.str.847
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.848
l__unnamed_cfstring_.848:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.847
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.850:                             ; @.str.850
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.851
l__unnamed_cfstring_.851:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.850
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.852:              ; @OBJC_METH_VAR_NAME_.852
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.853
_OBJC_SELECTOR_REFERENCES_.853:
	.quad	l_OBJC_METH_VAR_NAME_.852

	.section	__TEXT,__cstring,cstring_literals
l_.str.855:                             ; @.str.855
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.856
l__unnamed_cfstring_.856:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.855
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.858:                             ; @.str.858
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.859
l__unnamed_cfstring_.859:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.858
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.861:                             ; @.str.861
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.862
l__unnamed_cfstring_.862:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.861
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.864:                             ; @.str.864
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.865
l__unnamed_cfstring_.865:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.864
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.867:                             ; @.str.867
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.868
l__unnamed_cfstring_.868:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.867
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.870:                             ; @.str.870
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.871
l__unnamed_cfstring_.871:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.870
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.873:                             ; @.str.873
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.874
l__unnamed_cfstring_.874:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.873
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.876:                             ; @.str.876
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.877
l__unnamed_cfstring_.877:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.876
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.879:                             ; @.str.879
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.880
l__unnamed_cfstring_.880:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.879
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.882:                             ; @.str.882
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.883
l__unnamed_cfstring_.883:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.882
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.885:                             ; @.str.885
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.886
l__unnamed_cfstring_.886:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.885
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.887:              ; @OBJC_METH_VAR_NAME_.887
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.888
_OBJC_SELECTOR_REFERENCES_.888:
	.quad	l_OBJC_METH_VAR_NAME_.887

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.889:              ; @OBJC_METH_VAR_NAME_.889
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.890
_OBJC_SELECTOR_REFERENCES_.890:
	.quad	l_OBJC_METH_VAR_NAME_.889

	.section	__TEXT,__cstring,cstring_literals
l_.str.892:                             ; @.str.892
	.asciz	"webviewId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.893
l__unnamed_cfstring_.893:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.892
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.895:                             ; @.str.895
	.asciz	"0x0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.896
l__unnamed_cfstring_.896:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.895
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.898:                             ; @.str.898
	.asciz	"layerId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.899
l__unnamed_cfstring_.899:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.898
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.901:                             ; @.str.901
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.902
l__unnamed_cfstring_.902:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.901
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.904:                             ; @.str.904
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.905
l__unnamed_cfstring_.905:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.904
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.839
	.quad	l__unnamed_cfstring_.842
	.quad	l__unnamed_cfstring_.845
	.quad	l__unnamed_cfstring_.848
	.quad	l__unnamed_cfstring_.851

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
