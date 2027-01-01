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
	.quad	0x408f400000000000              ; double 1000
lCPI5_5:
	.quad	0x400921fb54442d18              ; double 3.1415926535897931
lCPI5_6:
	.quad	0xbff921fb54442d18              ; double -1.5707963267948966
lCPI5_7:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI5_8:
	.quad	0x3fd3333333333333              ; double 0.29999999999999999
lCPI5_9:
	.quad	0x3fc47ae147ae147b              ; double 0.16
lCPI5_10:
	.quad	0x3fb999999999999a              ; double 0.10000000000000001
lCPI5_11:
	.quad	0x407f400000000000              ; double 500
lCPI5_12:
	.quad	0x4082c00000000000              ; double 600
lCPI5_13:
	.quad	0x3fcc28f5c28f5c29              ; double 0.22
lCPI5_14:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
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
	sub	sp, sp, #1328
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
	str	d8, [sp, #264]                  ; 8-byte Folded Spill
	cbz	x19, LBB5_14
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh10:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Lloh11:
	adrp	x2, l__unnamed_cfstring_.271@PAGE
Lloh12:
	add	x2, x2, l__unnamed_cfstring_.271@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.145@PAGE
Lloh14:
	add	x2, x2, l__unnamed_cfstring_.145@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.101@PAGE
Lloh20:
	add	x2, x2, l__unnamed_cfstring_.101@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh21:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGE
Lloh22:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	tbz	w8, #0, LBB5_12
; %bb.11:
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh24:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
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
	b	LBB5_15
LBB5_13:
Lloh25:
	adrp	x0, _gRenderLock@PAGE
Lloh26:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	mov	x27, #0                         ; =0x0
	b	LBB5_420
LBB5_14:
	mov	w21, #0                         ; =0x0
	movi.2d	v8, #0000000000000000
LBB5_15:
	mov	x27, #0                         ; =0x0
	ldr	x19, [x25, _gActiveScene@PAGEOFF]
	cbz	x19, LBB5_23
; %bb.16:
	ldrb	w8, [x23, _gNeedsDraw@PAGEOFF]
	cbz	w8, LBB5_23
; %bb.17:
	adrp	x8, _gHiddenForRecording@PAGE
	ldrb	w8, [x8, _gHiddenForRecording@PAGEOFF]
	tbnz	w8, #0, LBB5_23
; %bb.18:
	ldr	d0, [x24, _gTargetFps@PAGEOFF]
	fcmp	d0, #0.0
	b.le	LBB5_21
; %bb.19:
Lloh27:
	adrp	x8, _gLastDrawTime@PAGE
Lloh28:
	ldr	d1, [x8, _gLastDrawTime@PAGEOFF]
	fcmp	d1, #0.0
	b.le	LBB5_21
; %bb.20:
	ldr	d2, [sp, #264]                  ; 8-byte Folded Reload
	fsub	d1, d2, d1
	fmov	d2, #1.00000000
	fdiv	d0, d2, d0
Lloh29:
	adrp	x8, lCPI5_2@PAGE
Lloh30:
	ldr	d2, [x8, lCPI5_2@PAGEOFF]
	fadd	d0, d0, d2
	fcmp	d1, d0
	b.mi	LBB5_22
LBB5_21:
	mov	x0, x19
	bl	_objc_retain
	strb	wzr, [x23, _gNeedsDraw@PAGEOFF]
	mov	x27, x19
	b	LBB5_23
LBB5_22:
	mov	x27, #0                         ; =0x0
LBB5_23:
	adrp	x8, _gFpsWindowStart@PAGE
	ldr	d0, [x8, _gFpsWindowStart@PAGEOFF]
	ldr	d1, [sp, #264]                  ; 8-byte Folded Reload
	fsub	d0, d1, d0
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.lt	LBB5_29
; %bb.24:
Lloh31:
	adrp	x9, lCPI5_3@PAGE
Lloh32:
	ldr	d1, [x9, lCPI5_3@PAGEOFF]
	fcmp	d0, d1
	adrp	x10, _gTickAcc@PAGE
Lloh33:
	adrp	x9, _gFpsWindowDraws@PAGE
	adrp	x11, _gTickCnt@PAGE
	b.le	LBB5_28
; %bb.25:
	ldr	d2, [x10, _gTickAcc@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcmp	d2, #0.0
	b.le	LBB5_27
; %bb.26:
	ldr	w12, [x11, _gTickCnt@PAGEOFF]
	scvtf	d1, w12
	fdiv	d1, d1, d2
LBB5_27:
	adrp	x12, _gFps@PAGE
	str	d1, [x12, _gFps@PAGEOFF]
	ldr	w12, [x9, _gFpsWindowDraws@PAGEOFF]
	scvtf	d1, w12
	fdiv	d0, d1, d0
	adrp	x12, _gDrawFps@PAGE
	str	d0, [x12, _gDrawFps@PAGEOFF]
LBB5_28:
	str	xzr, [x10, _gTickAcc@PAGEOFF]
	str	wzr, [x11, _gTickCnt@PAGEOFF]
	str	wzr, [x9, _gFpsWindowDraws@PAGEOFF]
	ldr	d9, [sp, #264]                  ; 8-byte Folded Reload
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
LBB5_29:
Lloh34:
	adrp	x0, _gRenderLock@PAGE
Lloh35:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	ldrb	w8, [x22, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB5_420
; %bb.30:
	cbz	w21, LBB5_32
; %bb.31:
	mov.16b	v0, v8
	mov	w0, #0                          ; =0x0
	bl	_sc_update_display_link_rate
LBB5_32:
	cbz	x27, LBB5_420
; %bb.33:
	bl	_CACurrentMediaTime
	str	d0, [sp, #120]                  ; 8-byte Folded Spill
Lloh36:
	adrp	x0, _gExecLock@PAGE
Lloh37:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_trylock
	cbz	w0, LBB5_35
; %bb.34:
	mov	w19, #0                         ; =0x0
	b	LBB5_416
LBB5_35:
	ldrb	w8, [x22, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB5_41
; %bb.36:
	mov	x0, x27
	bl	_objc_retain
	mov	w19, #0                         ; =0x0
	ldrb	w8, [x22, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB5_414
; %bb.37:
Lloh38:
	adrp	x8, _gSlotCtx@PAGE
Lloh39:
	ldr	x8, [x8, _gSlotCtx@PAGEOFF]
	cbz	x8, LBB5_414
; %bb.38:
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
	sub	w23, w8, w9
Lloh42:
	adrp	x8, _gSlotCtx@PAGE
Lloh43:
	add	x8, x8, _gSlotCtx@PAGEOFF
	ldr	x24, [x8, w23, uxtw #3]
	cbz	x24, LBB5_42
; %bb.39:
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh45:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Lloh46:
	adrp	x2, l__unnamed_cfstring_.145@PAGE
Lloh47:
	add	x2, x2, l__unnamed_cfstring_.145@PAGEOFF
	mov	x0, x27
	mov	x1, x25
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
	adrp	x2, l__unnamed_cfstring_.101@PAGE
Lloh49:
	add	x2, x2, l__unnamed_cfstring_.101@PAGEOFF
	mov	x0, x27
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh50:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGE
Lloh51:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB5_43
; %bb.40:
Lloh52:
	adrp	x2, l__unnamed_cfstring_.101@PAGE
Lloh53:
	add	x2, x2, l__unnamed_cfstring_.101@PAGEOFF
	mov	x0, x27
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	b	LBB5_44
LBB5_41:
	mov	w19, #0                         ; =0x0
	b	LBB5_415
LBB5_42:
	mov	w19, #0                         ; =0x0
	b	LBB5_414
LBB5_43:
Lloh54:
	adrp	x22, ___NSArray0__struct@GOTPAGE
Lloh55:
	ldr	x22, [x22, ___NSArray0__struct@GOTPAGEOFF]
LBB5_44:
	mov	x0, x19
	bl	_objc_release
Lloh56:
	adrp	x8, _gViewW@PAGE
Lloh57:
	ldr	d8, [x8, _gViewW@PAGEOFF]
	fmov	d0, #1.00000000
	fcmp	d8, d0
	adrp	x21, _gRenderScale@PAGE
	adrp	x9, _gBufW@PAGE
	b.gt	LBB5_46
; %bb.45:
	ldr	w8, [x9, _gBufW@PAGEOFF]
	scvtf	d1, w8
	ldr	d2, [x21, _gRenderScale@PAGEOFF]
	fdiv	d8, d1, d2
LBB5_46:
Lloh58:
	adrp	x8, _gViewH@PAGE
Lloh59:
	ldr	d9, [x8, _gViewH@PAGEOFF]
	fcmp	d9, d0
	adrp	x10, _gBufH@PAGE
	b.gt	LBB5_48
; %bb.47:
	ldr	w8, [x10, _gBufH@PAGEOFF]
	scvtf	d0, w8
	ldr	d1, [x21, _gRenderScale@PAGEOFF]
	fdiv	d9, d0, d1
LBB5_48:
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.hi	LBB5_50
; %bb.49:
	ldr	w8, [x9, _gBufW@PAGEOFF]
	scvtf	d1, w8
	ldr	d2, [x21, _gRenderScale@PAGEOFF]
	fdiv	d8, d1, d2
LBB5_50:
	fcmp	d9, d0
	b.hi	LBB5_52
; %bb.51:
	ldr	w8, [x10, _gBufH@PAGEOFF]
	scvtf	d0, w8
	ldr	d1, [x21, _gRenderScale@PAGEOFF]
	fdiv	d9, d0, d1
LBB5_52:
Lloh60:
	adrp	x8, _gShmLocal@PAGE
Lloh61:
	ldr	x8, [x8, _gShmLocal@PAGEOFF]
	adrp	x26, _gSlotSize@PAGE
	ldr	x9, [x26, _gSlotSize@PAGEOFF]
	mul	x9, x9, x23
	add	x19, x8, x9
	bl	_CACurrentMediaTime
	mov.16b	v10, v0
	ldr	x1, [x26, _gSlotSize@PAGEOFF]
	mov	x0, x19
	bl	_bzero
	bl	_CACurrentMediaTime
	str	d0, [sp, #80]                   ; 8-byte Folded Spill
	fsub	d0, d0, d10
Lloh62:
	adrp	x8, lCPI5_4@PAGE
Lloh63:
	ldr	d1, [x8, lCPI5_4@PAGEOFF]
	str	d1, [sp, #88]                   ; 8-byte Folded Spill
	fmul	d0, d0, d1
Lloh64:
	adrp	x8, _gLastClearMs@PAGE
	str	d0, [x8, _gLastClearMs@PAGEOFF]
	mov	x0, x24
	bl	_CGContextSaveGState
	mov	x0, x24
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetShouldAntialias
	mov	x0, x24
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetAllowsAntialiasing
	mov	x0, x24
	mov	w1, #0                          ; =0x0
	bl	_CGContextSetLineCap
	mov	x0, x24
	mov	w1, #0                          ; =0x0
	bl	_CGContextSetLineJoin
	movi.2d	v0, #0000000000000000
	mov	x0, x24
	mov.16b	v1, v9
	bl	_CGContextTranslateCTM
	ldr	d0, [x21, _gRenderScale@PAGEOFF]
	fneg	d1, d0
	mov	x0, x24
	bl	_CGContextScaleCTM
	cmp	w20, #270
	b.eq	LBB5_57
; %bb.53:
	cmp	w20, #180
	b.eq	LBB5_56
; %bb.54:
	cmp	w20, #90
	b.ne	LBB5_59
; %bb.55:
	movi.2d	v1, #0000000000000000
	mov	x0, x24
	mov.16b	v0, v8
	bl	_CGContextTranslateCTM
Lloh65:
	adrp	x8, lCPI5_7@PAGE
Lloh66:
	ldr	d0, [x8, lCPI5_7@PAGEOFF]
	b	LBB5_58
LBB5_56:
	mov	x0, x24
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_CGContextTranslateCTM
Lloh67:
	adrp	x8, lCPI5_5@PAGE
Lloh68:
	ldr	d0, [x8, lCPI5_5@PAGEOFF]
	b	LBB5_58
LBB5_57:
	movi.2d	v0, #0000000000000000
	mov	x0, x24
	mov.16b	v1, v9
	bl	_CGContextTranslateCTM
Lloh69:
	adrp	x8, lCPI5_6@PAGE
Lloh70:
	ldr	d0, [x8, lCPI5_6@PAGEOFF]
LBB5_58:
	mov	x0, x24
	bl	_CGContextRotateCTM
LBB5_59:
	str	x23, [sp, #96]                  ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	mov	x0, x22
	bl	_objc_retain
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.729@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.729@PAGEOFF]
Ltmp0:
	add	x2, sp, #384
	add	x3, sp, #512
	mov	x0, x22
	str	x1, [sp, #112]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1:
; %bb.60:
	mov	x23, x0
	cbz	x0, LBB5_391
; %bb.61:
Lloh73:
	adrp	x8, _kCTFontAttributeName@GOTPAGE
Lloh74:
	ldr	x8, [x8, _kCTFontAttributeName@GOTPAGEOFF]
Lloh75:
	adrp	x9, _kCTForegroundColorAttributeName@GOTPAGE
Lloh76:
	ldr	x9, [x9, _kCTForegroundColorAttributeName@GOTPAGEOFF]
Lloh77:
	adrp	x10, _kCTStrokeWidthAttributeName@GOTPAGE
Lloh78:
	ldr	x10, [x10, _kCTStrokeWidthAttributeName@GOTPAGEOFF]
	ldr	x11, [sp, #400]
	ldr	x26, [x11]
Lloh79:
	adrp	x28, l__unnamed_cfstring_.736@PAGE
Lloh80:
	add	x28, x28, l__unnamed_cfstring_.736@PAGEOFF
Lloh81:
	ldr	x11, [x8]
Lloh82:
	ldr	x8, [x9]
	stp	x8, x11, [sp, #248]             ; 16-byte Folded Spill
Lloh83:
	ldr	x8, [x10]
	str	x8, [sp, #128]                  ; 8-byte Folded Spill
Lloh84:
	adrp	x8, lCPI5_11@PAGE
Lloh85:
	ldr	d0, [x8, lCPI5_11@PAGEOFF]
	str	d0, [sp, #152]                  ; 8-byte Folded Spill
Lloh86:
	adrp	x8, lCPI5_12@PAGE
Lloh87:
	ldr	d0, [x8, lCPI5_12@PAGEOFF]
	str	d0, [sp, #224]                  ; 8-byte Folded Spill
Lloh88:
	adrp	x8, lCPI5_13@PAGE
Lloh89:
	ldr	d0, [x8, lCPI5_13@PAGEOFF]
	str	d0, [sp, #144]                  ; 8-byte Folded Spill
Lloh90:
	adrp	x8, lCPI5_14@PAGE
Lloh91:
	ldr	d0, [x8, lCPI5_14@PAGEOFF]
	str	d0, [sp, #288]                  ; 8-byte Folded Spill
Lloh92:
	adrp	x8, lCPI5_10@PAGE
Lloh93:
	ldr	d0, [x8, lCPI5_10@PAGEOFF]
	str	d0, [sp, #104]                  ; 8-byte Folded Spill
	stp	x22, x27, [sp, #176]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #160]            ; 16-byte Folded Spill
LBB5_62:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_63 Depth 2
                                        ;       Child Loop BB5_323 Depth 3
                                        ;       Child Loop BB5_198 Depth 3
                                        ;         Child Loop BB5_200 Depth 4
                                        ;         Child Loop BB5_204 Depth 4
	str	xzr, [sp, #368]                 ; 8-byte Folded Spill
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh95:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	str	x8, [sp, #328]                  ; 8-byte Folded Spill
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.773@PAGE
Lloh97:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.773@PAGEOFF]
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh99:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	str	x8, [sp, #240]                  ; 8-byte Folded Spill
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.768@PAGE
Lloh101:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.768@PAGEOFF]
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.808@PAGE
Lloh103:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.808@PAGEOFF]
	str	x8, [sp, #136]                  ; 8-byte Folded Spill
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh105:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	stp	x23, x8, [sp, #208]             ; 16-byte Folded Spill
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.564@PAGE
Lloh107:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.564@PAGEOFF]
	stp	x9, x8, [sp, #192]              ; 16-byte Folded Spill
LBB5_63:                                ;   Parent Loop BB5_62 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB5_323 Depth 3
                                        ;       Child Loop BB5_198 Depth 3
                                        ;         Child Loop BB5_200 Depth 4
                                        ;         Child Loop BB5_204 Depth 4
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB5_65
; %bb.64:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp2:
	mov	x0, x22
	bl	_objc_enumerationMutation
Ltmp3:
LBB5_65:                                ;   in Loop: Header=BB5_63 Depth=2
	ldr	x8, [sp, #392]
	ldr	x9, [sp, #368]                  ; 8-byte Folded Reload
	ldr	x0, [x8, x9, lsl #3]
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh108:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh109:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp4:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp5:
; %bb.66:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp6:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp7:
; %bb.67:                               ;   in Loop: Header=BB5_63 Depth=2
	tbz	w0, #0, LBB5_274
; %bb.68:                               ;   in Loop: Header=BB5_63 Depth=2
	ldr	x19, [sp, #376]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Ltmp8:
	mov	x0, x19
	mov	x1, x25
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp9:
; %bb.69:                               ;   in Loop: Header=BB5_63 Depth=2
Lloh110:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh111:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp10:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp11:
; %bb.70:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp12:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp13:
; %bb.71:                               ;   in Loop: Header=BB5_63 Depth=2
	tbz	w0, #0, LBB5_272
; %bb.72:                               ;   in Loop: Header=BB5_63 Depth=2
	ldr	x19, [sp, #336]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Ltmp14:
	mov	x0, x19
	ldr	x1, [sp, #328]                  ; 8-byte Folded Reload
Lloh112:
	adrp	x2, l__unnamed_cfstring_.739@PAGE
Lloh113:
	add	x2, x2, l__unnamed_cfstring_.739@PAGEOFF
	bl	_objc_msgSend
Ltmp15:
; %bb.73:                               ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_81
; %bb.74:                               ;   in Loop: Header=BB5_63 Depth=2
	ldr	x19, [sp, #376]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Ltmp315:
	mov	x0, x19
	mov	x1, x25
Lloh114:
	adrp	x2, l__unnamed_cfstring_.806@PAGE
Lloh115:
	add	x2, x2, l__unnamed_cfstring_.806@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp316:
; %bb.75:                               ;   in Loop: Header=BB5_63 Depth=2
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	cbz	x8, LBB5_117
; %bb.76:                               ;   in Loop: Header=BB5_63 Depth=2
Lloh116:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh117:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp317:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp318:
; %bb.77:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp319:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp320:
; %bb.78:                               ;   in Loop: Header=BB5_63 Depth=2
	ldr	x19, [sp, #312]                 ; 8-byte Folded Reload
	tbnz	w0, #0, LBB5_118
; %bb.79:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp321:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp322:
; %bb.80:                               ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
	b	LBB5_119
LBB5_81:                                ;   in Loop: Header=BB5_63 Depth=2
Ltmp16:
	ldp	x1, x0, [sp, #328]              ; 16-byte Folded Reload
Lloh118:
	adrp	x2, l__unnamed_cfstring_.742@PAGE
Lloh119:
	add	x2, x2, l__unnamed_cfstring_.742@PAGEOFF
	bl	_objc_msgSend
Ltmp17:
; %bb.82:                               ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_108
; %bb.83:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp265:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh120:
	adrp	x2, l__unnamed_cfstring_.745@PAGE
Lloh121:
	add	x2, x2, l__unnamed_cfstring_.745@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp266:
; %bb.84:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp267:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp268:
; %bb.85:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp269:
	mov.16b	v8, v0
	mov	x0, x19
	bl	_objc_release
Ltmp270:
; %bb.86:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp271:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh122:
	adrp	x2, l__unnamed_cfstring_.748@PAGE
Lloh123:
	add	x2, x2, l__unnamed_cfstring_.748@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp272:
; %bb.87:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp273:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp274:
; %bb.88:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp275:
	mov.16b	v11, v0
	mov	x0, x19
	bl	_objc_release
Ltmp276:
; %bb.89:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp277:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh124:
	adrp	x2, l__unnamed_cfstring_.751@PAGE
Lloh125:
	add	x2, x2, l__unnamed_cfstring_.751@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp278:
; %bb.90:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp279:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp280:
; %bb.91:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp281:
	mov	x0, x19
	bl	_objc_release
Ltmp282:
; %bb.92:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp283:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh126:
	adrp	x2, l__unnamed_cfstring_.754@PAGE
Lloh127:
	add	x2, x2, l__unnamed_cfstring_.754@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp284:
; %bb.93:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp285:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp286:
; %bb.94:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp287:
	mov.16b	v9, v0
	mov	x0, x19
	bl	_objc_release
Ltmp288:
; %bb.95:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp289:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh128:
	adrp	x2, l__unnamed_cfstring_.757@PAGE
Lloh129:
	add	x2, x2, l__unnamed_cfstring_.757@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp290:
; %bb.96:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp291:
	mov	x19, x0
	bl	_sc_parse_color
Ltmp292:
; %bb.97:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp293:
	mov.16b	v12, v0
	mov.16b	v13, v1
	mov.16b	v14, v2
	mov.16b	v15, v3
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh130:
	adrp	x2, l__unnamed_cfstring_.760@PAGE
Lloh131:
	add	x2, x2, l__unnamed_cfstring_.760@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp294:
; %bb.98:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp295:
	mov	x20, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp296:
; %bb.99:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp297:
	mov.16b	v10, v0
	mov	x0, x24
	mov.16b	v0, v12
	mov.16b	v1, v13
	mov.16b	v2, v14
	mov.16b	v3, v15
	bl	_CGContextSetRGBStrokeColor
Ltmp298:
; %bb.100:                              ;   in Loop: Header=BB5_63 Depth=2
	fcmp	d10, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d10, d0, gt
Ltmp299:
	mov	x0, x24
	bl	_CGContextSetLineWidth
Ltmp300:
; %bb.101:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp301:
	mov	x0, x20
	bl	_objc_release
Ltmp302:
; %bb.102:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp303:
	mov	x0, x19
	bl	_objc_release
Ltmp304:
; %bb.103:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp305:
	mov	x0, x24
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_sc_apply_dash
Ltmp306:
; %bb.104:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp307:
	mov	x0, x24
	mov.16b	v0, v8
	mov.16b	v1, v11
	bl	_CGContextMoveToPoint
Ltmp308:
LBB5_105:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp309:
	mov	x0, x24
	ldr	d0, [sp, #360]                  ; 8-byte Folded Reload
	mov.16b	v1, v9
	bl	_CGContextAddLineToPoint
Ltmp310:
LBB5_106:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp311:
	mov	x0, x24
	bl	_CGContextStrokePath
Ltmp312:
LBB5_107:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp313:
	movi.2d	v0, #0000000000000000
	mov	x0, x24
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	bl	_CGContextSetLineDash
Ltmp314:
	b	LBB5_271
LBB5_108:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp18:
	ldp	x1, x0, [sp, #328]              ; 16-byte Folded Reload
Lloh132:
	adrp	x2, l__unnamed_cfstring_.763@PAGE
Lloh133:
	add	x2, x2, l__unnamed_cfstring_.763@PAGEOFF
	bl	_objc_msgSend
Ltmp19:
; %bb.109:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_146
; %bb.110:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp196:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh134:
	adrp	x2, l__unnamed_cfstring_.766@PAGE
Lloh135:
	add	x2, x2, l__unnamed_cfstring_.766@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp197:
; %bb.111:                              ;   in Loop: Header=BB5_63 Depth=2
Lloh136:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGE
Lloh137:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGEOFF]
Ltmp198:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp199:
; %bb.112:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp200:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp201:
; %bb.113:                              ;   in Loop: Header=BB5_63 Depth=2
	tbz	w0, #0, LBB5_116
; %bb.114:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp202:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp203:
; %bb.115:                              ;   in Loop: Header=BB5_63 Depth=2
	cmp	x0, #4
	b.hs	LBB5_311
LBB5_116:                               ;   in Loop: Header=BB5_63 Depth=2
	ldr	x19, [sp, #312]                 ; 8-byte Folded Reload
	b	LBB5_270
LBB5_117:                               ;   in Loop: Header=BB5_63 Depth=2
Lloh138:
	adrp	x19, l__unnamed_cfstring_.57@PAGE
Lloh139:
	add	x19, x19, l__unnamed_cfstring_.57@PAGEOFF
LBB5_118:                               ;   in Loop: Header=BB5_63 Depth=2
	mov	x0, x19
	bl	_objc_retain
LBB5_119:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp323:
	str	x19, [sp, #280]                 ; 8-byte Folded Spill
	mov	x0, x19
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp324:
; %bb.120:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	x0, LBB5_267
; %bb.121:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp325:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh140:
	adrp	x2, l__unnamed_cfstring_.811@PAGE
Lloh141:
	add	x2, x2, l__unnamed_cfstring_.811@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp326:
; %bb.122:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp327:
	mov	x19, x0
	fmov	d0, #11.00000000
	bl	_sc_num
Ltmp328:
; %bb.123:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp329:
	mov.16b	v8, v0
	mov	x0, x19
	bl	_objc_release
Ltmp330:
; %bb.124:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x8, #4643211215818981376        ; =0x4070000000000000
	fmov	d0, x8
	fcmp	d8, d0
	fmov	d0, #1.00000000
	fccmp	d8, d0, #8, ls
	fmov	d0, #11.00000000
	fcsel	d13, d8, d0, ge
Ltmp331:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh142:
	adrp	x2, l__unnamed_cfstring_.814@PAGE
Lloh143:
	add	x2, x2, l__unnamed_cfstring_.814@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp332:
; %bb.125:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp333:
	mov	x19, x0
	ldr	d0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_sc_num
Ltmp334:
; %bb.126:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp335:
	mov.16b	v10, v0
	mov	x0, x19
	bl	_objc_release
Ltmp336:
; %bb.127:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp337:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh144:
	adrp	x2, l__unnamed_cfstring_.817@PAGE
Lloh145:
	add	x2, x2, l__unnamed_cfstring_.817@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp338:
; %bb.128:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh146:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
Lloh147:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp339:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp340:
; %bb.129:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp341:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp342:
; %bb.130:                              ;   in Loop: Header=BB5_63 Depth=2
	tbz	w0, #0, LBB5_135
; %bb.131:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp343:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh148:
	adrp	x2, l__unnamed_cfstring_.817@PAGE
Lloh149:
	add	x2, x2, l__unnamed_cfstring_.817@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp344:
; %bb.132:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp345:
	mov	x20, x0
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp346:
; %bb.133:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp347:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
Ltmp348:
; %bb.134:                              ;   in Loop: Header=BB5_63 Depth=2
	eor	w22, w21, #0x1
	b	LBB5_136
LBB5_135:                               ;   in Loop: Header=BB5_63 Depth=2
	mov	w22, #1                         ; =0x1
LBB5_136:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp349:
	mov	x0, x19
	bl	_objc_release
Ltmp350:
; %bb.137:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp351:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh150:
	adrp	x2, l__unnamed_cfstring_.820@PAGE
Lloh151:
	add	x2, x2, l__unnamed_cfstring_.820@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp352:
; %bb.138:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
	cbz	x0, LBB5_173
; %bb.139:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp353:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh152:
	adrp	x2, l__unnamed_cfstring_.820@PAGE
Lloh153:
	add	x2, x2, l__unnamed_cfstring_.820@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp354:
; %bb.140:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x20, x0
Lloh154:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
Lloh155:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp355:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp356:
; %bb.141:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp357:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp358:
; %bb.142:                              ;   in Loop: Header=BB5_63 Depth=2
	tbz	w0, #0, LBB5_174
; %bb.143:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp359:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh156:
	adrp	x2, l__unnamed_cfstring_.820@PAGE
Lloh157:
	add	x2, x2, l__unnamed_cfstring_.820@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp360:
; %bb.144:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp361:
	mov	x21, x0
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	str	w0, [sp, #360]                  ; 4-byte Folded Spill
Ltmp362:
; %bb.145:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp363:
	mov	x0, x21
	bl	_objc_release
Ltmp364:
	b	LBB5_175
LBB5_146:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp20:
	ldp	x1, x0, [sp, #328]              ; 16-byte Folded Reload
Lloh158:
	adrp	x2, l__unnamed_cfstring_.776@PAGE
Lloh159:
	add	x2, x2, l__unnamed_cfstring_.776@PAGEOFF
	bl	_objc_msgSend
Ltmp21:
; %bb.147:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_276
; %bb.148:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp134:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh160:
	adrp	x2, l__unnamed_cfstring_.779@PAGE
Lloh161:
	add	x2, x2, l__unnamed_cfstring_.779@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp135:
; %bb.149:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp136:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp137:
; %bb.150:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp138:
	mov.16b	v8, v0
	mov	x0, x19
	bl	_objc_release
Ltmp139:
; %bb.151:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp140:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh162:
	adrp	x2, l__unnamed_cfstring_.782@PAGE
Lloh163:
	add	x2, x2, l__unnamed_cfstring_.782@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp141:
; %bb.152:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp142:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp143:
; %bb.153:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp144:
	mov.16b	v13, v0
	mov	x0, x19
	bl	_objc_release
Ltmp145:
; %bb.154:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp146:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh164:
	adrp	x2, l__unnamed_cfstring_.785@PAGE
Lloh165:
	add	x2, x2, l__unnamed_cfstring_.785@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp147:
; %bb.155:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp148:
	mov	x19, x0
	ldr	d0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_sc_num
Ltmp149:
; %bb.156:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp150:
	mov.16b	v9, v0
	mov	x0, x19
	bl	_objc_release
Ltmp151:
; %bb.157:                              ;   in Loop: Header=BB5_63 Depth=2
	ldr	d0, [sp, #104]                  ; 8-byte Folded Reload
	fcmp	d9, d0
	fcsel	d14, d0, d9, mi
Ltmp152:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh166:
	adrp	x2, l__unnamed_cfstring_.757@PAGE
Lloh167:
	add	x2, x2, l__unnamed_cfstring_.757@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp153:
; %bb.158:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp154:
	mov	x19, x0
	bl	_sc_parse_color
Ltmp155:
; %bb.159:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp156:
	mov.16b	v12, v0
	mov.16b	v11, v1
	mov.16b	v10, v2
	mov.16b	v9, v3
	mov	x0, x19
	bl	_objc_release
Ltmp157:
; %bb.160:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp158:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh168:
	adrp	x2, l__unnamed_cfstring_.788@PAGE
Lloh169:
	add	x2, x2, l__unnamed_cfstring_.788@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp159:
; %bb.161:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh170:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
Lloh171:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp160:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp161:
; %bb.162:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp162:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp163:
; %bb.163:                              ;   in Loop: Header=BB5_63 Depth=2
	tbz	w0, #0, LBB5_344
; %bb.164:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp170:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh172:
	adrp	x2, l__unnamed_cfstring_.788@PAGE
Lloh173:
	add	x2, x2, l__unnamed_cfstring_.788@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp171:
; %bb.165:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp172:
	mov	x21, x0
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp173:
; %bb.166:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp174:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp175:
; %bb.167:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp176:
	mov	x0, x19
	bl	_objc_release
Ltmp177:
; %bb.168:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp178:
	mov	x0, x24
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_sc_apply_dash
Ltmp179:
; %bb.169:                              ;   in Loop: Header=BB5_63 Depth=2
	fsub	d0, d8, d14
	fsub	d1, d13, d14
	fadd	d2, d14, d14
Ltmp180:
	mov	x0, x24
	mov.16b	v3, v2
	bl	_CGContextAddEllipseInRect
Ltmp181:
; %bb.170:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w20, LBB5_347
; %bb.171:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp192:
	mov	x0, x24
	mov.16b	v0, v12
	mov.16b	v1, v11
	mov.16b	v2, v10
	mov.16b	v3, v9
	bl	_CGContextSetRGBFillColor
Ltmp193:
; %bb.172:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp194:
	mov	x0, x24
	bl	_CGContextFillPath
Ltmp195:
	b	LBB5_107
LBB5_173:                               ;   in Loop: Header=BB5_63 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #360]                  ; 4-byte Folded Spill
	b	LBB5_176
LBB5_174:                               ;   in Loop: Header=BB5_63 Depth=2
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #360]                  ; 4-byte Folded Spill
LBB5_175:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp365:
	mov	x0, x20
	bl	_objc_release
Ltmp366:
LBB5_176:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp367:
	mov	x0, x19
	bl	_objc_release
Ltmp368:
; %bb.177:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp369:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh174:
	adrp	x2, l__unnamed_cfstring_.823@PAGE
Lloh175:
	add	x2, x2, l__unnamed_cfstring_.823@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp370:
; %bb.178:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp371:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp372:
; %bb.179:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp373:
	mov.16b	v14, v0
	mov	x0, x19
	bl	_objc_release
Ltmp374:
; %bb.180:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp375:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh176:
	adrp	x2, l__unnamed_cfstring_.779@PAGE
Lloh177:
	add	x2, x2, l__unnamed_cfstring_.779@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp376:
; %bb.181:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp377:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp378:
; %bb.182:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp379:
	mov	x0, x19
	bl	_objc_release
Ltmp380:
; %bb.183:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp381:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh178:
	adrp	x2, l__unnamed_cfstring_.782@PAGE
Lloh179:
	add	x2, x2, l__unnamed_cfstring_.782@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp382:
; %bb.184:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp383:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp384:
; %bb.185:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp385:
	mov	x0, x19
	bl	_objc_release
Ltmp386:
; %bb.186:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp387:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh180:
	adrp	x2, l__unnamed_cfstring_.826@PAGE
Lloh181:
	add	x2, x2, l__unnamed_cfstring_.826@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp388:
; %bb.187:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh182:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh183:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp389:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp390:
; %bb.188:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp391:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp392:
; %bb.189:                              ;   in Loop: Header=BB5_63 Depth=2
Lloh184:
	adrp	x8, l__unnamed_cfstring_.829@PAGE
Lloh185:
	add	x8, x8, l__unnamed_cfstring_.829@PAGEOFF
	str	x8, [sp, #320]                  ; 8-byte Folded Spill
	tbz	w0, #0, LBB5_191
; %bb.190:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp393:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh186:
	adrp	x2, l__unnamed_cfstring_.826@PAGE
Lloh187:
	add	x2, x2, l__unnamed_cfstring_.826@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp394:
LBB5_191:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp395:
	mov	x0, x19
	bl	_objc_release
Ltmp396:
; %bb.192:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp397:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh188:
	adrp	x2, l__unnamed_cfstring_.757@PAGE
Lloh189:
	add	x2, x2, l__unnamed_cfstring_.757@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp398:
; %bb.193:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp399:
	mov	x19, x0
	bl	_sc_parse_color
Ltmp400:
; %bb.194:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp401:
	mov.16b	v9, v0
	mov.16b	v12, v1
	mov.16b	v11, v2
	mov.16b	v8, v3
	mov	x0, x19
	bl	_objc_release
Ltmp402:
; %bb.195:                              ;   in Loop: Header=BB5_63 Depth=2
	ldr	d0, [sp, #224]                  ; 8-byte Folded Reload
	fcmp	d10, d0
Lloh190:
	adrp	x8, l_.str.831@PAGE
Lloh191:
	add	x8, x8, l_.str.831@PAGEOFF
Lloh192:
	adrp	x9, l_.str.830@PAGE
Lloh193:
	add	x9, x9, l_.str.830@PAGEOFF
	csel	x8, x9, x8, ge
Lloh194:
	adrp	x9, l_.str.833@PAGE
Lloh195:
	add	x9, x9, l_.str.833@PAGEOFF
Lloh196:
	adrp	x10, l_.str.832@PAGE
Lloh197:
	add	x10, x10, l_.str.832@PAGEOFF
	csel	x9, x10, x9, ge
	cmp	w22, #0
	csel	x27, x9, x8, ne
Ltmp403:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_retainAutorelease
Ltmp404:
; %bb.196:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp405:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp406:
; %bb.197:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x26, x24
	ldr	d0, [sp, #224]                  ; 8-byte Folded Reload
	fcmp	d10, d0
	cset	w8, ge
	str	x8, [sp, #352]                  ; 8-byte Folded Spill
	cmp	x0, #0
Lloh198:
	adrp	x8, l_.str.717@PAGE
Lloh199:
	add	x8, x8, l_.str.717@PAGEOFF
	csel	x28, x8, x0, eq
	eor	w8, w22, #0x1
	str	x8, [sp, #344]                  ; 8-byte Folded Spill
	ldr	d0, [sp, #144]                  ; 8-byte Folded Reload
	fmul	d0, d13, d0
	fmov	d1, #2.00000000
	fmaxnm	d0, d0, d1
	mov	x8, #-4586634745500139520       ; =0xc059000000000000
	fmov	d1, x8
	fmul	d0, d0, d1
	fdiv	d0, d0, d13
	str	d0, [sp, #232]                  ; 8-byte Folded Spill
	mov	w8, #1                          ; =0x1
LBB5_198:                               ;   Parent Loop BB5_62 Depth=1
                                        ;     Parent Loop BB5_63 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB5_200 Depth 4
                                        ;         Child Loop BB5_204 Depth 4
	ldr	w9, [sp, #360]                  ; 4-byte Folded Reload
	and	w25, w9, w8
	stp	d11, d8, [sp, #56]
	stp	d9, d12, [sp, #40]
	ldp	x9, x8, [sp, #344]              ; 16-byte Folded Reload
	stp	x8, x9, [sp, #16]
	str	d13, [sp, #8]
	add	x0, sp, #640
	str	x28, [sp]
	str	x25, [sp, #32]
	mov	w1, #512                        ; =0x200
Lloh200:
	adrp	x2, l_.str.834@PAGE
Lloh201:
	add	x2, x2, l_.str.834@PAGEOFF
	bl	_snprintf
Lloh202:
	adrp	x8, _gLineCount@PAGE
Lloh203:
	ldr	w20, [x8, _gLineCount@PAGEOFF]
	cmp	w20, #1
	b.lt	LBB5_202
; %bb.199:                              ;   in Loop: Header=BB5_198 Depth=3
Lloh204:
	adrp	x19, _gLineCache@PAGE
Lloh205:
	add	x19, x19, _gLineCache@PAGEOFF
LBB5_200:                               ;   Parent Loop BB5_62 Depth=1
                                        ;     Parent Loop BB5_63 Depth=2
                                        ;       Parent Loop BB5_198 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	add	x1, sp, #640
	mov	x0, x19
	bl	_strcmp
	cbz	w0, LBB5_213
; %bb.201:                              ;   in Loop: Header=BB5_200 Depth=4
	add	x19, x19, #528
	subs	x20, x20, #1
	b.ne	LBB5_200
LBB5_202:                               ;   in Loop: Header=BB5_198 Depth=3
	str	d13, [sp, #8]
	str	x27, [sp]
	sub	x0, x29, #224
	mov	w1, #64                         ; =0x40
Lloh206:
	adrp	x2, l_.str.841@PAGE
Lloh207:
	add	x2, x2, l_.str.841@PAGEOFF
	bl	_snprintf
Lloh208:
	adrp	x8, _gFontCount@PAGE
Lloh209:
	ldr	w20, [x8, _gFontCount@PAGEOFF]
	cmp	w20, #1
	b.lt	LBB5_206
; %bb.203:                              ;   in Loop: Header=BB5_198 Depth=3
Lloh210:
	adrp	x19, _gFontCache@PAGE
Lloh211:
	add	x19, x19, _gFontCache@PAGEOFF
LBB5_204:                               ;   Parent Loop BB5_62 Depth=1
                                        ;     Parent Loop BB5_63 Depth=2
                                        ;       Parent Loop BB5_198 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	sub	x1, x29, #224
	mov	x0, x19
	bl	_strcmp
	cbz	w0, LBB5_214
; %bb.205:                              ;   in Loop: Header=BB5_204 Depth=4
	add	x19, x19, #72
	subs	x20, x20, #1
	b.ne	LBB5_204
LBB5_206:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp408:
	mov	x0, #0                          ; =0x0
	mov	x1, x27
	mov	w2, #256                        ; =0x100
	movk	w2, #2048, lsl #16
	bl	_CFStringCreateWithCString
Ltmp409:
; %bb.207:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x19, x0
	cbz	x0, LBB5_265
; %bb.208:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp410:
	mov	x0, x19
	mov.16b	v0, v13
	mov	x1, #0                          ; =0x0
	bl	_CTFontCreateWithName
Ltmp411:
; %bb.209:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp412:
	mov	x20, x0
	mov	x0, x19
	bl	_CFRelease
Ltmp413:
; %bb.210:                              ;   in Loop: Header=BB5_198 Depth=3
	cbz	x20, LBB5_265
; %bb.211:                              ;   in Loop: Header=BB5_198 Depth=3
	adrp	x10, _gFontCount@PAGE
	ldr	w8, [x10, _gFontCount@PAGEOFF]
	cmp	w8, #23
	b.gt	LBB5_215
; %bb.212:                              ;   in Loop: Header=BB5_198 Depth=3
	add	w9, w8, #1
	str	w9, [x10, _gFontCount@PAGEOFF]
	b	LBB5_216
LBB5_213:                               ;   in Loop: Header=BB5_198 Depth=3
	ldr	d15, [x19, #520]
	ldr	x20, [x19, #512]
	cbnz	x20, LBB5_254
	b	LBB5_265
LBB5_214:                               ;   in Loop: Header=BB5_198 Depth=3
	ldr	x20, [x19, #64]
	cbnz	x20, LBB5_219
	b	LBB5_265
LBB5_215:                               ;   in Loop: Header=BB5_198 Depth=3
Lloh212:
	adrp	x8, _gLineClock@PAGE
Lloh213:
	ldr	w8, [x8, _gLineClock@PAGEOFF]
	mov	w9, #43691                      ; =0xaaab
	movk	w9, #43690, lsl #16
	umull	x9, w8, w9
	lsr	x9, x9, #36
	mov	w10, #24                        ; =0x18
	msub	w8, w9, w10, w8
LBB5_216:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	w9, #72                         ; =0x48
	smull	x8, w8, w9
Lloh214:
	adrp	x9, _gFontCache@PAGE
Lloh215:
	add	x9, x9, _gFontCache@PAGEOFF
	add	x19, x9, x8
	ldr	x0, [x19, #64]
	cbz	x0, LBB5_218
; %bb.217:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp414:
	bl	_CFRelease
Ltmp415:
LBB5_218:                               ;   in Loop: Header=BB5_198 Depth=3
	sub	x1, x29, #224
	mov	x0, x19
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
	str	x20, [x19, #64]
LBB5_219:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp416:
	mov	x0, #0                          ; =0x0
	mov	x1, x28
	mov	w2, #256                        ; =0x100
	movk	w2, #2048, lsl #16
	bl	_CFStringCreateWithCString
Ltmp417:
; %bb.220:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x22, x0
	cbz	x0, LBB5_265
; %bb.221:                              ;   in Loop: Header=BB5_198 Depth=3
	cmp	w25, #0
	movi.2d	v2, #0000000000000000
	fcsel	d0, d2, d9, ne
	fcsel	d1, d2, d12, ne
	fcsel	d2, d2, d11, ne
	ldr	d3, [sp, #288]                  ; 8-byte Folded Reload
	fcsel	d3, d3, d8, ne
	stp	d0, d1, [x29, #-256]
	stp	d2, d3, [x29, #-240]
Lloh216:
	adrp	x8, _gLocalColorSpace@PAGE
Lloh217:
	ldr	x0, [x8, _gLocalColorSpace@PAGEOFF]
	cbz	x0, LBB5_228
; %bb.222:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp418:
	sub	x1, x29, #256
	bl	_CGColorCreate
Ltmp419:
; %bb.223:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x23, x0
	cbz	x0, LBB5_228
; %bb.224:                              ;   in Loop: Header=BB5_198 Depth=3
	ldp	x8, x9, [sp, #248]              ; 16-byte Folded Reload
	str	x9, [sp, #1184]
	str	x8, [sp, #1192]
	str	x20, [sp, #1152]
	str	x23, [sp, #1160]
	cbz	w25, LBB5_231
; %bb.225:                              ;   in Loop: Header=BB5_198 Depth=3
	ldr	d0, [sp, #232]                  ; 8-byte Folded Reload
	str	d0, [sp, #504]
Ltmp420:
	add	x2, sp, #504
	mov	x0, #0                          ; =0x0
	mov	w1, #13                         ; =0xd
	bl	_CFNumberCreate
Ltmp421:
; %bb.226:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x19, x0
	cbz	x0, LBB5_232
; %bb.227:                              ;   in Loop: Header=BB5_198 Depth=3
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	str	x8, [sp, #1200]
	str	x19, [sp, #1168]
	mov	w3, #3                          ; =0x3
	b	LBB5_233
LBB5_228:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp442:
	mov	x0, x22
	bl	_CFRelease
Ltmp443:
; %bb.229:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x20, #0                         ; =0x0
LBB5_230:                               ;   in Loop: Header=BB5_198 Depth=3
	movi.2d	v15, #0000000000000000
	cbnz	x20, LBB5_254
	b	LBB5_265
LBB5_231:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	x19, #0                         ; =0x0
LBB5_232:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	w3, #2                          ; =0x2
LBB5_233:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp422:
	add	x1, sp, #1184
	add	x2, sp, #1152
	mov	x0, #0                          ; =0x0
Lloh218:
	adrp	x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGE
Lloh219:
	ldr	x4, [x4, _kCFTypeDictionaryKeyCallBacks@GOTPAGEOFF]
Lloh220:
	adrp	x5, _kCFTypeDictionaryValueCallBacks@GOTPAGE
Lloh221:
	ldr	x5, [x5, _kCFTypeDictionaryValueCallBacks@GOTPAGEOFF]
	bl	_CFDictionaryCreate
Ltmp423:
; %bb.234:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x21, x0
	cbz	x0, LBB5_239
; %bb.235:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp424:
	mov	x0, #0                          ; =0x0
	mov	x1, x22
	mov	x2, x21
	bl	_CFAttributedStringCreate
Ltmp425:
; %bb.236:                              ;   in Loop: Header=BB5_198 Depth=3
	mov	x24, x0
	cbz	x0, LBB5_240
; %bb.237:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp426:
	mov	x0, x24
	bl	_CTLineCreateWithAttributedString
Ltmp427:
; %bb.238:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp428:
	mov	x20, x0
	mov	x0, x24
	bl	_CFRelease
Ltmp429:
	b	LBB5_241
LBB5_239:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	x20, #0                         ; =0x0
	b	LBB5_242
LBB5_240:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	x20, #0                         ; =0x0
LBB5_241:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp430:
	mov	x0, x21
	bl	_CFRelease
Ltmp431:
LBB5_242:                               ;   in Loop: Header=BB5_198 Depth=3
	cbz	x19, LBB5_244
; %bb.243:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp432:
	mov	x0, x19
	bl	_CFRelease
Ltmp433:
LBB5_244:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp434:
	mov	x0, x23
	bl	_CGColorRelease
Ltmp435:
; %bb.245:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp436:
	mov	x0, x22
	bl	_CFRelease
Ltmp437:
; %bb.246:                              ;   in Loop: Header=BB5_198 Depth=3
	cbz	x20, LBB5_230
; %bb.247:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp438:
	mov	x0, x20
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_CTLineGetTypographicBounds
Ltmp439:
; %bb.248:                              ;   in Loop: Header=BB5_198 Depth=3
	mov.16b	v15, v0
	adrp	x10, _gLineCount@PAGE
	ldr	w8, [x10, _gLineCount@PAGEOFF]
	cmp	w8, #191
	b.gt	LBB5_250
; %bb.249:                              ;   in Loop: Header=BB5_198 Depth=3
	add	w9, w8, #1
	str	w9, [x10, _gLineCount@PAGEOFF]
	adrp	x10, _gLineClock@PAGE
	ldr	w9, [x10, _gLineClock@PAGEOFF]
	b	LBB5_251
LBB5_250:                               ;   in Loop: Header=BB5_198 Depth=3
	adrp	x10, _gLineClock@PAGE
	ldr	w9, [x10, _gLineClock@PAGEOFF]
	mov	w8, #43691                      ; =0xaaab
	movk	w8, #43690, lsl #16
	umull	x8, w9, w8
	lsr	x8, x8, #39
	mov	w11, #192                       ; =0xc0
	msub	w8, w8, w11, w9
LBB5_251:                               ;   in Loop: Header=BB5_198 Depth=3
	add	w9, w9, #1
	str	w9, [x10, _gLineClock@PAGEOFF]
	mov	w9, #528                        ; =0x210
	smull	x8, w8, w9
Lloh222:
	adrp	x9, _gLineCache@PAGE
Lloh223:
	add	x9, x9, _gLineCache@PAGEOFF
	add	x19, x9, x8
	ldr	x0, [x19, #512]
	cbz	x0, LBB5_253
; %bb.252:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp440:
	bl	_CFRelease
Ltmp441:
LBB5_253:                               ;   in Loop: Header=BB5_198 Depth=3
	add	x1, sp, #640
	mov	x0, x19
	mov	w2, #512                        ; =0x200
	mov	w3, #512                        ; =0x200
	bl	___strlcpy_chk
	str	x20, [x19, #512]
	str	d15, [x19, #520]
	cbz	x20, LBB5_265
LBB5_254:                               ;   in Loop: Header=BB5_198 Depth=3
	fmov	d1, #1.00000000
	fcmp	d14, d1
	cset	w8, gt
	fcmp	d15, d14
	cset	w9, gt
	fdiv	d0, d14, d15
	tst	w8, w9
	fcsel	d10, d14, d15, ne
	fcsel	d15, d0, d1, ne
Ltmp444:
	ldp	x0, x1, [sp, #320]              ; 16-byte Folded Reload
Lloh224:
	adrp	x2, l__unnamed_cfstring_.837@PAGE
Lloh225:
	add	x2, x2, l__unnamed_cfstring_.837@PAGEOFF
	bl	_objc_msgSend
Ltmp445:
; %bb.255:                              ;   in Loop: Header=BB5_198 Depth=3
	cbz	w0, LBB5_257
; %bb.256:                              ;   in Loop: Header=BB5_198 Depth=3
	fmov	d0, #-0.50000000
	fmul	d10, d10, d0
	b	LBB5_259
LBB5_257:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp446:
	ldp	x0, x1, [sp, #320]              ; 16-byte Folded Reload
Lloh226:
	adrp	x2, l__unnamed_cfstring_.840@PAGE
Lloh227:
	add	x2, x2, l__unnamed_cfstring_.840@PAGEOFF
	bl	_objc_msgSend
Ltmp447:
; %bb.258:                              ;   in Loop: Header=BB5_198 Depth=3
	fneg	d0, d10
	cmp	w0, #0
	movi.2d	v1, #0000000000000000
	fcsel	d10, d0, d1, ne
LBB5_259:                               ;   in Loop: Header=BB5_198 Depth=3
Ltmp448:
	mov	x0, x26
	bl	_CGContextSaveGState
Ltmp449:
; %bb.260:                              ;   in Loop: Header=BB5_198 Depth=3
	ldp	d1, d0, [sp, #296]              ; 16-byte Folded Reload
	fadd	d0, d0, d10
Ltmp450:
	mov	x0, x26
	bl	_CGContextTranslateCTM
Ltmp451:
; %bb.261:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp452:
	fmov	d1, #-1.00000000
	mov	x0, x26
	mov.16b	v0, v15
	bl	_CGContextScaleCTM
Ltmp453:
; %bb.262:                              ;   in Loop: Header=BB5_198 Depth=3
Lloh228:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh229:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #448]
	ldr	q0, [x8, #32]
	str	q0, [sp, #480]
Ltmp454:
	add	x1, sp, #448
	mov	x0, x26
	bl	_CGContextSetTextMatrix
Ltmp455:
; %bb.263:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp456:
	mov	x0, x20
	mov	x1, x26
	bl	_CTLineDraw
Ltmp457:
; %bb.264:                              ;   in Loop: Header=BB5_198 Depth=3
Ltmp458:
	mov	x0, x26
	bl	_CGContextRestoreGState
Ltmp459:
LBB5_265:                               ;   in Loop: Header=BB5_198 Depth=3
	mov	w8, #0                          ; =0x0
	tbnz	w25, #0, LBB5_198
; %bb.266:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp461:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp462:
	ldp	x22, x27, [sp, #176]            ; 16-byte Folded Reload
	mov	x24, x26
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldr	x23, [sp, #208]                 ; 8-byte Folded Reload
Lloh230:
	adrp	x28, l__unnamed_cfstring_.736@PAGE
Lloh231:
	add	x28, x28, l__unnamed_cfstring_.736@PAGEOFF
LBB5_267:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp463:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp464:
; %bb.268:                              ;   in Loop: Header=BB5_63 Depth=2
	ldr	x19, [sp, #376]                 ; 8-byte Folded Reload
LBB5_269:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp465:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp466:
LBB5_270:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp467:
	mov	x0, x19
	bl	_objc_release
Ltmp468:
LBB5_271:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp469:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp470:
LBB5_272:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp471:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp472:
; %bb.273:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp473:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp474:
LBB5_274:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp475:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp476:
LBB5_275:                               ;   in Loop: Header=BB5_63 Depth=2
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	add	x8, x8, #1
	str	x8, [sp, #368]                  ; 8-byte Folded Spill
	cmp	x8, x23
	b.ne	LBB5_63
	b	LBB5_389
LBB5_276:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp22:
	ldp	x1, x0, [sp, #328]              ; 16-byte Folded Reload
Lloh232:
	adrp	x2, l__unnamed_cfstring_.791@PAGE
Lloh233:
	add	x2, x2, l__unnamed_cfstring_.791@PAGEOFF
	bl	_objc_msgSend
Ltmp23:
; %bb.277:                              ;   in Loop: Header=BB5_63 Depth=2
	tbnz	w0, #0, LBB5_280
; %bb.278:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp24:
	ldp	x1, x0, [sp, #328]              ; 16-byte Folded Reload
Lloh234:
	adrp	x2, l__unnamed_cfstring_.794@PAGE
Lloh235:
	add	x2, x2, l__unnamed_cfstring_.794@PAGEOFF
	bl	_objc_msgSend
Ltmp25:
; %bb.279:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_271
LBB5_280:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp26:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh236:
	adrp	x2, l__unnamed_cfstring_.779@PAGE
Lloh237:
	add	x2, x2, l__unnamed_cfstring_.779@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp27:
; %bb.281:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp28:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
	str	d0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp29:
; %bb.282:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp30:
	mov	x0, x19
	bl	_objc_release
Ltmp31:
; %bb.283:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp32:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh238:
	adrp	x2, l__unnamed_cfstring_.782@PAGE
Lloh239:
	add	x2, x2, l__unnamed_cfstring_.782@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.284:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp34:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp35:
; %bb.285:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp36:
	mov.16b	v8, v0
	mov	x0, x19
	bl	_objc_release
Ltmp37:
; %bb.286:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp38:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh240:
	adrp	x2, l__unnamed_cfstring_.797@PAGE
Lloh241:
	add	x2, x2, l__unnamed_cfstring_.797@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp39:
; %bb.287:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp40:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp41:
; %bb.288:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp42:
	mov.16b	v11, v0
	mov	x0, x19
	bl	_objc_release
Ltmp43:
; %bb.289:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp44:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh242:
	adrp	x2, l__unnamed_cfstring_.800@PAGE
Lloh243:
	add	x2, x2, l__unnamed_cfstring_.800@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp45:
; %bb.290:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp46:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp47:
; %bb.291:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp48:
	mov.16b	v9, v0
	mov	x0, x19
	bl	_objc_release
Ltmp49:
; %bb.292:                              ;   in Loop: Header=BB5_63 Depth=2
	fcmp	d11, #0.0
	b.ls	LBB5_271
; %bb.293:                              ;   in Loop: Header=BB5_63 Depth=2
	fcmp	d9, #0.0
	b.ls	LBB5_271
; %bb.294:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp50:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh244:
	adrp	x2, l__unnamed_cfstring_.757@PAGE
Lloh245:
	add	x2, x2, l__unnamed_cfstring_.757@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp51:
; %bb.295:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp52:
	mov	x19, x0
	bl	_sc_parse_color
	str	d3, [sp, #352]                  ; 8-byte Folded Spill
Ltmp53:
; %bb.296:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp54:
	mov.16b	v12, v0
	mov.16b	v14, v1
	mov.16b	v13, v2
	mov	x0, x19
	bl	_objc_release
Ltmp55:
; %bb.297:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp56:
	ldp	x1, x0, [sp, #328]              ; 16-byte Folded Reload
Lloh246:
	adrp	x2, l__unnamed_cfstring_.791@PAGE
Lloh247:
	add	x2, x2, l__unnamed_cfstring_.791@PAGEOFF
	bl	_objc_msgSend
Ltmp57:
; %bb.298:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_352
; %bb.299:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp98:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh248:
	adrp	x2, l__unnamed_cfstring_.788@PAGE
Lloh249:
	add	x2, x2, l__unnamed_cfstring_.788@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp99:
; %bb.300:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh250:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
Lloh251:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp100:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp101:
; %bb.301:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp102:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp103:
; %bb.302:                              ;   in Loop: Header=BB5_63 Depth=2
	tbz	w0, #0, LBB5_375
; %bb.303:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp108:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh252:
	adrp	x2, l__unnamed_cfstring_.788@PAGE
Lloh253:
	add	x2, x2, l__unnamed_cfstring_.788@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp109:
; %bb.304:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp110:
	mov	x21, x0
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp111:
; %bb.305:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp112:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp113:
; %bb.306:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp114:
	mov	x0, x19
	bl	_objc_release
Ltmp115:
; %bb.307:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp116:
	mov	x0, x24
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_sc_apply_dash
Ltmp117:
; %bb.308:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w20, LBB5_377
; %bb.309:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp130:
	mov	x0, x24
	mov.16b	v0, v12
	mov.16b	v1, v14
	mov.16b	v2, v13
	ldr	d3, [sp, #352]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBFillColor
Ltmp131:
; %bb.310:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp132:
	mov	x0, x24
	ldr	d0, [sp, #360]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	mov.16b	v2, v11
	mov.16b	v3, v9
	bl	_CGContextFillRect
Ltmp133:
	b	LBB5_107
LBB5_311:                               ;   in Loop: Header=BB5_63 Depth=2
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_retain
Ltmp204:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh254:
	adrp	x2, l__unnamed_cfstring_.757@PAGE
Lloh255:
	add	x2, x2, l__unnamed_cfstring_.757@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp205:
; %bb.312:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp206:
	mov	x19, x0
	bl	_sc_parse_color
Ltmp207:
; %bb.313:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp208:
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh256:
	adrp	x2, l__unnamed_cfstring_.760@PAGE
Lloh257:
	add	x2, x2, l__unnamed_cfstring_.760@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp209:
; %bb.314:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp210:
	mov	x20, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp211:
; %bb.315:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp212:
	mov.16b	v12, v0
	mov	x0, x24
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_CGContextSetRGBStrokeColor
Ltmp213:
; %bb.316:                              ;   in Loop: Header=BB5_63 Depth=2
	fcmp	d12, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d12, d0, gt
Ltmp214:
	mov	x0, x24
	bl	_CGContextSetLineWidth
Ltmp215:
; %bb.317:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp216:
	mov	x0, x20
	bl	_objc_release
Ltmp217:
; %bb.318:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp218:
	mov	x0, x19
	bl	_objc_release
Ltmp219:
; %bb.319:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp220:
	mov	x0, x24
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_sc_apply_dash
Ltmp221:
; %bb.320:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp222:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp223:
; %bb.321:                              ;   in Loop: Header=BB5_63 Depth=2
	cmp	x0, #2
	b.lo	LBB5_374
; %bb.322:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	w21, #0                         ; =0x0
	mov	x19, #0                         ; =0x0
LBB5_323:                               ;   Parent Loop BB5_62 Depth=1
                                        ;     Parent Loop BB5_63 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
Ltmp224:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp225:
; %bb.324:                              ;   in Loop: Header=BB5_323 Depth=3
Ltmp226:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp227:
; %bb.325:                              ;   in Loop: Header=BB5_323 Depth=3
Ltmp228:
	mov.16b	v8, v0
	mov	x0, x20
	bl	_objc_release
Ltmp229:
; %bb.326:                              ;   in Loop: Header=BB5_323 Depth=3
	add	x19, x19, #1
Ltmp230:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp231:
; %bb.327:                              ;   in Loop: Header=BB5_323 Depth=3
Ltmp232:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp233:
; %bb.328:                              ;   in Loop: Header=BB5_323 Depth=3
Ltmp234:
	mov.16b	v9, v0
	mov	x0, x20
	bl	_objc_release
Ltmp235:
; %bb.329:                              ;   in Loop: Header=BB5_323 Depth=3
	tbz	w21, #0, LBB5_331
; %bb.330:                              ;   in Loop: Header=BB5_323 Depth=3
Ltmp238:
	mov	x0, x24
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_CGContextAddLineToPoint
Ltmp239:
	b	LBB5_332
LBB5_331:                               ;   in Loop: Header=BB5_323 Depth=3
Ltmp236:
	mov	x0, x24
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_CGContextMoveToPoint
Ltmp237:
LBB5_332:                               ;   in Loop: Header=BB5_323 Depth=3
Ltmp240:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp241:
; %bb.333:                              ;   in Loop: Header=BB5_323 Depth=3
	add	x8, x19, #2
	add	x19, x19, #1
	mov	w21, #1                         ; =0x1
	cmp	x8, x0
	b.lo	LBB5_323
; %bb.334:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp243:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh258:
	adrp	x2, l__unnamed_cfstring_.771@PAGE
Lloh259:
	add	x2, x2, l__unnamed_cfstring_.771@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.335:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh260:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
Lloh261:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp245:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp246:
; %bb.336:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp247:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp248:
; %bb.337:                              ;   in Loop: Header=BB5_63 Depth=2
	tbz	w0, #0, LBB5_372
; %bb.338:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp251:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh262:
	adrp	x2, l__unnamed_cfstring_.771@PAGE
Lloh263:
	add	x2, x2, l__unnamed_cfstring_.771@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp252:
; %bb.339:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp253:
	mov	x21, x0
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp254:
; %bb.340:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp255:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp256:
; %bb.341:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp257:
	mov	x0, x19
	bl	_objc_release
Ltmp258:
; %bb.342:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w20, LBB5_373
; %bb.343:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp259:
	mov	x0, x24
	bl	_CGContextClosePath
Ltmp260:
	b	LBB5_373
LBB5_344:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp164:
	mov	x0, x19
	bl	_objc_release
Ltmp165:
; %bb.345:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp166:
	mov	x0, x24
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_sc_apply_dash
Ltmp167:
; %bb.346:                              ;   in Loop: Header=BB5_63 Depth=2
	fsub	d0, d8, d14
	fsub	d1, d13, d14
	fadd	d2, d14, d14
Ltmp168:
	mov	x0, x24
	mov.16b	v3, v2
	bl	_CGContextAddEllipseInRect
Ltmp169:
LBB5_347:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp182:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh264:
	adrp	x2, l__unnamed_cfstring_.760@PAGE
Lloh265:
	add	x2, x2, l__unnamed_cfstring_.760@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp183:
; %bb.348:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp184:
	mov	x19, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp185:
; %bb.349:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp186:
	mov.16b	v8, v0
	mov	x0, x24
	mov.16b	v0, v12
	mov.16b	v1, v11
	mov.16b	v2, v10
	mov.16b	v3, v9
	bl	_CGContextSetRGBStrokeColor
Ltmp187:
; %bb.350:                              ;   in Loop: Header=BB5_63 Depth=2
	fcmp	d8, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d8, d0, gt
Ltmp188:
	mov	x0, x24
	bl	_CGContextSetLineWidth
Ltmp189:
; %bb.351:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp190:
	mov	x0, x19
	bl	_objc_release
Ltmp191:
	b	LBB5_106
LBB5_352:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp58:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh266:
	adrp	x2, l__unnamed_cfstring_.803@PAGE
Lloh267:
	add	x2, x2, l__unnamed_cfstring_.803@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp59:
; %bb.353:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp60:
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	bl	_sc_num
Ltmp61:
; %bb.354:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp62:
	mov.16b	v10, v0
	mov	x0, x19
	bl	_objc_release
Ltmp63:
; %bb.355:                              ;   in Loop: Header=BB5_63 Depth=2
Lloh268:
	adrp	x8, lCPI5_8@PAGE
Lloh269:
	ldr	d0, [x8, lCPI5_8@PAGEOFF]
	fmul	d0, d11, d0
Lloh270:
	adrp	x8, lCPI5_9@PAGE
Lloh271:
	ldr	d1, [x8, lCPI5_9@PAGEOFF]
	fmul	d1, d9, d1
	fminnm	d0, d0, d1
	fcmp	d10, #0.0
	fcsel	d0, d10, d0, gt
	fmov	d1, #3.00000000
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
	fminnm	d1, d11, d9
	fmov	d2, #0.50000000
	fmul	d1, d1, d2
	fcmp	d0, d1
	fcsel	d15, d1, d0, gt
Ltmp64:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh272:
	adrp	x2, l__unnamed_cfstring_.760@PAGE
Lloh273:
	add	x2, x2, l__unnamed_cfstring_.760@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp65:
; %bb.356:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp66:
	mov	x19, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp67:
; %bb.357:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp68:
	mov.16b	v10, v0
	mov	x0, x24
	mov.16b	v0, v12
	mov.16b	v1, v14
	mov.16b	v2, v13
	ldr	d3, [sp, #352]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBStrokeColor
Ltmp69:
; %bb.358:                              ;   in Loop: Header=BB5_63 Depth=2
	fcmp	d10, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d10, d0, gt
Ltmp70:
	mov	x0, x24
	bl	_CGContextSetLineWidth
Ltmp71:
; %bb.359:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp72:
	mov	x0, x19
	bl	_objc_release
Ltmp73:
; %bb.360:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp74:
	mov	x0, x24
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_sc_apply_dash
Ltmp75:
; %bb.361:                              ;   in Loop: Header=BB5_63 Depth=2
	fadd	d13, d8, d15
Ltmp76:
	mov	x0, x24
	ldr	d0, [sp, #360]                  ; 8-byte Folded Reload
	mov.16b	v1, v13
	bl	_CGContextMoveToPoint
Ltmp77:
; %bb.362:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp78:
	mov	x0, x24
	ldr	d0, [sp, #360]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp79:
; %bb.363:                              ;   in Loop: Header=BB5_63 Depth=2
	ldr	d0, [sp, #360]                  ; 8-byte Folded Reload
	fadd	d12, d0, d15
Ltmp80:
	mov	x0, x24
	mov.16b	v0, v12
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp81:
; %bb.364:                              ;   in Loop: Header=BB5_63 Depth=2
	ldr	d0, [sp, #360]                  ; 8-byte Folded Reload
	fadd	d14, d0, d11
	fsub	d11, d14, d15
Ltmp82:
	mov	x0, x24
	mov.16b	v0, v11
	mov.16b	v1, v8
	bl	_CGContextMoveToPoint
Ltmp83:
; %bb.365:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp84:
	mov	x0, x24
	mov.16b	v0, v14
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp85:
; %bb.366:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp86:
	mov	x0, x24
	mov.16b	v0, v14
	mov.16b	v1, v13
	bl	_CGContextAddLineToPoint
Ltmp87:
; %bb.367:                              ;   in Loop: Header=BB5_63 Depth=2
	fadd	d8, d8, d9
	fsub	d9, d8, d15
Ltmp88:
	mov	x0, x24
	mov.16b	v0, v14
	mov.16b	v1, v9
	bl	_CGContextMoveToPoint
Ltmp89:
; %bb.368:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp90:
	mov	x0, x24
	mov.16b	v0, v14
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp91:
; %bb.369:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp92:
	mov	x0, x24
	mov.16b	v0, v11
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp93:
; %bb.370:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp94:
	mov	x0, x24
	mov.16b	v0, v12
	mov.16b	v1, v8
	bl	_CGContextMoveToPoint
Ltmp95:
; %bb.371:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp96:
	mov	x0, x24
	ldr	d0, [sp, #360]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	bl	_CGContextAddLineToPoint
Ltmp97:
	b	LBB5_105
LBB5_372:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp249:
	mov	x0, x19
	bl	_objc_release
Ltmp250:
LBB5_373:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp261:
	mov	x0, x24
	bl	_CGContextStrokePath
Ltmp262:
LBB5_374:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp263:
	movi.2d	v0, #0000000000000000
	mov	x0, x24
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	bl	_CGContextSetLineDash
Ltmp264:
	ldr	x19, [sp, #312]                 ; 8-byte Folded Reload
	b	LBB5_269
LBB5_375:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp104:
	mov	x0, x19
	bl	_objc_release
Ltmp105:
; %bb.376:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp106:
	mov	x0, x24
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_sc_apply_dash
Ltmp107:
LBB5_377:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp118:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh274:
	adrp	x2, l__unnamed_cfstring_.760@PAGE
Lloh275:
	add	x2, x2, l__unnamed_cfstring_.760@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp119:
; %bb.378:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp120:
	mov	x19, x0
	fmov	d0, #1.00000000
	bl	_sc_num
Ltmp121:
; %bb.379:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp122:
	mov.16b	v10, v0
	mov	x0, x24
	mov.16b	v0, v12
	mov.16b	v1, v14
	mov.16b	v2, v13
	ldr	d3, [sp, #352]                  ; 8-byte Folded Reload
	bl	_CGContextSetRGBStrokeColor
Ltmp123:
; %bb.380:                              ;   in Loop: Header=BB5_63 Depth=2
	fcmp	d10, #0.0
	fmov	d0, #1.00000000
	fcsel	d0, d10, d0, gt
Ltmp124:
	mov	x0, x24
	bl	_CGContextSetLineWidth
Ltmp125:
; %bb.381:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp126:
	mov	x0, x19
	bl	_objc_release
Ltmp127:
; %bb.382:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp128:
	mov	x0, x24
	ldr	d0, [sp, #360]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	mov.16b	v2, v11
	mov.16b	v3, v9
	bl	_CGContextStrokeRect
Ltmp129:
	b	LBB5_107
LBB5_383:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp242:
	b	LBB5_385
LBB5_384:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp407:
LBB5_385:                               ;   in Loop: Header=BB5_63 Depth=2
	mov	x26, x24
	b	LBB5_387
LBB5_386:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp460:
LBB5_387:                               ;   in Loop: Header=BB5_63 Depth=2
	cmp	w1, #1
	b.ne	LBB5_425
; %bb.388:                              ;   in Loop: Header=BB5_63 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldp	x22, x27, [sp, #176]            ; 16-byte Folded Reload
	mov	x24, x26
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldr	x23, [sp, #208]                 ; 8-byte Folded Reload
Lloh276:
	adrp	x28, l__unnamed_cfstring_.736@PAGE
Lloh277:
	add	x28, x28, l__unnamed_cfstring_.736@PAGEOFF
	b	LBB5_275
LBB5_389:                               ;   in Loop: Header=BB5_62 Depth=1
Ltmp477:
	add	x2, sp, #384
	add	x3, sp, #512
	mov	x0, x22
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp478:
; %bb.390:                              ;   in Loop: Header=BB5_62 Depth=1
	mov	x23, x0
	cbnz	x0, LBB5_62
LBB5_391:
Ltmp479:
	mov	x0, x22
	bl	_objc_release
Ltmp480:
; %bb.392:
Ltmp481:
	mov	x0, x24
	bl	_CGContextRestoreGState
Ltmp482:
; %bb.393:
Ltmp483:
	bl	_CACurrentMediaTime
Ltmp484:
; %bb.394:
	mov	w19, #0                         ; =0x0
	ldp	d2, d1, [sp, #80]               ; 16-byte Folded Reload
	fsub	d0, d0, d2
	fmul	d0, d0, d1
	adrp	x8, _gLastRenderMs@PAGE
	str	d0, [x8, _gLastRenderMs@PAGEOFF]
	ldr	x8, [sp, #96]                   ; 8-byte Folded Reload
	adrp	x9, _gSlotIndex@PAGE
	str	w8, [x9, _gSlotIndex@PAGEOFF]
	dmb	ish
	adrp	x20, _gShmRemoteBase@PAGE
	ldr	x8, [x20, _gShmRemoteBase@PAGEOFF]
	cbz	x8, LBB5_413
; %bb.395:
	adrp	x21, _gLayerRemote@PAGE
	ldr	x8, [x21, _gLayerRemote@PAGEOFF]
	cbz	x8, LBB5_413
; %bb.396:
Ltmp485:
	bl	_CACurrentMediaTime
Ltmp486:
; %bb.397:
	mov.16b	v8, v0
	adrp	x8, _gSlotHasImages@PAGE
	ldrb	w8, [x8, _gSlotHasImages@PAGEOFF]
	cmp	w8, #1
	ldr	x11, [sp, #96]                  ; 8-byte Folded Reload
	b.ne	LBB5_401
; %bb.398:
Lloh278:
	adrp	x8, _gSlotImage@PAGE
Lloh279:
	add	x8, x8, _gSlotImage@PAGEOFF
	ldr	x8, [x8, x11, lsl #3]
	cbz	x8, LBB5_401
; %bb.399:
	ldr	x0, [x21, _gLayerRemote@PAGEOFF]
Ltmp487:
	str	x8, [sp]
Lloh280:
	adrp	x1, l_.str.447@PAGE
Lloh281:
	add	x1, x1, l_.str.447@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp488:
; %bb.400:
Lloh282:
	adrp	x8, _gPresentCalls@PAGE
Lloh283:
	add	x8, x8, _gPresentCalls@PAGEOFF
	b	LBB5_410
LBB5_401:
Lloh284:
	adrp	x8, _gShmColorSpace@PAGE
Lloh285:
	ldr	x8, [x8, _gShmColorSpace@PAGEOFF]
	cbz	x8, LBB5_412
; %bb.402:
	ldr	x9, [x20, _gShmRemoteBase@PAGEOFF]
Lloh286:
	adrp	x10, _gSlotSize@PAGE
Lloh287:
	ldr	x10, [x10, _gSlotSize@PAGEOFF]
	madd	x9, x10, x11, x9
Lloh288:
	adrp	x10, _gBufW@PAGE
Lloh289:
	ldrsw	x10, [x10, _gBufW@PAGEOFF]
Lloh290:
	adrp	x11, _gBufH@PAGE
Lloh291:
	ldrsw	x11, [x11, _gBufH@PAGEOFF]
Lloh292:
	adrp	x12, _gBufStride@PAGE
Lloh293:
	ldrsw	x12, [x12, _gBufStride@PAGEOFF]
Ltmp489:
	mov	w13, #16385                     ; =0x4001
	stp	x8, x13, [sp, #40]
	mov	w8, #8                          ; =0x8
	stp	x8, x12, [sp, #24]
	stp	x10, x11, [sp, #8]
Lloh294:
	adrp	x0, l_.str.730@PAGE
Lloh295:
	add	x0, x0, l_.str.730@PAGEOFF
	str	x9, [sp]
	mov	w1, #7                          ; =0x7
	bl	_rl_c
Ltmp490:
; %bb.403:
	mov	x20, x0
	cbz	x0, LBB5_412
; %bb.404:
Ltmp491:
	str	x20, [sp]
Lloh296:
	adrp	x0, l_.str.731@PAGE
Lloh297:
	add	x0, x0, l_.str.731@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp492:
; %bb.405:
Ltmp493:
	mov	x19, x0
	str	x20, [sp]
Lloh298:
	adrp	x0, l_.str.732@PAGE
Lloh299:
	add	x0, x0, l_.str.732@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp494:
; %bb.406:
	cbz	x19, LBB5_413
; %bb.407:
	ldr	x0, [x21, _gLayerRemote@PAGEOFF]
Ltmp495:
	str	x19, [sp]
Lloh300:
	adrp	x1, l_.str.447@PAGE
Lloh301:
	add	x1, x1, l_.str.447@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp496:
; %bb.408:
Ltmp497:
	str	x19, [sp]
Lloh302:
	adrp	x0, l_.str.733@PAGE
Lloh303:
	add	x0, x0, l_.str.733@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp498:
; %bb.409:
Lloh304:
	adrp	x8, _gLegacyPresentCalls@PAGE
Lloh305:
	add	x8, x8, _gLegacyPresentCalls@PAGEOFF
LBB5_410:
	ldr	x9, [x8]
	add	x9, x9, #1
	str	x9, [x8]
Ltmp499:
	bl	_CACurrentMediaTime
Ltmp500:
; %bb.411:
	fsub	d0, d0, d8
	ldr	d1, [sp, #88]                   ; 8-byte Folded Reload
	fmul	d0, d0, d1
	adrp	x8, _gLastPresentMs@PAGE
	str	d0, [x8, _gLastPresentMs@PAGEOFF]
	mov	w19, #1                         ; =0x1
	b	LBB5_413
LBB5_412:
	mov	w19, #0                         ; =0x0
LBB5_413:
Ltmp501:
	mov	x0, x22
	bl	_objc_release
Ltmp502:
LBB5_414:
Ltmp503:
	mov	x0, x27
	bl	_objc_release
Ltmp504:
LBB5_415:
Ltmp505:
Lloh306:
	adrp	x0, _gExecLock@PAGE
Lloh307:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp506:
LBB5_416:
Ltmp507:
	bl	_CACurrentMediaTime
Ltmp508:
; %bb.417:
	ldr	d1, [sp, #120]                  ; 8-byte Folded Reload
	fsub	d0, d0, d1
Lloh308:
	adrp	x8, lCPI5_4@PAGE
Lloh309:
	ldr	d1, [x8, lCPI5_4@PAGEOFF]
	fmul	d8, d0, d1
	fcmp	d8, #0.0
	cset	w8, ge
Lloh310:
	adrp	x9, lCPI5_15@PAGE
Lloh311:
	ldr	d0, [x9, lCPI5_15@PAGEOFF]
	fcmp	d8, d0
	csel	w8, wzr, w8, pl
	and	w8, w19, w8
	cmp	w8, #1
	b.ne	LBB5_420
; %bb.418:
Ltmp509:
Lloh312:
	adrp	x0, _gRenderLock@PAGE
Lloh313:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp510:
; %bb.419:
Lloh314:
	adrp	x8, _gLastDrawTime@PAGE
	ldr	d0, [sp, #264]                  ; 8-byte Folded Reload
	str	d0, [x8, _gLastDrawTime@PAGEOFF]
Lloh315:
	adrp	x8, _gFpsWindowDraws@PAGE
	ldr	w9, [x8, _gFpsWindowDraws@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh316:
	adrp	x8, _gDrawMs@PAGE
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Lloh317:
	adrp	x9, lCPI5_16@PAGE
Lloh318:
	ldr	d1, [x9, lCPI5_16@PAGEOFF]
	fmul	d2, d8, d1
Lloh319:
	adrp	x9, lCPI5_17@PAGE
Lloh320:
	ldr	d3, [x9, lCPI5_17@PAGEOFF]
	fmadd	d2, d0, d3, d2
	fcmp	d0, #0.0
	fcsel	d0, d2, d8, gt
	str	d0, [x8, _gDrawMs@PAGEOFF]
Lloh321:
	adrp	x8, _gDrawClearMs@PAGE
	ldr	d0, [x8, _gDrawClearMs@PAGEOFF]
Lloh322:
	adrp	x9, _gLastClearMs@PAGE
Lloh323:
	ldr	d2, [x9, _gLastClearMs@PAGEOFF]
	fmul	d4, d2, d1
	fmadd	d4, d0, d3, d4
	fcmp	d0, #0.0
	fcsel	d0, d4, d2, gt
	str	d0, [x8, _gDrawClearMs@PAGEOFF]
Lloh324:
	adrp	x8, _gDrawRenderMs@PAGE
	ldr	d0, [x8, _gDrawRenderMs@PAGEOFF]
Lloh325:
	adrp	x9, _gLastRenderMs@PAGE
Lloh326:
	ldr	d2, [x9, _gLastRenderMs@PAGEOFF]
	fmul	d4, d2, d1
	fmadd	d4, d0, d3, d4
	fcmp	d0, #0.0
	fcsel	d0, d4, d2, gt
	str	d0, [x8, _gDrawRenderMs@PAGEOFF]
Lloh327:
	adrp	x8, _gDrawPresentMs@PAGE
	ldr	d0, [x8, _gDrawPresentMs@PAGEOFF]
Lloh328:
	adrp	x9, _gLastPresentMs@PAGE
Lloh329:
	ldr	d2, [x9, _gLastPresentMs@PAGEOFF]
	fmul	d1, d2, d1
	fmadd	d1, d0, d3, d1
	fcmp	d0, #0.0
	fcsel	d0, d1, d2, gt
	str	d0, [x8, _gDrawPresentMs@PAGEOFF]
Ltmp511:
Lloh330:
	adrp	x0, _gRenderLock@PAGE
Lloh331:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp512:
LBB5_420:
Ltmp513:
	mov	x0, x27
	bl	_objc_release
Ltmp514:
; %bb.421:
	ldur	x8, [x29, #-160]
Lloh332:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh333:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh334:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_423
; %bb.422:
	add	sp, sp, #1328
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
LBB5_423:
	bl	___stack_chk_fail
LBB5_424:
Ltmp515:
LBB5_425:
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
	.loh AdrpAdrp	Lloh62, Lloh64
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpAdrp	Lloh90, Lloh92
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpAdrp	Lloh88, Lloh90
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdrp	Lloh86, Lloh88
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpAdrp	Lloh84, Lloh86
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpAdd	Lloh79, Lloh80
	.loh AdrpLdrGotLdr	Lloh77, Lloh78, Lloh83
	.loh AdrpLdrGotLdr	Lloh75, Lloh76, Lloh82
	.loh AdrpLdrGotLdr	Lloh73, Lloh74, Lloh81
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpAdrp	Lloh96, Lloh98
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpAdd	Lloh112, Lloh113
	.loh AdrpAdd	Lloh114, Lloh115
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpAdd	Lloh118, Lloh119
	.loh AdrpAdd	Lloh120, Lloh121
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpAdd	Lloh126, Lloh127
	.loh AdrpAdd	Lloh128, Lloh129
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpAdd	Lloh132, Lloh133
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpAdd	Lloh138, Lloh139
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpAdd	Lloh142, Lloh143
	.loh AdrpAdd	Lloh144, Lloh145
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpAdd	Lloh148, Lloh149
	.loh AdrpAdd	Lloh150, Lloh151
	.loh AdrpAdd	Lloh152, Lloh153
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpAdd	Lloh156, Lloh157
	.loh AdrpAdd	Lloh158, Lloh159
	.loh AdrpAdd	Lloh160, Lloh161
	.loh AdrpAdd	Lloh162, Lloh163
	.loh AdrpAdd	Lloh164, Lloh165
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpAdd	Lloh168, Lloh169
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpAdd	Lloh172, Lloh173
	.loh AdrpAdd	Lloh174, Lloh175
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpAdd	Lloh194, Lloh195
	.loh AdrpAdd	Lloh192, Lloh193
	.loh AdrpAdd	Lloh190, Lloh191
	.loh AdrpAdd	Lloh198, Lloh199
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpAdd	Lloh200, Lloh201
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpAdd	Lloh206, Lloh207
	.loh AdrpAdd	Lloh210, Lloh211
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdrGot	Lloh220, Lloh221
	.loh AdrpLdrGot	Lloh218, Lloh219
	.loh AdrpAdd	Lloh222, Lloh223
	.loh AdrpAdd	Lloh224, Lloh225
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpLdrGot	Lloh228, Lloh229
	.loh AdrpAdd	Lloh230, Lloh231
	.loh AdrpAdd	Lloh232, Lloh233
	.loh AdrpAdd	Lloh234, Lloh235
	.loh AdrpAdd	Lloh236, Lloh237
	.loh AdrpAdd	Lloh238, Lloh239
	.loh AdrpAdd	Lloh240, Lloh241
	.loh AdrpAdd	Lloh242, Lloh243
	.loh AdrpAdd	Lloh244, Lloh245
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpAdd	Lloh252, Lloh253
	.loh AdrpAdd	Lloh254, Lloh255
	.loh AdrpAdd	Lloh256, Lloh257
	.loh AdrpAdd	Lloh258, Lloh259
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdd	Lloh262, Lloh263
	.loh AdrpAdd	Lloh264, Lloh265
	.loh AdrpAdd	Lloh266, Lloh267
	.loh AdrpAdd	Lloh272, Lloh273
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdrp	Lloh268, Lloh270
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpAdd	Lloh274, Lloh275
	.loh AdrpAdd	Lloh276, Lloh277
	.loh AdrpAdd	Lloh278, Lloh279
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpAdd	Lloh282, Lloh283
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdd	Lloh294, Lloh295
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpAdd	Lloh302, Lloh303
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpAdd	Lloh306, Lloh307
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpAdd	Lloh312, Lloh313
	.loh AdrpAdd	Lloh330, Lloh331
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpAdrp	Lloh325, Lloh328
	.loh AdrpLdr	Lloh325, Lloh326
	.loh AdrpAdrp	Lloh324, Lloh327
	.loh AdrpAdrp	Lloh322, Lloh325
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpAdrp	Lloh321, Lloh324
	.loh AdrpAdrp	Lloh319, Lloh322
	.loh AdrpLdr	Lloh319, Lloh320
	.loh AdrpAdrp	Lloh317, Lloh319
	.loh AdrpLdr	Lloh317, Lloh318
	.loh AdrpAdrp	Lloh316, Lloh321
	.loh AdrpAdrp	Lloh315, Lloh316
	.loh AdrpAdrp	Lloh314, Lloh315
	.loh AdrpLdrGotLdr	Lloh332, Lloh333, Lloh334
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
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp7-Ltmp4                    ;   Call between Ltmp4 and Ltmp7
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp8-Ltmp7                    ;   Call between Ltmp7 and Ltmp8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp8-Lfunc_begin0             ; >> Call Site 6 <<
	.uleb128 Ltmp13-Ltmp8                   ;   Call between Ltmp8 and Ltmp13
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp315-Ltmp15                 ;   Call between Ltmp15 and Ltmp315
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp315-Lfunc_begin0           ; >> Call Site 10 <<
	.uleb128 Ltmp268-Ltmp315                ;   Call between Ltmp315 and Ltmp268
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp269-Lfunc_begin0           ; >> Call Site 11 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp271-Lfunc_begin0           ; >> Call Site 12 <<
	.uleb128 Ltmp274-Ltmp271                ;   Call between Ltmp271 and Ltmp274
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp275-Lfunc_begin0           ; >> Call Site 13 <<
	.uleb128 Ltmp276-Ltmp275                ;   Call between Ltmp275 and Ltmp276
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp277-Lfunc_begin0           ; >> Call Site 14 <<
	.uleb128 Ltmp280-Ltmp277                ;   Call between Ltmp277 and Ltmp280
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp281-Lfunc_begin0           ; >> Call Site 15 <<
	.uleb128 Ltmp282-Ltmp281                ;   Call between Ltmp281 and Ltmp282
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp283-Lfunc_begin0           ; >> Call Site 16 <<
	.uleb128 Ltmp286-Ltmp283                ;   Call between Ltmp283 and Ltmp286
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp287-Lfunc_begin0           ; >> Call Site 17 <<
	.uleb128 Ltmp288-Ltmp287                ;   Call between Ltmp287 and Ltmp288
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin0           ; >> Call Site 18 <<
	.uleb128 Ltmp300-Ltmp289                ;   Call between Ltmp289 and Ltmp300
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp301-Lfunc_begin0           ; >> Call Site 19 <<
	.uleb128 Ltmp304-Ltmp301                ;   Call between Ltmp301 and Ltmp304
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp305-Lfunc_begin0           ; >> Call Site 20 <<
	.uleb128 Ltmp203-Ltmp305                ;   Call between Ltmp305 and Ltmp203
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp203-Lfunc_begin0           ; >> Call Site 21 <<
	.uleb128 Ltmp323-Ltmp203                ;   Call between Ltmp203 and Ltmp323
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp323-Lfunc_begin0           ; >> Call Site 22 <<
	.uleb128 Ltmp328-Ltmp323                ;   Call between Ltmp323 and Ltmp328
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp329-Lfunc_begin0           ; >> Call Site 23 <<
	.uleb128 Ltmp330-Ltmp329                ;   Call between Ltmp329 and Ltmp330
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp331-Lfunc_begin0           ; >> Call Site 24 <<
	.uleb128 Ltmp334-Ltmp331                ;   Call between Ltmp331 and Ltmp334
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp335-Lfunc_begin0           ; >> Call Site 25 <<
	.uleb128 Ltmp336-Ltmp335                ;   Call between Ltmp335 and Ltmp336
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp337-Lfunc_begin0           ; >> Call Site 26 <<
	.uleb128 Ltmp346-Ltmp337                ;   Call between Ltmp337 and Ltmp346
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp347-Lfunc_begin0           ; >> Call Site 27 <<
	.uleb128 Ltmp350-Ltmp347                ;   Call between Ltmp347 and Ltmp350
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp362-Ltmp351                ;   Call between Ltmp351 and Ltmp362
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp363-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp364-Ltmp363                ;   Call between Ltmp363 and Ltmp364
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 30 <<
	.uleb128 Ltmp137-Ltmp20                 ;   Call between Ltmp20 and Ltmp137
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp138-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp139-Ltmp138                ;   Call between Ltmp138 and Ltmp139
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp140-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp143-Ltmp140                ;   Call between Ltmp140 and Ltmp143
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp144-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp146-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp149-Ltmp146                ;   Call between Ltmp146 and Ltmp149
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp150-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp152-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp155-Ltmp152                ;   Call between Ltmp152 and Ltmp155
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp156-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp157-Ltmp156                ;   Call between Ltmp156 and Ltmp157
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp158-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp173-Ltmp158                ;   Call between Ltmp158 and Ltmp173
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp174-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp177-Ltmp174                ;   Call between Ltmp174 and Ltmp177
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp178-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp195-Ltmp178                ;   Call between Ltmp178 and Ltmp195
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp365-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp368-Ltmp365                ;   Call between Ltmp365 and Ltmp368
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp369-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp372-Ltmp369                ;   Call between Ltmp369 and Ltmp372
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp373-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp374-Ltmp373                ;   Call between Ltmp373 and Ltmp374
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp375-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp378-Ltmp375                ;   Call between Ltmp375 and Ltmp378
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp379-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp380-Ltmp379                ;   Call between Ltmp379 and Ltmp380
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp381-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp384-Ltmp381                ;   Call between Ltmp381 and Ltmp384
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp385-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp386-Ltmp385                ;   Call between Ltmp385 and Ltmp386
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp387-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp394-Ltmp387                ;   Call between Ltmp387 and Ltmp394
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp395-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp396-Ltmp395                ;   Call between Ltmp395 and Ltmp396
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp397-Lfunc_begin0           ; >> Call Site 50 <<
	.uleb128 Ltmp400-Ltmp397                ;   Call between Ltmp397 and Ltmp400
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp401-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp404-Ltmp401                ;   Call between Ltmp401 and Ltmp404
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp405-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp406-Ltmp405                ;   Call between Ltmp405 and Ltmp406
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp408-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp459-Ltmp408                ;   Call between Ltmp408 and Ltmp459
	.uleb128 Ltmp460-Lfunc_begin0           ;     jumps to Ltmp460
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp461-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp476-Ltmp461                ;   Call between Ltmp461 and Ltmp476
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin0            ; >> Call Site 55 <<
	.uleb128 Ltmp29-Ltmp22                  ;   Call between Ltmp22 and Ltmp29
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp30-Lfunc_begin0            ; >> Call Site 56 <<
	.uleb128 Ltmp31-Ltmp30                  ;   Call between Ltmp30 and Ltmp31
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp32-Lfunc_begin0            ; >> Call Site 57 <<
	.uleb128 Ltmp35-Ltmp32                  ;   Call between Ltmp32 and Ltmp35
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp36-Lfunc_begin0            ; >> Call Site 58 <<
	.uleb128 Ltmp37-Ltmp36                  ;   Call between Ltmp36 and Ltmp37
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp38-Lfunc_begin0            ; >> Call Site 59 <<
	.uleb128 Ltmp41-Ltmp38                  ;   Call between Ltmp38 and Ltmp41
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp42-Lfunc_begin0            ; >> Call Site 60 <<
	.uleb128 Ltmp43-Ltmp42                  ;   Call between Ltmp42 and Ltmp43
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin0            ; >> Call Site 61 <<
	.uleb128 Ltmp47-Ltmp44                  ;   Call between Ltmp44 and Ltmp47
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp48-Lfunc_begin0            ; >> Call Site 62 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp50-Lfunc_begin0            ; >> Call Site 63 <<
	.uleb128 Ltmp53-Ltmp50                  ;   Call between Ltmp50 and Ltmp53
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp54-Lfunc_begin0            ; >> Call Site 64 <<
	.uleb128 Ltmp55-Ltmp54                  ;   Call between Ltmp54 and Ltmp55
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp56-Lfunc_begin0            ; >> Call Site 65 <<
	.uleb128 Ltmp111-Ltmp56                 ;   Call between Ltmp56 and Ltmp111
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp112-Lfunc_begin0           ; >> Call Site 66 <<
	.uleb128 Ltmp115-Ltmp112                ;   Call between Ltmp112 and Ltmp115
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp116-Lfunc_begin0           ; >> Call Site 67 <<
	.uleb128 Ltmp133-Ltmp116                ;   Call between Ltmp116 and Ltmp133
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin0           ; >> Call Site 68 <<
	.uleb128 Ltmp204-Ltmp133                ;   Call between Ltmp133 and Ltmp204
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp204-Lfunc_begin0           ; >> Call Site 69 <<
	.uleb128 Ltmp215-Ltmp204                ;   Call between Ltmp204 and Ltmp215
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp216-Lfunc_begin0           ; >> Call Site 70 <<
	.uleb128 Ltmp219-Ltmp216                ;   Call between Ltmp216 and Ltmp219
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp220-Lfunc_begin0           ; >> Call Site 71 <<
	.uleb128 Ltmp223-Ltmp220                ;   Call between Ltmp220 and Ltmp223
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp224-Lfunc_begin0           ; >> Call Site 72 <<
	.uleb128 Ltmp227-Ltmp224                ;   Call between Ltmp224 and Ltmp227
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp228-Lfunc_begin0           ; >> Call Site 73 <<
	.uleb128 Ltmp229-Ltmp228                ;   Call between Ltmp228 and Ltmp229
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp230-Lfunc_begin0           ; >> Call Site 74 <<
	.uleb128 Ltmp233-Ltmp230                ;   Call between Ltmp230 and Ltmp233
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp234-Lfunc_begin0           ; >> Call Site 75 <<
	.uleb128 Ltmp235-Ltmp234                ;   Call between Ltmp234 and Ltmp235
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp238-Lfunc_begin0           ; >> Call Site 76 <<
	.uleb128 Ltmp241-Ltmp238                ;   Call between Ltmp238 and Ltmp241
	.uleb128 Ltmp242-Lfunc_begin0           ;     jumps to Ltmp242
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp243-Lfunc_begin0           ; >> Call Site 77 <<
	.uleb128 Ltmp254-Ltmp243                ;   Call between Ltmp243 and Ltmp254
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp255-Lfunc_begin0           ; >> Call Site 78 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp259-Lfunc_begin0           ; >> Call Site 79 <<
	.uleb128 Ltmp260-Ltmp259                ;   Call between Ltmp259 and Ltmp260
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp164-Lfunc_begin0           ; >> Call Site 80 <<
	.uleb128 Ltmp165-Ltmp164                ;   Call between Ltmp164 and Ltmp165
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp166-Lfunc_begin0           ; >> Call Site 81 <<
	.uleb128 Ltmp189-Ltmp166                ;   Call between Ltmp166 and Ltmp189
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp190-Lfunc_begin0           ; >> Call Site 82 <<
	.uleb128 Ltmp191-Ltmp190                ;   Call between Ltmp190 and Ltmp191
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin0            ; >> Call Site 83 <<
	.uleb128 Ltmp61-Ltmp58                  ;   Call between Ltmp58 and Ltmp61
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp62-Lfunc_begin0            ; >> Call Site 84 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp64-Lfunc_begin0            ; >> Call Site 85 <<
	.uleb128 Ltmp71-Ltmp64                  ;   Call between Ltmp64 and Ltmp71
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp72-Lfunc_begin0            ; >> Call Site 86 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin0            ; >> Call Site 87 <<
	.uleb128 Ltmp97-Ltmp74                  ;   Call between Ltmp74 and Ltmp97
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp249-Lfunc_begin0           ; >> Call Site 88 <<
	.uleb128 Ltmp250-Ltmp249                ;   Call between Ltmp249 and Ltmp250
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin0           ; >> Call Site 89 <<
	.uleb128 Ltmp264-Ltmp261                ;   Call between Ltmp261 and Ltmp264
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp104-Lfunc_begin0           ; >> Call Site 90 <<
	.uleb128 Ltmp105-Ltmp104                ;   Call between Ltmp104 and Ltmp105
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin0           ; >> Call Site 91 <<
	.uleb128 Ltmp125-Ltmp106                ;   Call between Ltmp106 and Ltmp125
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp126-Lfunc_begin0           ; >> Call Site 92 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin0           ; >> Call Site 93 <<
	.uleb128 Ltmp129-Ltmp128                ;   Call between Ltmp128 and Ltmp129
	.uleb128 Ltmp407-Lfunc_begin0           ;     jumps to Ltmp407
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp129-Lfunc_begin0           ; >> Call Site 94 <<
	.uleb128 Ltmp477-Ltmp129                ;   Call between Ltmp129 and Ltmp477
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp477-Lfunc_begin0           ; >> Call Site 95 <<
	.uleb128 Ltmp514-Ltmp477                ;   Call between Ltmp477 and Ltmp514
	.uleb128 Ltmp515-Lfunc_begin0           ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp514-Lfunc_begin0           ; >> Call Site 96 <<
	.uleb128 Lfunc_end0-Ltmp514             ;   Call between Ltmp514 and Lfunc_end0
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
Ltmp1592:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1592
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
Lloh335:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh336:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Lloh337:
	adrp	x20, l__unnamed_cfstring_@PAGE
Lloh338:
	add	x20, x20, l__unnamed_cfstring_@PAGEOFF
	tbz	w0, #0, LBB7_2
; %bb.1:
Lloh339:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh340:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
	csel	x20, x20, x19, eq
LBB7_2:
	mov	x0, x20
	bl	_objc_retain
Lloh341:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh342:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh343:
	adrp	x2, l__unnamed_cfstring_.11@PAGE
Lloh344:
	add	x2, x2, l__unnamed_cfstring_.11@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB7_4
; %bb.3:
Lloh345:
	adrp	x2, l__unnamed_cfstring_.16@PAGE
Lloh346:
	add	x2, x2, l__unnamed_cfstring_.16@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbz	w0, #0, LBB7_9
LBB7_4:
Lloh347:
	adrp	x22, l__unnamed_cfstring_.19@PAGE
Lloh348:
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
Lloh349:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh350:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	ldr	x8, [x20, _gRecordMode@PAGEOFF]
	str	x0, [x20, _gRecordMode@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x20, _gRecordMode@PAGEOFF]
	str	x8, [sp]
Lloh351:
	adrp	x0, l__unnamed_cfstring_.27@PAGE
Lloh352:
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
	tbz	x16, #62, Ltmp1593
	brk	#0xc471
Ltmp1593:
	b	_objc_release
LBB7_9:
Lloh353:
	adrp	x22, l__unnamed_cfstring_.19@PAGE
Lloh354:
	add	x22, x22, l__unnamed_cfstring_.19@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB7_5
; %bb.10:
Lloh355:
	adrp	x2, l__unnamed_cfstring_.22@PAGE
Lloh356:
	add	x2, x2, l__unnamed_cfstring_.22@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Lloh357:
	adrp	x22, l__unnamed_cfstring_@PAGE
Lloh358:
	add	x22, x22, l__unnamed_cfstring_@PAGEOFF
	tbnz	w0, #0, LBB7_5
; %bb.11:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	b	LBB7_5
	.loh AdrpAdd	Lloh337, Lloh338
	.loh AdrpLdr	Lloh335, Lloh336
	.loh AdrpLdr	Lloh339, Lloh340
	.loh AdrpAdd	Lloh343, Lloh344
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpAdd	Lloh345, Lloh346
	.loh AdrpAdd	Lloh347, Lloh348
	.loh AdrpAdd	Lloh351, Lloh352
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpAdd	Lloh353, Lloh354
	.loh AdrpAdd	Lloh357, Lloh358
	.loh AdrpAdd	Lloh355, Lloh356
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
Lloh359:
	adrp	x8, _gScreenRemote@PAGE
Lloh360:
	ldr	x0, [x8, _gScreenRemote@PAGEOFF]
	adrp	x23, _gRecordMode@PAGE
Lloh361:
	adrp	x22, l__unnamed_cfstring_@PAGE
Lloh362:
	add	x22, x22, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB8_4
; %bb.1:
Ltmp516:
Lloh363:
	adrp	x1, l_.str.442@PAGE
Lloh364:
	add	x1, x1, l_.str.442@PAGEOFF
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp517:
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
Lloh365:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh366:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh367:
	adrp	x2, l__unnamed_cfstring_.19@PAGE
Lloh368:
	add	x2, x2, l__unnamed_cfstring_.19@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB8_7
; %bb.6:
Lloh369:
	adrp	x2, l__unnamed_cfstring_.11@PAGE
Lloh370:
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
Lloh371:
	adrp	x2, l__unnamed_cfstring_.16@PAGE
Lloh372:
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
Lloh373:
	adrp	x0, _gRenderLock@PAGE
Lloh374:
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
Lloh375:
	adrp	x8, _gActiveScene@PAGE
Lloh376:
	ldr	x8, [x8, _gActiveScene@PAGEOFF]
	cbz	x8, LBB8_15
; %bb.14:
	adrp	x8, _gNeedsDraw@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gNeedsDraw@PAGEOFF]
LBB8_15:
Lloh377:
	adrp	x0, _gRenderLock@PAGE
Lloh378:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	orr	w8, w20, w25
	cmp	w8, #1
	b.ne	LBB8_25
; %bb.16:
Lloh379:
	adrp	x0, _gExecLock@PAGE
Lloh380:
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
Ltmp519:
	mov	w8, #1                          ; =0x1
	str	x8, [sp]
Lloh381:
	adrp	x1, l_.str.446@PAGE
Lloh382:
	add	x1, x1, l_.str.446@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp520:
; %bb.20:
	ldr	x0, [x20, _gLayerRemote@PAGEOFF]
Lloh383:
	adrp	x1, l_.str.447@PAGE
Lloh384:
	add	x1, x1, l_.str.447@PAGEOFF
	b	LBB8_22
LBB8_21:
Lloh385:
	adrp	x1, l_.str.446@PAGE
Lloh386:
	add	x1, x1, l_.str.446@PAGEOFF
LBB8_22:
Ltmp521:
	str	xzr, [sp]
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp522:
LBB8_23:
Lloh387:
	adrp	x0, _gExecLock@PAGE
Lloh388:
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
Lloh389:
	adrp	x0, l__unnamed_cfstring_.445@PAGE
Lloh390:
	add	x0, x0, l__unnamed_cfstring_.445@PAGEOFF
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
Ltmp523:
	cmp	w1, #1
	b.ne	LBB8_30
; %bb.27:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_23
LBB8_28:
Ltmp518:
	cmp	w1, #1
	b.ne	LBB8_30
; %bb.29:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	tbz	w19, #0, LBB8_3
	b	LBB8_5
LBB8_30:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh361, Lloh362
	.loh AdrpLdr	Lloh359, Lloh360
	.loh AdrpAdd	Lloh363, Lloh364
	.loh AdrpAdd	Lloh367, Lloh368
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpAdd	Lloh369, Lloh370
	.loh AdrpAdd	Lloh371, Lloh372
	.loh AdrpAdd	Lloh373, Lloh374
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpAdd	Lloh377, Lloh378
	.loh AdrpAdd	Lloh379, Lloh380
	.loh AdrpAdd	Lloh381, Lloh382
	.loh AdrpAdd	Lloh383, Lloh384
	.loh AdrpAdd	Lloh385, Lloh386
	.loh AdrpAdd	Lloh387, Lloh388
	.loh AdrpAdd	Lloh389, Lloh390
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
	.uleb128 Ltmp516-Lfunc_begin1           ; >> Call Site 1 <<
	.uleb128 Ltmp517-Ltmp516                ;   Call between Ltmp516 and Ltmp517
	.uleb128 Ltmp518-Lfunc_begin1           ;     jumps to Ltmp518
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp517-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Ltmp519-Ltmp517                ;   Call between Ltmp517 and Ltmp519
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp519-Lfunc_begin1           ; >> Call Site 3 <<
	.uleb128 Ltmp522-Ltmp519                ;   Call between Ltmp519 and Ltmp522
	.uleb128 Ltmp523-Lfunc_begin1           ;     jumps to Ltmp523
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp522-Lfunc_begin1           ; >> Call Site 4 <<
	.uleb128 Lfunc_end1-Ltmp522             ;   Call between Ltmp522 and Lfunc_end1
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
Ltmp1594:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1594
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
Lloh391:
	adrp	x8, _gRecordMode@PAGE
Lloh392:
	ldr	x8, [x8, _gRecordMode@PAGEOFF]
Lloh393:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh394:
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
	tbz	x16, #62, Ltmp1595
	brk	#0xc471
Ltmp1595:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh393, Lloh394
	.loh AdrpLdr	Lloh391, Lloh392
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
Lloh395:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh396:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Lloh397:
	adrp	x23, l__unnamed_cfstring_.30@PAGE
Lloh398:
	add	x23, x23, l__unnamed_cfstring_.30@PAGEOFF
	mov	x22, x23
	tbz	w0, #0, LBB10_2
; %bb.1:
Lloh399:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh400:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
	csel	x22, x23, x19, eq
LBB10_2:
	mov	x0, x22
	bl	_objc_retain
Lloh401:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh402:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh403:
	adrp	x21, l__unnamed_cfstring_.33@PAGE
Lloh404:
	add	x21, x21, l__unnamed_cfstring_.33@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_6
; %bb.3:
Lloh405:
	adrp	x2, l__unnamed_cfstring_.36@PAGE
Lloh406:
	add	x2, x2, l__unnamed_cfstring_.36@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_6
; %bb.4:
Lloh407:
	adrp	x2, l__unnamed_cfstring_.39@PAGE
Lloh408:
	add	x2, x2, l__unnamed_cfstring_.39@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_6
; %bb.5:
Lloh409:
	adrp	x2, l__unnamed_cfstring_.42@PAGE
Lloh410:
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
Lloh411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh412:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	ldr	x8, [x22, _gCaptureProtection@PAGEOFF]
	str	x0, [x22, _gCaptureProtection@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x22, _gCaptureProtection@PAGEOFF]
	str	x8, [sp]
Lloh413:
	adrp	x0, l__unnamed_cfstring_.45@PAGE
Lloh414:
	add	x0, x0, l__unnamed_cfstring_.45@PAGEOFF
	bl	_rl_log
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB10_12
; %bb.9:
Lloh415:
	adrp	x2, l__unnamed_cfstring_.33@PAGE
Lloh416:
	add	x2, x2, l__unnamed_cfstring_.33@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x20, x0
	bl	_sc_capture_protection_undo
	mov	x0, x20
	bl	_sc_apply_capture_protection
	cbnz	w0, LBB10_12
; %bb.10:
	cbz	w20, LBB10_12
; %bb.11:
Lloh417:
	adrp	x0, l__unnamed_cfstring_.48@PAGE
Lloh418:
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
	tbz	x16, #62, Ltmp1596
	brk	#0xc471
Ltmp1596:
	b	_objc_release
	.loh AdrpAdd	Lloh397, Lloh398
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpAdd	Lloh403, Lloh404
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpAdd	Lloh405, Lloh406
	.loh AdrpAdd	Lloh407, Lloh408
	.loh AdrpAdd	Lloh409, Lloh410
	.loh AdrpAdd	Lloh413, Lloh414
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpAdd	Lloh415, Lloh416
	.loh AdrpAdd	Lloh417, Lloh418
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_capture_protection_undo
_sc_capture_protection_undo:            ; @sc_capture_protection_undo
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
Lloh419:
	adrp	x8, _gWin@PAGE
Lloh420:
	ldr	x0, [x8, _gWin@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, _gLayer@PAGE
	ldr	x0, [x23, _gLayer@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.449@PAGE
	cbz	x19, LBB11_3
; %bb.1:
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x22, x0
	cbz	x20, LBB11_4
LBB11_2:
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB11_5
LBB11_3:
	mov	x22, #0                         ; =0x0
	cbnz	x20, LBB11_2
LBB11_4:
	mov	x21, #0                         ; =0x0
LBB11_5:
	adrp	x24, _gCaptureWinSetter@PAGE
	ldrb	w8, [x24, _gCaptureWinSetter@PAGEOFF]
	cmp	w8, #0
	ccmp	x22, #0, #4, ne
	b.eq	LBB11_7
; %bb.6:
Ltmp524:
	str	xzr, [sp]
Lloh421:
	adrp	x1, _gCaptureWinSetter@PAGE
Lloh422:
	add	x1, x1, _gCaptureWinSetter@PAGEOFF
	mov	x0, x22
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp525:
LBB11_7:
	adrp	x22, _gCaptureLayerSetter@PAGE
	ldrb	w8, [x22, _gCaptureLayerSetter@PAGEOFF]
	cbz	w8, LBB11_10
; %bb.8:
	cbz	x21, LBB11_10
; %bb.9:
Ltmp527:
	str	xzr, [sp]
Lloh423:
	adrp	x1, _gCaptureLayerSetter@PAGE
Lloh424:
	add	x1, x1, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp528:
LBB11_10:
	adrp	x21, _gCaptureUsedFilters@PAGE
	ldrb	w8, [x21, _gCaptureUsedFilters@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB11_13
; %bb.11:
	ldr	x0, [x23, _gLayer@PAGEOFF]
	cbz	x0, LBB11_13
; %bb.12:
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh426:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
Ltmp530:
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp531:
LBB11_13:
	mov	w0, #0                          ; =0x0
	bl	_sc_add_secure_field
	strb	wzr, [x24, _gCaptureWinSetter@PAGEOFF]
	strb	wzr, [x22, _gCaptureLayerSetter@PAGEOFF]
	strb	wzr, [x21, _gCaptureUsedFilters@PAGEOFF]
Lloh427:
	adrp	x8, _gCaptureProtectedActive@PAGE
	strb	wzr, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh428:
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
	tbz	x16, #62, Ltmp1597
	brk	#0xc471
Ltmp1597:
	b	_objc_release
LBB11_14:
Ltmp532:
	cmp	w1, #1
	b.ne	LBB11_20
; %bb.15:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_13
LBB11_16:
Ltmp529:
	cmp	w1, #1
	b.ne	LBB11_20
; %bb.17:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_10
LBB11_18:
Ltmp526:
	cmp	w1, #1
	b.ne	LBB11_20
; %bb.19:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_7
LBB11_20:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpAdd	Lloh421, Lloh422
	.loh AdrpAdd	Lloh423, Lloh424
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdrp	Lloh427, Lloh428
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
	.uleb128 Ltmp524-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp524
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp524-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp525-Ltmp524                ;   Call between Ltmp524 and Ltmp525
	.uleb128 Ltmp526-Lfunc_begin2           ;     jumps to Ltmp526
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp527-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp528-Ltmp527                ;   Call between Ltmp527 and Ltmp528
	.uleb128 Ltmp529-Lfunc_begin2           ;     jumps to Ltmp529
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp530-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Ltmp531-Ltmp530                ;   Call between Ltmp530 and Ltmp531
	.uleb128 Ltmp532-Lfunc_begin2           ;     jumps to Ltmp532
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp531-Lfunc_begin2           ; >> Call Site 5 <<
	.uleb128 Lfunc_end2-Ltmp531             ;   Call between Ltmp531 and Lfunc_end2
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
Ltmp1598:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1598
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_apply_capture_protection
_sc_apply_capture_protection:           ; @sc_apply_capture_protection
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #416
	stp	x28, x27, [sp, #320]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #336]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #352]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #368]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #384]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #400]            ; 16-byte Folded Spill
	add	x29, sp, #400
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
Lloh429:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh430:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh431:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x8, _gCaptureProtectedActive@PAGE
	ldrb	w8, [x8, _gCaptureProtectedActive@PAGEOFF]
	tbz	w0, #0, LBB12_4
; %bb.1:
	tbnz	w8, #0, LBB12_7
; %bb.2:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	adrp	x26, _gWin@PAGE
	ldr	x0, [x26, _gWin@PAGEOFF]
	adrp	x28, _gRoot@PAGE
	ldr	x9, [x28, _gRoot@PAGEOFF]
	cmp	w8, #1
	ccmp	x0, #0, #4, eq
	ccmp	x9, #0, #4, ne
	b.ne	LBB12_10
; %bb.3:
	mov	w22, #0                         ; =0x0
	b	LBB12_8
LBB12_4:
	adrp	x9, _gCaptureUsedField@PAGE
	ldrb	w9, [x9, _gCaptureUsedField@PAGEOFF]
	orr	w22, w8, w9
Lloh432:
	adrp	x8, _gCaptureWinSetter@PAGE
	ldrb	w19, [x8, _gCaptureWinSetter@PAGEOFF]
Lloh433:
	adrp	x8, _gCaptureLayerSetter@PAGE
	ldrb	w20, [x8, _gCaptureLayerSetter@PAGEOFF]
Lloh434:
	adrp	x8, _gCaptureUsedFilters@PAGE
	ldrb	w21, [x8, _gCaptureUsedFilters@PAGEOFF]
	bl	_sc_capture_protection_undo
	tbnz	w22, #0, LBB12_6
; %bb.5:
	cmp	w19, #0
	ccmp	w20, #0, #0, eq
	ccmp	w21, #0, #0, eq
	b.eq	LBB12_7
LBB12_6:
Lloh435:
	adrp	x0, l__unnamed_cfstring_.514@PAGE
Lloh436:
	add	x0, x0, l__unnamed_cfstring_.514@PAGEOFF
	bl	_rl_log
LBB12_7:
	mov	w22, #1                         ; =0x1
LBB12_8:
	ldur	x8, [x29, #-96]
Lloh437:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh438:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh439:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB12_117
; %bb.9:
	mov	x0, x22
	ldp	x29, x30, [sp, #400]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #384]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #368]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #352]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #336]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #320]            ; 16-byte Folded Reload
	add	sp, sp, #416
	retab
LBB12_10:
	adrp	x8, _gCaptureProbeDone@PAGE
	ldrb	w9, [x8, _gCaptureProbeDone@PAGEOFF]
	tbnz	w9, #0, LBB12_63
; %bb.11:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCaptureProbeDone@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x28, _gRoot@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh440:
	adrp	x8, _gLayer@PAGE
Lloh441:
	ldr	x0, [x8, _gLayer@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	cbz	x19, LBB12_13
; %bb.12:
Lloh442:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh443:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x22, x0
	b	LBB12_14
LBB12_13:
	mov	x22, #0                         ; =0x0
LBB12_14:
	str	x20, [sp, #128]                 ; 8-byte Folded Spill
	cbz	x20, LBB12_16
; %bb.15:
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh445:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x23, x0
	b	LBB12_17
LBB12_16:
	mov	x23, #0                         ; =0x0
LBB12_17:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	str	x19, [sp, #136]                 ; 8-byte Folded Spill
	cbz	x0, LBB12_19
; %bb.18:
Lloh446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh447:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	bl	_objc_msgSend
	mov	x24, x0
	b	LBB12_20
LBB12_19:
	mov	x24, #0                         ; =0x0
LBB12_20:
	ldr	x0, [x26, _gWin@PAGEOFF]
Lloh448:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.566@PAGE
Lloh449:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.566@PAGEOFF]
Ltmp533:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp534:
; %bb.21:
Ltmp536:
	mov	x19, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp537:
; %bb.22:
	mov	x20, x0
	cbz	x0, LBB12_25
; %bb.23:
Lloh450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh451:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp538:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp539:
; %bb.24:
	mov	x25, x0
	b	LBB12_26
LBB12_25:
	mov	x25, #0                         ; =0x0
LBB12_26:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB12_27:
Lloh452:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.567@PAGE
Lloh453:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.567@PAGEOFF]
Lloh454:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.569@PAGE
Lloh455:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.569@PAGEOFF]
Ltmp541:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp542:
; %bb.28:
Ltmp544:
	mov	x20, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp545:
; %bb.29:
	mov	x21, x0
	cbz	x0, LBB12_32
; %bb.30:
Lloh456:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh457:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp546:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp547:
; %bb.31:
	mov	x19, x0
	b	LBB12_33
LBB12_32:
	mov	x19, #0                         ; =0x0
LBB12_33:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB12_34:
	ldr	x0, [x26, _gWin@PAGEOFF]
Lloh458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh459:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
Ltmp549:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp550:
; %bb.35:
Ltmp552:
	mov	x26, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp553:
; %bb.36:
	mov	x27, x0
	cbz	x0, LBB12_39
; %bb.37:
Lloh460:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh461:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp554:
	mov	x0, x27
	bl	_objc_msgSend
Ltmp555:
; %bb.38:
	mov	x20, x0
	b	LBB12_40
LBB12_39:
	mov	x20, #0                         ; =0x0
LBB12_40:
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
LBB12_41:
	ldr	x0, [x28, _gRoot@PAGEOFF]
Ltmp557:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp558:
; %bb.42:
Ltmp560:
	mov	x21, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp561:
; %bb.43:
	mov	x26, x0
	cbz	x0, LBB12_45
; %bb.44:
Lloh462:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh463:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp562:
	mov	x0, x26
	bl	_objc_msgSend
Ltmp563:
LBB12_45:
	mov	x0, x26
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB12_46:
	mov	x0, x22
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	mov	x0, x23
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	mov	x0, x25
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	mov	x0, x24
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
	mov	x0, x19
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	mov	x0, x20
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Lloh464:
	adrp	x0, l_.str.571@PAGE
Lloh465:
	add	x0, x0, l_.str.571@PAGEOFF
	bl	_rl_cstr
	str	x0, [sp]
Lloh466:
	adrp	x0, l_.str.570@PAGE
Lloh467:
	add	x0, x0, l_.str.570@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Lloh468:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh469:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
	cbz	x0, LBB12_48
; %bb.47:
	str	x0, [sp]
Lloh470:
	adrp	x0, l_.str.572@PAGE
Lloh471:
	add	x0, x0, l_.str.572@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	b	LBB12_49
LBB12_48:
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
LBB12_49:
Lloh472:
	adrp	x0, l_.str.573@PAGE
Lloh473:
	add	x0, x0, l_.str.573@PAGEOFF
	bl	_rl_cstr
	str	x0, [sp]
Lloh474:
	adrp	x0, l_.str.570@PAGE
Lloh475:
	add	x0, x0, l_.str.570@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
Lloh476:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGE
Lloh477:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.580@PAGEOFF]
Lloh478:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh479:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
	mov	x19, #0                         ; =0x0
Lloh480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.599@PAGE
Lloh481:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.599@PAGEOFF]
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.606@PAGE
Lloh483:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.606@PAGEOFF]
	stp	x8, x9, [sp, #152]              ; 16-byte Folded Spill
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh485:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh486:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.590@PAGE
Lloh487:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.590@PAGEOFF]
	stp	x8, x9, [sp, #168]              ; 16-byte Folded Spill
Lloh488:
	adrp	x28, _kCapProbe@PAGE
Lloh489:
	add	x28, x28, _kCapProbe@PAGEOFF
Lloh490:
	adrp	x26, l_.str.712@PAGE
Lloh491:
	add	x26, x26, l_.str.712@PAGEOFF
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
LBB12_50:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB12_54 Depth 2
Lloh492:
	adrp	x8, l___const.sc_probe_capture_candidates.clsNames@PAGE
Lloh493:
	add	x8, x8, l___const.sc_probe_capture_candidates.clsNames@PAGEOFF
	add	x21, x8, x19, lsl #3
	ldr	x20, [sp, #184]                 ; 8-byte Folded Reload
	cmp	x19, #6
	b.eq	LBB12_52
; %bb.51:                               ;   in Loop: Header=BB12_50 Depth=1
	ldr	x0, [x21]
	bl	_rl_class
	mov	x20, x0
LBB12_52:                               ;   in Loop: Header=BB12_50 Depth=1
	cbz	x20, LBB12_60
; %bb.53:                               ;   in Loop: Header=BB12_50 Depth=1
	str	x21, [sp, #200]                 ; 8-byte Folded Spill
Lloh494:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGE
Lloh495:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGEOFF]
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x25, #0                         ; =0x0
Lloh496:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh497:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Lloh498:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.601@PAGE
Lloh499:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.601@PAGEOFF]
LBB12_54:                               ;   Parent Loop BB12_50 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x22, x28, x25
	ldr	x0, [x22]
	bl	_rl_sel
	stp	x20, x0, [sp]
	mov	x0, x26
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	cbz	x0, LBB12_58
; %bb.55:                               ;   in Loop: Header=BB12_54 Depth=2
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x2, [x22]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x0, LBB12_57
; %bb.56:                               ;   in Loop: Header=BB12_54 Depth=2
	mov	x0, x27
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
LBB12_57:                               ;   in Loop: Header=BB12_54 Depth=2
	mov	x0, x22
	bl	_objc_release
LBB12_58:                               ;   in Loop: Header=BB12_54 Depth=2
	add	x25, x25, #8
	cmp	x25, #896
	b.ne	LBB12_54
; %bb.59:                               ;   in Loop: Header=BB12_50 Depth=1
	mov	x0, x27
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
Lloh500:
	adrp	x2, l__unnamed_cfstring_.604@PAGE
Lloh501:
	add	x2, x2, l__unnamed_cfstring_.604@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	bl	_objc_release
	ldr	x21, [sp, #200]                 ; 8-byte Folded Reload
	b	LBB12_61
LBB12_60:                               ;   in Loop: Header=BB12_50 Depth=1
Lloh502:
	adrp	x20, l__unnamed_cfstring_.57@PAGE
Lloh503:
	add	x20, x20, l__unnamed_cfstring_.57@PAGEOFF
LBB12_61:                               ;   in Loop: Header=BB12_50 Depth=1
	ldr	x21, [x21]
	mov	x0, x20
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	cmp	x0, #0
Lloh504:
	adrp	x8, l__unnamed_cfstring_.588@PAGE
Lloh505:
	add	x8, x8, l__unnamed_cfstring_.588@PAGEOFF
	csel	x8, x8, x20, eq
	stp	x21, x8, [sp]
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
Lloh506:
	adrp	x2, l__unnamed_cfstring_.585@PAGE
Lloh507:
	add	x2, x2, l__unnamed_cfstring_.585@PAGEOFF
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	add	x19, x19, #1
	cmp	x19, #7
	b.ne	LBB12_50
; %bb.62:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldp	x26, x25, [sp, #72]             ; 16-byte Folded Reload
	cmp	x26, #0
Lloh508:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh509:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
	csel	x8, x8, x26, eq
	ldp	x9, x27, [sp, #184]             ; 16-byte Folded Reload
	cmp	x9, #0
	cset	w9, ne
Lloh510:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh511:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	stp	x25, x27, [sp, #56]
	ldp	x24, x23, [sp, #88]             ; 16-byte Folded Reload
	stp	x23, x24, [sp, #40]
	ldp	x22, x21, [sp, #104]            ; 16-byte Folded Reload
	stp	x21, x22, [sp, #24]
Lloh512:
	adrp	x2, l__unnamed_cfstring_.593@PAGE
Lloh513:
	add	x2, x2, l__unnamed_cfstring_.593@PAGEOFF
	ldr	x20, [sp, #120]                 ; 8-byte Folded Reload
	stp	x9, x20, [sp, #8]
	str	x8, [sp]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x19, _gCaptureProbeSummary@PAGE
	ldr	x8, [x19, _gCaptureProbeSummary@PAGEOFF]
	str	x0, [x19, _gCaptureProbeSummary@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x19, _gCaptureProbeSummary@PAGEOFF]
	str	x8, [sp]
Lloh514:
	adrp	x0, l__unnamed_cfstring_.596@PAGE
Lloh515:
	add	x0, x0, l__unnamed_cfstring_.596@PAGEOFF
	bl	_rl_log
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB12_63:
	bl	_sc_capture_method_norm
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh516:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh517:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh518:
	adrp	x2, l__unnamed_cfstring_.51@PAGE
Lloh519:
	add	x2, x2, l__unnamed_cfstring_.51@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x21, x0
	tbnz	w0, #0, LBB12_67
; %bb.64:
Lloh520:
	adrp	x2, l__unnamed_cfstring_.441@PAGE
Lloh521:
	add	x2, x2, l__unnamed_cfstring_.441@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB12_67
; %bb.65:
Lloh522:
	adrp	x2, l__unnamed_cfstring_.517@PAGE
Lloh523:
	add	x2, x2, l__unnamed_cfstring_.517@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB12_67
; %bb.66:
Lloh524:
	adrp	x2, l__unnamed_cfstring_.520@PAGE
Lloh525:
	add	x2, x2, l__unnamed_cfstring_.520@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbz	w0, #0, LBB12_112
LBB12_67:
	mov	w26, #1                         ; =0x1
LBB12_68:
Lloh526:
	adrp	x2, l__unnamed_cfstring_.526@PAGE
Lloh527:
	add	x2, x2, l__unnamed_cfstring_.526@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB12_70
; %bb.69:
Lloh528:
	adrp	x2, l__unnamed_cfstring_.529@PAGE
Lloh529:
	add	x2, x2, l__unnamed_cfstring_.529@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbz	w0, #0, LBB12_71
LBB12_70:
	mov	w24, #1                         ; =0x1
	tbz	w21, #0, LBB12_72
	b	LBB12_74
LBB12_71:
Lloh530:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh531:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x24, x0
	tbnz	w21, #0, LBB12_74
LBB12_72:
Lloh532:
	adrp	x2, l__unnamed_cfstring_.532@PAGE
Lloh533:
	add	x2, x2, l__unnamed_cfstring_.532@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB12_74
; %bb.73:
Lloh534:
	adrp	x2, l__unnamed_cfstring_.535@PAGE
Lloh535:
	add	x2, x2, l__unnamed_cfstring_.535@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbz	w0, #0, LBB12_110
LBB12_74:
	mov	w23, #1                         ; =0x1
LBB12_75:
Lloh536:
	adrp	x2, l__unnamed_cfstring_.538@PAGE
Lloh537:
	add	x2, x2, l__unnamed_cfstring_.538@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	tbz	w0, #0, LBB12_77
; %bb.76:
	mov	w22, #1                         ; =0x1
	b	LBB12_78
LBB12_77:
Lloh538:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh539:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x22, x0
LBB12_78:
Lloh540:
	adrp	x8, _gWin@PAGE
Lloh541:
	ldr	x0, [x8, _gWin@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh542:
	adrp	x8, _gLayer@PAGE
Lloh543:
	ldr	x0, [x8, _gLayer@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x20, LBB12_81
; %bb.79:
Lloh544:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh545:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x27, x0
	cbz	x21, LBB12_82
LBB12_80:
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x25, x0
	b	LBB12_83
LBB12_81:
	mov	x27, #0                         ; =0x0
	cbnz	x21, LBB12_80
LBB12_82:
	mov	x25, #0                         ; =0x0
LBB12_83:
	adrp	x8, _gCaptureMethod@PAGE
	strb	wzr, [x8, _gCaptureMethod@PAGEOFF]
	cbz	w26, LBB12_93
; %bb.84:
Lloh548:
	adrp	x1, _gCaptureWinSetter@PAGE
Lloh549:
	add	x1, x1, _gCaptureWinSetter@PAGEOFF
	mov	x0, x27
	bl	_sc_find_bool_setter
	cbz	w0, LBB12_93
; %bb.85:
	mov	w28, #1                         ; =0x1
Ltmp565:
	str	x28, [sp]
Lloh550:
	adrp	x26, _gCaptureWinSetter@PAGE
Lloh551:
	add	x26, x26, _gCaptureWinSetter@PAGEOFF
	mov	x0, x27
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp566:
LBB12_86:
Ltmp570:
Lloh552:
	adrp	x0, l_.str.540@PAGE
Lloh553:
	add	x0, x0, l_.str.540@PAGEOFF
	bl	_rl_sel
Ltmp571:
; %bb.87:
Ltmp572:
	str	x0, [sp]
Lloh554:
	adrp	x1, l_.str.539@PAGE
Lloh555:
	add	x1, x1, l_.str.539@PAGEOFF
	mov	x0, x27
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp573:
; %bb.88:
	tbnz	w0, #0, LBB12_111
; %bb.89:
Ltmp576:
Lloh556:
	adrp	x0, l_.str.541@PAGE
Lloh557:
	add	x0, x0, l_.str.541@PAGEOFF
	bl	_rl_sel
Ltmp577:
; %bb.90:
Ltmp578:
	str	x0, [sp]
Lloh558:
	adrp	x1, l_.str.539@PAGE
Lloh559:
	add	x1, x1, l_.str.539@PAGEOFF
	mov	x0, x27
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp579:
; %bb.91:
	tbnz	w0, #0, LBB12_113
LBB12_92:
	mov	w27, #0                         ; =0x0
	b	LBB12_115
LBB12_93:
	mov	w27, #0                         ; =0x0
	mov	w28, #0                         ; =0x0
LBB12_94:
	cbz	w24, LBB12_100
; %bb.95:
Ltmp587:
Lloh560:
	adrp	x1, _gCaptureLayerSetter@PAGE
Lloh561:
	add	x1, x1, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x25
	bl	_sc_find_bool_setter
Ltmp588:
; %bb.96:
	cbz	w0, LBB12_100
; %bb.97:
	mov	w26, #1                         ; =0x1
Ltmp589:
	str	x26, [sp]
Lloh562:
	adrp	x24, _gCaptureLayerSetter@PAGE
Lloh563:
	add	x24, x24, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x25
	mov	x1, x24
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp590:
LBB12_98:
	adrp	x8, _gCaptureLayerSetter@PAGE
	ldrb	w8, [x8, _gCaptureLayerSetter@PAGEOFF]
	cbz	w8, LBB12_101
; %bb.99:
	str	x24, [sp]
Lloh564:
	adrp	x2, l_.str.546@PAGE
Lloh565:
	add	x2, x2, l_.str.546@PAGEOFF
	sub	x24, x29, #192
	sub	x0, x29, #192
	mov	w1, #96                         ; =0x60
	bl	_snprintf
	sub	x0, x29, #192
	bl	_sc_append_capture_method
Ltmp594:
	str	x24, [sp]
Lloh566:
	adrp	x0, l__unnamed_cfstring_.489@PAGE
Lloh567:
	add	x0, x0, l__unnamed_cfstring_.489@PAGEOFF
	bl	_rl_log
Ltmp595:
	b	LBB12_101
LBB12_100:
	mov	x26, x28
LBB12_101:
	cbz	w23, LBB12_105
; %bb.102:
Ltmp596:
	mov	w0, #1                          ; =0x1
	bl	_sc_add_secure_field
Ltmp597:
; %bb.103:
	adrp	x8, _gCaptureUsedField@PAGE
	ldrb	w8, [x8, _gCaptureUsedField@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB12_105
; %bb.104:
Lloh568:
	adrp	x8, _gCaptureFieldInfo@PAGE
Lloh569:
	add	x8, x8, _gCaptureFieldInfo@PAGEOFF
	ldrb	w9, [x8]
Lloh570:
	adrp	x10, l_.str.547@PAGE
Lloh571:
	add	x10, x10, l_.str.547@PAGEOFF
	cmp	w9, #0
	csel	x0, x10, x8, eq
	bl	_sc_append_capture_method
	adrp	x8, _gCaptureReparented@PAGE
	ldrb	w8, [x8, _gCaptureReparented@PAGEOFF]
Lloh572:
	adrp	x9, l_.str.549@PAGE
Lloh573:
	add	x9, x9, l_.str.549@PAGEOFF
Lloh574:
	adrp	x10, l_.str.548@PAGE
Lloh575:
	add	x10, x10, l_.str.548@PAGEOFF
	cmp	w8, #0
	csel	x0, x10, x9, ne
	bl	_sc_append_capture_method
	mov	w26, #1                         ; =0x1
LBB12_105:
Lloh576:
	adrp	x8, _gLayer@PAGE
Lloh577:
	ldr	x0, [x8, _gLayer@PAGEOFF]
	cmp	x0, #0
	csel	w8, wzr, w22, eq
	cmp	w8, #1
	b.ne	LBB12_108
; %bb.106:
Lloh578:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.451@PAGE
Lloh579:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.451@PAGEOFF]
Ltmp598:
Lloh580:
	adrp	x2, l__unnamed_nsarray_@PAGE
Lloh581:
	add	x2, x2, l__unnamed_nsarray_@PAGEOFF
	bl	_objc_msgSend
Ltmp599:
; %bb.107:
	adrp	x8, _gCaptureUsedFilters@PAGE
	mov	w26, #1                         ; =0x1
	strb	w26, [x8, _gCaptureUsedFilters@PAGEOFF]
Lloh582:
	adrp	x0, l_.str.550@PAGE
Lloh583:
	add	x0, x0, l_.str.550@PAGEOFF
	bl	_sc_append_capture_method
Ltmp600:
Lloh584:
	adrp	x0, l__unnamed_cfstring_.553@PAGE
Lloh585:
	add	x0, x0, l__unnamed_cfstring_.553@PAGEOFF
	bl	_rl_log
Ltmp601:
	b	LBB12_109
LBB12_108:
	cbz	w26, LBB12_146
LBB12_109:
	mov	w22, #1                         ; =0x1
	adrp	x8, _gCaptureProtectedActive@PAGE
	strb	w22, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh586:
	adrp	x23, l_.str.561@PAGE
Lloh587:
	add	x23, x23, l_.str.561@PAGEOFF
	b	LBB12_147
LBB12_110:
Lloh588:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh589:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x23, x0
	b	LBB12_75
LBB12_111:
Ltmp574:
Lloh590:
	adrp	x1, l_.str.540@PAGE
Lloh591:
	add	x1, x1, l_.str.540@PAGEOFF
	mov	x0, x27
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp575:
	b	LBB12_114
LBB12_112:
Lloh592:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh593:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x26, x0
	b	LBB12_68
LBB12_113:
Ltmp580:
Lloh594:
	adrp	x1, l_.str.541@PAGE
Lloh595:
	add	x1, x1, l_.str.541@PAGEOFF
	mov	x0, x27
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp581:
LBB12_114:
	mov	x27, x0
LBB12_115:
	adrp	x8, _gCaptureWinSetter@PAGE
	ldrb	w8, [x8, _gCaptureWinSetter@PAGEOFF]
	cbz	w8, LBB12_94
; %bb.116:
	and	x8, x27, #0x1
	stp	x26, x8, [sp]
Lloh596:
	adrp	x2, l_.str.542@PAGE
Lloh597:
	add	x2, x2, l_.str.542@PAGEOFF
	sub	x26, x29, #192
	sub	x0, x29, #192
	mov	w1, #96                         ; =0x60
	bl	_snprintf
	sub	x0, x29, #192
	bl	_sc_append_capture_method
Ltmp585:
	str	x26, [sp]
Lloh598:
	adrp	x0, l__unnamed_cfstring_.545@PAGE
Lloh599:
	add	x0, x0, l__unnamed_cfstring_.545@PAGEOFF
	bl	_rl_log
Ltmp586:
	b	LBB12_94
LBB12_117:
	bl	___stack_chk_fail
LBB12_118:
Ltmp591:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB12_155
; %bb.119:
Ltmp592:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_sc_apply_capture_protection.cold.3
Ltmp593:
; %bb.120:
	mov	x26, x28
	b	LBB12_98
LBB12_121:
Ltmp567:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB12_155
; %bb.122:
Ltmp568:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_sc_apply_capture_protection.cold.1
Ltmp569:
; %bb.123:
	mov	w28, #0                         ; =0x0
	b	LBB12_86
LBB12_124:
Ltmp559:
	b	LBB12_129
LBB12_125:
Ltmp551:
	b	LBB12_132
LBB12_126:
Ltmp543:
	b	LBB12_135
LBB12_127:
Ltmp535:
	b	LBB12_138
LBB12_128:
Ltmp564:
LBB12_129:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB12_155
; %bb.130:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB12_46
LBB12_131:
Ltmp556:
LBB12_132:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB12_155
; %bb.133:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB12_41
LBB12_134:
Ltmp548:
LBB12_135:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB12_155
; %bb.136:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x19, #0                         ; =0x0
	adrp	x26, _gWin@PAGE
	b	LBB12_34
LBB12_137:
Ltmp540:
LBB12_138:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB12_155
; %bb.139:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x25, #0                         ; =0x0
	adrp	x26, _gWin@PAGE
	b	LBB12_27
LBB12_140:
Ltmp582:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB12_155
; %bb.141:
Ltmp583:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_sc_apply_capture_protection.cold.2
Ltmp584:
	b	LBB12_92
LBB12_142:
Ltmp602:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB12_155
; %bb.143:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x22, x0
	bl	_objc_retain
Ltmp603:
	str	x22, [sp]
Lloh600:
	adrp	x0, l__unnamed_cfstring_.556@PAGE
Lloh601:
	add	x0, x0, l__unnamed_cfstring_.556@PAGEOFF
	bl	_rl_log
Ltmp604:
; %bb.144:
Ltmp606:
	mov	x0, x22
	bl	_objc_release
Ltmp607:
; %bb.145:
	bl	_objc_end_catch
	tbnz	w26, #0, LBB12_109
LBB12_146:
Lloh602:
	adrp	x0, _gCaptureMethod@PAGE
Lloh603:
	add	x0, x0, _gCaptureMethod@PAGEOFF
Lloh604:
	adrp	x1, l_.str.557@PAGE
Lloh605:
	add	x1, x1, l_.str.557@PAGEOFF
	mov	w2, #256                        ; =0x100
	mov	w3, #256                        ; =0x100
	bl	___strlcpy_chk
	adrp	x8, _gCaptureProtectedActive@PAGE
	ldrb	w8, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh606:
	adrp	x9, l_.str.562@PAGE
Lloh607:
	add	x9, x9, l_.str.562@PAGEOFF
Lloh608:
	adrp	x10, l_.str.561@PAGE
Lloh609:
	add	x10, x10, l_.str.561@PAGEOFF
	ands	w22, w8, #0x1
	csel	x23, x10, x9, ne
LBB12_147:
Ltmp608:
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp609:
; %bb.148:
Lloh610:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.564@PAGE
Lloh611:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.564@PAGEOFF]
Ltmp610:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp611:
; %bb.149:
Lloh612:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh613:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
Lloh614:
	adrp	x9, _gCaptureMethod@PAGE
Lloh615:
	add	x9, x9, _gCaptureMethod@PAGEOFF
Lloh616:
	adrp	x10, _gCaptureProbeSummary@PAGE
Lloh617:
	ldr	x10, [x10, _gCaptureProbeSummary@PAGEOFF]
	cmp	x10, #0
	csel	x8, x8, x10, eq
Ltmp612:
                                        ; kill: def $w27 killed $w27 killed $x27 def $x27
	and	x10, x27, #0x1
	stp	x10, x8, [sp, #32]
	stp	x0, x9, [sp, #16]
	stp	x23, x22, [sp]
Lloh618:
	adrp	x0, l__unnamed_cfstring_.560@PAGE
Lloh619:
	add	x0, x0, l__unnamed_cfstring_.560@PAGEOFF
	bl	_rl_log
Ltmp613:
; %bb.150:
	adrp	x8, _gCaptureProtectedActive@PAGE
	ldrb	w22, [x8, _gCaptureProtectedActive@PAGEOFF]
Ltmp614:
	mov	x0, x21
	bl	_objc_release
Ltmp615:
; %bb.151:
Ltmp616:
	mov	x0, x20
	bl	_objc_release
Ltmp617:
; %bb.152:
Ltmp618:
	mov	x0, x19
	bl	_objc_release
Ltmp619:
	b	LBB12_8
LBB12_153:
Ltmp605:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	bl	_objc_end_catch
	b	LBB12_155
LBB12_154:
Ltmp620:
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
LBB12_155:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh429, Lloh430, Lloh431
	.loh AdrpAdrp	Lloh433, Lloh434
	.loh AdrpAdrp	Lloh432, Lloh433
	.loh AdrpAdd	Lloh435, Lloh436
	.loh AdrpLdrGotLdr	Lloh437, Lloh438, Lloh439
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpLdr	Lloh446, Lloh447
	.loh AdrpLdr	Lloh448, Lloh449
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpAdrp	Lloh452, Lloh454
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpLdr	Lloh458, Lloh459
	.loh AdrpLdr	Lloh460, Lloh461
	.loh AdrpLdr	Lloh462, Lloh463
	.loh AdrpAdd	Lloh468, Lloh469
	.loh AdrpAdd	Lloh466, Lloh467
	.loh AdrpAdd	Lloh464, Lloh465
	.loh AdrpAdd	Lloh470, Lloh471
	.loh AdrpAdd	Lloh490, Lloh491
	.loh AdrpAdd	Lloh488, Lloh489
	.loh AdrpLdr	Lloh486, Lloh487
	.loh AdrpAdrp	Lloh484, Lloh486
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpAdrp	Lloh480, Lloh482
	.loh AdrpLdr	Lloh480, Lloh481
	.loh AdrpLdr	Lloh478, Lloh479
	.loh AdrpAdrp	Lloh476, Lloh478
	.loh AdrpLdr	Lloh476, Lloh477
	.loh AdrpAdd	Lloh474, Lloh475
	.loh AdrpAdd	Lloh472, Lloh473
	.loh AdrpAdd	Lloh492, Lloh493
	.loh AdrpLdr	Lloh498, Lloh499
	.loh AdrpAdrp	Lloh496, Lloh498
	.loh AdrpLdr	Lloh496, Lloh497
	.loh AdrpLdr	Lloh494, Lloh495
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpAdd	Lloh504, Lloh505
	.loh AdrpAdd	Lloh514, Lloh515
	.loh AdrpAdd	Lloh512, Lloh513
	.loh AdrpLdr	Lloh510, Lloh511
	.loh AdrpAdd	Lloh508, Lloh509
	.loh AdrpAdd	Lloh518, Lloh519
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh524, Lloh525
	.loh AdrpAdd	Lloh526, Lloh527
	.loh AdrpAdd	Lloh528, Lloh529
	.loh AdrpAdd	Lloh530, Lloh531
	.loh AdrpAdd	Lloh532, Lloh533
	.loh AdrpAdd	Lloh534, Lloh535
	.loh AdrpAdd	Lloh536, Lloh537
	.loh AdrpAdd	Lloh538, Lloh539
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpAdd	Lloh548, Lloh549
	.loh AdrpAdd	Lloh550, Lloh551
	.loh AdrpAdd	Lloh552, Lloh553
	.loh AdrpAdd	Lloh554, Lloh555
	.loh AdrpAdd	Lloh556, Lloh557
	.loh AdrpAdd	Lloh558, Lloh559
	.loh AdrpAdd	Lloh560, Lloh561
	.loh AdrpAdd	Lloh562, Lloh563
	.loh AdrpAdd	Lloh566, Lloh567
	.loh AdrpAdd	Lloh564, Lloh565
	.loh AdrpAdd	Lloh574, Lloh575
	.loh AdrpAdd	Lloh572, Lloh573
	.loh AdrpAdd	Lloh570, Lloh571
	.loh AdrpAdd	Lloh568, Lloh569
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpAdd	Lloh580, Lloh581
	.loh AdrpLdr	Lloh578, Lloh579
	.loh AdrpAdd	Lloh584, Lloh585
	.loh AdrpAdd	Lloh582, Lloh583
	.loh AdrpAdd	Lloh586, Lloh587
	.loh AdrpAdd	Lloh588, Lloh589
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpAdd	Lloh594, Lloh595
	.loh AdrpAdd	Lloh598, Lloh599
	.loh AdrpAdd	Lloh596, Lloh597
	.loh AdrpAdd	Lloh600, Lloh601
	.loh AdrpAdd	Lloh608, Lloh609
	.loh AdrpAdd	Lloh606, Lloh607
	.loh AdrpAdd	Lloh604, Lloh605
	.loh AdrpAdd	Lloh602, Lloh603
	.loh AdrpLdr	Lloh610, Lloh611
	.loh AdrpAdd	Lloh618, Lloh619
	.loh AdrpLdr	Lloh616, Lloh617
	.loh AdrpAdd	Lloh614, Lloh615
	.loh AdrpAdd	Lloh612, Lloh613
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
	.uleb128 Ltmp533-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp533
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp533-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp534-Ltmp533                ;   Call between Ltmp533 and Ltmp534
	.uleb128 Ltmp535-Lfunc_begin3           ;     jumps to Ltmp535
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp536-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp539-Ltmp536                ;   Call between Ltmp536 and Ltmp539
	.uleb128 Ltmp540-Lfunc_begin3           ;     jumps to Ltmp540
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp539-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp541-Ltmp539                ;   Call between Ltmp539 and Ltmp541
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp541-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp542-Ltmp541                ;   Call between Ltmp541 and Ltmp542
	.uleb128 Ltmp543-Lfunc_begin3           ;     jumps to Ltmp543
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp544-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp547-Ltmp544                ;   Call between Ltmp544 and Ltmp547
	.uleb128 Ltmp548-Lfunc_begin3           ;     jumps to Ltmp548
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp547-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp549-Ltmp547                ;   Call between Ltmp547 and Ltmp549
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp549-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp550-Ltmp549                ;   Call between Ltmp549 and Ltmp550
	.uleb128 Ltmp551-Lfunc_begin3           ;     jumps to Ltmp551
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp552-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Ltmp555-Ltmp552                ;   Call between Ltmp552 and Ltmp555
	.uleb128 Ltmp556-Lfunc_begin3           ;     jumps to Ltmp556
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp555-Lfunc_begin3           ; >> Call Site 10 <<
	.uleb128 Ltmp557-Ltmp555                ;   Call between Ltmp555 and Ltmp557
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp557-Lfunc_begin3           ; >> Call Site 11 <<
	.uleb128 Ltmp558-Ltmp557                ;   Call between Ltmp557 and Ltmp558
	.uleb128 Ltmp559-Lfunc_begin3           ;     jumps to Ltmp559
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp560-Lfunc_begin3           ; >> Call Site 12 <<
	.uleb128 Ltmp563-Ltmp560                ;   Call between Ltmp560 and Ltmp563
	.uleb128 Ltmp564-Lfunc_begin3           ;     jumps to Ltmp564
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp563-Lfunc_begin3           ; >> Call Site 13 <<
	.uleb128 Ltmp565-Ltmp563                ;   Call between Ltmp563 and Ltmp565
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp565-Lfunc_begin3           ; >> Call Site 14 <<
	.uleb128 Ltmp566-Ltmp565                ;   Call between Ltmp565 and Ltmp566
	.uleb128 Ltmp567-Lfunc_begin3           ;     jumps to Ltmp567
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp570-Lfunc_begin3           ; >> Call Site 15 <<
	.uleb128 Ltmp579-Ltmp570                ;   Call between Ltmp570 and Ltmp579
	.uleb128 Ltmp582-Lfunc_begin3           ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp587-Lfunc_begin3           ; >> Call Site 16 <<
	.uleb128 Ltmp588-Ltmp587                ;   Call between Ltmp587 and Ltmp588
	.uleb128 Ltmp620-Lfunc_begin3           ;     jumps to Ltmp620
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp589-Lfunc_begin3           ; >> Call Site 17 <<
	.uleb128 Ltmp590-Ltmp589                ;   Call between Ltmp589 and Ltmp590
	.uleb128 Ltmp591-Lfunc_begin3           ;     jumps to Ltmp591
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp594-Lfunc_begin3           ; >> Call Site 18 <<
	.uleb128 Ltmp597-Ltmp594                ;   Call between Ltmp594 and Ltmp597
	.uleb128 Ltmp620-Lfunc_begin3           ;     jumps to Ltmp620
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp598-Lfunc_begin3           ; >> Call Site 19 <<
	.uleb128 Ltmp601-Ltmp598                ;   Call between Ltmp598 and Ltmp601
	.uleb128 Ltmp602-Lfunc_begin3           ;     jumps to Ltmp602
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp601-Lfunc_begin3           ; >> Call Site 20 <<
	.uleb128 Ltmp574-Ltmp601                ;   Call between Ltmp601 and Ltmp574
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp574-Lfunc_begin3           ; >> Call Site 21 <<
	.uleb128 Ltmp575-Ltmp574                ;   Call between Ltmp574 and Ltmp575
	.uleb128 Ltmp582-Lfunc_begin3           ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp575-Lfunc_begin3           ; >> Call Site 22 <<
	.uleb128 Ltmp580-Ltmp575                ;   Call between Ltmp575 and Ltmp580
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp580-Lfunc_begin3           ; >> Call Site 23 <<
	.uleb128 Ltmp581-Ltmp580                ;   Call between Ltmp580 and Ltmp581
	.uleb128 Ltmp582-Lfunc_begin3           ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp585-Lfunc_begin3           ; >> Call Site 24 <<
	.uleb128 Ltmp586-Ltmp585                ;   Call between Ltmp585 and Ltmp586
	.uleb128 Ltmp620-Lfunc_begin3           ;     jumps to Ltmp620
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp586-Lfunc_begin3           ; >> Call Site 25 <<
	.uleb128 Ltmp592-Ltmp586                ;   Call between Ltmp586 and Ltmp592
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp592-Lfunc_begin3           ; >> Call Site 26 <<
	.uleb128 Ltmp569-Ltmp592                ;   Call between Ltmp592 and Ltmp569
	.uleb128 Ltmp620-Lfunc_begin3           ;     jumps to Ltmp620
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp569-Lfunc_begin3           ; >> Call Site 27 <<
	.uleb128 Ltmp583-Ltmp569                ;   Call between Ltmp569 and Ltmp583
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp583-Lfunc_begin3           ; >> Call Site 28 <<
	.uleb128 Ltmp584-Ltmp583                ;   Call between Ltmp583 and Ltmp584
	.uleb128 Ltmp620-Lfunc_begin3           ;     jumps to Ltmp620
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp584-Lfunc_begin3           ; >> Call Site 29 <<
	.uleb128 Ltmp603-Ltmp584                ;   Call between Ltmp584 and Ltmp603
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp603-Lfunc_begin3           ; >> Call Site 30 <<
	.uleb128 Ltmp604-Ltmp603                ;   Call between Ltmp603 and Ltmp604
	.uleb128 Ltmp605-Lfunc_begin3           ;     jumps to Ltmp605
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp606-Lfunc_begin3           ; >> Call Site 31 <<
	.uleb128 Ltmp607-Ltmp606                ;   Call between Ltmp606 and Ltmp607
	.uleb128 Ltmp620-Lfunc_begin3           ;     jumps to Ltmp620
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp607-Lfunc_begin3           ; >> Call Site 32 <<
	.uleb128 Ltmp608-Ltmp607                ;   Call between Ltmp607 and Ltmp608
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp608-Lfunc_begin3           ; >> Call Site 33 <<
	.uleb128 Ltmp619-Ltmp608                ;   Call between Ltmp608 and Ltmp619
	.uleb128 Ltmp620-Lfunc_begin3           ;     jumps to Ltmp620
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp619-Lfunc_begin3           ; >> Call Site 34 <<
	.uleb128 Lfunc_end3-Ltmp619             ;   Call between Ltmp619 and Lfunc_end3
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
Ltmp1599:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1599
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_set_capture_protection_method ; -- Begin function script_canvas_set_capture_protection_method
	.p2align	2
_script_canvas_set_capture_protection_method: ; @script_canvas_set_capture_protection_method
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
Lloh620:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh621:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Lloh622:
	adrp	x20, l__unnamed_cfstring_.51@PAGE
Lloh623:
	add	x20, x20, l__unnamed_cfstring_.51@PAGEOFF
	tbz	w0, #0, LBB13_2
; %bb.1:
Lloh624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
	csel	x20, x20, x19, eq
LBB13_2:
	mov	x0, x20
	bl	_objc_retain
	adrp	x21, _gCaptureMethodHint@PAGE
	ldr	x0, [x21, _gCaptureMethodHint@PAGEOFF]
	cbz	x0, LBB13_4
; %bb.3:
Lloh626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh627:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_8
LBB13_4:
Lloh628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh629:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	ldr	x8, [x21, _gCaptureMethodHint@PAGEOFF]
	str	x0, [x21, _gCaptureMethodHint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x21, _gCaptureMethodHint@PAGEOFF]
	str	x8, [sp]
Lloh630:
	adrp	x0, l__unnamed_cfstring_.54@PAGE
Lloh631:
	add	x0, x0, l__unnamed_cfstring_.54@PAGEOFF
	bl	_rl_log
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB13_8
; %bb.5:
Lloh632:
	adrp	x8, _gCaptureProtection@PAGE
Lloh633:
	ldr	x0, [x8, _gCaptureProtection@PAGEOFF]
	cbz	x0, LBB13_8
; %bb.6:
Lloh634:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh635:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh636:
	adrp	x2, l__unnamed_cfstring_.33@PAGE
Lloh637:
	add	x2, x2, l__unnamed_cfstring_.33@PAGEOFF
	bl	_objc_msgSend
	cbz	w0, LBB13_8
; %bb.7:
	bl	_sc_capture_protection_undo
	mov	w0, #1                          ; =0x1
	bl	_sc_apply_capture_protection
LBB13_8:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1600
	brk	#0xc471
Ltmp1600:
	b	_objc_release
	.loh AdrpAdd	Lloh622, Lloh623
	.loh AdrpLdr	Lloh620, Lloh621
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpAdd	Lloh630, Lloh631
	.loh AdrpLdr	Lloh628, Lloh629
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpAdd	Lloh636, Lloh637
	.loh AdrpLdr	Lloh634, Lloh635
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_capture_protection_method ; -- Begin function script_canvas_capture_protection_method
	.p2align	2
_script_canvas_capture_protection_method: ; @script_canvas_capture_protection_method
	.cfi_startproc
; %bb.0:
	b	_sc_capture_method_norm
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_capture_method_norm
_sc_capture_method_norm:                ; @sc_capture_method_norm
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
Lloh638:
	adrp	x8, _gCaptureMethodHint@PAGE
Lloh639:
	ldr	x8, [x8, _gCaptureMethodHint@PAGEOFF]
Lloh640:
	adrp	x9, l__unnamed_cfstring_.51@PAGE
Lloh641:
	add	x9, x9, l__unnamed_cfstring_.51@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
Lloh642:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.714@PAGE
Lloh643:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.714@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh644:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh645:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh646:
	adrp	x2, l__unnamed_cfstring_.441@PAGE
Lloh647:
	add	x2, x2, l__unnamed_cfstring_.441@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.1:
Lloh648:
	adrp	x2, l__unnamed_cfstring_.517@PAGE
Lloh649:
	add	x2, x2, l__unnamed_cfstring_.517@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.2:
Lloh650:
	adrp	x2, l__unnamed_cfstring_.520@PAGE
Lloh651:
	add	x2, x2, l__unnamed_cfstring_.520@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.3:
Lloh652:
	adrp	x2, l__unnamed_cfstring_.526@PAGE
Lloh653:
	add	x2, x2, l__unnamed_cfstring_.526@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.4:
Lloh654:
	adrp	x2, l__unnamed_cfstring_.529@PAGE
Lloh655:
	add	x2, x2, l__unnamed_cfstring_.529@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.5:
Lloh656:
	adrp	x2, l__unnamed_cfstring_.532@PAGE
Lloh657:
	add	x2, x2, l__unnamed_cfstring_.532@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.6:
Lloh658:
	adrp	x2, l__unnamed_cfstring_.535@PAGE
Lloh659:
	add	x2, x2, l__unnamed_cfstring_.535@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.7:
Lloh660:
	adrp	x2, l__unnamed_cfstring_.538@PAGE
Lloh661:
	add	x2, x2, l__unnamed_cfstring_.538@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.8:
Lloh662:
	adrp	x2, l__unnamed_cfstring_.523@PAGE
Lloh663:
	add	x2, x2, l__unnamed_cfstring_.523@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB15_10
; %bb.9:
Lloh664:
	adrp	x22, l__unnamed_cfstring_.51@PAGE
Lloh665:
	add	x22, x22, l__unnamed_cfstring_.51@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	cbz	w0, LBB15_11
LBB15_10:
	mov	x0, x20
	bl	_objc_retain
	mov	x22, x20
LBB15_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1601
	brk	#0xc471
Ltmp1601:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh646, Lloh647
	.loh AdrpLdr	Lloh644, Lloh645
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpAdd	Lloh640, Lloh641
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpAdd	Lloh648, Lloh649
	.loh AdrpAdd	Lloh650, Lloh651
	.loh AdrpAdd	Lloh652, Lloh653
	.loh AdrpAdd	Lloh654, Lloh655
	.loh AdrpAdd	Lloh656, Lloh657
	.loh AdrpAdd	Lloh658, Lloh659
	.loh AdrpAdd	Lloh660, Lloh661
	.loh AdrpAdd	Lloh662, Lloh663
	.loh AdrpAdd	Lloh664, Lloh665
	.cfi_endproc
                                        ; -- End function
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
Lloh666:
	adrp	x8, _gCaptureProtection@PAGE
Lloh667:
	ldr	x8, [x8, _gCaptureProtection@PAGEOFF]
Lloh668:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh669:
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
	tbz	x16, #62, Ltmp1602
	brk	#0xc471
Ltmp1602:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh668, Lloh669
	.loh AdrpLdr	Lloh666, Lloh667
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
Lloh670:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh671:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	bl	_objc_msgSend
	adrp	x9, _gOwner@PAGE
	ldr	x8, [x9, _gOwner@PAGEOFF]
	str	x0, [x9, _gOwner@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1603
	brk	#0xc471
Ltmp1603:
	b	_objc_release
	.loh AdrpLdr	Lloh670, Lloh671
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
Lloh672:
	adrp	x8, _gOwner@PAGE
Lloh673:
	ldr	x8, [x8, _gOwner@PAGEOFF]
Lloh674:
	adrp	x9, l__unnamed_cfstring_.57@PAGE
Lloh675:
	add	x9, x9, l__unnamed_cfstring_.57@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1604
	brk	#0xc471
Ltmp1604:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh674, Lloh675
	.loh AdrpLdr	Lloh672, Lloh673
	.cfi_endproc
                                        ; -- End function
	.globl	_script_canvas_show             ; -- Begin function script_canvas_show
	.p2align	2
_script_canvas_show:                    ; @script_canvas_show
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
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
Lloh676:
	adrp	x19, _g_rl_ready@GOTPAGE
Lloh677:
	ldr	x19, [x19, _g_rl_ready@GOTPAGEOFF]
Lloh678:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh679:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	cbz	x0, LBB19_3
; %bb.1:
	str	xzr, [x0]
	ldr	w8, [x19]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB19_4
; %bb.2:
	mov	w20, #0                         ; =0x0
Lloh680:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh681:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	ldr	x9, [sp, #120]                  ; 8-byte Folded Reload
	str	x8, [x9]
	b	LBB19_107
LBB19_3:
	ldr	w8, [x19]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB19_106
LBB19_4:
Lloh682:
	adrp	x8, _gWin@PAGE
Lloh683:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh684:
	adrp	x9, _gRoot@PAGE
Lloh685:
	ldr	x9, [x9, _gRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB19_91
; %bb.5:
Ltmp621:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp622:
; %bb.6:
Lloh686:
	adrp	x8, _gWinIsPassive@PAGE
	strb	wzr, [x8, _gWinIsPassive@PAGEOFF]
Lloh687:
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	wzr, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp624:
Lloh688:
	adrp	x0, l__unnamed_cfstring_.856@PAGE
Lloh689:
	add	x0, x0, l__unnamed_cfstring_.856@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp625:
; %bb.7:
	cbz	x0, LBB19_22
; %bb.8:
Lloh690:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.858@PAGE
Lloh691:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.858@PAGEOFF]
Ltmp626:
	bl	_objc_msgSend
Ltmp627:
; %bb.9:
	mov	x22, x0
	bl	_objc_retain
	ldr	x2, [sp, #112]                  ; 8-byte Folded Reload
	cbz	x2, LBB19_12
; %bb.10:
Lloh692:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.860@PAGE
Lloh693:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.860@PAGEOFF]
Ltmp628:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp629:
; %bb.11:
	mov	x21, x0
	b	LBB19_16
LBB19_12:
Lloh694:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGE
Lloh695:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGEOFF]
Lloh696:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.863@PAGE
Lloh697:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.863@PAGEOFF]
Ltmp630:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp631:
; %bb.13:
	mov	x23, x0
Lloh698:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.865@PAGE
Lloh699:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.865@PAGEOFF]
Ltmp632:
	bl	_objc_msgSend
Ltmp633:
; %bb.14:
Lloh700:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh701:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Ltmp634:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp635:
; %bb.15:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	mov	x22, x23
LBB19_16:
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB19_22
; %bb.17:
	mov	w8, #1                          ; =0x1
	adrp	x9, _gWinIsPassive@PAGE
	strb	w8, [x9, _gWinIsPassive@PAGEOFF]
	b	LBB19_31
LBB19_18:
Ltmp623:
	b	LBB19_278
LBB19_19:
Ltmp636:
	mov	x21, x1
	mov	x23, x0
	cmp	w21, #1
	b.ne	LBB19_279
; %bb.20:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp637:
	str	x21, [sp]
Lloh702:
	adrp	x0, l__unnamed_cfstring_.868@PAGE
Lloh703:
	add	x0, x0, l__unnamed_cfstring_.868@PAGEOFF
	bl	_rl_log
Ltmp638:
; %bb.21:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
LBB19_22:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.869@PAGE
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	cbz	x8, LBB19_26
; %bb.23:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.869@PAGEOFF]
Ltmp640:
	bl	_objc_alloc
Ltmp641:
; %bb.24:
Lloh704:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.860@PAGE
Lloh705:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.860@PAGEOFF]
Ltmp642:
	ldr	x2, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp643:
; %bb.25:
	mov	x21, x0
	cbnz	x0, LBB19_31
LBB19_26:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.869@PAGEOFF]
Ltmp644:
	bl	_objc_alloc
Ltmp645:
; %bb.27:
	mov	x21, x0
Lloh706:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGE
Lloh707:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGEOFF]
Lloh708:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.863@PAGE
Lloh709:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.863@PAGEOFF]
Ltmp646:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp647:
; %bb.28:
	mov	x22, x0
Lloh710:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.865@PAGE
Lloh711:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.865@PAGEOFF]
Ltmp648:
	bl	_objc_msgSend
Ltmp649:
; %bb.29:
Lloh712:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh713:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Ltmp650:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp651:
; %bb.30:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB19_123
LBB19_31:
Lloh714:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGE
Lloh715:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGEOFF]
Lloh716:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh717:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp653:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp654:
; %bb.32:
	mov	x22, x0
Lloh718:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh719:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Ltmp655:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	_objc_msgSend
Ltmp656:
; %bb.33:
	mov	x0, x22
	bl	_objc_release
Lloh720:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.871@PAGE
Lloh721:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.871@PAGEOFF]
Ltmp657:
	mov	x0, x21
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp658:
; %bb.34:
Lloh722:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh723:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh724:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh725:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.873@PAGE
Lloh726:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.873@PAGEOFF]
Ltmp659:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp660:
; %bb.35:
Lloh727:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.458@PAGE
Lloh728:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.458@PAGEOFF]
Ltmp661:
	mov	x0, x21
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp662:
; %bb.36:
Lloh729:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh730:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp663:
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp664:
; %bb.37:
	adrp	x8, _gWinIsPassive@PAGE
	ldrb	w8, [x8, _gWinIsPassive@PAGEOFF]
	tbnz	w8, #0, LBB19_56
; %bb.38:
Ltmp665:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp666:
; %bb.39:
	mov	x22, x0
	cbz	x0, LBB19_54
; %bb.40:
Lloh731:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh732:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp667:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp668:
; %bb.41:
	cbz	x0, LBB19_54
; %bb.42:
Ltmp669:
	str	x0, [sp]
Lloh733:
	adrp	x0, l_.str.908@PAGE
Lloh734:
	add	x0, x0, l_.str.908@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp670:
; %bb.43:
Ltmp671:
	mov	x27, x0
Lloh735:
	adrp	x0, l_.str.909@PAGE
Lloh736:
	add	x0, x0, l_.str.909@PAGEOFF
	bl	_rl_fn
Ltmp672:
; %bb.44:
	mov	w20, #0                         ; =0x0
	cbz	x27, LBB19_55
; %bb.45:
	mov	x28, x0
	cbz	x0, LBB19_55
; %bb.46:
Ltmp673:
Lloh737:
	adrp	x0, l_.str.910@PAGE
Lloh738:
	add	x0, x0, l_.str.910@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp674:
; %bb.47:
Ltmp675:
Lloh739:
	adrp	x0, l_.str.911@PAGE
Lloh740:
	add	x0, x0, l_.str.911@PAGEOFF
	bl	_rl_sel
Ltmp676:
; %bb.48:
Ltmp677:
	mov	x20, x0
Lloh741:
	adrp	x0, l_.str.912@PAGE
Lloh742:
	add	x0, x0, l_.str.912@PAGEOFF
	bl	_rl_cstr
Ltmp678:
; %bb.49:
Ltmp679:
	stp	x28, x0, [sp, #16]
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	stp	x27, x8, [sp]
Lloh743:
	adrp	x0, l_.str.913@PAGE
Lloh744:
	add	x0, x0, l_.str.913@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp680:
; %bb.50:
Ltmp681:
Lloh745:
	adrp	x0, l_.str.914@PAGE
Lloh746:
	add	x0, x0, l_.str.914@PAGEOFF
	bl	_rl_cstr
Ltmp682:
; %bb.51:
Ltmp683:
	stp	x28, x0, [sp, #16]
	stp	x27, x20, [sp]
Lloh747:
	adrp	x0, l_.str.913@PAGE
Lloh748:
	add	x0, x0, l_.str.913@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp684:
; %bb.52:
Ltmp685:
	ldr	x8, [sp, #104]                  ; 8-byte Folded Reload
	stp	x8, x0, [sp, #8]
	str	x27, [sp]
Lloh749:
	adrp	x0, l__unnamed_cfstring_.917@PAGE
Lloh750:
	add	x0, x0, l__unnamed_cfstring_.917@PAGEOFF
	bl	_rl_log
Ltmp686:
; %bb.53:
	mov	w20, #1                         ; =0x1
	b	LBB19_55
LBB19_54:
	mov	w20, #0                         ; =0x0
LBB19_55:
	mov	x0, x22
	bl	_objc_release
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	w20, [x8, _gWinForcedHitTestNil@PAGEOFF]
LBB19_56:
Lloh751:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGE
Lloh752:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.874@PAGEOFF]
Ltmp687:
	bl	_objc_alloc
Ltmp688:
; %bb.57:
	mov	x22, x0
Lloh753:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.865@PAGE
Lloh754:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.865@PAGEOFF]
Ltmp689:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
Ltmp690:
; %bb.58:
Lloh755:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh756:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Ltmp691:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp692:
; %bb.59:
	mov	x22, x0
	cbz	x0, LBB19_121
; %bb.60:
Lloh757:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGE
Lloh758:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGEOFF]
Ltmp693:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp694:
; %bb.61:
Ltmp695:
	mov	x23, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
Ltmp696:
; %bb.62:
	mov	x0, x23
	bl	_objc_release
Ltmp697:
	mov	x0, x22
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp698:
; %bb.63:
Ltmp699:
	mov	x0, x22
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp700:
; %bb.64:
Lloh759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.879@PAGE
Lloh760:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.879@PAGEOFF]
Ltmp701:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp702:
; %bb.65:
Lloh761:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.481@PAGE
Lloh762:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.481@PAGEOFF]
Ltmp703:
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Ltmp704:
; %bb.66:
	mov	x0, x21
	bl	_objc_retain
	adrp	x8, _gWin@PAGE
	ldr	x0, [x8, _gWin@PAGEOFF]
	str	x21, [x8, _gWin@PAGEOFF]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_retain
	adrp	x8, _gRoot@PAGE
	ldr	x0, [x8, _gRoot@PAGEOFF]
	str	x22, [x8, _gRoot@PAGEOFF]
	bl	_objc_release
Ltmp705:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
Ltmp706:
; %bb.67:
Lloh763:
	adrp	x8, _gBounds.0@PAGE
	str	d0, [x8, _gBounds.0@PAGEOFF]
Lloh764:
	adrp	x8, _gBounds.1@PAGE
	str	d1, [x8, _gBounds.1@PAGEOFF]
Lloh765:
	adrp	x8, _gBounds.2@PAGE
	str	d2, [x8, _gBounds.2@PAGEOFF]
Lloh766:
	adrp	x8, _gBounds.3@PAGE
	str	d3, [x8, _gBounds.3@PAGEOFF]
Ltmp708:
	mov	x0, x22
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp709:
; %bb.68:
	mov	x0, x21
	bl	_objc_retain
	adrp	x26, _gWinRemoteClass@PAGE
	ldr	x0, [x26, _gWinRemoteClass@PAGEOFF]
	str	xzr, [x26, _gWinRemoteClass@PAGEOFF]
	bl	_objc_release
	adrp	x27, _gWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp710:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp711:
; %bb.69:
	mov	x23, x0
	cbz	x0, LBB19_88
; %bb.70:
Lloh767:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh768:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp712:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp713:
; %bb.71:
	cbz	x0, LBB19_88
; %bb.72:
Ltmp714:
	str	x0, [sp]
Lloh769:
	adrp	x0, l_.str.908@PAGE
Lloh770:
	add	x0, x0, l_.str.908@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp715:
; %bb.73:
	mov	x24, x0
	cbz	x0, LBB19_88
; %bb.74:
Ltmp716:
	str	x24, [sp]
Lloh771:
	adrp	x0, l_.str.572@PAGE
Lloh772:
	add	x0, x0, l_.str.572@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp717:
; %bb.75:
Ltmp718:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp719:
; %bb.76:
	ldr	x8, [x26, _gWinRemoteClass@PAGEOFF]
	str	x0, [x26, _gWinRemoteClass@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp720:
Lloh773:
	adrp	x0, l_.str.910@PAGE
Lloh774:
	add	x0, x0, l_.str.910@PAGEOFF
	bl	_rl_sel
Ltmp721:
; %bb.77:
Ltmp722:
	mov	x25, x0
	stp	x24, x0, [sp]
Lloh775:
	adrp	x0, l_.str.712@PAGE
Lloh776:
	add	x0, x0, l_.str.712@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp723:
; %bb.78:
	cbz	x0, LBB19_80
; %bb.79:
Ltmp724:
	str	x0, [sp]
Lloh777:
	adrp	x0, l_.str.920@PAGE
Lloh778:
	add	x0, x0, l_.str.920@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp725:
LBB19_80:
Ltmp726:
Lloh779:
	adrp	x0, l_.str.574@PAGE
Lloh780:
	add	x0, x0, l_.str.574@PAGEOFF
	bl	_rl_class
Ltmp727:
; %bb.81:
	cbz	x0, LBB19_85
; %bb.82:
Ltmp728:
	stp	x0, x25, [sp]
Lloh781:
	adrp	x0, l_.str.712@PAGE
Lloh782:
	add	x0, x0, l_.str.712@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp729:
; %bb.83:
	cbz	x0, LBB19_85
; %bb.84:
Ltmp730:
	str	x0, [sp]
Lloh783:
	adrp	x0, l_.str.920@PAGE
Lloh784:
	add	x0, x0, l_.str.920@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp731:
LBB19_85:
Ltmp732:
Lloh785:
	adrp	x0, l_.str.922@PAGE
Lloh786:
	add	x0, x0, l_.str.922@PAGEOFF
	bl	_rl_cstr
Ltmp733:
; %bb.86:
Ltmp734:
	stp	x24, x0, [sp]
Lloh787:
	adrp	x0, l_.str.921@PAGE
Lloh788:
	add	x0, x0, l_.str.921@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp735:
; %bb.87:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB19_88:
Lloh789:
	adrp	x27, l__unnamed_cfstring_.925@PAGE
Lloh790:
	add	x27, x27, l__unnamed_cfstring_.925@PAGEOFF
	str	x27, [sp, #128]
Ltmp736:
	add	x1, sp, #128
	mov	x0, x21
	bl	_sc_probe_remote_hit_test
Ltmp737:
; %bb.89:
	mov	x25, x0
	ldr	x24, [sp, #128]
	mov	x0, x24
	bl	_objc_retain
	adrp	x20, _gWinRemoteHitTestNil@PAGE
	strb	w25, [x20, _gWinRemoteHitTestNil@PAGEOFF]
	cmp	x24, #0
	csel	x25, x27, x24, eq
	mov	x0, x25
	bl	_objc_retain
	adrp	x28, _gWinHitTestTarget@PAGE
	ldr	x0, [x28, _gWinHitTestTarget@PAGEOFF]
	str	x25, [x28, _gWinHitTestTarget@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x26, _gWinRemoteClass@PAGEOFF]
	cmp	x8, #0
	csel	x8, x27, x8, eq
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w9, [x9, _gWinIsPassive@PAGEOFF]
	adrp	x10, _gWinForcedHitTestNil@PAGE
	ldrb	w10, [x10, _gWinForcedHitTestNil@PAGEOFF]
	ldrb	w11, [x20, _gWinRemoteHitTestNil@PAGEOFF]
	ldr	x12, [x28, _gWinHitTestTarget@PAGEOFF]
Ltmp738:
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh791:
	adrp	x0, l__unnamed_cfstring_.928@PAGE
Lloh792:
	add	x0, x0, l__unnamed_cfstring_.928@PAGEOFF
	bl	_rl_log
Ltmp739:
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
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB19_91:
	adrp	x24, _gNativeReady@PAGE
	ldrb	w8, [x24, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB19_99
LBB19_92:
	adrp	x20, _gShown@PAGE
	ldrb	w19, [x20, _gShown@PAGEOFF]
Lloh793:
	adrp	x8, _gWin@PAGE
Lloh794:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh795:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh796:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	w8, #1                          ; =0x1
	strb	w8, [x20, _gShown@PAGEOFF]
	ldrb	w8, [x24, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB19_94
; %bb.93:
	mov	w0, #0                          ; =0x0
	bl	_sc_refresh_capture_state
LBB19_94:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	tbnz	w8, #0, LBB19_97
; %bb.95:
Lloh797:
	adrp	x8, _gDisplayLink@PAGE
Lloh798:
	ldr	x0, [x8, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB19_97
; %bb.96:
Lloh799:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh800:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp921:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp922:
LBB19_97:
	mov	w20, #1                         ; =0x1
	tbnz	w19, #0, LBB19_107
; %bb.98:
Lloh801:
	adrp	x19, _gRenderLock@PAGE
Lloh802:
	add	x19, x19, _gRenderLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh803:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh804:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh805:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh806:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh807:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh808:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh809:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh810:
	adrp	x8, _gNeedsDraw@PAGE
	strb	w20, [x8, _gNeedsDraw@PAGEOFF]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	b	LBB19_107
LBB19_99:
	ldr	w8, [x19]
Lloh811:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh812:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh813:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB19_108
; %bb.100:
Lloh814:
	adrp	x20, l__unnamed_cfstring_.945@PAGE
Lloh815:
	add	x20, x20, l__unnamed_cfstring_.945@PAGEOFF
LBB19_101:
	mov	x0, x20
	bl	_objc_retain
LBB19_102:
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	cbz	x8, LBB19_104
; %bb.103:
	mov	x19, x8
Lloh816:
	adrp	x8, l__unnamed_cfstring_.66@PAGE
Lloh817:
	add	x8, x8, l__unnamed_cfstring_.66@PAGEOFF
	cmp	x20, #0
	csel	x0, x8, x20, eq
	bl	_objc_retainAutorelease
	str	x0, [x19]
LBB19_104:
Lloh818:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh819:
	adrp	x8, _gWin@PAGE
Lloh820:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh821:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh822:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp918:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp919:
LBB19_105:
	mov	x0, x20
	bl	_objc_release
LBB19_106:
	mov	w20, #0                         ; =0x0
LBB19_107:
	mov	x0, x20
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
LBB19_108:
Lloh823:
	adrp	x8, _gWin@PAGE
Lloh824:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh825:
	adrp	x20, l__unnamed_cfstring_.948@PAGE
Lloh826:
	add	x20, x20, l__unnamed_cfstring_.948@PAGEOFF
	cbz	x8, LBB19_101
; %bb.109:
Lloh827:
	adrp	x8, _gRoot@PAGE
Lloh828:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB19_101
; %bb.110:
	adrp	x8, _gRecordMode@PAGE
	ldr	x9, [x8, _gRecordMode@PAGEOFF]
	cbnz	x9, LBB19_112
; %bb.111:
Lloh829:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh830:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x9, [x8, _gRecordMode@PAGEOFF]
LBB19_112:
	adrp	x9, _gCaptureProtection@PAGE
	ldr	x8, [x9, _gCaptureProtection@PAGEOFF]
	cbnz	x8, LBB19_114
; %bb.113:
Lloh831:
	adrp	x8, l__unnamed_cfstring_.30@PAGE
Lloh832:
	add	x8, x8, l__unnamed_cfstring_.30@PAGEOFF
	str	x8, [x9, _gCaptureProtection@PAGEOFF]
LBB19_114:
	adrp	x27, _gBounds.2@PAGE
	ldr	d8, [x27, _gBounds.2@PAGEOFF]
Lloh833:
	adrp	x20, l__unnamed_cfstring_.951@PAGE
Lloh834:
	add	x20, x20, l__unnamed_cfstring_.951@PAGEOFF
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.lt	LBB19_101
; %bb.115:
Lloh835:
	adrp	x8, _gBounds.3@PAGE
Lloh836:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
	fcmp	d9, d0
	b.lt	LBB19_101
; %bb.116:
Ltmp751:
	bl	_sc_device_max_fps
Ltmp752:
; %bb.117:
Lloh837:
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
Lloh838:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGE
Lloh839:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGEOFF]
Lloh840:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.863@PAGE
Lloh841:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.863@PAGEOFF]
Ltmp754:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp755:
; %bb.118:
	mov	x21, x0
	cbz	x0, LBB19_127
; %bb.119:
Lloh842:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.953@PAGE
Lloh843:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.953@PAGEOFF]
Ltmp757:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp758:
; %bb.120:
	fmov	d1, #4.00000000
	fcmp	d0, d1
	fmov	d1, #1.00000000
	fccmp	d0, d1, #8, ls
	fcsel	d10, d0, d1, ge
	b	LBB19_128
LBB19_121:
Ltmp740:
Lloh844:
	adrp	x0, l__unnamed_cfstring_.877@PAGE
Lloh845:
	add	x0, x0, l__unnamed_cfstring_.877@PAGEOFF
	bl	_sc_error
Ltmp741:
; %bb.122:
	mov	x0, x21
	bl	_objc_release
	b	LBB19_124
LBB19_123:
Ltmp743:
Lloh846:
	adrp	x0, l__unnamed_cfstring_.63@PAGE
Lloh847:
	add	x0, x0, l__unnamed_cfstring_.63@PAGEOFF
	bl	_sc_error
Ltmp744:
LBB19_124:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB19_125:
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	cbz	x8, LBB19_106
; %bb.126:
	mov	x19, x8
Lloh848:
	adrp	x8, _gLastError@PAGE
Lloh849:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh850:
	adrp	x9, l__unnamed_cfstring_.63@PAGE
Lloh851:
	add	x9, x9, l__unnamed_cfstring_.63@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	bl	_objc_retainAutorelease
	mov	w20, #0                         ; =0x0
	str	x0, [x19]
	b	LBB19_107
LBB19_127:
	fmov	d10, #1.00000000
LBB19_128:
	mov	x0, x21
	bl	_objc_release
LBB19_129:
	adrp	x8, _gRenderScale@PAGE
	str	d10, [x8, _gRenderScale@PAGEOFF]
	fmul	d0, d8, d10
	fcvtas	x9, d0
	adrp	x10, _gBufW@PAGE
	str	w9, [x10, _gBufW@PAGEOFF]
	fmul	d0, d9, d10
	fcvtas	x8, d0
	adrp	x11, _gBufH@PAGE
	str	w8, [x11, _gBufH@PAGEOFF]
	cmp	w9, #0
	b.gt	LBB19_131
; %bb.130:
	mov	w9, #1                          ; =0x1
	str	w9, [x10, _gBufW@PAGEOFF]
LBB19_131:
	cmp	w8, #0
	b.gt	LBB19_133
; %bb.132:
	mov	w8, #1                          ; =0x1
	str	w8, [x11, _gBufH@PAGEOFF]
LBB19_133:
	lsl	w9, w9, #2
	adrp	x10, _gBufStride@PAGE
	str	w9, [x10, _gBufStride@PAGEOFF]
	mov	w10, w8
	umull	x8, w8, w9
	adrp	x28, _gSlotSize@PAGE
	str	x8, [x28, _gSlotSize@PAGEOFF]
	lsl	x8, x8, #1
	umaddl	x8, w10, w9, x8
	adrp	x25, _gShmTotal@PAGE
	str	x8, [x25, _gShmTotal@PAGEOFF]
Lloh852:
	adrp	x8, _gCanvasSeq@PAGE
Lloh853:
	add	x8, x8, _gCanvasSeq@PAGEOFF
	mov	w9, #1                          ; =0x1
	ldaddal	w9, w21, [x8]
Ltmp760:
	bl	_getpid
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp761:
; %bb.134:
	add	w9, w21, #1
Ltmp762:
Lloh854:
	adrp	x8, _gShmPath@PAGE
Lloh855:
	add	x8, x8, _gShmPath@PAGEOFF
Lloh856:
	adrp	x4, l_.str.954@PAGE
Lloh857:
	add	x4, x4, l_.str.954@PAGEOFF
	stp	x0, x9, [sp]
	mov	x0, x8
	mov	w1, #200                        ; =0xc8
	mov	w2, #0                          ; =0x0
	mov	w3, #200                        ; =0xc8
	bl	___snprintf_chk
Ltmp763:
; %bb.135:
Lloh858:
	adrp	x21, _gShmPath@PAGE
Lloh859:
	add	x21, x21, _gShmPath@PAGEOFF
	mov	x0, x21
	bl	_unlink
Ltmp764:
	mov	w8, #438                        ; =0x1b6
	str	x8, [sp]
	mov	x0, x21
	mov	w1, #1538                       ; =0x602
	bl	_open
Ltmp765:
; %bb.136:
	adrp	x26, _gShmFD@PAGE
	str	w0, [x26, _gShmFD@PAGEOFF]
	tbnz	w0, #31, LBB19_144
; %bb.137:
Ltmp766:
	mov	w1, #438                        ; =0x1b6
	bl	_fchmod
Ltmp767:
; %bb.138:
	ldr	w0, [x26, _gShmFD@PAGEOFF]
	ldr	x1, [x25, _gShmTotal@PAGEOFF]
Ltmp768:
	bl	_ftruncate
Ltmp769:
; %bb.139:
	cbz	w0, LBB19_147
; %bb.140:
Lloh860:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh861:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp770:
	bl	___error
Ltmp771:
; %bb.141:
Lloh862:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh863:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	ldr	w8, [x0]
Ltmp772:
	str	x8, [sp]
Lloh864:
	adrp	x2, l__unnamed_cfstring_.960@PAGE
Lloh865:
	add	x2, x2, l__unnamed_cfstring_.960@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp773:
; %bb.142:
	mov	x20, x0
	bl	_objc_autorelease
	ldr	w0, [x26, _gShmFD@PAGEOFF]
Ltmp774:
	bl	_close
Ltmp775:
LBB19_143:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x26, _gShmFD@PAGEOFF]
Lloh866:
	adrp	x0, _gShmPath@PAGE
Lloh867:
	add	x0, x0, _gShmPath@PAGEOFF
	bl	_unlink
	b	LBB19_101
LBB19_144:
Lloh868:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh869:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp908:
	bl	___error
Ltmp909:
; %bb.145:
Lloh870:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh871:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	ldr	w8, [x0]
Ltmp910:
	stp	x21, x8, [sp]
Lloh872:
	adrp	x2, l__unnamed_cfstring_.957@PAGE
Lloh873:
	add	x2, x2, l__unnamed_cfstring_.957@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp911:
; %bb.146:
	mov	x20, x0
	bl	_objc_autorelease
	b	LBB19_101
LBB19_147:
	ldr	x1, [x25, _gShmTotal@PAGEOFF]
	ldr	w4, [x26, _gShmFD@PAGEOFF]
Ltmp776:
	mov	x0, #0                          ; =0x0
	mov	w2, #3                          ; =0x3
	mov	w3, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_mmap
Ltmp777:
; %bb.148:
	adrp	x23, _gShmLocal@PAGE
	str	x0, [x23, _gShmLocal@PAGEOFF]
	cmn	x0, #1
	b.eq	LBB19_156
; %bb.149:
	ldr	x1, [x25, _gShmTotal@PAGEOFF]
	bl	_bzero
Ltmp778:
	mov	x0, x21
	bl	_rl_cstr
Ltmp779:
; %bb.150:
Ltmp781:
	mov	w8, #2                          ; =0x2
	stp	x8, xzr, [sp, #8]
	str	x0, [sp]
Lloh874:
	adrp	x0, l_.str.964@PAGE
Lloh875:
	add	x0, x0, l_.str.964@PAGEOFF
	mov	w1, #3                          ; =0x3
	bl	_rl_c
Ltmp782:
; %bb.151:
	cmp	x0, #0
	b.le	LBB19_159
; %bb.152:
	adrp	x8, _gShmRemoteFD@PAGE
	str	w0, [x8, _gShmRemoteFD@PAGEOFF]
	ldr	x8, [x25, _gShmTotal@PAGEOFF]
	sxtw	x9, w0
Ltmp783:
	stp	x9, xzr, [sp, #32]
	mov	w9, #1                          ; =0x1
	mov	w10, #3                         ; =0x3
	stp	x10, x9, [sp, #16]
	stp	xzr, x8, [sp]
Lloh876:
	adrp	x0, l_.str.968@PAGE
Lloh877:
	add	x0, x0, l_.str.968@PAGEOFF
	mov	w1, #6                          ; =0x6
	bl	_rl_c
Ltmp784:
; %bb.153:
	add	x8, x0, #1
	cmp	x8, #1
	b.hi	LBB19_161
; %bb.154:
Lloh878:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh879:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh880:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh881:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp892:
	str	x0, [sp]
Lloh882:
	adrp	x2, l__unnamed_cfstring_.971@PAGE
Lloh883:
	add	x2, x2, l__unnamed_cfstring_.971@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp893:
; %bb.155:
	mov	x20, x0
	bl	_objc_autorelease
	b	LBB19_204
LBB19_156:
	mov	x8, #-1                         ; =0xffffffffffffffff
	str	x8, [x23, _gShmLocal@PAGEOFF]
Lloh884:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh885:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp902:
	bl	___error
Ltmp903:
; %bb.157:
Lloh886:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh887:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	ldr	w8, [x0]
Ltmp904:
	str	x8, [sp]
Lloh888:
	adrp	x2, l__unnamed_cfstring_.963@PAGE
Lloh889:
	add	x2, x2, l__unnamed_cfstring_.963@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp905:
; %bb.158:
	mov	x20, x0
	bl	_objc_autorelease
	ldr	w0, [x26, _gShmFD@PAGEOFF]
Ltmp906:
	bl	_close
Ltmp907:
	b	LBB19_143
LBB19_159:
Lloh890:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh891:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh892:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh893:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp897:
	stp	x21, x0, [sp]
Lloh894:
	adrp	x2, l__unnamed_cfstring_.967@PAGE
Lloh895:
	add	x2, x2, l__unnamed_cfstring_.967@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp898:
; %bb.160:
	mov	x20, x0
	bl	_objc_autorelease
Ltmp899:
	bl	_sc_teardown_native
Ltmp900:
	b	LBB19_101
LBB19_161:
	adrp	x8, _gShmRemoteBase@PAGE
	str	x0, [x8, _gShmRemoteBase@PAGEOFF]
Ltmp785:
Lloh896:
	adrp	x0, l_.str.972@PAGE
Lloh897:
	add	x0, x0, l_.str.972@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_rl_c
Ltmp786:
; %bb.162:
	adrp	x8, _gShmColorSpace@PAGE
	str	x0, [x8, _gShmColorSpace@PAGEOFF]
	cbz	x0, LBB19_179
; %bb.163:
Ltmp787:
	mov	x19, x8
	bl	_CGColorSpaceCreateDeviceRGB
Ltmp788:
; %bb.164:
	mov	x21, #0                         ; =0x0
	adrp	x25, _gLocalColorSpace@PAGE
	str	x0, [x25, _gLocalColorSpace@PAGEOFF]
Lloh898:
	adrp	x26, _gSlotCtx@PAGE
Lloh899:
	add	x26, x26, _gSlotCtx@PAGEOFF
LBB19_165:                              ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x23, _gShmLocal@PAGEOFF]
	ldr	x9, [x28, _gSlotSize@PAGEOFF]
	mul	x9, x9, x21
	add	x0, x8, x9
Lloh900:
	adrp	x8, _gBufW@PAGE
Lloh901:
	ldrsw	x1, [x8, _gBufW@PAGEOFF]
Lloh902:
	adrp	x8, _gBufH@PAGE
Lloh903:
	ldrsw	x2, [x8, _gBufH@PAGEOFF]
Lloh904:
	adrp	x8, _gBufStride@PAGE
Lloh905:
	ldrsw	x4, [x8, _gBufStride@PAGEOFF]
	ldr	x5, [x25, _gLocalColorSpace@PAGEOFF]
Ltmp789:
	mov	w3, #8                          ; =0x8
	mov	w6, #16385                      ; =0x4001
	bl	_CGBitmapContextCreate
Ltmp790:
; %bb.166:                              ;   in Loop: Header=BB19_165 Depth=1
	add	x22, x26, x21, lsl #3
	str	x0, [x22]
	cbz	x0, LBB19_180
; %bb.167:                              ;   in Loop: Header=BB19_165 Depth=1
Ltmp791:
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetShouldAntialias
Ltmp792:
; %bb.168:                              ;   in Loop: Header=BB19_165 Depth=1
	ldr	x0, [x22]
Ltmp793:
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetAllowsAntialiasing
Ltmp794:
; %bb.169:                              ;   in Loop: Header=BB19_165 Depth=1
	add	x21, x21, #1
	cmp	x21, #3
	b.ne	LBB19_165
; %bb.170:
Ltmp796:
	bl	_sc_text_cache_clear
Ltmp797:
; %bb.171:
	mov	x23, #0                         ; =0x0
Lloh906:
	adrp	x25, _gSlotProvider@PAGE
Lloh907:
	add	x25, x25, _gSlotProvider@PAGEOFF
	stp	xzr, xzr, [x25]
	str	xzr, [x25, #16]
Lloh908:
	adrp	x26, _gSlotImage@PAGE
Lloh909:
	add	x26, x26, _gSlotImage@PAGEOFF
	stp	xzr, xzr, [x26, #8]
	str	xzr, [x26]
	adrp	x9, _gSlotHasImages@PAGE
	mov	w8, #1                          ; =0x1
Lloh910:
	adrp	x21, l_.str.979@PAGE
Lloh911:
	add	x21, x21, l_.str.979@PAGEOFF
	strb	w8, [x9, _gSlotHasImages@PAGEOFF]
LBB19_172:                              ; =>This Inner Loop Header: Depth=1
Lloh912:
	adrp	x8, _gShmRemoteBase@PAGE
Lloh913:
	ldr	x8, [x8, _gShmRemoteBase@PAGEOFF]
	ldr	x9, [x28, _gSlotSize@PAGEOFF]
	madd	x8, x9, x23, x8
Ltmp798:
	stp	x9, xzr, [sp, #16]
	stp	xzr, x8, [sp]
	mov	x0, x21
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp799:
; %bb.173:                              ;   in Loop: Header=BB19_172 Depth=1
	mov	x4, x0
	add	x8, x25, x23, lsl #3
	str	x0, [x8]
	cbz	x0, LBB19_182
; %bb.174:                              ;   in Loop: Header=BB19_172 Depth=1
Lloh914:
	adrp	x8, _gBufW@PAGE
Lloh915:
	ldrsw	x0, [x8, _gBufW@PAGEOFF]
Lloh916:
	adrp	x8, _gBufH@PAGE
Lloh917:
	ldrsw	x1, [x8, _gBufH@PAGEOFF]
Lloh918:
	adrp	x8, _gBufStride@PAGE
Lloh919:
	ldrsw	x2, [x8, _gBufStride@PAGEOFF]
	ldr	x3, [x19, _gShmColorSpace@PAGEOFF]
Ltmp800:
	bl	_sc_remote_create_cgimage
Ltmp801:
; %bb.175:                              ;   in Loop: Header=BB19_172 Depth=1
	add	x8, x26, x23, lsl #3
	str	x0, [x8]
	cbz	x0, LBB19_182
; %bb.176:                              ;   in Loop: Header=BB19_172 Depth=1
	add	x23, x23, #1
	cmp	x23, #3
	b.ne	LBB19_172
; %bb.177:
	adrp	x8, _gSlotHasImages@PAGE
	ldrb	w8, [x8, _gSlotHasImages@PAGEOFF]
	tbz	w8, #0, LBB19_183
; %bb.178:
Ltmp803:
	mov	w8, #3                          ; =0x3
	str	x8, [sp]
Lloh920:
	adrp	x0, l__unnamed_cfstring_.985@PAGE
Lloh921:
	add	x0, x0, l__unnamed_cfstring_.985@PAGEOFF
	bl	_rl_log
Ltmp804:
	adrp	x21, _gBounds.3@PAGE
	b	LBB19_184
LBB19_179:
Lloh922:
	adrp	x20, l__unnamed_cfstring_.975@PAGE
Lloh923:
	add	x20, x20, l__unnamed_cfstring_.975@PAGEOFF
	b	LBB19_204
LBB19_180:
Ltmp889:
	bl	_sc_teardown_native
Ltmp890:
; %bb.181:
Lloh924:
	adrp	x20, l__unnamed_cfstring_.978@PAGE
Lloh925:
	add	x20, x20, l__unnamed_cfstring_.978@PAGEOFF
	b	LBB19_101
LBB19_182:
	adrp	x8, _gSlotHasImages@PAGE
	strb	wzr, [x8, _gSlotHasImages@PAGEOFF]
LBB19_183:
Ltmp805:
Lloh926:
	adrp	x0, l__unnamed_cfstring_.982@PAGE
Lloh927:
	add	x0, x0, l__unnamed_cfstring_.982@PAGEOFF
	bl	_rl_log
Ltmp806:
	adrp	x21, _gBounds.3@PAGE
LBB19_184:
Lloh928:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.986@PAGE
Lloh929:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.986@PAGEOFF]
Lloh930:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh931:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
Ltmp807:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp808:
; %bb.185:
	adrp	x23, _gLayer@PAGE
	ldr	x8, [x23, _gLayer@PAGEOFF]
	str	x0, [x23, _gLayer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x23, _gLayer@PAGEOFF]
	cbz	x0, LBB19_203
; %bb.186:
Lloh932:
	adrp	x8, _gBounds.0@PAGE
Lloh933:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh934:
	adrp	x8, _gBounds.1@PAGE
Lloh935:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x27, _gBounds.2@PAGEOFF]
	ldr	d3, [x21, _gBounds.3@PAGEOFF]
Lloh936:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.991@PAGE
Lloh937:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.991@PAGEOFF]
Ltmp809:
	bl	_objc_msgSend
Ltmp810:
; %bb.187:
Lloh938:
	adrp	x8, _gRenderScale@PAGE
Lloh939:
	ldr	d0, [x8, _gRenderScale@PAGEOFF]
	ldr	x0, [x23, _gLayer@PAGEOFF]
Lloh940:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.993@PAGE
Lloh941:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.993@PAGEOFF]
Ltmp811:
	bl	_objc_msgSend
Ltmp812:
; %bb.188:
	ldr	x0, [x23, _gLayer@PAGEOFF]
Lloh942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.998@PAGE
Lloh943:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.998@PAGEOFF]
Ltmp813:
Lloh944:
	adrp	x2, l__unnamed_cfstring_.996@PAGE
Lloh945:
	add	x2, x2, l__unnamed_cfstring_.996@PAGEOFF
	bl	_objc_msgSend
Ltmp814:
; %bb.189:
	ldr	x0, [x23, _gLayer@PAGEOFF]
Lloh946:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.871@PAGE
Lloh947:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.871@PAGEOFF]
Ltmp815:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp816:
; %bb.190:
Lloh948:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGE
Lloh949:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGEOFF]
Lloh950:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh951:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp817:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp818:
; %bb.191:
	mov	x21, x0
	bl	_objc_retainAutorelease
Lloh952:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1000@PAGE
Lloh953:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1000@PAGEOFF]
Ltmp819:
	bl	_objc_msgSend
Ltmp820:
; %bb.192:
	mov	x2, x0
	ldr	x0, [x23, _gLayer@PAGEOFF]
Lloh954:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh955:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Ltmp821:
	bl	_objc_msgSend
Ltmp822:
; %bb.193:
	mov	x0, x21
	bl	_objc_release
Lloh956:
	adrp	x8, _gRoot@PAGE
Lloh957:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp823:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp824:
; %bb.194:
	mov	x21, x0
	ldr	x2, [x23, _gLayer@PAGEOFF]
Lloh958:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1002@PAGE
Lloh959:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1002@PAGEOFF]
Ltmp825:
	bl	_objc_msgSend
Ltmp826:
; %bb.195:
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x23, _gLayer@PAGEOFF]
Ltmp827:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp828:
; %bb.196:
	mov	x27, x0
	cbz	x0, LBB19_205
; %bb.197:
Lloh960:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh961:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp829:
	mov	x0, x27
	mov	x1, x19
	bl	_objc_msgSend
Ltmp830:
; %bb.198:
	adrp	x22, _gLayerRemote@PAGE
	str	x0, [x22, _gLayerRemote@PAGEOFF]
	cbz	x0, LBB19_206
; %bb.199:
Lloh962:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGE
Lloh963:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGEOFF]
Ltmp831:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp832:
; %bb.200:
Ltmp834:
	mov	x20, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp835:
; %bb.201:
	mov	x21, x0
	cbz	x0, LBB19_208
; %bb.202:
Ltmp836:
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
Ltmp837:
	b	LBB19_209
LBB19_203:
Lloh964:
	adrp	x20, l__unnamed_cfstring_.989@PAGE
Lloh965:
	add	x20, x20, l__unnamed_cfstring_.989@PAGEOFF
LBB19_204:
Ltmp894:
	bl	_sc_teardown_native
Ltmp895:
	b	LBB19_101
LBB19_205:
	adrp	x8, _gLayerRemote@PAGE
	str	xzr, [x8, _gLayerRemote@PAGEOFF]
LBB19_206:
Ltmp886:
	bl	_sc_teardown_native
Ltmp887:
; %bb.207:
	mov	w21, #0                         ; =0x0
Lloh966:
	adrp	x20, l__unnamed_cfstring_.1005@PAGE
Lloh967:
	add	x20, x20, l__unnamed_cfstring_.1005@PAGEOFF
	b	LBB19_235
LBB19_208:
	mov	x0, #0                          ; =0x0
LBB19_209:
	adrp	x8, _gScreenRemote@PAGE
	str	x0, [x8, _gScreenRemote@PAGEOFF]
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB19_210:
Lloh968:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1006@PAGE
Lloh969:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1006@PAGEOFF]
Lloh970:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1008@PAGE
Lloh971:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1008@PAGEOFF]
Ltmp839:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp840:
; %bb.211:
	mov	x20, x0
Lloh972:
	adrp	x8, _gRoot@PAGE
Lloh973:
	ldr	x2, [x8, _gRoot@PAGEOFF]
Lloh974:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1009@PAGE
Lloh975:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.1009@PAGEOFF]
Lloh976:
	adrp	x8, _UIScreenCapturedDidChangeNotification@GOTPAGE
Lloh977:
	ldr	x8, [x8, _UIScreenCapturedDidChangeNotification@GOTPAGEOFF]
Lloh978:
	ldr	x4, [x8]
Lloh979:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1011@PAGE
Lloh980:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1011@PAGEOFF]
Ltmp841:
	mov	x5, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp842:
; %bb.212:
	mov	x0, x20
	bl	_objc_release
	adrp	x8, _gCaptureObserverRegistered@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCaptureObserverRegistered@PAGEOFF]
LBB19_213:
Lloh981:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh982:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
Ltmp847:
	bl	_CACurrentMediaTime
Ltmp848:
	adrp	x20, _gRenderScale@PAGE
; %bb.214:
	adrp	x8, _gLastCapturePoll@PAGE
	str	d0, [x8, _gLastCapturePoll@PAGEOFF]
Ltmp849:
	mov	w0, #1                          ; =0x1
	bl	_sc_refresh_capture_state
Ltmp850:
; %bb.215:
Ltmp851:
	bl	_sc_reinforce_passthrough
Ltmp852:
; %bb.216:
Ltmp853:
Lloh983:
	adrp	x0, _gRenderLock@PAGE
Lloh984:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp854:
; %bb.217:
	adrp	x8, _gPendingScene@PAGE
	ldr	x0, [x8, _gPendingScene@PAGEOFF]
	str	xzr, [x8, _gPendingScene@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gActiveScene@PAGE
	ldr	x0, [x8, _gActiveScene@PAGEOFF]
	str	xzr, [x8, _gActiveScene@PAGEOFF]
	bl	_objc_release
Lloh985:
	adrp	x8, _gNeedsDraw@PAGE
	strb	wzr, [x8, _gNeedsDraw@PAGEOFF]
Lloh986:
	adrp	x8, _gPendingGen@PAGE
	str	wzr, [x8, _gPendingGen@PAGEOFF]
Lloh987:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh988:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh989:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh990:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh991:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh992:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh993:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh994:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh995:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh996:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh997:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh998:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh999:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh1000:
	adrp	x8, _gViewW@PAGE
	str	d8, [x8, _gViewW@PAGEOFF]
Lloh1001:
	adrp	x8, _gViewH@PAGE
	str	d9, [x8, _gViewH@PAGEOFF]
	ldr	d0, [x20, _gRenderScale@PAGEOFF]
Lloh1002:
	adrp	x8, _gDpr@PAGE
	str	d0, [x8, _gDpr@PAGEOFF]
Lloh1003:
	adrp	x8, _gVH@PAGE
	str	d9, [x8, _gVH@PAGEOFF]
Lloh1004:
	adrp	x8, _gDrawClearMs@PAGE
	str	xzr, [x8, _gDrawClearMs@PAGEOFF]
Lloh1005:
	adrp	x8, _gDrawRenderMs@PAGE
	str	xzr, [x8, _gDrawRenderMs@PAGEOFF]
Lloh1006:
	adrp	x8, _gDrawPresentMs@PAGE
	str	xzr, [x8, _gDrawPresentMs@PAGEOFF]
Lloh1007:
	adrp	x8, _gLastClearMs@PAGE
	str	xzr, [x8, _gLastClearMs@PAGEOFF]
Lloh1008:
	adrp	x8, _gLastRenderMs@PAGE
	str	xzr, [x8, _gLastRenderMs@PAGEOFF]
Lloh1009:
	adrp	x8, _gLastPresentMs@PAGE
	str	xzr, [x8, _gLastPresentMs@PAGEOFF]
Lloh1010:
	adrp	x8, _gPresentCalls@PAGE
	str	xzr, [x8, _gPresentCalls@PAGEOFF]
Lloh1011:
	adrp	x8, _gLegacyPresentCalls@PAGE
	str	xzr, [x8, _gLegacyPresentCalls@PAGEOFF]
Lloh1012:
	adrp	x8, _gLastTickTime@PAGE
	str	xzr, [x8, _gLastTickTime@PAGEOFF]
Lloh1013:
	adrp	x8, _gTickAcc@PAGE
	str	xzr, [x8, _gTickAcc@PAGEOFF]
Lloh1014:
	adrp	x8, _gTickCnt@PAGE
	str	wzr, [x8, _gTickCnt@PAGEOFF]
Lloh1015:
	adrp	x8, _gFpsWindowDraws@PAGE
	str	wzr, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh1016:
	adrp	x8, _gTotalTicks@PAGE
	str	wzr, [x8, _gTotalTicks@PAGEOFF]
Lloh1017:
	adrp	x8, _gLastDrawTime@PAGE
	str	xzr, [x8, _gLastDrawTime@PAGEOFF]
Ltmp855:
	bl	_CACurrentMediaTime
Ltmp856:
; %bb.218:
Lloh1018:
	adrp	x8, _gFpsWindowStart@PAGE
	str	d0, [x8, _gFpsWindowStart@PAGEOFF]
Lloh1019:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh1020:
	adrp	x8, _gTitleSeen@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gTitleSeen@PAGEOFF]
Lloh1021:
	adrp	x8, _gTitleReady@PAGE
	strb	w9, [x8, _gTitleReady@PAGEOFF]
Lloh1022:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Ltmp857:
Lloh1023:
	adrp	x0, _gRenderLock@PAGE
Lloh1024:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp858:
; %bb.219:
Ltmp859:
	bl	_CACurrentMediaTime
Ltmp860:
; %bb.220:
Lloh1025:
	adrp	x8, _gSetupTime@PAGE
	str	d0, [x8, _gSetupTime@PAGEOFF]
Lloh1026:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh1027:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh1028:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1029:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh1030:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Ltmp861:
	bl	_sc_device_max_fps
Ltmp862:
; %bb.221:
Lloh1031:
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
Lloh1032:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1015@PAGE
Lloh1033:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1015@PAGEOFF]
Lloh1034:
	adrp	x8, _gRoot@PAGE
Lloh1035:
	ldr	x2, [x8, _gRoot@PAGEOFF]
Lloh1036:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1016@PAGE
Lloh1037:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.1016@PAGEOFF]
Lloh1038:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1018@PAGE
Lloh1039:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1018@PAGEOFF]
Ltmp863:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp864:
; %bb.222:
	adrp	x20, _gDisplayLink@PAGE
	ldr	x8, [x20, _gDisplayLink@PAGEOFF]
	str	x0, [x20, _gDisplayLink@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x20, [x20, _gDisplayLink@PAGEOFF]
	cbz	x20, LBB19_226
; %bb.223:
Lloh1040:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1019@PAGE
Lloh1041:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1019@PAGEOFF]
Lloh1042:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1021@PAGE
Lloh1043:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1021@PAGEOFF]
Ltmp865:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp866:
; %bb.224:
	mov	x21, x0
Lloh1044:
	adrp	x8, _NSRunLoopCommonModes@GOTPAGE
Lloh1045:
	ldr	x8, [x8, _NSRunLoopCommonModes@GOTPAGEOFF]
Lloh1046:
	ldr	x3, [x8]
Lloh1047:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1023@PAGE
Lloh1048:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1023@PAGEOFF]
Ltmp867:
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp868:
; %bb.225:
	mov	x0, x21
	bl	_objc_release
	mov	w20, #1                         ; =0x1
LBB19_226:
Ltmp873:
	movi.2d	v0, #0000000000000000
	mov	w0, #1                          ; =0x1
	bl	_sc_update_display_link_rate
Ltmp874:
; %bb.227:
	tbnz	w20, #0, LBB19_229
; %bb.228:
Ltmp875:
Lloh1049:
	adrp	x0, l__unnamed_cfstring_.1029@PAGE
Lloh1050:
	add	x0, x0, l__unnamed_cfstring_.1029@PAGEOFF
	bl	_sc_use_timer_driver
Ltmp876:
LBB19_229:
	mov	w8, #1                          ; =0x1
	strb	w8, [x24, _gNativeReady@PAGEOFF]
Lloh1051:
	adrp	x8, _gCaptureProtection@PAGE
Lloh1052:
	ldr	x0, [x8, _gCaptureProtection@PAGEOFF]
Lloh1053:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh1054:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp877:
Lloh1055:
	adrp	x2, l__unnamed_cfstring_.33@PAGE
Lloh1056:
	add	x2, x2, l__unnamed_cfstring_.33@PAGEOFF
	bl	_objc_msgSend
Ltmp878:
; %bb.230:
	cbz	w0, LBB19_232
; %bb.231:
Ltmp879:
	mov	w0, #1                          ; =0x1
	bl	_sc_apply_capture_protection
Ltmp880:
LBB19_232:
	ldr	x21, [x22, _gLayerRemote@PAGEOFF]
Lloh1057:
	adrp	x8, _gRenderScale@PAGE
Lloh1058:
	ldr	d10, [x8, _gRenderScale@PAGEOFF]
Lloh1059:
	adrp	x8, _gBufW@PAGE
Lloh1060:
	ldr	w22, [x8, _gBufW@PAGEOFF]
Lloh1061:
	adrp	x8, _gBufH@PAGE
Lloh1062:
	ldr	w23, [x8, _gBufH@PAGEOFF]
Lloh1063:
	adrp	x8, _gBufStride@PAGE
Lloh1064:
	ldr	w25, [x8, _gBufStride@PAGEOFF]
Lloh1065:
	adrp	x8, _gSlotHasImages@PAGE
	ldrb	w26, [x8, _gSlotHasImages@PAGEOFF]
Lloh1066:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1067:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1068:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh1069:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp881:
Lloh1070:
	adrp	x2, _gShmPath@PAGE
Lloh1071:
	add	x2, x2, _gShmPath@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp882:
; %bb.233:
	mov	x20, x0
Lloh1072:
	adrp	x8, l__unnamed_cfstring_.1038@PAGE
Lloh1073:
	add	x8, x8, l__unnamed_cfstring_.1038@PAGEOFF
Lloh1074:
	adrp	x9, l__unnamed_cfstring_.1035@PAGE
Lloh1075:
	add	x9, x9, l__unnamed_cfstring_.1035@PAGEOFF
	cmp	w26, #0
	csel	x8, x9, x8, ne
	adrp	x9, _gUseTimerDriver@PAGE
Lloh1076:
	adrp	x10, l__unnamed_cfstring_.199@PAGE
Lloh1077:
	add	x10, x10, l__unnamed_cfstring_.199@PAGEOFF
	ldrb	w9, [x9, _gUseTimerDriver@PAGEOFF]
Lloh1078:
	adrp	x11, l__unnamed_cfstring_.196@PAGE
Lloh1079:
	add	x11, x11, l__unnamed_cfstring_.196@PAGEOFF
	cmp	w9, #0
	csel	x9, x11, x10, ne
Lloh1080:
	adrp	x10, _gDeviceMaxFps@PAGE
Lloh1081:
	ldr	w10, [x10, _gDeviceMaxFps@PAGEOFF]
Ltmp883:
	stp	x9, x10, [sp, #80]
	stp	x8, x0, [sp, #64]
	mov	w8, #3                          ; =0x3
	stp	x8, x25, [sp, #48]
	stp	x22, x23, [sp, #32]
	stp	d9, d10, [sp, #16]
	str	d8, [sp, #8]
Lloh1082:
	adrp	x0, l__unnamed_cfstring_.1032@PAGE
Lloh1083:
	add	x0, x0, l__unnamed_cfstring_.1032@PAGEOFF
	str	x21, [sp]
	bl	_rl_log
Ltmp884:
; %bb.234:
	mov	x0, x20
	bl	_objc_release
	mov	x20, #0                         ; =0x0
	mov	w21, #1                         ; =0x1
LBB19_235:
	mov	x0, x27
	bl	_objc_release
	tbnz	w21, #0, LBB19_92
	b	LBB19_102
LBB19_236:
Ltmp639:
	mov	x21, x1
	mov	x23, x0
	bl	_objc_end_catch
	b	LBB19_279
LBB19_237:
Ltmp833:
	b	LBB19_239
LBB19_238:
Ltmp838:
LBB19_239:
	mov	x19, x1
	mov	x23, x0
	cmp	w19, #1
	b.ne	LBB19_268
; %bb.240:
	mov	x0, x23
	bl	_objc_begin_catch
	adrp	x8, _gScreenRemote@PAGE
	str	xzr, [x8, _gScreenRemote@PAGEOFF]
	bl	_objc_end_catch
	b	LBB19_210
LBB19_241:
Ltmp843:
	mov	x19, x1
	mov	x23, x0
	cmp	w19, #1
	b.ne	LBB19_268
; %bb.242:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp844:
	str	x20, [sp]
Lloh1084:
	adrp	x0, l__unnamed_cfstring_.1014@PAGE
Lloh1085:
	add	x0, x0, l__unnamed_cfstring_.1014@PAGEOFF
	bl	_rl_log
Ltmp845:
; %bb.243:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_213
LBB19_244:
Ltmp846:
	b	LBB19_249
LBB19_245:
Ltmp869:
	mov	x19, x1
	mov	x23, x0
	cmp	w19, #1
	b.ne	LBB19_268
; %bb.246:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp870:
	str	x20, [sp]
Lloh1086:
	adrp	x0, l__unnamed_cfstring_.1026@PAGE
Lloh1087:
	add	x0, x0, l__unnamed_cfstring_.1026@PAGEOFF
	bl	_rl_log
Ltmp871:
; %bb.247:
	adrp	x8, _gDisplayLink@PAGE
	ldr	x0, [x8, _gDisplayLink@PAGEOFF]
	str	xzr, [x8, _gDisplayLink@PAGEOFF]
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB19_226
LBB19_248:
Ltmp872:
LBB19_249:
	mov	x19, x1
	mov	x23, x0
	bl	_objc_end_catch
	b	LBB19_268
LBB19_250:
Ltmp891:
	b	LBB19_267
LBB19_251:
Ltmp885:
	b	LBB19_267
LBB19_252:
Ltmp888:
	b	LBB19_267
LBB19_253:
Ltmp780:
	b	LBB19_267
LBB19_254:
Ltmp901:
	b	LBB19_267
LBB19_255:
Ltmp802:
	b	LBB19_267
LBB19_256:
Ltmp896:
	b	LBB19_267
LBB19_257:
Ltmp759:
	b	LBB19_259
LBB19_258:
Ltmp756:
LBB19_259:
	mov	x19, x1
	mov	x23, x0
	cmp	w19, #1
	b.ne	LBB19_268
; %bb.260:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	fmov	d10, #1.00000000
	b	LBB19_129
LBB19_261:
Ltmp753:
	b	LBB19_267
LBB19_262:
Ltmp795:
	b	LBB19_267
LBB19_263:
Ltmp923:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_285
; %bb.264:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_97
LBB19_265:
Ltmp707:
	b	LBB19_278
LBB19_266:
Ltmp912:
LBB19_267:
	mov	x19, x1
	mov	x23, x0
LBB19_268:
	cmp	w19, #1
	b.ne	LBB19_285
; %bb.269:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Lloh1088:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1089:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1090:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh1091:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp913:
	str	x21, [sp]
Lloh1092:
	adrp	x2, l__unnamed_cfstring_.1041@PAGE
Lloh1093:
	add	x2, x2, l__unnamed_cfstring_.1041@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp914:
; %bb.270:
	mov	x20, x0
	bl	_objc_autorelease
Ltmp915:
	bl	_sc_teardown_native
Ltmp916:
; %bb.271:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_101
LBB19_272:
Ltmp917:
	b	LBB19_284
LBB19_273:
Ltmp920:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_285
; %bb.274:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_105
LBB19_275:
Ltmp652:
	b	LBB19_278
LBB19_276:
Ltmp745:
	b	LBB19_278
LBB19_277:
Ltmp742:
LBB19_278:
	mov	x21, x1
	mov	x23, x0
LBB19_279:
	cmp	w21, #1
	b.ne	LBB19_285
; %bb.280:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1094:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1095:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1096:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh1097:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp746:
	str	x20, [sp]
Lloh1098:
	adrp	x2, l__unnamed_cfstring_.882@PAGE
Lloh1099:
	add	x2, x2, l__unnamed_cfstring_.882@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp747:
; %bb.281:
Ltmp748:
	mov	x21, x0
	bl	_sc_error
Ltmp749:
; %bb.282:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_125
LBB19_283:
Ltmp750:
LBB19_284:
	mov	x23, x0
	bl	_objc_end_catch
LBB19_285:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh678, Lloh679
	.loh AdrpLdrGot	Lloh676, Lloh677
	.loh AdrpAdd	Lloh680, Lloh681
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpAdd	Lloh688, Lloh689
	.loh AdrpAdrp	Lloh686, Lloh687
	.loh AdrpLdr	Lloh690, Lloh691
	.loh AdrpLdr	Lloh692, Lloh693
	.loh AdrpLdr	Lloh696, Lloh697
	.loh AdrpAdrp	Lloh694, Lloh696
	.loh AdrpLdr	Lloh694, Lloh695
	.loh AdrpLdr	Lloh698, Lloh699
	.loh AdrpLdr	Lloh700, Lloh701
	.loh AdrpAdd	Lloh702, Lloh703
	.loh AdrpLdr	Lloh704, Lloh705
	.loh AdrpLdr	Lloh708, Lloh709
	.loh AdrpAdrp	Lloh706, Lloh708
	.loh AdrpLdr	Lloh706, Lloh707
	.loh AdrpLdr	Lloh710, Lloh711
	.loh AdrpLdr	Lloh712, Lloh713
	.loh AdrpLdr	Lloh716, Lloh717
	.loh AdrpAdrp	Lloh714, Lloh716
	.loh AdrpLdr	Lloh714, Lloh715
	.loh AdrpLdr	Lloh718, Lloh719
	.loh AdrpLdr	Lloh720, Lloh721
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpLdrGotLdr	Lloh722, Lloh723, Lloh724
	.loh AdrpLdr	Lloh727, Lloh728
	.loh AdrpLdr	Lloh729, Lloh730
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpAdd	Lloh733, Lloh734
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpAdd	Lloh739, Lloh740
	.loh AdrpAdd	Lloh741, Lloh742
	.loh AdrpAdd	Lloh743, Lloh744
	.loh AdrpAdd	Lloh745, Lloh746
	.loh AdrpAdd	Lloh747, Lloh748
	.loh AdrpAdd	Lloh749, Lloh750
	.loh AdrpLdr	Lloh751, Lloh752
	.loh AdrpLdr	Lloh753, Lloh754
	.loh AdrpLdr	Lloh755, Lloh756
	.loh AdrpLdr	Lloh757, Lloh758
	.loh AdrpLdr	Lloh759, Lloh760
	.loh AdrpLdr	Lloh761, Lloh762
	.loh AdrpAdrp	Lloh765, Lloh766
	.loh AdrpAdrp	Lloh764, Lloh765
	.loh AdrpAdrp	Lloh763, Lloh764
	.loh AdrpLdr	Lloh767, Lloh768
	.loh AdrpAdd	Lloh769, Lloh770
	.loh AdrpAdd	Lloh771, Lloh772
	.loh AdrpAdd	Lloh773, Lloh774
	.loh AdrpAdd	Lloh775, Lloh776
	.loh AdrpAdd	Lloh777, Lloh778
	.loh AdrpAdd	Lloh779, Lloh780
	.loh AdrpAdd	Lloh781, Lloh782
	.loh AdrpAdd	Lloh783, Lloh784
	.loh AdrpAdd	Lloh785, Lloh786
	.loh AdrpAdd	Lloh787, Lloh788
	.loh AdrpAdd	Lloh789, Lloh790
	.loh AdrpAdd	Lloh791, Lloh792
	.loh AdrpLdr	Lloh795, Lloh796
	.loh AdrpAdrp	Lloh793, Lloh795
	.loh AdrpLdr	Lloh793, Lloh794
	.loh AdrpLdr	Lloh797, Lloh798
	.loh AdrpLdr	Lloh799, Lloh800
	.loh AdrpAdrp	Lloh809, Lloh810
	.loh AdrpAdrp	Lloh808, Lloh809
	.loh AdrpAdrp	Lloh807, Lloh808
	.loh AdrpAdrp	Lloh806, Lloh807
	.loh AdrpAdrp	Lloh804, Lloh805
	.loh AdrpAdrp	Lloh803, Lloh804
	.loh AdrpAdd	Lloh801, Lloh802
	.loh AdrpLdrGotLdr	Lloh811, Lloh812, Lloh813
	.loh AdrpAdd	Lloh814, Lloh815
	.loh AdrpAdd	Lloh816, Lloh817
	.loh AdrpLdr	Lloh821, Lloh822
	.loh AdrpAdrp	Lloh819, Lloh821
	.loh AdrpLdr	Lloh819, Lloh820
	.loh AdrpAdrp	Lloh818, Lloh819
	.loh AdrpAdd	Lloh825, Lloh826
	.loh AdrpLdr	Lloh823, Lloh824
	.loh AdrpLdr	Lloh827, Lloh828
	.loh AdrpAdd	Lloh829, Lloh830
	.loh AdrpAdd	Lloh831, Lloh832
	.loh AdrpAdd	Lloh833, Lloh834
	.loh AdrpLdr	Lloh835, Lloh836
	.loh AdrpLdr	Lloh840, Lloh841
	.loh AdrpAdrp	Lloh838, Lloh840
	.loh AdrpLdr	Lloh838, Lloh839
	.loh AdrpAdrp	Lloh837, Lloh838
	.loh AdrpLdr	Lloh842, Lloh843
	.loh AdrpAdd	Lloh844, Lloh845
	.loh AdrpAdd	Lloh846, Lloh847
	.loh AdrpAdd	Lloh850, Lloh851
	.loh AdrpLdr	Lloh848, Lloh849
	.loh AdrpAdd	Lloh852, Lloh853
	.loh AdrpAdd	Lloh856, Lloh857
	.loh AdrpAdd	Lloh854, Lloh855
	.loh AdrpAdd	Lloh858, Lloh859
	.loh AdrpLdr	Lloh860, Lloh861
	.loh AdrpAdd	Lloh864, Lloh865
	.loh AdrpLdr	Lloh862, Lloh863
	.loh AdrpAdd	Lloh866, Lloh867
	.loh AdrpLdr	Lloh868, Lloh869
	.loh AdrpAdd	Lloh872, Lloh873
	.loh AdrpLdr	Lloh870, Lloh871
	.loh AdrpAdd	Lloh874, Lloh875
	.loh AdrpAdd	Lloh876, Lloh877
	.loh AdrpAdd	Lloh882, Lloh883
	.loh AdrpLdr	Lloh880, Lloh881
	.loh AdrpLdr	Lloh878, Lloh879
	.loh AdrpLdr	Lloh884, Lloh885
	.loh AdrpAdd	Lloh888, Lloh889
	.loh AdrpLdr	Lloh886, Lloh887
	.loh AdrpAdd	Lloh894, Lloh895
	.loh AdrpLdr	Lloh892, Lloh893
	.loh AdrpLdr	Lloh890, Lloh891
	.loh AdrpAdd	Lloh896, Lloh897
	.loh AdrpAdd	Lloh898, Lloh899
	.loh AdrpLdr	Lloh904, Lloh905
	.loh AdrpAdrp	Lloh902, Lloh904
	.loh AdrpLdr	Lloh902, Lloh903
	.loh AdrpAdrp	Lloh900, Lloh902
	.loh AdrpLdr	Lloh900, Lloh901
	.loh AdrpAdd	Lloh910, Lloh911
	.loh AdrpAdd	Lloh908, Lloh909
	.loh AdrpAdd	Lloh906, Lloh907
	.loh AdrpLdr	Lloh912, Lloh913
	.loh AdrpLdr	Lloh918, Lloh919
	.loh AdrpAdrp	Lloh916, Lloh918
	.loh AdrpLdr	Lloh916, Lloh917
	.loh AdrpAdrp	Lloh914, Lloh916
	.loh AdrpLdr	Lloh914, Lloh915
	.loh AdrpAdd	Lloh920, Lloh921
	.loh AdrpAdd	Lloh922, Lloh923
	.loh AdrpAdd	Lloh924, Lloh925
	.loh AdrpAdd	Lloh926, Lloh927
	.loh AdrpLdr	Lloh930, Lloh931
	.loh AdrpAdrp	Lloh928, Lloh930
	.loh AdrpLdr	Lloh928, Lloh929
	.loh AdrpLdr	Lloh936, Lloh937
	.loh AdrpAdrp	Lloh934, Lloh936
	.loh AdrpLdr	Lloh934, Lloh935
	.loh AdrpAdrp	Lloh932, Lloh934
	.loh AdrpLdr	Lloh932, Lloh933
	.loh AdrpLdr	Lloh940, Lloh941
	.loh AdrpAdrp	Lloh938, Lloh940
	.loh AdrpLdr	Lloh938, Lloh939
	.loh AdrpAdd	Lloh944, Lloh945
	.loh AdrpLdr	Lloh942, Lloh943
	.loh AdrpLdr	Lloh946, Lloh947
	.loh AdrpLdr	Lloh950, Lloh951
	.loh AdrpAdrp	Lloh948, Lloh950
	.loh AdrpLdr	Lloh948, Lloh949
	.loh AdrpLdr	Lloh952, Lloh953
	.loh AdrpLdr	Lloh954, Lloh955
	.loh AdrpLdr	Lloh956, Lloh957
	.loh AdrpLdr	Lloh958, Lloh959
	.loh AdrpLdr	Lloh960, Lloh961
	.loh AdrpLdr	Lloh962, Lloh963
	.loh AdrpAdd	Lloh964, Lloh965
	.loh AdrpAdd	Lloh966, Lloh967
	.loh AdrpLdr	Lloh970, Lloh971
	.loh AdrpAdrp	Lloh968, Lloh970
	.loh AdrpLdr	Lloh968, Lloh969
	.loh AdrpLdr	Lloh979, Lloh980
	.loh AdrpLdrGotLdr	Lloh976, Lloh977, Lloh978
	.loh AdrpAdrp	Lloh974, Lloh976
	.loh AdrpLdr	Lloh974, Lloh975
	.loh AdrpAdrp	Lloh972, Lloh974
	.loh AdrpLdr	Lloh972, Lloh973
	.loh AdrpAdrp	Lloh981, Lloh982
	.loh AdrpAdd	Lloh983, Lloh984
	.loh AdrpAdrp	Lloh1016, Lloh1017
	.loh AdrpAdrp	Lloh1015, Lloh1016
	.loh AdrpAdrp	Lloh1014, Lloh1015
	.loh AdrpAdrp	Lloh1013, Lloh1014
	.loh AdrpAdrp	Lloh1012, Lloh1013
	.loh AdrpAdrp	Lloh1011, Lloh1012
	.loh AdrpAdrp	Lloh1010, Lloh1011
	.loh AdrpAdrp	Lloh1009, Lloh1010
	.loh AdrpAdrp	Lloh1008, Lloh1009
	.loh AdrpAdrp	Lloh1007, Lloh1008
	.loh AdrpAdrp	Lloh1006, Lloh1007
	.loh AdrpAdrp	Lloh1005, Lloh1006
	.loh AdrpAdrp	Lloh1004, Lloh1005
	.loh AdrpAdrp	Lloh1003, Lloh1004
	.loh AdrpAdrp	Lloh1002, Lloh1003
	.loh AdrpAdrp	Lloh1001, Lloh1002
	.loh AdrpAdrp	Lloh1000, Lloh1001
	.loh AdrpAdrp	Lloh999, Lloh1000
	.loh AdrpAdrp	Lloh998, Lloh999
	.loh AdrpAdrp	Lloh997, Lloh998
	.loh AdrpAdrp	Lloh996, Lloh997
	.loh AdrpAdrp	Lloh994, Lloh995
	.loh AdrpAdrp	Lloh993, Lloh994
	.loh AdrpAdrp	Lloh992, Lloh993
	.loh AdrpAdrp	Lloh991, Lloh992
	.loh AdrpAdrp	Lloh990, Lloh991
	.loh AdrpAdrp	Lloh989, Lloh990
	.loh AdrpAdrp	Lloh988, Lloh989
	.loh AdrpAdrp	Lloh987, Lloh988
	.loh AdrpAdrp	Lloh986, Lloh987
	.loh AdrpAdrp	Lloh985, Lloh986
	.loh AdrpAdd	Lloh1023, Lloh1024
	.loh AdrpAdrp	Lloh1021, Lloh1022
	.loh AdrpAdrp	Lloh1020, Lloh1021
	.loh AdrpAdrp	Lloh1018, Lloh1019
	.loh AdrpAdrp	Lloh1029, Lloh1030
	.loh AdrpAdrp	Lloh1028, Lloh1029
	.loh AdrpAdrp	Lloh1027, Lloh1028
	.loh AdrpAdrp	Lloh1026, Lloh1027
	.loh AdrpAdrp	Lloh1025, Lloh1026
	.loh AdrpLdr	Lloh1038, Lloh1039
	.loh AdrpAdrp	Lloh1036, Lloh1038
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpAdrp	Lloh1034, Lloh1036
	.loh AdrpLdr	Lloh1034, Lloh1035
	.loh AdrpAdrp	Lloh1032, Lloh1034
	.loh AdrpLdr	Lloh1032, Lloh1033
	.loh AdrpAdrp	Lloh1031, Lloh1032
	.loh AdrpLdr	Lloh1042, Lloh1043
	.loh AdrpAdrp	Lloh1040, Lloh1042
	.loh AdrpLdr	Lloh1040, Lloh1041
	.loh AdrpLdr	Lloh1047, Lloh1048
	.loh AdrpLdrGotLdr	Lloh1044, Lloh1045, Lloh1046
	.loh AdrpAdd	Lloh1049, Lloh1050
	.loh AdrpAdd	Lloh1055, Lloh1056
	.loh AdrpLdr	Lloh1053, Lloh1054
	.loh AdrpAdrp	Lloh1051, Lloh1053
	.loh AdrpLdr	Lloh1051, Lloh1052
	.loh AdrpAdd	Lloh1070, Lloh1071
	.loh AdrpLdr	Lloh1068, Lloh1069
	.loh AdrpAdrp	Lloh1066, Lloh1068
	.loh AdrpLdr	Lloh1066, Lloh1067
	.loh AdrpAdrp	Lloh1065, Lloh1066
	.loh AdrpAdrp	Lloh1063, Lloh1065
	.loh AdrpLdr	Lloh1063, Lloh1064
	.loh AdrpAdrp	Lloh1061, Lloh1063
	.loh AdrpLdr	Lloh1061, Lloh1062
	.loh AdrpAdrp	Lloh1059, Lloh1061
	.loh AdrpLdr	Lloh1059, Lloh1060
	.loh AdrpAdrp	Lloh1057, Lloh1059
	.loh AdrpLdr	Lloh1057, Lloh1058
	.loh AdrpAdd	Lloh1082, Lloh1083
	.loh AdrpLdr	Lloh1080, Lloh1081
	.loh AdrpAdd	Lloh1078, Lloh1079
	.loh AdrpAdd	Lloh1076, Lloh1077
	.loh AdrpAdd	Lloh1074, Lloh1075
	.loh AdrpAdd	Lloh1072, Lloh1073
	.loh AdrpAdd	Lloh1084, Lloh1085
	.loh AdrpAdd	Lloh1086, Lloh1087
	.loh AdrpAdd	Lloh1092, Lloh1093
	.loh AdrpLdr	Lloh1090, Lloh1091
	.loh AdrpAdrp	Lloh1088, Lloh1090
	.loh AdrpLdr	Lloh1088, Lloh1089
	.loh AdrpAdd	Lloh1098, Lloh1099
	.loh AdrpLdr	Lloh1096, Lloh1097
	.loh AdrpAdrp	Lloh1094, Lloh1096
	.loh AdrpLdr	Lloh1094, Lloh1095
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Ltmp621-Lfunc_begin4           ; >> Call Site 1 <<
	.uleb128 Ltmp622-Ltmp621                ;   Call between Ltmp621 and Ltmp622
	.uleb128 Ltmp623-Lfunc_begin4           ;     jumps to Ltmp623
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp624-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp625-Ltmp624                ;   Call between Ltmp624 and Ltmp625
	.uleb128 Ltmp745-Lfunc_begin4           ;     jumps to Ltmp745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp626-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp627-Ltmp626                ;   Call between Ltmp626 and Ltmp627
	.uleb128 Ltmp636-Lfunc_begin4           ;     jumps to Ltmp636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp627-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp628-Ltmp627                ;   Call between Ltmp627 and Ltmp628
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp628-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp635-Ltmp628                ;   Call between Ltmp628 and Ltmp635
	.uleb128 Ltmp636-Lfunc_begin4           ;     jumps to Ltmp636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp635-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp637-Ltmp635                ;   Call between Ltmp635 and Ltmp637
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp637-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp638-Ltmp637                ;   Call between Ltmp637 and Ltmp638
	.uleb128 Ltmp639-Lfunc_begin4           ;     jumps to Ltmp639
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp638-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp640-Ltmp638                ;   Call between Ltmp638 and Ltmp640
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp640-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp651-Ltmp640                ;   Call between Ltmp640 and Ltmp651
	.uleb128 Ltmp652-Lfunc_begin4           ;     jumps to Ltmp652
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp651-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp653-Ltmp651                ;   Call between Ltmp651 and Ltmp653
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp653-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp656-Ltmp653                ;   Call between Ltmp653 and Ltmp656
	.uleb128 Ltmp745-Lfunc_begin4           ;     jumps to Ltmp745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp656-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp657-Ltmp656                ;   Call between Ltmp656 and Ltmp657
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp657-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp686-Ltmp657                ;   Call between Ltmp657 and Ltmp686
	.uleb128 Ltmp745-Lfunc_begin4           ;     jumps to Ltmp745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp686-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp687-Ltmp686                ;   Call between Ltmp686 and Ltmp687
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp687-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp696-Ltmp687                ;   Call between Ltmp687 and Ltmp696
	.uleb128 Ltmp742-Lfunc_begin4           ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp696-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp697-Ltmp696                ;   Call between Ltmp696 and Ltmp697
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp697-Lfunc_begin4           ; >> Call Site 17 <<
	.uleb128 Ltmp704-Ltmp697                ;   Call between Ltmp697 and Ltmp704
	.uleb128 Ltmp742-Lfunc_begin4           ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp704-Lfunc_begin4           ; >> Call Site 18 <<
	.uleb128 Ltmp705-Ltmp704                ;   Call between Ltmp704 and Ltmp705
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp705-Lfunc_begin4           ; >> Call Site 19 <<
	.uleb128 Ltmp706-Ltmp705                ;   Call between Ltmp705 and Ltmp706
	.uleb128 Ltmp707-Lfunc_begin4           ;     jumps to Ltmp707
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp708-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp709-Ltmp708                ;   Call between Ltmp708 and Ltmp709
	.uleb128 Ltmp742-Lfunc_begin4           ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp709-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp710-Ltmp709                ;   Call between Ltmp709 and Ltmp710
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp710-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Ltmp719-Ltmp710                ;   Call between Ltmp710 and Ltmp719
	.uleb128 Ltmp742-Lfunc_begin4           ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp719-Lfunc_begin4           ; >> Call Site 23 <<
	.uleb128 Ltmp720-Ltmp719                ;   Call between Ltmp719 and Ltmp720
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp720-Lfunc_begin4           ; >> Call Site 24 <<
	.uleb128 Ltmp737-Ltmp720                ;   Call between Ltmp720 and Ltmp737
	.uleb128 Ltmp742-Lfunc_begin4           ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp737-Lfunc_begin4           ; >> Call Site 25 <<
	.uleb128 Ltmp738-Ltmp737                ;   Call between Ltmp737 and Ltmp738
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp738-Lfunc_begin4           ; >> Call Site 26 <<
	.uleb128 Ltmp739-Ltmp738                ;   Call between Ltmp738 and Ltmp739
	.uleb128 Ltmp742-Lfunc_begin4           ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp739-Lfunc_begin4           ; >> Call Site 27 <<
	.uleb128 Ltmp921-Ltmp739                ;   Call between Ltmp739 and Ltmp921
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp921-Lfunc_begin4           ; >> Call Site 28 <<
	.uleb128 Ltmp922-Ltmp921                ;   Call between Ltmp921 and Ltmp922
	.uleb128 Ltmp923-Lfunc_begin4           ;     jumps to Ltmp923
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp922-Lfunc_begin4           ; >> Call Site 29 <<
	.uleb128 Ltmp918-Ltmp922                ;   Call between Ltmp922 and Ltmp918
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp918-Lfunc_begin4           ; >> Call Site 30 <<
	.uleb128 Ltmp919-Ltmp918                ;   Call between Ltmp918 and Ltmp919
	.uleb128 Ltmp920-Lfunc_begin4           ;     jumps to Ltmp920
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp919-Lfunc_begin4           ; >> Call Site 31 <<
	.uleb128 Ltmp751-Ltmp919                ;   Call between Ltmp919 and Ltmp751
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp751-Lfunc_begin4           ; >> Call Site 32 <<
	.uleb128 Ltmp752-Ltmp751                ;   Call between Ltmp751 and Ltmp752
	.uleb128 Ltmp753-Lfunc_begin4           ;     jumps to Ltmp753
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp754-Lfunc_begin4           ; >> Call Site 33 <<
	.uleb128 Ltmp755-Ltmp754                ;   Call between Ltmp754 and Ltmp755
	.uleb128 Ltmp756-Lfunc_begin4           ;     jumps to Ltmp756
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp757-Lfunc_begin4           ; >> Call Site 34 <<
	.uleb128 Ltmp758-Ltmp757                ;   Call between Ltmp757 and Ltmp758
	.uleb128 Ltmp759-Lfunc_begin4           ;     jumps to Ltmp759
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp740-Lfunc_begin4           ; >> Call Site 35 <<
	.uleb128 Ltmp741-Ltmp740                ;   Call between Ltmp740 and Ltmp741
	.uleb128 Ltmp742-Lfunc_begin4           ;     jumps to Ltmp742
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp741-Lfunc_begin4           ; >> Call Site 36 <<
	.uleb128 Ltmp743-Ltmp741                ;   Call between Ltmp741 and Ltmp743
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp743-Lfunc_begin4           ; >> Call Site 37 <<
	.uleb128 Ltmp744-Ltmp743                ;   Call between Ltmp743 and Ltmp744
	.uleb128 Ltmp745-Lfunc_begin4           ;     jumps to Ltmp745
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp744-Lfunc_begin4           ; >> Call Site 38 <<
	.uleb128 Ltmp760-Ltmp744                ;   Call between Ltmp744 and Ltmp760
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp760-Lfunc_begin4           ; >> Call Site 39 <<
	.uleb128 Ltmp773-Ltmp760                ;   Call between Ltmp760 and Ltmp773
	.uleb128 Ltmp912-Lfunc_begin4           ;     jumps to Ltmp912
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp773-Lfunc_begin4           ; >> Call Site 40 <<
	.uleb128 Ltmp774-Ltmp773                ;   Call between Ltmp773 and Ltmp774
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp774-Lfunc_begin4           ; >> Call Site 41 <<
	.uleb128 Ltmp911-Ltmp774                ;   Call between Ltmp774 and Ltmp911
	.uleb128 Ltmp912-Lfunc_begin4           ;     jumps to Ltmp912
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp911-Lfunc_begin4           ; >> Call Site 42 <<
	.uleb128 Ltmp776-Ltmp911                ;   Call between Ltmp911 and Ltmp776
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp776-Lfunc_begin4           ; >> Call Site 43 <<
	.uleb128 Ltmp777-Ltmp776                ;   Call between Ltmp776 and Ltmp777
	.uleb128 Ltmp912-Lfunc_begin4           ;     jumps to Ltmp912
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp777-Lfunc_begin4           ; >> Call Site 44 <<
	.uleb128 Ltmp778-Ltmp777                ;   Call between Ltmp777 and Ltmp778
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp778-Lfunc_begin4           ; >> Call Site 45 <<
	.uleb128 Ltmp779-Ltmp778                ;   Call between Ltmp778 and Ltmp779
	.uleb128 Ltmp780-Lfunc_begin4           ;     jumps to Ltmp780
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp781-Lfunc_begin4           ; >> Call Site 46 <<
	.uleb128 Ltmp782-Ltmp781                ;   Call between Ltmp781 and Ltmp782
	.uleb128 Ltmp901-Lfunc_begin4           ;     jumps to Ltmp901
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp783-Lfunc_begin4           ; >> Call Site 47 <<
	.uleb128 Ltmp893-Ltmp783                ;   Call between Ltmp783 and Ltmp893
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp893-Lfunc_begin4           ; >> Call Site 48 <<
	.uleb128 Ltmp902-Ltmp893                ;   Call between Ltmp893 and Ltmp902
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp902-Lfunc_begin4           ; >> Call Site 49 <<
	.uleb128 Ltmp905-Ltmp902                ;   Call between Ltmp902 and Ltmp905
	.uleb128 Ltmp912-Lfunc_begin4           ;     jumps to Ltmp912
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp905-Lfunc_begin4           ; >> Call Site 50 <<
	.uleb128 Ltmp906-Ltmp905                ;   Call between Ltmp905 and Ltmp906
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp906-Lfunc_begin4           ; >> Call Site 51 <<
	.uleb128 Ltmp907-Ltmp906                ;   Call between Ltmp906 and Ltmp907
	.uleb128 Ltmp912-Lfunc_begin4           ;     jumps to Ltmp912
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp897-Lfunc_begin4           ; >> Call Site 52 <<
	.uleb128 Ltmp898-Ltmp897                ;   Call between Ltmp897 and Ltmp898
	.uleb128 Ltmp901-Lfunc_begin4           ;     jumps to Ltmp901
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp898-Lfunc_begin4           ; >> Call Site 53 <<
	.uleb128 Ltmp899-Ltmp898                ;   Call between Ltmp898 and Ltmp899
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp899-Lfunc_begin4           ; >> Call Site 54 <<
	.uleb128 Ltmp900-Ltmp899                ;   Call between Ltmp899 and Ltmp900
	.uleb128 Ltmp901-Lfunc_begin4           ;     jumps to Ltmp901
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp785-Lfunc_begin4           ; >> Call Site 55 <<
	.uleb128 Ltmp788-Ltmp785                ;   Call between Ltmp785 and Ltmp788
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp789-Lfunc_begin4           ; >> Call Site 56 <<
	.uleb128 Ltmp794-Ltmp789                ;   Call between Ltmp789 and Ltmp794
	.uleb128 Ltmp795-Lfunc_begin4           ;     jumps to Ltmp795
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp796-Lfunc_begin4           ; >> Call Site 57 <<
	.uleb128 Ltmp797-Ltmp796                ;   Call between Ltmp796 and Ltmp797
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp798-Lfunc_begin4           ; >> Call Site 58 <<
	.uleb128 Ltmp801-Ltmp798                ;   Call between Ltmp798 and Ltmp801
	.uleb128 Ltmp802-Lfunc_begin4           ;     jumps to Ltmp802
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp803-Lfunc_begin4           ; >> Call Site 59 <<
	.uleb128 Ltmp804-Ltmp803                ;   Call between Ltmp803 and Ltmp804
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp889-Lfunc_begin4           ; >> Call Site 60 <<
	.uleb128 Ltmp890-Ltmp889                ;   Call between Ltmp889 and Ltmp890
	.uleb128 Ltmp891-Lfunc_begin4           ;     jumps to Ltmp891
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp805-Lfunc_begin4           ; >> Call Site 61 <<
	.uleb128 Ltmp808-Ltmp805                ;   Call between Ltmp805 and Ltmp808
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp808-Lfunc_begin4           ; >> Call Site 62 <<
	.uleb128 Ltmp809-Ltmp808                ;   Call between Ltmp808 and Ltmp809
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp809-Lfunc_begin4           ; >> Call Site 63 <<
	.uleb128 Ltmp818-Ltmp809                ;   Call between Ltmp809 and Ltmp818
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp818-Lfunc_begin4           ; >> Call Site 64 <<
	.uleb128 Ltmp819-Ltmp818                ;   Call between Ltmp818 and Ltmp819
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp819-Lfunc_begin4           ; >> Call Site 65 <<
	.uleb128 Ltmp822-Ltmp819                ;   Call between Ltmp819 and Ltmp822
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp822-Lfunc_begin4           ; >> Call Site 66 <<
	.uleb128 Ltmp823-Ltmp822                ;   Call between Ltmp822 and Ltmp823
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp823-Lfunc_begin4           ; >> Call Site 67 <<
	.uleb128 Ltmp826-Ltmp823                ;   Call between Ltmp823 and Ltmp826
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp826-Lfunc_begin4           ; >> Call Site 68 <<
	.uleb128 Ltmp827-Ltmp826                ;   Call between Ltmp826 and Ltmp827
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp827-Lfunc_begin4           ; >> Call Site 69 <<
	.uleb128 Ltmp830-Ltmp827                ;   Call between Ltmp827 and Ltmp830
	.uleb128 Ltmp888-Lfunc_begin4           ;     jumps to Ltmp888
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp831-Lfunc_begin4           ; >> Call Site 70 <<
	.uleb128 Ltmp832-Ltmp831                ;   Call between Ltmp831 and Ltmp832
	.uleb128 Ltmp833-Lfunc_begin4           ;     jumps to Ltmp833
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp834-Lfunc_begin4           ; >> Call Site 71 <<
	.uleb128 Ltmp837-Ltmp834                ;   Call between Ltmp834 and Ltmp837
	.uleb128 Ltmp838-Lfunc_begin4           ;     jumps to Ltmp838
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp894-Lfunc_begin4           ; >> Call Site 72 <<
	.uleb128 Ltmp895-Ltmp894                ;   Call between Ltmp894 and Ltmp895
	.uleb128 Ltmp896-Lfunc_begin4           ;     jumps to Ltmp896
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp886-Lfunc_begin4           ; >> Call Site 73 <<
	.uleb128 Ltmp887-Ltmp886                ;   Call between Ltmp886 and Ltmp887
	.uleb128 Ltmp888-Lfunc_begin4           ;     jumps to Ltmp888
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp887-Lfunc_begin4           ; >> Call Site 74 <<
	.uleb128 Ltmp839-Ltmp887                ;   Call between Ltmp887 and Ltmp839
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp839-Lfunc_begin4           ; >> Call Site 75 <<
	.uleb128 Ltmp842-Ltmp839                ;   Call between Ltmp839 and Ltmp842
	.uleb128 Ltmp843-Lfunc_begin4           ;     jumps to Ltmp843
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp842-Lfunc_begin4           ; >> Call Site 76 <<
	.uleb128 Ltmp847-Ltmp842                ;   Call between Ltmp842 and Ltmp847
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp847-Lfunc_begin4           ; >> Call Site 77 <<
	.uleb128 Ltmp854-Ltmp847                ;   Call between Ltmp847 and Ltmp854
	.uleb128 Ltmp888-Lfunc_begin4           ;     jumps to Ltmp888
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp854-Lfunc_begin4           ; >> Call Site 78 <<
	.uleb128 Ltmp855-Ltmp854                ;   Call between Ltmp854 and Ltmp855
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp855-Lfunc_begin4           ; >> Call Site 79 <<
	.uleb128 Ltmp856-Ltmp855                ;   Call between Ltmp855 and Ltmp856
	.uleb128 Ltmp888-Lfunc_begin4           ;     jumps to Ltmp888
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp856-Lfunc_begin4           ; >> Call Site 80 <<
	.uleb128 Ltmp857-Ltmp856                ;   Call between Ltmp856 and Ltmp857
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp857-Lfunc_begin4           ; >> Call Site 81 <<
	.uleb128 Ltmp862-Ltmp857                ;   Call between Ltmp857 and Ltmp862
	.uleb128 Ltmp888-Lfunc_begin4           ;     jumps to Ltmp888
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp863-Lfunc_begin4           ; >> Call Site 82 <<
	.uleb128 Ltmp864-Ltmp863                ;   Call between Ltmp863 and Ltmp864
	.uleb128 Ltmp869-Lfunc_begin4           ;     jumps to Ltmp869
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp864-Lfunc_begin4           ; >> Call Site 83 <<
	.uleb128 Ltmp865-Ltmp864                ;   Call between Ltmp864 and Ltmp865
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp865-Lfunc_begin4           ; >> Call Site 84 <<
	.uleb128 Ltmp868-Ltmp865                ;   Call between Ltmp865 and Ltmp868
	.uleb128 Ltmp869-Lfunc_begin4           ;     jumps to Ltmp869
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp868-Lfunc_begin4           ; >> Call Site 85 <<
	.uleb128 Ltmp873-Ltmp868                ;   Call between Ltmp868 and Ltmp873
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp873-Lfunc_begin4           ; >> Call Site 86 <<
	.uleb128 Ltmp884-Ltmp873                ;   Call between Ltmp873 and Ltmp884
	.uleb128 Ltmp885-Lfunc_begin4           ;     jumps to Ltmp885
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp884-Lfunc_begin4           ; >> Call Site 87 <<
	.uleb128 Ltmp844-Ltmp884                ;   Call between Ltmp884 and Ltmp844
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp844-Lfunc_begin4           ; >> Call Site 88 <<
	.uleb128 Ltmp845-Ltmp844                ;   Call between Ltmp844 and Ltmp845
	.uleb128 Ltmp846-Lfunc_begin4           ;     jumps to Ltmp846
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp845-Lfunc_begin4           ; >> Call Site 89 <<
	.uleb128 Ltmp870-Ltmp845                ;   Call between Ltmp845 and Ltmp870
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp870-Lfunc_begin4           ; >> Call Site 90 <<
	.uleb128 Ltmp871-Ltmp870                ;   Call between Ltmp870 and Ltmp871
	.uleb128 Ltmp872-Lfunc_begin4           ;     jumps to Ltmp872
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp871-Lfunc_begin4           ; >> Call Site 91 <<
	.uleb128 Ltmp913-Ltmp871                ;   Call between Ltmp871 and Ltmp913
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp913-Lfunc_begin4           ; >> Call Site 92 <<
	.uleb128 Ltmp914-Ltmp913                ;   Call between Ltmp913 and Ltmp914
	.uleb128 Ltmp917-Lfunc_begin4           ;     jumps to Ltmp917
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp914-Lfunc_begin4           ; >> Call Site 93 <<
	.uleb128 Ltmp915-Ltmp914                ;   Call between Ltmp914 and Ltmp915
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp915-Lfunc_begin4           ; >> Call Site 94 <<
	.uleb128 Ltmp916-Ltmp915                ;   Call between Ltmp915 and Ltmp916
	.uleb128 Ltmp917-Lfunc_begin4           ;     jumps to Ltmp917
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp916-Lfunc_begin4           ; >> Call Site 95 <<
	.uleb128 Ltmp746-Ltmp916                ;   Call between Ltmp916 and Ltmp746
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp746-Lfunc_begin4           ; >> Call Site 96 <<
	.uleb128 Ltmp749-Ltmp746                ;   Call between Ltmp746 and Ltmp749
	.uleb128 Ltmp750-Lfunc_begin4           ;     jumps to Ltmp750
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp749-Lfunc_begin4           ; >> Call Site 97 <<
	.uleb128 Lfunc_end4-Ltmp749             ;   Call between Ltmp749 and Lfunc_end4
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
Ltmp1605:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1605
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_hide             ; -- Begin function script_canvas_hide
	.p2align	2
_script_canvas_hide:                    ; @script_canvas_hide
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
Lloh1100:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh1101:
	adrp	x8, _gWin@PAGE
Lloh1102:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB20_2
; %bb.1:
Lloh1103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh1104:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp924:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp925:
LBB20_2:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	tbnz	w8, #0, LBB20_5
; %bb.3:
Lloh1105:
	adrp	x8, _gDisplayLink@PAGE
Lloh1106:
	ldr	x0, [x8, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB20_5
; %bb.4:
Lloh1107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh1108:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Ltmp927:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp928:
LBB20_5:
Lloh1109:
	adrp	x19, _gRenderLock@PAGE
Lloh1110:
	add	x19, x19, _gRenderLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1111:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh1112:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh1113:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh1114:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh1115:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1116:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh1117:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1606
	brk	#0xc471
Ltmp1606:
	b	_pthread_mutex_unlock
LBB20_6:
Ltmp929:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB20_5
LBB20_7:
Ltmp926:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB20_2
	.loh AdrpLdr	Lloh1101, Lloh1102
	.loh AdrpAdrp	Lloh1100, Lloh1101
	.loh AdrpLdr	Lloh1103, Lloh1104
	.loh AdrpLdr	Lloh1105, Lloh1106
	.loh AdrpLdr	Lloh1107, Lloh1108
	.loh AdrpAdrp	Lloh1116, Lloh1117
	.loh AdrpAdrp	Lloh1115, Lloh1116
	.loh AdrpAdrp	Lloh1114, Lloh1115
	.loh AdrpAdrp	Lloh1112, Lloh1113
	.loh AdrpAdrp	Lloh1111, Lloh1112
	.loh AdrpAdd	Lloh1109, Lloh1110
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
	.uleb128 Ltmp924-Lfunc_begin5           ; >> Call Site 1 <<
	.uleb128 Ltmp925-Ltmp924                ;   Call between Ltmp924 and Ltmp925
	.uleb128 Ltmp926-Lfunc_begin5           ;     jumps to Ltmp926
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp927-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp928-Ltmp927                ;   Call between Ltmp927 and Ltmp928
	.uleb128 Ltmp929-Lfunc_begin5           ;     jumps to Ltmp929
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp928-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp928             ;   Call between Ltmp928 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1607:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1607
Lttbase5:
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
Lloh1118:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh1119:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x9, [x8, _gRecordMode@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gCaptureProtection@PAGE
	ldr	x0, [x8, _gCaptureProtection@PAGEOFF]
Lloh1120:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh1121:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	str	x9, [x8, _gCaptureProtection@PAGEOFF]
	bl	_objc_release
Lloh1122:
	adrp	x8, _gCaptureProtectedActive@PAGE
	strb	wzr, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh1123:
	adrp	x8, _gCaptureProbeDone@PAGE
	strb	wzr, [x8, _gCaptureProbeDone@PAGEOFF]
Lloh1124:
	adrp	x8, _gCaptureProbeSummary@PAGE
	ldr	x0, [x8, _gCaptureProbeSummary@PAGEOFF]
	str	xzr, [x8, _gCaptureProbeSummary@PAGEOFF]
	bl	_objc_release
Lloh1125:
	adrp	x8, _gCaptureMethod@PAGE
	strb	wzr, [x8, _gCaptureMethod@PAGEOFF]
Lloh1126:
	adrp	x8, _gCaptureMethodHint@PAGE
	ldr	x0, [x8, _gCaptureMethodHint@PAGEOFF]
	str	xzr, [x8, _gCaptureMethodHint@PAGEOFF]
	bl	_objc_release
Lloh1127:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh1128:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
Lloh1129:
	adrp	x8, _gLastCapturePoll@PAGE
	str	xzr, [x8, _gLastCapturePoll@PAGEOFF]
Lloh1130:
	adrp	x8, _gCustomHTML@PAGE
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
	str	xzr, [x8, _gCustomHTML@PAGEOFF]
	bl	_objc_release
Lloh1131:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh1132:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh1133:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh1134:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh1135:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh1136:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh1137:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh1138:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh1139:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1140:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh1141:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Lloh1142:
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
	tbz	x16, #62, Ltmp1608
	brk	#0xc471
Ltmp1608:
	b	_objc_release
	.loh AdrpAdrp	Lloh1141, Lloh1142
	.loh AdrpAdrp	Lloh1140, Lloh1141
	.loh AdrpAdrp	Lloh1139, Lloh1140
	.loh AdrpAdrp	Lloh1138, Lloh1139
	.loh AdrpAdrp	Lloh1137, Lloh1138
	.loh AdrpAdrp	Lloh1136, Lloh1137
	.loh AdrpAdrp	Lloh1135, Lloh1136
	.loh AdrpAdrp	Lloh1134, Lloh1135
	.loh AdrpAdrp	Lloh1133, Lloh1134
	.loh AdrpAdrp	Lloh1132, Lloh1133
	.loh AdrpAdrp	Lloh1131, Lloh1132
	.loh AdrpAdrp	Lloh1129, Lloh1130
	.loh AdrpAdrp	Lloh1128, Lloh1129
	.loh AdrpAdrp	Lloh1127, Lloh1128
	.loh AdrpAdrp	Lloh1125, Lloh1126
	.loh AdrpAdrp	Lloh1123, Lloh1124
	.loh AdrpAdrp	Lloh1122, Lloh1123
	.loh AdrpAdd	Lloh1120, Lloh1121
	.loh AdrpAdd	Lloh1118, Lloh1119
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_teardown_native
_sc_teardown_native:                    ; @sc_teardown_native
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
Lloh1143:
	adrp	x0, _gExecLock@PAGE
Lloh1144:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gNativeReady@PAGE
	strb	wzr, [x8, _gNativeReady@PAGEOFF]
	bl	_sc_capture_protection_undo
	adrp	x19, _gFallbackTimer@PAGE
	ldr	x0, [x19, _gFallbackTimer@PAGEOFF]
	cbz	x0, LBB22_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFallbackTimer@PAGEOFF]
	str	xzr, [x19, _gFallbackTimer@PAGEOFF]
	bl	_objc_release
LBB22_2:
	adrp	x19, _gDisplayLink@PAGE
	ldr	x0, [x19, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB22_5
; %bb.3:
Lloh1145:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1044@PAGE
Lloh1146:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1044@PAGEOFF]
Ltmp930:
	bl	_objc_msgSend
Ltmp931:
LBB22_4:
	ldr	x0, [x19, _gDisplayLink@PAGEOFF]
	str	xzr, [x19, _gDisplayLink@PAGEOFF]
	bl	_objc_release
LBB22_5:
	adrp	x21, _gUseTimerDriver@PAGE
	strb	wzr, [x21, _gUseTimerDriver@PAGEOFF]
	adrp	x20, _gCaptureObserverRegistered@PAGE
	ldrb	w8, [x20, _gCaptureObserverRegistered@PAGEOFF]
	adrp	x22, _gRoot@PAGE
	ldr	x9, [x22, _gRoot@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.eq	LBB22_9
; %bb.6:
Lloh1147:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1006@PAGE
Lloh1148:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1006@PAGEOFF]
Lloh1149:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1008@PAGE
Lloh1150:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1008@PAGEOFF]
Ltmp933:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp934:
; %bb.7:
	mov	x19, x0
	ldr	x2, [x22, _gRoot@PAGEOFF]
Lloh1151:
	adrp	x8, _UIScreenCapturedDidChangeNotification@GOTPAGE
Lloh1152:
	ldr	x8, [x8, _UIScreenCapturedDidChangeNotification@GOTPAGEOFF]
Lloh1153:
	ldr	x3, [x8]
Lloh1154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1053@PAGE
Lloh1155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1053@PAGEOFF]
Ltmp935:
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp936:
; %bb.8:
	mov	x0, x19
	bl	_objc_release
LBB22_9:
	strb	wzr, [x20, _gCaptureObserverRegistered@PAGEOFF]
Lloh1156:
	adrp	x8, _gScreenRemote@PAGE
	str	xzr, [x8, _gScreenRemote@PAGEOFF]
Lloh1157:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh1158:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
	adrp	x22, _gLayerRemote@PAGE
	ldr	x0, [x22, _gLayerRemote@PAGEOFF]
	cbz	x0, LBB22_11
; %bb.10:
Ltmp938:
	str	xzr, [sp]
Lloh1159:
	adrp	x1, l_.str.447@PAGE
Lloh1160:
	add	x1, x1, l_.str.447@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp939:
LBB22_11:
	mov	x23, #0                         ; =0x0
Lloh1161:
	adrp	x24, _gSlotImage@PAGE
Lloh1162:
	add	x24, x24, _gSlotImage@PAGEOFF
Lloh1163:
	adrp	x25, _gSlotProvider@PAGE
Lloh1164:
	add	x25, x25, _gSlotProvider@PAGEOFF
Lloh1165:
	adrp	x19, l_.str.1054@PAGE
Lloh1166:
	add	x19, x19, l_.str.1054@PAGEOFF
Lloh1167:
	adrp	x20, l_.str.733@PAGE
Lloh1168:
	add	x20, x20, l_.str.733@PAGEOFF
LBB22_12:                               ; =>This Inner Loop Header: Depth=1
	add	x8, x24, x23
	ldr	x8, [x8]
	cbz	x8, LBB22_15
; %bb.13:                               ;   in Loop: Header=BB22_12 Depth=1
Ltmp941:
	str	x8, [sp]
	mov	x0, x20
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp942:
LBB22_14:                               ;   in Loop: Header=BB22_12 Depth=1
	add	x8, x24, x23
	str	xzr, [x8]
LBB22_15:                               ;   in Loop: Header=BB22_12 Depth=1
	add	x8, x25, x23
	ldr	x8, [x8]
	cbz	x8, LBB22_18
; %bb.16:                               ;   in Loop: Header=BB22_12 Depth=1
Ltmp944:
	str	x8, [sp]
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp945:
LBB22_17:                               ;   in Loop: Header=BB22_12 Depth=1
	add	x8, x25, x23
	str	xzr, [x8]
LBB22_18:                               ;   in Loop: Header=BB22_12 Depth=1
	add	x23, x23, #8
	cmp	x23, #24
	b.ne	LBB22_12
	b	LBB22_23
LBB22_19:                               ;   in Loop: Header=BB22_12 Depth=1
Ltmp946:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.20:                               ;   in Loop: Header=BB22_12 Depth=1
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_17
LBB22_21:                               ;   in Loop: Header=BB22_12 Depth=1
Ltmp943:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.22:                               ;   in Loop: Header=BB22_12 Depth=1
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_14
LBB22_23:
	adrp	x8, _gSlotHasImages@PAGE
	strb	wzr, [x8, _gSlotHasImages@PAGEOFF]
	bl	_sc_text_cache_clear
	adrp	x19, _gLayer@PAGE
	ldr	x0, [x19, _gLayer@PAGEOFF]
	cbz	x0, LBB22_26
; %bb.24:
Lloh1169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1056@PAGE
Lloh1170:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1056@PAGEOFF]
Ltmp947:
	bl	_objc_msgSend
Ltmp948:
; %bb.25:
	ldr	x0, [x19, _gLayer@PAGEOFF]
	str	xzr, [x19, _gLayer@PAGEOFF]
	bl	_objc_release
LBB22_26:
	mov	x19, #0                         ; =0x0
	str	xzr, [x22, _gLayerRemote@PAGEOFF]
Lloh1171:
	adrp	x20, _gSlotCtx@PAGE
Lloh1172:
	add	x20, x20, _gSlotCtx@PAGEOFF
LBB22_27:                               ; =>This Inner Loop Header: Depth=1
	add	x22, x20, x19
	ldr	x0, [x22]
	cbz	x0, LBB22_29
; %bb.28:                               ;   in Loop: Header=BB22_27 Depth=1
	bl	_CGContextRelease
	str	xzr, [x22]
LBB22_29:                               ;   in Loop: Header=BB22_27 Depth=1
	add	x19, x19, #8
	cmp	x19, #24
	b.ne	LBB22_27
; %bb.30:
	adrp	x19, _gLocalColorSpace@PAGE
	ldr	x0, [x19, _gLocalColorSpace@PAGEOFF]
	cbz	x0, LBB22_32
; %bb.31:
	bl	_CGColorSpaceRelease
	str	xzr, [x19, _gLocalColorSpace@PAGEOFF]
LBB22_32:
	adrp	x20, _gShmRemoteBase@PAGE
	ldr	x8, [x20, _gShmRemoteBase@PAGEOFF]
	adrp	x19, _gShmTotal@PAGE
	cbz	x8, LBB22_34
; %bb.33:
	ldr	x9, [x19, _gShmTotal@PAGEOFF]
Ltmp950:
	stp	x8, x9, [sp]
Lloh1173:
	adrp	x0, l_.str.1057@PAGE
Lloh1174:
	add	x0, x0, l_.str.1057@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp951:
LBB22_34:
	adrp	x22, _gShmRemoteFD@PAGE
	ldr	w8, [x22, _gShmRemoteFD@PAGEOFF]
	tbnz	w8, #31, LBB22_36
; %bb.35:
Ltmp953:
	str	x8, [sp]
Lloh1175:
	adrp	x0, l_.str.1058@PAGE
Lloh1176:
	add	x0, x0, l_.str.1058@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp954:
LBB22_36:
	adrp	x23, _gShmColorSpace@PAGE
	ldr	x8, [x23, _gShmColorSpace@PAGEOFF]
	cbz	x8, LBB22_38
; %bb.37:
Ltmp956:
	str	x8, [sp]
Lloh1177:
	adrp	x0, l_.str.1059@PAGE
Lloh1178:
	add	x0, x0, l_.str.1059@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp957:
LBB22_38:
	str	xzr, [x20, _gShmRemoteBase@PAGEOFF]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x22, _gShmRemoteFD@PAGEOFF]
	str	xzr, [x23, _gShmColorSpace@PAGEOFF]
	adrp	x20, _gShmLocal@PAGE
	ldr	x0, [x20, _gShmLocal@PAGEOFF]
	cmn	x0, #1
	b.eq	LBB22_40
; %bb.39:
	ldr	x1, [x19, _gShmTotal@PAGEOFF]
	bl	_munmap
	mov	x8, #-1                         ; =0xffffffffffffffff
	str	x8, [x20, _gShmLocal@PAGEOFF]
LBB22_40:
	adrp	x19, _gShmFD@PAGE
	ldr	w0, [x19, _gShmFD@PAGEOFF]
	tbnz	w0, #31, LBB22_42
; %bb.41:
	bl	_close
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x19, _gShmFD@PAGEOFF]
LBB22_42:
	adrp	x8, _gShmPath@PAGE
	ldrb	w8, [x8, _gShmPath@PAGEOFF]
	cbz	w8, LBB22_44
; %bb.43:
Lloh1179:
	adrp	x19, _gShmPath@PAGE
Lloh1180:
	add	x19, x19, _gShmPath@PAGEOFF
	mov	x0, x19
	bl	_unlink
	strb	wzr, [x19]
LBB22_44:
Lloh1181:
	adrp	x19, _gRenderLock@PAGE
Lloh1182:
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
Lloh1183:
	adrp	x8, _gNeedsDraw@PAGE
	strb	wzr, [x8, _gNeedsDraw@PAGEOFF]
Lloh1184:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh1185:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh1186:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh1187:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh1188:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh1189:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh1190:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh1191:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh1192:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	strb	wzr, [x21, _gUseTimerDriver@PAGEOFF]
Lloh1193:
	adrp	x8, _gLastTickTime@PAGE
	str	xzr, [x8, _gLastTickTime@PAGEOFF]
Lloh1194:
	adrp	x8, _gTickAcc@PAGE
	str	xzr, [x8, _gTickAcc@PAGEOFF]
Lloh1195:
	adrp	x8, _gTickCnt@PAGE
	str	wzr, [x8, _gTickCnt@PAGEOFF]
Lloh1196:
	adrp	x8, _gFpsWindowDraws@PAGE
	str	wzr, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh1197:
	adrp	x8, _gTotalTicks@PAGE
	str	wzr, [x8, _gTotalTicks@PAGEOFF]
Lloh1198:
	adrp	x8, _gLastDrawTime@PAGE
	str	xzr, [x8, _gLastDrawTime@PAGEOFF]
Lloh1199:
	adrp	x0, _gExecLock@PAGE
Lloh1200:
	add	x0, x0, _gExecLock@PAGEOFF
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1609
	brk	#0xc471
Ltmp1609:
	b	_pthread_mutex_unlock
LBB22_45:
Ltmp958:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.46:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_38
LBB22_47:
Ltmp955:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.48:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_36
LBB22_49:
Ltmp952:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.50:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_34
LBB22_51:
Ltmp949:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.52:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_26
LBB22_53:
Ltmp940:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.54:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_11
LBB22_55:
Ltmp932:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.56:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_4
LBB22_57:
Ltmp937:
	cmp	w1, #1
	b.ne	LBB22_59
; %bb.58:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB22_9
LBB22_59:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1143, Lloh1144
	.loh AdrpLdr	Lloh1145, Lloh1146
	.loh AdrpLdr	Lloh1149, Lloh1150
	.loh AdrpAdrp	Lloh1147, Lloh1149
	.loh AdrpLdr	Lloh1147, Lloh1148
	.loh AdrpLdr	Lloh1154, Lloh1155
	.loh AdrpLdrGotLdr	Lloh1151, Lloh1152, Lloh1153
	.loh AdrpAdrp	Lloh1157, Lloh1158
	.loh AdrpAdrp	Lloh1156, Lloh1157
	.loh AdrpAdd	Lloh1159, Lloh1160
	.loh AdrpAdd	Lloh1167, Lloh1168
	.loh AdrpAdd	Lloh1165, Lloh1166
	.loh AdrpAdd	Lloh1163, Lloh1164
	.loh AdrpAdd	Lloh1161, Lloh1162
	.loh AdrpLdr	Lloh1169, Lloh1170
	.loh AdrpAdd	Lloh1171, Lloh1172
	.loh AdrpAdd	Lloh1173, Lloh1174
	.loh AdrpAdd	Lloh1175, Lloh1176
	.loh AdrpAdd	Lloh1177, Lloh1178
	.loh AdrpAdd	Lloh1179, Lloh1180
	.loh AdrpAdd	Lloh1199, Lloh1200
	.loh AdrpAdrp	Lloh1197, Lloh1198
	.loh AdrpAdrp	Lloh1196, Lloh1197
	.loh AdrpAdrp	Lloh1195, Lloh1196
	.loh AdrpAdrp	Lloh1194, Lloh1195
	.loh AdrpAdrp	Lloh1193, Lloh1194
	.loh AdrpAdrp	Lloh1191, Lloh1192
	.loh AdrpAdrp	Lloh1189, Lloh1190
	.loh AdrpAdrp	Lloh1188, Lloh1189
	.loh AdrpAdrp	Lloh1187, Lloh1188
	.loh AdrpAdrp	Lloh1186, Lloh1187
	.loh AdrpAdrp	Lloh1185, Lloh1186
	.loh AdrpAdrp	Lloh1184, Lloh1185
	.loh AdrpAdrp	Lloh1183, Lloh1184
	.loh AdrpAdd	Lloh1181, Lloh1182
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp930-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp930
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp930-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp931-Ltmp930                ;   Call between Ltmp930 and Ltmp931
	.uleb128 Ltmp932-Lfunc_begin6           ;     jumps to Ltmp932
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp931-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp933-Ltmp931                ;   Call between Ltmp931 and Ltmp933
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp933-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp936-Ltmp933                ;   Call between Ltmp933 and Ltmp936
	.uleb128 Ltmp937-Lfunc_begin6           ;     jumps to Ltmp937
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp936-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp938-Ltmp936                ;   Call between Ltmp936 and Ltmp938
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp938-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp939-Ltmp938                ;   Call between Ltmp938 and Ltmp939
	.uleb128 Ltmp940-Lfunc_begin6           ;     jumps to Ltmp940
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp941-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp942-Ltmp941                ;   Call between Ltmp941 and Ltmp942
	.uleb128 Ltmp943-Lfunc_begin6           ;     jumps to Ltmp943
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp944-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp945-Ltmp944                ;   Call between Ltmp944 and Ltmp945
	.uleb128 Ltmp946-Lfunc_begin6           ;     jumps to Ltmp946
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp945-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp947-Ltmp945                ;   Call between Ltmp945 and Ltmp947
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp947-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp948-Ltmp947                ;   Call between Ltmp947 and Ltmp948
	.uleb128 Ltmp949-Lfunc_begin6           ;     jumps to Ltmp949
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp948-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp950-Ltmp948                ;   Call between Ltmp948 and Ltmp950
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp950-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp951-Ltmp950                ;   Call between Ltmp950 and Ltmp951
	.uleb128 Ltmp952-Lfunc_begin6           ;     jumps to Ltmp952
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp953-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Ltmp954-Ltmp953                ;   Call between Ltmp953 and Ltmp954
	.uleb128 Ltmp955-Lfunc_begin6           ;     jumps to Ltmp955
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp956-Lfunc_begin6           ; >> Call Site 14 <<
	.uleb128 Ltmp957-Ltmp956                ;   Call between Ltmp956 and Ltmp957
	.uleb128 Ltmp958-Lfunc_begin6           ;     jumps to Ltmp958
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp957-Lfunc_begin6           ; >> Call Site 15 <<
	.uleb128 Lfunc_end6-Ltmp957             ;   Call between Ltmp957 and Lfunc_end6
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1610:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1610
Lttbase6:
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
lCPI24_0:
	.quad	0x408f400000000000              ; double 1000
lCPI24_1:
	.quad	0x40ed4c0000000000              ; double 6.0E+4
lCPI24_2:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
lCPI24_3:
	.quad	0x3fe999999999999a              ; double 0.80000000000000004
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_draw_json
	.p2align	2
_script_canvas_draw_json:               ; @script_canvas_draw_json
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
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
	cbz	x20, LBB24_4
; %bb.1:
	str	xzr, [x20]
	ldrb	w9, [x9, _gShown@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB24_3
; %bb.2:
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbnz	w8, #0, LBB24_6
LBB24_3:
	mov	w23, #0                         ; =0x0
Lloh1201:
	adrp	x8, l__unnamed_cfstring_.73@PAGE
Lloh1202:
	add	x8, x8, l__unnamed_cfstring_.73@PAGEOFF
	b	LBB24_13
LBB24_4:
	mov	w23, #0                         ; =0x0
	ldrb	w9, [x9, _gShown@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB24_38
; %bb.5:
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB24_38
LBB24_6:
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB24_11
; %bb.7:
Lloh1203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1204:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cbz	x0, LBB24_11
; %bb.8:
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cmp	x0, #16, lsl #12                ; =65536
	b.ls	LBB24_15
; %bb.9:
Lloh1205:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh1206:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh1207:
	adrp	x9, l__unnamed_cfstring_.79@PAGE
Lloh1208:
	add	x9, x9, l__unnamed_cfstring_.79@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB24_14
; %bb.10:
	ldr	x21, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
Lloh1209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh1210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh1211:
	adrp	x2, l__unnamed_cfstring_.82@PAGE
Lloh1212:
	add	x2, x2, l__unnamed_cfstring_.82@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB24_38
LBB24_11:
	cbz	x20, LBB24_14
; %bb.12:
	mov	w23, #0                         ; =0x0
Lloh1213:
	adrp	x8, l__unnamed_cfstring_.76@PAGE
Lloh1214:
	add	x8, x8, l__unnamed_cfstring_.76@PAGEOFF
LBB24_13:
	str	x8, [x20]
	b	LBB24_38
LBB24_14:
	mov	w23, #0                         ; =0x0
	b	LBB24_38
LBB24_15:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh1215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh1216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
Ltmp959:
	mov	x0, x19
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp960:
; %bb.16:
	mov	x24, x0
	cbz	x0, LBB24_19
; %bb.17:
Lloh1217:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.87@PAGE
Lloh1218:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.87@PAGEOFF]
	str	xzr, [sp, #24]
Lloh1219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh1220:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp961:
	add	x4, sp, #24
	mov	x2, x24
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp962:
; %bb.18:
	mov	x21, x0
	ldr	x22, [sp, #24]
	mov	x0, x22
	bl	_objc_retain
	b	LBB24_20
LBB24_19:
	mov	x21, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
LBB24_20:
	mov	x0, x24
	bl	_objc_release
LBB24_21:
Lloh1221:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1222:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB24_28
; %bb.22:
	mov	x0, x21
	bl	_objc_retain
Lloh1223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh1224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Lloh1225:
	adrp	x2, l__unnamed_cfstring_.101@PAGE
Lloh1226:
	add	x2, x2, l__unnamed_cfstring_.101@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGE
	cbz	x0, LBB24_24
; %bb.23:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB24_32
LBB24_24:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB24_30
; %bb.25:
Lloh1227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh1228:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
	cmp	x0, #1, lsl #12                 ; =4096
	b.ls	LBB24_30
; %bb.26:
	cbz	x20, LBB24_34
; %bb.27:
	ldr	x23, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
Lloh1229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh1230:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	mov	w8, #4096                       ; =0x1000
	stp	x0, x8, [sp]
Lloh1231:
	adrp	x2, l__unnamed_cfstring_.112@PAGE
Lloh1232:
	add	x2, x2, l__unnamed_cfstring_.112@PAGEOFF
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB24_35
LBB24_28:
	cbz	x20, LBB24_31
; %bb.29:
	ldr	x23, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh1234:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh1235:
	adrp	x8, l__unnamed_cfstring_.98@PAGE
Lloh1236:
	add	x8, x8, l__unnamed_cfstring_.98@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Lloh1237:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh1238:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	str	x8, [sp]
Lloh1239:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh1240:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB24_36
LBB24_30:
	bl	_CACurrentMediaTime
	fsub	d0, d0, d8
Lloh1241:
	adrp	x8, lCPI24_0@PAGE
Lloh1242:
	ldr	d1, [x8, lCPI24_0@PAGEOFF]
	fmul	d0, d0, d1
Lloh1243:
	adrp	x8, lCPI24_1@PAGE
Lloh1244:
	ldr	d1, [x8, lCPI24_1@PAGEOFF]
	fcmp	d0, d1
	movi.2d	v1, #0000000000000000
	fccmp	d0, d1, #8, le
	fcsel	d8, d1, d0, lt
Lloh1245:
	adrp	x20, _gRenderLock@PAGE
Lloh1246:
	add	x20, x20, _gRenderLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
	mov	x0, x21
	bl	_objc_retain
	adrp	x8, _gPendingScene@PAGE
	ldr	x0, [x8, _gPendingScene@PAGEOFF]
	str	x21, [x8, _gPendingScene@PAGEOFF]
	bl	_objc_release
Lloh1247:
	adrp	x8, _gPendingGen@PAGE
	ldr	w9, [x8, _gPendingGen@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _gPendingGen@PAGEOFF]
Lloh1248:
	adrp	x8, _gPushes@PAGE
	ldr	x9, [x8, _gPushes@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gPushes@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
Lloh1249:
	adrp	x8, _gLastBytes@PAGE
	str	x0, [x8, _gLastBytes@PAGEOFF]
Lloh1250:
	adrp	x8, _gLastSendMs@PAGE
	str	d8, [x8, _gLastSendMs@PAGEOFF]
	bl	_CACurrentMediaTime
Lloh1251:
	adrp	x8, _gLastSendAt@PAGE
	str	d0, [x8, _gLastSendAt@PAGEOFF]
Lloh1252:
	adrp	x8, _gSendEwmaMs@PAGE
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1253:
	adrp	x9, lCPI24_2@PAGE
Lloh1254:
	ldr	d1, [x9, lCPI24_2@PAGEOFF]
	fmul	d1, d8, d1
Lloh1255:
	adrp	x9, lCPI24_3@PAGE
Lloh1256:
	ldr	d2, [x9, lCPI24_3@PAGEOFF]
	fmadd	d1, d0, d2, d1
	fcmp	d0, #0.0
	fcsel	d0, d1, d8, gt
	str	d0, [x8, _gSendEwmaMs@PAGEOFF]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	mov	w23, #1                         ; =0x1
	b	LBB24_35
LBB24_31:
	mov	w23, #0                         ; =0x0
	b	LBB24_37
LBB24_32:
	cbz	x20, LBB24_34
; %bb.33:
	mov	w23, #0                         ; =0x0
Lloh1257:
	adrp	x8, l__unnamed_cfstring_.107@PAGE
Lloh1258:
	add	x8, x8, l__unnamed_cfstring_.107@PAGEOFF
	str	x8, [x20]
	b	LBB24_35
LBB24_34:
	mov	w23, #0                         ; =0x0
LBB24_35:
	mov	x0, x24
	bl	_objc_release
	mov	x24, x21
LBB24_36:
	mov	x0, x24
	bl	_objc_release
LBB24_37:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB24_38:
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
LBB24_39:
Ltmp963:
	cmp	w1, #1
	b.ne	LBB24_41
; %bb.40:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
	b	LBB24_21
LBB24_41:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1201, Lloh1202
	.loh AdrpLdr	Lloh1203, Lloh1204
	.loh AdrpAdd	Lloh1207, Lloh1208
	.loh AdrpAdrp	Lloh1205, Lloh1206
	.loh AdrpAdd	Lloh1211, Lloh1212
	.loh AdrpLdr	Lloh1209, Lloh1210
	.loh AdrpAdd	Lloh1213, Lloh1214
	.loh AdrpLdr	Lloh1215, Lloh1216
	.loh AdrpLdr	Lloh1219, Lloh1220
	.loh AdrpAdrp	Lloh1217, Lloh1219
	.loh AdrpLdr	Lloh1217, Lloh1218
	.loh AdrpLdr	Lloh1221, Lloh1222
	.loh AdrpAdd	Lloh1225, Lloh1226
	.loh AdrpLdr	Lloh1223, Lloh1224
	.loh AdrpLdr	Lloh1227, Lloh1228
	.loh AdrpAdd	Lloh1231, Lloh1232
	.loh AdrpLdr	Lloh1229, Lloh1230
	.loh AdrpAdd	Lloh1239, Lloh1240
	.loh AdrpLdr	Lloh1237, Lloh1238
	.loh AdrpAdd	Lloh1235, Lloh1236
	.loh AdrpLdr	Lloh1233, Lloh1234
	.loh AdrpLdr	Lloh1255, Lloh1256
	.loh AdrpAdrp	Lloh1253, Lloh1255
	.loh AdrpLdr	Lloh1253, Lloh1254
	.loh AdrpAdrp	Lloh1251, Lloh1252
	.loh AdrpAdrp	Lloh1249, Lloh1250
	.loh AdrpAdrp	Lloh1247, Lloh1248
	.loh AdrpAdd	Lloh1245, Lloh1246
	.loh AdrpLdr	Lloh1243, Lloh1244
	.loh AdrpAdrp	Lloh1241, Lloh1243
	.loh AdrpLdr	Lloh1241, Lloh1242
	.loh AdrpAdd	Lloh1257, Lloh1258
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table24:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase7-Lttbaseref7
Lttbaseref7:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp959-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp959
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp959-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp962-Ltmp959                ;   Call between Ltmp959 and Ltmp962
	.uleb128 Ltmp963-Lfunc_begin7           ;     jumps to Ltmp963
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp962-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Lfunc_end7-Ltmp962             ;   Call between Ltmp962 and Lfunc_end7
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
Ltmp1611:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1611
Lttbase7:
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
	cbz	x21, LBB25_2
; %bb.1:
	str	xzr, [x21]
LBB25_2:
Lloh1259:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1260:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB25_4
; %bb.3:
	mov	x0, x19
	bl	_objc_release
	mov	x19, #0                         ; =0x0
LBB25_4:
Lloh1261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1262:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x20, x0
	cmp	x0, #128, lsl #12               ; =524288
	b.hi	LBB25_10
; %bb.5:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB25_7
; %bb.6:
Lloh1263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1264:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB25_7:
	adrp	x21, _gCustomHTML@PAGE
	ldr	x8, [x21, _gCustomHTML@PAGEOFF]
	str	x0, [x21, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _gCustomHTML@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB25_12
; %bb.8:
	adrp	x8, _script_canvas_load_html.logged@PAGE
	ldrb	w9, [x8, _script_canvas_load_html.logged@PAGEOFF]
	tbnz	w9, #0, LBB25_12
; %bb.9:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _script_canvas_load_html.logged@PAGEOFF]
Lloh1265:
	adrp	x0, l__unnamed_cfstring_.118@PAGE
Lloh1266:
	add	x0, x0, l__unnamed_cfstring_.118@PAGEOFF
	bl	_rl_log
	b	LBB25_12
LBB25_10:
	cbz	x21, LBB25_12
; %bb.11:
Lloh1267:
	adrp	x8, l__unnamed_cfstring_.115@PAGE
Lloh1268:
	add	x8, x8, l__unnamed_cfstring_.115@PAGEOFF
	str	x8, [x21]
LBB25_12:
	cmp	x20, #128, lsl #12              ; =524288
	cset	w20, ls
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1259, Lloh1260
	.loh AdrpLdr	Lloh1261, Lloh1262
	.loh AdrpLdr	Lloh1263, Lloh1264
	.loh AdrpAdd	Lloh1265, Lloh1266
	.loh AdrpAdd	Lloh1267, Lloh1268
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
	cbz	x20, LBB26_5
; %bb.1:
	str	xzr, [x20]
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB26_3
; %bb.2:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbnz	w8, #0, LBB26_7
LBB26_3:
	mov	w21, #0                         ; =0x0
Lloh1269:
	adrp	x8, l__unnamed_cfstring_.73@PAGE
Lloh1270:
	add	x8, x8, l__unnamed_cfstring_.73@PAGEOFF
LBB26_4:
	str	x8, [x20]
	b	LBB26_15
LBB26_5:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB26_15
; %bb.6:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB26_15
LBB26_7:
Lloh1271:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1272:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB26_14
; %bb.8:
Lloh1273:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1274:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB26_14
; %bb.9:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #128, lsl #12               ; =524288
	b.ls	LBB26_12
; %bb.10:
	mov	w21, #0                         ; =0x0
	cbz	x20, LBB26_15
; %bb.11:
Lloh1275:
	adrp	x8, l__unnamed_cfstring_.121@PAGE
Lloh1276:
	add	x8, x8, l__unnamed_cfstring_.121@PAGEOFF
	b	LBB26_4
LBB26_12:
	adrp	x8, _gEvalIgnores@PAGE
	ldr	w9, [x8, _gEvalIgnores@PAGEOFF]
	add	w10, w9, #1
	str	w10, [x8, _gEvalIgnores@PAGEOFF]
	cbnz	w9, LBB26_14
; %bb.13:
Lloh1277:
	adrp	x0, l__unnamed_cfstring_.124@PAGE
Lloh1278:
	add	x0, x0, l__unnamed_cfstring_.124@PAGEOFF
	bl	_rl_log
LBB26_14:
	mov	w21, #1                         ; =0x1
LBB26_15:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1269, Lloh1270
	.loh AdrpLdr	Lloh1271, Lloh1272
	.loh AdrpLdr	Lloh1273, Lloh1274
	.loh AdrpAdd	Lloh1275, Lloh1276
	.loh AdrpAdd	Lloh1277, Lloh1278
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
	b.ne	LBB27_5
; %bb.1:
	bl	_sc_check_driver_health
Lloh1279:
	adrp	x0, _gRenderLock@PAGE
Lloh1280:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
	bl	_sc_build_title_locked
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x20, _gTitleLast@PAGE
	ldr	x0, [x20, _gTitleLast@PAGEOFF]
	cbz	x0, LBB27_3
; %bb.2:
Lloh1281:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh1282:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB27_4
LBB27_3:
Lloh1283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1284:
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
LBB27_4:
Lloh1285:
	adrp	x0, _gRenderLock@PAGE
Lloh1286:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB27_6
LBB27_5:
Lloh1287:
	adrp	x19, l__unnamed_cfstring_.57@PAGE
Lloh1288:
	add	x19, x19, l__unnamed_cfstring_.57@PAGEOFF
LBB27_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1612
	brk	#0xc471
Ltmp1612:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh1279, Lloh1280
	.loh AdrpLdr	Lloh1281, Lloh1282
	.loh AdrpLdr	Lloh1283, Lloh1284
	.loh AdrpAdd	Lloh1285, Lloh1286
	.loh AdrpAdd	Lloh1287, Lloh1288
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_check_driver_health
lCPI28_0:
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
	b.eq	LBB28_7
; %bb.1:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	tbnz	w8, #0, LBB28_7
; %bb.2:
	bl	_CACurrentMediaTime
Lloh1289:
	adrp	x8, _gDisplayLink@PAGE
Lloh1290:
	ldr	x8, [x8, _gDisplayLink@PAGEOFF]
	cbz	x8, LBB28_8
; %bb.3:
Lloh1291:
	adrp	x8, _gTotalTicks@PAGE
Lloh1292:
	ldr	w8, [x8, _gTotalTicks@PAGEOFF]
	cbnz	w8, LBB28_6
; %bb.4:
Lloh1293:
	adrp	x8, _gSetupTime@PAGE
Lloh1294:
	ldr	d1, [x8, _gSetupTime@PAGEOFF]
	fsub	d1, d0, d1
Lloh1295:
	adrp	x8, lCPI28_0@PAGE
Lloh1296:
	ldr	d2, [x8, lCPI28_0@PAGEOFF]
	fcmp	d1, d2
	b.le	LBB28_6
; %bb.5:
Lloh1297:
	adrp	x0, l__unnamed_cfstring_.1065@PAGE
Lloh1298:
	add	x0, x0, l__unnamed_cfstring_.1065@PAGEOFF
	b	LBB28_10
LBB28_6:
Lloh1299:
	adrp	x8, _gLastTickTime@PAGE
Lloh1300:
	ldr	d1, [x8, _gLastTickTime@PAGEOFF]
	fsub	d0, d0, d1
	fcmp	d1, #0.0
	fmov	d1, #1.50000000
	fccmp	d0, d1, #4, gt
	b.gt	LBB28_9
LBB28_7:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
LBB28_8:
Lloh1301:
	adrp	x0, l__unnamed_cfstring_.1062@PAGE
Lloh1302:
	add	x0, x0, l__unnamed_cfstring_.1062@PAGEOFF
	b	LBB28_10
LBB28_9:
Lloh1303:
	adrp	x0, l__unnamed_cfstring_.1068@PAGE
Lloh1304:
	add	x0, x0, l__unnamed_cfstring_.1068@PAGEOFF
LBB28_10:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1613
	brk	#0xc471
Ltmp1613:
	b	_sc_use_timer_driver
	.loh AdrpLdr	Lloh1289, Lloh1290
	.loh AdrpLdr	Lloh1291, Lloh1292
	.loh AdrpLdr	Lloh1295, Lloh1296
	.loh AdrpAdrp	Lloh1293, Lloh1295
	.loh AdrpLdr	Lloh1293, Lloh1294
	.loh AdrpAdd	Lloh1297, Lloh1298
	.loh AdrpLdr	Lloh1299, Lloh1300
	.loh AdrpAdd	Lloh1301, Lloh1302
	.loh AdrpAdd	Lloh1303, Lloh1304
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
Lloh1305:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1306:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1307:
	adrp	x8, _gFps@PAGE
Lloh1308:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh1309:
	adrp	x8, _gDrawFps@PAGE
Lloh1310:
	ldr	d1, [x8, _gDrawFps@PAGEOFF]
Lloh1311:
	adrp	x8, _gTargetFps@PAGE
Lloh1312:
	ldr	d2, [x8, _gTargetFps@PAGEOFF]
Lloh1313:
	adrp	x8, _gDrawMs@PAGE
Lloh1314:
	ldr	d3, [x8, _gDrawMs@PAGEOFF]
Lloh1315:
	adrp	x8, _gOpsCount@PAGE
Lloh1316:
	adrp	x9, _gRenderRot@PAGE
Lloh1317:
	adrp	x10, _gViewW@PAGE
Lloh1318:
	ldr	d4, [x10, _gViewW@PAGEOFF]
Lloh1319:
	adrp	x10, _gViewH@PAGE
Lloh1320:
	ldr	d5, [x10, _gViewH@PAGEOFF]
Lloh1321:
	adrp	x10, _gDpr@PAGE
Lloh1322:
	ldr	d6, [x10, _gDpr@PAGEOFF]
Lloh1323:
	adrp	x10, _gVH@PAGE
Lloh1324:
	ldr	d7, [x10, _gVH@PAGEOFF]
Lloh1325:
	adrp	x10, _gUseTimerDriver@PAGE
	ldrb	w10, [x10, _gUseTimerDriver@PAGEOFF]
Lloh1326:
	adrp	x11, l__unnamed_cfstring_.1074@PAGE
Lloh1327:
	add	x11, x11, l__unnamed_cfstring_.1074@PAGEOFF
Lloh1328:
	adrp	x12, l__unnamed_cfstring_.196@PAGE
Lloh1329:
	add	x12, x12, l__unnamed_cfstring_.196@PAGEOFF
	cmp	w10, #0
	csel	x10, x12, x11, ne
Lloh1330:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh1331:
	ldr	x1, [x11, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Lloh1332:
	ldr	w8, [x8, _gOpsCount@PAGEOFF]
Lloh1333:
	ldr	w9, [x9, _gRenderRot@PAGEOFF]
	stp	xzr, xzr, [sp, #72]
	str	x10, [sp, #96]
	str	d7, [sp, #88]
	stp	d5, d6, [sp, #56]
	str	d4, [sp, #48]
	stp	x8, x9, [sp, #32]
Lloh1334:
	adrp	x2, l__unnamed_cfstring_.1071@PAGE
Lloh1335:
	add	x2, x2, l__unnamed_cfstring_.1071@PAGEOFF
	stp	d2, d3, [sp, #16]
	stp	d0, d1, [sp]
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
	.loh AdrpAdd	Lloh1334, Lloh1335
	.loh AdrpLdr	Lloh1330, Lloh1331
	.loh AdrpAdd	Lloh1328, Lloh1329
	.loh AdrpAdd	Lloh1326, Lloh1327
	.loh AdrpAdrp	Lloh1323, Lloh1325
	.loh AdrpLdr	Lloh1323, Lloh1324
	.loh AdrpAdrp	Lloh1321, Lloh1323
	.loh AdrpLdr	Lloh1321, Lloh1322
	.loh AdrpAdrp	Lloh1319, Lloh1321
	.loh AdrpLdr	Lloh1319, Lloh1320
	.loh AdrpAdrp	Lloh1317, Lloh1319
	.loh AdrpLdr	Lloh1317, Lloh1318
	.loh AdrpLdr	Lloh1316, Lloh1333
	.loh AdrpLdr	Lloh1315, Lloh1332
	.loh AdrpAdrp	Lloh1313, Lloh1315
	.loh AdrpLdr	Lloh1313, Lloh1314
	.loh AdrpAdrp	Lloh1311, Lloh1313
	.loh AdrpLdr	Lloh1311, Lloh1312
	.loh AdrpAdrp	Lloh1309, Lloh1311
	.loh AdrpLdr	Lloh1309, Lloh1310
	.loh AdrpAdrp	Lloh1307, Lloh1309
	.loh AdrpLdr	Lloh1307, Lloh1308
	.loh AdrpAdrp	Lloh1305, Lloh1307
	.loh AdrpLdr	Lloh1305, Lloh1306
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
Lloh1336:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1337:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1338:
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
Lloh1339:
	adrp	x8, l__unnamed_cfstring_.127@PAGE
Lloh1340:
	add	x8, x8, l__unnamed_cfstring_.127@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1341:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh1342:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh1343:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh1344:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #136]
Lloh1345:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh1346:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1347:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh1348:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #144]
Lloh1349:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh1350:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1351:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh1352:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #152]
Lloh1353:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh1354:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1355:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh1356:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #160]
Lloh1357:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh1358:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1359:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh1360:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #168]
Lloh1361:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh1362:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh1363:
	adrp	x8, l__unnamed_cfstring_.148@PAGE
Lloh1364:
	add	x8, x8, l__unnamed_cfstring_.148@PAGEOFF
	str	x0, [sp, #176]
	str	x8, [sp, #80]
Lloh1365:
	adrp	x8, _gRotationSource@PAGE
Lloh1366:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB30_2
; %bb.1:
Lloh1367:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh1368:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB30_3
LBB30_2:
Lloh1369:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh1370:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
LBB30_3:
	cmp	w26, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w26, w9, #4, ne
	fcvtzs	w9, d8
	csel	w19, w10, w9, eq
	csel	w28, w9, w10, eq
	str	x8, [sp, #184]
Lloh1371:
	adrp	x8, l__unnamed_cfstring_.151@PAGE
Lloh1372:
	add	x8, x8, l__unnamed_cfstring_.151@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh1374:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #192]
Lloh1375:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh1376:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
	str	x8, [sp, #96]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #200]
Lloh1377:
	adrp	x8, l__unnamed_cfstring_.159@PAGE
Lloh1378:
	add	x8, x8, l__unnamed_cfstring_.159@PAGEOFF
	str	x8, [sp, #104]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #208]
Lloh1379:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh1380:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
	str	x8, [sp, #112]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #216]
Lloh1381:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh1382:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #120]
	ldr	x20, [x20, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	bl	_sc_device_max_fps
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1383:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh1384:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
	str	x8, [sp, #128]
Lloh1385:
	adrp	x8, l__unnamed_cfstring_.171@PAGE
Lloh1386:
	add	x8, x8, l__unnamed_cfstring_.171@PAGEOFF
	stp	x0, x8, [sp, #224]
Lloh1387:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1388:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1389:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh1390:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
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
Lloh1391:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1392:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1393:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB30_5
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
	tbz	x16, #62, Ltmp1614
	brk	#0xc471
Ltmp1614:
	b	_objc_autoreleaseReturnValue
LBB30_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh1365, Lloh1366
	.loh AdrpAdd	Lloh1363, Lloh1364
	.loh AdrpAdd	Lloh1361, Lloh1362
	.loh AdrpLdr	Lloh1359, Lloh1360
	.loh AdrpAdd	Lloh1357, Lloh1358
	.loh AdrpLdr	Lloh1355, Lloh1356
	.loh AdrpAdd	Lloh1353, Lloh1354
	.loh AdrpLdr	Lloh1351, Lloh1352
	.loh AdrpAdd	Lloh1349, Lloh1350
	.loh AdrpLdr	Lloh1347, Lloh1348
	.loh AdrpAdd	Lloh1345, Lloh1346
	.loh AdrpLdr	Lloh1343, Lloh1344
	.loh AdrpAdrp	Lloh1341, Lloh1343
	.loh AdrpLdr	Lloh1341, Lloh1342
	.loh AdrpAdd	Lloh1339, Lloh1340
	.loh AdrpLdrGotLdr	Lloh1336, Lloh1337, Lloh1338
	.loh AdrpAdd	Lloh1367, Lloh1368
	.loh AdrpAdd	Lloh1369, Lloh1370
	.loh AdrpLdrGotLdr	Lloh1391, Lloh1392, Lloh1393
	.loh AdrpLdr	Lloh1389, Lloh1390
	.loh AdrpAdrp	Lloh1387, Lloh1389
	.loh AdrpLdr	Lloh1387, Lloh1388
	.loh AdrpAdd	Lloh1385, Lloh1386
	.loh AdrpAdd	Lloh1383, Lloh1384
	.loh AdrpAdd	Lloh1381, Lloh1382
	.loh AdrpAdd	Lloh1379, Lloh1380
	.loh AdrpAdd	Lloh1377, Lloh1378
	.loh AdrpAdd	Lloh1375, Lloh1376
	.loh AdrpLdr	Lloh1373, Lloh1374
	.loh AdrpAdd	Lloh1371, Lloh1372
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_detect_rotation
_sc_detect_rotation:                    ; @sc_detect_rotation
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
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
	b.ge	LBB31_2
; %bb.1:
Lloh1394:
	adrp	x8, _gLastRotation@PAGE
Lloh1395:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB31_60
LBB31_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1396:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.1077@PAGE
Lloh1397:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.1077@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.1075@PAGE
	tbnz	w9, #0, LBB31_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1075@PAGEOFF]
Ltmp964:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp965:
; %bb.4:
	mov	x20, x0
Lloh1398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1079@PAGE
Lloh1399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1079@PAGEOFF]
Ltmp966:
	bl	_objc_msgSend
Ltmp967:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB31_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1075@PAGEOFF]
Ltmp969:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp970:
; %bb.7:
	mov	x19, x0
Lloh1400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1081@PAGE
Lloh1401:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1081@PAGEOFF]
Ltmp971:
	bl	_objc_msgSend
Ltmp972:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB31_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.567@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.567@PAGEOFF]
Lloh1402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.569@PAGE
Lloh1403:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.569@PAGEOFF]
Ltmp974:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp975:
; %bb.10:
	mov	x22, x0
Lloh1404:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGE
Lloh1405:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1083@PAGEOFF]
Ltmp976:
	bl	_objc_msgSend
Ltmp977:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB31_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.567@PAGEOFF]
Ltmp979:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp980:
; %bb.13:
	mov	x22, x0
	cbz	x0, LBB31_18
; %bb.14:
Lloh1406:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGE
Lloh1407:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGEOFF]
Ltmp981:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp982:
; %bb.15:
	tbz	w0, #0, LBB31_18
; %bb.16:
Ltmp983:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp984:
; %bb.17:
	mov	x19, x0
	b	LBB31_19
LBB31_18:
	mov	w19, #0                         ; =0x0
LBB31_19:
	mov	x0, x22
	bl	_objc_release
LBB31_20:
Ltmp986:
Lloh1408:
	adrp	x0, l__unnamed_cfstring_.1088@PAGE
Lloh1409:
	add	x0, x0, l__unnamed_cfstring_.1088@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp987:
; %bb.21:
	cbz	x0, LBB31_36
; %bb.22:
Ltmp989:
	bl	_objc_alloc_init
Ltmp990:
; %bb.23:
	mov	x23, x0
	cbz	x0, LBB31_28
; %bb.24:
Lloh1410:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGE
Lloh1411:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1085@PAGEOFF]
Ltmp991:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp992:
; %bb.25:
	tbz	w0, #0, LBB31_28
; %bb.26:
Ltmp993:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp994:
; %bb.27:
	mov	x22, x0
	b	LBB31_29
LBB31_28:
	mov	w22, #0                         ; =0x0
LBB31_29:
	mov	x0, x23
	bl	_objc_release
	b	LBB31_37
LBB31_30:
Ltmp968:
	cmp	w1, #1
	b.ne	LBB31_93
; %bb.31:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB31_6
LBB31_32:
Ltmp988:
	b	LBB31_34
LBB31_33:
Ltmp995:
LBB31_34:
	cmp	w1, #1
	b.ne	LBB31_93
; %bb.35:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB31_36:
	mov	w22, #0                         ; =0x0
LBB31_37:
Ltmp996:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp997:
; %bb.38:
	mov	x24, x0
	cbz	x0, LBB31_41
; %bb.39:
Lloh1412:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1090@PAGE
Lloh1413:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1090@PAGEOFF]
Ltmp998:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp999:
; %bb.40:
	mov	x23, x0
	b	LBB31_42
LBB31_41:
	mov	w23, #0                         ; =0x0
LBB31_42:
	mov	x0, x24
	bl	_objc_release
LBB31_43:
Lloh1414:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh1415:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh1416:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh1417:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh1418:
	adrp	x8, _gFbsOrientRaw@PAGE
	str	w22, [x8, _gFbsOrientRaw@PAGEOFF]
	cmp	w19, #2
	b.gt	LBB31_48
; %bb.44:
	cmp	w19, #1
	b.eq	LBB31_56
; %bb.45:
	cmp	w19, #2
	b.ne	LBB31_52
; %bb.46:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB31_47:
	mov	w9, #180                        ; =0xb4
	b	LBB31_59
LBB31_48:
	cmp	w19, #3
	b.eq	LBB31_57
; %bb.49:
	cmp	w19, #4
	b.ne	LBB31_52
; %bb.50:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB31_51:
	mov	w9, #270                        ; =0x10e
	b	LBB31_59
LBB31_52:
	cmp	w20, #2
	b.gt	LBB31_61
; %bb.53:
	cmp	w20, #1
	b.eq	LBB31_68
; %bb.54:
	cmp	w20, #2
	b.ne	LBB31_64
; %bb.55:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB31_47
LBB31_56:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	b	LBB31_59
LBB31_57:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB31_58:
	mov	w9, #90                         ; =0x5a
LBB31_59:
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
LBB31_60:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB31_61:
	cmp	w20, #3
	b.eq	LBB31_69
; %bb.62:
	cmp	w20, #4
	b.ne	LBB31_64
; %bb.63:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB31_51
LBB31_64:
	cmp	w22, #2
	b.gt	LBB31_70
; %bb.65:
	cmp	w22, #1
	b.eq	LBB31_77
; %bb.66:
	cmp	w22, #2
	b.ne	LBB31_73
; %bb.67:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB31_47
LBB31_68:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB31_59
LBB31_69:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB31_58
LBB31_70:
	cmp	w22, #3
	b.eq	LBB31_78
; %bb.71:
	cmp	w22, #4
	b.ne	LBB31_73
; %bb.72:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB31_51
LBB31_73:
	cmp	w23, #2
	b.gt	LBB31_79
; %bb.74:
	cmp	w23, #1
	b.eq	LBB31_83
; %bb.75:
	cmp	w23, #2
	b.ne	LBB31_82
; %bb.76:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB31_47
LBB31_77:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB31_59
LBB31_78:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB31_58
LBB31_79:
	cmp	w23, #3
	b.eq	LBB31_84
; %bb.80:
	cmp	w23, #4
	b.ne	LBB31_82
; %bb.81:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB31_51
LBB31_82:
	mov	w19, #4                         ; =0x4
	mov	w9, #-1                         ; =0xffffffff
	mov	w8, #1                          ; =0x1
	b	LBB31_59
LBB31_83:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB31_59
LBB31_84:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB31_58
LBB31_85:
Ltmp1000:
	cmp	w1, #1
	b.ne	LBB31_93
; %bb.86:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB31_43
LBB31_87:
Ltmp985:
	cmp	w1, #1
	b.ne	LBB31_93
; %bb.88:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB31_20
LBB31_89:
Ltmp978:
	cmp	w1, #1
	b.ne	LBB31_93
; %bb.90:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB31_12
LBB31_91:
Ltmp973:
	cmp	w1, #1
	b.ne	LBB31_93
; %bb.92:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB31_9
LBB31_93:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1394, Lloh1395
	.loh AdrpLdr	Lloh1396, Lloh1397
	.loh AdrpLdr	Lloh1398, Lloh1399
	.loh AdrpLdr	Lloh1400, Lloh1401
	.loh AdrpLdr	Lloh1402, Lloh1403
	.loh AdrpLdr	Lloh1404, Lloh1405
	.loh AdrpLdr	Lloh1406, Lloh1407
	.loh AdrpAdd	Lloh1408, Lloh1409
	.loh AdrpLdr	Lloh1410, Lloh1411
	.loh AdrpLdr	Lloh1412, Lloh1413
	.loh AdrpAdrp	Lloh1417, Lloh1418
	.loh AdrpAdrp	Lloh1416, Lloh1417
	.loh AdrpAdrp	Lloh1415, Lloh1416
	.loh AdrpAdrp	Lloh1414, Lloh1415
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table31:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp964-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp967-Ltmp964                ;   Call between Ltmp964 and Ltmp967
	.uleb128 Ltmp968-Lfunc_begin8           ;     jumps to Ltmp968
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp967-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp969-Ltmp967                ;   Call between Ltmp967 and Ltmp969
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp969-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp972-Ltmp969                ;   Call between Ltmp969 and Ltmp972
	.uleb128 Ltmp973-Lfunc_begin8           ;     jumps to Ltmp973
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp972-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp974-Ltmp972                ;   Call between Ltmp972 and Ltmp974
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp974-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp977-Ltmp974                ;   Call between Ltmp974 and Ltmp977
	.uleb128 Ltmp978-Lfunc_begin8           ;     jumps to Ltmp978
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp977-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp979-Ltmp977                ;   Call between Ltmp977 and Ltmp979
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp979-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Ltmp984-Ltmp979                ;   Call between Ltmp979 and Ltmp984
	.uleb128 Ltmp985-Lfunc_begin8           ;     jumps to Ltmp985
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp984-Lfunc_begin8           ; >> Call Site 8 <<
	.uleb128 Ltmp986-Ltmp984                ;   Call between Ltmp984 and Ltmp986
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp986-Lfunc_begin8           ; >> Call Site 9 <<
	.uleb128 Ltmp987-Ltmp986                ;   Call between Ltmp986 and Ltmp987
	.uleb128 Ltmp988-Lfunc_begin8           ;     jumps to Ltmp988
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp989-Lfunc_begin8           ; >> Call Site 10 <<
	.uleb128 Ltmp994-Ltmp989                ;   Call between Ltmp989 and Ltmp994
	.uleb128 Ltmp995-Lfunc_begin8           ;     jumps to Ltmp995
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp994-Lfunc_begin8           ; >> Call Site 11 <<
	.uleb128 Ltmp996-Ltmp994                ;   Call between Ltmp994 and Ltmp996
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp996-Lfunc_begin8           ; >> Call Site 12 <<
	.uleb128 Ltmp999-Ltmp996                ;   Call between Ltmp996 and Ltmp999
	.uleb128 Ltmp1000-Lfunc_begin8          ;     jumps to Ltmp1000
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp999-Lfunc_begin8           ; >> Call Site 13 <<
	.uleb128 Lfunc_end8-Ltmp999             ;   Call between Ltmp999 and Lfunc_end8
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1615:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1615
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_window_size
lCPI32_0:
	.quad	0x408b500000000000              ; double 874
lCPI32_1:
	.quad	0x4079200000000000              ; double 402
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_window_size:                        ; @sc_window_size
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
Lloh1419:
	adrp	x8, _gWin@PAGE
Lloh1420:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh1421:
	adrp	x9, _gBounds.2@PAGE
Lloh1422:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh1423:
	adrp	x9, _gBounds.3@PAGE
Lloh1424:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB32_5
; %bb.1:
Lloh1425:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGE
Lloh1426:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGEOFF]
Lloh1427:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.863@PAGE
Lloh1428:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.863@PAGEOFF]
Ltmp1001:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1002:
; %bb.2:
	mov	x21, x0
Lloh1429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.865@PAGE
Lloh1430:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.865@PAGEOFF]
Ltmp1003:
	bl	_objc_msgSend
Ltmp1004:
; %bb.3:
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x21
	bl	_objc_release
LBB32_4:
	fmov	d0, #1.00000000
	fcmp	d9, d0
Lloh1431:
	adrp	x8, lCPI32_1@PAGE
Lloh1432:
	ldr	d1, [x8, lCPI32_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh1433:
	adrp	x8, lCPI32_0@PAGE
Lloh1434:
	ldr	d0, [x8, lCPI32_0@PAGEOFF]
	fcsel	d0, d8, d0, gt
	b	LBB32_6
LBB32_5:
	str	d1, [x20]
LBB32_6:
	str	d0, [x19]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB32_7:
Ltmp1005:
	cmp	w1, #1
	b.ne	LBB32_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh1435:
	adrp	x8, lCPI32_0@PAGE
Lloh1436:
	ldr	d8, [x8, lCPI32_0@PAGEOFF]
Lloh1437:
	adrp	x8, lCPI32_1@PAGE
Lloh1438:
	ldr	d9, [x8, lCPI32_1@PAGEOFF]
	b	LBB32_4
LBB32_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1423, Lloh1424
	.loh AdrpAdrp	Lloh1421, Lloh1423
	.loh AdrpLdr	Lloh1421, Lloh1422
	.loh AdrpLdr	Lloh1419, Lloh1420
	.loh AdrpLdr	Lloh1427, Lloh1428
	.loh AdrpAdrp	Lloh1425, Lloh1427
	.loh AdrpLdr	Lloh1425, Lloh1426
	.loh AdrpLdr	Lloh1429, Lloh1430
	.loh AdrpLdr	Lloh1433, Lloh1434
	.loh AdrpAdrp	Lloh1431, Lloh1433
	.loh AdrpLdr	Lloh1431, Lloh1432
	.loh AdrpLdr	Lloh1437, Lloh1438
	.loh AdrpAdrp	Lloh1435, Lloh1437
	.loh AdrpLdr	Lloh1435, Lloh1436
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp1001-Lfunc_begin9          ; >> Call Site 1 <<
	.uleb128 Ltmp1004-Ltmp1001              ;   Call between Ltmp1001 and Ltmp1004
	.uleb128 Ltmp1005-Lfunc_begin9          ;     jumps to Ltmp1005
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1004-Lfunc_begin9          ; >> Call Site 2 <<
	.uleb128 Lfunc_end9-Ltmp1004            ;   Call between Ltmp1004 and Lfunc_end9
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
Ltmp1616:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1616
Lttbase9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_device_max_fps
_sc_device_max_fps:                     ; @sc_device_max_fps
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
Lloh1439:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGE
Lloh1440:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.861@PAGEOFF]
Lloh1441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.863@PAGE
Lloh1442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.863@PAGEOFF]
Ltmp1006:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1007:
; %bb.1:
	mov	x19, x0
Lloh1443:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1107@PAGE
Lloh1444:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1107@PAGEOFF]
Ltmp1008:
	bl	_objc_msgSend
Ltmp1009:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	w0, #60                         ; =0x3c
	cmp	x20, #0
	b.le	LBB33_4
; %bb.3:
	cmp	w20, #0
	csel	w0, w20, w0, gt
LBB33_4:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB33_5:
Ltmp1010:
	cmp	w1, #1
	b.ne	LBB33_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w0, #60                         ; =0x3c
	b	LBB33_4
LBB33_7:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1441, Lloh1442
	.loh AdrpAdrp	Lloh1439, Lloh1441
	.loh AdrpLdr	Lloh1439, Lloh1440
	.loh AdrpLdr	Lloh1443, Lloh1444
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Ltmp1006-Lfunc_begin10         ; >> Call Site 1 <<
	.uleb128 Ltmp1009-Ltmp1006              ;   Call between Ltmp1006 and Ltmp1009
	.uleb128 Ltmp1010-Lfunc_begin10         ;     jumps to Ltmp1010
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1009-Lfunc_begin10         ; >> Call Site 2 <<
	.uleb128 Lfunc_end10-Ltmp1009           ;   Call between Ltmp1009 and Lfunc_end10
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
Ltmp1617:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1617
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function script_canvas_status
lCPI34_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_status
	.p2align	2
_script_canvas_status:                  ; @script_canvas_status
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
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
	sub	sp, sp, #2560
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
Lloh1445:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1446:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1447:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	bl	_sc_check_driver_health
	str	d8, [sp, #328]                  ; 8-byte Folded Spill
	mov.16b	v0, v8
	bl	_sc_detect_rotation
	mov	x21, x0
	str	xzr, [sp, #736]
	str	xzr, [sp, #728]
Ltmp1011:
	add	x0, sp, #736
	add	x1, sp, #728
	bl	_sc_window_size
Ltmp1012:
; %bb.1:
	cmp	w21, #90
	mov	w8, #270                        ; =0x10e
	ldr	d0, [sp, #728]
	fcvtzs	w9, d0
	ccmp	w21, w8, #4, ne
	ldr	d0, [sp, #736]
	fcvtzs	w8, d0
	csel	w10, w9, w8, eq
	str	w10, [sp, #264]                 ; 4-byte Folded Spill
	csel	w8, w8, w9, eq
	str	w8, [sp, #256]                  ; 4-byte Folded Spill
Lloh1448:
	adrp	x0, _gRenderLock@PAGE
Lloh1449:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x19, _gNativeReady@PAGE
	ldrb	w8, [x19, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB34_3
; %bb.2:
	bl	_sc_build_title_locked
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #712]                  ; 8-byte Folded Spill
	b	LBB34_4
LBB34_3:
Lloh1450:
	adrp	x8, l__unnamed_cfstring_.57@PAGE
Lloh1451:
	add	x8, x8, l__unnamed_cfstring_.57@PAGEOFF
	str	x8, [sp, #712]                  ; 8-byte Folded Spill
LBB34_4:
	ldrb	w8, [x19, _gNativeReady@PAGEOFF]
	adrp	x19, _gLastTitleChange@PAGE
	cmp	w8, #1
	b.ne	LBB34_8
; %bb.5:
	adrp	x20, _gTitleLast@PAGE
	ldr	x0, [x20, _gTitleLast@PAGEOFF]
	cbz	x0, LBB34_7
; %bb.6:
Lloh1452:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh1453:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	ldr	x2, [sp, #712]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	tbnz	w0, #0, LBB34_8
LBB34_7:
Lloh1454:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1455:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	ldr	x0, [sp, #712]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x8, [x20, _gTitleLast@PAGEOFF]
	str	x0, [x20, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	d0, [sp, #328]                  ; 8-byte Folded Reload
	str	d0, [x19, _gLastTitleChange@PAGEOFF]
LBB34_8:
	str	w21, [sp, #320]                 ; 4-byte Folded Spill
Lloh1456:
	adrp	x8, _gFps@PAGE
Lloh1457:
	ldr	d13, [x8, _gFps@PAGEOFF]
Lloh1458:
	adrp	x8, _gDrawFps@PAGE
Lloh1459:
	ldr	d12, [x8, _gDrawFps@PAGEOFF]
Lloh1460:
	adrp	x8, _gTargetFps@PAGE
Lloh1461:
	ldr	d11, [x8, _gTargetFps@PAGEOFF]
Lloh1462:
	adrp	x8, _gDrawMs@PAGE
Lloh1463:
	ldr	d15, [x8, _gDrawMs@PAGEOFF]
Lloh1464:
	adrp	x8, _gOpsCount@PAGE
Lloh1465:
	ldr	w8, [x8, _gOpsCount@PAGEOFF]
	str	w8, [sp, #648]                  ; 4-byte Folded Spill
Lloh1466:
	adrp	x8, _gRenderRot@PAGE
Lloh1467:
	ldr	w8, [x8, _gRenderRot@PAGEOFF]
	str	w8, [sp, #640]                  ; 4-byte Folded Spill
Lloh1468:
	adrp	x8, _gPushes@PAGE
Lloh1469:
	ldr	x9, [x8, _gPushes@PAGEOFF]
Lloh1470:
	adrp	x8, _gDropped@PAGE
Lloh1471:
	ldr	x8, [x8, _gDropped@PAGEOFF]
	stp	x8, x9, [sp, #376]              ; 16-byte Folded Spill
Lloh1472:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh1473:
	ldr	d10, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1474:
	adrp	x8, _gLastSendMs@PAGE
Lloh1475:
	ldr	d0, [x8, _gLastSendMs@PAGEOFF]
	str	d0, [sp, #680]                  ; 8-byte Folded Spill
Lloh1476:
	adrp	x8, _gLastSendAt@PAGE
Lloh1477:
	ldr	d0, [x8, _gLastSendAt@PAGEOFF]
	str	d0, [sp, #672]                  ; 8-byte Folded Spill
Lloh1478:
	adrp	x8, _gLastBytes@PAGE
Lloh1479:
	ldr	x8, [x8, _gLastBytes@PAGEOFF]
	str	x8, [sp, #336]                  ; 8-byte Folded Spill
	ldr	d0, [x19, _gLastTitleChange@PAGEOFF]
	str	d0, [sp, #704]                  ; 8-byte Folded Spill
Lloh1480:
	adrp	x8, _gLastDropReason@PAGE
Lloh1481:
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1482:
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w23, [x8, _gTitleSeen@PAGEOFF]
Lloh1483:
	adrp	x8, _gTitleReady@PAGE
	ldrb	w26, [x8, _gTitleReady@PAGEOFF]
Lloh1484:
	adrp	x8, _gCaptured@PAGE
	ldrb	w8, [x8, _gCaptured@PAGEOFF]
	str	w8, [sp, #664]                  ; 4-byte Folded Spill
Lloh1485:
	adrp	x8, _gHiddenForRecording@PAGE
	ldrb	w28, [x8, _gHiddenForRecording@PAGEOFF]
Lloh1486:
	adrp	x8, _gCaptureProtectedActive@PAGE
	ldrb	w8, [x8, _gCaptureProtectedActive@PAGEOFF]
	str	w8, [sp, #720]                  ; 4-byte Folded Spill
Lloh1487:
	adrp	x8, _gDrawClearMs@PAGE
Lloh1488:
	ldr	d9, [x8, _gDrawClearMs@PAGEOFF]
Lloh1489:
	adrp	x8, _gDrawRenderMs@PAGE
Lloh1490:
	ldr	d8, [x8, _gDrawRenderMs@PAGEOFF]
Lloh1491:
	adrp	x8, _gDrawPresentMs@PAGE
Lloh1492:
	ldr	d0, [x8, _gDrawPresentMs@PAGEOFF]
	str	d0, [sp, #536]                  ; 8-byte Folded Spill
Lloh1493:
	adrp	x8, _gSlotHasImages@PAGE
	ldrb	w8, [x8, _gSlotHasImages@PAGEOFF]
	str	w8, [sp, #584]                  ; 4-byte Folded Spill
Lloh1494:
	adrp	x8, _gRenderScale@PAGE
Lloh1495:
	ldr	d14, [x8, _gRenderScale@PAGEOFF]
Lloh1496:
	adrp	x8, _gBufW@PAGE
Lloh1497:
	ldr	w8, [x8, _gBufW@PAGEOFF]
	str	w8, [sp, #696]                  ; 4-byte Folded Spill
Lloh1498:
	adrp	x8, _gBufH@PAGE
Lloh1499:
	ldr	w8, [x8, _gBufH@PAGEOFF]
	str	w8, [sp, #688]                  ; 4-byte Folded Spill
Lloh1500:
	adrp	x8, _gPresentCalls@PAGE
Lloh1501:
	ldr	x8, [x8, _gPresentCalls@PAGEOFF]
	str	x8, [sp, #576]                  ; 8-byte Folded Spill
Lloh1502:
	adrp	x8, _gLegacyPresentCalls@PAGE
Lloh1503:
	ldr	x8, [x8, _gLegacyPresentCalls@PAGEOFF]
	str	x8, [sp, #568]                  ; 8-byte Folded Spill
Lloh1504:
	adrp	x0, _gRenderLock@PAGE
Lloh1505:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh1506:
	adrp	x8, _gRecordMode@PAGE
Lloh1507:
	ldr	x8, [x8, _gRecordMode@PAGEOFF]
Lloh1508:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh1509:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	str	x0, [sp, #480]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1510:
	adrp	x8, _gCaptureProtection@PAGE
Lloh1511:
	ldr	x8, [x8, _gCaptureProtection@PAGEOFF]
Lloh1512:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh1513:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	str	x0, [sp, #496]                  ; 8-byte Folded Spill
	bl	_objc_retain
	adrp	x8, _gCaptureMethod@PAGE
	ldrb	w8, [x8, _gCaptureMethod@PAGEOFF]
Lloh1514:
	adrp	x20, l__unnamed_cfstring_.57@PAGE
Lloh1515:
	add	x20, x20, l__unnamed_cfstring_.57@PAGEOFF
	adrp	x10, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.175@PAGE
	cbz	w8, LBB34_10
; %bb.9:
	ldr	x0, [x10, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Lloh1516:
	adrp	x2, _gCaptureMethod@PAGE
Lloh1517:
	add	x2, x2, _gCaptureMethod@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	b	LBB34_11
LBB34_10:
	mov	x24, x20
LBB34_11:
Lloh1518:
	adrp	x8, _gCaptureProbeSummary@PAGE
Lloh1519:
	ldr	x8, [x8, _gCaptureProbeSummary@PAGEOFF]
	cmp	x8, #0
	csel	x19, x20, x8, eq
	mov	x0, x19
	bl	_objc_retain
Lloh1520:
	adrp	x8, l__unnamed_cfstring_.178@PAGE
Lloh1521:
	add	x8, x8, l__unnamed_cfstring_.178@PAGEOFF
	str	x8, [sp, #1440]
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	adrp	x27, _gShown@PAGE
	ldrb	w2, [x27, _gShown@PAGEOFF]
Lloh1522:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh1523:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	str	x0, [sp, #1880]
Lloh1524:
	adrp	x8, l__unnamed_cfstring_.181@PAGE
Lloh1525:
	add	x8, x8, l__unnamed_cfstring_.181@PAGEOFF
	str	x8, [sp, #1448]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x21
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	str	x0, [sp, #1888]
Lloh1526:
	adrp	x8, l__unnamed_cfstring_.184@PAGE
Lloh1527:
	add	x8, x8, l__unnamed_cfstring_.184@PAGEOFF
	str	x8, [sp, #1456]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1528:
	adrp	x8, l__unnamed_cfstring_.187@PAGE
Lloh1529:
	add	x8, x8, l__unnamed_cfstring_.187@PAGEOFF
Lloh1530:
	adrp	x9, l__unnamed_cfstring_.171@PAGE
Lloh1531:
	add	x9, x9, l__unnamed_cfstring_.171@PAGEOFF
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	str	x0, [sp, #1896]
	str	x9, [sp, #1904]
Lloh1532:
	adrp	x10, l__unnamed_cfstring_.168@PAGE
Lloh1533:
	add	x10, x10, l__unnamed_cfstring_.168@PAGEOFF
	str	x8, [sp, #1464]
	str	x10, [sp, #1472]
Lloh1534:
	adrp	x8, l__unnamed_cfstring_.190@PAGE
Lloh1535:
	add	x8, x8, l__unnamed_cfstring_.190@PAGEOFF
	str	x9, [sp, #1912]
	str	x9, [sp, #1920]
Lloh1536:
	adrp	x9, l__unnamed_cfstring_.193@PAGE
Lloh1537:
	add	x9, x9, l__unnamed_cfstring_.193@PAGEOFF
	str	x8, [sp, #1480]
	str	x9, [sp, #1488]
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
Lloh1538:
	adrp	x9, _gDisplayLink@PAGE
Lloh1539:
	ldr	x9, [x9, _gDisplayLink@PAGEOFF]
Lloh1540:
	adrp	x10, l__unnamed_cfstring_.199@PAGE
Lloh1541:
	add	x10, x10, l__unnamed_cfstring_.199@PAGEOFF
Lloh1542:
	adrp	x11, l__unnamed_cfstring_.202@PAGE
Lloh1543:
	add	x11, x11, l__unnamed_cfstring_.202@PAGEOFF
	cmp	x9, #0
	csel	x9, x11, x10, eq
Lloh1544:
	adrp	x10, l__unnamed_cfstring_.196@PAGE
Lloh1545:
	add	x10, x10, l__unnamed_cfstring_.196@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
Lloh1546:
	adrp	x9, l__unnamed_cfstring_.205@PAGE
Lloh1547:
	add	x9, x9, l__unnamed_cfstring_.205@PAGEOFF
	str	x8, [sp, #1928]
	str	x9, [sp, #1496]
	adrp	x25, _gCustomHTML@PAGE
	ldr	x0, [x25, _gCustomHTML@PAGEOFF]
Lloh1548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1549:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
Lloh1550:
	adrp	x8, l__unnamed_cfstring_.208@PAGE
Lloh1551:
	add	x8, x8, l__unnamed_cfstring_.208@PAGEOFF
Lloh1552:
	adrp	x9, l__unnamed_cfstring_.211@PAGE
Lloh1553:
	add	x9, x9, l__unnamed_cfstring_.211@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	str	x8, [sp, #1936]
Lloh1554:
	adrp	x8, l__unnamed_cfstring_.214@PAGE
Lloh1555:
	add	x8, x8, l__unnamed_cfstring_.214@PAGEOFF
	str	x8, [sp, #1504]
	ldr	x26, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldr	x0, [x25, _gCustomHTML@PAGEOFF]
	mov	x25, x20
	mov	x1, x23
	bl	_objc_msgSend
	cmp	x0, #0
	cset	w2, ne
	mov	x0, x26
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
	str	x0, [sp, #1944]
Lloh1556:
	adrp	x8, l__unnamed_cfstring_.217@PAGE
Lloh1557:
	add	x8, x8, l__unnamed_cfstring_.217@PAGEOFF
	str	x8, [sp, #1512]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x21
	ldr	w2, [sp, #664]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1558:
	adrp	x8, l__unnamed_cfstring_.220@PAGE
Lloh1559:
	add	x8, x8, l__unnamed_cfstring_.220@PAGEOFF
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	str	x0, [sp, #1952]
	ldr	x9, [sp, #480]                  ; 8-byte Folded Reload
	str	x9, [sp, #1960]
Lloh1560:
	adrp	x9, l__unnamed_cfstring_.223@PAGE
Lloh1561:
	add	x9, x9, l__unnamed_cfstring_.223@PAGEOFF
	str	x8, [sp, #1520]
	str	x9, [sp, #1528]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x21
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	str	x0, [sp, #1968]
Lloh1562:
	adrp	x8, l__unnamed_cfstring_.226@PAGE
Lloh1563:
	add	x8, x8, l__unnamed_cfstring_.226@PAGEOFF
	str	x8, [sp, #1536]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldrb	w8, [x27, _gShown@PAGEOFF]
	eor	w9, w28, #0x1
	cmp	w8, #0
	csel	w2, w9, wzr, ne
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1564:
	adrp	x8, l__unnamed_cfstring_.229@PAGE
Lloh1565:
	add	x8, x8, l__unnamed_cfstring_.229@PAGEOFF
Lloh1566:
	adrp	x9, l__unnamed_cfstring_.232@PAGE
Lloh1567:
	add	x9, x9, l__unnamed_cfstring_.232@PAGEOFF
Lloh1568:
	adrp	x10, l__unnamed_cfstring_.235@PAGE
Lloh1569:
	add	x10, x10, l__unnamed_cfstring_.235@PAGEOFF
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	str	x0, [sp, #1976]
	str	x9, [sp, #1984]
	str	x8, [sp, #1544]
	str	x10, [sp, #1552]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	adrp	x8, _gCaptureObserverRegistered@PAGE
	ldrb	w2, [x8, _gCaptureObserverRegistered@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1570:
	adrp	x8, l__unnamed_cfstring_.238@PAGE
Lloh1571:
	add	x8, x8, l__unnamed_cfstring_.238@PAGEOFF
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
	str	x0, [sp, #1992]
	ldr	x9, [sp, #496]                  ; 8-byte Folded Reload
	str	x9, [sp, #2000]
Lloh1572:
	adrp	x9, l__unnamed_cfstring_.241@PAGE
Lloh1573:
	add	x9, x9, l__unnamed_cfstring_.241@PAGEOFF
	str	x8, [sp, #1560]
	str	x9, [sp, #1568]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x21
	ldr	w2, [sp, #720]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1574:
	adrp	x8, l__unnamed_cfstring_.244@PAGE
Lloh1575:
	add	x8, x8, l__unnamed_cfstring_.244@PAGEOFF
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
	str	x0, [sp, #2008]
	stp	x24, x19, [sp, #56]             ; 16-byte Folded Spill
	str	x24, [sp, #2016]
Lloh1576:
	adrp	x9, l__unnamed_cfstring_.247@PAGE
Lloh1577:
	add	x9, x9, l__unnamed_cfstring_.247@PAGEOFF
	str	x8, [sp, #1576]
	str	x9, [sp, #1584]
	str	x19, [sp, #2024]
Lloh1578:
	adrp	x8, l__unnamed_cfstring_.250@PAGE
Lloh1579:
	add	x8, x8, l__unnamed_cfstring_.250@PAGEOFF
	str	x8, [sp, #1592]
	bl	_sc_capture_method_norm
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	str	x0, [sp, #2032]
Lloh1580:
	adrp	x8, l__unnamed_cfstring_.253@PAGE
Lloh1581:
	add	x8, x8, l__unnamed_cfstring_.253@PAGEOFF
	str	x8, [sp, #1600]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	adrp	x8, _gCaptureReparented@PAGE
	ldrb	w2, [x8, _gCaptureReparented@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	str	x0, [sp, #2040]
Lloh1582:
	adrp	x8, l__unnamed_cfstring_.256@PAGE
Lloh1583:
	add	x8, x8, l__unnamed_cfstring_.256@PAGEOFF
	str	x8, [sp, #1608]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1584:
	adrp	x8, _gSecureField@PAGE
Lloh1585:
	ldr	x8, [x8, _gSecureField@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1586:
	adrp	x8, l__unnamed_cfstring_.259@PAGE
Lloh1587:
	add	x8, x8, l__unnamed_cfstring_.259@PAGEOFF
Lloh1588:
	adrp	x9, _gOwner@PAGE
Lloh1589:
	ldr	x9, [x9, _gOwner@PAGEOFF]
	cmp	x9, #0
	csel	x9, x20, x9, eq
Lloh1590:
	adrp	x10, l__unnamed_cfstring_.262@PAGE
Lloh1591:
	add	x10, x10, l__unnamed_cfstring_.262@PAGEOFF
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
	str	x0, [sp, #2048]
	str	x9, [sp, #2056]
	str	x8, [sp, #1616]
	str	x10, [sp, #1624]
	ldr	x8, [sp, #712]                  ; 8-byte Folded Reload
	cmp	x8, #0
	csel	x8, x20, x8, eq
	str	x8, [sp, #2064]
Lloh1592:
	adrp	x26, l__unnamed_cfstring_.265@PAGE
Lloh1593:
	add	x26, x26, l__unnamed_cfstring_.265@PAGEOFF
	str	x26, [sp, #1632]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh1595:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x1, x28
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
	str	x0, [sp, #2072]
Lloh1596:
	adrp	x8, l__unnamed_cfstring_.268@PAGE
Lloh1597:
	add	x8, x8, l__unnamed_cfstring_.268@PAGEOFF
	str	x8, [sp, #1640]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x28
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
	str	x0, [sp, #2080]
Lloh1598:
	adrp	x8, l__unnamed_cfstring_.271@PAGE
Lloh1599:
	add	x8, x8, l__unnamed_cfstring_.271@PAGEOFF
	str	x8, [sp, #1648]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	x1, x28
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
	str	x0, [sp, #2088]
Lloh1600:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh1601:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #1656]
	ldr	x19, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	bl	_sc_device_max_fps
	mov	x2, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
	str	x0, [sp, #2096]
Lloh1602:
	adrp	x8, l__unnamed_cfstring_.274@PAGE
Lloh1603:
	add	x8, x8, l__unnamed_cfstring_.274@PAGEOFF
	str	x8, [sp, #1664]
Lloh1604:
	adrp	x8, l__unnamed_cfstring_.277@PAGE
Lloh1605:
	add	x8, x8, l__unnamed_cfstring_.277@PAGEOFF
	str	x8, [sp, #1360]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1606:
	adrp	x8, _gPrefFpsMin@PAGE
Lloh1607:
	ldr	s0, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1608:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh1609:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	str	x0, [sp, #1400]
Lloh1610:
	adrp	x8, l__unnamed_cfstring_.282@PAGE
Lloh1611:
	add	x8, x8, l__unnamed_cfstring_.282@PAGEOFF
	str	x8, [sp, #1368]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1612:
	adrp	x8, _gPrefFpsMax@PAGE
Lloh1613:
	ldr	s0, [x8, _gPrefFpsMax@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
	str	x0, [sp, #1408]
Lloh1614:
	adrp	x8, l__unnamed_cfstring_.285@PAGE
Lloh1615:
	add	x8, x8, l__unnamed_cfstring_.285@PAGEOFF
	str	x8, [sp, #1376]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1616:
	adrp	x8, _gPrefFpsPreferred@PAGE
Lloh1617:
	ldr	s0, [x8, _gPrefFpsPreferred@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	str	x0, [sp, #1416]
Lloh1618:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh1619:
	add	x8, x8, l__unnamed_cfstring_.288@PAGEOFF
	str	x8, [sp, #1384]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	adrp	x8, _gPrefFpsApplied@PAGE
	ldrb	w2, [x8, _gPrefFpsApplied@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
	str	x0, [sp, #1424]
Lloh1620:
	adrp	x8, l__unnamed_cfstring_.291@PAGE
Lloh1621:
	add	x8, x8, l__unnamed_cfstring_.291@PAGEOFF
	str	x8, [sp, #1392]
Lloh1622:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1623:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh1625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Lloh1626:
	adrp	x2, _gPrefFpsSelector@PAGE
Lloh1627:
	add	x2, x2, _gPrefFpsSelector@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
	str	x0, [sp, #1432]
Lloh1628:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1629:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh1630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh1631:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Ltmp1013:
	add	x2, sp, #1400
	add	x3, sp, #1360
	str	x1, [sp, #720]                  ; 8-byte Folded Spill
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #664]                  ; 8-byte Folded Spill
Ltmp1014:
	ldr	w24, [sp, #320]                 ; 4-byte Folded Reload
; %bb.12:
	add	x19, sp, #1880
	ldr	x8, [sp, #664]                  ; 8-byte Folded Reload
	stur	x8, [x19, #224]
Lloh1632:
	adrp	x8, l__unnamed_cfstring_.294@PAGE
Lloh1633:
	add	x8, x8, l__unnamed_cfstring_.294@PAGEOFF
	str	x8, [sp, #1672]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1015:
	mov	x1, x28
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #656]                  ; 8-byte Folded Spill
Ltmp1016:
; %bb.13:
	ldr	x8, [sp, #656]                  ; 8-byte Folded Reload
	stur	x8, [x19, #232]
Lloh1634:
	adrp	x8, l__unnamed_cfstring_.101@PAGE
Lloh1635:
	add	x8, x8, l__unnamed_cfstring_.101@PAGEOFF
	str	x8, [sp, #1680]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1017:
	mov	x1, x21
	ldr	w2, [sp, #648]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #648]                  ; 8-byte Folded Spill
Ltmp1018:
; %bb.14:
	add	x19, sp, #1880
	ldr	x8, [sp, #648]                  ; 8-byte Folded Reload
	stur	x8, [x19, #240]
Lloh1636:
	adrp	x8, l__unnamed_cfstring_.297@PAGE
Lloh1637:
	add	x8, x8, l__unnamed_cfstring_.297@PAGEOFF
	str	x8, [sp, #1688]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1019:
	mov	x1, x21
	ldr	w2, [sp, #640]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #640]                  ; 8-byte Folded Spill
Ltmp1020:
; %bb.15:
	ldr	x8, [sp, #640]                  ; 8-byte Folded Reload
	stur	x8, [x19, #248]
Lloh1638:
	adrp	x8, l__unnamed_cfstring_.300@PAGE
Lloh1639:
	add	x8, x8, l__unnamed_cfstring_.300@PAGEOFF
	str	x8, [sp, #1696]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1021:
	mov	x1, x28
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #632]                  ; 8-byte Folded Spill
Ltmp1022:
; %bb.16:
	add	x20, sp, #1880
	ldr	x8, [sp, #632]                  ; 8-byte Folded Reload
	str	x8, [x20, #256]
Lloh1640:
	adrp	x19, l__unnamed_cfstring_.303@PAGE
Lloh1641:
	add	x19, x19, l__unnamed_cfstring_.303@PAGEOFF
	str	x19, [sp, #1704]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1023:
	mov	x1, x28
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #624]                  ; 8-byte Folded Spill
Ltmp1024:
; %bb.17:
	ldr	x8, [sp, #624]                  ; 8-byte Folded Reload
	str	x8, [x20, #264]
Lloh1642:
	adrp	x27, l__unnamed_cfstring_.306@PAGE
Lloh1643:
	add	x27, x27, l__unnamed_cfstring_.306@PAGEOFF
	str	x27, [sp, #1712]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1025:
	mov	x1, x21
	ldr	w2, [sp, #696]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #616]                  ; 8-byte Folded Spill
Ltmp1026:
; %bb.18:
	add	x23, sp, #1880
	ldr	x8, [sp, #616]                  ; 8-byte Folded Reload
	str	x8, [x23, #272]
Lloh1644:
	adrp	x20, l__unnamed_cfstring_.309@PAGE
Lloh1645:
	add	x20, x20, l__unnamed_cfstring_.309@PAGEOFF
	str	x20, [sp, #1720]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1027:
	mov	x1, x21
	ldr	w2, [sp, #688]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #608]                  ; 8-byte Folded Spill
Ltmp1028:
; %bb.19:
	ldr	x8, [sp, #608]                  ; 8-byte Folded Reload
	str	x8, [x23, #280]
Lloh1646:
	adrp	x8, l__unnamed_cfstring_.171@PAGE
Lloh1647:
	add	x8, x8, l__unnamed_cfstring_.171@PAGEOFF
	str	x8, [sp, #1728]
	str	x19, [sp, #1056]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1029:
	mov	x1, x28
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #600]                  ; 8-byte Folded Spill
Ltmp1030:
; %bb.20:
	ldr	x8, [sp, #600]                  ; 8-byte Folded Reload
	str	x8, [sp, #1208]
	str	x27, [sp, #1064]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1031:
	mov	x1, x21
	ldr	w2, [sp, #696]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #696]                  ; 8-byte Folded Spill
Ltmp1032:
; %bb.21:
	add	x19, sp, #1208
	ldr	x8, [sp, #696]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
	str	x20, [sp, #1072]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1033:
	mov	x1, x21
	ldr	w2, [sp, #688]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #688]                  ; 8-byte Folded Spill
Ltmp1034:
; %bb.22:
	ldr	x8, [sp, #688]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1648:
	adrp	x8, l__unnamed_cfstring_.312@PAGE
Lloh1649:
	add	x8, x8, l__unnamed_cfstring_.312@PAGEOFF
	str	x8, [sp, #1080]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1650:
	adrp	x8, _gBufStride@PAGE
Lloh1651:
	ldr	w2, [x8, _gBufStride@PAGEOFF]
Ltmp1035:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #592]                  ; 8-byte Folded Spill
Ltmp1036:
; %bb.23:
	add	x19, sp, #1208
	ldr	x8, [sp, #592]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1652:
	adrp	x8, l__unnamed_cfstring_.315@PAGE
Lloh1653:
	add	x8, x8, l__unnamed_cfstring_.315@PAGEOFF
Lloh1654:
	adrp	x9, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1655:
	add	x9, x9, l__unnamed_nsconstantintegernumber_@PAGEOFF
Lloh1656:
	adrp	x10, l__unnamed_cfstring_.319@PAGE
Lloh1657:
	add	x10, x10, l__unnamed_cfstring_.319@PAGEOFF
	str	x8, [sp, #1088]
	str	x10, [sp, #1096]
Lloh1658:
	adrp	x8, l__unnamed_cfstring_.325@PAGE
Lloh1659:
	add	x8, x8, l__unnamed_cfstring_.325@PAGEOFF
	ldr	w10, [sp, #584]                 ; 4-byte Folded Reload
	cmp	w10, #0
Lloh1660:
	adrp	x10, l__unnamed_cfstring_.322@PAGE
Lloh1661:
	add	x10, x10, l__unnamed_cfstring_.322@PAGEOFF
	csel	x8, x10, x8, ne
	str	x9, [sp, #1240]
	str	x8, [sp, #1248]
Lloh1662:
	adrp	x8, l__unnamed_cfstring_.328@PAGE
Lloh1663:
	add	x8, x8, l__unnamed_cfstring_.328@PAGEOFF
	str	x8, [sp, #1104]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	mov	w8, #5                          ; =0x5
	csinc	w2, w8, wzr, eq
Ltmp1037:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #584]                  ; 8-byte Folded Spill
Ltmp1038:
; %bb.24:
	ldr	x8, [sp, #584]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh1664:
	adrp	x8, l__unnamed_cfstring_.331@PAGE
Lloh1665:
	add	x8, x8, l__unnamed_cfstring_.331@PAGEOFF
	str	x8, [sp, #1112]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldr	x8, [sp, #576]                  ; 8-byte Folded Reload
	ucvtf	d0, x8
Ltmp1039:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #576]                  ; 8-byte Folded Spill
Ltmp1040:
; %bb.25:
	add	x19, sp, #1208
	ldr	x8, [sp, #576]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh1666:
	adrp	x8, l__unnamed_cfstring_.334@PAGE
Lloh1667:
	add	x8, x8, l__unnamed_cfstring_.334@PAGEOFF
	str	x8, [sp, #1120]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldr	x8, [sp, #568]                  ; 8-byte Folded Reload
	ucvtf	d0, x8
Ltmp1041:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #568]                  ; 8-byte Folded Spill
Ltmp1042:
; %bb.26:
	ldr	x8, [sp, #568]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh1668:
	adrp	x8, l__unnamed_cfstring_.337@PAGE
Lloh1669:
	add	x8, x8, l__unnamed_cfstring_.337@PAGEOFF
	str	x8, [sp, #1128]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1043:
	mov	x1, x28
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #560]                  ; 8-byte Folded Spill
Ltmp1044:
; %bb.27:
	add	x19, sp, #1208
	ldr	x8, [sp, #560]                  ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh1670:
	adrp	x8, l__unnamed_cfstring_.340@PAGE
Lloh1671:
	add	x8, x8, l__unnamed_cfstring_.340@PAGEOFF
	str	x8, [sp, #1136]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1045:
	mov	x1, x28
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #552]                  ; 8-byte Folded Spill
Ltmp1046:
; %bb.28:
	ldr	x8, [sp, #552]                  ; 8-byte Folded Reload
	stur	x8, [x19, #80]
Lloh1672:
	adrp	x8, l__unnamed_cfstring_.343@PAGE
Lloh1673:
	add	x8, x8, l__unnamed_cfstring_.343@PAGEOFF
	str	x8, [sp, #1144]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1047:
	mov	x1, x28
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #544]                  ; 8-byte Folded Spill
Ltmp1048:
; %bb.29:
	add	x19, sp, #1208
	ldr	x8, [sp, #544]                  ; 8-byte Folded Reload
	stur	x8, [x19, #88]
Lloh1674:
	adrp	x8, l__unnamed_cfstring_.346@PAGE
Lloh1675:
	add	x8, x8, l__unnamed_cfstring_.346@PAGEOFF
	str	x8, [sp, #1152]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1049:
	mov	x1, x28
	ldr	d0, [sp, #536]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #536]                  ; 8-byte Folded Spill
Ltmp1050:
; %bb.30:
	ldr	x8, [sp, #536]                  ; 8-byte Folded Reload
	stur	x8, [x19, #96]
Lloh1676:
	adrp	x8, l__unnamed_cfstring_.349@PAGE
Lloh1677:
	add	x8, x8, l__unnamed_cfstring_.349@PAGEOFF
	str	x8, [sp, #1160]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1051:
	mov	x1, x28
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #528]                  ; 8-byte Folded Spill
Ltmp1052:
; %bb.31:
	add	x19, sp, #1208
	ldr	x8, [sp, #528]                  ; 8-byte Folded Reload
	stur	x8, [x19, #104]
Lloh1678:
	adrp	x8, l__unnamed_cfstring_.352@PAGE
Lloh1679:
	add	x8, x8, l__unnamed_cfstring_.352@PAGEOFF
	str	x8, [sp, #1168]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1053:
	mov	x1, x28
	ldr	d0, [sp, #680]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #520]                  ; 8-byte Folded Spill
Ltmp1054:
; %bb.32:
	ldr	x8, [sp, #520]                  ; 8-byte Folded Reload
	stur	x8, [x19, #112]
	str	x26, [sp, #1176]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1055:
	mov	x1, x28
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #512]                  ; 8-byte Folded Spill
Ltmp1056:
; %bb.33:
	add	x19, sp, #1208
	ldr	x8, [sp, #512]                  ; 8-byte Folded Reload
	stur	x8, [x19, #120]
Lloh1680:
	adrp	x8, l__unnamed_cfstring_.268@PAGE
Lloh1681:
	add	x8, x8, l__unnamed_cfstring_.268@PAGEOFF
	str	x8, [sp, #1184]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1057:
	mov	x1, x28
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #504]                  ; 8-byte Folded Spill
Ltmp1058:
; %bb.34:
	ldr	x8, [sp, #504]                  ; 8-byte Folded Reload
	stur	x8, [x19, #128]
Lloh1682:
	adrp	x8, l__unnamed_cfstring_.271@PAGE
Lloh1683:
	add	x8, x8, l__unnamed_cfstring_.271@PAGEOFF
	str	x8, [sp, #1192]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1059:
	mov	x1, x28
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #488]                  ; 8-byte Folded Spill
Ltmp1060:
; %bb.35:
	add	x19, sp, #1208
	ldr	x8, [sp, #488]                  ; 8-byte Folded Reload
	stur	x8, [x19, #136]
Lloh1684:
	adrp	x8, l__unnamed_cfstring_.355@PAGE
Lloh1685:
	add	x8, x8, l__unnamed_cfstring_.355@PAGEOFF
	str	x8, [sp, #1200]
Lloh1686:
	adrp	x8, l__unnamed_cfstring_.358@PAGE
Lloh1687:
	add	x8, x8, l__unnamed_cfstring_.358@PAGEOFF
	str	x8, [sp, #1024]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1688:
	adrp	x8, _gFontCount@PAGE
Lloh1689:
	ldr	w2, [x8, _gFontCount@PAGEOFF]
Ltmp1061:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #472]                  ; 8-byte Folded Spill
Ltmp1062:
; %bb.36:
	ldr	x8, [sp, #472]                  ; 8-byte Folded Reload
	str	x8, [sp, #1040]
Lloh1690:
	adrp	x8, l__unnamed_cfstring_.361@PAGE
Lloh1691:
	add	x8, x8, l__unnamed_cfstring_.361@PAGEOFF
	str	x8, [sp, #1032]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1692:
	adrp	x8, _gLineCount@PAGE
Lloh1693:
	ldr	w2, [x8, _gLineCount@PAGEOFF]
Ltmp1063:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #464]                  ; 8-byte Folded Spill
Ltmp1064:
; %bb.37:
	add	x8, sp, #1040
	ldr	x9, [sp, #464]                  ; 8-byte Folded Reload
	stur	x9, [x8, #8]
Lloh1694:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1695:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1065:
	add	x2, sp, #1040
	add	x3, sp, #1024
	ldr	x1, [sp, #720]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #456]                  ; 8-byte Folded Spill
Ltmp1066:
; %bb.38:
	ldr	x8, [sp, #456]                  ; 8-byte Folded Reload
	stur	x8, [x19, #144]
Lloh1696:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1697:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1067:
	add	x2, sp, #1208
	add	x3, sp, #1056
	ldr	x1, [sp, #720]                  ; 8-byte Folded Reload
	mov	w4, #19                         ; =0x13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #448]                  ; 8-byte Folded Spill
Ltmp1068:
; %bb.39:
	add	x8, sp, #1880
	ldr	x9, [sp, #448]                  ; 8-byte Folded Reload
	str	x9, [x8, #288]
Lloh1698:
	adrp	x8, l__unnamed_cfstring_.364@PAGE
Lloh1699:
	add	x8, x8, l__unnamed_cfstring_.364@PAGEOFF
	str	x8, [sp, #1736]
Lloh1700:
	adrp	x8, l__unnamed_cfstring_.367@PAGE
Lloh1701:
	add	x8, x8, l__unnamed_cfstring_.367@PAGEOFF
	str	x8, [sp, #928]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1702:
	adrp	x8, _gViewW@PAGE
Lloh1703:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp1069:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]                  ; 8-byte Folded Spill
Ltmp1070:
; %bb.40:
	ldr	x8, [sp, #440]                  ; 8-byte Folded Reload
	str	x8, [sp, #976]
Lloh1704:
	adrp	x8, l__unnamed_cfstring_.370@PAGE
Lloh1705:
	add	x8, x8, l__unnamed_cfstring_.370@PAGEOFF
	str	x8, [sp, #936]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1706:
	adrp	x8, _gViewH@PAGE
Lloh1707:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp1071:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #432]                  ; 8-byte Folded Spill
Ltmp1072:
; %bb.41:
	add	x19, sp, #976
	ldr	x8, [sp, #432]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
Lloh1708:
	adrp	x8, l__unnamed_cfstring_.373@PAGE
Lloh1709:
	add	x8, x8, l__unnamed_cfstring_.373@PAGEOFF
	str	x8, [sp, #944]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1710:
	adrp	x8, _gDpr@PAGE
Lloh1711:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp1073:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]                  ; 8-byte Folded Spill
Ltmp1074:
; %bb.42:
	ldr	x8, [sp, #424]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1712:
	adrp	x8, l__unnamed_cfstring_.376@PAGE
Lloh1713:
	add	x8, x8, l__unnamed_cfstring_.376@PAGEOFF
	str	x8, [sp, #952]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1075:
	movi.2d	v0, #0000000000000000
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]                  ; 8-byte Folded Spill
Ltmp1076:
; %bb.43:
	add	x19, sp, #976
	ldr	x8, [sp, #416]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1714:
	adrp	x8, l__unnamed_cfstring_.379@PAGE
Lloh1715:
	add	x8, x8, l__unnamed_cfstring_.379@PAGEOFF
	str	x8, [sp, #960]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1077:
	movi.2d	v0, #0000000000000000
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]                  ; 8-byte Folded Spill
Ltmp1078:
; %bb.44:
	ldr	x8, [sp, #408]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh1716:
	adrp	x8, l__unnamed_cfstring_.382@PAGE
Lloh1717:
	add	x8, x8, l__unnamed_cfstring_.382@PAGEOFF
	str	x8, [sp, #968]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1718:
	adrp	x8, _gVH@PAGE
Lloh1719:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp1079:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]                  ; 8-byte Folded Spill
Ltmp1080:
; %bb.45:
	add	x8, sp, #976
	ldr	x9, [sp, #400]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh1720:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1721:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1081:
	add	x2, sp, #976
	add	x3, sp, #928
	ldr	x1, [sp, #720]                  ; 8-byte Folded Reload
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp1082:
; %bb.46:
	add	x8, sp, #1880
	ldp	x2, x9, [sp, #384]              ; 16-byte Folded Reload
	str	x9, [x8, #296]
Lloh1722:
	adrp	x8, l__unnamed_cfstring_.385@PAGE
Lloh1723:
	add	x8, x8, l__unnamed_cfstring_.385@PAGEOFF
	str	x8, [sp, #1744]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1724:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.387@PAGE
Lloh1725:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.387@PAGEOFF]
Ltmp1083:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp1084:
; %bb.47:
	add	x20, sp, #1880
	ldp	x2, x8, [sp, #376]              ; 16-byte Folded Reload
	str	x8, [x20, #304]
Lloh1726:
	adrp	x8, l__unnamed_cfstring_.390@PAGE
Lloh1727:
	add	x8, x8, l__unnamed_cfstring_.390@PAGEOFF
	str	x8, [sp, #1752]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1085:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp1086:
; %bb.48:
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	str	x8, [x20, #312]
Lloh1728:
	adrp	x8, l__unnamed_cfstring_.393@PAGE
Lloh1729:
	add	x8, x8, l__unnamed_cfstring_.393@PAGEOFF
	str	x8, [sp, #1760]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1087:
	mov	x1, x28
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp1088:
; %bb.49:
	add	x20, sp, #1880
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	str	x8, [x20, #320]
Lloh1730:
	adrp	x8, l__unnamed_cfstring_.396@PAGE
Lloh1731:
	add	x8, x8, l__unnamed_cfstring_.396@PAGEOFF
	str	x8, [sp, #1768]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1089:
	mov	x1, x28
	ldr	d0, [sp, #680]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #680]                  ; 8-byte Folded Spill
Ltmp1090:
; %bb.50:
	ldr	x8, [sp, #680]                  ; 8-byte Folded Reload
	str	x8, [x20, #328]
Lloh1732:
	adrp	x8, l__unnamed_cfstring_.399@PAGE
Lloh1733:
	add	x8, x8, l__unnamed_cfstring_.399@PAGEOFF
	str	x8, [sp, #1776]
Lloh1734:
	adrp	x20, l__unnamed_nsconstantintegernumber_.401@PAGE
Lloh1735:
	add	x20, x20, l__unnamed_nsconstantintegernumber_.401@PAGEOFF
	ldr	d0, [sp, #672]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	b.le	LBB34_52
; %bb.51:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldr	d1, [sp, #328]                  ; 8-byte Folded Reload
	fsub	d0, d1, d0
Lloh1736:
	adrp	x8, lCPI34_0@PAGE
Lloh1737:
	ldr	d1, [x8, lCPI34_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp1091:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1092:
	b	LBB34_53
LBB34_52:
	mov	x0, x20
LBB34_53:
Lloh1738:
	adrp	x8, l__unnamed_cfstring_.404@PAGE
Lloh1739:
	add	x8, x8, l__unnamed_cfstring_.404@PAGEOFF
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #2216]
	str	x20, [sp, #2224]
Lloh1740:
	adrp	x9, l__unnamed_cfstring_.407@PAGE
Lloh1741:
	add	x9, x9, l__unnamed_cfstring_.407@PAGEOFF
	str	x8, [sp, #1784]
	str	x9, [sp, #1792]
	ldr	x8, [sp, #240]                  ; 8-byte Folded Reload
	cmp	x8, #0
	csel	x8, x25, x8, eq
	str	x8, [sp, #2232]
Lloh1742:
	adrp	x8, l__unnamed_cfstring_.410@PAGE
Lloh1743:
	add	x8, x8, l__unnamed_cfstring_.410@PAGEOFF
	str	x8, [sp, #1800]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1093:
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp1094:
; %bb.54:
	add	x20, sp, #1880
	ldr	x8, [sp, #360]                  ; 8-byte Folded Reload
	str	x8, [x20, #360]
Lloh1744:
	adrp	x8, l__unnamed_cfstring_.413@PAGE
Lloh1745:
	add	x8, x8, l__unnamed_cfstring_.413@PAGEOFF
	str	x8, [sp, #1808]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1095:
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp1096:
; %bb.55:
	ldr	x8, [sp, #352]                  ; 8-byte Folded Reload
	str	x8, [x20, #368]
Lloh1746:
	adrp	x8, l__unnamed_cfstring_.416@PAGE
Lloh1747:
	add	x8, x8, l__unnamed_cfstring_.416@PAGEOFF
	str	x8, [sp, #1816]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1097:
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp1098:
; %bb.56:
	add	x19, sp, #1880
	ldp	x2, x8, [sp, #336]              ; 16-byte Folded Reload
	str	x8, [x19, #376]
Lloh1748:
	adrp	x8, l__unnamed_cfstring_.419@PAGE
Lloh1749:
	add	x8, x8, l__unnamed_cfstring_.419@PAGEOFF
Lloh1750:
	adrp	x9, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh1751:
	add	x9, x9, l__unnamed_nsconstantdoublenumber_@PAGEOFF
Lloh1752:
	adrp	x10, l__unnamed_cfstring_.422@PAGE
Lloh1753:
	add	x10, x10, l__unnamed_cfstring_.422@PAGEOFF
	str	x8, [sp, #1824]
	str	x10, [sp, #1832]
Lloh1754:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.424@PAGE
Lloh1755:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.424@PAGEOFF
	str	x9, [sp, #2264]
	str	x8, [sp, #2272]
Lloh1756:
	adrp	x8, l__unnamed_cfstring_.427@PAGE
Lloh1757:
	add	x8, x8, l__unnamed_cfstring_.427@PAGEOFF
	str	x8, [sp, #1840]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1758:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.429@PAGE
Lloh1759:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.429@PAGEOFF]
Ltmp1099:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Ltmp1100:
; %bb.57:
	ldr	x8, [sp, #336]                  ; 8-byte Folded Reload
	str	x8, [x19, #400]
Lloh1760:
	adrp	x8, l__unnamed_cfstring_.432@PAGE
Lloh1761:
	add	x8, x8, l__unnamed_cfstring_.432@PAGEOFF
	str	x8, [sp, #1848]
	ldr	d0, [sp, #704]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	b.le	LBB34_59
; %bb.58:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldr	d1, [sp, #328]                  ; 8-byte Folded Reload
	fsub	d0, d1, d0
Lloh1762:
	adrp	x8, lCPI34_0@PAGE
Lloh1763:
	ldr	d1, [x8, lCPI34_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp1101:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1102:
	b	LBB34_60
LBB34_59:
Lloh1764:
	adrp	x0, l__unnamed_nsconstantintegernumber_.401@PAGE
Lloh1765:
	add	x0, x0, l__unnamed_nsconstantintegernumber_.401@PAGEOFF
LBB34_60:
Lloh1766:
	adrp	x8, l__unnamed_cfstring_.435@PAGE
Lloh1767:
	add	x8, x8, l__unnamed_cfstring_.435@PAGEOFF
Lloh1768:
	adrp	x9, _gLastError@PAGE
Lloh1769:
	ldr	x9, [x9, _gLastError@PAGEOFF]
	cmp	x9, #0
	csel	x9, x25, x9, eq
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #2288]
	str	x9, [sp, #2296]
Lloh1770:
	adrp	x9, l__unnamed_cfstring_.438@PAGE
Lloh1771:
	add	x9, x9, l__unnamed_cfstring_.438@PAGEOFF
	str	x8, [sp, #1856]
	str	x9, [sp, #1864]
Lloh1772:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh1773:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #752]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1103:
	mov	x1, x21
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
Ltmp1104:
; %bb.61:
Lloh1774:
	adrp	x8, l__unnamed_cfstring_.148@PAGE
Lloh1775:
	add	x8, x8, l__unnamed_cfstring_.148@PAGEOFF
	ldr	x9, [sp, #328]                  ; 8-byte Folded Reload
	str	x9, [sp, #840]
	str	x8, [sp, #760]
Lloh1776:
	adrp	x8, _gRotationSource@PAGE
Lloh1777:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB34_63
; %bb.62:
Lloh1778:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh1779:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB34_64
LBB34_63:
Lloh1780:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh1781:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
LBB34_64:
	str	x8, [sp, #848]
Lloh1782:
	adrp	x8, l__unnamed_cfstring_.127@PAGE
Lloh1783:
	add	x8, x8, l__unnamed_cfstring_.127@PAGEOFF
	str	x8, [sp, #768]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1784:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh1785:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp1105:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
Ltmp1106:
; %bb.65:
	add	x19, sp, #840
	ldr	x8, [sp, #320]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1786:
	adrp	x8, l__unnamed_cfstring_.133@PAGE
Lloh1787:
	add	x8, x8, l__unnamed_cfstring_.133@PAGEOFF
	str	x8, [sp, #776]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1788:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh1789:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp1107:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp1108:
; %bb.66:
	ldr	x8, [sp, #312]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1790:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh1791:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #784]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1792:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh1793:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp1109:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
Ltmp1110:
; %bb.67:
	add	x19, sp, #840
	ldr	x8, [sp, #304]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh1794:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh1795:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #792]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1796:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh1797:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp1111:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
Ltmp1112:
; %bb.68:
	ldr	x8, [sp, #296]                  ; 8-byte Folded Reload
	stur	x8, [x19, #40]
Lloh1798:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh1799:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #800]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1800:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh1801:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp1113:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
Ltmp1114:
; %bb.69:
	add	x19, sp, #840
	ldr	x8, [sp, #288]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh1802:
	adrp	x8, l__unnamed_cfstring_.151@PAGE
Lloh1803:
	add	x8, x8, l__unnamed_cfstring_.151@PAGEOFF
	str	x8, [sp, #808]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldr	d0, [sp, #736]
Ltmp1115:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
Ltmp1116:
; %bb.70:
	ldr	x8, [sp, #280]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh1804:
	adrp	x8, l__unnamed_cfstring_.156@PAGE
Lloh1805:
	add	x8, x8, l__unnamed_cfstring_.156@PAGEOFF
	str	x8, [sp, #816]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldr	d0, [sp, #728]
Ltmp1117:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
Ltmp1118:
; %bb.71:
	add	x19, sp, #840
	ldr	x8, [sp, #272]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh1806:
	adrp	x8, l__unnamed_cfstring_.159@PAGE
Lloh1807:
	add	x8, x8, l__unnamed_cfstring_.159@PAGEOFF
	str	x8, [sp, #824]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1119:
	mov	x1, x21
	ldr	w2, [sp, #264]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
Ltmp1120:
; %bb.72:
	ldr	x8, [sp, #264]                  ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh1808:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh1809:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
	str	x8, [sp, #832]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1121:
	mov	x1, x21
	ldr	w2, [sp, #256]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
Ltmp1122:
; %bb.73:
	add	x8, sp, #840
	ldr	x9, [sp, #256]                  ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh1810:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1811:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1123:
	add	x2, sp, #840
	add	x3, sp, #752
	ldr	x1, [sp, #720]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
Ltmp1124:
; %bb.74:
Lloh1812:
	adrp	x8, l__unnamed_cfstring_.441@PAGE
Lloh1813:
	add	x8, x8, l__unnamed_cfstring_.441@PAGEOFF
	ldr	x9, [sp, #248]                  ; 8-byte Folded Reload
	str	x9, [sp, #2304]
	str	x8, [sp, #1872]
	adrp	x25, _gWin@PAGE
	ldr	x0, [x25, _gWin@PAGEOFF]
Lloh1814:
	adrp	x23, ___NSDictionary0__struct@GOTPAGE
Lloh1815:
	ldr	x23, [x23, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB34_108
; %bb.75:
Lloh1816:
	adrp	x8, _gRoot@PAGE
Lloh1817:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	ldr	d0, [sp, #704]                  ; 8-byte Folded Reload
	cbz	x8, LBB34_109
; %bb.76:
Ltmp1125:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp1126:
; %bb.77:
	ldr	x0, [x25, _gWin@PAGEOFF]
	str	xzr, [sp, #744]
Ltmp1128:
	add	x1, sp, #744
	bl	_sc_probe_remote_hit_test
Ltmp1129:
; %bb.78:
	mov	x24, x0
	ldr	x0, [sp, #744]
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_retain
	ldr	x19, [x25, _gWin@PAGEOFF]
	adrp	x20, _gBounds.0@PAGE
	ldr	d0, [x20, _gBounds.0@PAGEOFF]
	adrp	x23, _gBounds.1@PAGE
	ldr	d1, [x23, _gBounds.1@PAGEOFF]
	adrp	x27, _gBounds.2@PAGE
	ldr	d2, [x27, _gBounds.2@PAGEOFF]
	adrp	x26, _gBounds.3@PAGE
	ldr	d3, [x26, _gBounds.3@PAGEOFF]
Ltmp1131:
	bl	_CGRectGetMidX
Ltmp1132:
; %bb.79:
	mov.16b	v8, v0
	ldr	d0, [x20, _gBounds.0@PAGEOFF]
	ldr	d1, [x23, _gBounds.1@PAGEOFF]
	ldr	d2, [x27, _gBounds.2@PAGEOFF]
	ldr	d3, [x26, _gBounds.3@PAGEOFF]
Ltmp1133:
	bl	_CGRectGetMidY
Ltmp1134:
; %bb.80:
	mov.16b	v1, v0
Lloh1818:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.932@PAGE
Lloh1819:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.932@PAGEOFF]
Ltmp1135:
	mov	x0, x19
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1136:
; %bb.81:
	cmp	x0, #0
	cset	w19, eq
Ltmp1138:
	bl	_objc_release
Ltmp1139:
LBB34_82:
Lloh1820:
	adrp	x8, l__unnamed_cfstring_.1110@PAGE
Lloh1821:
	add	x8, x8, l__unnamed_cfstring_.1110@PAGEOFF
	str	x8, [sp, #2320]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x20, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB34_84
; %bb.83:
Lloh1822:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1823:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp1140:
	bl	_objc_msgSend
Ltmp1141:
LBB34_84:
Lloh1824:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh1825:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp1142:
	str	x0, [sp]
Lloh1826:
	adrp	x2, l__unnamed_cfstring_.1113@PAGE
Lloh1827:
	add	x2, x2, l__unnamed_cfstring_.1113@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp1143:
; %bb.85:
Lloh1828:
	adrp	x8, l__unnamed_cfstring_.1116@PAGE
Lloh1829:
	add	x8, x8, l__unnamed_cfstring_.1116@PAGEOFF
Lloh1830:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh1831:
	adrp	x9, l__unnamed_cfstring_.1119@PAGE
Lloh1832:
	add	x9, x9, l__unnamed_cfstring_.1119@PAGEOFF
Lloh1833:
	adrp	x10, l__unnamed_cfstring_.856@PAGE
Lloh1834:
	add	x10, x10, l__unnamed_cfstring_.856@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh1835:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh1836:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #24]                  ; 8-byte Folded Reload
	str	x10, [sp, #2432]
	str	x9, [sp, #2440]
Lloh1837:
	adrp	x9, l__unnamed_cfstring_.1122@PAGE
Lloh1838:
	add	x9, x9, l__unnamed_cfstring_.1122@PAGEOFF
	str	x8, [sp, #2328]
	str	x9, [sp, #2336]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1144:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp1145:
; %bb.86:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	str	x8, [sp, #2448]
Lloh1839:
	adrp	x8, l__unnamed_cfstring_.1125@PAGE
Lloh1840:
	add	x8, x8, l__unnamed_cfstring_.1125@PAGEOFF
	str	x8, [sp, #2344]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp1146:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1147:
; %bb.87:
	mov	x26, x0
	str	x0, [sp, #2456]
Lloh1841:
	adrp	x8, l__unnamed_cfstring_.1128@PAGE
Lloh1842:
	add	x8, x8, l__unnamed_cfstring_.1128@PAGEOFF
	str	x8, [sp, #2352]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1148:
	mov	x1, x21
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1149:
; %bb.88:
	mov	x24, x0
	str	x0, [sp, #2464]
Lloh1843:
	adrp	x8, l__unnamed_cfstring_.1131@PAGE
Lloh1844:
	add	x8, x8, l__unnamed_cfstring_.1131@PAGEOFF
	str	x8, [sp, #2360]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Ltmp1150:
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1151:
; %bb.89:
	mov	x19, x0
Lloh1845:
	adrp	x8, l__unnamed_cfstring_.1134@PAGE
Lloh1846:
	add	x8, x8, l__unnamed_cfstring_.1134@PAGEOFF
Lloh1847:
	adrp	x9, l__unnamed_cfstring_.925@PAGE
Lloh1848:
	add	x9, x9, l__unnamed_cfstring_.925@PAGEOFF
	ldr	x10, [sp, #8]                   ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh1849:
	adrp	x10, l__unnamed_cfstring_.1137@PAGE
Lloh1850:
	add	x10, x10, l__unnamed_cfstring_.1137@PAGEOFF
	str	x0, [sp, #2472]
	str	x9, [sp, #2480]
	str	x8, [sp, #2368]
	str	x10, [sp, #2376]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp1152:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1153:
; %bb.90:
	mov	x21, x0
Lloh1851:
	adrp	x8, l__unnamed_cfstring_.1140@PAGE
Lloh1852:
	add	x8, x8, l__unnamed_cfstring_.1140@PAGEOFF
	str	x0, [sp, #2488]
	str	x8, [sp, #2384]
	ldr	x20, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	ldr	x0, [x25, _gWin@PAGEOFF]
Lloh1853:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1142@PAGE
Lloh1854:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1142@PAGEOFF]
Ltmp1154:
	bl	_objc_msgSend
Ltmp1155:
; %bb.91:
	mov	x2, x0
Lloh1855:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1144@PAGE
Lloh1856:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1144@PAGEOFF]
Ltmp1156:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1157:
; %bb.92:
	mov	x25, x0
Lloh1857:
	adrp	x8, l__unnamed_cfstring_.1147@PAGE
Lloh1858:
	add	x8, x8, l__unnamed_cfstring_.1147@PAGEOFF
Lloh1859:
	adrp	x9, l__unnamed_cfstring_.1150@PAGE
Lloh1860:
	add	x9, x9, l__unnamed_cfstring_.1150@PAGEOFF
Lloh1861:
	adrp	x10, l__unnamed_cfstring_.1153@PAGE
Lloh1862:
	add	x10, x10, l__unnamed_cfstring_.1153@PAGEOFF
	str	x0, [sp, #2496]
	str	x9, [sp, #2504]
	str	x8, [sp, #2392]
	str	x10, [sp, #2400]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1863:
	adrp	x8, _gLayerRemote@PAGE
Lloh1864:
	ldr	x8, [x8, _gLayerRemote@PAGEOFF]
Ltmp1158:
	str	x8, [sp]
Lloh1865:
	adrp	x2, l__unnamed_cfstring_.1113@PAGE
Lloh1866:
	add	x2, x2, l__unnamed_cfstring_.1113@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1159:
; %bb.93:
	mov	x27, x0
	str	x0, [sp, #2512]
Lloh1867:
	adrp	x8, l__unnamed_cfstring_.171@PAGE
Lloh1868:
	add	x8, x8, l__unnamed_cfstring_.171@PAGEOFF
	str	x8, [sp, #2520]
Lloh1869:
	adrp	x8, l__unnamed_cfstring_.1156@PAGE
Lloh1870:
	add	x8, x8, l__unnamed_cfstring_.1156@PAGEOFF
Lloh1871:
	adrp	x9, l__unnamed_cfstring_.168@PAGE
Lloh1872:
	add	x9, x9, l__unnamed_cfstring_.168@PAGEOFF
	str	x9, [sp, #2408]
	str	x8, [sp, #2416]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1873:
	adrp	x8, _gBounds.2@PAGE
Lloh1874:
	ldr	d0, [x8, _gBounds.2@PAGEOFF]
Ltmp1160:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1161:
; %bb.94:
	mov	x20, x0
	str	x0, [sp, #2528]
Lloh1875:
	adrp	x8, l__unnamed_cfstring_.1159@PAGE
Lloh1876:
	add	x8, x8, l__unnamed_cfstring_.1159@PAGEOFF
	str	x8, [sp, #2424]
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
Lloh1877:
	adrp	x8, _gBounds.3@PAGE
Lloh1878:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp1162:
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1163:
; %bb.95:
	mov	x28, x0
	str	x0, [sp, #2536]
Lloh1879:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1880:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1164:
	add	x2, sp, #2432
	add	x3, sp, #2320
	ldr	x1, [sp, #720]                  ; 8-byte Folded Reload
	mov	w4, #14                         ; =0xe
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1165:
; %bb.96:
Ltmp1167:
	mov	x23, x0
	mov	x0, x28
	bl	_objc_release
Ltmp1168:
; %bb.97:
Ltmp1169:
	mov	x0, x20
	bl	_objc_release
Ltmp1170:
; %bb.98:
Ltmp1171:
	mov	x0, x27
	bl	_objc_release
Ltmp1172:
; %bb.99:
Ltmp1173:
	mov	x0, x25
	bl	_objc_release
Ltmp1174:
; %bb.100:
Ltmp1175:
	mov	x0, x21
	bl	_objc_release
Ltmp1176:
; %bb.101:
Ltmp1177:
	mov	x0, x19
	bl	_objc_release
Ltmp1178:
; %bb.102:
Ltmp1179:
	mov	x0, x24
	bl	_objc_release
Ltmp1180:
; %bb.103:
Ltmp1181:
	mov	x0, x26
	bl	_objc_release
Ltmp1182:
; %bb.104:
Ltmp1183:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1184:
; %bb.105:
Ltmp1185:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1186:
; %bb.106:
Ltmp1187:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1188:
; %bb.107:
Ltmp1189:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1190:
LBB34_108:
	ldr	d0, [sp, #704]                  ; 8-byte Folded Reload
LBB34_109:
	fcmp	d0, #0.0
	cset	w20, gt
	str	x23, [sp, #2312]
Lloh1881:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1882:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp1191:
	add	x2, sp, #1880
	add	x3, sp, #1440
	ldr	x1, [sp, #720]                  ; 8-byte Folded Reload
	mov	w4, #55                         ; =0x37
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1192:
; %bb.110:
Ltmp1193:
	mov	x19, x0
	mov	x0, x23
	bl	_objc_release
Ltmp1194:
; %bb.111:
Ltmp1195:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1196:
; %bb.112:
Ltmp1197:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1198:
; %bb.113:
Ltmp1199:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1200:
; %bb.114:
Ltmp1201:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1202:
; %bb.115:
Ltmp1203:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1204:
; %bb.116:
Ltmp1205:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1206:
; %bb.117:
Ltmp1207:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1208:
; %bb.118:
Ltmp1209:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1210:
; %bb.119:
Ltmp1211:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1212:
; %bb.120:
Ltmp1213:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1214:
; %bb.121:
Ltmp1215:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1216:
; %bb.122:
	cbz	w20, LBB34_124
; %bb.123:
Ltmp1217:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1218:
LBB34_124:
	ldr	d0, [sp, #672]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	cset	w20, gt
Ltmp1219:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1220:
; %bb.125:
Ltmp1221:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1222:
; %bb.126:
Ltmp1223:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1224:
; %bb.127:
Ltmp1225:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1226:
; %bb.128:
	cbz	w20, LBB34_130
; %bb.129:
Ltmp1227:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1228:
LBB34_130:
Ltmp1229:
	ldr	x0, [sp, #680]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1230:
; %bb.131:
Ltmp1231:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1232:
; %bb.132:
Ltmp1233:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1234:
; %bb.133:
Ltmp1235:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1236:
; %bb.134:
Ltmp1237:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1238:
; %bb.135:
Ltmp1239:
	ldr	x0, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1240:
; %bb.136:
Ltmp1241:
	ldr	x0, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1242:
; %bb.137:
Ltmp1243:
	ldr	x0, [sp, #416]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1244:
; %bb.138:
Ltmp1245:
	ldr	x0, [sp, #424]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1246:
; %bb.139:
Ltmp1247:
	ldr	x0, [sp, #432]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1248:
; %bb.140:
Ltmp1249:
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1250:
; %bb.141:
Ltmp1251:
	ldr	x0, [sp, #448]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1252:
; %bb.142:
Ltmp1253:
	ldr	x0, [sp, #456]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1254:
; %bb.143:
Ltmp1255:
	ldr	x0, [sp, #464]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1256:
; %bb.144:
Ltmp1257:
	ldr	x0, [sp, #472]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1258:
; %bb.145:
Ltmp1259:
	ldr	x0, [sp, #488]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1260:
; %bb.146:
Ltmp1261:
	ldr	x0, [sp, #504]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1262:
; %bb.147:
Ltmp1263:
	ldr	x0, [sp, #512]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1264:
; %bb.148:
Ltmp1265:
	ldr	x0, [sp, #520]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1266:
; %bb.149:
Ltmp1267:
	ldr	x0, [sp, #528]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1268:
; %bb.150:
Ltmp1269:
	ldr	x0, [sp, #536]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1270:
; %bb.151:
Ltmp1271:
	ldr	x0, [sp, #544]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1272:
; %bb.152:
Ltmp1273:
	ldr	x0, [sp, #552]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1274:
; %bb.153:
Ltmp1275:
	ldr	x0, [sp, #560]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1276:
; %bb.154:
Ltmp1277:
	ldr	x0, [sp, #568]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1278:
; %bb.155:
Ltmp1279:
	ldr	x0, [sp, #576]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1280:
; %bb.156:
Ltmp1281:
	ldr	x0, [sp, #584]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1282:
; %bb.157:
Ltmp1283:
	ldr	x0, [sp, #592]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1284:
; %bb.158:
Ltmp1285:
	ldr	x0, [sp, #688]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1286:
; %bb.159:
Ltmp1287:
	ldr	x0, [sp, #696]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1288:
; %bb.160:
Ltmp1289:
	ldr	x0, [sp, #600]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1290:
; %bb.161:
Ltmp1291:
	ldr	x0, [sp, #608]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1292:
; %bb.162:
Ltmp1293:
	ldr	x0, [sp, #616]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1294:
; %bb.163:
Ltmp1295:
	ldr	x0, [sp, #624]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1296:
; %bb.164:
Ltmp1297:
	ldr	x0, [sp, #632]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1298:
; %bb.165:
Ltmp1299:
	ldr	x0, [sp, #640]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1300:
; %bb.166:
Ltmp1301:
	ldr	x0, [sp, #648]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1302:
; %bb.167:
Ltmp1303:
	ldr	x0, [sp, #656]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1304:
; %bb.168:
Ltmp1305:
	ldr	x0, [sp, #664]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1306:
; %bb.169:
Ltmp1307:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1308:
; %bb.170:
Ltmp1309:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1310:
; %bb.171:
Ltmp1311:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1312:
; %bb.172:
Ltmp1313:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1314:
; %bb.173:
Ltmp1315:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1316:
; %bb.174:
Ltmp1317:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1318:
; %bb.175:
Ltmp1319:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1320:
; %bb.176:
Ltmp1321:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1322:
; %bb.177:
Ltmp1323:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1324:
; %bb.178:
Ltmp1325:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1326:
; %bb.179:
Ltmp1327:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1328:
; %bb.180:
Ltmp1329:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1330:
; %bb.181:
Ltmp1331:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1332:
; %bb.182:
Ltmp1333:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1334:
; %bb.183:
Ltmp1335:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1336:
; %bb.184:
Ltmp1337:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1338:
; %bb.185:
Ltmp1339:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1340:
; %bb.186:
Ltmp1341:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1342:
; %bb.187:
Ltmp1343:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1344:
; %bb.188:
Ltmp1345:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1346:
; %bb.189:
Ltmp1347:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1348:
; %bb.190:
Ltmp1349:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1350:
; %bb.191:
Ltmp1351:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1352:
; %bb.192:
Ltmp1353:
	ldr	x0, [sp, #496]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1354:
; %bb.193:
Ltmp1355:
	ldr	x0, [sp, #480]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1356:
; %bb.194:
Ltmp1357:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1358:
; %bb.195:
Ltmp1359:
	ldr	x0, [sp, #712]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1360:
; %bb.196:
	ldur	x8, [x29, #-160]
Lloh1883:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1884:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1885:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB34_198
; %bb.197:
	mov	x0, x19
	add	sp, sp, #2560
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
	tbz	x16, #62, Ltmp1618
	brk	#0xc471
Ltmp1618:
	b	_objc_autoreleaseReturnValue
LBB34_198:
	bl	___stack_chk_fail
LBB34_199:
Ltmp1130:
	b	LBB34_204
LBB34_200:
Ltmp1127:
	b	LBB34_204
LBB34_201:
Ltmp1137:
	cmp	w1, #1
	b.ne	LBB34_204
; %bb.202:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #1                         ; =0x1
	b	LBB34_82
LBB34_203:
Ltmp1166:
LBB34_204:
	cmp	w1, #1
	b.ne	LBB34_207
; %bb.205:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh1886:
	adrp	x23, ___NSDictionary0__struct@GOTPAGE
Lloh1887:
	ldr	x23, [x23, ___NSDictionary0__struct@GOTPAGEOFF]
	b	LBB34_108
LBB34_206:
Ltmp1361:
LBB34_207:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1445, Lloh1446, Lloh1447
	.loh AdrpAdd	Lloh1448, Lloh1449
	.loh AdrpAdd	Lloh1450, Lloh1451
	.loh AdrpLdr	Lloh1452, Lloh1453
	.loh AdrpLdr	Lloh1454, Lloh1455
	.loh AdrpAdd	Lloh1514, Lloh1515
	.loh AdrpAdd	Lloh1512, Lloh1513
	.loh AdrpLdr	Lloh1510, Lloh1511
	.loh AdrpAdd	Lloh1508, Lloh1509
	.loh AdrpLdr	Lloh1506, Lloh1507
	.loh AdrpAdd	Lloh1504, Lloh1505
	.loh AdrpLdr	Lloh1502, Lloh1503
	.loh AdrpLdr	Lloh1500, Lloh1501
	.loh AdrpLdr	Lloh1498, Lloh1499
	.loh AdrpLdr	Lloh1496, Lloh1497
	.loh AdrpAdrp	Lloh1494, Lloh1496
	.loh AdrpLdr	Lloh1494, Lloh1495
	.loh AdrpAdrp	Lloh1491, Lloh1493
	.loh AdrpLdr	Lloh1491, Lloh1492
	.loh AdrpAdrp	Lloh1489, Lloh1491
	.loh AdrpLdr	Lloh1489, Lloh1490
	.loh AdrpAdrp	Lloh1487, Lloh1489
	.loh AdrpLdr	Lloh1487, Lloh1488
	.loh AdrpAdrp	Lloh1485, Lloh1486
	.loh AdrpAdrp	Lloh1483, Lloh1484
	.loh AdrpAdrp	Lloh1482, Lloh1483
	.loh AdrpLdr	Lloh1480, Lloh1481
	.loh AdrpLdr	Lloh1478, Lloh1479
	.loh AdrpAdrp	Lloh1476, Lloh1478
	.loh AdrpLdr	Lloh1476, Lloh1477
	.loh AdrpAdrp	Lloh1474, Lloh1476
	.loh AdrpLdr	Lloh1474, Lloh1475
	.loh AdrpAdrp	Lloh1472, Lloh1474
	.loh AdrpLdr	Lloh1472, Lloh1473
	.loh AdrpLdr	Lloh1470, Lloh1471
	.loh AdrpAdrp	Lloh1468, Lloh1470
	.loh AdrpLdr	Lloh1468, Lloh1469
	.loh AdrpLdr	Lloh1466, Lloh1467
	.loh AdrpLdr	Lloh1464, Lloh1465
	.loh AdrpAdrp	Lloh1462, Lloh1464
	.loh AdrpLdr	Lloh1462, Lloh1463
	.loh AdrpAdrp	Lloh1460, Lloh1462
	.loh AdrpLdr	Lloh1460, Lloh1461
	.loh AdrpAdrp	Lloh1458, Lloh1460
	.loh AdrpLdr	Lloh1458, Lloh1459
	.loh AdrpAdrp	Lloh1456, Lloh1458
	.loh AdrpLdr	Lloh1456, Lloh1457
	.loh AdrpAdd	Lloh1516, Lloh1517
	.loh AdrpLdr	Lloh1630, Lloh1631
	.loh AdrpAdrp	Lloh1628, Lloh1630
	.loh AdrpLdr	Lloh1628, Lloh1629
	.loh AdrpAdd	Lloh1626, Lloh1627
	.loh AdrpLdr	Lloh1624, Lloh1625
	.loh AdrpAdrp	Lloh1622, Lloh1624
	.loh AdrpLdr	Lloh1622, Lloh1623
	.loh AdrpAdd	Lloh1620, Lloh1621
	.loh AdrpAdd	Lloh1618, Lloh1619
	.loh AdrpLdr	Lloh1616, Lloh1617
	.loh AdrpAdd	Lloh1614, Lloh1615
	.loh AdrpLdr	Lloh1612, Lloh1613
	.loh AdrpAdd	Lloh1610, Lloh1611
	.loh AdrpLdr	Lloh1608, Lloh1609
	.loh AdrpAdrp	Lloh1606, Lloh1608
	.loh AdrpLdr	Lloh1606, Lloh1607
	.loh AdrpAdd	Lloh1604, Lloh1605
	.loh AdrpAdd	Lloh1602, Lloh1603
	.loh AdrpAdd	Lloh1600, Lloh1601
	.loh AdrpAdd	Lloh1598, Lloh1599
	.loh AdrpAdd	Lloh1596, Lloh1597
	.loh AdrpLdr	Lloh1594, Lloh1595
	.loh AdrpAdd	Lloh1592, Lloh1593
	.loh AdrpAdd	Lloh1590, Lloh1591
	.loh AdrpLdr	Lloh1588, Lloh1589
	.loh AdrpAdd	Lloh1586, Lloh1587
	.loh AdrpLdr	Lloh1584, Lloh1585
	.loh AdrpAdd	Lloh1582, Lloh1583
	.loh AdrpAdd	Lloh1580, Lloh1581
	.loh AdrpAdd	Lloh1578, Lloh1579
	.loh AdrpAdd	Lloh1576, Lloh1577
	.loh AdrpAdd	Lloh1574, Lloh1575
	.loh AdrpAdd	Lloh1572, Lloh1573
	.loh AdrpAdd	Lloh1570, Lloh1571
	.loh AdrpAdd	Lloh1568, Lloh1569
	.loh AdrpAdd	Lloh1566, Lloh1567
	.loh AdrpAdd	Lloh1564, Lloh1565
	.loh AdrpAdd	Lloh1562, Lloh1563
	.loh AdrpAdd	Lloh1560, Lloh1561
	.loh AdrpAdd	Lloh1558, Lloh1559
	.loh AdrpAdd	Lloh1556, Lloh1557
	.loh AdrpAdd	Lloh1554, Lloh1555
	.loh AdrpAdd	Lloh1552, Lloh1553
	.loh AdrpAdd	Lloh1550, Lloh1551
	.loh AdrpLdr	Lloh1548, Lloh1549
	.loh AdrpAdd	Lloh1546, Lloh1547
	.loh AdrpAdd	Lloh1544, Lloh1545
	.loh AdrpAdd	Lloh1542, Lloh1543
	.loh AdrpAdd	Lloh1540, Lloh1541
	.loh AdrpLdr	Lloh1538, Lloh1539
	.loh AdrpAdd	Lloh1536, Lloh1537
	.loh AdrpAdd	Lloh1534, Lloh1535
	.loh AdrpAdd	Lloh1532, Lloh1533
	.loh AdrpAdd	Lloh1530, Lloh1531
	.loh AdrpAdd	Lloh1528, Lloh1529
	.loh AdrpAdd	Lloh1526, Lloh1527
	.loh AdrpAdd	Lloh1524, Lloh1525
	.loh AdrpLdr	Lloh1522, Lloh1523
	.loh AdrpAdd	Lloh1520, Lloh1521
	.loh AdrpLdr	Lloh1518, Lloh1519
	.loh AdrpAdd	Lloh1632, Lloh1633
	.loh AdrpAdd	Lloh1634, Lloh1635
	.loh AdrpAdd	Lloh1636, Lloh1637
	.loh AdrpAdd	Lloh1638, Lloh1639
	.loh AdrpAdd	Lloh1640, Lloh1641
	.loh AdrpAdd	Lloh1642, Lloh1643
	.loh AdrpAdd	Lloh1644, Lloh1645
	.loh AdrpAdd	Lloh1646, Lloh1647
	.loh AdrpLdr	Lloh1650, Lloh1651
	.loh AdrpAdd	Lloh1648, Lloh1649
	.loh AdrpAdd	Lloh1662, Lloh1663
	.loh AdrpAdd	Lloh1660, Lloh1661
	.loh AdrpAdd	Lloh1658, Lloh1659
	.loh AdrpAdd	Lloh1656, Lloh1657
	.loh AdrpAdd	Lloh1654, Lloh1655
	.loh AdrpAdd	Lloh1652, Lloh1653
	.loh AdrpAdd	Lloh1664, Lloh1665
	.loh AdrpAdd	Lloh1666, Lloh1667
	.loh AdrpAdd	Lloh1668, Lloh1669
	.loh AdrpAdd	Lloh1670, Lloh1671
	.loh AdrpAdd	Lloh1672, Lloh1673
	.loh AdrpAdd	Lloh1674, Lloh1675
	.loh AdrpAdd	Lloh1676, Lloh1677
	.loh AdrpAdd	Lloh1678, Lloh1679
	.loh AdrpAdd	Lloh1680, Lloh1681
	.loh AdrpAdd	Lloh1682, Lloh1683
	.loh AdrpLdr	Lloh1688, Lloh1689
	.loh AdrpAdd	Lloh1686, Lloh1687
	.loh AdrpAdd	Lloh1684, Lloh1685
	.loh AdrpLdr	Lloh1692, Lloh1693
	.loh AdrpAdd	Lloh1690, Lloh1691
	.loh AdrpLdr	Lloh1694, Lloh1695
	.loh AdrpLdr	Lloh1696, Lloh1697
	.loh AdrpLdr	Lloh1702, Lloh1703
	.loh AdrpAdd	Lloh1700, Lloh1701
	.loh AdrpAdd	Lloh1698, Lloh1699
	.loh AdrpLdr	Lloh1706, Lloh1707
	.loh AdrpAdd	Lloh1704, Lloh1705
	.loh AdrpLdr	Lloh1710, Lloh1711
	.loh AdrpAdd	Lloh1708, Lloh1709
	.loh AdrpAdd	Lloh1712, Lloh1713
	.loh AdrpAdd	Lloh1714, Lloh1715
	.loh AdrpLdr	Lloh1718, Lloh1719
	.loh AdrpAdd	Lloh1716, Lloh1717
	.loh AdrpLdr	Lloh1720, Lloh1721
	.loh AdrpLdr	Lloh1724, Lloh1725
	.loh AdrpAdd	Lloh1722, Lloh1723
	.loh AdrpAdd	Lloh1726, Lloh1727
	.loh AdrpAdd	Lloh1728, Lloh1729
	.loh AdrpAdd	Lloh1730, Lloh1731
	.loh AdrpAdd	Lloh1734, Lloh1735
	.loh AdrpAdd	Lloh1732, Lloh1733
	.loh AdrpLdr	Lloh1736, Lloh1737
	.loh AdrpAdd	Lloh1742, Lloh1743
	.loh AdrpAdd	Lloh1740, Lloh1741
	.loh AdrpAdd	Lloh1738, Lloh1739
	.loh AdrpAdd	Lloh1744, Lloh1745
	.loh AdrpAdd	Lloh1746, Lloh1747
	.loh AdrpLdr	Lloh1758, Lloh1759
	.loh AdrpAdd	Lloh1756, Lloh1757
	.loh AdrpAdd	Lloh1754, Lloh1755
	.loh AdrpAdd	Lloh1752, Lloh1753
	.loh AdrpAdd	Lloh1750, Lloh1751
	.loh AdrpAdd	Lloh1748, Lloh1749
	.loh AdrpAdd	Lloh1760, Lloh1761
	.loh AdrpLdr	Lloh1762, Lloh1763
	.loh AdrpAdd	Lloh1764, Lloh1765
	.loh AdrpAdd	Lloh1772, Lloh1773
	.loh AdrpAdd	Lloh1770, Lloh1771
	.loh AdrpLdr	Lloh1768, Lloh1769
	.loh AdrpAdd	Lloh1766, Lloh1767
	.loh AdrpLdr	Lloh1776, Lloh1777
	.loh AdrpAdd	Lloh1774, Lloh1775
	.loh AdrpAdd	Lloh1778, Lloh1779
	.loh AdrpAdd	Lloh1780, Lloh1781
	.loh AdrpLdr	Lloh1784, Lloh1785
	.loh AdrpAdd	Lloh1782, Lloh1783
	.loh AdrpLdr	Lloh1788, Lloh1789
	.loh AdrpAdd	Lloh1786, Lloh1787
	.loh AdrpLdr	Lloh1792, Lloh1793
	.loh AdrpAdd	Lloh1790, Lloh1791
	.loh AdrpLdr	Lloh1796, Lloh1797
	.loh AdrpAdd	Lloh1794, Lloh1795
	.loh AdrpLdr	Lloh1800, Lloh1801
	.loh AdrpAdd	Lloh1798, Lloh1799
	.loh AdrpAdd	Lloh1802, Lloh1803
	.loh AdrpAdd	Lloh1804, Lloh1805
	.loh AdrpAdd	Lloh1806, Lloh1807
	.loh AdrpAdd	Lloh1808, Lloh1809
	.loh AdrpLdr	Lloh1810, Lloh1811
	.loh AdrpLdrGot	Lloh1814, Lloh1815
	.loh AdrpAdd	Lloh1812, Lloh1813
	.loh AdrpLdr	Lloh1816, Lloh1817
	.loh AdrpLdr	Lloh1818, Lloh1819
	.loh AdrpAdd	Lloh1820, Lloh1821
	.loh AdrpLdr	Lloh1822, Lloh1823
	.loh AdrpAdd	Lloh1826, Lloh1827
	.loh AdrpLdr	Lloh1824, Lloh1825
	.loh AdrpAdd	Lloh1837, Lloh1838
	.loh AdrpLdr	Lloh1835, Lloh1836
	.loh AdrpAdd	Lloh1833, Lloh1834
	.loh AdrpAdd	Lloh1831, Lloh1832
	.loh AdrpAdrp	Lloh1830, Lloh1831
	.loh AdrpAdd	Lloh1828, Lloh1829
	.loh AdrpAdd	Lloh1839, Lloh1840
	.loh AdrpAdd	Lloh1841, Lloh1842
	.loh AdrpAdd	Lloh1843, Lloh1844
	.loh AdrpAdd	Lloh1849, Lloh1850
	.loh AdrpAdd	Lloh1847, Lloh1848
	.loh AdrpAdd	Lloh1845, Lloh1846
	.loh AdrpLdr	Lloh1853, Lloh1854
	.loh AdrpAdd	Lloh1851, Lloh1852
	.loh AdrpLdr	Lloh1855, Lloh1856
	.loh AdrpAdd	Lloh1865, Lloh1866
	.loh AdrpLdr	Lloh1863, Lloh1864
	.loh AdrpAdd	Lloh1861, Lloh1862
	.loh AdrpAdd	Lloh1859, Lloh1860
	.loh AdrpAdd	Lloh1857, Lloh1858
	.loh AdrpLdr	Lloh1873, Lloh1874
	.loh AdrpAdd	Lloh1871, Lloh1872
	.loh AdrpAdd	Lloh1869, Lloh1870
	.loh AdrpAdd	Lloh1867, Lloh1868
	.loh AdrpLdr	Lloh1877, Lloh1878
	.loh AdrpAdd	Lloh1875, Lloh1876
	.loh AdrpLdr	Lloh1879, Lloh1880
	.loh AdrpLdr	Lloh1881, Lloh1882
	.loh AdrpLdrGotLdr	Lloh1883, Lloh1884, Lloh1885
	.loh AdrpLdrGot	Lloh1886, Lloh1887
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table34:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp1011-Lfunc_begin11         ;   Call between Lfunc_begin11 and Ltmp1011
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1011-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1012-Ltmp1011              ;   Call between Ltmp1011 and Ltmp1012
	.uleb128 Ltmp1361-Lfunc_begin11         ;     jumps to Ltmp1361
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1012-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1013-Ltmp1012              ;   Call between Ltmp1012 and Ltmp1013
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1013-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Ltmp1124-Ltmp1013              ;   Call between Ltmp1013 and Ltmp1124
	.uleb128 Ltmp1361-Lfunc_begin11         ;     jumps to Ltmp1361
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1125-Lfunc_begin11         ; >> Call Site 5 <<
	.uleb128 Ltmp1126-Ltmp1125              ;   Call between Ltmp1125 and Ltmp1126
	.uleb128 Ltmp1127-Lfunc_begin11         ;     jumps to Ltmp1127
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1128-Lfunc_begin11         ; >> Call Site 6 <<
	.uleb128 Ltmp1129-Ltmp1128              ;   Call between Ltmp1128 and Ltmp1129
	.uleb128 Ltmp1130-Lfunc_begin11         ;     jumps to Ltmp1130
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1129-Lfunc_begin11         ; >> Call Site 7 <<
	.uleb128 Ltmp1131-Ltmp1129              ;   Call between Ltmp1129 and Ltmp1131
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1131-Lfunc_begin11         ; >> Call Site 8 <<
	.uleb128 Ltmp1136-Ltmp1131              ;   Call between Ltmp1131 and Ltmp1136
	.uleb128 Ltmp1137-Lfunc_begin11         ;     jumps to Ltmp1137
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1138-Lfunc_begin11         ; >> Call Site 9 <<
	.uleb128 Ltmp1139-Ltmp1138              ;   Call between Ltmp1138 and Ltmp1139
	.uleb128 Ltmp1361-Lfunc_begin11         ;     jumps to Ltmp1361
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1140-Lfunc_begin11         ; >> Call Site 10 <<
	.uleb128 Ltmp1165-Ltmp1140              ;   Call between Ltmp1140 and Ltmp1165
	.uleb128 Ltmp1166-Lfunc_begin11         ;     jumps to Ltmp1166
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1167-Lfunc_begin11         ; >> Call Site 11 <<
	.uleb128 Ltmp1360-Ltmp1167              ;   Call between Ltmp1167 and Ltmp1360
	.uleb128 Ltmp1361-Lfunc_begin11         ;     jumps to Ltmp1361
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1360-Lfunc_begin11         ; >> Call Site 12 <<
	.uleb128 Lfunc_end11-Ltmp1360           ;   Call between Ltmp1360 and Lfunc_end11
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
Ltmp1619:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1619
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_add_secure_field
lCPI35_0:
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
	cbz	w0, LBB35_39
; %bb.1:
	adrp	x23, _gCaptureUsedField@PAGE
	ldrb	w8, [x23, _gCaptureUsedField@PAGEOFF]
	adrp	x24, _gSecureField@PAGE
	ldr	x9, [x24, _gSecureField@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB35_51
; %bb.2:
Lloh1888:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.452@PAGE
Lloh1889:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.452@PAGEOFF]
Ltmp1373:
	bl	_objc_alloc
Ltmp1374:
; %bb.3:
Lloh1890:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.454@PAGE
Lloh1891:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.454@PAGEOFF]
Lloh1892:
	adrp	x8, _gBounds.0@PAGE
Lloh1893:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh1894:
	adrp	x8, _gBounds.1@PAGE
Lloh1895:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	adrp	x25, _gBounds.2@PAGE
	ldr	d2, [x25, _gBounds.2@PAGEOFF]
	adrp	x26, _gBounds.3@PAGE
	ldr	d3, [x26, _gBounds.3@PAGEOFF]
Ltmp1375:
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1376:
; %bb.4:
	mov	x19, x0
	cbz	x0, LBB35_71
; %bb.5:
Lloh1896:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.456@PAGE
Lloh1897:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.456@PAGEOFF]
Ltmp1377:
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1378:
; %bb.6:
Lloh1898:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.458@PAGE
Lloh1899:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.458@PAGEOFF]
Ltmp1379:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1380:
; %bb.7:
Lloh1900:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.460@PAGE
Lloh1901:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.460@PAGEOFF]
Ltmp1381:
Lloh1902:
	adrp	x8, lCPI35_0@PAGE
Lloh1903:
	ldr	d0, [x8, lCPI35_0@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1382:
; %bb.8:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGEOFF]
Lloh1904:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.463@PAGE
Lloh1905:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.463@PAGEOFF]
Ltmp1383:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1384:
; %bb.9:
	mov	x22, x0
Lloh1906:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.465@PAGE
Lloh1907:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.465@PAGEOFF]
Ltmp1385:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1386:
; %bb.10:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGEOFF]
Ltmp1387:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1388:
; %bb.11:
	mov	x22, x0
Lloh1908:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.467@PAGE
Lloh1909:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.467@PAGEOFF]
Ltmp1389:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1390:
; %bb.12:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.461@PAGEOFF]
Ltmp1391:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1392:
; %bb.13:
	mov	x21, x0
Lloh1910:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.469@PAGE
Lloh1911:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.469@PAGEOFF]
Ltmp1393:
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1394:
; %bb.14:
	mov	x0, x21
	bl	_objc_release
Lloh1912:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.474@PAGE
Lloh1913:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.474@PAGEOFF]
Ltmp1395:
Lloh1914:
	adrp	x2, l__unnamed_cfstring_.472@PAGE
Lloh1915:
	add	x2, x2, l__unnamed_cfstring_.472@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1396:
; %bb.15:
Lloh1916:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.475@PAGE
Lloh1917:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.475@PAGEOFF]
Ltmp1398:
	bl	_objc_alloc
Ltmp1399:
; %bb.16:
Lloh1918:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh1919:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
Ltmp1400:
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1401:
; %bb.17:
	mov	x20, x0
Lloh1920:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.477@PAGE
Lloh1921:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.477@PAGEOFF]
Ltmp1402:
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
Ltmp1403:
; %bb.18:
Lloh1922:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.479@PAGE
Lloh1923:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.479@PAGEOFF]
Ltmp1404:
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1405:
; %bb.19:
	adrp	x27, _gWin@PAGE
	ldr	x0, [x27, _gWin@PAGEOFF]
Lloh1924:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.481@PAGE
Lloh1925:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.481@PAGEOFF]
Ltmp1406:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1407:
; %bb.20:
Lloh1926:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.483@PAGE
Lloh1927:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.483@PAGEOFF]
Ltmp1408:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1409:
; %bb.21:
Lloh1928:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.485@PAGE
Lloh1929:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.485@PAGEOFF]
Ltmp1411:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1412:
; %bb.22:
	mov	x21, x0
	mov	x0, x19
	bl	_objc_retain
	ldr	x0, [x24, _gSecureField@PAGEOFF]
	str	x19, [x24, _gSecureField@PAGEOFF]
	bl	_objc_release
	mov	w8, #1                          ; =0x1
	strb	w8, [x23, _gCaptureUsedField@PAGEOFF]
	ldr	d0, [x25, _gBounds.2@PAGEOFF]
	ldr	d1, [x26, _gBounds.3@PAGEOFF]
Ltmp1413:
	str	x21, [sp, #16]
Lloh1930:
	adrp	x21, _gCaptureFieldInfo@PAGE
Lloh1931:
	add	x21, x21, _gCaptureFieldInfo@PAGEOFF
Lloh1932:
	adrp	x4, l_.str.486@PAGE
Lloh1933:
	add	x4, x4, l_.str.486@PAGEOFF
	stp	d0, d1, [sp]
	mov	x0, x21
	mov	w1, #160                        ; =0xa0
	mov	w2, #0                          ; =0x0
	mov	w3, #160                        ; =0xa0
	bl	___snprintf_chk
Ltmp1414:
; %bb.23:
Ltmp1415:
	str	x21, [sp]
Lloh1934:
	adrp	x0, l__unnamed_cfstring_.489@PAGE
Lloh1935:
	add	x0, x0, l__unnamed_cfstring_.489@PAGEOFF
	bl	_rl_log
Ltmp1416:
; %bb.24:
Lloh1936:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh1937:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
Ltmp1418:
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1419:
; %bb.25:
Ltmp1420:
	mov	x22, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1421:
; %bb.26:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _gWin@PAGEOFF]
Ltmp1423:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1424:
; %bb.27:
Ltmp1425:
	mov	x24, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1426:
; %bb.28:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Lloh1938:
	adrp	x8, _gRoot@PAGE
Lloh1939:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp1428:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1429:
; %bb.29:
Ltmp1430:
	mov	x24, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1431:
; %bb.30:
	mov	x23, x0
	mov	x0, x24
	bl	_objc_release
	cbz	x21, LBB35_52
; %bb.31:
Lloh1940:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1941:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp1433:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp1434:
; %bb.32:
	mov	x24, x0
	cbz	x22, LBB35_53
LBB35_33:
Lloh1942:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1943:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp1436:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp1437:
; %bb.34:
	mov	x26, x0
	cbz	x23, LBB35_54
LBB35_35:
Lloh1944:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1945:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp1439:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp1440:
; %bb.36:
	mov	x25, x0
	cbz	x26, LBB35_55
LBB35_37:
Ltmp1442:
Lloh1946:
	adrp	x1, l_.str.492@PAGE
Lloh1947:
	add	x1, x1, l_.str.492@PAGEOFF
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp1443:
; %bb.38:
	mov	x27, x0
	cbnz	x24, LBB35_56
	b	LBB35_60
LBB35_39:
	adrp	x24, _gCaptureReparented@PAGE
	ldrb	w8, [x24, _gCaptureReparented@PAGEOFF]
	adrp	x22, _gRootLayerRemote@PAGE
	adrp	x23, _gFieldLayerRemote@PAGE
	cmp	w8, #1
	b.ne	LBB35_46
; %bb.40:
Lloh1948:
	adrp	x8, _gWin@PAGE
Lloh1949:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh1950:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.491@PAGE
Lloh1951:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.491@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	cbz	x20, LBB35_45
; %bb.41:
Lloh1952:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh1953:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
	ldr	x8, [x22, _gRootLayerRemote@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.eq	LBB35_43
; %bb.42:
Ltmp1362:
	str	x8, [sp]
Lloh1954:
	adrp	x1, l_.str.495@PAGE
Lloh1955:
	add	x1, x1, l_.str.495@PAGEOFF
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1363:
LBB35_43:
	ldr	x8, [x23, _gFieldLayerRemote@PAGEOFF]
	cmp	x21, #0
	ccmp	x8, #0, #4, ne
	b.eq	LBB35_45
; %bb.44:
Ltmp1365:
	str	x8, [sp]
Lloh1956:
	adrp	x1, l_.str.495@PAGE
Lloh1957:
	add	x1, x1, l_.str.495@PAGEOFF
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1366:
LBB35_45:
	strb	wzr, [x24, _gCaptureReparented@PAGEOFF]
Lloh1958:
	adrp	x0, l__unnamed_cfstring_.507@PAGE
Lloh1959:
	add	x0, x0, l__unnamed_cfstring_.507@PAGEOFF
	bl	_rl_log
	mov	x0, x20
	bl	_objc_release
LBB35_46:
	str	xzr, [x22, _gRootLayerRemote@PAGEOFF]
	str	xzr, [x23, _gFieldLayerRemote@PAGEOFF]
	adrp	x20, _gSecureField@PAGE
	ldr	x0, [x20, _gSecureField@PAGEOFF]
	cbz	x0, LBB35_50
; %bb.47:
Lloh1960:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.509@PAGE
Lloh1961:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.509@PAGEOFF]
Ltmp1368:
	bl	_objc_msgSend
Ltmp1369:
; %bb.48:
	ldr	x0, [x20, _gSecureField@PAGEOFF]
Lloh1962:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.511@PAGE
Lloh1963:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.511@PAGEOFF]
Ltmp1370:
	bl	_objc_msgSend
Ltmp1371:
LBB35_49:
	ldr	x0, [x20, _gSecureField@PAGEOFF]
	str	xzr, [x20, _gSecureField@PAGEOFF]
	bl	_objc_release
LBB35_50:
Lloh1964:
	adrp	x8, _gCaptureUsedField@PAGE
	strb	wzr, [x8, _gCaptureUsedField@PAGEOFF]
Lloh1965:
	adrp	x8, _gCaptureFieldInfo@PAGE
	strb	wzr, [x8, _gCaptureFieldInfo@PAGEOFF]
LBB35_51:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB35_52:
	mov	x24, #0                         ; =0x0
	cbnz	x22, LBB35_33
LBB35_53:
	mov	x26, #0                         ; =0x0
	cbnz	x23, LBB35_35
LBB35_54:
	mov	x25, #0                         ; =0x0
	cbnz	x26, LBB35_37
LBB35_55:
	mov	x27, #0                         ; =0x0
	cbz	x24, LBB35_60
LBB35_56:
Ltmp1445:
Lloh1966:
	adrp	x1, l_.str.493@PAGE
Lloh1967:
	add	x1, x1, l_.str.493@PAGEOFF
	mov	x0, x24
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp1446:
; %bb.57:
	cbz	x0, LBB35_60
; %bb.58:
Ltmp1448:
Lloh1968:
	adrp	x1, l_.str.494@PAGE
Lloh1969:
	add	x1, x1, l_.str.494@PAGEOFF
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp1449:
; %bb.59:
	mov	x28, x0
	b	LBB35_61
LBB35_60:
	mov	x28, #0                         ; =0x0
LBB35_61:
	cbz	x24, LBB35_69
; %bb.62:
	cbz	x26, LBB35_69
; %bb.63:
	cbz	x25, LBB35_69
; %bb.64:
	cbz	x27, LBB35_69
; %bb.65:
	cbz	x28, LBB35_69
; %bb.66:
Ltmp1452:
	str	x24, [sp]
Lloh1970:
	adrp	x1, l_.str.495@PAGE
Lloh1971:
	add	x1, x1, l_.str.495@PAGEOFF
	mov	x0, x27
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1453:
; %bb.67:
Ltmp1454:
	str	x25, [sp]
Lloh1972:
	adrp	x1, l_.str.495@PAGE
Lloh1973:
	add	x1, x1, l_.str.495@PAGEOFF
	mov	w26, #1                         ; =0x1
	mov	x0, x28
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1455:
; %bb.68:
Lloh1974:
	adrp	x8, _gCaptureReparented@PAGE
	strb	w26, [x8, _gCaptureReparented@PAGEOFF]
Lloh1975:
	adrp	x8, _gRootLayerRemote@PAGE
	str	x25, [x8, _gRootLayerRemote@PAGEOFF]
Lloh1976:
	adrp	x8, _gFieldLayerRemote@PAGE
	str	x24, [x8, _gFieldLayerRemote@PAGEOFF]
Ltmp1456:
	stp	x28, x25, [sp, #16]
	stp	x27, x24, [sp]
Lloh1977:
	adrp	x0, l__unnamed_cfstring_.498@PAGE
Lloh1978:
	add	x0, x0, l__unnamed_cfstring_.498@PAGEOFF
	bl	_rl_log
Ltmp1457:
	b	LBB35_70
LBB35_69:
Ltmp1450:
	stp	x28, x25, [sp, #24]
	stp	x27, x24, [sp, #8]
	str	x26, [sp]
Lloh1979:
	adrp	x0, l__unnamed_cfstring_.501@PAGE
Lloh1980:
	add	x0, x0, l__unnamed_cfstring_.501@PAGEOFF
	bl	_rl_log
Ltmp1451:
LBB35_70:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB35_71:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1620
	brk	#0xc471
Ltmp1620:
	b	_objc_release
LBB35_72:
Ltmp1367:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB35_94
; %bb.73:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_45
LBB35_74:
Ltmp1364:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB35_94
; %bb.75:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_43
LBB35_76:
Ltmp1447:
	b	LBB35_90
LBB35_77:
Ltmp1444:
	b	LBB35_90
LBB35_78:
Ltmp1441:
	b	LBB35_90
LBB35_79:
Ltmp1438:
	b	LBB35_90
LBB35_80:
Ltmp1435:
	b	LBB35_90
LBB35_81:
Ltmp1432:
	b	LBB35_90
LBB35_82:
Ltmp1427:
	b	LBB35_90
LBB35_83:
Ltmp1422:
	b	LBB35_90
LBB35_84:
Ltmp1458:
	b	LBB35_90
LBB35_85:
Ltmp1417:
	b	LBB35_90
LBB35_86:
Ltmp1372:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB35_94
; %bb.87:
	mov	x0, x19
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB35_49
LBB35_88:
Ltmp1410:
	b	LBB35_90
LBB35_89:
Ltmp1397:
LBB35_90:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB35_94
; %bb.91:
	mov	x0, x19
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp1459:
	str	x19, [sp]
Lloh1981:
	adrp	x0, l__unnamed_cfstring_.504@PAGE
Lloh1982:
	add	x0, x0, l__unnamed_cfstring_.504@PAGEOFF
	bl	_rl_log
Ltmp1460:
; %bb.92:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1621
	brk	#0xc471
Ltmp1621:
	b	_objc_end_catch
LBB35_93:
Ltmp1461:
	mov	x19, x0
	bl	_objc_end_catch
LBB35_94:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1888, Lloh1889
	.loh AdrpLdr	Lloh1894, Lloh1895
	.loh AdrpAdrp	Lloh1892, Lloh1894
	.loh AdrpLdr	Lloh1892, Lloh1893
	.loh AdrpAdrp	Lloh1890, Lloh1892
	.loh AdrpLdr	Lloh1890, Lloh1891
	.loh AdrpLdr	Lloh1896, Lloh1897
	.loh AdrpLdr	Lloh1898, Lloh1899
	.loh AdrpLdr	Lloh1902, Lloh1903
	.loh AdrpAdrp	Lloh1900, Lloh1902
	.loh AdrpLdr	Lloh1900, Lloh1901
	.loh AdrpLdr	Lloh1904, Lloh1905
	.loh AdrpLdr	Lloh1906, Lloh1907
	.loh AdrpLdr	Lloh1908, Lloh1909
	.loh AdrpLdr	Lloh1910, Lloh1911
	.loh AdrpAdd	Lloh1914, Lloh1915
	.loh AdrpLdr	Lloh1912, Lloh1913
	.loh AdrpLdr	Lloh1916, Lloh1917
	.loh AdrpLdrGot	Lloh1918, Lloh1919
	.loh AdrpLdr	Lloh1920, Lloh1921
	.loh AdrpLdr	Lloh1922, Lloh1923
	.loh AdrpLdr	Lloh1924, Lloh1925
	.loh AdrpLdr	Lloh1926, Lloh1927
	.loh AdrpLdr	Lloh1928, Lloh1929
	.loh AdrpAdd	Lloh1932, Lloh1933
	.loh AdrpAdd	Lloh1930, Lloh1931
	.loh AdrpAdd	Lloh1934, Lloh1935
	.loh AdrpLdr	Lloh1936, Lloh1937
	.loh AdrpLdr	Lloh1938, Lloh1939
	.loh AdrpLdr	Lloh1940, Lloh1941
	.loh AdrpLdr	Lloh1942, Lloh1943
	.loh AdrpLdr	Lloh1944, Lloh1945
	.loh AdrpAdd	Lloh1946, Lloh1947
	.loh AdrpLdr	Lloh1950, Lloh1951
	.loh AdrpAdrp	Lloh1948, Lloh1950
	.loh AdrpLdr	Lloh1948, Lloh1949
	.loh AdrpLdr	Lloh1952, Lloh1953
	.loh AdrpAdd	Lloh1954, Lloh1955
	.loh AdrpAdd	Lloh1956, Lloh1957
	.loh AdrpAdd	Lloh1958, Lloh1959
	.loh AdrpLdr	Lloh1960, Lloh1961
	.loh AdrpLdr	Lloh1962, Lloh1963
	.loh AdrpAdrp	Lloh1964, Lloh1965
	.loh AdrpAdd	Lloh1966, Lloh1967
	.loh AdrpAdd	Lloh1968, Lloh1969
	.loh AdrpAdd	Lloh1970, Lloh1971
	.loh AdrpAdd	Lloh1972, Lloh1973
	.loh AdrpAdd	Lloh1977, Lloh1978
	.loh AdrpAdrp	Lloh1975, Lloh1976
	.loh AdrpAdrp	Lloh1974, Lloh1975
	.loh AdrpAdd	Lloh1979, Lloh1980
	.loh AdrpAdd	Lloh1981, Lloh1982
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table35:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Ltmp1373-Lfunc_begin12         ; >> Call Site 1 <<
	.uleb128 Ltmp1386-Ltmp1373              ;   Call between Ltmp1373 and Ltmp1386
	.uleb128 Ltmp1397-Lfunc_begin12         ;     jumps to Ltmp1397
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1386-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1387-Ltmp1386              ;   Call between Ltmp1386 and Ltmp1387
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1387-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1390-Ltmp1387              ;   Call between Ltmp1387 and Ltmp1390
	.uleb128 Ltmp1397-Lfunc_begin12         ;     jumps to Ltmp1397
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1390-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1391-Ltmp1390              ;   Call between Ltmp1390 and Ltmp1391
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1391-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1394-Ltmp1391              ;   Call between Ltmp1391 and Ltmp1394
	.uleb128 Ltmp1397-Lfunc_begin12         ;     jumps to Ltmp1397
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1394-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1395-Ltmp1394              ;   Call between Ltmp1394 and Ltmp1395
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1395-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1396-Ltmp1395              ;   Call between Ltmp1395 and Ltmp1396
	.uleb128 Ltmp1397-Lfunc_begin12         ;     jumps to Ltmp1397
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1398-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1409-Ltmp1398              ;   Call between Ltmp1398 and Ltmp1409
	.uleb128 Ltmp1410-Lfunc_begin12         ;     jumps to Ltmp1410
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1411-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1412-Ltmp1411              ;   Call between Ltmp1411 and Ltmp1412
	.uleb128 Ltmp1417-Lfunc_begin12         ;     jumps to Ltmp1417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1412-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1413-Ltmp1412              ;   Call between Ltmp1412 and Ltmp1413
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1413-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Ltmp1416-Ltmp1413              ;   Call between Ltmp1413 and Ltmp1416
	.uleb128 Ltmp1417-Lfunc_begin12         ;     jumps to Ltmp1417
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1418-Lfunc_begin12         ; >> Call Site 12 <<
	.uleb128 Ltmp1421-Ltmp1418              ;   Call between Ltmp1418 and Ltmp1421
	.uleb128 Ltmp1422-Lfunc_begin12         ;     jumps to Ltmp1422
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1421-Lfunc_begin12         ; >> Call Site 13 <<
	.uleb128 Ltmp1423-Ltmp1421              ;   Call between Ltmp1421 and Ltmp1423
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1423-Lfunc_begin12         ; >> Call Site 14 <<
	.uleb128 Ltmp1426-Ltmp1423              ;   Call between Ltmp1423 and Ltmp1426
	.uleb128 Ltmp1427-Lfunc_begin12         ;     jumps to Ltmp1427
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1426-Lfunc_begin12         ; >> Call Site 15 <<
	.uleb128 Ltmp1428-Ltmp1426              ;   Call between Ltmp1426 and Ltmp1428
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1428-Lfunc_begin12         ; >> Call Site 16 <<
	.uleb128 Ltmp1431-Ltmp1428              ;   Call between Ltmp1428 and Ltmp1431
	.uleb128 Ltmp1432-Lfunc_begin12         ;     jumps to Ltmp1432
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1431-Lfunc_begin12         ; >> Call Site 17 <<
	.uleb128 Ltmp1433-Ltmp1431              ;   Call between Ltmp1431 and Ltmp1433
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1433-Lfunc_begin12         ; >> Call Site 18 <<
	.uleb128 Ltmp1434-Ltmp1433              ;   Call between Ltmp1433 and Ltmp1434
	.uleb128 Ltmp1435-Lfunc_begin12         ;     jumps to Ltmp1435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1436-Lfunc_begin12         ; >> Call Site 19 <<
	.uleb128 Ltmp1437-Ltmp1436              ;   Call between Ltmp1436 and Ltmp1437
	.uleb128 Ltmp1438-Lfunc_begin12         ;     jumps to Ltmp1438
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1439-Lfunc_begin12         ; >> Call Site 20 <<
	.uleb128 Ltmp1440-Ltmp1439              ;   Call between Ltmp1439 and Ltmp1440
	.uleb128 Ltmp1441-Lfunc_begin12         ;     jumps to Ltmp1441
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1442-Lfunc_begin12         ; >> Call Site 21 <<
	.uleb128 Ltmp1443-Ltmp1442              ;   Call between Ltmp1442 and Ltmp1443
	.uleb128 Ltmp1444-Lfunc_begin12         ;     jumps to Ltmp1444
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1443-Lfunc_begin12         ; >> Call Site 22 <<
	.uleb128 Ltmp1362-Ltmp1443              ;   Call between Ltmp1443 and Ltmp1362
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1362-Lfunc_begin12         ; >> Call Site 23 <<
	.uleb128 Ltmp1363-Ltmp1362              ;   Call between Ltmp1362 and Ltmp1363
	.uleb128 Ltmp1364-Lfunc_begin12         ;     jumps to Ltmp1364
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1365-Lfunc_begin12         ; >> Call Site 24 <<
	.uleb128 Ltmp1366-Ltmp1365              ;   Call between Ltmp1365 and Ltmp1366
	.uleb128 Ltmp1367-Lfunc_begin12         ;     jumps to Ltmp1367
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1366-Lfunc_begin12         ; >> Call Site 25 <<
	.uleb128 Ltmp1368-Ltmp1366              ;   Call between Ltmp1366 and Ltmp1368
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1368-Lfunc_begin12         ; >> Call Site 26 <<
	.uleb128 Ltmp1371-Ltmp1368              ;   Call between Ltmp1368 and Ltmp1371
	.uleb128 Ltmp1372-Lfunc_begin12         ;     jumps to Ltmp1372
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1371-Lfunc_begin12         ; >> Call Site 27 <<
	.uleb128 Ltmp1445-Ltmp1371              ;   Call between Ltmp1371 and Ltmp1445
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1445-Lfunc_begin12         ; >> Call Site 28 <<
	.uleb128 Ltmp1446-Ltmp1445              ;   Call between Ltmp1445 and Ltmp1446
	.uleb128 Ltmp1447-Lfunc_begin12         ;     jumps to Ltmp1447
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1448-Lfunc_begin12         ; >> Call Site 29 <<
	.uleb128 Ltmp1451-Ltmp1448              ;   Call between Ltmp1448 and Ltmp1451
	.uleb128 Ltmp1458-Lfunc_begin12         ;     jumps to Ltmp1458
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1451-Lfunc_begin12         ; >> Call Site 30 <<
	.uleb128 Ltmp1459-Ltmp1451              ;   Call between Ltmp1451 and Ltmp1459
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1459-Lfunc_begin12         ; >> Call Site 31 <<
	.uleb128 Ltmp1460-Ltmp1459              ;   Call between Ltmp1459 and Ltmp1460
	.uleb128 Ltmp1461-Lfunc_begin12         ;     jumps to Ltmp1461
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1460-Lfunc_begin12         ; >> Call Site 32 <<
	.uleb128 Lfunc_end12-Ltmp1460           ;   Call between Ltmp1460 and Lfunc_end12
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
Ltmp1622:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1622
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_find_bool_setter
_sc_find_bool_setter:                   ; @sc_find_bool_setter
	.cfi_startproc
; %bb.0:
	cbz	x0, LBB36_7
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
Lloh1983:
	adrp	x23, _kCapBoolSetters@PAGE
Lloh1984:
	add	x23, x23, _kCapBoolSetters@PAGEOFF
Lloh1985:
	adrp	x21, l_.str.539@PAGE
Lloh1986:
	add	x21, x21, l_.str.539@PAGEOFF
LBB36_2:                                ; =>This Inner Loop Header: Depth=1
	add	x24, x23, x22
	ldr	x0, [x24]
	bl	_rl_sel
	str	x0, [sp]
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_m
	tbnz	w0, #0, LBB36_5
; %bb.3:                                ;   in Loop: Header=BB36_2 Depth=1
	add	x22, x22, #8
	cmp	x22, #160
	b.ne	LBB36_2
; %bb.4:
	mov	w0, #0                          ; =0x0
	b	LBB36_6
LBB36_5:
	ldr	x1, [x24]
	mov	x0, x19
	mov	w2, #72                         ; =0x48
	bl	_strlcpy
	mov	w0, #1                          ; =0x1
LBB36_6:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
LBB36_7:
	ret
	.loh AdrpAdd	Lloh1985, Lloh1986
	.loh AdrpAdd	Lloh1983, Lloh1984
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_append_capture_method
_sc_append_capture_method:              ; @sc_append_capture_method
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
	cbz	x0, LBB37_5
; %bb.1:
	mov	x19, x0
	ldrb	w8, [x0]
	cbz	w8, LBB37_5
; %bb.2:
Lloh1987:
	adrp	x20, _gCaptureMethod@PAGE
Lloh1988:
	add	x20, x20, _gCaptureMethod@PAGEOFF
	mov	x0, x20
	bl	_strlen
	cbz	x0, LBB37_6
; %bb.3:
	add	x8, x0, #1
	cmp	x8, #255
	b.hi	LBB37_5
; %bb.4:
	mov	w9, #43                         ; =0x2b
	strb	w9, [x20, x0]
	strb	wzr, [x20, x8]
	cmp	x8, #255
	b.ne	LBB37_7
LBB37_5:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB37_6:
	mov	x8, #0                          ; =0x0
LBB37_7:
	add	x0, x20, x8
	mov	w9, #256                        ; =0x100
	sub	x2, x9, x8
	mov	x1, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1623
	brk	#0xc471
Ltmp1623:
	b	_strlcpy
	.loh AdrpAdd	Lloh1987, Lloh1988
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_probe_obj_methods
_sc_probe_obj_methods:                  ; @sc_probe_obj_methods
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
	cbz	x0, LBB38_8
; %bb.1:
	mov	x20, x0
Lloh1989:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGE
Lloh1990:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.597@PAGEOFF]
Lloh1991:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.599@PAGE
Lloh1992:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.599@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x25, #0                         ; =0x0
Lloh1993:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh1994:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Lloh1995:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.601@PAGE
Lloh1996:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.601@PAGEOFF]
Lloh1997:
	adrp	x26, _kCapProbe@PAGE
Lloh1998:
	add	x26, x26, _kCapProbe@PAGEOFF
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1999:
	adrp	x23, l_.str.539@PAGE
Lloh2000:
	add	x23, x23, l_.str.539@PAGEOFF
LBB38_2:                                ; =>This Inner Loop Header: Depth=1
	add	x24, x26, x25
	ldr	x0, [x24]
	bl	_rl_sel
	str	x0, [sp]
	mov	x0, x20
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_rl_m
	tbz	w0, #0, LBB38_6
; %bb.3:                                ;   in Loop: Header=BB38_2 Depth=1
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x2, [x24]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB38_5
; %bb.4:                                ;   in Loop: Header=BB38_2 Depth=1
	mov	x0, x19
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
LBB38_5:                                ;   in Loop: Header=BB38_2 Depth=1
	mov	x0, x24
	bl	_objc_release
LBB38_6:                                ;   in Loop: Header=BB38_2 Depth=1
	add	x25, x25, #8
	cmp	x25, #896
	b.ne	LBB38_2
; %bb.7:
Lloh2001:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.606@PAGE
Lloh2002:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.606@PAGEOFF]
Lloh2003:
	adrp	x2, l__unnamed_cfstring_.604@PAGE
Lloh2004:
	add	x2, x2, l__unnamed_cfstring_.604@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	b	LBB38_9
LBB38_8:
Lloh2005:
	adrp	x20, l__unnamed_cfstring_.57@PAGE
Lloh2006:
	add	x20, x20, l__unnamed_cfstring_.57@PAGEOFF
LBB38_9:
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
	tbz	x16, #62, Ltmp1624
	brk	#0xc471
Ltmp1624:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh1999, Lloh2000
	.loh AdrpAdd	Lloh1997, Lloh1998
	.loh AdrpLdr	Lloh1995, Lloh1996
	.loh AdrpAdrp	Lloh1993, Lloh1995
	.loh AdrpLdr	Lloh1993, Lloh1994
	.loh AdrpLdr	Lloh1991, Lloh1992
	.loh AdrpAdrp	Lloh1989, Lloh1991
	.loh AdrpLdr	Lloh1989, Lloh1990
	.loh AdrpAdd	Lloh2003, Lloh2004
	.loh AdrpLdr	Lloh2001, Lloh2002
	.loh AdrpAdd	Lloh2005, Lloh2006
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
Lloh2007:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
Lloh2008:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB39_2
; %bb.1:
Lloh2009:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.716@PAGE
Lloh2010:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.716@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v8, v0
	b	LBB39_5
LBB39_2:
Lloh2011:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2012:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB39_5
; %bb.3:
	str	xzr, [sp, #8]
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh2013:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.564@PAGE
Lloh2014:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.564@PAGEOFF]
	bl	_objc_msgSend
Lloh2015:
	adrp	x8, l_.str.717@PAGE
Lloh2016:
	add	x8, x8, l_.str.717@PAGEOFF
	cmp	x0, #0
	csel	x0, x8, x0, eq
	add	x8, sp, #8
	str	x8, [sp]
Lloh2017:
	adrp	x1, l_.str.718@PAGE
Lloh2018:
	add	x1, x1, l_.str.718@PAGEOFF
	bl	_sscanf
	cmp	w0, #1
	b.ne	LBB39_5
; %bb.4:
	ldr	d8, [sp, #8]
LBB39_5:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
	.loh AdrpLdr	Lloh2007, Lloh2008
	.loh AdrpLdr	Lloh2009, Lloh2010
	.loh AdrpLdr	Lloh2011, Lloh2012
	.loh AdrpAdd	Lloh2017, Lloh2018
	.loh AdrpAdd	Lloh2015, Lloh2016
	.loh AdrpLdr	Lloh2013, Lloh2014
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
Lloh2019:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2020:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2021:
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
	b.gt	LBB40_2
; %bb.1:
	ldr	s1, [x9, _gPrefFpsMax@PAGEOFF]
	fabd	s1, s1, s10
	fcmp	s1, s0
	b.le	LBB40_3
LBB40_2:
	mov	w24, #1                         ; =0x1
	b	LBB40_4
LBB40_3:
	ldr	s0, [x10, _gPrefFpsPreferred@PAGEOFF]
	fabd	s0, s0, s11
	fmov	s1, #0.50000000
	fcmp	s0, s1
	cset	w24, gt
LBB40_4:
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
	str	s10, [x9, _gPrefFpsMax@PAGEOFF]
	str	s11, [x10, _gPrefFpsPreferred@PAGEOFF]
Lloh2022:
	adrp	x8, _gDisplayLink@PAGE
Lloh2023:
	ldr	x21, [x8, _gDisplayLink@PAGEOFF]
	cbz	x21, LBB40_19
; %bb.5:
	mov	x0, x21
	bl	_objc_retain
Ltmp1462:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1463:
; %bb.6:
	mov	x22, x0
	cbz	x0, LBB40_18
; %bb.7:
Lloh2024:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh2025:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
Ltmp1464:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp1465:
; %bb.8:
	mov	x23, x0
	cbz	x0, LBB40_18
; %bb.9:
Lloh2026:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.726@PAGE
Lloh2027:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.726@PAGEOFF]
Ltmp1466:
	mov	x0, x21
	bl	_objc_opt_respondsToSelector
Ltmp1467:
; %bb.10:
	tbz	w0, #0, LBB40_18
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
Ltmp1468:
Lloh2028:
	adrp	x0, l_.str.719@PAGE
Lloh2029:
	add	x0, x0, l_.str.719@PAGEOFF
	bl	_rl_sel
Ltmp1469:
; %bb.12:
	str	x0, [sp, #304]
	str	s9, [sp, #376]
	str	s10, [sp, #392]
	str	s11, [sp, #408]
Ltmp1470:
Lloh2030:
	adrp	x0, l_.str.727@PAGE
Lloh2031:
	add	x0, x0, l_.str.727@PAGEOFF
	bl	_pump_fn
Ltmp1471:
; %bb.13:
Ltmp1472:
	add	x1, sp, #296
	add	x3, sp, #64
	mov	w2, #224                        ; =0xe0
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
Ltmp1473:
; %bb.14:
	cmp	w0, #0
	cset	w23, eq
Ltmp1475:
	mov	x0, x22
	bl	_objc_release
Ltmp1476:
; %bb.15:
Ltmp1477:
	mov	x0, x21
	bl	_objc_release
Ltmp1478:
; %bb.16:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	w23, [x8, _gPrefFpsApplied@PAGEOFF]
	tbz	w23, #0, LBB40_20
; %bb.17:
Lloh2032:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh2033:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
Lloh2034:
	adrp	x1, l_.str.719@PAGE
Lloh2035:
	add	x1, x1, l_.str.719@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
	mov	w21, #1                         ; =0x1
	b	LBB40_21
LBB40_18:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB40_19:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
LBB40_20:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
LBB40_21:
Ltmp1479:
	bl	_CACurrentMediaTime
Ltmp1480:
; %bb.22:
	tbz	w20, #0, LBB40_24
LBB40_23:
Lloh2036:
	adrp	x8, _gLastRateLog@PAGE
	str	d0, [x8, _gLastRateLog@PAGEOFF]
	fcvt	d0, s9
	fcvt	d1, s10
	fcvt	d2, s11
Lloh2037:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
Lloh2038:
	adrp	x9, l_.str.724@PAGE
Lloh2039:
	add	x9, x9, l_.str.724@PAGEOFF
Lloh2040:
	adrp	x10, l_.str.723@PAGE
Lloh2041:
	add	x10, x10, l_.str.723@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
Ltmp1481:
	stp	x21, x8, [sp, #40]
	stp	d1, d2, [sp, #24]
	str	d0, [sp, #16]
	str	x19, [sp, #8]
Lloh2042:
	adrp	x0, l__unnamed_cfstring_.722@PAGE
Lloh2043:
	add	x0, x0, l__unnamed_cfstring_.722@PAGEOFF
	str	d8, [sp]
	bl	_rl_log
Ltmp1482:
	b	LBB40_26
LBB40_24:
	cbz	w24, LBB40_26
; %bb.25:
Lloh2044:
	adrp	x8, _gLastRateLog@PAGE
Lloh2045:
	ldr	d1, [x8, _gLastRateLog@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #1.00000000
	fcmp	d1, d2
	b.gt	LBB40_23
LBB40_26:
	ldur	x8, [x29, #-104]
Lloh2046:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2047:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2048:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB40_28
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
LBB40_28:
	bl	___stack_chk_fail
LBB40_29:
Ltmp1474:
	cmp	w1, #1
	b.ne	LBB40_32
; %bb.30:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB40_19
LBB40_31:
Ltmp1483:
LBB40_32:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2019, Lloh2020, Lloh2021
	.loh AdrpLdr	Lloh2022, Lloh2023
	.loh AdrpLdr	Lloh2024, Lloh2025
	.loh AdrpLdr	Lloh2026, Lloh2027
	.loh AdrpAdd	Lloh2028, Lloh2029
	.loh AdrpAdd	Lloh2030, Lloh2031
	.loh AdrpAdd	Lloh2034, Lloh2035
	.loh AdrpAdd	Lloh2032, Lloh2033
	.loh AdrpAdd	Lloh2042, Lloh2043
	.loh AdrpAdd	Lloh2040, Lloh2041
	.loh AdrpAdd	Lloh2038, Lloh2039
	.loh AdrpAdrp	Lloh2036, Lloh2037
	.loh AdrpLdr	Lloh2044, Lloh2045
	.loh AdrpLdrGotLdr	Lloh2046, Lloh2047, Lloh2048
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table40:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp1462-Lfunc_begin13         ;   Call between Lfunc_begin13 and Ltmp1462
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1462-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1473-Ltmp1462              ;   Call between Ltmp1462 and Ltmp1473
	.uleb128 Ltmp1474-Lfunc_begin13         ;     jumps to Ltmp1474
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1475-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1478-Ltmp1475              ;   Call between Ltmp1475 and Ltmp1478
	.uleb128 Ltmp1483-Lfunc_begin13         ;     jumps to Ltmp1483
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1478-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1479-Ltmp1478              ;   Call between Ltmp1478 and Ltmp1479
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1479-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1482-Ltmp1479              ;   Call between Ltmp1479 and Ltmp1482
	.uleb128 Ltmp1483-Lfunc_begin13         ;     jumps to Ltmp1483
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1482-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Lfunc_end13-Ltmp1482           ;   Call between Ltmp1482 and Lfunc_end13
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
Ltmp1625:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1625
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_parse_color
lCPI41_0:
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
Lloh2049:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2050:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	fmov	d8, #1.00000000
	tbz	w0, #0, LBB41_5
; %bb.1:
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh2051:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.564@PAGE
Lloh2052:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.564@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB41_5
; %bb.2:
	mov	x20, x0
LBB41_3:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w21, [x20]
	cmp	w21, #32
	ccmp	w21, #9, #4, ne
	b.ne	LBB41_7
; %bb.4:                                ;   in Loop: Header=BB41_3 Depth=1
	add	x20, x20, #1
	b	LBB41_3
LBB41_5:
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
LBB41_6:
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
LBB41_7:
Lloh2053:
	adrp	x1, l_.str.842@PAGE
Lloh2054:
	add	x1, x1, l_.str.842@PAGEOFF
	mov	x0, x20
	mov	w2, #5                          ; =0x5
	bl	_strncmp
	cbz	w0, LBB41_12
; %bb.8:
Lloh2055:
	adrp	x1, l_.str.843@PAGE
Lloh2056:
	add	x1, x1, l_.str.843@PAGEOFF
	mov	x0, x20
	mov	w2, #4                          ; =0x4
	bl	_strncmp
	cbz	w0, LBB41_12
; %bb.9:
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
	cmp	w21, #35
	b.ne	LBB41_6
; %bb.10:
	mov	x0, x20
	bl	_strlen
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #56]
	str	w8, [sp, #48]
	str	w8, [sp, #40]
	str	w8, [sp, #32]
	adrp	x22, lCPI41_0@PAGE
	cmp	x0, #4
	b.ne	LBB41_15
; %bb.11:
	add	x8, sp, #40
	str	x8, [sp, #16]
	add	x8, sp, #48
	add	x9, sp, #56
	stp	x9, x8, [sp]
Lloh2057:
	adrp	x1, l_.str.845@PAGE
Lloh2058:
	add	x1, x1, l_.str.845@PAGEOFF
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
	ldr	d11, [x22, lCPI41_0@PAGEOFF]
	b	LBB41_18
LBB41_12:
	mov	x0, x20
	mov	w1, #40                         ; =0x28
	bl	_strchr
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
	cbz	x0, LBB41_6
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
Lloh2059:
	adrp	x1, l_.str.844@PAGE
Lloh2060:
	add	x1, x1, l_.str.844@PAGEOFF
	add	x0, x0, #1
	bl	_sscanf
	fmov	d8, #1.00000000
	cmp	w0, #3
	b.lt	LBB41_6
; %bb.14:
	ldp	d0, d4, [sp, #48]
Lloh2061:
	adrp	x8, lCPI41_0@PAGE
Lloh2062:
	ldr	d1, [x8, lCPI41_0@PAGEOFF]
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
	b	LBB41_6
LBB41_15:
	mov	x21, x0
	ldr	d11, [x22, lCPI41_0@PAGEOFF]
	cmp	x0, #7
	b.lo	LBB41_18
; %bb.16:
	add	x8, sp, #40
	str	x8, [sp, #16]
	add	x8, sp, #48
	add	x9, sp, #56
	stp	x9, x8, [sp]
Lloh2063:
	adrp	x1, l_.str.846@PAGE
Lloh2064:
	add	x1, x1, l_.str.846@PAGEOFF
	add	x0, x20, #1
	bl	_sscanf
	cmp	x21, #9
	b.lo	LBB41_18
; %bb.17:
	add	x8, sp, #32
	str	x8, [sp]
Lloh2065:
	adrp	x1, l_.str.847@PAGE
Lloh2066:
	add	x1, x1, l_.str.847@PAGEOFF
	add	x0, x20, #7
	bl	_sscanf
	ldr	s0, [sp, #32]
	ucvtf	d11, d0
LBB41_18:
	ldr	s0, [sp, #56]
	ucvtf	d0, d0
	ldr	d1, [x22, lCPI41_0@PAGEOFF]
	fdiv	d8, d0, d1
	ldr	s0, [sp, #48]
	ucvtf	d0, d0
	fdiv	d9, d0, d1
	ldr	s0, [sp, #40]
	ucvtf	d0, d0
	fdiv	d10, d0, d1
	fdiv	d11, d11, d1
	b	LBB41_6
	.loh AdrpLdr	Lloh2049, Lloh2050
	.loh AdrpLdr	Lloh2051, Lloh2052
	.loh AdrpAdd	Lloh2053, Lloh2054
	.loh AdrpAdd	Lloh2055, Lloh2056
	.loh AdrpAdd	Lloh2057, Lloh2058
	.loh AdrpAdd	Lloh2059, Lloh2060
	.loh AdrpLdr	Lloh2061, Lloh2062
	.loh AdrpAdd	Lloh2063, Lloh2064
	.loh AdrpAdd	Lloh2065, Lloh2066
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
Lloh2067:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2068:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2069:
	ldr	x9, [x9]
	stur	x9, [x29, #-88]
Lloh2070:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh2071:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Lloh2072:
	adrp	x2, l__unnamed_cfstring_.850@PAGE
Lloh2073:
	add	x2, x2, l__unnamed_cfstring_.850@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2074:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGE
Lloh2075:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.104@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB42_6
; %bb.1:
Lloh2076:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh2077:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB42_6
; %bb.2:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #16
	mov	w8, #16                         ; =0x10
	csel	x21, x0, x8, lo
	cbz	x0, LBB42_5
; %bb.3:
	mov	x22, #0                         ; =0x0
Lloh2078:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.768@PAGE
Lloh2079:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.768@PAGEOFF]
	fmov	d9, #1.00000000
	add	x25, sp, #8
LBB42_4:                                ; =>This Inner Loop Header: Depth=1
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
	b.ne	LBB42_4
LBB42_5:
	movi.2d	v0, #0000000000000000
	add	x1, sp, #8
	mov	x0, x19
	mov	x2, x21
	b	LBB42_7
LBB42_6:
	movi.2d	v0, #0000000000000000
	mov	x0, x19
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
LBB42_7:
	bl	_CGContextSetLineDash
	mov	x0, x20
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh2080:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2081:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2082:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB42_9
; %bb.8:
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	add	sp, sp, #240
	retab
LBB42_9:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh2074, Lloh2075
	.loh AdrpAdd	Lloh2072, Lloh2073
	.loh AdrpLdr	Lloh2070, Lloh2071
	.loh AdrpLdrGotLdr	Lloh2067, Lloh2068, Lloh2069
	.loh AdrpLdr	Lloh2076, Lloh2077
	.loh AdrpLdr	Lloh2078, Lloh2079
	.loh AdrpLdrGotLdr	Lloh2080, Lloh2081, Lloh2082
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
Lloh2083:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh2084:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh2085:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2086:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB43_2
; %bb.1:
	str	x19, [sp]
Lloh2087:
	adrp	x0, l__unnamed_cfstring_.885@PAGE
Lloh2088:
	add	x0, x0, l__unnamed_cfstring_.885@PAGEOFF
	bl	_rl_log
LBB43_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1626
	brk	#0xc471
Ltmp1626:
	b	_objc_release
	.loh AdrpLdr	Lloh2085, Lloh2086
	.loh AdrpLdr	Lloh2083, Lloh2084
	.loh AdrpAdd	Lloh2087, Lloh2088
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
Lloh2089:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2090:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2091:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2092:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.567@PAGE
Lloh2093:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.567@PAGEOFF]
Lloh2094:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.569@PAGE
Lloh2095:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.569@PAGEOFF]
Ltmp1484:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1485:
; %bb.1:
Ltmp1486:
	mov	x19, x0
Lloh2096:
	adrp	x0, l__unnamed_cfstring_.888@PAGE
Lloh2097:
	add	x0, x0, l__unnamed_cfstring_.888@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1487:
; %bb.2:
Ltmp1488:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1489:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.729@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB44_26
; %bb.4:
Ltmp1491:
Lloh2098:
	adrp	x0, l__unnamed_cfstring_.888@PAGE
Lloh2099:
	add	x0, x0, l__unnamed_cfstring_.888@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1492:
; %bb.5:
	mov	x2, x0
Lloh2100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.890@PAGE
Lloh2101:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.890@PAGEOFF]
Ltmp1493:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1494:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.729@PAGEOFF]
Ltmp1496:
Lloh2102:
	adrp	x0, l__unnamed_nsarray_.899@PAGE
Lloh2103:
	add	x0, x0, l__unnamed_nsarray_.899@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1497:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB44_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh2104:
	adrp	x25, l__unnamed_nsarray_.899@PAGE
Lloh2105:
	add	x25, x25, l__unnamed_nsarray_.899@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.900@PAGE
LBB44_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB44_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB44_10:                               ;   Parent Loop BB44_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB44_12
; %bb.11:                               ;   in Loop: Header=BB44_10 Depth=2
Ltmp1499:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1500:
LBB44_12:                               ;   in Loop: Header=BB44_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1502:
	bl	_NSSelectorFromString
Ltmp1503:
; %bb.13:                               ;   in Loop: Header=BB44_10 Depth=2
	cbz	x28, LBB44_21
; %bb.14:                               ;   in Loop: Header=BB44_10 Depth=2
Ltmp1504:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1505:
; %bb.15:                               ;   in Loop: Header=BB44_10 Depth=2
	tbz	w0, #0, LBB44_21
; %bb.16:                               ;   in Loop: Header=BB44_10 Depth=2
Ltmp1507:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1508:
; %bb.17:                               ;   in Loop: Header=BB44_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.900@PAGEOFF]
Ltmp1509:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1510:
; %bb.18:                               ;   in Loop: Header=BB44_10 Depth=2
Ltmp1511:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1512:
; %bb.19:                               ;   in Loop: Header=BB44_10 Depth=2
	tbnz	w0, #0, LBB44_50
; %bb.20:                               ;   in Loop: Header=BB44_10 Depth=2
Ltmp1514:
	mov	x0, x21
	bl	_objc_release
Ltmp1515:
LBB44_21:                               ;   in Loop: Header=BB44_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB44_10
; %bb.22:                               ;   in Loop: Header=BB44_9 Depth=1
Ltmp1516:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1517:
; %bb.23:                               ;   in Loop: Header=BB44_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB44_9
LBB44_24:
Ltmp1519:
	mov	x0, x28
	bl	_objc_release
Ltmp1520:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB44_26:
Ltmp1521:
Lloh2106:
	adrp	x0, l__unnamed_cfstring_.903@PAGE
Lloh2107:
	add	x0, x0, l__unnamed_cfstring_.903@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1522:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh2108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.905@PAGE
Lloh2109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.905@PAGEOFF]
Ltmp1524:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1525:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.729@PAGEOFF]
Ltmp1526:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1527:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB44_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.900@PAGE
LBB44_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB44_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh2110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.907@PAGE
Lloh2111:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.907@PAGEOFF]
LBB44_32:                               ;   Parent Loop BB44_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB44_34
; %bb.33:                               ;   in Loop: Header=BB44_32 Depth=2
Ltmp1529:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1530:
LBB44_34:                               ;   in Loop: Header=BB44_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.900@PAGEOFF]
Ltmp1531:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1532:
; %bb.35:                               ;   in Loop: Header=BB44_32 Depth=2
Ltmp1533:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1534:
; %bb.36:                               ;   in Loop: Header=BB44_32 Depth=2
	tbz	w0, #0, LBB44_45
; %bb.37:                               ;   in Loop: Header=BB44_32 Depth=2
	cbz	x22, LBB44_40
; %bb.38:                               ;   in Loop: Header=BB44_32 Depth=2
Ltmp1536:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1537:
; %bb.39:                               ;   in Loop: Header=BB44_32 Depth=2
	mov	x27, x0
	b	LBB44_41
LBB44_40:                               ;   in Loop: Header=BB44_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB44_41:                               ;   in Loop: Header=BB44_32 Depth=2
Ltmp1538:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1539:
; %bb.42:                               ;   in Loop: Header=BB44_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB44_45
; %bb.43:                               ;   in Loop: Header=BB44_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1541:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1542:
; %bb.44:                               ;   in Loop: Header=BB44_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB44_45:                               ;   in Loop: Header=BB44_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB44_32
; %bb.46:                               ;   in Loop: Header=BB44_31 Depth=1
Ltmp1543:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1544:
; %bb.47:                               ;   in Loop: Header=BB44_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB44_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB44_50
LBB44_49:
	mov	x21, #0                         ; =0x0
LBB44_50:
Ltmp1546:
	mov	x0, x28
	bl	_objc_release
Ltmp1547:
; %bb.51:
Ltmp1548:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1549:
LBB44_52:
	ldur	x8, [x29, #-96]
Lloh2112:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2113:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2114:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB44_54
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
	tbz	x16, #62, Ltmp1627
	brk	#0xc471
Ltmp1627:
	b	_objc_autoreleaseReturnValue
LBB44_54:
	bl	___stack_chk_fail
LBB44_55:
Ltmp1498:
	b	LBB44_69
LBB44_56:
Ltmp1523:
	b	LBB44_69
LBB44_57:
Ltmp1518:
	b	LBB44_69
LBB44_58:
Ltmp1495:
	b	LBB44_69
LBB44_59:
Ltmp1528:
	b	LBB44_69
LBB44_60:
Ltmp1490:
	b	LBB44_69
LBB44_61:
Ltmp1545:
	b	LBB44_69
LBB44_62:
Ltmp1501:
	b	LBB44_69
LBB44_63:
Ltmp1513:
	b	LBB44_69
LBB44_64:
Ltmp1506:
	b	LBB44_69
LBB44_65:
Ltmp1550:
LBB44_66:
	bl	__Unwind_Resume
LBB44_67:
Ltmp1540:
	b	LBB44_69
LBB44_68:
Ltmp1535:
LBB44_69:
	cmp	w1, #1
	b.ne	LBB44_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB44_52
	.loh AdrpLdr	Lloh2094, Lloh2095
	.loh AdrpAdrp	Lloh2092, Lloh2094
	.loh AdrpLdr	Lloh2092, Lloh2093
	.loh AdrpLdrGotLdr	Lloh2089, Lloh2090, Lloh2091
	.loh AdrpAdd	Lloh2096, Lloh2097
	.loh AdrpAdd	Lloh2098, Lloh2099
	.loh AdrpLdr	Lloh2100, Lloh2101
	.loh AdrpAdd	Lloh2102, Lloh2103
	.loh AdrpAdd	Lloh2104, Lloh2105
	.loh AdrpAdd	Lloh2106, Lloh2107
	.loh AdrpLdr	Lloh2108, Lloh2109
	.loh AdrpLdr	Lloh2110, Lloh2111
	.loh AdrpLdrGotLdr	Lloh2112, Lloh2113, Lloh2114
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table44:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Ltmp1484-Lfunc_begin14         ; >> Call Site 1 <<
	.uleb128 Ltmp1489-Ltmp1484              ;   Call between Ltmp1484 and Ltmp1489
	.uleb128 Ltmp1490-Lfunc_begin14         ;     jumps to Ltmp1490
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1491-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1494-Ltmp1491              ;   Call between Ltmp1491 and Ltmp1494
	.uleb128 Ltmp1495-Lfunc_begin14         ;     jumps to Ltmp1495
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1496-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1497-Ltmp1496              ;   Call between Ltmp1496 and Ltmp1497
	.uleb128 Ltmp1498-Lfunc_begin14         ;     jumps to Ltmp1498
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1499-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1500-Ltmp1499              ;   Call between Ltmp1499 and Ltmp1500
	.uleb128 Ltmp1501-Lfunc_begin14         ;     jumps to Ltmp1501
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1502-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1505-Ltmp1502              ;   Call between Ltmp1502 and Ltmp1505
	.uleb128 Ltmp1506-Lfunc_begin14         ;     jumps to Ltmp1506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1507-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Ltmp1512-Ltmp1507              ;   Call between Ltmp1507 and Ltmp1512
	.uleb128 Ltmp1513-Lfunc_begin14         ;     jumps to Ltmp1513
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1514-Lfunc_begin14         ; >> Call Site 7 <<
	.uleb128 Ltmp1515-Ltmp1514              ;   Call between Ltmp1514 and Ltmp1515
	.uleb128 Ltmp1550-Lfunc_begin14         ;     jumps to Ltmp1550
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1516-Lfunc_begin14         ; >> Call Site 8 <<
	.uleb128 Ltmp1517-Ltmp1516              ;   Call between Ltmp1516 and Ltmp1517
	.uleb128 Ltmp1518-Lfunc_begin14         ;     jumps to Ltmp1518
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1519-Lfunc_begin14         ; >> Call Site 9 <<
	.uleb128 Ltmp1520-Ltmp1519              ;   Call between Ltmp1519 and Ltmp1520
	.uleb128 Ltmp1550-Lfunc_begin14         ;     jumps to Ltmp1550
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1521-Lfunc_begin14         ; >> Call Site 10 <<
	.uleb128 Ltmp1522-Ltmp1521              ;   Call between Ltmp1521 and Ltmp1522
	.uleb128 Ltmp1523-Lfunc_begin14         ;     jumps to Ltmp1523
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1524-Lfunc_begin14         ; >> Call Site 11 <<
	.uleb128 Ltmp1527-Ltmp1524              ;   Call between Ltmp1524 and Ltmp1527
	.uleb128 Ltmp1528-Lfunc_begin14         ;     jumps to Ltmp1528
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1529-Lfunc_begin14         ; >> Call Site 12 <<
	.uleb128 Ltmp1534-Ltmp1529              ;   Call between Ltmp1529 and Ltmp1534
	.uleb128 Ltmp1535-Lfunc_begin14         ;     jumps to Ltmp1535
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1536-Lfunc_begin14         ; >> Call Site 13 <<
	.uleb128 Ltmp1539-Ltmp1536              ;   Call between Ltmp1536 and Ltmp1539
	.uleb128 Ltmp1540-Lfunc_begin14         ;     jumps to Ltmp1540
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1539-Lfunc_begin14         ; >> Call Site 14 <<
	.uleb128 Ltmp1541-Ltmp1539              ;   Call between Ltmp1539 and Ltmp1541
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1541-Lfunc_begin14         ; >> Call Site 15 <<
	.uleb128 Ltmp1542-Ltmp1541              ;   Call between Ltmp1541 and Ltmp1542
	.uleb128 Ltmp1550-Lfunc_begin14         ;     jumps to Ltmp1550
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1543-Lfunc_begin14         ; >> Call Site 16 <<
	.uleb128 Ltmp1544-Ltmp1543              ;   Call between Ltmp1543 and Ltmp1544
	.uleb128 Ltmp1545-Lfunc_begin14         ;     jumps to Ltmp1545
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1546-Lfunc_begin14         ; >> Call Site 17 <<
	.uleb128 Ltmp1549-Ltmp1546              ;   Call between Ltmp1546 and Ltmp1549
	.uleb128 Ltmp1550-Lfunc_begin14         ;     jumps to Ltmp1550
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1549-Lfunc_begin14         ; >> Call Site 18 <<
	.uleb128 Lfunc_end14-Ltmp1549           ;   Call between Ltmp1549 and Lfunc_end14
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
Ltmp1628:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1628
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
Lloh2115:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2116:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2117:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB45_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB45_17
; %bb.2:
Lloh2118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.458@PAGE
Lloh2119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.458@PAGEOFF]
Ltmp1551:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1552:
LBB45_3:
Lloh2120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.919@PAGE
Lloh2121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.919@PAGEOFF]
Ltmp1554:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1555:
; %bb.4:
	mov	x21, x0
LBB45_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh2122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.729@PAGE
Lloh2123:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.729@PAGEOFF]
Ltmp1557:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1558:
; %bb.6:
	mov	x23, x0
	cbz	x0, LBB45_15
; %bb.7:
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
LBB45_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB45_9 Depth 2
	mov	x25, #0                         ; =0x0
LBB45_9:                                ;   Parent Loop BB45_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB45_11
; %bb.10:                               ;   in Loop: Header=BB45_9 Depth=2
Ltmp1559:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1560:
LBB45_11:                               ;   in Loop: Header=BB45_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp1561:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp1562:
; %bb.12:                               ;   in Loop: Header=BB45_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB45_9
; %bb.13:                               ;   in Loop: Header=BB45_8 Depth=1
Ltmp1563:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1564:
; %bb.14:                               ;   in Loop: Header=BB45_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB45_8
LBB45_15:
Ltmp1565:
	mov	x0, x21
	bl	_objc_release
Ltmp1566:
; %bb.16:
Ltmp1567:
	mov	x0, x21
	bl	_objc_release
Ltmp1568:
LBB45_17:
Ltmp1569:
	mov	x0, x19
	bl	_objc_release
Ltmp1570:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh2124:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2125:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2126:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB45_20
; %bb.19:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
LBB45_20:
	bl	___stack_chk_fail
LBB45_21:
Ltmp1556:
	cmp	w1, #1
	b.ne	LBB45_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB45_5
LBB45_23:
Ltmp1553:
	cbz	w1, LBB45_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB45_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB45_3
LBB45_26:
Ltmp1571:
LBB45_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2115, Lloh2116, Lloh2117
	.loh AdrpLdr	Lloh2118, Lloh2119
	.loh AdrpLdr	Lloh2120, Lloh2121
	.loh AdrpLdr	Lloh2122, Lloh2123
	.loh AdrpLdrGotLdr	Lloh2124, Lloh2125, Lloh2126
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table45:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp1551-Lfunc_begin15         ;   Call between Lfunc_begin15 and Ltmp1551
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1551-Lfunc_begin15         ; >> Call Site 2 <<
	.uleb128 Ltmp1552-Ltmp1551              ;   Call between Ltmp1551 and Ltmp1552
	.uleb128 Ltmp1553-Lfunc_begin15         ;     jumps to Ltmp1553
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1554-Lfunc_begin15         ; >> Call Site 3 <<
	.uleb128 Ltmp1555-Ltmp1554              ;   Call between Ltmp1554 and Ltmp1555
	.uleb128 Ltmp1556-Lfunc_begin15         ;     jumps to Ltmp1556
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1555-Lfunc_begin15         ; >> Call Site 4 <<
	.uleb128 Ltmp1557-Ltmp1555              ;   Call between Ltmp1555 and Ltmp1557
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1557-Lfunc_begin15         ; >> Call Site 5 <<
	.uleb128 Ltmp1570-Ltmp1557              ;   Call between Ltmp1557 and Ltmp1570
	.uleb128 Ltmp1571-Lfunc_begin15         ;     jumps to Ltmp1571
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1570-Lfunc_begin15         ; >> Call Site 6 <<
	.uleb128 Lfunc_end15-Ltmp1570           ;   Call between Ltmp1570 and Lfunc_end15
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
Ltmp1629:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1629
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_probe_remote_hit_test
lCPI46_0:
	.quad	0x4069200000000000              ; double 201
lCPI46_1:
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
	cbz	x0, LBB46_5
; %bb.1:
Lloh2127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.449@PAGE
Lloh2128:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.449@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB46_5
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
	b.le	LBB46_6
; %bb.3:
Lloh2129:
	adrp	x8, _gBounds.0@PAGE
Lloh2130:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh2131:
	adrp	x8, _gBounds.1@PAGE
Lloh2132:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp1572:
	bl	_CGRectGetMidX
Ltmp1573:
; %bb.4:
	mov.16b	v8, v0
	b	LBB46_7
LBB46_5:
Lloh2133:
	adrp	x8, l__unnamed_cfstring_.931@PAGE
Lloh2134:
	add	x8, x8, l__unnamed_cfstring_.931@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB46_17
LBB46_6:
Lloh2135:
	adrp	x8, lCPI46_0@PAGE
Lloh2136:
	ldr	d8, [x8, lCPI46_0@PAGEOFF]
LBB46_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB46_10
; %bb.8:
Lloh2137:
	adrp	x8, _gBounds.0@PAGE
Lloh2138:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh2139:
	adrp	x8, _gBounds.1@PAGE
Lloh2140:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp1575:
	bl	_CGRectGetMidY
Ltmp1576:
; %bb.9:
	mov.16b	v1, v0
	b	LBB46_11
LBB46_10:
Lloh2141:
	adrp	x8, lCPI46_1@PAGE
Lloh2142:
	ldr	d1, [x8, lCPI46_1@PAGEOFF]
LBB46_11:
Lloh2143:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.932@PAGE
Lloh2144:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.932@PAGEOFF]
Ltmp1577:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1578:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB46_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh2145:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2146:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2147:
	adrp	x9, l_.str.942@PAGE
Lloh2148:
	add	x9, x9, l_.str.942@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh2149:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh2150:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	str	x9, [sp]
Lloh2151:
	adrp	x2, l__unnamed_cfstring_.941@PAGE
Lloh2152:
	add	x2, x2, l__unnamed_cfstring_.941@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	mov	w21, #0                         ; =0x0
	b	LBB46_16
LBB46_14:
Lloh2153:
	adrp	x8, l__unnamed_cfstring_.938@PAGE
Lloh2154:
	add	x8, x8, l__unnamed_cfstring_.938@PAGEOFF
	str	x8, [x21]
LBB46_15:
	mov	w21, #1                         ; =0x1
LBB46_16:
	mov	x0, x22
	bl	_objc_release
LBB46_17:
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
LBB46_18:
Ltmp1574:
	b	LBB46_20
LBB46_19:
Ltmp1579:
LBB46_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB46_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh2155:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2156:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh2158:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
Ltmp1580:
	str	x23, [sp]
Lloh2159:
	adrp	x2, l__unnamed_cfstring_.935@PAGE
Lloh2160:
	add	x2, x2, l__unnamed_cfstring_.935@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1581:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB46_15
LBB46_23:
Ltmp1582:
	mov	x23, x0
	bl	_objc_end_catch
LBB46_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2127, Lloh2128
	.loh AdrpLdr	Lloh2131, Lloh2132
	.loh AdrpAdrp	Lloh2129, Lloh2131
	.loh AdrpLdr	Lloh2129, Lloh2130
	.loh AdrpAdd	Lloh2133, Lloh2134
	.loh AdrpLdr	Lloh2135, Lloh2136
	.loh AdrpLdr	Lloh2139, Lloh2140
	.loh AdrpAdrp	Lloh2137, Lloh2139
	.loh AdrpLdr	Lloh2137, Lloh2138
	.loh AdrpLdr	Lloh2141, Lloh2142
	.loh AdrpLdr	Lloh2143, Lloh2144
	.loh AdrpAdd	Lloh2151, Lloh2152
	.loh AdrpLdr	Lloh2149, Lloh2150
	.loh AdrpAdd	Lloh2147, Lloh2148
	.loh AdrpLdr	Lloh2145, Lloh2146
	.loh AdrpAdd	Lloh2153, Lloh2154
	.loh AdrpAdd	Lloh2159, Lloh2160
	.loh AdrpLdr	Lloh2157, Lloh2158
	.loh AdrpAdrp	Lloh2155, Lloh2157
	.loh AdrpLdr	Lloh2155, Lloh2156
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table46:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp1572-Lfunc_begin16         ;   Call between Lfunc_begin16 and Ltmp1572
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1572-Lfunc_begin16         ; >> Call Site 2 <<
	.uleb128 Ltmp1573-Ltmp1572              ;   Call between Ltmp1572 and Ltmp1573
	.uleb128 Ltmp1574-Lfunc_begin16         ;     jumps to Ltmp1574
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1575-Lfunc_begin16         ; >> Call Site 3 <<
	.uleb128 Ltmp1578-Ltmp1575              ;   Call between Ltmp1575 and Ltmp1578
	.uleb128 Ltmp1579-Lfunc_begin16         ;     jumps to Ltmp1579
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1578-Lfunc_begin16         ; >> Call Site 4 <<
	.uleb128 Ltmp1580-Ltmp1578              ;   Call between Ltmp1578 and Ltmp1580
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1580-Lfunc_begin16         ; >> Call Site 5 <<
	.uleb128 Ltmp1581-Ltmp1580              ;   Call between Ltmp1580 and Ltmp1581
	.uleb128 Ltmp1582-Lfunc_begin16         ;     jumps to Ltmp1582
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1581-Lfunc_begin16         ; >> Call Site 6 <<
	.uleb128 Lfunc_end16-Ltmp1581           ;   Call between Ltmp1581 and Lfunc_end16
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
Ltmp1630:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1630
Lttbase16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_text_cache_clear
_sc_text_cache_clear:                   ; @sc_text_cache_clear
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
	mov	w19, #64                        ; =0x40
Lloh2161:
	adrp	x20, _gFontCache@PAGE
Lloh2162:
	add	x20, x20, _gFontCache@PAGEOFF
LBB47_1:                                ; =>This Inner Loop Header: Depth=1
	add	x21, x20, x19
	ldr	x0, [x21]
	cbz	x0, LBB47_3
; %bb.2:                                ;   in Loop: Header=BB47_1 Depth=1
	bl	_CFRelease
	str	xzr, [x21]
LBB47_3:                                ;   in Loop: Header=BB47_1 Depth=1
	add	x19, x19, #72
	cmp	x19, #1792
	b.ne	LBB47_1
; %bb.4:
Lloh2163:
	adrp	x19, _gLineCache@PAGE+512
Lloh2164:
	add	x19, x19, _gLineCache@PAGEOFF+512
	mov	w20, #192                       ; =0xc0
LBB47_5:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x19]
	cbz	x0, LBB47_7
; %bb.6:                                ;   in Loop: Header=BB47_5 Depth=1
	bl	_CFRelease
	str	xzr, [x19]
LBB47_7:                                ;   in Loop: Header=BB47_5 Depth=1
	add	x19, x19, #528
	subs	x20, x20, #1
	b.ne	LBB47_5
; %bb.8:
Lloh2165:
	adrp	x8, _gFontCount@PAGE
	str	wzr, [x8, _gFontCount@PAGEOFF]
Lloh2166:
	adrp	x8, _gLineCount@PAGE
	str	wzr, [x8, _gLineCount@PAGEOFF]
Lloh2167:
	adrp	x8, _gLineClock@PAGE
	str	wzr, [x8, _gLineClock@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh2161, Lloh2162
	.loh AdrpAdd	Lloh2163, Lloh2164
	.loh AdrpAdrp	Lloh2166, Lloh2167
	.loh AdrpAdrp	Lloh2165, Lloh2166
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function sc_remote_create_cgimage
lCPI48_0:
	.quad	8                               ; 0x8
	.quad	32                              ; 0x20
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_remote_create_cgimage:              ; @sc_remote_create_cgimage
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	sub	sp, sp, #496
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w27, -24
	.cfi_offset w28, -32
Lloh2168:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2169:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2170:
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	cbz	x3, LBB48_2
; %bb.1:
	add	x8, sp, #232
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x8, #64]
	stp	q0, q0, [x8, #96]
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #160]
	stp	q0, q0, [x8, #192]
	stp	q0, q0, [x8, #224]
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
	stp	x0, x1, [sp, #232]
Lloh2171:
	adrp	x9, lCPI48_0@PAGE
Lloh2172:
	ldr	q0, [x9, lCPI48_0@PAGEOFF]
	str	q0, [x8, #16]
	stp	x2, x3, [sp, #264]
	mov	w8, #16385                      ; =0x4001
	stp	x8, x4, [sp, #280]
Lloh2173:
	adrp	x0, l_.str.1042@PAGE
Lloh2174:
	add	x0, x0, l_.str.1042@PAGEOFF
	bl	_pump_fn
	add	x1, sp, #232
	mov	x3, sp
	mov	w2, #248                        ; =0xf8
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
	ldr	x8, [sp]
	cmp	w0, #0
	csel	x0, x8, xzr, eq
	b	LBB48_3
LBB48_2:
	mov	x0, #0                          ; =0x0
LBB48_3:
	ldur	x8, [x29, #-24]
Lloh2175:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2176:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2177:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB48_5
; %bb.4:
	add	sp, sp, #496
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #32             ; 16-byte Folded Reload
	retab
LBB48_5:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh2168, Lloh2169, Lloh2170
	.loh AdrpAdd	Lloh2173, Lloh2174
	.loh AdrpLdr	Lloh2171, Lloh2172
	.loh AdrpLdrGotLdr	Lloh2175, Lloh2176, Lloh2177
	.cfi_endproc
                                        ; -- End function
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
Lloh2178:
	adrp	x8, _gWin@PAGE
Lloh2179:
	ldr	x0, [x8, _gWin@PAGEOFF]
	adrp	x20, _gRoot@PAGE
	ldr	x8, [x20, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB49_2
; %bb.1:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB49_2:
Lloh2180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.458@PAGE
Lloh2181:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.458@PAGEOFF]
Ltmp1583:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1584:
LBB49_3:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp1586:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1587:
LBB49_4:
	ldr	x0, [x20, _gRoot@PAGEOFF]
	mov	w1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1631
	brk	#0xc471
Ltmp1631:
	b	_sc_disable_interaction_recursive
LBB49_5:
Ltmp1588:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB49_4
LBB49_6:
Ltmp1585:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB49_3
	.loh AdrpLdr	Lloh2178, Lloh2179
	.loh AdrpLdr	Lloh2180, Lloh2181
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table49:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase17-Lttbaseref17
Lttbaseref17:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp1583-Lfunc_begin17         ; >> Call Site 1 <<
	.uleb128 Ltmp1584-Ltmp1583              ;   Call between Ltmp1583 and Ltmp1584
	.uleb128 Ltmp1585-Lfunc_begin17         ;     jumps to Ltmp1585
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1586-Lfunc_begin17         ; >> Call Site 2 <<
	.uleb128 Ltmp1587-Ltmp1586              ;   Call between Ltmp1586 and Ltmp1587
	.uleb128 Ltmp1588-Lfunc_begin17         ;     jumps to Ltmp1588
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1587-Lfunc_begin17         ; >> Call Site 3 <<
	.uleb128 Lfunc_end17-Ltmp1587           ;   Call between Ltmp1587 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1632:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1632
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
	cbnz	x8, LBB50_8
; %bb.1:
	adrp	x20, _gDisplayLink@PAGE
	ldr	x0, [x20, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB50_4
; %bb.2:
Lloh2182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1044@PAGE
Lloh2183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1044@PAGEOFF]
Ltmp1589:
	bl	_objc_msgSend
Ltmp1590:
LBB50_3:
	ldr	x0, [x20, _gDisplayLink@PAGEOFF]
	str	xzr, [x20, _gDisplayLink@PAGEOFF]
	bl	_objc_release
	ldr	x8, [x23, _gFallbackTimer@PAGEOFF]
	cbnz	x8, LBB50_7
LBB50_4:
Lloh2184:
	adrp	x8, _gUseTimerDriver@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gUseTimerDriver@PAGEOFF]
Lloh2185:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh2186:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2187:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh2188:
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
	cbz	x21, LBB50_6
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
Lloh2189:
	adrp	x0, ___block_literal_global@PAGE
Lloh2190:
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
LBB50_6:
	mov	x0, x20
	bl	_objc_release
LBB50_7:
Lloh2191:
	adrp	x8, l__unnamed_cfstring_.1050@PAGE
Lloh2192:
	add	x8, x8, l__unnamed_cfstring_.1050@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh2193:
	adrp	x0, l__unnamed_cfstring_.1047@PAGE
Lloh2194:
	add	x0, x0, l__unnamed_cfstring_.1047@PAGEOFF
	bl	_rl_log
LBB50_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1633
	brk	#0xc471
Ltmp1633:
	b	_objc_release
LBB50_9:
Ltmp1591:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB50_3
	.loh AdrpLdr	Lloh2182, Lloh2183
	.loh AdrpLdrGot	Lloh2187, Lloh2188
	.loh AdrpAdrp	Lloh2185, Lloh2186
	.loh AdrpAdrp	Lloh2184, Lloh2185
	.loh AdrpAdd	Lloh2189, Lloh2190
	.loh AdrpAdd	Lloh2193, Lloh2194
	.loh AdrpAdd	Lloh2191, Lloh2192
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table50:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase18-Lttbaseref18
Lttbaseref18:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Lfunc_begin18-Lfunc_begin18    ; >> Call Site 1 <<
	.uleb128 Ltmp1589-Lfunc_begin18         ;   Call between Lfunc_begin18 and Ltmp1589
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1589-Lfunc_begin18         ; >> Call Site 2 <<
	.uleb128 Ltmp1590-Ltmp1589              ;   Call between Ltmp1589 and Ltmp1590
	.uleb128 Ltmp1591-Lfunc_begin18         ;     jumps to Ltmp1591
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1590-Lfunc_begin18         ; >> Call Site 3 <<
	.uleb128 Lfunc_end18-Ltmp1590           ;   Call between Ltmp1590 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1634:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1634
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
	.p2align	2                               ; -- Begin function sc_apply_capture_protection.cold.1
_sc_apply_capture_protection.cold.1:    ; @sc_apply_capture_protection.cold.1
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
	adrp	x8, _gCaptureWinSetter@PAGE
	strb	wzr, [x8, _gCaptureWinSetter@PAGEOFF]
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1635
	brk	#0xc471
Ltmp1635:
	b	_objc_end_catch
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_apply_capture_protection.cold.2
_sc_apply_capture_protection.cold.2:    ; @sc_apply_capture_protection.cold.2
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
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1636
	brk	#0xc471
Ltmp1636:
	b	_objc_end_catch
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_apply_capture_protection.cold.3
_sc_apply_capture_protection.cold.3:    ; @sc_apply_capture_protection.cold.3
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
	adrp	x8, _gCaptureLayerSetter@PAGE
	strb	wzr, [x8, _gCaptureLayerSetter@PAGEOFF]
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

	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.asciz	"auto"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.51
l__unnamed_cfstring_.51:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.50
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gCaptureMethodHint,8,3 ; @gCaptureMethodHint
	.section	__TEXT,__cstring,cstring_literals
l_.str.53:                              ; @.str.53
	.asciz	"[scriptcanvas] captureProtectionMethod=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.54
l__unnamed_cfstring_.54:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.53
	.quad	41                              ; 0x29

.zerofill __DATA,__bss,_gOwner,8,3      ; @gOwner
	.section	__TEXT,__cstring,cstring_literals
l_.str.56:                              ; @.str.56
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.57
l__unnamed_cfstring_.57:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.56
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.asciz	"not injected: tap Inject on the Log tab first"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.60
l__unnamed_cfstring_.60:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.59
	.quad	45                              ; 0x2d

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.62:                              ; @.str.62
	.asciz	"overlay window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.63
l__unnamed_cfstring_.63:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.62
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.65:                              ; @.str.65
	.asciz	"native canvas setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.66
l__unnamed_cfstring_.66:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.65
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_gShown,1,0      ; @gShown
.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

.zerofill __DATA,__bss,_gUseTimerDriver,1,0 ; @gUseTimerDriver
.zerofill __DATA,__bss,_gDisplayLink,8,3 ; @gDisplayLink
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"setPaused:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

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
.zerofill __DATA,__bss,_gCaptureMethod,256,0 ; @gCaptureMethod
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
l_.str.72:                              ; @.str.72
	.asciz	"overlay is not shown (call overlay.show first)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.73
l__unnamed_cfstring_.73:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.72
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.75:                              ; @.str.75
	.asciz	"scene is empty"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.76
l__unnamed_cfstring_.76:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.75
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.78:                              ; @.str.78
	.asciz	"scene too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.79
l__unnamed_cfstring_.79:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.78
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.81:                              ; @.str.81
	.asciz	"scene too large (%lu bytes > %u)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.82
l__unnamed_cfstring_.82:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.81
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.85:               ; @OBJC_METH_VAR_NAME_.85
	.asciz	"dataUsingEncoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.86
_OBJC_SELECTOR_REFERENCES_.86:
	.quad	l_OBJC_METH_VAR_NAME_.85

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.87"
_OBJC_CLASSLIST_REFERENCES_$_.87:
	.quad	_OBJC_CLASS_$_NSJSONSerialization

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"JSONObjectWithData:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.90"
_OBJC_CLASSLIST_REFERENCES_$_.90:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"invalid scene JSON: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"localizedDescription"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__cstring,cstring_literals
l_.str.97:                              ; @.str.97
	.asciz	"not an object"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.98
l__unnamed_cfstring_.98:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.97
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.100:                             ; @.str.100
	.asciz	"ops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.100
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.104"
_OBJC_CLASSLIST_REFERENCES_$_.104:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__cstring,cstring_literals
l_.str.106:                             ; @.str.106
	.asciz	"scene ops must be an array"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.107
l__unnamed_cfstring_.107:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.106
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"scene has too many ops (%lu > %u)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	33                              ; 0x21

.zerofill __DATA,__bss,_gPendingScene,8,3 ; @gPendingScene
.zerofill __DATA,__bss,_gPendingGen,4,2 ; @gPendingGen
	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"HTML too large (max 512 KiB)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	28                              ; 0x1c

.zerofill __DATA,__bss,_script_canvas_load_html.logged,1,2 ; @script_canvas_load_html.logged
	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"[scriptcanvas] loadHTML: custom HTML is ignored by the native CoreGraphics renderer (API kept for compatibility)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	112                             ; 0x70

	.section	__TEXT,__cstring,cstring_literals
l_.str.120:                             ; @.str.120
	.asciz	"script too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.121
l__unnamed_cfstring_.121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.120
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gEvalIgnores,4,2 ; @gEvalIgnores
	.section	__TEXT,__cstring,cstring_literals
l_.str.123:                             ; @.str.123
	.asciz	"[scriptcanvas] eval: JavaScript evaluation is a no-op in the native renderer (API kept for compatibility)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.124
l__unnamed_cfstring_.124:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.123
	.quad	105                             ; 0x69

.zerofill __DATA,__bss,_gTitleLast,8,3  ; @gTitleLast
.zerofill __DATA,__bss,_gLastTitleChange,8,3 ; @gLastTitleChange
	.section	__TEXT,__cstring,cstring_literals
l_.str.126:                             ; @.str.126
	.asciz	"deviceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.127
l__unnamed_cfstring_.127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.126
	.quad	17                              ; 0x11

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.128"
_OBJC_CLASSLIST_REFERENCES_$_.128:
	.quad	_OBJC_CLASS_$_NSNumber

.zerofill __DATA,__bss,_gDevOrientRaw,4,2 ; @gDevOrientRaw
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.129:              ; @OBJC_METH_VAR_NAME_.129
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.130
_OBJC_SELECTOR_REFERENCES_.130:
	.quad	l_OBJC_METH_VAR_NAME_.129

	.section	__TEXT,__cstring,cstring_literals
l_.str.132:                             ; @.str.132
	.asciz	"statusBarOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.133
l__unnamed_cfstring_.133:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.132
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gStatusBarOrientRaw,4,2 ; @gStatusBarOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"sceneOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gSceneOrientRaw,4,2 ; @gSceneOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.139
l__unnamed_cfstring_.139:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.138
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_gActiveOrientRaw,4,2 ; @gActiveOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.141:                             ; @.str.141
	.asciz	"fbsOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gFbsOrientRaw,4,2 ; @gFbsOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.147:                             ; @.str.147
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.148
l__unnamed_cfstring_.148:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.147
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.153
_OBJC_SELECTOR_REFERENCES_.153:
	.quad	l_OBJC_METH_VAR_NAME_.152

	.section	__TEXT,__cstring,cstring_literals
l_.str.155:                             ; @.str.155
	.asciz	"windowHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.156
l__unnamed_cfstring_.156:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.155
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"logicalWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.159
l__unnamed_cfstring_.159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.158
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.161:                             ; @.str.161
	.asciz	"logicalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.162
l__unnamed_cfstring_.162:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.161
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.164:                             ; @.str.164
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.167:                             ; @.str.167
	.asciz	"renderer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.168
l__unnamed_cfstring_.168:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.167
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"native"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

.zerofill __DATA,__bss,_gTitleSeen,1,0  ; @gTitleSeen
.zerofill __DATA,__bss,_gTitleReady,1,0 ; @gTitleReady
.zerofill __DATA,__bss,_gDrawClearMs,8,3 ; @gDrawClearMs
.zerofill __DATA,__bss,_gDrawRenderMs,8,3 ; @gDrawRenderMs
.zerofill __DATA,__bss,_gDrawPresentMs,8,3 ; @gDrawPresentMs
.zerofill __DATA,__bss,_gSlotHasImages,1,0 ; @gSlotHasImages
	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gRenderScale
_gRenderScale:
	.quad	0x3ff0000000000000              ; double 1

.zerofill __DATA,__bss,_gBufW,4,2       ; @gBufW
.zerofill __DATA,__bss,_gBufH,4,2       ; @gBufH
.zerofill __DATA,__bss,_gPresentCalls,8,3 ; @gPresentCalls
.zerofill __DATA,__bss,_gLegacyPresentCalls,8,3 ; @gLegacyPresentCalls
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"stringWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.section	__TEXT,__cstring,cstring_literals
l_.str.177:                             ; @.str.177
	.asciz	"shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.178
l__unnamed_cfstring_.178:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.177
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.180:                             ; @.str.180
	.asciz	"ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.181
l__unnamed_cfstring_.181:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.180
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"titleSeen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.184
l__unnamed_cfstring_.184:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.183
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"mode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.187
l__unnamed_cfstring_.187:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.186
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"rendererMode"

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
	.asciz	"driver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"timer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"CADisplayLink"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.201:                             ; @.str.201
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.202
l__unnamed_cfstring_.202:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.201
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.204:                             ; @.str.204
	.asciz	"htmlMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.205
l__unnamed_cfstring_.205:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.204
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.207:                             ; @.str.207
	.asciz	"custom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.208
l__unnamed_cfstring_.208:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.207
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.210:                             ; @.str.210
	.asciz	"default"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.211
l__unnamed_cfstring_.211:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.210
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.213:                             ; @.str.213
	.asciz	"htmlIgnored"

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
	.asciz	"recording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.217
l__unnamed_cfstring_.217:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.216
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.219:                             ; @.str.219
	.asciz	"recordMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.220
l__unnamed_cfstring_.220:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.219
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.222:                             ; @.str.222
	.asciz	"hiddenForRecording"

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
	.asciz	"visible"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.226
l__unnamed_cfstring_.226:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.225
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.228:                             ; @.str.228
	.asciz	"recordMethod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.229
l__unnamed_cfstring_.229:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.228
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.231:                             ; @.str.231
	.asciz	"UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+layer.hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.232
l__unnamed_cfstring_.232:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.231
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.234:                             ; @.str.234
	.asciz	"captureObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.235
l__unnamed_cfstring_.235:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.234
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gCaptureObserverRegistered,1,0 ; @gCaptureObserverRegistered
	.section	__TEXT,__cstring,cstring_literals
l_.str.237:                             ; @.str.237
	.asciz	"captureProtection"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.238
l__unnamed_cfstring_.238:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.237
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.240:                             ; @.str.240
	.asciz	"captureProtected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.241
l__unnamed_cfstring_.241:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.240
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.243:                             ; @.str.243
	.asciz	"captureMethod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.244
l__unnamed_cfstring_.244:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.243
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.246:                             ; @.str.246
	.asciz	"captureCandidates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.247
l__unnamed_cfstring_.247:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.246
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.249:                             ; @.str.249
	.asciz	"captureMethodHint"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.250
l__unnamed_cfstring_.250:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.249
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.252:                             ; @.str.252
	.asciz	"captureReparented"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.253
l__unnamed_cfstring_.253:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.252
	.quad	17                              ; 0x11

.zerofill __DATA,__bss,_gCaptureReparented,1,0 ; @gCaptureReparented
	.section	__TEXT,__cstring,cstring_literals
l_.str.255:                             ; @.str.255
	.asciz	"captureTextField"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.256
l__unnamed_cfstring_.256:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.255
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gSecureField,8,3 ; @gSecureField
	.section	__TEXT,__cstring,cstring_literals
l_.str.258:                             ; @.str.258
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.259
l__unnamed_cfstring_.259:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.258
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.261:                             ; @.str.261
	.asciz	"title"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.262
l__unnamed_cfstring_.262:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.261
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.264:                             ; @.str.264
	.asciz	"fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.265
l__unnamed_cfstring_.265:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.264
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.267:                             ; @.str.267
	.asciz	"drawFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.268
l__unnamed_cfstring_.268:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.267
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.270:                             ; @.str.270
	.asciz	"targetFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.271
l__unnamed_cfstring_.271:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.270
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.273:                             ; @.str.273
	.asciz	"preferredFrameRateRange"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.274
l__unnamed_cfstring_.274:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.273
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.276:                             ; @.str.276
	.asciz	"min"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.277
l__unnamed_cfstring_.277:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.276
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.278:              ; @OBJC_METH_VAR_NAME_.278
	.asciz	"numberWithFloat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.279
_OBJC_SELECTOR_REFERENCES_.279:
	.quad	l_OBJC_METH_VAR_NAME_.278

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"max"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.284:                             ; @.str.284
	.asciz	"preferred"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.285
l__unnamed_cfstring_.285:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.284
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"selector"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.293:                             ; @.str.293
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.294
l__unnamed_cfstring_.294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.293
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.296:                             ; @.str.296
	.asciz	"renderRotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.297
l__unnamed_cfstring_.297:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.296
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.299:                             ; @.str.299
	.asciz	"rendererScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.300
l__unnamed_cfstring_.300:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.299
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.302:                             ; @.str.302
	.asciz	"renderScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.303
l__unnamed_cfstring_.303:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.302
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"pixelWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.308:                             ; @.str.308
	.asciz	"pixelHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.311:                             ; @.str.311
	.asciz	"stride"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.312
l__unnamed_cfstring_.312:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.311
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gBufStride,4,2  ; @gBufStride
	.section	__TEXT,__cstring,cstring_literals
l_.str.314:                             ; @.str.314
	.asciz	"slotCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.315
l__unnamed_cfstring_.315:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.314
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.316:                             ; @.str.316
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.316
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.318:                             ; @.str.318
	.asciz	"presentMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.319
l__unnamed_cfstring_.319:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.318
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.321:                             ; @.str.321
	.asciz	"zeroCopySharedCGImage"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.322
l__unnamed_cfstring_.322:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.321
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.324:                             ; @.str.324
	.asciz	"legacyCGBitmapCopy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.325
l__unnamed_cfstring_.325:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.324
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.327:                             ; @.str.327
	.asciz	"remoteCallsPerFrame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.328
l__unnamed_cfstring_.328:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.327
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.330:                             ; @.str.330
	.asciz	"presentCalls"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.331
l__unnamed_cfstring_.331:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.330
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.333:                             ; @.str.333
	.asciz	"legacyPresentCalls"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.334
l__unnamed_cfstring_.334:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.333
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.336:                             ; @.str.336
	.asciz	"drawMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.337
l__unnamed_cfstring_.337:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.336
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.339:                             ; @.str.339
	.asciz	"clearMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.340
l__unnamed_cfstring_.340:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.339
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.342:                             ; @.str.342
	.asciz	"renderMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.343
l__unnamed_cfstring_.343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.342
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.345:                             ; @.str.345
	.asciz	"presentMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.346
l__unnamed_cfstring_.346:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.345
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.348:                             ; @.str.348
	.asciz	"sceneParseMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.349
l__unnamed_cfstring_.349:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.348
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.351:                             ; @.str.351
	.asciz	"lastSceneParseMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.352
l__unnamed_cfstring_.352:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.351
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.354:                             ; @.str.354
	.asciz	"textCache"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.355
l__unnamed_cfstring_.355:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.354
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.357:                             ; @.str.357
	.asciz	"fonts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.358
l__unnamed_cfstring_.358:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.357
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gFontCount,4,2  ; @gFontCount
	.section	__TEXT,__cstring,cstring_literals
l_.str.360:                             ; @.str.360
	.asciz	"lines"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.361
l__unnamed_cfstring_.361:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.360
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gLineCount,4,2  ; @gLineCount
	.section	__TEXT,__cstring,cstring_literals
l_.str.363:                             ; @.str.363
	.asciz	"viewport"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.364
l__unnamed_cfstring_.364:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.363
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.366:                             ; @.str.366
	.asciz	"innerWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.367
l__unnamed_cfstring_.367:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.366
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gViewW,8,3      ; @gViewW
	.section	__TEXT,__cstring,cstring_literals
l_.str.369:                             ; @.str.369
	.asciz	"innerHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.370
l__unnamed_cfstring_.370:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.369
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gViewH,8,3      ; @gViewH
	.section	__TEXT,__cstring,cstring_literals
l_.str.372:                             ; @.str.372
	.asciz	"dpr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.373
l__unnamed_cfstring_.373:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.372
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDpr,8,3        ; @gDpr
	.section	__TEXT,__cstring,cstring_literals
l_.str.375:                             ; @.str.375
	.asciz	"visualViewportOffsetTop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.376
l__unnamed_cfstring_.376:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.375
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.378:                             ; @.str.378
	.asciz	"visualViewportOffsetLeft"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.379
l__unnamed_cfstring_.379:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.378
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.381:                             ; @.str.381
	.asciz	"visualViewportHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.382
l__unnamed_cfstring_.382:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.381
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gVH,8,3         ; @gVH
	.section	__TEXT,__cstring,cstring_literals
l_.str.384:                             ; @.str.384
	.asciz	"pushes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.385
l__unnamed_cfstring_.385:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.384
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.386:              ; @OBJC_METH_VAR_NAME_.386
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.387
_OBJC_SELECTOR_REFERENCES_.387:
	.quad	l_OBJC_METH_VAR_NAME_.386

	.section	__TEXT,__cstring,cstring_literals
l_.str.389:                             ; @.str.389
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.390
l__unnamed_cfstring_.390:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.389
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.392:                             ; @.str.392
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.393
l__unnamed_cfstring_.393:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.392
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.395:                             ; @.str.395
	.asciz	"last_send_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.396
l__unnamed_cfstring_.396:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.395
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.398:                             ; @.str.398
	.asciz	"last_send_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.399
l__unnamed_cfstring_.399:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.398
	.quad	16                              ; 0x10

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.401
l__unnamed_nsconstantintegernumber_.401:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.316
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.403:                             ; @.str.403
	.asciz	"last_drop_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.404
l__unnamed_cfstring_.404:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.403
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.406:                             ; @.str.406
	.asciz	"last_drop_reason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.407
l__unnamed_cfstring_.407:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.406
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.409:                             ; @.str.409
	.asciz	"backpressured"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.410
l__unnamed_cfstring_.410:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.409
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.412:                             ; @.str.412
	.asciz	"probe_sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.413
l__unnamed_cfstring_.413:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.412
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.415:                             ; @.str.415
	.asciz	"backpressure_drops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.416
l__unnamed_cfstring_.416:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.415
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.418:                             ; @.str.418
	.asciz	"max_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.419
l__unnamed_cfstring_.419:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.418
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4054000000000000              ; double 80

	.section	__TEXT,__cstring,cstring_literals
l_.str.421:                             ; @.str.421
	.asciz	"probe_interval_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.422
l__unnamed_cfstring_.422:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.421
	.quad	17                              ; 0x11

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.424
l__unnamed_nsconstantdoublenumber_.424:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4087700000000000              ; double 750

	.section	__TEXT,__cstring,cstring_literals
l_.str.426:                             ; @.str.426
	.asciz	"last_scene_bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.427
l__unnamed_cfstring_.427:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.426
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.428:              ; @OBJC_METH_VAR_NAME_.428
	.asciz	"numberWithLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.429
_OBJC_SELECTOR_REFERENCES_.429:
	.quad	l_OBJC_METH_VAR_NAME_.428

	.section	__TEXT,__cstring,cstring_literals
l_.str.431:                             ; @.str.431
	.asciz	"title_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.432
l__unnamed_cfstring_.432:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.431
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.434:                             ; @.str.434
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.435
l__unnamed_cfstring_.435:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.434
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.437:                             ; @.str.437
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.438
l__unnamed_cfstring_.438:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.437
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.440:                             ; @.str.440
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.441
l__unnamed_cfstring_.441:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.440
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gLayer,8,3      ; @gLayer
.zerofill __DATA,__bss,_gFallbackTimer,8,3 ; @gFallbackTimer
.zerofill __DATA,__bss,_gWinRemoteClass,8,3 ; @gWinRemoteClass
.zerofill __DATA,__bss,_gWinHitTestTarget,8,3 ; @gWinHitTestTarget
.zerofill __DATA,__bss,_gActiveScene,8,3 ; @gActiveScene
.zerofill __DATA,__bss,_gScreenRemote,8,3 ; @gScreenRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.442:                             ; @.str.442
	.asciz	"isCaptured"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gExecLock
_gExecLock:
	.quad	850045863                       ; 0x32aaaba7
	.space	56

	.section	__TEXT,__cstring,cstring_literals
l_.str.444:                             ; @.str.444
	.asciz	"[scriptcanvas] screen capture state: isCaptured=%d recordMode=%@ hiddenForRecording=%d method=UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+layer.hidden observer=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.445
l__unnamed_cfstring_.445:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.444
	.quad	176                             ; 0xb0

.zerofill __DATA,__bss,_gLayerRemote,8,3 ; @gLayerRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.446:                             ; @.str.446
	.asciz	"setHidden:"

l_.str.447:                             ; @.str.447
	.asciz	"setContents:"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.448:              ; @OBJC_METH_VAR_NAME_.448
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.449
_OBJC_SELECTOR_REFERENCES_.449:
	.quad	l_OBJC_METH_VAR_NAME_.448

.zerofill __DATA,__bss,_gCaptureWinSetter,72,0 ; @gCaptureWinSetter
.zerofill __DATA,__bss,_gCaptureLayerSetter,72,0 ; @gCaptureLayerSetter
.zerofill __DATA,__bss,_gCaptureUsedFilters,1,0 ; @gCaptureUsedFilters
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.450:              ; @OBJC_METH_VAR_NAME_.450
	.asciz	"setFilters:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.451
_OBJC_SELECTOR_REFERENCES_.451:
	.quad	l_OBJC_METH_VAR_NAME_.450

.zerofill __DATA,__bss,_gCaptureUsedField,1,0 ; @gCaptureUsedField
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.452"
_OBJC_CLASSLIST_REFERENCES_$_.452:
	.quad	_OBJC_CLASS_$_UITextField

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.453:              ; @OBJC_METH_VAR_NAME_.453
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.454
_OBJC_SELECTOR_REFERENCES_.454:
	.quad	l_OBJC_METH_VAR_NAME_.453

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.455:              ; @OBJC_METH_VAR_NAME_.455
	.asciz	"setSecureTextEntry:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.456
_OBJC_SELECTOR_REFERENCES_.456:
	.quad	l_OBJC_METH_VAR_NAME_.455

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.457:              ; @OBJC_METH_VAR_NAME_.457
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.458
_OBJC_SELECTOR_REFERENCES_.458:
	.quad	l_OBJC_METH_VAR_NAME_.457

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.459:              ; @OBJC_METH_VAR_NAME_.459
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.460
_OBJC_SELECTOR_REFERENCES_.460:
	.quad	l_OBJC_METH_VAR_NAME_.459

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.461"
_OBJC_CLASSLIST_REFERENCES_$_.461:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.462:              ; @OBJC_METH_VAR_NAME_.462
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.463
_OBJC_SELECTOR_REFERENCES_.463:
	.quad	l_OBJC_METH_VAR_NAME_.462

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.464:              ; @OBJC_METH_VAR_NAME_.464
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.465
_OBJC_SELECTOR_REFERENCES_.465:
	.quad	l_OBJC_METH_VAR_NAME_.464

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.466:              ; @OBJC_METH_VAR_NAME_.466
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.467
_OBJC_SELECTOR_REFERENCES_.467:
	.quad	l_OBJC_METH_VAR_NAME_.466

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.468:              ; @OBJC_METH_VAR_NAME_.468
	.asciz	"setTintColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.469
_OBJC_SELECTOR_REFERENCES_.469:
	.quad	l_OBJC_METH_VAR_NAME_.468

	.section	__TEXT,__cstring,cstring_literals
l_.str.471:                             ; @.str.471
	.asciz	" "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.472
l__unnamed_cfstring_.472:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.471
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.473:              ; @OBJC_METH_VAR_NAME_.473
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.474
_OBJC_SELECTOR_REFERENCES_.474:
	.quad	l_OBJC_METH_VAR_NAME_.473

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.475"
_OBJC_CLASSLIST_REFERENCES_$_.475:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.476:              ; @OBJC_METH_VAR_NAME_.476
	.asciz	"setInputView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.477
_OBJC_SELECTOR_REFERENCES_.477:
	.quad	l_OBJC_METH_VAR_NAME_.476

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.478:              ; @OBJC_METH_VAR_NAME_.478
	.asciz	"setInputAccessoryView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.479
_OBJC_SELECTOR_REFERENCES_.479:
	.quad	l_OBJC_METH_VAR_NAME_.478

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.480:              ; @OBJC_METH_VAR_NAME_.480
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.481
_OBJC_SELECTOR_REFERENCES_.481:
	.quad	l_OBJC_METH_VAR_NAME_.480

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.482:              ; @OBJC_METH_VAR_NAME_.482
	.asciz	"layoutIfNeeded"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.483
_OBJC_SELECTOR_REFERENCES_.483:
	.quad	l_OBJC_METH_VAR_NAME_.482

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.484:              ; @OBJC_METH_VAR_NAME_.484
	.asciz	"becomeFirstResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.485
_OBJC_SELECTOR_REFERENCES_.485:
	.quad	l_OBJC_METH_VAR_NAME_.484

.zerofill __DATA,__bss,_gCaptureFieldInfo,160,0 ; @gCaptureFieldInfo
	.section	__TEXT,__cstring,cstring_literals
l_.str.486:                             ; @.str.486
	.asciz	"secureUITextField(frame=%.0fx%.0f,firstResponder=%d,inputView=empty)"

l_.str.488:                             ; @.str.488
	.asciz	"[scriptcanvas] capture step: %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.489
l__unnamed_cfstring_.489:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.488
	.quad	31                              ; 0x1f

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.490:              ; @OBJC_METH_VAR_NAME_.490
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.491
_OBJC_SELECTOR_REFERENCES_.491:
	.quad	l_OBJC_METH_VAR_NAME_.490

	.section	__TEXT,__cstring,cstring_literals
l_.str.492:                             ; @.str.492
	.asciz	"superlayer"

l_.str.493:                             ; @.str.493
	.asciz	"sublayers"

l_.str.494:                             ; @.str.494
	.asciz	"firstObject"

l_.str.495:                             ; @.str.495
	.asciz	"addSublayer:"

.zerofill __DATA,__bss,_gRootLayerRemote,8,3 ; @gRootLayerRemote
.zerofill __DATA,__bss,_gFieldLayerRemote,8,3 ; @gFieldLayerRemote
l_.str.497:                             ; @.str.497
	.asciz	"[scriptcanvas] capture step: layerReparent ok (winSuper=0x%llx fieldLayer=0x%llx canvas=0x%llx rootLayer=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.498
l__unnamed_cfstring_.498:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.497
	.quad	112                             ; 0x70

	.section	__TEXT,__cstring,cstring_literals
l_.str.500:                             ; @.str.500
	.asciz	"[scriptcanvas] capture step: layerReparent skipped (winLayer=0x%llx winSuper=0x%llx fieldLayer=0x%llx canvas=0x%llx rootLayer=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.501
l__unnamed_cfstring_.501:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.500
	.quad	133                             ; 0x85

	.section	__TEXT,__cstring,cstring_literals
l_.str.503:                             ; @.str.503
	.asciz	"[scriptcanvas] capture step: secure UITextField failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.504
l__unnamed_cfstring_.504:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.503
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.506:                             ; @.str.506
	.asciz	"[scriptcanvas] capture step: layerReparent restored"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.507
l__unnamed_cfstring_.507:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.506
	.quad	51                              ; 0x33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.508:              ; @OBJC_METH_VAR_NAME_.508
	.asciz	"resignFirstResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.509
_OBJC_SELECTOR_REFERENCES_.509:
	.quad	l_OBJC_METH_VAR_NAME_.508

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.510:              ; @OBJC_METH_VAR_NAME_.510
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.511
_OBJC_SELECTOR_REFERENCES_.511:
	.quad	l_OBJC_METH_VAR_NAME_.510

	.section	__TEXT,__cstring,cstring_literals
l_.str.513:                             ; @.str.513
	.asciz	"[scriptcanvas] capture protection disabled -> normal rendering (method=none)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.514
l__unnamed_cfstring_.514:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.513
	.quad	76                              ; 0x4c

	.section	__TEXT,__cstring,cstring_literals
l_.str.516:                             ; @.str.516
	.asciz	"secure"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.517
l__unnamed_cfstring_.517:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.516
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.519:                             ; @.str.519
	.asciz	"_setsecure:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.520
l__unnamed_cfstring_.520:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.519
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.522:                             ; @.str.522
	.asciz	"all"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.523
l__unnamed_cfstring_.523:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.522
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.525:                             ; @.str.525
	.asciz	"layersecure"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.526
l__unnamed_cfstring_.526:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.525
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.528:                             ; @.str.528
	.asciz	"layer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.529
l__unnamed_cfstring_.529:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.528
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.531:                             ; @.str.531
	.asciz	"textfield"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.532
l__unnamed_cfstring_.532:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.531
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.534:                             ; @.str.534
	.asciz	"securetextfield"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.535
l__unnamed_cfstring_.535:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.534
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.537:                             ; @.str.537
	.asciz	"filters"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.538
l__unnamed_cfstring_.538:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.537
	.quad	7                               ; 0x7

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @kCapBoolSetters
_kCapBoolSetters:
	.quad	l_.str.607
	.quad	l_.str.608
	.quad	l_.str.614
	.quad	l_.str.615
	.quad	l_.str.625
	.quad	l_.str.626
	.quad	l_.str.629
	.quad	l_.str.630
	.quad	l_.str.633
	.quad	l_.str.634
	.quad	l_.str.645
	.quad	l_.str.646
	.quad	l_.str.657
	.quad	l_.str.658
	.quad	l_.str.678
	.quad	l_.str.679
	.quad	l_.str.676
	.quad	l_.str.677
	.quad	l_.str.698
	.quad	l_.str.699

	.section	__TEXT,__cstring,cstring_literals
l_.str.539:                             ; @.str.539
	.asciz	"respondsToSelector:"

l_.str.540:                             ; @.str.540
	.asciz	"isSecure"

l_.str.541:                             ; @.str.541
	.asciz	"_isSecure"

l_.str.542:                             ; @.str.542
	.asciz	"UIWindow.%s(verified=%d)"

l_.str.544:                             ; @.str.544
	.asciz	"[scriptcanvas] capture step: %s (note: verified=getter value, NOT capture exclusion; testing textfield/reparent too)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.545
l__unnamed_cfstring_.545:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.544
	.quad	116                             ; 0x74

	.section	__TEXT,__cstring,cstring_literals
l_.str.546:                             ; @.str.546
	.asciz	"CALayer.%s"

l_.str.547:                             ; @.str.547
	.asciz	"secureUITextField"

l_.str.548:                             ; @.str.548
	.asciz	"layerReparent"

l_.str.549:                             ; @.str.549
	.asciz	"layerReparentSKIPPED"

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.517

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.550:                             ; @.str.550
	.asciz	"CALayer.filters=[secure]"

l_.str.552:                             ; @.str.552
	.asciz	"[scriptcanvas] capture step: CALayer.filters=[secure] applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.553
l__unnamed_cfstring_.553:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.552
	.quad	61                              ; 0x3d

	.section	__TEXT,__cstring,cstring_literals
l_.str.555:                             ; @.str.555
	.asciz	"[scriptcanvas] capture step: CALayer.filters=[secure] failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.556
l__unnamed_cfstring_.556:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.555
	.quad	64                              ; 0x40

	.section	__TEXT,__cstring,cstring_literals
l_.str.557:                             ; @.str.557
	.asciz	"none (fallback: normal rendering)"

l_.str.559:                             ; @.str.559
	.asciz	"[scriptcanvas] capture protection %s: active=%d hint=%s method=%s verified=%d candidates=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.560
l__unnamed_cfstring_.560:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.559
	.quad	91                              ; 0x5b

	.section	__TEXT,__cstring,cstring_literals
l_.str.561:                             ; @.str.561
	.asciz	"applied"

l_.str.562:                             ; @.str.562
	.asciz	"fallback-normal"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.563:              ; @OBJC_METH_VAR_NAME_.563
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.564
_OBJC_SELECTOR_REFERENCES_.564:
	.quad	l_OBJC_METH_VAR_NAME_.563

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.565:              ; @OBJC_METH_VAR_NAME_.565
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.566
_OBJC_SELECTOR_REFERENCES_.566:
	.quad	l_OBJC_METH_VAR_NAME_.565

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.567"
_OBJC_CLASSLIST_REFERENCES_$_.567:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.568:              ; @OBJC_METH_VAR_NAME_.568
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.569
_OBJC_SELECTOR_REFERENCES_.569:
	.quad	l_OBJC_METH_VAR_NAME_.568

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @kCapProbe
_kCapProbe:
	.quad	l_.str.607
	.quad	l_.str.608
	.quad	l_.str.540
	.quad	l_.str.541
	.quad	l_.str.609
	.quad	l_.str.610
	.quad	l_.str.611
	.quad	l_.str.612
	.quad	l_.str.613
	.quad	l_.str.614
	.quad	l_.str.615
	.quad	l_.str.616
	.quad	l_.str.617
	.quad	l_.str.618
	.quad	l_.str.619
	.quad	l_.str.620
	.quad	l_.str.621
	.quad	l_.str.442
	.quad	l_.str.622
	.quad	l_.str.623
	.quad	l_.str.624
	.quad	l_.str.625
	.quad	l_.str.626
	.quad	l_.str.627
	.quad	l_.str.628
	.quad	l_.str.629
	.quad	l_.str.630
	.quad	l_.str.631
	.quad	l_.str.632
	.quad	l_.str.633
	.quad	l_.str.634
	.quad	l_.str.635
	.quad	l_.str.636
	.quad	l_.str.637
	.quad	l_.str.638
	.quad	l_.str.639
	.quad	l_.str.640
	.quad	l_.str.641
	.quad	l_.str.642
	.quad	l_.str.643
	.quad	l_.str.644
	.quad	l_.str.645
	.quad	l_.str.646
	.quad	l_.str.647
	.quad	l_.str.648
	.quad	l_.str.649
	.quad	l_.str.650
	.quad	l_.str.651
	.quad	l_.str.652
	.quad	l_.str.653
	.quad	l_.str.654
	.quad	l_.str.655
	.quad	l_.str.656
	.quad	l_.str.657
	.quad	l_.str.658
	.quad	l_.str.659
	.quad	l_.str.660
	.quad	l_.str.661
	.quad	l_.str.662
	.quad	l_.str.663
	.quad	l_.str.664
	.quad	l_.str.665
	.quad	l_.str.666
	.quad	l_.str.667
	.quad	l_.str.668
	.quad	l_.str.669
	.quad	l_.str.670
	.quad	l_.str.671
	.quad	l_.str.672
	.quad	l_.str.673
	.quad	l_.str.674
	.quad	l_.str.675
	.quad	l_.str.676
	.quad	l_.str.677
	.quad	l_.str.678
	.quad	l_.str.679
	.quad	l_.str.680
	.quad	l_.str.681
	.quad	l_.str.682
	.quad	l_.str.683
	.quad	l_.str.684
	.quad	l_.str.685
	.quad	l_.str.686
	.quad	l_.str.687
	.quad	l_.str.688
	.quad	l_.str.689
	.quad	l_.str.690
	.quad	l_.str.691
	.quad	l_.str.692
	.quad	l_.str.693
	.quad	l_.str.694
	.quad	l_.str.695
	.quad	l_.str.696
	.quad	l_.str.697
	.quad	l_.str.698
	.quad	l_.str.699
	.quad	l_.str.700
	.quad	l_.str.701
	.quad	l_.str.702
	.quad	l_.str.703
	.quad	l_.str.704
	.quad	l_.str.705
	.quad	l_.str.706
	.quad	l_.str.707
	.quad	l_.str.708
	.quad	l_.str.709
	.quad	l_.str.710
	.quad	l_.str.711
	.quad	l_.str.492
	.quad	l_.str.493
	.quad	l_.str.494
	.quad	l_.str.495

	.section	__TEXT,__cstring,cstring_literals
l_.str.570:                             ; @.str.570
	.asciz	"objc_getClass"

l_.str.571:                             ; @.str.571
	.asciz	"_UISecureWindow"

l_.str.572:                             ; @.str.572
	.asciz	"class_getName"

l_.str.573:                             ; @.str.573
	.asciz	"FBScene"

l_.str.574:                             ; @.str.574
	.asciz	"UIWindow"

l_.str.575:                             ; @.str.575
	.asciz	"UIView"

l_.str.576:                             ; @.str.576
	.asciz	"UIWindowScene"

l_.str.577:                             ; @.str.577
	.asciz	"UIApplication"

l_.str.578:                             ; @.str.578
	.asciz	"UIViewController"

l_.str.579:                             ; @.str.579
	.asciz	"CALayer"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.sc_probe_capture_candidates.clsNames
l___const.sc_probe_capture_candidates.clsNames:
	.quad	l_.str.574
	.quad	l_.str.575
	.quad	l_.str.576
	.quad	l_.str.577
	.quad	l_.str.578
	.quad	l_.str.579
	.quad	l_.str.573

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.580"
_OBJC_CLASSLIST_REFERENCES_$_.580:
	.quad	_OBJC_CLASS_$_NSMutableString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.581:              ; @OBJC_METH_VAR_NAME_.581
	.asciz	"string"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.582
_OBJC_SELECTOR_REFERENCES_.582:
	.quad	l_OBJC_METH_VAR_NAME_.581

	.section	__TEXT,__cstring,cstring_literals
l_.str.584:                             ; @.str.584
	.asciz	"%s=%@ "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.585
l__unnamed_cfstring_.585:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.584
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.587:                             ; @.str.587
	.asciz	"-"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.588
l__unnamed_cfstring_.588:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.587
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.589:              ; @OBJC_METH_VAR_NAME_.589
	.asciz	"appendFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.590
_OBJC_SELECTOR_REFERENCES_.590:
	.quad	l_OBJC_METH_VAR_NAME_.589

	.section	__TEXT,__cstring,cstring_literals
l_.str.592:                             ; @.str.592
	.asciz	"_UISecureWindow=%@ FBSceneClass=%d UIWindow.inst[%@] UIView.inst[%@] scene[%@] CALayer.inst[%@] app[%@] winLayer[%@] classes{%@}"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.593
l__unnamed_cfstring_.593:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.592
	.quad	128                             ; 0x80

	.section	__TEXT,__cstring,cstring_literals
l_.str.595:                             ; @.str.595
	.asciz	"[scriptcanvas] capture protection candidates: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.596
l__unnamed_cfstring_.596:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.595
	.quad	48                              ; 0x30

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.597"
_OBJC_CLASSLIST_REFERENCES_$_.597:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.598:              ; @OBJC_METH_VAR_NAME_.598
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.599
_OBJC_SELECTOR_REFERENCES_.599:
	.quad	l_OBJC_METH_VAR_NAME_.598

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.600:              ; @OBJC_METH_VAR_NAME_.600
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.601
_OBJC_SELECTOR_REFERENCES_.601:
	.quad	l_OBJC_METH_VAR_NAME_.600

	.section	__TEXT,__cstring,cstring_literals
l_.str.603:                             ; @.str.603
	.asciz	","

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
	.asciz	"componentsJoinedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.606
_OBJC_SELECTOR_REFERENCES_.606:
	.quad	l_OBJC_METH_VAR_NAME_.605

	.section	__TEXT,__cstring,cstring_literals
l_.str.607:                             ; @.str.607
	.asciz	"_setSecure:"

l_.str.608:                             ; @.str.608
	.asciz	"setSecure:"

l_.str.609:                             ; @.str.609
	.asciz	"secure"

l_.str.610:                             ; @.str.610
	.asciz	"_setSecureWindow:"

l_.str.611:                             ; @.str.611
	.asciz	"setSecureWindow:"

l_.str.612:                             ; @.str.612
	.asciz	"_isSecureWindow"

l_.str.613:                             ; @.str.613
	.asciz	"isSecureWindow"

l_.str.614:                             ; @.str.614
	.asciz	"_setSecureMode:"

l_.str.615:                             ; @.str.615
	.asciz	"setSecureMode:"

l_.str.616:                             ; @.str.616
	.asciz	"_setSecureTextEntry:"

l_.str.617:                             ; @.str.617
	.asciz	"setSecureTextEntry:"

l_.str.618:                             ; @.str.618
	.asciz	"secureTextEntry"

l_.str.619:                             ; @.str.619
	.asciz	"_isSecureTextEntry"

l_.str.620:                             ; @.str.620
	.asciz	"_setCaptured:"

l_.str.621:                             ; @.str.621
	.asciz	"setCaptured:"

l_.str.622:                             ; @.str.622
	.asciz	"_isCaptured"

l_.str.623:                             ; @.str.623
	.asciz	"_setCapturedState:"

l_.str.624:                             ; @.str.624
	.asciz	"setCapturedState:"

l_.str.625:                             ; @.str.625
	.asciz	"_setCaptureProtected:"

l_.str.626:                             ; @.str.626
	.asciz	"setCaptureProtected:"

l_.str.627:                             ; @.str.627
	.asciz	"isCaptureProtected"

l_.str.628:                             ; @.str.628
	.asciz	"_isCaptureProtected"

l_.str.629:                             ; @.str.629
	.asciz	"_setScreenCaptureProtected:"

l_.str.630:                             ; @.str.630
	.asciz	"setScreenCaptureProtected:"

l_.str.631:                             ; @.str.631
	.asciz	"_setScreenRecordingProtected:"

l_.str.632:                             ; @.str.632
	.asciz	"setScreenRecordingProtected:"

l_.str.633:                             ; @.str.633
	.asciz	"_setPreventsScreenCapture:"

l_.str.634:                             ; @.str.634
	.asciz	"setPreventsScreenCapture:"

l_.str.635:                             ; @.str.635
	.asciz	"_setPreventsCapture:"

l_.str.636:                             ; @.str.636
	.asciz	"setPreventsCapture:"

l_.str.637:                             ; @.str.637
	.asciz	"_setPreventCapture:"

l_.str.638:                             ; @.str.638
	.asciz	"setPreventCapture:"

l_.str.639:                             ; @.str.639
	.asciz	"_setPreventScreenRecording:"

l_.str.640:                             ; @.str.640
	.asciz	"setPreventScreenRecording:"

l_.str.641:                             ; @.str.641
	.asciz	"_setCaptureDisabled:"

l_.str.642:                             ; @.str.642
	.asciz	"setCaptureDisabled:"

l_.str.643:                             ; @.str.643
	.asciz	"_setCaptureEnabled:"

l_.str.644:                             ; @.str.644
	.asciz	"setCaptureEnabled:"

l_.str.645:                             ; @.str.645
	.asciz	"_setDisableCapture:"

l_.str.646:                             ; @.str.646
	.asciz	"setDisableCapture:"

l_.str.647:                             ; @.str.647
	.asciz	"_setCaptureAllowed:"

l_.str.648:                             ; @.str.648
	.asciz	"setCaptureAllowed:"

l_.str.649:                             ; @.str.649
	.asciz	"_setAllowsScreenCapture:"

l_.str.650:                             ; @.str.650
	.asciz	"setAllowsScreenCapture:"

l_.str.651:                             ; @.str.651
	.asciz	"_setScreenCaptureEnabled:"

l_.str.652:                             ; @.str.652
	.asciz	"setScreenCaptureEnabled:"

l_.str.653:                             ; @.str.653
	.asciz	"_setAllowScreenCapture:"

l_.str.654:                             ; @.str.654
	.asciz	"setAllowScreenCapture:"

l_.str.655:                             ; @.str.655
	.asciz	"_setScreenCaptureDisabled:"

l_.str.656:                             ; @.str.656
	.asciz	"setScreenCaptureDisabled:"

l_.str.657:                             ; @.str.657
	.asciz	"_setSnapshotProtected:"

l_.str.658:                             ; @.str.658
	.asciz	"setSnapshotProtected:"

l_.str.659:                             ; @.str.659
	.asciz	"_setScreenshotProtected:"

l_.str.660:                             ; @.str.660
	.asciz	"setScreenshotProtected:"

l_.str.661:                             ; @.str.661
	.asciz	"_setScreenshotDisabled:"

l_.str.662:                             ; @.str.662
	.asciz	"setScreenshotDisabled:"

l_.str.663:                             ; @.str.663
	.asciz	"_setNoScreenshot:"

l_.str.664:                             ; @.str.664
	.asciz	"setNoScreenshot:"

l_.str.665:                             ; @.str.665
	.asciz	"_setHideInScreenshots:"

l_.str.666:                             ; @.str.666
	.asciz	"setHideInScreenshots:"

l_.str.667:                             ; @.str.667
	.asciz	"_setHideInRecording:"

l_.str.668:                             ; @.str.668
	.asciz	"setHideInRecording:"

l_.str.669:                             ; @.str.669
	.asciz	"_setProtectFromSnapshot:"

l_.str.670:                             ; @.str.670
	.asciz	"setProtectFromSnapshot:"

l_.str.671:                             ; @.str.671
	.asciz	"_setExcludedFromCapture:"

l_.str.672:                             ; @.str.672
	.asciz	"setExcludedFromCapture:"

l_.str.673:                             ; @.str.673
	.asciz	"_setProtected:"

l_.str.674:                             ; @.str.674
	.asciz	"setProtected:"

l_.str.675:                             ; @.str.675
	.asciz	"isProtected"

l_.str.676:                             ; @.str.676
	.asciz	"_setProtectionMode:"

l_.str.677:                             ; @.str.677
	.asciz	"setProtectionMode:"

l_.str.678:                             ; @.str.678
	.asciz	"_setRecordProtected:"

l_.str.679:                             ; @.str.679
	.asciz	"setRecordProtected:"

l_.str.680:                             ; @.str.680
	.asciz	"_setRecordMode:"

l_.str.681:                             ; @.str.681
	.asciz	"setRecordMode:"

l_.str.682:                             ; @.str.682
	.asciz	"recordMode"

l_.str.683:                             ; @.str.683
	.asciz	"_setContentProtection:"

l_.str.684:                             ; @.str.684
	.asciz	"setContentProtection:"

l_.str.685:                             ; @.str.685
	.asciz	"_setSecureContents:"

l_.str.686:                             ; @.str.686
	.asciz	"setSecureContents:"

l_.str.687:                             ; @.str.687
	.asciz	"_setSecureContent:"

l_.str.688:                             ; @.str.688
	.asciz	"setSecureContent:"

l_.str.689:                             ; @.str.689
	.asciz	"_setLayerSecure:"

l_.str.690:                             ; @.str.690
	.asciz	"setLayerSecure:"

l_.str.691:                             ; @.str.691
	.asciz	"_setSecureLayer:"

l_.str.692:                             ; @.str.692
	.asciz	"setSecureLayer:"

l_.str.693:                             ; @.str.693
	.asciz	"_setLayerProtected:"

l_.str.694:                             ; @.str.694
	.asciz	"setLayerProtected:"

l_.str.695:                             ; @.str.695
	.asciz	"_setDisableUpdateMask:"

l_.str.696:                             ; @.str.696
	.asciz	"setDisableUpdateMask:"

l_.str.697:                             ; @.str.697
	.asciz	"disableUpdateMask"

l_.str.698:                             ; @.str.698
	.asciz	"_setDebug:"

l_.str.699:                             ; @.str.699
	.asciz	"setDebug:"

l_.str.700:                             ; @.str.700
	.asciz	"_setDebugVerbose:"

l_.str.701:                             ; @.str.701
	.asciz	"setDebugVerbose:"

l_.str.702:                             ; @.str.702
	.asciz	"debugDescription"

l_.str.703:                             ; @.str.703
	.asciz	"snapshot"

l_.str.704:                             ; @.str.704
	.asciz	"_snapshot"

l_.str.705:                             ; @.str.705
	.asciz	"snapshotViewAfterScreenUpdates:"

l_.str.706:                             ; @.str.706
	.asciz	"_snapshotView"

l_.str.707:                             ; @.str.707
	.asciz	"_setSnapshotView:"

l_.str.708:                             ; @.str.708
	.asciz	"setFilters:"

l_.str.709:                             ; @.str.709
	.asciz	"filters"

l_.str.710:                             ; @.str.710
	.asciz	"_setFilters:"

l_.str.711:                             ; @.str.711
	.asciz	"layer"

l_.str.712:                             ; @.str.712
	.asciz	"class_getInstanceMethod"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.713:              ; @OBJC_METH_VAR_NAME_.713
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.714
_OBJC_SELECTOR_REFERENCES_.714:
	.quad	l_OBJC_METH_VAR_NAME_.713

.zerofill __DATA,__bss,_gLastTickTime,8,3 ; @gLastTickTime
.zerofill __DATA,__bss,_gTickAcc,8,3    ; @gTickAcc
.zerofill __DATA,__bss,_gTickCnt,4,2    ; @gTickCnt
.zerofill __DATA,__bss,_gTotalTicks,4,2 ; @gTotalTicks
.zerofill __DATA,__bss,_gLastDrawTime,8,3 ; @gLastDrawTime
.zerofill __DATA,__bss,_gFpsWindowStart,8,3 ; @gFpsWindowStart
.zerofill __DATA,__bss,_gFpsWindowDraws,4,2 ; @gFpsWindowDraws
.zerofill __DATA,__bss,_gLastClearMs,8,3 ; @gLastClearMs
.zerofill __DATA,__bss,_gLastRenderMs,8,3 ; @gLastRenderMs
.zerofill __DATA,__bss,_gLastPresentMs,8,3 ; @gLastPresentMs
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.715:              ; @OBJC_METH_VAR_NAME_.715
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.716
_OBJC_SELECTOR_REFERENCES_.716:
	.quad	l_OBJC_METH_VAR_NAME_.715

	.section	__TEXT,__cstring,cstring_literals
l_.str.717:                             ; @.str.717
	.space	1

l_.str.718:                             ; @.str.718
	.asciz	"%lf"

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gDeviceMaxFps
_gDeviceMaxFps:
	.long	60                              ; 0x3c

	.section	__TEXT,__cstring,cstring_literals
l_.str.719:                             ; @.str.719
	.asciz	"setPreferredFrameRateRange:"

.zerofill __DATA,__bss,_gLastRateLog,8,3 ; @gLastRateLog
l_.str.721:                             ; @.str.721
	.asciz	"[scriptcanvas] frame rate request: targetFps=%.0f deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d driver=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.722
l__unnamed_cfstring_.722:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.721
	.quad	122                             ; 0x7a

	.section	__TEXT,__cstring,cstring_literals
l_.str.723:                             ; @.str.723
	.asciz	"timer"

l_.str.724:                             ; @.str.724
	.asciz	"CADisplayLink"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.725:              ; @OBJC_METH_VAR_NAME_.725
	.asciz	"setPreferredFrameRateRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.726
_OBJC_SELECTOR_REFERENCES_.726:
	.quad	l_OBJC_METH_VAR_NAME_.725

	.section	__TEXT,__cstring,cstring_literals
l_.str.727:                             ; @.str.727
	.asciz	"objc_msgSend"

.zerofill __DATA,__bss,_gSlotCtx,24,3   ; @gSlotCtx
.zerofill __DATA,__bss,_gSlotIndex,4,2  ; @gSlotIndex
	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gShmLocal
_gShmLocal:
	.quad	-1

.zerofill __DATA,__bss,_gSlotSize,8,3   ; @gSlotSize
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.728:              ; @OBJC_METH_VAR_NAME_.728
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.729
_OBJC_SELECTOR_REFERENCES_.729:
	.quad	l_OBJC_METH_VAR_NAME_.728

.zerofill __DATA,__bss,_gShmRemoteBase,8,3 ; @gShmRemoteBase
.zerofill __DATA,__bss,_gSlotImage,24,3 ; @gSlotImage
.zerofill __DATA,__bss,_gShmColorSpace,8,3 ; @gShmColorSpace
	.section	__TEXT,__cstring,cstring_literals
l_.str.730:                             ; @.str.730
	.asciz	"CGBitmapContextCreate"

l_.str.731:                             ; @.str.731
	.asciz	"CGBitmapContextCreateImage"

l_.str.732:                             ; @.str.732
	.asciz	"CGContextRelease"

l_.str.733:                             ; @.str.733
	.asciz	"CGImageRelease"

l_.str.735:                             ; @.str.735
	.asciz	"t"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.736
l__unnamed_cfstring_.736:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.735
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.738:                             ; @.str.738
	.asciz	"text"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.739
l__unnamed_cfstring_.739:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.738
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.741:                             ; @.str.741
	.asciz	"line"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.742
l__unnamed_cfstring_.742:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.741
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.744:                             ; @.str.744
	.asciz	"x1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.745
l__unnamed_cfstring_.745:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.744
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.747:                             ; @.str.747
	.asciz	"y1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.748
l__unnamed_cfstring_.748:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.747
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.750:                             ; @.str.750
	.asciz	"x2"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.751
l__unnamed_cfstring_.751:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.750
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.753:                             ; @.str.753
	.asciz	"y2"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.754
l__unnamed_cfstring_.754:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.753
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.756:                             ; @.str.756
	.asciz	"c"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.757
l__unnamed_cfstring_.757:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.756
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.759:                             ; @.str.759
	.asciz	"lw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.760
l__unnamed_cfstring_.760:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.759
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.762:                             ; @.str.762
	.asciz	"poly"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.763
l__unnamed_cfstring_.763:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.762
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.765:                             ; @.str.765
	.asciz	"pts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.766
l__unnamed_cfstring_.766:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.765
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.767:              ; @OBJC_METH_VAR_NAME_.767
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.768
_OBJC_SELECTOR_REFERENCES_.768:
	.quad	l_OBJC_METH_VAR_NAME_.767

	.section	__TEXT,__cstring,cstring_literals
l_.str.770:                             ; @.str.770
	.asciz	"closed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.771
l__unnamed_cfstring_.771:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.770
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.772:              ; @OBJC_METH_VAR_NAME_.772
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.773
_OBJC_SELECTOR_REFERENCES_.773:
	.quad	l_OBJC_METH_VAR_NAME_.772

	.section	__TEXT,__cstring,cstring_literals
l_.str.775:                             ; @.str.775
	.asciz	"circle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.776
l__unnamed_cfstring_.776:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.775
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.778:                             ; @.str.778
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.779
l__unnamed_cfstring_.779:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.778
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.781:                             ; @.str.781
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.782
l__unnamed_cfstring_.782:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.781
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.784:                             ; @.str.784
	.asciz	"r"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.785
l__unnamed_cfstring_.785:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.784
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.787:                             ; @.str.787
	.asciz	"fill"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.788
l__unnamed_cfstring_.788:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.787
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.790:                             ; @.str.790
	.asciz	"rect"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.791
l__unnamed_cfstring_.791:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.790
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.793:                             ; @.str.793
	.asciz	"corners"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.794
l__unnamed_cfstring_.794:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.793
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.796:                             ; @.str.796
	.asciz	"w"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.797
l__unnamed_cfstring_.797:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.796
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.799:                             ; @.str.799
	.asciz	"h"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.800
l__unnamed_cfstring_.800:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.799
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.802:                             ; @.str.802
	.asciz	"len"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.803
l__unnamed_cfstring_.803:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.802
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.805:                             ; @.str.805
	.asciz	"s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.806
l__unnamed_cfstring_.806:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.805
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.807:              ; @OBJC_METH_VAR_NAME_.807
	.asciz	"description"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.808
_OBJC_SELECTOR_REFERENCES_.808:
	.quad	l_OBJC_METH_VAR_NAME_.807

	.section	__TEXT,__cstring,cstring_literals
l_.str.810:                             ; @.str.810
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.811
l__unnamed_cfstring_.811:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.810
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.813:                             ; @.str.813
	.asciz	"weight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.814
l__unnamed_cfstring_.814:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.813
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.816:                             ; @.str.816
	.asciz	"mono"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.817
l__unnamed_cfstring_.817:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.816
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.819:                             ; @.str.819
	.asciz	"shadow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.820
l__unnamed_cfstring_.820:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.819
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.822:                             ; @.str.822
	.asciz	"maxw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.823
l__unnamed_cfstring_.823:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.822
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.825:                             ; @.str.825
	.asciz	"align"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.826
l__unnamed_cfstring_.826:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.825
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.828:                             ; @.str.828
	.asciz	"left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.829
l__unnamed_cfstring_.829:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.828
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.830:                             ; @.str.830
	.asciz	"Menlo-Bold"

l_.str.831:                             ; @.str.831
	.asciz	"Menlo-Regular"

l_.str.832:                             ; @.str.832
	.asciz	"Helvetica-Bold"

l_.str.833:                             ; @.str.833
	.asciz	"Helvetica"

l_.str.834:                             ; @.str.834
	.asciz	"%s|%.2f|%d|%d|%d|%.2f,%.2f,%.2f,%.2f"

l_.str.836:                             ; @.str.836
	.asciz	"center"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.837
l__unnamed_cfstring_.837:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.836
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.839:                             ; @.str.839
	.asciz	"right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.840
l__unnamed_cfstring_.840:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.839
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gLineCache,101376,3 ; @gLineCache
.zerofill __DATA,__bss,_gLocalColorSpace,8,3 ; @gLocalColorSpace
.zerofill __DATA,__bss,_gLineClock,4,2  ; @gLineClock
	.section	__TEXT,__cstring,cstring_literals
l_.str.841:                             ; @.str.841
	.asciz	"%s|%.2f"

.zerofill __DATA,__bss,_gFontCache,1728,3 ; @gFontCache
l_.str.842:                             ; @.str.842
	.asciz	"rgba("

l_.str.843:                             ; @.str.843
	.asciz	"rgb("

l_.str.844:                             ; @.str.844
	.asciz	"%lf , %lf , %lf , %lf"

l_.str.845:                             ; @.str.845
	.asciz	"%1x%1x%1x"

l_.str.846:                             ; @.str.846
	.asciz	"%2x%2x%2x"

l_.str.847:                             ; @.str.847
	.asciz	"%2x"

l_.str.849:                             ; @.str.849
	.asciz	"dash"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.850
l__unnamed_cfstring_.850:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.849
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gWinIsPassive,1,0 ; @gWinIsPassive
.zerofill __DATA,__bss,_gWinForcedHitTestNil,1,0 ; @gWinForcedHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.855:                             ; @.str.855
	.asciz	"AXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.856
l__unnamed_cfstring_.856:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.855
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.857:              ; @OBJC_METH_VAR_NAME_.857
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.858
_OBJC_SELECTOR_REFERENCES_.858:
	.quad	l_OBJC_METH_VAR_NAME_.857

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.859:              ; @OBJC_METH_VAR_NAME_.859
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.860
_OBJC_SELECTOR_REFERENCES_.860:
	.quad	l_OBJC_METH_VAR_NAME_.859

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.861"
_OBJC_CLASSLIST_REFERENCES_$_.861:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.862:              ; @OBJC_METH_VAR_NAME_.862
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.863
_OBJC_SELECTOR_REFERENCES_.863:
	.quad	l_OBJC_METH_VAR_NAME_.862

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.864:              ; @OBJC_METH_VAR_NAME_.864
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.865
_OBJC_SELECTOR_REFERENCES_.865:
	.quad	l_OBJC_METH_VAR_NAME_.864

	.section	__TEXT,__cstring,cstring_literals
l_.str.867:                             ; @.str.867
	.asciz	"[scriptcanvas] AXUIPassiveWindow creation failed: %@; using ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.868
l__unnamed_cfstring_.868:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.867
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.869"
_OBJC_CLASSLIST_REFERENCES_$_.869:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.870:              ; @OBJC_METH_VAR_NAME_.870
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.871
_OBJC_SELECTOR_REFERENCES_.871:
	.quad	l_OBJC_METH_VAR_NAME_.870

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.872:              ; @OBJC_METH_VAR_NAME_.872
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.873
_OBJC_SELECTOR_REFERENCES_.873:
	.quad	l_OBJC_METH_VAR_NAME_.872

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.874"
_OBJC_CLASSLIST_REFERENCES_$_.874:
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.876:                             ; @.str.876
	.asciz	"overlay root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.877
l__unnamed_cfstring_.877:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.876
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.878:              ; @OBJC_METH_VAR_NAME_.878
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.879
_OBJC_SELECTOR_REFERENCES_.879:
	.quad	l_OBJC_METH_VAR_NAME_.878

	.section	__TEXT,__cstring,cstring_literals
l_.str.881:                             ; @.str.881
	.asciz	"overlay window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.882
l__unnamed_cfstring_.882:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.881
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.884:                             ; @.str.884
	.asciz	"[scriptcanvas] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.885
l__unnamed_cfstring_.885:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.884
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.887:                             ; @.str.887
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.888
l__unnamed_cfstring_.888:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.887
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.889:              ; @OBJC_METH_VAR_NAME_.889
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.890
_OBJC_SELECTOR_REFERENCES_.890:
	.quad	l_OBJC_METH_VAR_NAME_.889

	.section	__TEXT,__cstring,cstring_literals
l_.str.892:                             ; @.str.892
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.893
l__unnamed_cfstring_.893:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.892
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.895:                             ; @.str.895
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.896
l__unnamed_cfstring_.896:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.895
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.898
__unnamed_array_storage.898:
	.quad	l__unnamed_cfstring_.893
	.quad	l__unnamed_cfstring_.896

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.899
l__unnamed_nsarray_.899:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.898

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.900"
_OBJC_CLASSLIST_REFERENCES_$_.900:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.902:                             ; @.str.902
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.903
l__unnamed_cfstring_.903:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.902
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.904:              ; @OBJC_METH_VAR_NAME_.904
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.905
_OBJC_SELECTOR_REFERENCES_.905:
	.quad	l_OBJC_METH_VAR_NAME_.904

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.906:              ; @OBJC_METH_VAR_NAME_.906
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.907
_OBJC_SELECTOR_REFERENCES_.907:
	.quad	l_OBJC_METH_VAR_NAME_.906

	.section	__TEXT,__cstring,cstring_literals
l_.str.908:                             ; @.str.908
	.asciz	"object_getClass"

l_.str.909:                             ; @.str.909
	.asciz	"sched_yield"

l_.str.910:                             ; @.str.910
	.asciz	"hitTest:withEvent:"

l_.str.911:                             ; @.str.911
	.asciz	"pointInside:withEvent:"

l_.str.912:                             ; @.str.912
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.913:                             ; @.str.913
	.asciz	"class_replaceMethod"

l_.str.914:                             ; @.str.914
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.916:                             ; @.str.916
	.asciz	"[scriptcanvas] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.917
l__unnamed_cfstring_.917:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.916
	.quad	104                             ; 0x68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.918:              ; @OBJC_METH_VAR_NAME_.918
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.919
_OBJC_SELECTOR_REFERENCES_.919:
	.quad	l_OBJC_METH_VAR_NAME_.918

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.920:                             ; @.str.920
	.asciz	"method_getImplementation"

l_.str.921:                             ; @.str.921
	.asciz	"class_getInstanceVariable"

l_.str.922:                             ; @.str.922
	.asciz	"_ignoresHitTest"

l_.str.924:                             ; @.str.924
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.925
l__unnamed_cfstring_.925:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.924
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.927:                             ; @.str.927
	.asciz	"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.928
l__unnamed_cfstring_.928:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.927
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.930:                             ; @.str.930
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.931
l__unnamed_cfstring_.931:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.930
	.quad	9                               ; 0x9

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.932
_OBJC_SELECTOR_REFERENCES_.932:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.934:                             ; @.str.934
	.asciz	"probe-exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.935
l__unnamed_cfstring_.935:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.934
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.937:                             ; @.str.937
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.938
l__unnamed_cfstring_.938:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.937
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.940:                             ; @.str.940
	.asciz	"%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.941
l__unnamed_cfstring_.941:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.940
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.942:                             ; @.str.942
	.asciz	"?"

l_.str.944:                             ; @.str.944
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.945
l__unnamed_cfstring_.945:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.944
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.947:                             ; @.str.947
	.asciz	"overlay window is missing"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.948
l__unnamed_cfstring_.948:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.947
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.950:                             ; @.str.950
	.asciz	"overlay bounds are empty"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.951
l__unnamed_cfstring_.951:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.950
	.quad	24                              ; 0x18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.952:              ; @OBJC_METH_VAR_NAME_.952
	.asciz	"scale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.953
_OBJC_SELECTOR_REFERENCES_.953:
	.quad	l_OBJC_METH_VAR_NAME_.952

.zerofill __DATA,__bss,_gShmTotal,8,3   ; @gShmTotal
.zerofill __DATA,__bss,_gCanvasSeq,4,2  ; @gCanvasSeq
.zerofill __DATA,__bss,_gShmPath,200,0  ; @gShmPath
	.section	__TEXT,__cstring,cstring_literals
l_.str.954:                             ; @.str.954
	.asciz	"/private/var/tmp/jinsb_canvas_%d_%u.bin"

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gShmFD
_gShmFD:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.956:                             ; @.str.956
	.asciz	"canvas shared file open(%s) failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.957
l__unnamed_cfstring_.957:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.956
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.959:                             ; @.str.959
	.asciz	"canvas shared file ftruncate failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.960
l__unnamed_cfstring_.960:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.959
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.962:                             ; @.str.962
	.asciz	"canvas shared file mmap failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.963
l__unnamed_cfstring_.963:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.962
	.quad	39                              ; 0x27

	.section	__TEXT,__cstring,cstring_literals
l_.str.964:                             ; @.str.964
	.asciz	"open"

l_.str.966:                             ; @.str.966
	.asciz	"SpringBoard could not open canvas shared file %s (ret=%lld)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.967
l__unnamed_cfstring_.967:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.966
	.quad	59                              ; 0x3b

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gShmRemoteFD
_gShmRemoteFD:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.968:                             ; @.str.968
	.asciz	"mmap"

l_.str.970:                             ; @.str.970
	.asciz	"SpringBoard could not mmap canvas shared file (ret=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.971
l__unnamed_cfstring_.971:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.970
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.972:                             ; @.str.972
	.asciz	"CGColorSpaceCreateDeviceRGB"

l_.str.974:                             ; @.str.974
	.asciz	"SpringBoard CGColorSpaceCreateDeviceRGB failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.975
l__unnamed_cfstring_.975:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.974
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.977:                             ; @.str.977
	.asciz	"CGBitmapContextCreate failed for native canvas slot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.978
l__unnamed_cfstring_.978:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.977
	.quad	51                              ; 0x33

.zerofill __DATA,__bss,_gSlotProvider,24,3 ; @gSlotProvider
	.section	__TEXT,__cstring,cstring_literals
l_.str.979:                             ; @.str.979
	.asciz	"CGDataProviderCreateWithData"

l_.str.981:                             ; @.str.981
	.asciz	"[scriptcanvas] zero-copy shared CGImage unavailable; using legacy per-frame bitmap copy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.982
l__unnamed_cfstring_.982:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.981
	.quad	87                              ; 0x57

	.section	__TEXT,__cstring,cstring_literals
l_.str.984:                             ; @.str.984
	.asciz	"[scriptcanvas] zero-copy shared CGImage ready: slots=%d provider=CGDataProviderCreateWithData image=CGImageCreate"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.985
l__unnamed_cfstring_.985:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.984
	.quad	113                             ; 0x71

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.986"
_OBJC_CLASSLIST_REFERENCES_$_.986:
	.quad	_OBJC_CLASS_$_CALayer

	.section	__TEXT,__cstring,cstring_literals
l_.str.988:                             ; @.str.988
	.asciz	"SpringBoard CALayer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.989
l__unnamed_cfstring_.989:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.988
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.990:              ; @OBJC_METH_VAR_NAME_.990
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.991
_OBJC_SELECTOR_REFERENCES_.991:
	.quad	l_OBJC_METH_VAR_NAME_.990

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.992:              ; @OBJC_METH_VAR_NAME_.992
	.asciz	"setContentsScale:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.993
_OBJC_SELECTOR_REFERENCES_.993:
	.quad	l_OBJC_METH_VAR_NAME_.992

	.section	__TEXT,__cstring,cstring_literals
l_.str.995:                             ; @.str.995
	.asciz	"resize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.996
l__unnamed_cfstring_.996:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.995
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.997:              ; @OBJC_METH_VAR_NAME_.997
	.asciz	"setContentsGravity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.998
_OBJC_SELECTOR_REFERENCES_.998:
	.quad	l_OBJC_METH_VAR_NAME_.997

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.999:              ; @OBJC_METH_VAR_NAME_.999
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1000
_OBJC_SELECTOR_REFERENCES_.1000:
	.quad	l_OBJC_METH_VAR_NAME_.999

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1001:             ; @OBJC_METH_VAR_NAME_.1001
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1002
_OBJC_SELECTOR_REFERENCES_.1002:
	.quad	l_OBJC_METH_VAR_NAME_.1001

	.section	__TEXT,__cstring,cstring_literals
l_.str.1004:                            ; @.str.1004
	.asciz	"native canvas layer has no remote object"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1005
l__unnamed_cfstring_.1005:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1004
	.quad	40                              ; 0x28

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1006"
_OBJC_CLASSLIST_REFERENCES_$_.1006:
	.quad	_OBJC_CLASS_$_NSNotificationCenter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1007:             ; @OBJC_METH_VAR_NAME_.1007
	.asciz	"defaultCenter"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1008
_OBJC_SELECTOR_REFERENCES_.1008:
	.quad	l_OBJC_METH_VAR_NAME_.1007

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1009
_OBJC_SELECTOR_REFERENCES_.1009:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1010:             ; @OBJC_METH_VAR_NAME_.1010
	.asciz	"addObserver:selector:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1011
_OBJC_SELECTOR_REFERENCES_.1011:
	.quad	l_OBJC_METH_VAR_NAME_.1010

	.section	__TEXT,__cstring,cstring_literals
l_.str.1013:                            ; @.str.1013
	.asciz	"[scriptcanvas] UIScreenCapturedDidChangeNotification observer failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1014
l__unnamed_cfstring_.1014:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1013
	.quad	72                              ; 0x48

.zerofill __DATA,__bss,_gSetupTime,8,3  ; @gSetupTime
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1015"
_OBJC_CLASSLIST_REFERENCES_$_.1015:
	.quad	_OBJC_CLASS_$_CADisplayLink

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1016
_OBJC_SELECTOR_REFERENCES_.1016:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1017:             ; @OBJC_METH_VAR_NAME_.1017
	.asciz	"displayLinkWithTarget:selector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1018
_OBJC_SELECTOR_REFERENCES_.1018:
	.quad	l_OBJC_METH_VAR_NAME_.1017

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1019"
_OBJC_CLASSLIST_REFERENCES_$_.1019:
	.quad	_OBJC_CLASS_$_NSRunLoop

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1020:             ; @OBJC_METH_VAR_NAME_.1020
	.asciz	"mainRunLoop"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1021
_OBJC_SELECTOR_REFERENCES_.1021:
	.quad	l_OBJC_METH_VAR_NAME_.1020

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1022:             ; @OBJC_METH_VAR_NAME_.1022
	.asciz	"addToRunLoop:forMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1023
_OBJC_SELECTOR_REFERENCES_.1023:
	.quad	l_OBJC_METH_VAR_NAME_.1022

	.section	__TEXT,__cstring,cstring_literals
l_.str.1025:                            ; @.str.1025
	.asciz	"[scriptcanvas] CADisplayLink setup failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1026
l__unnamed_cfstring_.1026:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1025
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1028:                            ; @.str.1028
	.asciz	"CADisplayLink creation/add failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1029
l__unnamed_cfstring_.1029:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1028
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1031:                            ; @.str.1031
	.asciz	"[scriptcanvas] native renderer ready: mode=native layer=0x%llx bounds=%.0fx%.0f scale=%.2f buffer=%dx%d slots=%d stride=%d present=%@ shared=%@ driver=%@ deviceMax=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1032
l__unnamed_cfstring_.1032:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1031
	.quad	166                             ; 0xa6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1034:                            ; @.str.1034
	.asciz	"zeroCopySharedCGImage(1 remote call/frame)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1035
l__unnamed_cfstring_.1035:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1034
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.1037:                            ; @.str.1037
	.asciz	"legacyCGBitmapCopy(5 remote calls/frame)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1038
l__unnamed_cfstring_.1038:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1037
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.1040:                            ; @.str.1040
	.asciz	"native canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1041
l__unnamed_cfstring_.1041:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1040
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1042:                            ; @.str.1042
	.asciz	"CGImageCreate"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1043:             ; @OBJC_METH_VAR_NAME_.1043
	.asciz	"invalidate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1044
_OBJC_SELECTOR_REFERENCES_.1044:
	.quad	l_OBJC_METH_VAR_NAME_.1043

	.section	__TEXT,__cstring,cstring_literals
l_.str.1046:                            ; @.str.1046
	.asciz	"[scriptcanvas] display driver: fallback 60 Hz timer (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1047
l__unnamed_cfstring_.1047:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1046
	.quad	56                              ; 0x38

	.section	__TEXT,__cstring,cstring_literals
l_.str.1049:                            ; @.str.1049
	.asciz	"CADisplayLink unavailable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1050
l__unnamed_cfstring_.1050:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1049
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.1051:                            ; @.str.1051
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.1051
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___sc_start_fallback_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1052:             ; @OBJC_METH_VAR_NAME_.1052
	.asciz	"removeObserver:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1053
_OBJC_SELECTOR_REFERENCES_.1053:
	.quad	l_OBJC_METH_VAR_NAME_.1052

	.section	__TEXT,__cstring,cstring_literals
l_.str.1054:                            ; @.str.1054
	.asciz	"CGDataProviderRelease"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1055:             ; @OBJC_METH_VAR_NAME_.1055
	.asciz	"removeFromSuperlayer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1056
_OBJC_SELECTOR_REFERENCES_.1056:
	.quad	l_OBJC_METH_VAR_NAME_.1055

	.section	__TEXT,__cstring,cstring_literals
l_.str.1057:                            ; @.str.1057
	.asciz	"munmap"

l_.str.1058:                            ; @.str.1058
	.asciz	"close"

l_.str.1059:                            ; @.str.1059
	.asciz	"CGColorSpaceRelease"

l_.str.1061:                            ; @.str.1061
	.asciz	"no display link"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1062
l__unnamed_cfstring_.1062:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1061
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.1064:                            ; @.str.1064
	.asciz	"CADisplayLink produced no ticks within 1.2 s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1065
l__unnamed_cfstring_.1065:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1064
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.1067:                            ; @.str.1067
	.asciz	"CADisplayLink stopped ticking"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1068
l__unnamed_cfstring_.1068:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1067
	.quad	29                              ; 0x1d

	.section	__TEXT,__cstring,cstring_literals
l_.str.1070:                            ; @.str.1070
	.asciz	"rdy=1;fps=%.1f;dfps=%.1f;tfps=%.0f;draw=%.2f;ops=%d;rot=%d;vw=%.0f;vh=%.0f;dpr=%.2f;vvo=%.0f,%.0f;vvh=%.0f;mode=native;driver=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1071
l__unnamed_cfstring_.1071:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1070
	.quad	128                             ; 0x80

	.section	__TEXT,__cstring,cstring_literals
l_.str.1073:                            ; @.str.1073
	.asciz	"displaylink"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1074
l__unnamed_cfstring_.1074:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1073
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1075"
_OBJC_CLASSLIST_REFERENCES_$_.1075:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1076:             ; @OBJC_METH_VAR_NAME_.1076
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1077
_OBJC_SELECTOR_REFERENCES_.1077:
	.quad	l_OBJC_METH_VAR_NAME_.1076

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1078:             ; @OBJC_METH_VAR_NAME_.1078
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1079
_OBJC_SELECTOR_REFERENCES_.1079:
	.quad	l_OBJC_METH_VAR_NAME_.1078

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1080:             ; @OBJC_METH_VAR_NAME_.1080
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1081
_OBJC_SELECTOR_REFERENCES_.1081:
	.quad	l_OBJC_METH_VAR_NAME_.1080

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1082:             ; @OBJC_METH_VAR_NAME_.1082
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1083
_OBJC_SELECTOR_REFERENCES_.1083:
	.quad	l_OBJC_METH_VAR_NAME_.1082

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1084:             ; @OBJC_METH_VAR_NAME_.1084
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1085
_OBJC_SELECTOR_REFERENCES_.1085:
	.quad	l_OBJC_METH_VAR_NAME_.1084

	.section	__TEXT,__cstring,cstring_literals
l_.str.1087:                            ; @.str.1087
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1088
l__unnamed_cfstring_.1088:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1087
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1089:             ; @OBJC_METH_VAR_NAME_.1089
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1090
_OBJC_SELECTOR_REFERENCES_.1090:
	.quad	l_OBJC_METH_VAR_NAME_.1089

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.1092:                            ; @.str.1092
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1093
l__unnamed_cfstring_.1093:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1092
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1095:                            ; @.str.1095
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1096
l__unnamed_cfstring_.1096:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1095
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.1098:                            ; @.str.1098
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1099
l__unnamed_cfstring_.1099:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1098
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1101:                            ; @.str.1101
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1102
l__unnamed_cfstring_.1102:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1101
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1104:                            ; @.str.1104
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1105
l__unnamed_cfstring_.1105:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1104
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1106:             ; @OBJC_METH_VAR_NAME_.1106
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1107
_OBJC_SELECTOR_REFERENCES_.1107:
	.quad	l_OBJC_METH_VAR_NAME_.1106

	.section	__TEXT,__cstring,cstring_literals
l_.str.1109:                            ; @.str.1109
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1110
l__unnamed_cfstring_.1110:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1109
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.1112:                            ; @.str.1112
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1113
l__unnamed_cfstring_.1113:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1112
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1115:                            ; @.str.1115
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1116
l__unnamed_cfstring_.1116:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1115
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1118:                            ; @.str.1118
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1119
l__unnamed_cfstring_.1119:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1118
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1121:                            ; @.str.1121
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1122
l__unnamed_cfstring_.1122:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1121
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.1124:                            ; @.str.1124
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1125
l__unnamed_cfstring_.1125:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1124
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.1127:                            ; @.str.1127
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1128
l__unnamed_cfstring_.1128:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1127
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.1130:                            ; @.str.1130
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1131
l__unnamed_cfstring_.1131:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1130
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.1133:                            ; @.str.1133
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1134
l__unnamed_cfstring_.1134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1133
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.1136:                            ; @.str.1136
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1137
l__unnamed_cfstring_.1137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1136
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1139:                            ; @.str.1139
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1140
l__unnamed_cfstring_.1140:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1139
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1141:             ; @OBJC_METH_VAR_NAME_.1141
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1142
_OBJC_SELECTOR_REFERENCES_.1142:
	.quad	l_OBJC_METH_VAR_NAME_.1141

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1143:             ; @OBJC_METH_VAR_NAME_.1143
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1144
_OBJC_SELECTOR_REFERENCES_.1144:
	.quad	l_OBJC_METH_VAR_NAME_.1143

	.section	__TEXT,__cstring,cstring_literals
l_.str.1146:                            ; @.str.1146
	.asciz	"webviewId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1147
l__unnamed_cfstring_.1147:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1146
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1149:                            ; @.str.1149
	.asciz	"0x0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1150
l__unnamed_cfstring_.1150:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1149
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.1152:                            ; @.str.1152
	.asciz	"layerId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1153
l__unnamed_cfstring_.1153:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1152
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.1155:                            ; @.str.1155
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1156
l__unnamed_cfstring_.1156:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1155
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1158:                            ; @.str.1158
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1159
l__unnamed_cfstring_.1159:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1158
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.1093
	.quad	l__unnamed_cfstring_.1096
	.quad	l__unnamed_cfstring_.1099
	.quad	l__unnamed_cfstring_.1102
	.quad	l__unnamed_cfstring_.1105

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
