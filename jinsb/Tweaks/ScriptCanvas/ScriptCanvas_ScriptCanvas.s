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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh10:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh11:
	adrp	x2, l__unnamed_cfstring_.333@PAGE
Lloh12:
	add	x2, x2, l__unnamed_cfstring_.333@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.148@PAGE
Lloh14:
	add	x2, x2, l__unnamed_cfstring_.148@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh20:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh21:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGE
Lloh22:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	mov	x8, x0
	mov	w0, #0                          ; =0x0
	tbz	w8, #0, LBB5_12
; %bb.11:
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh24:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh45:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh46:
	adrp	x2, l__unnamed_cfstring_.148@PAGE
Lloh47:
	add	x2, x2, l__unnamed_cfstring_.148@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh49:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x27
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh50:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGE
Lloh51:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB5_43
; %bb.40:
Lloh52:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh53:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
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
	adrp	x26, _gBufH@PAGE
	b.gt	LBB5_48
; %bb.47:
	ldr	w8, [x26, _gBufH@PAGEOFF]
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
	ldr	w8, [x26, _gBufH@PAGEOFF]
	scvtf	d0, w8
	ldr	d1, [x21, _gRenderScale@PAGEOFF]
	fdiv	d9, d0, d1
LBB5_52:
Lloh60:
	adrp	x8, _gShmLocal@PAGE
Lloh61:
	ldr	x8, [x8, _gShmLocal@PAGEOFF]
	adrp	x28, _gSlotSize@PAGE
	ldr	x9, [x28, _gSlotSize@PAGEOFF]
	mul	x9, x9, x23
	add	x19, x8, x9
	bl	_CACurrentMediaTime
	mov.16b	v10, v0
	ldr	x1, [x28, _gSlotSize@PAGEOFF]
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
	ldr	w8, [x26, _gBufH@PAGEOFF]
	scvtf	d1, w8
	movi.2d	v0, #0000000000000000
	mov	x0, x24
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.845@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.845@PAGEOFF]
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
	adrp	x28, l__unnamed_cfstring_.852@PAGE
Lloh80:
	add	x28, x28, l__unnamed_cfstring_.852@PAGEOFF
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.889@PAGE
Lloh97:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.889@PAGEOFF]
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh99:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
	str	x8, [sp, #240]                  ; 8-byte Folded Spill
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.884@PAGE
Lloh101:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.884@PAGEOFF]
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.924@PAGE
Lloh103:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.924@PAGEOFF]
	str	x8, [sp, #136]                  ; 8-byte Folded Spill
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh105:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	stp	x23, x8, [sp, #208]             ; 16-byte Folded Spill
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.643@PAGE
Lloh107:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.643@PAGEOFF]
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
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh109:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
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
	adrp	x2, l__unnamed_cfstring_.855@PAGE
Lloh113:
	add	x2, x2, l__unnamed_cfstring_.855@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.922@PAGE
Lloh115:
	add	x2, x2, l__unnamed_cfstring_.922@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.858@PAGE
Lloh119:
	add	x2, x2, l__unnamed_cfstring_.858@PAGEOFF
	bl	_objc_msgSend
Ltmp17:
; %bb.82:                               ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_108
; %bb.83:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp265:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh120:
	adrp	x2, l__unnamed_cfstring_.861@PAGE
Lloh121:
	add	x2, x2, l__unnamed_cfstring_.861@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.864@PAGE
Lloh123:
	add	x2, x2, l__unnamed_cfstring_.864@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.867@PAGE
Lloh125:
	add	x2, x2, l__unnamed_cfstring_.867@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.870@PAGE
Lloh127:
	add	x2, x2, l__unnamed_cfstring_.870@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.873@PAGE
Lloh129:
	add	x2, x2, l__unnamed_cfstring_.873@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.876@PAGE
Lloh131:
	add	x2, x2, l__unnamed_cfstring_.876@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.879@PAGE
Lloh133:
	add	x2, x2, l__unnamed_cfstring_.879@PAGEOFF
	bl	_objc_msgSend
Ltmp19:
; %bb.109:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_146
; %bb.110:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp196:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh134:
	adrp	x2, l__unnamed_cfstring_.882@PAGE
Lloh135:
	add	x2, x2, l__unnamed_cfstring_.882@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
Ltmp197:
; %bb.111:                              ;   in Loop: Header=BB5_63 Depth=2
Lloh136:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGE
Lloh137:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGEOFF]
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
	adrp	x19, l__unnamed_cfstring_.60@PAGE
Lloh139:
	add	x19, x19, l__unnamed_cfstring_.60@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.927@PAGE
Lloh141:
	add	x2, x2, l__unnamed_cfstring_.927@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.930@PAGE
Lloh143:
	add	x2, x2, l__unnamed_cfstring_.930@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.933@PAGE
Lloh145:
	add	x2, x2, l__unnamed_cfstring_.933@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp338:
; %bb.128:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh146:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh147:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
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
	adrp	x2, l__unnamed_cfstring_.933@PAGE
Lloh149:
	add	x2, x2, l__unnamed_cfstring_.933@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.936@PAGE
Lloh151:
	add	x2, x2, l__unnamed_cfstring_.936@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.936@PAGE
Lloh153:
	add	x2, x2, l__unnamed_cfstring_.936@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp354:
; %bb.140:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x20, x0
Lloh154:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh155:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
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
	adrp	x2, l__unnamed_cfstring_.936@PAGE
Lloh157:
	add	x2, x2, l__unnamed_cfstring_.936@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.892@PAGE
Lloh159:
	add	x2, x2, l__unnamed_cfstring_.892@PAGEOFF
	bl	_objc_msgSend
Ltmp21:
; %bb.147:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_276
; %bb.148:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp134:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh160:
	adrp	x2, l__unnamed_cfstring_.895@PAGE
Lloh161:
	add	x2, x2, l__unnamed_cfstring_.895@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.898@PAGE
Lloh163:
	add	x2, x2, l__unnamed_cfstring_.898@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.901@PAGE
Lloh165:
	add	x2, x2, l__unnamed_cfstring_.901@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.873@PAGE
Lloh167:
	add	x2, x2, l__unnamed_cfstring_.873@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.904@PAGE
Lloh169:
	add	x2, x2, l__unnamed_cfstring_.904@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp159:
; %bb.161:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh170:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh171:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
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
	adrp	x2, l__unnamed_cfstring_.904@PAGE
Lloh173:
	add	x2, x2, l__unnamed_cfstring_.904@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.939@PAGE
Lloh175:
	add	x2, x2, l__unnamed_cfstring_.939@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.895@PAGE
Lloh177:
	add	x2, x2, l__unnamed_cfstring_.895@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.898@PAGE
Lloh179:
	add	x2, x2, l__unnamed_cfstring_.898@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.942@PAGE
Lloh181:
	add	x2, x2, l__unnamed_cfstring_.942@PAGEOFF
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
	adrp	x8, l__unnamed_cfstring_.945@PAGE
Lloh185:
	add	x8, x8, l__unnamed_cfstring_.945@PAGEOFF
	str	x8, [sp, #320]                  ; 8-byte Folded Spill
	tbz	w0, #0, LBB5_191
; %bb.190:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp393:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh186:
	adrp	x2, l__unnamed_cfstring_.942@PAGE
Lloh187:
	add	x2, x2, l__unnamed_cfstring_.942@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.873@PAGE
Lloh189:
	add	x2, x2, l__unnamed_cfstring_.873@PAGEOFF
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
	adrp	x8, l_.str.947@PAGE
Lloh191:
	add	x8, x8, l_.str.947@PAGEOFF
Lloh192:
	adrp	x9, l_.str.946@PAGE
Lloh193:
	add	x9, x9, l_.str.946@PAGEOFF
	csel	x8, x9, x8, ge
Lloh194:
	adrp	x9, l_.str.949@PAGE
Lloh195:
	add	x9, x9, l_.str.949@PAGEOFF
Lloh196:
	adrp	x10, l_.str.948@PAGE
Lloh197:
	add	x10, x10, l_.str.948@PAGEOFF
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
	adrp	x8, l_.str.644@PAGE
Lloh199:
	add	x8, x8, l_.str.644@PAGEOFF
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
	adrp	x2, l_.str.950@PAGE
Lloh201:
	add	x2, x2, l_.str.950@PAGEOFF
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
	adrp	x2, l_.str.957@PAGE
Lloh207:
	add	x2, x2, l_.str.957@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.953@PAGE
Lloh225:
	add	x2, x2, l__unnamed_cfstring_.953@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.956@PAGE
Lloh227:
	add	x2, x2, l__unnamed_cfstring_.956@PAGEOFF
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
	adrp	x28, l__unnamed_cfstring_.852@PAGE
Lloh231:
	add	x28, x28, l__unnamed_cfstring_.852@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.907@PAGE
Lloh233:
	add	x2, x2, l__unnamed_cfstring_.907@PAGEOFF
	bl	_objc_msgSend
Ltmp23:
; %bb.277:                              ;   in Loop: Header=BB5_63 Depth=2
	tbnz	w0, #0, LBB5_280
; %bb.278:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp24:
	ldp	x1, x0, [sp, #328]              ; 16-byte Folded Reload
Lloh234:
	adrp	x2, l__unnamed_cfstring_.910@PAGE
Lloh235:
	add	x2, x2, l__unnamed_cfstring_.910@PAGEOFF
	bl	_objc_msgSend
Ltmp25:
; %bb.279:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_271
LBB5_280:                               ;   in Loop: Header=BB5_63 Depth=2
Ltmp26:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh236:
	adrp	x2, l__unnamed_cfstring_.895@PAGE
Lloh237:
	add	x2, x2, l__unnamed_cfstring_.895@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.898@PAGE
Lloh239:
	add	x2, x2, l__unnamed_cfstring_.898@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.913@PAGE
Lloh241:
	add	x2, x2, l__unnamed_cfstring_.913@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.916@PAGE
Lloh243:
	add	x2, x2, l__unnamed_cfstring_.916@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.873@PAGE
Lloh245:
	add	x2, x2, l__unnamed_cfstring_.873@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.907@PAGE
Lloh247:
	add	x2, x2, l__unnamed_cfstring_.907@PAGEOFF
	bl	_objc_msgSend
Ltmp57:
; %bb.298:                              ;   in Loop: Header=BB5_63 Depth=2
	cbz	w0, LBB5_352
; %bb.299:                              ;   in Loop: Header=BB5_63 Depth=2
Ltmp98:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	mov	x1, x25
Lloh248:
	adrp	x2, l__unnamed_cfstring_.904@PAGE
Lloh249:
	add	x2, x2, l__unnamed_cfstring_.904@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp99:
; %bb.300:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh250:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh251:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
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
	adrp	x2, l__unnamed_cfstring_.904@PAGE
Lloh253:
	add	x2, x2, l__unnamed_cfstring_.904@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.873@PAGE
Lloh255:
	add	x2, x2, l__unnamed_cfstring_.873@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.876@PAGE
Lloh257:
	add	x2, x2, l__unnamed_cfstring_.876@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.887@PAGE
Lloh259:
	add	x2, x2, l__unnamed_cfstring_.887@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.335:                              ;   in Loop: Header=BB5_63 Depth=2
	mov	x19, x0
Lloh260:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh261:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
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
	adrp	x2, l__unnamed_cfstring_.887@PAGE
Lloh263:
	add	x2, x2, l__unnamed_cfstring_.887@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.876@PAGE
Lloh265:
	add	x2, x2, l__unnamed_cfstring_.876@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.919@PAGE
Lloh267:
	add	x2, x2, l__unnamed_cfstring_.919@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.876@PAGE
Lloh273:
	add	x2, x2, l__unnamed_cfstring_.876@PAGEOFF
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
	adrp	x2, l__unnamed_cfstring_.876@PAGE
Lloh275:
	add	x2, x2, l__unnamed_cfstring_.876@PAGEOFF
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
	adrp	x28, l__unnamed_cfstring_.852@PAGE
Lloh277:
	add	x28, x28, l__unnamed_cfstring_.852@PAGEOFF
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
	adrp	x12, _gBufH@PAGE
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
	adrp	x1, l_.str.511@PAGE
Lloh281:
	add	x1, x1, l_.str.511@PAGEOFF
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
	ldrsw	x11, [x12, _gBufH@PAGEOFF]
Lloh290:
	adrp	x12, _gBufStride@PAGE
Lloh291:
	ldrsw	x12, [x12, _gBufStride@PAGEOFF]
Ltmp489:
	mov	w13, #16385                     ; =0x4001
	stp	x8, x13, [sp, #40]
	mov	w8, #8                          ; =0x8
	stp	x8, x12, [sp, #24]
	stp	x10, x11, [sp, #8]
Lloh292:
	adrp	x0, l_.str.846@PAGE
Lloh293:
	add	x0, x0, l_.str.846@PAGEOFF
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
Lloh294:
	adrp	x0, l_.str.847@PAGE
Lloh295:
	add	x0, x0, l_.str.847@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp492:
; %bb.405:
Ltmp493:
	mov	x19, x0
	str	x20, [sp]
Lloh296:
	adrp	x0, l_.str.848@PAGE
Lloh297:
	add	x0, x0, l_.str.848@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp494:
; %bb.406:
	cbz	x19, LBB5_413
; %bb.407:
	ldr	x0, [x21, _gLayerRemote@PAGEOFF]
Ltmp495:
	str	x19, [sp]
Lloh298:
	adrp	x1, l_.str.511@PAGE
Lloh299:
	add	x1, x1, l_.str.511@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp496:
; %bb.408:
Ltmp497:
	str	x19, [sp]
Lloh300:
	adrp	x0, l_.str.849@PAGE
Lloh301:
	add	x0, x0, l_.str.849@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp498:
; %bb.409:
Lloh302:
	adrp	x8, _gLegacyPresentCalls@PAGE
Lloh303:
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
Lloh304:
	adrp	x0, _gExecLock@PAGE
Lloh305:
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
Lloh306:
	adrp	x8, lCPI5_4@PAGE
Lloh307:
	ldr	d1, [x8, lCPI5_4@PAGEOFF]
	fmul	d8, d0, d1
	fcmp	d8, #0.0
	cset	w8, ge
Lloh308:
	adrp	x9, lCPI5_15@PAGE
Lloh309:
	ldr	d0, [x9, lCPI5_15@PAGEOFF]
	fcmp	d8, d0
	csel	w8, wzr, w8, pl
	and	w8, w19, w8
	cmp	w8, #1
	b.ne	LBB5_420
; %bb.418:
Ltmp509:
Lloh310:
	adrp	x0, _gRenderLock@PAGE
Lloh311:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp510:
; %bb.419:
Lloh312:
	adrp	x8, _gLastDrawTime@PAGE
	ldr	d0, [sp, #264]                  ; 8-byte Folded Reload
	str	d0, [x8, _gLastDrawTime@PAGEOFF]
Lloh313:
	adrp	x8, _gFpsWindowDraws@PAGE
	ldr	w9, [x8, _gFpsWindowDraws@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh314:
	adrp	x8, _gDrawMs@PAGE
	ldr	d0, [x8, _gDrawMs@PAGEOFF]
Lloh315:
	adrp	x9, lCPI5_16@PAGE
Lloh316:
	ldr	d1, [x9, lCPI5_16@PAGEOFF]
	fmul	d2, d8, d1
Lloh317:
	adrp	x9, lCPI5_17@PAGE
Lloh318:
	ldr	d3, [x9, lCPI5_17@PAGEOFF]
	fmadd	d2, d0, d3, d2
	fcmp	d0, #0.0
	fcsel	d0, d2, d8, gt
	str	d0, [x8, _gDrawMs@PAGEOFF]
Lloh319:
	adrp	x8, _gDrawClearMs@PAGE
	ldr	d0, [x8, _gDrawClearMs@PAGEOFF]
Lloh320:
	adrp	x9, _gLastClearMs@PAGE
Lloh321:
	ldr	d2, [x9, _gLastClearMs@PAGEOFF]
	fmul	d4, d2, d1
	fmadd	d4, d0, d3, d4
	fcmp	d0, #0.0
	fcsel	d0, d4, d2, gt
	str	d0, [x8, _gDrawClearMs@PAGEOFF]
Lloh322:
	adrp	x8, _gDrawRenderMs@PAGE
	ldr	d0, [x8, _gDrawRenderMs@PAGEOFF]
Lloh323:
	adrp	x9, _gLastRenderMs@PAGE
Lloh324:
	ldr	d4, [x9, _gLastRenderMs@PAGEOFF]
	fmul	d5, d4, d1
	fmadd	d5, d0, d3, d5
	fcmp	d0, #0.0
	fcsel	d0, d5, d4, gt
	str	d0, [x8, _gDrawRenderMs@PAGEOFF]
Lloh325:
	adrp	x8, _gDrawPresentMs@PAGE
	ldr	d0, [x8, _gDrawPresentMs@PAGEOFF]
Lloh326:
	adrp	x9, _gLastPresentMs@PAGE
Lloh327:
	ldr	d5, [x9, _gLastPresentMs@PAGEOFF]
	fmul	d6, d5, d1
	fmadd	d6, d0, d3, d6
	fcmp	d0, #0.0
	fcsel	d0, d6, d5, gt
	str	d0, [x8, _gDrawPresentMs@PAGEOFF]
	fsub	d0, d8, d2
	fsub	d0, d0, d4
	fsub	d0, d0, d5
	fcmp	d0, #0.0
	movi.2d	v2, #0000000000000000
	fcsel	d0, d2, d0, mi
Lloh328:
	adrp	x8, _gDrawOverheadMs@PAGE
	ldr	d2, [x8, _gDrawOverheadMs@PAGEOFF]
	fmul	d1, d0, d1
	fmadd	d1, d2, d3, d1
	fcmp	d2, #0.0
	fcsel	d0, d1, d0, gt
	str	d0, [x8, _gDrawOverheadMs@PAGEOFF]
Ltmp511:
Lloh329:
	adrp	x0, _gRenderLock@PAGE
Lloh330:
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
Lloh331:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh332:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh333:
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
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpAdd	Lloh294, Lloh295
	.loh AdrpAdd	Lloh296, Lloh297
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpAdd	Lloh302, Lloh303
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdd	Lloh310, Lloh311
	.loh AdrpAdd	Lloh329, Lloh330
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpAdrp	Lloh325, Lloh328
	.loh AdrpAdrp	Lloh323, Lloh326
	.loh AdrpLdr	Lloh323, Lloh324
	.loh AdrpAdrp	Lloh322, Lloh325
	.loh AdrpAdrp	Lloh320, Lloh323
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpAdrp	Lloh319, Lloh322
	.loh AdrpAdrp	Lloh317, Lloh320
	.loh AdrpLdr	Lloh317, Lloh318
	.loh AdrpAdrp	Lloh315, Lloh317
	.loh AdrpLdr	Lloh315, Lloh316
	.loh AdrpAdrp	Lloh314, Lloh319
	.loh AdrpAdrp	Lloh313, Lloh314
	.loh AdrpAdrp	Lloh312, Lloh313
	.loh AdrpLdrGotLdr	Lloh331, Lloh332, Lloh333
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
Ltmp1712:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1712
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
Lloh334:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh335:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Lloh336:
	adrp	x20, l__unnamed_cfstring_@PAGE
Lloh337:
	add	x20, x20, l__unnamed_cfstring_@PAGEOFF
	tbz	w0, #0, LBB7_2
; %bb.1:
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
	csel	x20, x20, x19, eq
LBB7_2:
	mov	x0, x20
	bl	_objc_retain
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh341:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh342:
	adrp	x2, l__unnamed_cfstring_.11@PAGE
Lloh343:
	add	x2, x2, l__unnamed_cfstring_.11@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB7_4
; %bb.3:
Lloh344:
	adrp	x2, l__unnamed_cfstring_.16@PAGE
Lloh345:
	add	x2, x2, l__unnamed_cfstring_.16@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbz	w0, #0, LBB7_9
LBB7_4:
Lloh346:
	adrp	x22, l__unnamed_cfstring_.19@PAGE
Lloh347:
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
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh349:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	ldr	x8, [x20, _gRecordMode@PAGEOFF]
	str	x0, [x20, _gRecordMode@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x20, _gRecordMode@PAGEOFF]
	str	x8, [sp]
Lloh350:
	adrp	x0, l__unnamed_cfstring_.27@PAGE
Lloh351:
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
	tbz	x16, #62, Ltmp1713
	brk	#0xc471
Ltmp1713:
	b	_objc_release
LBB7_9:
Lloh352:
	adrp	x22, l__unnamed_cfstring_.19@PAGE
Lloh353:
	add	x22, x22, l__unnamed_cfstring_.19@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB7_5
; %bb.10:
Lloh354:
	adrp	x2, l__unnamed_cfstring_.22@PAGE
Lloh355:
	add	x2, x2, l__unnamed_cfstring_.22@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Lloh356:
	adrp	x22, l__unnamed_cfstring_@PAGE
Lloh357:
	add	x22, x22, l__unnamed_cfstring_@PAGEOFF
	tbnz	w0, #0, LBB7_5
; %bb.11:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	b	LBB7_5
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpAdd	Lloh342, Lloh343
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpAdd	Lloh344, Lloh345
	.loh AdrpAdd	Lloh346, Lloh347
	.loh AdrpAdd	Lloh350, Lloh351
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpAdd	Lloh352, Lloh353
	.loh AdrpAdd	Lloh356, Lloh357
	.loh AdrpAdd	Lloh354, Lloh355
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
Lloh358:
	adrp	x8, _gScreenRemote@PAGE
Lloh359:
	ldr	x0, [x8, _gScreenRemote@PAGEOFF]
	adrp	x23, _gRecordMode@PAGE
Lloh360:
	adrp	x22, l__unnamed_cfstring_@PAGE
Lloh361:
	add	x22, x22, l__unnamed_cfstring_@PAGEOFF
	cbz	x0, LBB8_4
; %bb.1:
Ltmp516:
Lloh362:
	adrp	x1, l_.str.506@PAGE
Lloh363:
	add	x1, x1, l_.str.506@PAGEOFF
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
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh365:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh366:
	adrp	x2, l__unnamed_cfstring_.19@PAGE
Lloh367:
	add	x2, x2, l__unnamed_cfstring_.19@PAGEOFF
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB8_7
; %bb.6:
Lloh368:
	adrp	x2, l__unnamed_cfstring_.11@PAGE
Lloh369:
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
Lloh370:
	adrp	x2, l__unnamed_cfstring_.16@PAGE
Lloh371:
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
Lloh372:
	adrp	x0, _gRenderLock@PAGE
Lloh373:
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
Lloh374:
	adrp	x8, _gActiveScene@PAGE
Lloh375:
	ldr	x8, [x8, _gActiveScene@PAGEOFF]
	cbz	x8, LBB8_15
; %bb.14:
	adrp	x8, _gNeedsDraw@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gNeedsDraw@PAGEOFF]
LBB8_15:
Lloh376:
	adrp	x0, _gRenderLock@PAGE
Lloh377:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	orr	w8, w20, w25
	cmp	w8, #1
	b.ne	LBB8_25
; %bb.16:
Lloh378:
	adrp	x0, _gExecLock@PAGE
Lloh379:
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
Lloh380:
	adrp	x1, l_.str.510@PAGE
Lloh381:
	add	x1, x1, l_.str.510@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp520:
; %bb.20:
	ldr	x0, [x20, _gLayerRemote@PAGEOFF]
Lloh382:
	adrp	x1, l_.str.511@PAGE
Lloh383:
	add	x1, x1, l_.str.511@PAGEOFF
	b	LBB8_22
LBB8_21:
Lloh384:
	adrp	x1, l_.str.510@PAGE
Lloh385:
	add	x1, x1, l_.str.510@PAGEOFF
LBB8_22:
Ltmp521:
	str	xzr, [sp]
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp522:
LBB8_23:
Lloh386:
	adrp	x0, _gExecLock@PAGE
Lloh387:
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
Lloh388:
	adrp	x0, l__unnamed_cfstring_.509@PAGE
Lloh389:
	add	x0, x0, l__unnamed_cfstring_.509@PAGEOFF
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
	.loh AdrpAdd	Lloh360, Lloh361
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpAdd	Lloh362, Lloh363
	.loh AdrpAdd	Lloh366, Lloh367
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpAdd	Lloh368, Lloh369
	.loh AdrpAdd	Lloh370, Lloh371
	.loh AdrpAdd	Lloh372, Lloh373
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpAdd	Lloh376, Lloh377
	.loh AdrpAdd	Lloh378, Lloh379
	.loh AdrpAdd	Lloh380, Lloh381
	.loh AdrpAdd	Lloh382, Lloh383
	.loh AdrpAdd	Lloh384, Lloh385
	.loh AdrpAdd	Lloh386, Lloh387
	.loh AdrpAdd	Lloh388, Lloh389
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
Ltmp1714:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1714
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
Lloh390:
	adrp	x8, _gRecordMode@PAGE
Lloh391:
	ldr	x8, [x8, _gRecordMode@PAGEOFF]
Lloh392:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh393:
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
	tbz	x16, #62, Ltmp1715
	brk	#0xc471
Ltmp1715:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh392, Lloh393
	.loh AdrpLdr	Lloh390, Lloh391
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
Lloh394:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh395:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Lloh396:
	adrp	x23, l__unnamed_cfstring_.30@PAGE
Lloh397:
	add	x23, x23, l__unnamed_cfstring_.30@PAGEOFF
	mov	x21, x23
	tbz	w0, #0, LBB10_2
; %bb.1:
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
	csel	x21, x23, x19, eq
LBB10_2:
	mov	x0, x21
	bl	_objc_retain
Lloh400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh401:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh402:
	adrp	x22, l__unnamed_cfstring_.33@PAGE
Lloh403:
	add	x22, x22, l__unnamed_cfstring_.33@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_8
; %bb.3:
Lloh404:
	adrp	x2, l__unnamed_cfstring_.36@PAGE
Lloh405:
	add	x2, x2, l__unnamed_cfstring_.36@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_8
; %bb.4:
Lloh406:
	adrp	x2, l__unnamed_cfstring_.39@PAGE
Lloh407:
	add	x2, x2, l__unnamed_cfstring_.39@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_8
; %bb.5:
Lloh408:
	adrp	x2, l__unnamed_cfstring_.42@PAGE
Lloh409:
	add	x2, x2, l__unnamed_cfstring_.42@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_8
; %bb.6:
Lloh410:
	adrp	x2, l__unnamed_cfstring_.45@PAGE
Lloh411:
	add	x2, x2, l__unnamed_cfstring_.45@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_8
; %bb.7:
Lloh412:
	adrp	x2, l__unnamed_cfstring_.48@PAGE
Lloh413:
	add	x2, x2, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	cmp	w0, #0
	csel	x22, x22, x23, ne
LBB10_8:
	mov	x0, x21
	bl	_objc_release
	adrp	x21, _gCaptureProtection@PAGE
	ldr	x0, [x21, _gCaptureProtection@PAGEOFF]
	cbz	x0, LBB10_10
; %bb.9:
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB10_12
LBB10_10:
Lloh414:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh415:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	ldr	x8, [x21, _gCaptureProtection@PAGEOFF]
	str	x0, [x21, _gCaptureProtection@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh416:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh417:
	add	x2, x2, l__unnamed_cfstring_.30@PAGEOFF
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	mov	x20, x0
	ldr	x22, [x21, _gCaptureProtection@PAGEOFF]
	bl	_sc_capture_method_norm
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x22, x0, [sp]
Lloh418:
	adrp	x0, l__unnamed_cfstring_.51@PAGE
Lloh419:
	add	x0, x0, l__unnamed_cfstring_.51@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	bl	_objc_release
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB10_12
; %bb.11:
	bl	_sc_capture_protection_undo
	eor	w0, w20, #0x1
	bl	_sc_apply_capture_protection
LBB10_12:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1716
	brk	#0xc471
Ltmp1716:
	b	_objc_release
	.loh AdrpAdd	Lloh396, Lloh397
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpAdd	Lloh402, Lloh403
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpAdd	Lloh404, Lloh405
	.loh AdrpAdd	Lloh406, Lloh407
	.loh AdrpAdd	Lloh408, Lloh409
	.loh AdrpAdd	Lloh410, Lloh411
	.loh AdrpAdd	Lloh412, Lloh413
	.loh AdrpAdd	Lloh418, Lloh419
	.loh AdrpAdd	Lloh416, Lloh417
	.loh AdrpLdr	Lloh414, Lloh415
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_capture_method_norm
_sc_capture_method_norm:                ; @sc_capture_method_norm
	.cfi_startproc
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
Lloh420:
	adrp	x8, _gCaptureMethodHint@PAGE
Lloh421:
	ldr	x8, [x8, _gCaptureMethodHint@PAGEOFF]
Lloh422:
	adrp	x22, l__unnamed_cfstring_.54@PAGE
Lloh423:
	add	x22, x22, l__unnamed_cfstring_.54@PAGEOFF
	cmp	x8, #0
	csel	x19, x22, x8, eq
	mov	x0, x19
	bl	_objc_retain
Lloh424:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.513@PAGE
Lloh425:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.513@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh426:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.514@PAGE
Lloh427:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.514@PAGEOFF]
Lloh428:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.516@PAGE
Lloh429:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.516@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh430:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.518@PAGE
Lloh431:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.518@PAGEOFF]
	mov	x0, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh432:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh433:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh434:
	adrp	x2, l__unnamed_cfstring_.521@PAGE
Lloh435:
	add	x2, x2, l__unnamed_cfstring_.521@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.1:
Lloh436:
	adrp	x2, l__unnamed_cfstring_.208@PAGE
Lloh437:
	add	x2, x2, l__unnamed_cfstring_.208@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.2:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.3:
Lloh438:
	adrp	x2, l__unnamed_cfstring_.524@PAGE
Lloh439:
	add	x2, x2, l__unnamed_cfstring_.524@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.4:
Lloh440:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh441:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh442:
	adrp	x23, l__unnamed_cfstring_.54@PAGE
Lloh443:
	add	x23, x23, l__unnamed_cfstring_.54@PAGEOFF
	cbz	x0, LBB11_21
; %bb.5:
Lloh444:
	adrp	x22, l__unnamed_cfstring_.527@PAGE
Lloh445:
	add	x22, x22, l__unnamed_cfstring_.527@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.6:
Lloh446:
	adrp	x2, l__unnamed_cfstring_.530@PAGE
Lloh447:
	add	x2, x2, l__unnamed_cfstring_.530@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.7:
Lloh448:
	adrp	x2, l__unnamed_cfstring_.533@PAGE
Lloh449:
	add	x2, x2, l__unnamed_cfstring_.533@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.8:
Lloh450:
	adrp	x22, l__unnamed_cfstring_.536@PAGE
Lloh451:
	add	x22, x22, l__unnamed_cfstring_.536@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.9:
Lloh452:
	adrp	x2, l__unnamed_cfstring_.539@PAGE
Lloh453:
	add	x2, x2, l__unnamed_cfstring_.539@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.10:
Lloh454:
	adrp	x2, l__unnamed_cfstring_.542@PAGE
Lloh455:
	add	x2, x2, l__unnamed_cfstring_.542@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.11:
Lloh456:
	adrp	x22, l__unnamed_cfstring_.545@PAGE
Lloh457:
	add	x22, x22, l__unnamed_cfstring_.545@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.12:
Lloh458:
	adrp	x2, l__unnamed_cfstring_.548@PAGE
Lloh459:
	add	x2, x2, l__unnamed_cfstring_.548@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.13:
Lloh460:
	adrp	x22, l__unnamed_cfstring_.551@PAGE
Lloh461:
	add	x22, x22, l__unnamed_cfstring_.551@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.14:
Lloh462:
	adrp	x2, l__unnamed_cfstring_.554@PAGE
Lloh463:
	add	x2, x2, l__unnamed_cfstring_.554@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.15:
Lloh464:
	adrp	x22, l__unnamed_cfstring_.557@PAGE
Lloh465:
	add	x22, x22, l__unnamed_cfstring_.557@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.16:
Lloh466:
	adrp	x2, l__unnamed_cfstring_.560@PAGE
Lloh467:
	add	x2, x2, l__unnamed_cfstring_.560@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.17:
Lloh468:
	adrp	x22, l__unnamed_cfstring_.505@PAGE
Lloh469:
	add	x22, x22, l__unnamed_cfstring_.505@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.18:
Lloh470:
	adrp	x2, l__unnamed_cfstring_.563@PAGE
Lloh471:
	add	x2, x2, l__unnamed_cfstring_.563@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.19:
Lloh472:
	adrp	x2, l__unnamed_cfstring_.566@PAGE
Lloh473:
	add	x2, x2, l__unnamed_cfstring_.566@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB11_22
; %bb.20:
Lloh474:
	adrp	x22, l__unnamed_cfstring_.569@PAGE
Lloh475:
	add	x22, x22, l__unnamed_cfstring_.569@PAGEOFF
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	cmp	w0, #0
	csel	x22, x22, x23, ne
	b	LBB11_22
LBB11_21:
	mov	x22, x23
LBB11_22:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x22
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh434, Lloh435
	.loh AdrpLdr	Lloh432, Lloh433
	.loh AdrpLdr	Lloh430, Lloh431
	.loh AdrpLdr	Lloh428, Lloh429
	.loh AdrpAdrp	Lloh426, Lloh428
	.loh AdrpLdr	Lloh426, Lloh427
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpAdd	Lloh422, Lloh423
	.loh AdrpLdr	Lloh420, Lloh421
	.loh AdrpAdd	Lloh436, Lloh437
	.loh AdrpAdd	Lloh438, Lloh439
	.loh AdrpAdd	Lloh442, Lloh443
	.loh AdrpLdr	Lloh440, Lloh441
	.loh AdrpAdd	Lloh444, Lloh445
	.loh AdrpAdd	Lloh446, Lloh447
	.loh AdrpAdd	Lloh448, Lloh449
	.loh AdrpAdd	Lloh450, Lloh451
	.loh AdrpAdd	Lloh452, Lloh453
	.loh AdrpAdd	Lloh454, Lloh455
	.loh AdrpAdd	Lloh456, Lloh457
	.loh AdrpAdd	Lloh458, Lloh459
	.loh AdrpAdd	Lloh460, Lloh461
	.loh AdrpAdd	Lloh462, Lloh463
	.loh AdrpAdd	Lloh464, Lloh465
	.loh AdrpAdd	Lloh466, Lloh467
	.loh AdrpAdd	Lloh468, Lloh469
	.loh AdrpAdd	Lloh470, Lloh471
	.loh AdrpAdd	Lloh472, Lloh473
	.loh AdrpAdd	Lloh474, Lloh475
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
Lloh476:
	adrp	x8, _gWin@PAGE
Lloh477:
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
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.571@PAGE
	cbz	x19, LBB12_3
; %bb.1:
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x22, x0
	cbz	x20, LBB12_4
LBB12_2:
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
	b	LBB12_5
LBB12_3:
	mov	x22, #0                         ; =0x0
	cbnz	x20, LBB12_2
LBB12_4:
	mov	x21, #0                         ; =0x0
LBB12_5:
	adrp	x24, _gCaptureWinSetter@PAGE
	ldrb	w8, [x24, _gCaptureWinSetter@PAGEOFF]
	cmp	w8, #0
	ccmp	x22, #0, #4, ne
	b.eq	LBB12_7
; %bb.6:
Ltmp524:
	str	xzr, [sp]
Lloh478:
	adrp	x1, _gCaptureWinSetter@PAGE
Lloh479:
	add	x1, x1, _gCaptureWinSetter@PAGEOFF
	mov	x0, x22
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp525:
LBB12_7:
	adrp	x22, _gCaptureLayerSetter@PAGE
	ldrb	w8, [x22, _gCaptureLayerSetter@PAGEOFF]
	cbz	w8, LBB12_10
; %bb.8:
	cbz	x21, LBB12_10
; %bb.9:
Ltmp527:
	str	xzr, [sp]
Lloh480:
	adrp	x1, _gCaptureLayerSetter@PAGE
Lloh481:
	add	x1, x1, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp528:
LBB12_10:
	adrp	x21, _gCaptureUsedFilters@PAGE
	ldrb	w8, [x21, _gCaptureUsedFilters@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB12_13
; %bb.11:
	ldr	x0, [x23, _gLayer@PAGEOFF]
	cbz	x0, LBB12_13
; %bb.12:
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.573@PAGE
Lloh483:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.573@PAGEOFF]
Ltmp530:
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp531:
LBB12_13:
	mov	w0, #0                          ; =0x0
	bl	_sc_add_secure_field
	strb	wzr, [x24, _gCaptureWinSetter@PAGEOFF]
	strb	wzr, [x22, _gCaptureLayerSetter@PAGEOFF]
	strb	wzr, [x21, _gCaptureUsedFilters@PAGEOFF]
Lloh484:
	adrp	x8, _gCaptureProtectedActive@PAGE
	strb	wzr, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh485:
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
	tbz	x16, #62, Ltmp1717
	brk	#0xc471
Ltmp1717:
	b	_objc_release
LBB12_14:
Ltmp532:
	cmp	w1, #1
	b.ne	LBB12_20
; %bb.15:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB12_13
LBB12_16:
Ltmp529:
	cmp	w1, #1
	b.ne	LBB12_20
; %bb.17:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB12_10
LBB12_18:
Ltmp526:
	cmp	w1, #1
	b.ne	LBB12_20
; %bb.19:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB12_7
LBB12_20:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh476, Lloh477
	.loh AdrpAdd	Lloh478, Lloh479
	.loh AdrpAdd	Lloh480, Lloh481
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpAdrp	Lloh484, Lloh485
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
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
Ltmp1718:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1718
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
	sub	sp, sp, #448
	stp	d9, d8, [sp, #336]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #352]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #368]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #384]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #400]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #416]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #432]            ; 16-byte Folded Spill
	add	x29, sp, #432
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
Lloh486:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh487:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh488:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	tbz	w0, #0, LBB13_4
; %bb.1:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	adrp	x21, _gWin@PAGE
	ldr	x9, [x21, _gWin@PAGEOFF]
	adrp	x28, _gRoot@PAGE
	ldr	x10, [x28, _gRoot@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	ccmp	x10, #0, #4, ne
	b.eq	LBB13_161
; %bb.2:
	bl	_sc_capture_method_norm
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh489:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh490:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh491:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh492:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
	cbz	w0, LBB13_6
; %bb.3:
	bl	_sc_capture_protection_undo
Lloh493:
	adrp	x0, _gCaptureMethod@PAGE
Lloh494:
	add	x0, x0, _gCaptureMethod@PAGEOFF
Lloh495:
	adrp	x1, l_.str.656@PAGE
Lloh496:
	add	x1, x1, l_.str.656@PAGEOFF
	mov	w2, #256                        ; =0x100
	mov	w3, #256                        ; =0x100
	bl	___strlcpy_chk
Lloh497:
	adrp	x8, _gCaptureHierarchy@PAGE
	strb	wzr, [x8, _gCaptureHierarchy@PAGEOFF]
Lloh498:
	adrp	x8, _gCaptureFieldFirstResponder@PAGE
	strb	wzr, [x8, _gCaptureFieldFirstResponder@PAGEOFF]
Lloh499:
	adrp	x8, _gCaptureFieldAlpha@PAGE
	str	wzr, [x8, _gCaptureFieldAlpha@PAGEOFF]
Lloh500:
	adrp	x0, l__unnamed_cfstring_.659@PAGE
Lloh501:
	add	x0, x0, l__unnamed_cfstring_.659@PAGEOFF
	bl	_rl_log
	b	LBB13_160
LBB13_4:
	bl	_sc_capture_protection_undo
Lloh502:
	adrp	x0, _gCaptureMethod@PAGE
Lloh503:
	add	x0, x0, _gCaptureMethod@PAGEOFF
Lloh504:
	adrp	x1, l_.str.652@PAGE
Lloh505:
	add	x1, x1, l_.str.652@PAGEOFF
	mov	w2, #256                        ; =0x100
	mov	w3, #256                        ; =0x100
	bl	___strlcpy_chk
	ldur	x8, [x29, #-112]
Lloh506:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh507:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh508:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_163
; %bb.5:
Lloh509:
	adrp	x0, l__unnamed_cfstring_.655@PAGE
Lloh510:
	add	x0, x0, l__unnamed_cfstring_.655@PAGEOFF
	ldp	x29, x30, [sp, #432]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #416]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #400]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #384]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #368]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #352]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #336]              ; 16-byte Folded Reload
	add	sp, sp, #448
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1719
	brk	#0xc471
Ltmp1719:
	b	_rl_log
LBB13_6:
	adrp	x8, _gCaptureProbeDone@PAGE
	adrp	x20, _gLayer@PAGE
	ldrb	w9, [x8, _gCaptureProbeDone@PAGEOFF]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.571@PAGE
	stp	x23, x19, [sp, #160]            ; 16-byte Folded Spill
	tbnz	w9, #0, LBB13_58
; %bb.7:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCaptureProbeDone@PAGEOFF]
	ldr	x0, [x21, _gWin@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x28, _gRoot@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x20, _gLayer@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x19, LBB13_10
; %bb.8:
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x24, x0
	cbz	x22, LBB13_11
LBB13_9:
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x25, x0
	b	LBB13_12
LBB13_10:
	mov	x24, #0                         ; =0x0
	cbnz	x22, LBB13_9
LBB13_11:
	mov	x25, #0                         ; =0x0
LBB13_12:
	str	x19, [sp, #152]                 ; 8-byte Folded Spill
	cbz	x20, LBB13_14
; %bb.13:
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x26, x0
	b	LBB13_15
LBB13_14:
	mov	x26, #0                         ; =0x0
LBB13_15:
	ldr	x0, [x21, _gWin@PAGEOFF]
Lloh511:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.687@PAGE
Lloh512:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.687@PAGEOFF]
Ltmp533:
	stp	x20, x22, [sp, #136]            ; 16-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp534:
; %bb.16:
Ltmp536:
	mov	x19, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp537:
; %bb.17:
	mov	x20, x0
	cbz	x0, LBB13_20
; %bb.18:
Lloh513:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh514:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp538:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp539:
; %bb.19:
	mov	x21, x0
	b	LBB13_21
LBB13_20:
	mov	x21, #0                         ; =0x0
LBB13_21:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB13_22:
Lloh515:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGE
Lloh516:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGEOFF]
Lloh517:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh518:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
Ltmp541:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp542:
; %bb.23:
Ltmp544:
	mov	x19, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp545:
; %bb.24:
	mov	x20, x0
	cbz	x0, LBB13_27
; %bb.25:
Lloh519:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh520:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp546:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp547:
; %bb.26:
	mov	x22, x0
	b	LBB13_28
LBB13_27:
	mov	x22, #0                         ; =0x0
LBB13_28:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB13_29:
Lloh521:
	adrp	x8, _gWin@PAGE
Lloh522:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh523:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.621@PAGE
Lloh524:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
Ltmp549:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp550:
; %bb.30:
Ltmp552:
	mov	x19, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp553:
; %bb.31:
	mov	x27, x0
	cbz	x0, LBB13_34
; %bb.32:
Lloh525:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh526:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp554:
	mov	x0, x27
	bl	_objc_msgSend
Ltmp555:
; %bb.33:
	mov	x20, x0
	b	LBB13_35
LBB13_34:
	mov	x20, #0                         ; =0x0
LBB13_35:
	mov	x0, x27
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB13_36:
	ldr	x0, [x28, _gRoot@PAGEOFF]
Ltmp557:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp558:
; %bb.37:
Ltmp560:
	mov	x19, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp561:
; %bb.38:
	mov	x23, x0
	cbz	x0, LBB13_40
; %bb.39:
Lloh527:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh528:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp562:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp563:
LBB13_40:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB13_41:
	mov	x0, x24
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
	mov	x0, x25
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	mov	x0, x21
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	mov	x0, x26
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	mov	x0, x22
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
	mov	x0, x20
	bl	_sc_probe_obj_methods
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Lloh529:
	adrp	x0, l_.str.692@PAGE
Lloh530:
	add	x0, x0, l_.str.692@PAGEOFF
	bl	_rl_cstr
	str	x0, [sp]
Lloh531:
	adrp	x0, l_.str.691@PAGE
Lloh532:
	add	x0, x0, l_.str.691@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Lloh533:
	adrp	x8, l__unnamed_cfstring_.208@PAGE
Lloh534:
	add	x8, x8, l__unnamed_cfstring_.208@PAGEOFF
	cbz	x0, LBB13_43
; %bb.42:
	str	x0, [sp]
Lloh535:
	adrp	x0, l_.str.693@PAGE
Lloh536:
	add	x0, x0, l_.str.693@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	b	LBB13_44
LBB13_43:
	str	x8, [sp, #80]                   ; 8-byte Folded Spill
LBB13_44:
Lloh537:
	adrp	x0, l_.str.694@PAGE
Lloh538:
	add	x0, x0, l_.str.694@PAGEOFF
	bl	_rl_cstr
	str	x0, [sp]
Lloh539:
	adrp	x0, l_.str.691@PAGE
Lloh540:
	add	x0, x0, l_.str.691@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Lloh541:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.701@PAGE
Lloh542:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.701@PAGEOFF]
Lloh543:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.703@PAGE
Lloh544:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.703@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	mov	x23, #0                         ; =0x0
Lloh545:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.717@PAGE
Lloh546:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.717@PAGEOFF]
Lloh547:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.724@PAGE
Lloh548:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.724@PAGEOFF]
	stp	x8, x9, [sp, #176]              ; 16-byte Folded Spill
Lloh549:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh550:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh551:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.708@PAGE
Lloh552:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.708@PAGEOFF]
	stp	x8, x9, [sp, #192]              ; 16-byte Folded Spill
Lloh553:
	adrp	x19, _kCapProbe@PAGE
Lloh554:
	add	x19, x19, _kCapProbe@PAGEOFF
Lloh555:
	adrp	x22, l_.str.831@PAGE
Lloh556:
	add	x22, x22, l_.str.831@PAGEOFF
LBB13_45:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB13_49 Depth 2
Lloh557:
	adrp	x8, l___const.sc_probe_capture_candidates.clsNames@PAGE
Lloh558:
	add	x8, x8, l___const.sc_probe_capture_candidates.clsNames@PAGEOFF
	add	x26, x8, x23, lsl #3
	ldr	x24, [sp, #208]                 ; 8-byte Folded Reload
	cmp	x23, #6
	b.eq	LBB13_47
; %bb.46:                               ;   in Loop: Header=BB13_45 Depth=1
	ldr	x0, [x26]
	bl	_rl_class
	mov	x24, x0
LBB13_47:                               ;   in Loop: Header=BB13_45 Depth=1
	cbz	x24, LBB13_55
; %bb.48:                               ;   in Loop: Header=BB13_45 Depth=1
Lloh559:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGE
Lloh560:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGEOFF]
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x28, #0                         ; =0x0
Lloh561:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh562:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Lloh563:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.719@PAGE
Lloh564:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.719@PAGEOFF]
LBB13_49:                               ;   Parent Loop BB13_45 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x27, x19, x28
	ldr	x0, [x27]
	bl	_rl_sel
	stp	x24, x0, [sp]
	mov	x0, x22
	mov	w1, #2                          ; =0x2
	bl	_rl_c
	cbz	x0, LBB13_53
; %bb.50:                               ;   in Loop: Header=BB13_49 Depth=2
Lloh565:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh566:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x2, [x27]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	cbz	x0, LBB13_52
; %bb.51:                               ;   in Loop: Header=BB13_49 Depth=2
	mov	x0, x20
	mov	x1, x25
	mov	x2, x27
	bl	_objc_msgSend
LBB13_52:                               ;   in Loop: Header=BB13_49 Depth=2
	mov	x0, x27
	bl	_objc_release
LBB13_53:                               ;   in Loop: Header=BB13_49 Depth=2
	add	x28, x28, #8
	cmp	x28, #896
	b.ne	LBB13_49
; %bb.54:                               ;   in Loop: Header=BB13_45 Depth=1
	mov	x0, x20
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
Lloh567:
	adrp	x2, l__unnamed_cfstring_.722@PAGE
Lloh568:
	add	x2, x2, l__unnamed_cfstring_.722@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB13_56
LBB13_55:                               ;   in Loop: Header=BB13_45 Depth=1
Lloh569:
	adrp	x21, l__unnamed_cfstring_.60@PAGE
Lloh570:
	add	x21, x21, l__unnamed_cfstring_.60@PAGEOFF
LBB13_56:                               ;   in Loop: Header=BB13_45 Depth=1
	ldr	x20, [x26]
	mov	x0, x21
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	cmp	x0, #0
Lloh571:
	adrp	x8, l__unnamed_cfstring_.685@PAGE
Lloh572:
	add	x8, x8, l__unnamed_cfstring_.685@PAGEOFF
	csel	x8, x8, x21, eq
	stp	x20, x8, [sp]
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
Lloh573:
	adrp	x2, l__unnamed_cfstring_.706@PAGE
Lloh574:
	add	x2, x2, l__unnamed_cfstring_.706@PAGEOFF
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	add	x23, x23, #1
	cmp	x23, #7
	b.ne	LBB13_45
; %bb.57:
Lloh575:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh576:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	cmp	x26, #0
Lloh577:
	adrp	x8, l__unnamed_cfstring_.208@PAGE
Lloh578:
	add	x8, x8, l__unnamed_cfstring_.208@PAGEOFF
	csel	x8, x8, x26, eq
	ldp	x9, x27, [sp, #208]             ; 16-byte Folded Reload
	cmp	x9, #0
	cset	w9, ne
Lloh579:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh580:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	stp	x25, x27, [sp, #56]
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	stp	x23, x24, [sp, #40]
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	stp	x21, x22, [sp, #24]
Lloh581:
	adrp	x2, l__unnamed_cfstring_.711@PAGE
Lloh582:
	add	x2, x2, l__unnamed_cfstring_.711@PAGEOFF
	ldr	x20, [sp, #128]                 ; 8-byte Folded Reload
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
Lloh583:
	adrp	x0, l__unnamed_cfstring_.714@PAGE
Lloh584:
	add	x0, x0, l__unnamed_cfstring_.714@PAGEOFF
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
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldp	x23, x19, [sp, #160]            ; 16-byte Folded Reload
	adrp	x20, _gLayer@PAGE
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.571@PAGE
	adrp	x21, _gWin@PAGE
LBB13_58:
Lloh585:
	adrp	x8, _gCaptureMethod@PAGE
	strb	wzr, [x8, _gCaptureMethod@PAGEOFF]
Lloh586:
	adrp	x8, _gCaptureHierarchy@PAGE
	strb	wzr, [x8, _gCaptureHierarchy@PAGEOFF]
Lloh587:
	adrp	x8, _gCaptureFieldFirstResponder@PAGE
	strb	wzr, [x8, _gCaptureFieldFirstResponder@PAGEOFF]
Lloh588:
	adrp	x8, _gCaptureFieldAlpha@PAGE
	str	wzr, [x8, _gCaptureFieldAlpha@PAGEOFF]
Lloh589:
	adrp	x8, _gCaptureFieldMode@PAGE
	strb	wzr, [x8, _gCaptureFieldMode@PAGEOFF]
	ldr	x0, [x21, _gWin@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, _gLayer@PAGEOFF]
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cbz	x21, LBB13_60
; %bb.59:
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x27, x0
	b	LBB13_61
LBB13_60:
	mov	x27, #0                         ; =0x0
LBB13_61:
	mov	x28, x20
	cbz	x22, LBB13_63
; %bb.62:
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x24, x0
	b	LBB13_64
LBB13_63:
	mov	x24, #0                         ; =0x0
LBB13_64:
Lloh590:
	adrp	x2, l__unnamed_cfstring_.505@PAGE
Lloh591:
	add	x2, x2, l__unnamed_cfstring_.505@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB13_66
; %bb.65:
	mov	w20, #1                         ; =0x1
	b	LBB13_67
LBB13_66:
Lloh592:
	adrp	x2, l__unnamed_cfstring_.569@PAGE
Lloh593:
	add	x2, x2, l__unnamed_cfstring_.569@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x20, x0
LBB13_67:
Lloh594:
	adrp	x2, l__unnamed_cfstring_.557@PAGE
Lloh595:
	add	x2, x2, l__unnamed_cfstring_.557@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB13_69
; %bb.68:
	mov	w26, #1                         ; =0x1
	b	LBB13_70
LBB13_69:
Lloh596:
	adrp	x2, l__unnamed_cfstring_.569@PAGE
Lloh597:
	add	x2, x2, l__unnamed_cfstring_.569@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x26, x0
LBB13_70:
Lloh598:
	adrp	x2, l__unnamed_cfstring_.545@PAGE
Lloh599:
	add	x2, x2, l__unnamed_cfstring_.545@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_73
; %bb.71:
Lloh600:
	adrp	x2, l__unnamed_cfstring_.527@PAGE
Lloh601:
	add	x2, x2, l__unnamed_cfstring_.527@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB13_73
; %bb.72:
Lloh602:
	adrp	x2, l__unnamed_cfstring_.536@PAGE
Lloh603:
	add	x2, x2, l__unnamed_cfstring_.536@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB13_95
LBB13_73:
	mov	w25, #1                         ; =0x1
LBB13_74:
Lloh604:
	adrp	x2, l__unnamed_cfstring_.551@PAGE
Lloh605:
	add	x2, x2, l__unnamed_cfstring_.551@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB13_77
; %bb.75:
	mov	w23, #1                         ; =0x1
	cbnz	w20, LBB13_78
LBB13_76:
	mov	w27, #0                         ; =0x0
	cbnz	w26, LBB13_88
	b	LBB13_102
LBB13_77:
Lloh606:
	adrp	x2, l__unnamed_cfstring_.569@PAGE
Lloh607:
	add	x2, x2, l__unnamed_cfstring_.569@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x23, x0
	cbz	w20, LBB13_76
LBB13_78:
Lloh608:
	adrp	x1, _gCaptureWinSetter@PAGE
Lloh609:
	add	x1, x1, _gCaptureWinSetter@PAGEOFF
	mov	x0, x27
	bl	_sc_find_bool_setter
	cbz	w0, LBB13_87
; %bb.79:
	mov	w20, #1                         ; =0x1
Ltmp565:
	str	x20, [sp]
Lloh610:
	adrp	x19, _gCaptureWinSetter@PAGE
Lloh611:
	add	x19, x19, _gCaptureWinSetter@PAGEOFF
	mov	x0, x27
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp566:
LBB13_80:
Ltmp570:
Lloh612:
	adrp	x0, l_.str.661@PAGE
Lloh613:
	add	x0, x0, l_.str.661@PAGEOFF
	bl	_rl_sel
Ltmp571:
; %bb.81:
Ltmp572:
	str	x0, [sp]
Lloh614:
	adrp	x1, l_.str.660@PAGE
Lloh615:
	add	x1, x1, l_.str.660@PAGEOFF
	mov	x0, x27
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp573:
; %bb.82:
	tbnz	w0, #0, LBB13_96
; %bb.83:
Ltmp576:
Lloh616:
	adrp	x0, l_.str.662@PAGE
Lloh617:
	add	x0, x0, l_.str.662@PAGEOFF
	bl	_rl_sel
Ltmp577:
; %bb.84:
Ltmp578:
	str	x0, [sp]
Lloh618:
	adrp	x1, l_.str.660@PAGE
Lloh619:
	add	x1, x1, l_.str.660@PAGEOFF
	mov	x0, x27
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp579:
; %bb.85:
	tbnz	w0, #0, LBB13_97
LBB13_86:
	mov	w27, #0                         ; =0x0
	b	LBB13_99
LBB13_87:
	mov	w27, #0                         ; =0x0
	mov	w20, #0                         ; =0x0
	cbz	w26, LBB13_102
LBB13_88:
Ltmp587:
Lloh620:
	adrp	x1, _gCaptureLayerSetter@PAGE
Lloh621:
	add	x1, x1, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x24
	bl	_sc_find_bool_setter
Ltmp588:
; %bb.89:
	cbz	w0, LBB13_93
; %bb.90:
	mov	w26, #1                         ; =0x1
Ltmp589:
	str	x26, [sp]
Lloh622:
	adrp	x19, _gCaptureLayerSetter@PAGE
Lloh623:
	add	x19, x19, _gCaptureLayerSetter@PAGEOFF
	mov	x0, x24
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp590:
	mov	x24, x26
LBB13_91:
	adrp	x8, _gCaptureLayerSetter@PAGE
	ldrb	w8, [x8, _gCaptureLayerSetter@PAGEOFF]
	cbz	w8, LBB13_94
; %bb.92:
	str	x19, [sp]
Lloh624:
	adrp	x2, l_.str.664@PAGE
Lloh625:
	add	x2, x2, l_.str.664@PAGEOFF
	sub	x19, x29, #208
	sub	x0, x29, #208
	mov	w1, #96                         ; =0x60
	bl	_snprintf
	sub	x0, x29, #208
	bl	_sc_append_capture_method
Ltmp594:
	str	x19, [sp]
Lloh626:
	adrp	x0, l__unnamed_cfstring_.619@PAGE
Lloh627:
	add	x0, x0, l__unnamed_cfstring_.619@PAGEOFF
	bl	_rl_log
Ltmp595:
	b	LBB13_94
LBB13_93:
	mov	x24, x20
LBB13_94:
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
	b	LBB13_103
LBB13_95:
Lloh628:
	adrp	x2, l__unnamed_cfstring_.569@PAGE
Lloh629:
	add	x2, x2, l__unnamed_cfstring_.569@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x25, x0
	b	LBB13_74
LBB13_96:
Ltmp574:
Lloh630:
	adrp	x1, l_.str.661@PAGE
Lloh631:
	add	x1, x1, l_.str.661@PAGEOFF
	mov	x0, x27
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp575:
	b	LBB13_98
LBB13_97:
Ltmp580:
Lloh632:
	adrp	x1, l_.str.662@PAGE
Lloh633:
	add	x1, x1, l_.str.662@PAGEOFF
	mov	x0, x27
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp581:
LBB13_98:
	mov	x27, x0
LBB13_99:
	adrp	x8, _gCaptureWinSetter@PAGE
	ldrb	w8, [x8, _gCaptureWinSetter@PAGEOFF]
	cbz	w8, LBB13_101
; %bb.100:
	and	x8, x27, #0x1
	stp	x19, x8, [sp]
Lloh634:
	adrp	x2, l_.str.663@PAGE
Lloh635:
	add	x2, x2, l_.str.663@PAGEOFF
	sub	x19, x29, #208
	sub	x0, x29, #208
	mov	w1, #96                         ; =0x60
	bl	_snprintf
	sub	x0, x29, #208
	bl	_sc_append_capture_method
Ltmp585:
	str	x19, [sp]
Lloh636:
	adrp	x0, l__unnamed_cfstring_.619@PAGE
Lloh637:
	add	x0, x0, l__unnamed_cfstring_.619@PAGEOFF
	bl	_rl_log
Ltmp586:
LBB13_101:
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
	cbnz	w26, LBB13_88
LBB13_102:
	mov	x24, x20
LBB13_103:
	adrp	x20, _OBJC_SELECTOR_REFERENCES_.643@PAGE
	cbz	w25, LBB13_113
; %bb.104:
Ltmp596:
Lloh638:
	adrp	x2, l__unnamed_cfstring_.569@PAGE
Lloh639:
	add	x2, x2, l__unnamed_cfstring_.569@PAGEOFF
	mov	x0, x19
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp597:
; %bb.105:
	tbz	w0, #0, LBB13_107
; %bb.106:
Lloh640:
	adrp	x0, l_.str.665@PAGE
Lloh641:
	add	x0, x0, l_.str.665@PAGEOFF
	b	LBB13_109
LBB13_107:
Ltmp598:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_retainAutorelease
Ltmp599:
; %bb.108:
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.643@PAGEOFF]
Ltmp600:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp601:
LBB13_109:
Lloh642:
	adrp	x8, l_.str.610@PAGE
Lloh643:
	add	x8, x8, l_.str.610@PAGEOFF
	cmp	x0, #0
	csel	x1, x8, x0, eq
Lloh644:
	adrp	x0, _gCaptureFieldMode@PAGE
Lloh645:
	add	x0, x0, _gCaptureFieldMode@PAGEOFF
	mov	w2, #32                         ; =0x20
	mov	w3, #32                         ; =0x20
	bl	___strlcpy_chk
Ltmp602:
	mov	w0, #1                          ; =0x1
	bl	_sc_add_secure_field
Ltmp603:
; %bb.110:
	adrp	x8, _gCaptureUsedField@PAGE
	ldrb	w8, [x8, _gCaptureUsedField@PAGEOFF]
	tbz	w8, #0, LBB13_112
; %bb.111:
Lloh646:
	adrp	x8, _gCaptureFieldInfo@PAGE
Lloh647:
	add	x8, x8, _gCaptureFieldInfo@PAGEOFF
	ldrb	w9, [x8]
Lloh648:
	adrp	x10, l_.str.666@PAGE
Lloh649:
	add	x10, x10, l_.str.666@PAGEOFF
	cmp	w9, #0
	csel	x0, x10, x8, eq
	bl	_sc_append_capture_method
	adrp	x8, _gCaptureReparented@PAGE
	ldrb	w8, [x8, _gCaptureReparented@PAGEOFF]
Lloh650:
	adrp	x9, l_.str.668@PAGE
Lloh651:
	add	x9, x9, l_.str.668@PAGEOFF
Lloh652:
	adrp	x10, l_.str.667@PAGE
Lloh653:
	add	x10, x10, l_.str.667@PAGEOFF
	cmp	w8, #0
	csel	x0, x10, x9, ne
	bl	_sc_append_capture_method
	ldr	x0, [x28, _gLayer@PAGEOFF]
	cmp	x0, #0
	csel	w8, wzr, w23, eq
	mov	w24, #1                         ; =0x1
	cmp	w8, #1
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
	b.eq	LBB13_114
	b	LBB13_116
LBB13_112:
Lloh654:
	adrp	x0, l_.str.669@PAGE
Lloh655:
	add	x0, x0, l_.str.669@PAGEOFF
	bl	_sc_append_capture_method
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
LBB13_113:
	ldr	x0, [x28, _gLayer@PAGEOFF]
	cmp	x0, #0
	csel	w8, wzr, w23, eq
	tbz	w8, #0, LBB13_117
LBB13_114:
Lloh656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.573@PAGE
Lloh657:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.573@PAGEOFF]
Ltmp604:
Lloh658:
	adrp	x2, l__unnamed_nsarray_@PAGE
Lloh659:
	add	x2, x2, l__unnamed_nsarray_@PAGEOFF
	bl	_objc_msgSend
Ltmp605:
; %bb.115:
	adrp	x8, _gCaptureUsedFilters@PAGE
	mov	w24, #1                         ; =0x1
	strb	w24, [x8, _gCaptureUsedFilters@PAGEOFF]
Lloh660:
	adrp	x0, l_.str.670@PAGE
Lloh661:
	add	x0, x0, l_.str.670@PAGEOFF
	bl	_sc_append_capture_method
Ltmp606:
Lloh662:
	adrp	x0, l__unnamed_cfstring_.673@PAGE
Lloh663:
	add	x0, x0, l__unnamed_cfstring_.673@PAGEOFF
	bl	_rl_log
Ltmp607:
LBB13_116:
Lloh664:
	adrp	x23, l_.str.681@PAGE
Lloh665:
	add	x23, x23, l_.str.681@PAGEOFF
	b	LBB13_148
LBB13_117:
	tbz	w24, #0, LBB13_147
LBB13_118:
Lloh666:
	adrp	x23, l_.str.681@PAGE
Lloh667:
	add	x23, x23, l_.str.681@PAGEOFF
	mov	w24, #1                         ; =0x1
	b	LBB13_148
LBB13_119:
Ltmp591:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB13_166
; %bb.120:
Ltmp592:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_sc_apply_capture_protection.cold.3
Ltmp593:
; %bb.121:
	mov	x24, x20
	b	LBB13_91
LBB13_122:
Ltmp567:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB13_166
; %bb.123:
Ltmp568:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_sc_apply_capture_protection.cold.1
Ltmp569:
; %bb.124:
	mov	w20, #0                         ; =0x0
	b	LBB13_80
LBB13_125:
Ltmp559:
	b	LBB13_130
LBB13_126:
Ltmp551:
	b	LBB13_133
LBB13_127:
Ltmp543:
	b	LBB13_136
LBB13_128:
Ltmp535:
	b	LBB13_139
LBB13_129:
Ltmp564:
LBB13_130:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB13_166
; %bb.131:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB13_41
LBB13_132:
Ltmp556:
LBB13_133:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB13_166
; %bb.134:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB13_36
LBB13_135:
Ltmp548:
LBB13_136:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB13_166
; %bb.137:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x22, #0                         ; =0x0
	b	LBB13_29
LBB13_138:
Ltmp540:
LBB13_139:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB13_166
; %bb.140:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB13_22
LBB13_141:
Ltmp582:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB13_166
; %bb.142:
Ltmp583:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
                                        ; kill: def $w1 killed $w1 killed $x1
	bl	_sc_apply_capture_protection.cold.2
Ltmp584:
	b	LBB13_86
LBB13_143:
Ltmp608:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	cmp	w1, #1
	b.ne	LBB13_166
; %bb.144:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp609:
	str	x19, [sp]
Lloh668:
	adrp	x0, l__unnamed_cfstring_.676@PAGE
Lloh669:
	add	x0, x0, l__unnamed_cfstring_.676@PAGEOFF
	bl	_rl_log
Ltmp610:
; %bb.145:
Ltmp612:
	mov	x0, x19
	bl	_objc_release
Ltmp613:
; %bb.146:
	bl	_objc_end_catch
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
	tbnz	w24, #0, LBB13_118
LBB13_147:
Lloh670:
	adrp	x0, _gCaptureMethod@PAGE
Lloh671:
	add	x0, x0, _gCaptureMethod@PAGEOFF
Lloh672:
	adrp	x1, l_.str.677@PAGE
Lloh673:
	add	x1, x1, l_.str.677@PAGEOFF
	mov	w2, #256                        ; =0x100
	mov	w3, #256                        ; =0x100
	bl	___strlcpy_chk
	mov	w24, #0                         ; =0x0
Lloh674:
	adrp	x23, l_.str.682@PAGE
Lloh675:
	add	x23, x23, l_.str.682@PAGEOFF
LBB13_148:
	adrp	x8, _gCaptureProtectedActive@PAGE
	strb	w24, [x8, _gCaptureProtectedActive@PAGEOFF]
Ltmp614:
	mov	x0, x19
	bl	_objc_retainAutorelease
Ltmp615:
; %bb.149:
	ldr	x1, [x20, _OBJC_SELECTOR_REFERENCES_.643@PAGEOFF]
Ltmp616:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp617:
; %bb.150:
	mov	x19, x0
Lloh676:
	adrp	x8, _gCaptureFieldFirstResponder@PAGE
	ldrb	w25, [x8, _gCaptureFieldFirstResponder@PAGEOFF]
Lloh677:
	adrp	x8, _gCaptureFieldAlpha@PAGE
Lloh678:
	ldr	s8, [x8, _gCaptureFieldAlpha@PAGEOFF]
Lloh679:
	adrp	x26, l__unnamed_cfstring_.685@PAGE
Lloh680:
	add	x26, x26, l__unnamed_cfstring_.685@PAGEOFF
Lloh681:
	adrp	x8, _gCaptureHierarchy@PAGE
	ldrb	w28, [x8, _gCaptureHierarchy@PAGEOFF]
	cbz	w28, LBB13_153
; %bb.151:
Lloh682:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh683:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh684:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh685:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Ltmp618:
Lloh686:
	adrp	x2, _gCaptureHierarchy@PAGE
Lloh687:
	add	x2, x2, _gCaptureHierarchy@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp619:
; %bb.152:
	mov	x20, x0
	b	LBB13_154
LBB13_153:
	mov	x20, x26
LBB13_154:
	and	w8, w27, #0x1
	fcvt	d0, s8
	cmp	w28, #0
	cset	w27, eq
Lloh688:
	adrp	x9, _gCaptureProbeSummary@PAGE
Lloh689:
	ldr	x9, [x9, _gCaptureProbeSummary@PAGEOFF]
	cmp	x9, #0
	csel	x9, x26, x9, eq
Ltmp620:
	stp	x20, x9, [sp, #56]
	str	d0, [sp, #48]
	stp	x8, x25, [sp, #32]
Lloh690:
	adrp	x8, _gCaptureMethod@PAGE
Lloh691:
	add	x8, x8, _gCaptureMethod@PAGEOFF
	stp	x8, x19, [sp, #16]
Lloh692:
	adrp	x0, l__unnamed_cfstring_.680@PAGE
Lloh693:
	add	x0, x0, l__unnamed_cfstring_.680@PAGEOFF
	stp	x23, x24, [sp]
	bl	_rl_log
Ltmp621:
; %bb.155:
	tbnz	w27, #0, LBB13_157
; %bb.156:
Ltmp622:
	mov	x0, x20
	bl	_objc_release
Ltmp623:
LBB13_157:
Ltmp624:
	mov	x0, x22
	bl	_objc_release
Ltmp625:
; %bb.158:
Ltmp626:
	mov	x0, x21
	bl	_objc_release
Ltmp627:
; %bb.159:
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
LBB13_160:
Ltmp628:
	mov	x0, x19
	bl	_objc_release
Ltmp629:
LBB13_161:
	ldur	x8, [x29, #-112]
Lloh694:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh695:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh696:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_163
; %bb.162:
	ldp	x29, x30, [sp, #432]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #416]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #400]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #384]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #368]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #352]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #336]              ; 16-byte Folded Reload
	add	sp, sp, #448
	retab
LBB13_163:
	bl	___stack_chk_fail
LBB13_164:
Ltmp611:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	bl	_objc_end_catch
	b	LBB13_166
LBB13_165:
Ltmp630:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
LBB13_166:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh486, Lloh487, Lloh488
	.loh AdrpAdd	Lloh491, Lloh492
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpAdrp	Lloh498, Lloh499
	.loh AdrpAdrp	Lloh497, Lloh498
	.loh AdrpAdd	Lloh495, Lloh496
	.loh AdrpAdd	Lloh493, Lloh494
	.loh AdrpLdrGotLdr	Lloh506, Lloh507, Lloh508
	.loh AdrpAdd	Lloh504, Lloh505
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpAdd	Lloh509, Lloh510
	.loh AdrpLdr	Lloh511, Lloh512
	.loh AdrpLdr	Lloh513, Lloh514
	.loh AdrpLdr	Lloh517, Lloh518
	.loh AdrpAdrp	Lloh515, Lloh517
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpLdr	Lloh519, Lloh520
	.loh AdrpLdr	Lloh523, Lloh524
	.loh AdrpAdrp	Lloh521, Lloh523
	.loh AdrpLdr	Lloh521, Lloh522
	.loh AdrpLdr	Lloh525, Lloh526
	.loh AdrpLdr	Lloh527, Lloh528
	.loh AdrpAdd	Lloh533, Lloh534
	.loh AdrpAdd	Lloh531, Lloh532
	.loh AdrpAdd	Lloh529, Lloh530
	.loh AdrpAdd	Lloh535, Lloh536
	.loh AdrpAdd	Lloh555, Lloh556
	.loh AdrpAdd	Lloh553, Lloh554
	.loh AdrpLdr	Lloh551, Lloh552
	.loh AdrpAdrp	Lloh549, Lloh551
	.loh AdrpLdr	Lloh549, Lloh550
	.loh AdrpLdr	Lloh547, Lloh548
	.loh AdrpAdrp	Lloh545, Lloh547
	.loh AdrpLdr	Lloh545, Lloh546
	.loh AdrpLdr	Lloh543, Lloh544
	.loh AdrpAdrp	Lloh541, Lloh543
	.loh AdrpLdr	Lloh541, Lloh542
	.loh AdrpAdd	Lloh539, Lloh540
	.loh AdrpAdd	Lloh537, Lloh538
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpAdrp	Lloh561, Lloh563
	.loh AdrpLdr	Lloh561, Lloh562
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpLdr	Lloh565, Lloh566
	.loh AdrpAdd	Lloh567, Lloh568
	.loh AdrpAdd	Lloh569, Lloh570
	.loh AdrpAdd	Lloh573, Lloh574
	.loh AdrpAdd	Lloh571, Lloh572
	.loh AdrpAdd	Lloh583, Lloh584
	.loh AdrpAdd	Lloh581, Lloh582
	.loh AdrpLdr	Lloh579, Lloh580
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpAdrp	Lloh575, Lloh577
	.loh AdrpLdr	Lloh575, Lloh576
	.loh AdrpAdrp	Lloh588, Lloh589
	.loh AdrpAdrp	Lloh587, Lloh588
	.loh AdrpAdrp	Lloh586, Lloh587
	.loh AdrpAdrp	Lloh585, Lloh586
	.loh AdrpAdd	Lloh590, Lloh591
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpAdd	Lloh594, Lloh595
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
	.loh AdrpAdd	Lloh622, Lloh623
	.loh AdrpAdd	Lloh626, Lloh627
	.loh AdrpAdd	Lloh624, Lloh625
	.loh AdrpAdd	Lloh628, Lloh629
	.loh AdrpAdd	Lloh630, Lloh631
	.loh AdrpAdd	Lloh632, Lloh633
	.loh AdrpAdd	Lloh636, Lloh637
	.loh AdrpAdd	Lloh634, Lloh635
	.loh AdrpAdd	Lloh638, Lloh639
	.loh AdrpAdd	Lloh640, Lloh641
	.loh AdrpAdd	Lloh644, Lloh645
	.loh AdrpAdd	Lloh642, Lloh643
	.loh AdrpAdd	Lloh652, Lloh653
	.loh AdrpAdd	Lloh650, Lloh651
	.loh AdrpAdd	Lloh648, Lloh649
	.loh AdrpAdd	Lloh646, Lloh647
	.loh AdrpAdd	Lloh654, Lloh655
	.loh AdrpAdd	Lloh658, Lloh659
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpAdd	Lloh662, Lloh663
	.loh AdrpAdd	Lloh660, Lloh661
	.loh AdrpAdd	Lloh664, Lloh665
	.loh AdrpAdd	Lloh666, Lloh667
	.loh AdrpAdd	Lloh668, Lloh669
	.loh AdrpAdd	Lloh674, Lloh675
	.loh AdrpAdd	Lloh672, Lloh673
	.loh AdrpAdd	Lloh670, Lloh671
	.loh AdrpAdd	Lloh679, Lloh680
	.loh AdrpAdrp	Lloh677, Lloh681
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpAdrp	Lloh676, Lloh677
	.loh AdrpAdd	Lloh686, Lloh687
	.loh AdrpLdr	Lloh684, Lloh685
	.loh AdrpAdrp	Lloh682, Lloh684
	.loh AdrpLdr	Lloh682, Lloh683
	.loh AdrpAdd	Lloh692, Lloh693
	.loh AdrpAdd	Lloh690, Lloh691
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpLdrGotLdr	Lloh694, Lloh695, Lloh696
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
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
	.uleb128 Ltmp630-Lfunc_begin3           ;     jumps to Ltmp630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp589-Lfunc_begin3           ; >> Call Site 17 <<
	.uleb128 Ltmp590-Ltmp589                ;   Call between Ltmp589 and Ltmp590
	.uleb128 Ltmp591-Lfunc_begin3           ;     jumps to Ltmp591
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp594-Lfunc_begin3           ; >> Call Site 18 <<
	.uleb128 Ltmp595-Ltmp594                ;   Call between Ltmp594 and Ltmp595
	.uleb128 Ltmp630-Lfunc_begin3           ;     jumps to Ltmp630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp595-Lfunc_begin3           ; >> Call Site 19 <<
	.uleb128 Ltmp574-Ltmp595                ;   Call between Ltmp595 and Ltmp574
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp574-Lfunc_begin3           ; >> Call Site 20 <<
	.uleb128 Ltmp581-Ltmp574                ;   Call between Ltmp574 and Ltmp581
	.uleb128 Ltmp582-Lfunc_begin3           ;     jumps to Ltmp582
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp585-Lfunc_begin3           ; >> Call Site 21 <<
	.uleb128 Ltmp603-Ltmp585                ;   Call between Ltmp585 and Ltmp603
	.uleb128 Ltmp630-Lfunc_begin3           ;     jumps to Ltmp630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp604-Lfunc_begin3           ; >> Call Site 22 <<
	.uleb128 Ltmp607-Ltmp604                ;   Call between Ltmp604 and Ltmp607
	.uleb128 Ltmp608-Lfunc_begin3           ;     jumps to Ltmp608
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp592-Lfunc_begin3           ; >> Call Site 23 <<
	.uleb128 Ltmp569-Ltmp592                ;   Call between Ltmp592 and Ltmp569
	.uleb128 Ltmp630-Lfunc_begin3           ;     jumps to Ltmp630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp569-Lfunc_begin3           ; >> Call Site 24 <<
	.uleb128 Ltmp583-Ltmp569                ;   Call between Ltmp569 and Ltmp583
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp583-Lfunc_begin3           ; >> Call Site 25 <<
	.uleb128 Ltmp584-Ltmp583                ;   Call between Ltmp583 and Ltmp584
	.uleb128 Ltmp630-Lfunc_begin3           ;     jumps to Ltmp630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp584-Lfunc_begin3           ; >> Call Site 26 <<
	.uleb128 Ltmp609-Ltmp584                ;   Call between Ltmp584 and Ltmp609
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp609-Lfunc_begin3           ; >> Call Site 27 <<
	.uleb128 Ltmp610-Ltmp609                ;   Call between Ltmp609 and Ltmp610
	.uleb128 Ltmp611-Lfunc_begin3           ;     jumps to Ltmp611
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp612-Lfunc_begin3           ; >> Call Site 28 <<
	.uleb128 Ltmp613-Ltmp612                ;   Call between Ltmp612 and Ltmp613
	.uleb128 Ltmp630-Lfunc_begin3           ;     jumps to Ltmp630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp613-Lfunc_begin3           ; >> Call Site 29 <<
	.uleb128 Ltmp614-Ltmp613                ;   Call between Ltmp613 and Ltmp614
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp614-Lfunc_begin3           ; >> Call Site 30 <<
	.uleb128 Ltmp629-Ltmp614                ;   Call between Ltmp614 and Ltmp629
	.uleb128 Ltmp630-Lfunc_begin3           ;     jumps to Ltmp630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp629-Lfunc_begin3           ; >> Call Site 31 <<
	.uleb128 Lfunc_end3-Ltmp629             ;   Call between Ltmp629 and Lfunc_end3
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
Ltmp1720:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1720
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
Lloh697:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh698:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Lloh699:
	adrp	x21, l__unnamed_cfstring_.54@PAGE
Lloh700:
	add	x21, x21, l__unnamed_cfstring_.54@PAGEOFF
	tbz	w0, #0, LBB14_2
; %bb.1:
Lloh701:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh702:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #0
	csel	x21, x21, x19, eq
LBB14_2:
	adrp	x23, _gCaptureMethodHint@PAGE
	ldr	x20, [x23, _gCaptureMethodHint@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
Lloh703:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh704:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	ldr	x8, [x23, _gCaptureMethodHint@PAGEOFF]
	str	x0, [x23, _gCaptureMethodHint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_sc_capture_method_norm
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	bl	_objc_retain
	ldr	x0, [x23, _gCaptureMethodHint@PAGEOFF]
	str	x20, [x23, _gCaptureMethodHint@PAGEOFF]
	bl	_objc_release
	ldr	x0, [x23, _gCaptureMethodHint@PAGEOFF]
	cbz	x0, LBB14_4
; %bb.3:
Lloh705:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh706:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB14_8
LBB14_4:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	ldr	x8, [x23, _gCaptureMethodHint@PAGEOFF]
	str	x0, [x23, _gCaptureMethodHint@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [x23, _gCaptureMethodHint@PAGEOFF]
	str	x8, [sp]
Lloh707:
	adrp	x0, l__unnamed_cfstring_.57@PAGE
Lloh708:
	add	x0, x0, l__unnamed_cfstring_.57@PAGEOFF
	bl	_rl_log
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB14_8
; %bb.5:
Lloh709:
	adrp	x8, _gCaptureProtection@PAGE
Lloh710:
	ldr	x0, [x8, _gCaptureProtection@PAGEOFF]
	cbz	x0, LBB14_8
; %bb.6:
Lloh711:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh712:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh713:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh714:
	add	x2, x2, l__unnamed_cfstring_.30@PAGEOFF
	bl	_objc_msgSend
	tbnz	w0, #0, LBB14_8
; %bb.7:
	bl	_sc_capture_protection_undo
	mov	w0, #1                          ; =0x1
	bl	_sc_apply_capture_protection
LBB14_8:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1721
	brk	#0xc471
Ltmp1721:
	b	_objc_release
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpLdr	Lloh697, Lloh698
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpAdd	Lloh707, Lloh708
	.loh AdrpLdr	Lloh709, Lloh710
	.loh AdrpAdd	Lloh713, Lloh714
	.loh AdrpLdr	Lloh711, Lloh712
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
Lloh715:
	adrp	x8, _gCaptureProtection@PAGE
Lloh716:
	ldr	x8, [x8, _gCaptureProtection@PAGEOFF]
Lloh717:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh718:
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
	tbz	x16, #62, Ltmp1722
	brk	#0xc471
Ltmp1722:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh717, Lloh718
	.loh AdrpLdr	Lloh715, Lloh716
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
Lloh719:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh720:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	bl	_objc_msgSend
	adrp	x9, _gOwner@PAGE
	ldr	x8, [x9, _gOwner@PAGEOFF]
	str	x0, [x9, _gOwner@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1723
	brk	#0xc471
Ltmp1723:
	b	_objc_release
	.loh AdrpLdr	Lloh719, Lloh720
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
Lloh721:
	adrp	x8, _gOwner@PAGE
Lloh722:
	ldr	x8, [x8, _gOwner@PAGEOFF]
Lloh723:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh724:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	cmp	x8, #0
	csel	x19, x9, x8, eq
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1724
	brk	#0xc471
Ltmp1724:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh723, Lloh724
	.loh AdrpLdr	Lloh721, Lloh722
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
	mov	x19, x0
Lloh725:
	adrp	x20, _g_rl_ready@GOTPAGE
Lloh726:
	ldr	x20, [x20, _g_rl_ready@GOTPAGEOFF]
Lloh727:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh728:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
	cbz	x0, LBB19_3
; %bb.1:
	str	xzr, [x19]
	ldr	w8, [x20]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB19_4
; %bb.2:
	mov	w20, #0                         ; =0x0
Lloh729:
	adrp	x8, l__unnamed_cfstring_.63@PAGE
Lloh730:
	add	x8, x8, l__unnamed_cfstring_.63@PAGEOFF
	str	x8, [x19]
	b	LBB19_105
LBB19_3:
	ldr	w8, [x20]
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.eq	LBB19_104
LBB19_4:
Lloh731:
	adrp	x8, _gWin@PAGE
Lloh732:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh733:
	adrp	x9, _gRoot@PAGE
Lloh734:
	ldr	x9, [x9, _gRoot@PAGEOFF]
	cmp	x8, #0
	ccmp	x9, #0, #4, ne
	b.ne	LBB19_91
; %bb.5:
Ltmp631:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Ltmp632:
; %bb.6:
Lloh735:
	adrp	x8, _gWinIsPassive@PAGE
	strb	wzr, [x8, _gWinIsPassive@PAGEOFF]
Lloh736:
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	wzr, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp634:
Lloh737:
	adrp	x0, l__unnamed_cfstring_.972@PAGE
Lloh738:
	add	x0, x0, l__unnamed_cfstring_.972@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp635:
; %bb.7:
	cbz	x0, LBB19_22
; %bb.8:
Lloh739:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.974@PAGE
Lloh740:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.974@PAGEOFF]
Ltmp636:
	bl	_objc_msgSend
Ltmp637:
; %bb.9:
	mov	x22, x0
	bl	_objc_retain
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	cbz	x2, LBB19_12
; %bb.10:
Lloh741:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.976@PAGE
Lloh742:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.976@PAGEOFF]
Ltmp638:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp639:
; %bb.11:
	mov	x21, x0
	b	LBB19_16
LBB19_12:
Lloh743:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGE
Lloh744:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGEOFF]
Lloh745:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.979@PAGE
Lloh746:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.979@PAGEOFF]
Ltmp640:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp641:
; %bb.13:
	mov	x23, x0
Lloh747:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.981@PAGE
Lloh748:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.981@PAGEOFF]
Ltmp642:
	bl	_objc_msgSend
Ltmp643:
; %bb.14:
Lloh749:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.576@PAGE
Lloh750:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.576@PAGEOFF]
Ltmp644:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp645:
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
Ltmp633:
	b	LBB19_271
LBB19_19:
Ltmp646:
	mov	x21, x1
	mov	x23, x0
	cmp	w21, #1
	b.ne	LBB19_272
; %bb.20:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Ltmp647:
	str	x21, [sp]
Lloh751:
	adrp	x0, l__unnamed_cfstring_.984@PAGE
Lloh752:
	add	x0, x0, l__unnamed_cfstring_.984@PAGEOFF
	bl	_rl_log
Ltmp648:
; %bb.21:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
LBB19_22:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.985@PAGE
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	cbz	x8, LBB19_26
; %bb.23:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.985@PAGEOFF]
Ltmp650:
	bl	_objc_alloc
Ltmp651:
; %bb.24:
Lloh753:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.976@PAGE
Lloh754:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.976@PAGEOFF]
Ltmp652:
	ldr	x2, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp653:
; %bb.25:
	mov	x21, x0
	cbnz	x0, LBB19_31
LBB19_26:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.985@PAGEOFF]
Ltmp654:
	bl	_objc_alloc
Ltmp655:
; %bb.27:
	mov	x21, x0
Lloh755:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGE
Lloh756:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGEOFF]
Lloh757:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.979@PAGE
Lloh758:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.979@PAGEOFF]
Ltmp656:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp657:
; %bb.28:
	mov	x22, x0
Lloh759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.981@PAGE
Lloh760:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.981@PAGEOFF]
Ltmp658:
	bl	_objc_msgSend
Ltmp659:
; %bb.29:
Lloh761:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.576@PAGE
Lloh762:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.576@PAGEOFF]
Ltmp660:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp661:
; %bb.30:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB19_126
LBB19_31:
Lloh763:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGE
Lloh764:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGEOFF]
Lloh765:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.585@PAGE
Lloh766:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.585@PAGEOFF]
Ltmp663:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp664:
; %bb.32:
	mov	x22, x0
Lloh767:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.587@PAGE
Lloh768:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.587@PAGEOFF]
Ltmp665:
	mov	x0, x21
	mov	x1, x24
	mov	x2, x22
	bl	_objc_msgSend
Ltmp666:
; %bb.33:
	mov	x0, x22
	bl	_objc_release
Lloh769:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.987@PAGE
Lloh770:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.987@PAGEOFF]
Ltmp667:
	mov	x0, x21
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp668:
; %bb.34:
Lloh771:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh772:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh773:
	ldr	d0, [x8]
	fmov	d1, #5.00000000
	fadd	d0, d0, d1
Lloh774:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.989@PAGE
Lloh775:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.989@PAGEOFF]
Ltmp669:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp670:
; %bb.35:
Lloh776:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.580@PAGE
Lloh777:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.580@PAGEOFF]
Ltmp671:
	mov	x0, x21
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp672:
; %bb.36:
Lloh778:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh779:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Ltmp673:
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp674:
; %bb.37:
	adrp	x8, _gWinIsPassive@PAGE
	ldrb	w8, [x8, _gWinIsPassive@PAGEOFF]
	tbnz	w8, #0, LBB19_56
; %bb.38:
Ltmp675:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp676:
; %bb.39:
	mov	x22, x0
	cbz	x0, LBB19_54
; %bb.40:
Lloh780:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh781:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp677:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp678:
; %bb.41:
	cbz	x0, LBB19_54
; %bb.42:
Ltmp679:
	str	x0, [sp]
Lloh782:
	adrp	x0, l_.str.1024@PAGE
Lloh783:
	add	x0, x0, l_.str.1024@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
Ltmp680:
; %bb.43:
Ltmp681:
Lloh784:
	adrp	x0, l_.str.1025@PAGE
Lloh785:
	add	x0, x0, l_.str.1025@PAGEOFF
	bl	_rl_fn
Ltmp682:
; %bb.44:
	mov	x27, x20
	mov	w20, #0                         ; =0x0
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	cbz	x8, LBB19_55
; %bb.45:
	mov	x28, x0
	cbz	x0, LBB19_55
; %bb.46:
Ltmp683:
Lloh786:
	adrp	x0, l_.str.1026@PAGE
Lloh787:
	add	x0, x0, l_.str.1026@PAGEOFF
	bl	_rl_sel
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp684:
; %bb.47:
Ltmp685:
Lloh788:
	adrp	x0, l_.str.1027@PAGE
Lloh789:
	add	x0, x0, l_.str.1027@PAGEOFF
	bl	_rl_sel
Ltmp686:
; %bb.48:
Ltmp687:
	mov	x20, x0
Lloh790:
	adrp	x0, l_.str.1028@PAGE
Lloh791:
	add	x0, x0, l_.str.1028@PAGEOFF
	bl	_rl_cstr
Ltmp688:
; %bb.49:
Ltmp689:
	stp	x28, x0, [sp, #16]
	ldp	x9, x8, [sp, #104]              ; 16-byte Folded Reload
	stp	x8, x9, [sp]
Lloh792:
	adrp	x0, l_.str.1029@PAGE
Lloh793:
	add	x0, x0, l_.str.1029@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp690:
; %bb.50:
Ltmp691:
Lloh794:
	adrp	x0, l_.str.1030@PAGE
Lloh795:
	add	x0, x0, l_.str.1030@PAGEOFF
	bl	_rl_cstr
Ltmp692:
; %bb.51:
Ltmp693:
	stp	x28, x0, [sp, #16]
	ldr	x8, [sp, #112]                  ; 8-byte Folded Reload
	stp	x8, x20, [sp]
Lloh796:
	adrp	x0, l_.str.1029@PAGE
Lloh797:
	add	x0, x0, l_.str.1029@PAGEOFF
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp694:
; %bb.52:
Ltmp695:
	ldp	x9, x8, [sp, #104]              ; 16-byte Folded Reload
	stp	x9, x0, [sp, #8]
	str	x8, [sp]
Lloh798:
	adrp	x0, l__unnamed_cfstring_.1033@PAGE
Lloh799:
	add	x0, x0, l__unnamed_cfstring_.1033@PAGEOFF
	bl	_rl_log
Ltmp696:
; %bb.53:
	mov	w20, #1                         ; =0x1
	b	LBB19_55
LBB19_54:
	mov	x27, x20
	mov	w20, #0                         ; =0x0
LBB19_55:
	mov	x0, x22
	bl	_objc_release
	adrp	x8, _gWinForcedHitTestNil@PAGE
	strb	w20, [x8, _gWinForcedHitTestNil@PAGEOFF]
	mov	x20, x27
LBB19_56:
Lloh800:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.990@PAGE
Lloh801:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.990@PAGEOFF]
Ltmp697:
	bl	_objc_alloc
Ltmp698:
; %bb.57:
	mov	x22, x0
Lloh802:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.981@PAGE
Lloh803:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.981@PAGEOFF]
Ltmp699:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
Ltmp700:
; %bb.58:
Lloh804:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.576@PAGE
Lloh805:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.576@PAGEOFF]
Ltmp701:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp702:
; %bb.59:
	mov	x22, x0
	cbz	x0, LBB19_124
; %bb.60:
Lloh806:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGE
Lloh807:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGEOFF]
Ltmp703:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp704:
; %bb.61:
Ltmp705:
	mov	x23, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
Ltmp706:
; %bb.62:
	mov	x0, x23
	bl	_objc_release
Ltmp707:
	mov	x0, x22
	mov	x1, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp708:
; %bb.63:
Ltmp709:
	mov	x0, x22
	mov	x1, x26
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp710:
; %bb.64:
Lloh808:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.995@PAGE
Lloh809:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.995@PAGEOFF]
Ltmp711:
	mov	x0, x22
	mov	w2, #18                         ; =0x12
	bl	_objc_msgSend
Ltmp712:
; %bb.65:
Lloh810:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh811:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Ltmp713:
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Ltmp714:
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
Ltmp715:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
Ltmp716:
; %bb.67:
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
Ltmp718:
	mov	x0, x22
	mov	w1, #0                          ; =0x0
	bl	_sc_disable_interaction_recursive
Ltmp719:
; %bb.68:
	mov	x0, x21
	bl	_objc_retain
	adrp	x25, _gWinRemoteClass@PAGE
	ldr	x0, [x25, _gWinRemoteClass@PAGEOFF]
	str	xzr, [x25, _gWinRemoteClass@PAGEOFF]
	bl	_objc_release
	adrp	x27, _gWinHasIgnoresHitTestIvar@PAGE
	strb	wzr, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp720:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp721:
; %bb.69:
	mov	x23, x0
	cbz	x0, LBB19_88
; %bb.70:
Lloh816:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh817:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp722:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp723:
; %bb.71:
	cbz	x0, LBB19_88
; %bb.72:
Ltmp724:
	str	x0, [sp]
Lloh818:
	adrp	x0, l_.str.1024@PAGE
Lloh819:
	add	x0, x0, l_.str.1024@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp725:
; %bb.73:
	mov	x24, x0
	cbz	x0, LBB19_88
; %bb.74:
Ltmp726:
	str	x24, [sp]
Lloh820:
	adrp	x0, l_.str.693@PAGE
Lloh821:
	add	x0, x0, l_.str.693@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp727:
; %bb.75:
Ltmp728:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp729:
; %bb.76:
	ldr	x8, [x25, _gWinRemoteClass@PAGEOFF]
	str	x0, [x25, _gWinRemoteClass@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Ltmp730:
Lloh822:
	adrp	x0, l_.str.1026@PAGE
Lloh823:
	add	x0, x0, l_.str.1026@PAGEOFF
	bl	_rl_sel
Ltmp731:
; %bb.77:
Ltmp732:
	mov	x25, x0
	stp	x24, x0, [sp]
Lloh824:
	adrp	x0, l_.str.831@PAGE
Lloh825:
	add	x0, x0, l_.str.831@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp733:
; %bb.78:
	cbz	x0, LBB19_80
; %bb.79:
Ltmp734:
	str	x0, [sp]
Lloh826:
	adrp	x0, l_.str.1036@PAGE
Lloh827:
	add	x0, x0, l_.str.1036@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp735:
LBB19_80:
Ltmp736:
Lloh828:
	adrp	x0, l_.str.695@PAGE
Lloh829:
	add	x0, x0, l_.str.695@PAGEOFF
	bl	_rl_class
Ltmp737:
; %bb.81:
	cbz	x0, LBB19_85
; %bb.82:
Ltmp738:
	stp	x0, x25, [sp]
Lloh830:
	adrp	x0, l_.str.831@PAGE
Lloh831:
	add	x0, x0, l_.str.831@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp739:
; %bb.83:
	cbz	x0, LBB19_85
; %bb.84:
Ltmp740:
	str	x0, [sp]
Lloh832:
	adrp	x0, l_.str.1036@PAGE
Lloh833:
	add	x0, x0, l_.str.1036@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp741:
LBB19_85:
Ltmp742:
Lloh834:
	adrp	x0, l_.str.1038@PAGE
Lloh835:
	add	x0, x0, l_.str.1038@PAGEOFF
	bl	_rl_cstr
Ltmp743:
; %bb.86:
Ltmp744:
	stp	x24, x0, [sp]
Lloh836:
	adrp	x0, l_.str.1037@PAGE
Lloh837:
	add	x0, x0, l_.str.1037@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp745:
; %bb.87:
	cmp	x0, #0
	cset	w8, ne
	strb	w8, [x27, _gWinHasIgnoresHitTestIvar@PAGEOFF]
LBB19_88:
Lloh838:
	adrp	x27, l__unnamed_cfstring_.1041@PAGE
Lloh839:
	add	x27, x27, l__unnamed_cfstring_.1041@PAGEOFF
	str	x27, [sp, #128]
Ltmp746:
	add	x1, sp, #128
	mov	x0, x21
	bl	_sc_probe_remote_hit_test
Ltmp747:
; %bb.89:
	mov	x25, x0
	ldr	x24, [sp, #128]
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
Lloh840:
	adrp	x8, _gWinRemoteClass@PAGE
Lloh841:
	ldr	x8, [x8, _gWinRemoteClass@PAGEOFF]
	cmp	x8, #0
	csel	x8, x27, x8, eq
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w9, [x9, _gWinIsPassive@PAGEOFF]
	adrp	x10, _gWinForcedHitTestNil@PAGE
	ldrb	w10, [x10, _gWinForcedHitTestNil@PAGEOFF]
	ldrb	w11, [x26, _gWinRemoteHitTestNil@PAGEOFF]
	ldr	x12, [x28, _gWinHitTestTarget@PAGEOFF]
Ltmp748:
	stp	x11, x12, [sp, #24]
	stp	x9, x10, [sp, #8]
	str	x8, [sp]
Lloh842:
	adrp	x0, l__unnamed_cfstring_.1044@PAGE
Lloh843:
	add	x0, x0, l__unnamed_cfstring_.1044@PAGEOFF
	bl	_rl_log
Ltmp749:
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
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB19_91:
	adrp	x24, _gNativeReady@PAGE
	ldrb	w8, [x24, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB19_97
LBB19_92:
	adrp	x20, _gShown@PAGE
	ldrb	w19, [x20, _gShown@PAGEOFF]
Lloh844:
	adrp	x8, _gWin@PAGE
Lloh845:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh846:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh847:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	w8, #1                          ; =0x1
	strb	w8, [x20, _gShown@PAGEOFF]
	bl	_CACurrentMediaTime
Lloh848:
	adrp	x8, _gLastTickTime@PAGE
	str	d0, [x8, _gLastTickTime@PAGEOFF]
Lloh849:
	adrp	x8, _gLastRecoverAt@PAGE
	str	d0, [x8, _gLastRecoverAt@PAGEOFF]
	ldrb	w8, [x24, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB19_94
; %bb.93:
	mov	w0, #0                          ; =0x0
	bl	_sc_refresh_capture_state
LBB19_94:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB19_106
; %bb.95:
Lloh850:
	adrp	x8, _gFallbackTimer@PAGE
Lloh851:
	ldr	x8, [x8, _gFallbackTimer@PAGEOFF]
	cbnz	x8, LBB19_109
; %bb.96:
	bl	_sc_start_fallback_timer
	b	LBB19_109
LBB19_97:
	ldr	w8, [x20]
Lloh852:
	adrp	x9, _g_inj_ready@GOTPAGE
Lloh853:
	ldr	x9, [x9, _g_inj_ready@GOTPAGEOFF]
Lloh854:
	ldr	w9, [x9]
	cmp	w8, #0
	ccmp	w9, #0, #4, ne
	b.ne	LBB19_111
; %bb.98:
Lloh855:
	adrp	x20, l__unnamed_cfstring_.1060@PAGE
Lloh856:
	add	x20, x20, l__unnamed_cfstring_.1060@PAGEOFF
LBB19_99:
	mov	x0, x20
	bl	_objc_retain
LBB19_100:
	cbz	x19, LBB19_102
; %bb.101:
Lloh857:
	adrp	x8, l__unnamed_cfstring_.69@PAGE
Lloh858:
	add	x8, x8, l__unnamed_cfstring_.69@PAGEOFF
	cmp	x20, #0
	csel	x0, x8, x20, eq
	bl	_objc_retainAutorelease
	str	x0, [x19]
LBB19_102:
Lloh859:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh860:
	adrp	x8, _gWin@PAGE
Lloh861:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh862:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh863:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Ltmp919:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp920:
LBB19_103:
	mov	x0, x20
	bl	_objc_release
LBB19_104:
	mov	w20, #0                         ; =0x0
LBB19_105:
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
LBB19_106:
Lloh864:
	adrp	x8, _gDisplayLink@PAGE
Lloh865:
	ldr	x0, [x8, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB19_109
; %bb.107:
Lloh866:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh867:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp922:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp923:
; %bb.108:
	adrp	x8, _gDisplayLinkPaused@PAGE
	strb	wzr, [x8, _gDisplayLinkPaused@PAGEOFF]
LBB19_109:
	mov	w20, #1                         ; =0x1
	tbnz	w19, #0, LBB19_105
; %bb.110:
Lloh868:
	adrp	x19, _gRenderLock@PAGE
Lloh869:
	add	x19, x19, _gRenderLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh870:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh871:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh872:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh873:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh874:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh875:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh876:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh877:
	adrp	x8, _gNeedsDraw@PAGE
	strb	w20, [x8, _gNeedsDraw@PAGEOFF]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	b	LBB19_105
LBB19_111:
Lloh878:
	adrp	x8, _gWin@PAGE
Lloh879:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh880:
	adrp	x20, l__unnamed_cfstring_.1063@PAGE
Lloh881:
	add	x20, x20, l__unnamed_cfstring_.1063@PAGEOFF
	cbz	x8, LBB19_99
; %bb.112:
Lloh882:
	adrp	x8, _gRoot@PAGE
Lloh883:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	cbz	x8, LBB19_99
; %bb.113:
	adrp	x8, _gRecordMode@PAGE
	ldr	x9, [x8, _gRecordMode@PAGEOFF]
	cbnz	x9, LBB19_115
; %bb.114:
Lloh884:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh885:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x9, [x8, _gRecordMode@PAGEOFF]
LBB19_115:
	adrp	x9, _gCaptureProtection@PAGE
	ldr	x8, [x9, _gCaptureProtection@PAGEOFF]
	cbnz	x8, LBB19_117
; %bb.116:
Lloh886:
	adrp	x8, l__unnamed_cfstring_.30@PAGE
Lloh887:
	add	x8, x8, l__unnamed_cfstring_.30@PAGEOFF
	str	x8, [x9, _gCaptureProtection@PAGEOFF]
LBB19_117:
	adrp	x27, _gBounds.2@PAGE
	ldr	d8, [x27, _gBounds.2@PAGEOFF]
Lloh888:
	adrp	x20, l__unnamed_cfstring_.1066@PAGE
Lloh889:
	add	x20, x20, l__unnamed_cfstring_.1066@PAGEOFF
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.lt	LBB19_99
; %bb.118:
Lloh890:
	adrp	x8, _gBounds.3@PAGE
Lloh891:
	ldr	d9, [x8, _gBounds.3@PAGEOFF]
	fcmp	d9, d0
	b.lt	LBB19_99
; %bb.119:
Ltmp761:
	bl	_sc_device_max_fps
Ltmp762:
; %bb.120:
Lloh892:
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
Lloh893:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGE
Lloh894:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGEOFF]
Lloh895:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.979@PAGE
Lloh896:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.979@PAGEOFF]
Ltmp764:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp765:
; %bb.121:
	mov	x21, x0
	cbz	x0, LBB19_129
; %bb.122:
Lloh897:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1068@PAGE
Lloh898:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1068@PAGEOFF]
Ltmp767:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp768:
; %bb.123:
	fmov	d1, #4.00000000
	fcmp	d0, d1
	fmov	d1, #1.00000000
	fccmp	d0, d1, #8, ls
	fcsel	d10, d0, d1, ge
	b	LBB19_130
LBB19_124:
Ltmp750:
Lloh899:
	adrp	x0, l__unnamed_cfstring_.993@PAGE
Lloh900:
	add	x0, x0, l__unnamed_cfstring_.993@PAGEOFF
	bl	_sc_error
Ltmp751:
; %bb.125:
	mov	x0, x21
	bl	_objc_release
	b	LBB19_127
LBB19_126:
Ltmp753:
Lloh901:
	adrp	x0, l__unnamed_cfstring_.66@PAGE
Lloh902:
	add	x0, x0, l__unnamed_cfstring_.66@PAGEOFF
	bl	_sc_error
Ltmp754:
LBB19_127:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
	cbz	x19, LBB19_104
LBB19_128:
Lloh903:
	adrp	x8, _gLastError@PAGE
Lloh904:
	ldr	x8, [x8, _gLastError@PAGEOFF]
Lloh905:
	adrp	x9, l__unnamed_cfstring_.66@PAGE
Lloh906:
	add	x9, x9, l__unnamed_cfstring_.66@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	bl	_objc_retainAutorelease
	mov	w20, #0                         ; =0x0
	str	x0, [x19]
	b	LBB19_105
LBB19_129:
	fmov	d10, #1.00000000
LBB19_130:
	mov	x0, x21
	bl	_objc_release
LBB19_131:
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
	b.gt	LBB19_133
; %bb.132:
	mov	w9, #1                          ; =0x1
	str	w9, [x10, _gBufW@PAGEOFF]
LBB19_133:
	cmp	w8, #0
	b.gt	LBB19_135
; %bb.134:
	mov	w8, #1                          ; =0x1
	str	w8, [x11, _gBufH@PAGEOFF]
LBB19_135:
	lsl	w9, w9, #2
	adrp	x10, _gBufStride@PAGE
	str	w9, [x10, _gBufStride@PAGEOFF]
	mov	w10, w8
	umull	x8, w8, w9
	adrp	x25, _gSlotSize@PAGE
	str	x8, [x25, _gSlotSize@PAGEOFF]
	lsl	x8, x8, #1
	umaddl	x8, w10, w9, x8
	adrp	x23, _gShmTotal@PAGE
	str	x8, [x23, _gShmTotal@PAGEOFF]
Lloh907:
	adrp	x8, _gCanvasSeq@PAGE
Lloh908:
	add	x8, x8, _gCanvasSeq@PAGEOFF
	mov	w9, #1                          ; =0x1
	ldaddal	w9, w21, [x8]
Ltmp770:
	bl	_getpid
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp771:
; %bb.136:
	add	w9, w21, #1
Ltmp772:
Lloh909:
	adrp	x8, _gShmPath@PAGE
Lloh910:
	add	x8, x8, _gShmPath@PAGEOFF
Lloh911:
	adrp	x4, l_.str.1069@PAGE
Lloh912:
	add	x4, x4, l_.str.1069@PAGEOFF
	stp	x0, x9, [sp]
	mov	x0, x8
	mov	w1, #200                        ; =0xc8
	mov	w2, #0                          ; =0x0
	mov	w3, #200                        ; =0xc8
	bl	___snprintf_chk
Ltmp773:
; %bb.137:
Lloh913:
	adrp	x21, _gShmPath@PAGE
Lloh914:
	add	x21, x21, _gShmPath@PAGEOFF
	mov	x0, x21
	bl	_unlink
Ltmp774:
	mov	w8, #438                        ; =0x1b6
	str	x8, [sp]
	mov	x0, x21
	mov	w1, #1538                       ; =0x602
	bl	_open
Ltmp775:
; %bb.138:
	adrp	x26, _gShmFD@PAGE
	str	w0, [x26, _gShmFD@PAGEOFF]
	tbnz	w0, #31, LBB19_146
; %bb.139:
Ltmp776:
	mov	w1, #438                        ; =0x1b6
	bl	_fchmod
Ltmp777:
; %bb.140:
	ldr	w0, [x26, _gShmFD@PAGEOFF]
	ldr	x1, [x23, _gShmTotal@PAGEOFF]
Ltmp778:
	bl	_ftruncate
Ltmp779:
; %bb.141:
	cbz	w0, LBB19_149
; %bb.142:
Lloh915:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh916:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp780:
	bl	___error
Ltmp781:
; %bb.143:
Lloh917:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh918:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	ldr	w8, [x0]
Ltmp782:
	str	x8, [sp]
Lloh919:
	adrp	x2, l__unnamed_cfstring_.1075@PAGE
Lloh920:
	add	x2, x2, l__unnamed_cfstring_.1075@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp783:
; %bb.144:
	mov	x20, x0
	bl	_objc_autorelease
	ldr	w0, [x26, _gShmFD@PAGEOFF]
Ltmp784:
	bl	_close
Ltmp785:
LBB19_145:
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x26, _gShmFD@PAGEOFF]
Lloh921:
	adrp	x0, _gShmPath@PAGE
Lloh922:
	add	x0, x0, _gShmPath@PAGEOFF
	bl	_unlink
	b	LBB19_99
LBB19_146:
Lloh923:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh924:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp909:
	bl	___error
Ltmp910:
; %bb.147:
Lloh925:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh926:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	ldr	w8, [x0]
Ltmp911:
	stp	x21, x8, [sp]
Lloh927:
	adrp	x2, l__unnamed_cfstring_.1072@PAGE
Lloh928:
	add	x2, x2, l__unnamed_cfstring_.1072@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp912:
; %bb.148:
	mov	x20, x0
	bl	_objc_autorelease
	b	LBB19_99
LBB19_149:
	ldr	x1, [x23, _gShmTotal@PAGEOFF]
	ldr	w4, [x26, _gShmFD@PAGEOFF]
Ltmp786:
	mov	x0, #0                          ; =0x0
	mov	w2, #3                          ; =0x3
	mov	w3, #1                          ; =0x1
	mov	x5, #0                          ; =0x0
	bl	_mmap
Ltmp787:
; %bb.150:
	adrp	x28, _gShmLocal@PAGE
	str	x0, [x28, _gShmLocal@PAGEOFF]
	cmn	x0, #1
	b.eq	LBB19_158
; %bb.151:
	ldr	x1, [x23, _gShmTotal@PAGEOFF]
	bl	_bzero
Ltmp788:
	mov	x0, x21
	bl	_rl_cstr
Ltmp789:
; %bb.152:
Ltmp791:
	mov	w8, #2                          ; =0x2
	stp	x8, xzr, [sp, #8]
	str	x0, [sp]
Lloh929:
	adrp	x0, l_.str.1079@PAGE
Lloh930:
	add	x0, x0, l_.str.1079@PAGEOFF
	mov	w1, #3                          ; =0x3
	bl	_rl_c
Ltmp792:
; %bb.153:
	cmp	x0, #0
	b.le	LBB19_161
; %bb.154:
	adrp	x8, _gShmRemoteFD@PAGE
	str	w0, [x8, _gShmRemoteFD@PAGEOFF]
	ldr	x8, [x23, _gShmTotal@PAGEOFF]
	sxtw	x9, w0
Ltmp793:
	stp	x9, xzr, [sp, #32]
	mov	w9, #1                          ; =0x1
	mov	w10, #3                         ; =0x3
	stp	x10, x9, [sp, #16]
	stp	xzr, x8, [sp]
Lloh931:
	adrp	x0, l_.str.1083@PAGE
Lloh932:
	add	x0, x0, l_.str.1083@PAGEOFF
	mov	w1, #6                          ; =0x6
	bl	_rl_c
Ltmp794:
; %bb.155:
	add	x8, x0, #1
	cmp	x8, #1
	b.hi	LBB19_163
; %bb.156:
Lloh933:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh934:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh935:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh936:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp893:
	str	x0, [sp]
Lloh937:
	adrp	x2, l__unnamed_cfstring_.1086@PAGE
Lloh938:
	add	x2, x2, l__unnamed_cfstring_.1086@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp894:
; %bb.157:
	mov	x20, x0
	bl	_objc_autorelease
	b	LBB19_206
LBB19_158:
	mov	x8, #-1                         ; =0xffffffffffffffff
	str	x8, [x28, _gShmLocal@PAGEOFF]
Lloh939:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh940:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp903:
	bl	___error
Ltmp904:
; %bb.159:
Lloh941:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh942:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	ldr	w8, [x0]
Ltmp905:
	str	x8, [sp]
Lloh943:
	adrp	x2, l__unnamed_cfstring_.1078@PAGE
Lloh944:
	add	x2, x2, l__unnamed_cfstring_.1078@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp906:
; %bb.160:
	mov	x20, x0
	bl	_objc_autorelease
	ldr	w0, [x26, _gShmFD@PAGEOFF]
Ltmp907:
	bl	_close
Ltmp908:
	b	LBB19_145
LBB19_161:
Lloh945:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh946:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh947:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh948:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp898:
	stp	x21, x0, [sp]
Lloh949:
	adrp	x2, l__unnamed_cfstring_.1082@PAGE
Lloh950:
	add	x2, x2, l__unnamed_cfstring_.1082@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp899:
; %bb.162:
	mov	x20, x0
	bl	_objc_autorelease
Ltmp900:
	bl	_sc_teardown_native
Ltmp901:
	b	LBB19_99
LBB19_163:
	adrp	x8, _gShmRemoteBase@PAGE
	str	x0, [x8, _gShmRemoteBase@PAGEOFF]
Ltmp795:
Lloh951:
	adrp	x0, l_.str.1087@PAGE
Lloh952:
	add	x0, x0, l_.str.1087@PAGEOFF
	mov	w1, #0                          ; =0x0
	bl	_rl_c
Ltmp796:
; %bb.164:
	adrp	x8, _gShmColorSpace@PAGE
	str	x0, [x8, _gShmColorSpace@PAGEOFF]
	cbz	x0, LBB19_181
; %bb.165:
Ltmp797:
	bl	_CGColorSpaceCreateDeviceRGB
Ltmp798:
; %bb.166:
	mov	x21, #0                         ; =0x0
	adrp	x23, _gLocalColorSpace@PAGE
	str	x0, [x23, _gLocalColorSpace@PAGEOFF]
Lloh953:
	adrp	x26, _gSlotCtx@PAGE
Lloh954:
	add	x26, x26, _gSlotCtx@PAGEOFF
LBB19_167:                              ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x28, _gShmLocal@PAGEOFF]
	ldr	x9, [x25, _gSlotSize@PAGEOFF]
	mul	x9, x9, x21
	add	x0, x8, x9
Lloh955:
	adrp	x8, _gBufW@PAGE
Lloh956:
	ldrsw	x1, [x8, _gBufW@PAGEOFF]
Lloh957:
	adrp	x8, _gBufH@PAGE
Lloh958:
	ldrsw	x2, [x8, _gBufH@PAGEOFF]
Lloh959:
	adrp	x8, _gBufStride@PAGE
Lloh960:
	ldrsw	x4, [x8, _gBufStride@PAGEOFF]
	ldr	x5, [x23, _gLocalColorSpace@PAGEOFF]
Ltmp799:
	mov	w3, #8                          ; =0x8
	mov	w6, #16385                      ; =0x4001
	bl	_CGBitmapContextCreate
Ltmp800:
; %bb.168:                              ;   in Loop: Header=BB19_167 Depth=1
	add	x22, x26, x21, lsl #3
	str	x0, [x22]
	cbz	x0, LBB19_182
; %bb.169:                              ;   in Loop: Header=BB19_167 Depth=1
Ltmp801:
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetShouldAntialias
Ltmp802:
; %bb.170:                              ;   in Loop: Header=BB19_167 Depth=1
	ldr	x0, [x22]
Ltmp803:
	mov	w1, #1                          ; =0x1
	bl	_CGContextSetAllowsAntialiasing
Ltmp804:
; %bb.171:                              ;   in Loop: Header=BB19_167 Depth=1
	add	x21, x21, #1
	cmp	x21, #3
	b.ne	LBB19_167
; %bb.172:
Ltmp806:
	bl	_sc_text_cache_clear
Ltmp807:
; %bb.173:
	mov	x23, #0                         ; =0x0
Lloh961:
	adrp	x26, _gSlotProvider@PAGE
Lloh962:
	add	x26, x26, _gSlotProvider@PAGEOFF
	stp	xzr, xzr, [x26]
	str	xzr, [x26, #16]
Lloh963:
	adrp	x28, _gSlotImage@PAGE
Lloh964:
	add	x28, x28, _gSlotImage@PAGEOFF
	stp	xzr, xzr, [x28, #8]
	str	xzr, [x28]
	adrp	x22, _gSlotHasImages@PAGE
	mov	w8, #1                          ; =0x1
Lloh965:
	adrp	x21, l_.str.1094@PAGE
Lloh966:
	add	x21, x21, l_.str.1094@PAGEOFF
	strb	w8, [x22, _gSlotHasImages@PAGEOFF]
LBB19_174:                              ; =>This Inner Loop Header: Depth=1
Lloh967:
	adrp	x8, _gShmRemoteBase@PAGE
Lloh968:
	ldr	x8, [x8, _gShmRemoteBase@PAGEOFF]
	ldr	x9, [x25, _gSlotSize@PAGEOFF]
	madd	x8, x9, x23, x8
Ltmp808:
	stp	x9, xzr, [sp, #16]
	stp	xzr, x8, [sp]
	mov	x0, x21
	mov	w1, #4                          ; =0x4
	bl	_rl_c
Ltmp809:
; %bb.175:                              ;   in Loop: Header=BB19_174 Depth=1
	mov	x4, x0
	add	x8, x26, x23, lsl #3
	str	x0, [x8]
	cbz	x0, LBB19_184
; %bb.176:                              ;   in Loop: Header=BB19_174 Depth=1
Lloh969:
	adrp	x8, _gBufW@PAGE
Lloh970:
	ldrsw	x0, [x8, _gBufW@PAGEOFF]
Lloh971:
	adrp	x8, _gBufH@PAGE
Lloh972:
	ldrsw	x1, [x8, _gBufH@PAGEOFF]
Lloh973:
	adrp	x8, _gBufStride@PAGE
Lloh974:
	ldrsw	x2, [x8, _gBufStride@PAGEOFF]
Lloh975:
	adrp	x8, _gShmColorSpace@PAGE
Lloh976:
	ldr	x3, [x8, _gShmColorSpace@PAGEOFF]
Ltmp810:
	bl	_sc_remote_create_cgimage
Ltmp811:
; %bb.177:                              ;   in Loop: Header=BB19_174 Depth=1
	add	x8, x28, x23, lsl #3
	str	x0, [x8]
	cbz	x0, LBB19_184
; %bb.178:                              ;   in Loop: Header=BB19_174 Depth=1
	add	x23, x23, #1
	cmp	x23, #3
	b.ne	LBB19_174
; %bb.179:
	ldrb	w8, [x22, _gSlotHasImages@PAGEOFF]
	tbz	w8, #0, LBB19_185
; %bb.180:
Ltmp813:
	mov	w8, #3                          ; =0x3
	str	x8, [sp]
Lloh977:
	adrp	x0, l__unnamed_cfstring_.1100@PAGE
Lloh978:
	add	x0, x0, l__unnamed_cfstring_.1100@PAGEOFF
	bl	_rl_log
Ltmp814:
	adrp	x21, _gBounds.3@PAGE
	b	LBB19_186
LBB19_181:
Lloh979:
	adrp	x20, l__unnamed_cfstring_.1090@PAGE
Lloh980:
	add	x20, x20, l__unnamed_cfstring_.1090@PAGEOFF
	b	LBB19_206
LBB19_182:
Ltmp890:
	bl	_sc_teardown_native
Ltmp891:
; %bb.183:
Lloh981:
	adrp	x20, l__unnamed_cfstring_.1093@PAGE
Lloh982:
	add	x20, x20, l__unnamed_cfstring_.1093@PAGEOFF
	b	LBB19_99
LBB19_184:
	strb	wzr, [x22, _gSlotHasImages@PAGEOFF]
LBB19_185:
Ltmp815:
Lloh983:
	adrp	x0, l__unnamed_cfstring_.1097@PAGE
Lloh984:
	add	x0, x0, l__unnamed_cfstring_.1097@PAGEOFF
	bl	_rl_log
Ltmp816:
	adrp	x21, _gBounds.3@PAGE
LBB19_186:
Lloh985:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1101@PAGE
Lloh986:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1101@PAGEOFF]
Lloh987:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.621@PAGE
Lloh988:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
Ltmp817:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp818:
; %bb.187:
	adrp	x23, _gLayer@PAGE
	ldr	x8, [x23, _gLayer@PAGEOFF]
	str	x0, [x23, _gLayer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x23, _gLayer@PAGEOFF]
	cbz	x0, LBB19_205
; %bb.188:
Lloh989:
	adrp	x8, _gBounds.0@PAGE
Lloh990:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh991:
	adrp	x8, _gBounds.1@PAGE
Lloh992:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x27, _gBounds.2@PAGEOFF]
	ldr	d3, [x21, _gBounds.3@PAGEOFF]
Lloh993:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1106@PAGE
Lloh994:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1106@PAGEOFF]
Ltmp819:
	bl	_objc_msgSend
Ltmp820:
; %bb.189:
Lloh995:
	adrp	x8, _gRenderScale@PAGE
Lloh996:
	ldr	d0, [x8, _gRenderScale@PAGEOFF]
	ldr	x0, [x23, _gLayer@PAGEOFF]
Lloh997:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1108@PAGE
Lloh998:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1108@PAGEOFF]
Ltmp821:
	bl	_objc_msgSend
Ltmp822:
; %bb.190:
	ldr	x0, [x23, _gLayer@PAGEOFF]
Lloh999:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1113@PAGE
Lloh1000:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1113@PAGEOFF]
Ltmp823:
Lloh1001:
	adrp	x2, l__unnamed_cfstring_.1111@PAGE
Lloh1002:
	add	x2, x2, l__unnamed_cfstring_.1111@PAGEOFF
	bl	_objc_msgSend
Ltmp824:
; %bb.191:
	ldr	x0, [x23, _gLayer@PAGEOFF]
Lloh1003:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.987@PAGE
Lloh1004:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.987@PAGEOFF]
Ltmp825:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp826:
; %bb.192:
Lloh1005:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGE
Lloh1006:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGEOFF]
Lloh1007:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.585@PAGE
Lloh1008:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.585@PAGEOFF]
Ltmp827:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp828:
; %bb.193:
	mov	x21, x0
	bl	_objc_retainAutorelease
Lloh1009:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1115@PAGE
Lloh1010:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1115@PAGEOFF]
Ltmp829:
	bl	_objc_msgSend
Ltmp830:
; %bb.194:
	mov	x2, x0
	ldr	x0, [x23, _gLayer@PAGEOFF]
Lloh1011:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.587@PAGE
Lloh1012:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.587@PAGEOFF]
Ltmp831:
	bl	_objc_msgSend
Ltmp832:
; %bb.195:
	mov	x0, x21
	bl	_objc_release
Lloh1013:
	adrp	x8, _gRoot@PAGE
Lloh1014:
	ldr	x0, [x8, _gRoot@PAGEOFF]
Ltmp833:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp834:
; %bb.196:
	mov	x21, x0
	ldr	x2, [x23, _gLayer@PAGEOFF]
Lloh1015:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1117@PAGE
Lloh1016:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1117@PAGEOFF]
Ltmp835:
	bl	_objc_msgSend
Ltmp836:
; %bb.197:
	mov	x27, x22
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x23, _gLayer@PAGEOFF]
Ltmp837:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp838:
; %bb.198:
	mov	x28, x0
	cbz	x0, LBB19_207
; %bb.199:
Lloh1017:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh1018:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp839:
	mov	x0, x28
	mov	x1, x23
	bl	_objc_msgSend
Ltmp840:
; %bb.200:
	adrp	x22, _gLayerRemote@PAGE
	str	x0, [x22, _gLayerRemote@PAGEOFF]
	cbz	x0, LBB19_208
; %bb.201:
Lloh1019:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGE
Lloh1020:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGEOFF]
Ltmp841:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp842:
; %bb.202:
Ltmp844:
	mov	x20, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp845:
; %bb.203:
	mov	x21, x0
	cbz	x0, LBB19_210
; %bb.204:
Ltmp846:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Ltmp847:
	b	LBB19_211
LBB19_205:
Lloh1021:
	adrp	x20, l__unnamed_cfstring_.1104@PAGE
Lloh1022:
	add	x20, x20, l__unnamed_cfstring_.1104@PAGEOFF
LBB19_206:
Ltmp895:
	bl	_sc_teardown_native
Ltmp896:
	b	LBB19_99
LBB19_207:
	adrp	x8, _gLayerRemote@PAGE
	str	xzr, [x8, _gLayerRemote@PAGEOFF]
LBB19_208:
Ltmp887:
	bl	_sc_teardown_native
Ltmp888:
; %bb.209:
	mov	w21, #0                         ; =0x0
Lloh1023:
	adrp	x20, l__unnamed_cfstring_.1120@PAGE
Lloh1024:
	add	x20, x20, l__unnamed_cfstring_.1120@PAGEOFF
	b	LBB19_234
LBB19_210:
	mov	x0, #0                          ; =0x0
LBB19_211:
	adrp	x8, _gScreenRemote@PAGE
	str	x0, [x8, _gScreenRemote@PAGEOFF]
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB19_212:
Lloh1025:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1121@PAGE
Lloh1026:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1121@PAGEOFF]
Lloh1027:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1123@PAGE
Lloh1028:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1123@PAGEOFF]
Ltmp849:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp850:
; %bb.213:
	mov	x20, x0
Lloh1029:
	adrp	x8, _gRoot@PAGE
Lloh1030:
	ldr	x2, [x8, _gRoot@PAGEOFF]
Lloh1031:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1124@PAGE
Lloh1032:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.1124@PAGEOFF]
Lloh1033:
	adrp	x8, _UIScreenCapturedDidChangeNotification@GOTPAGE
Lloh1034:
	ldr	x8, [x8, _UIScreenCapturedDidChangeNotification@GOTPAGEOFF]
Lloh1035:
	ldr	x4, [x8]
Lloh1036:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGE
Lloh1037:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1126@PAGEOFF]
Ltmp851:
	mov	x5, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp852:
; %bb.214:
	mov	x0, x20
	bl	_objc_release
	adrp	x8, _gCaptureObserverRegistered@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gCaptureObserverRegistered@PAGEOFF]
LBB19_215:
Lloh1038:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh1039:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
Ltmp857:
	bl	_CACurrentMediaTime
Ltmp858:
	adrp	x23, _gCaptureProtection@PAGE
; %bb.216:
	adrp	x8, _gLastCapturePoll@PAGE
	str	d0, [x8, _gLastCapturePoll@PAGEOFF]
Ltmp859:
	mov	w0, #1                          ; =0x1
	bl	_sc_refresh_capture_state
Ltmp860:
; %bb.217:
Ltmp861:
	bl	_sc_reinforce_passthrough
Ltmp862:
; %bb.218:
Ltmp863:
Lloh1040:
	adrp	x0, _gRenderLock@PAGE
Lloh1041:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
Ltmp864:
; %bb.219:
	adrp	x8, _gPendingScene@PAGE
	ldr	x0, [x8, _gPendingScene@PAGEOFF]
	str	xzr, [x8, _gPendingScene@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gActiveScene@PAGE
	ldr	x0, [x8, _gActiveScene@PAGEOFF]
	str	xzr, [x8, _gActiveScene@PAGEOFF]
	bl	_objc_release
Lloh1042:
	adrp	x8, _gNeedsDraw@PAGE
	strb	wzr, [x8, _gNeedsDraw@PAGEOFF]
Lloh1043:
	adrp	x8, _gPendingGen@PAGE
	str	wzr, [x8, _gPendingGen@PAGEOFF]
Lloh1044:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh1045:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh1046:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh1047:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh1048:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh1049:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh1050:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh1051:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh1052:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh1053:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh1054:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1055:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh1056:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
Lloh1057:
	adrp	x8, _gViewW@PAGE
	str	d8, [x8, _gViewW@PAGEOFF]
Lloh1058:
	adrp	x8, _gViewH@PAGE
	str	d9, [x8, _gViewH@PAGEOFF]
Lloh1059:
	adrp	x8, _gRenderScale@PAGE
Lloh1060:
	ldr	d0, [x8, _gRenderScale@PAGEOFF]
Lloh1061:
	adrp	x8, _gDpr@PAGE
	str	d0, [x8, _gDpr@PAGEOFF]
Lloh1062:
	adrp	x8, _gVH@PAGE
	str	d9, [x8, _gVH@PAGEOFF]
Lloh1063:
	adrp	x8, _gDrawClearMs@PAGE
	str	xzr, [x8, _gDrawClearMs@PAGEOFF]
Lloh1064:
	adrp	x8, _gDrawRenderMs@PAGE
	str	xzr, [x8, _gDrawRenderMs@PAGEOFF]
Lloh1065:
	adrp	x8, _gDrawPresentMs@PAGE
	str	xzr, [x8, _gDrawPresentMs@PAGEOFF]
Lloh1066:
	adrp	x8, _gDrawOverheadMs@PAGE
	str	xzr, [x8, _gDrawOverheadMs@PAGEOFF]
Lloh1067:
	adrp	x8, _gLastClearMs@PAGE
	str	xzr, [x8, _gLastClearMs@PAGEOFF]
Lloh1068:
	adrp	x8, _gLastRenderMs@PAGE
	str	xzr, [x8, _gLastRenderMs@PAGEOFF]
Lloh1069:
	adrp	x8, _gLastPresentMs@PAGE
	str	xzr, [x8, _gLastPresentMs@PAGEOFF]
Lloh1070:
	adrp	x8, _gPresentCalls@PAGE
	str	xzr, [x8, _gPresentCalls@PAGEOFF]
Lloh1071:
	adrp	x8, _gLegacyPresentCalls@PAGE
	str	xzr, [x8, _gLegacyPresentCalls@PAGEOFF]
Lloh1072:
	adrp	x8, _gLastTickTime@PAGE
	str	xzr, [x8, _gLastTickTime@PAGEOFF]
Lloh1073:
	adrp	x8, _gTickAcc@PAGE
	str	xzr, [x8, _gTickAcc@PAGEOFF]
Lloh1074:
	adrp	x8, _gTickCnt@PAGE
	str	wzr, [x8, _gTickCnt@PAGEOFF]
Lloh1075:
	adrp	x8, _gFpsWindowDraws@PAGE
	str	wzr, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh1076:
	adrp	x8, _gTotalTicks@PAGE
	str	wzr, [x8, _gTotalTicks@PAGEOFF]
Lloh1077:
	adrp	x8, _gLastDrawTime@PAGE
	str	xzr, [x8, _gLastDrawTime@PAGEOFF]
Ltmp865:
	bl	_CACurrentMediaTime
Ltmp866:
; %bb.220:
Lloh1078:
	adrp	x8, _gFpsWindowStart@PAGE
	str	d0, [x8, _gFpsWindowStart@PAGEOFF]
Lloh1079:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh1080:
	adrp	x8, _gTitleSeen@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gTitleSeen@PAGEOFF]
Lloh1081:
	adrp	x8, _gTitleReady@PAGE
	strb	w9, [x8, _gTitleReady@PAGEOFF]
Lloh1082:
	adrp	x8, _gLastTitleChange@PAGE
	str	xzr, [x8, _gLastTitleChange@PAGEOFF]
Ltmp867:
Lloh1083:
	adrp	x0, _gRenderLock@PAGE
Lloh1084:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
Ltmp868:
; %bb.221:
Ltmp869:
	bl	_CACurrentMediaTime
Ltmp870:
; %bb.222:
Lloh1085:
	adrp	x8, _gSetupTime@PAGE
	str	d0, [x8, _gSetupTime@PAGEOFF]
Lloh1086:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh1087:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh1088:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1089:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh1090:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Ltmp871:
	bl	_sc_device_max_fps
Ltmp872:
; %bb.223:
Lloh1091:
	adrp	x8, _gDeviceMaxFps@PAGE
	str	w0, [x8, _gDeviceMaxFps@PAGEOFF]
Lloh1092:
	adrp	x8, _gDisplayLinkCreates@PAGE
	str	wzr, [x8, _gDisplayLinkCreates@PAGEOFF]
Lloh1093:
	adrp	x8, _gDisplayLinkRecreates@PAGE
	str	wzr, [x8, _gDisplayLinkRecreates@PAGEOFF]
Lloh1094:
	adrp	x8, _gDisplayLinkFailures@PAGE
	str	wzr, [x8, _gDisplayLinkFailures@PAGEOFF]
Lloh1095:
	adrp	x8, _gDisplayLinkValid@PAGE
	strb	wzr, [x8, _gDisplayLinkValid@PAGEOFF]
Lloh1096:
	adrp	x8, _gDisplayLinkPaused@PAGE
	strb	wzr, [x8, _gDisplayLinkPaused@PAGEOFF]
	adrp	x21, _gUseTimerDriver@PAGE
	strb	wzr, [x21, _gUseTimerDriver@PAGEOFF]
Lloh1097:
	adrp	x8, _gLastDisplayLinkTry@PAGE
	str	xzr, [x8, _gLastDisplayLinkTry@PAGEOFF]
Lloh1098:
	adrp	x8, _gLastRecoverAt@PAGE
	str	xzr, [x8, _gLastRecoverAt@PAGEOFF]
Ltmp873:
Lloh1099:
	adrp	x0, l__unnamed_cfstring_.1132@PAGE
Lloh1100:
	add	x0, x0, l__unnamed_cfstring_.1132@PAGEOFF
	bl	_sc_try_create_display_link
Ltmp874:
; %bb.224:
	tbnz	w0, #0, LBB19_226
; %bb.225:
Ltmp875:
Lloh1101:
	adrp	x0, l__unnamed_cfstring_.1135@PAGE
Lloh1102:
	add	x0, x0, l__unnamed_cfstring_.1135@PAGEOFF
	bl	_sc_use_timer_driver
Ltmp876:
LBB19_226:
Ltmp877:
	mov	w20, #1                         ; =0x1
	movi.2d	v0, #0000000000000000
	mov	w0, #1                          ; =0x1
	bl	_sc_update_display_link_rate
Ltmp878:
; %bb.227:
	strb	w20, [x24, _gNativeReady@PAGEOFF]
	ldr	x0, [x23, _gCaptureProtection@PAGEOFF]
	cbz	x0, LBB19_231
; %bb.228:
Lloh1103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh1104:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp879:
Lloh1105:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh1106:
	add	x2, x2, l__unnamed_cfstring_.30@PAGEOFF
	bl	_objc_msgSend
Ltmp880:
; %bb.229:
	tbnz	w0, #0, LBB19_231
; %bb.230:
Ltmp881:
	mov	w0, #1                          ; =0x1
	bl	_sc_apply_capture_protection
Ltmp882:
LBB19_231:
	ldr	x22, [x22, _gLayerRemote@PAGEOFF]
Lloh1107:
	adrp	x8, _gRenderScale@PAGE
Lloh1108:
	ldr	d10, [x8, _gRenderScale@PAGEOFF]
Lloh1109:
	adrp	x8, _gBufW@PAGE
Lloh1110:
	ldr	w23, [x8, _gBufW@PAGEOFF]
Lloh1111:
	adrp	x8, _gBufH@PAGE
Lloh1112:
	ldr	w25, [x8, _gBufH@PAGEOFF]
Lloh1113:
	adrp	x8, _gBufStride@PAGE
Lloh1114:
	ldr	w26, [x8, _gBufStride@PAGEOFF]
	ldrb	w27, [x27, _gSlotHasImages@PAGEOFF]
Lloh1115:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1116:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh1118:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Ltmp883:
Lloh1119:
	adrp	x2, _gShmPath@PAGE
Lloh1120:
	add	x2, x2, _gShmPath@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp884:
; %bb.232:
	mov	x20, x0
Lloh1121:
	adrp	x8, l__unnamed_cfstring_.1144@PAGE
Lloh1122:
	add	x8, x8, l__unnamed_cfstring_.1144@PAGEOFF
Lloh1123:
	adrp	x9, l__unnamed_cfstring_.1141@PAGE
Lloh1124:
	add	x9, x9, l__unnamed_cfstring_.1141@PAGEOFF
	cmp	w27, #0
	csel	x8, x9, x8, ne
Lloh1125:
	adrp	x9, l__unnamed_cfstring_.205@PAGE
Lloh1126:
	add	x9, x9, l__unnamed_cfstring_.205@PAGEOFF
	ldrb	w10, [x21, _gUseTimerDriver@PAGEOFF]
Lloh1127:
	adrp	x11, l__unnamed_cfstring_.202@PAGE
Lloh1128:
	add	x11, x11, l__unnamed_cfstring_.202@PAGEOFF
	cmp	w10, #0
	csel	x9, x11, x9, ne
Lloh1129:
	adrp	x10, _gDeviceMaxFps@PAGE
Lloh1130:
	ldr	w10, [x10, _gDeviceMaxFps@PAGEOFF]
Ltmp885:
	stp	x9, x10, [sp, #80]
	stp	x8, x0, [sp, #64]
	mov	w8, #3                          ; =0x3
	stp	x8, x26, [sp, #48]
	stp	x23, x25, [sp, #32]
	stp	d9, d10, [sp, #16]
	str	d8, [sp, #8]
Lloh1131:
	adrp	x0, l__unnamed_cfstring_.1138@PAGE
Lloh1132:
	add	x0, x0, l__unnamed_cfstring_.1138@PAGEOFF
	str	x22, [sp]
	bl	_rl_log
Ltmp886:
; %bb.233:
	mov	x0, x20
	bl	_objc_release
	mov	x20, #0                         ; =0x0
	mov	w21, #1                         ; =0x1
LBB19_234:
	mov	x0, x28
	bl	_objc_release
	tbnz	w21, #0, LBB19_92
	b	LBB19_100
LBB19_235:
Ltmp649:
	mov	x21, x1
	mov	x23, x0
	bl	_objc_end_catch
	b	LBB19_272
LBB19_236:
Ltmp843:
	b	LBB19_238
LBB19_237:
Ltmp848:
LBB19_238:
	mov	x21, x1
	mov	x23, x0
	cmp	w21, #1
	b.ne	LBB19_261
; %bb.239:
	mov	x0, x23
	bl	_objc_begin_catch
	adrp	x8, _gScreenRemote@PAGE
	str	xzr, [x8, _gScreenRemote@PAGEOFF]
	bl	_objc_end_catch
	b	LBB19_212
LBB19_240:
Ltmp853:
	mov	x21, x1
	mov	x23, x0
	cmp	w21, #1
	b.ne	LBB19_261
; %bb.241:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp854:
	str	x20, [sp]
Lloh1133:
	adrp	x0, l__unnamed_cfstring_.1129@PAGE
Lloh1134:
	add	x0, x0, l__unnamed_cfstring_.1129@PAGEOFF
	bl	_rl_log
Ltmp855:
; %bb.242:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_215
LBB19_243:
Ltmp856:
	mov	x21, x1
	mov	x23, x0
	bl	_objc_end_catch
	b	LBB19_261
LBB19_244:
Ltmp892:
	b	LBB19_260
LBB19_245:
Ltmp889:
	b	LBB19_260
LBB19_246:
Ltmp790:
	b	LBB19_260
LBB19_247:
Ltmp902:
	b	LBB19_260
LBB19_248:
Ltmp812:
	b	LBB19_260
LBB19_249:
Ltmp897:
	b	LBB19_260
LBB19_250:
Ltmp769:
	b	LBB19_252
LBB19_251:
Ltmp766:
LBB19_252:
	mov	x21, x1
	mov	x23, x0
	cmp	w21, #1
	b.ne	LBB19_261
; %bb.253:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	fmov	d10, #1.00000000
	b	LBB19_131
LBB19_254:
Ltmp763:
	b	LBB19_260
LBB19_255:
Ltmp805:
	b	LBB19_260
LBB19_256:
Ltmp924:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_278
; %bb.257:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_109
LBB19_258:
Ltmp717:
	b	LBB19_271
LBB19_259:
Ltmp913:
LBB19_260:
	mov	x21, x1
	mov	x23, x0
LBB19_261:
	cmp	w21, #1
	b.ne	LBB19_278
; %bb.262:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x21, x0
	bl	_objc_retain
Lloh1135:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1136:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh1138:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp914:
	str	x21, [sp]
Lloh1139:
	adrp	x2, l__unnamed_cfstring_.1147@PAGE
Lloh1140:
	add	x2, x2, l__unnamed_cfstring_.1147@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp915:
; %bb.263:
	mov	x20, x0
	bl	_objc_autorelease
Ltmp916:
	bl	_sc_teardown_native
Ltmp917:
; %bb.264:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB19_99
LBB19_265:
Ltmp918:
	b	LBB19_277
LBB19_266:
Ltmp921:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB19_278
; %bb.267:
	mov	x0, x23
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB19_103
LBB19_268:
Ltmp662:
	b	LBB19_271
LBB19_269:
Ltmp755:
	b	LBB19_271
LBB19_270:
Ltmp752:
LBB19_271:
	mov	x21, x1
	mov	x23, x0
LBB19_272:
	cmp	w21, #1
	b.ne	LBB19_278
; %bb.273:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Lloh1141:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1142:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1143:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh1144:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp756:
	str	x20, [sp]
Lloh1145:
	adrp	x2, l__unnamed_cfstring_.998@PAGE
Lloh1146:
	add	x2, x2, l__unnamed_cfstring_.998@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp757:
; %bb.274:
Ltmp758:
	mov	x21, x0
	bl	_sc_error
Ltmp759:
; %bb.275:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	cbz	x19, LBB19_104
	b	LBB19_128
LBB19_276:
Ltmp760:
LBB19_277:
	mov	x23, x0
	bl	_objc_end_catch
LBB19_278:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh727, Lloh728
	.loh AdrpLdrGot	Lloh725, Lloh726
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpAdrp	Lloh735, Lloh736
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpLdr	Lloh741, Lloh742
	.loh AdrpLdr	Lloh745, Lloh746
	.loh AdrpAdrp	Lloh743, Lloh745
	.loh AdrpLdr	Lloh743, Lloh744
	.loh AdrpLdr	Lloh747, Lloh748
	.loh AdrpLdr	Lloh749, Lloh750
	.loh AdrpAdd	Lloh751, Lloh752
	.loh AdrpLdr	Lloh753, Lloh754
	.loh AdrpLdr	Lloh757, Lloh758
	.loh AdrpAdrp	Lloh755, Lloh757
	.loh AdrpLdr	Lloh755, Lloh756
	.loh AdrpLdr	Lloh759, Lloh760
	.loh AdrpLdr	Lloh761, Lloh762
	.loh AdrpLdr	Lloh765, Lloh766
	.loh AdrpAdrp	Lloh763, Lloh765
	.loh AdrpLdr	Lloh763, Lloh764
	.loh AdrpLdr	Lloh767, Lloh768
	.loh AdrpLdr	Lloh769, Lloh770
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpLdrGotLdr	Lloh771, Lloh772, Lloh773
	.loh AdrpLdr	Lloh776, Lloh777
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpLdr	Lloh780, Lloh781
	.loh AdrpAdd	Lloh782, Lloh783
	.loh AdrpAdd	Lloh784, Lloh785
	.loh AdrpAdd	Lloh786, Lloh787
	.loh AdrpAdd	Lloh788, Lloh789
	.loh AdrpAdd	Lloh790, Lloh791
	.loh AdrpAdd	Lloh792, Lloh793
	.loh AdrpAdd	Lloh794, Lloh795
	.loh AdrpAdd	Lloh796, Lloh797
	.loh AdrpAdd	Lloh798, Lloh799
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
	.loh AdrpAdd	Lloh828, Lloh829
	.loh AdrpAdd	Lloh830, Lloh831
	.loh AdrpAdd	Lloh832, Lloh833
	.loh AdrpAdd	Lloh834, Lloh835
	.loh AdrpAdd	Lloh836, Lloh837
	.loh AdrpAdd	Lloh838, Lloh839
	.loh AdrpAdd	Lloh842, Lloh843
	.loh AdrpLdr	Lloh840, Lloh841
	.loh AdrpAdrp	Lloh848, Lloh849
	.loh AdrpLdr	Lloh846, Lloh847
	.loh AdrpAdrp	Lloh844, Lloh846
	.loh AdrpLdr	Lloh844, Lloh845
	.loh AdrpLdr	Lloh850, Lloh851
	.loh AdrpLdrGotLdr	Lloh852, Lloh853, Lloh854
	.loh AdrpAdd	Lloh855, Lloh856
	.loh AdrpAdd	Lloh857, Lloh858
	.loh AdrpLdr	Lloh862, Lloh863
	.loh AdrpAdrp	Lloh860, Lloh862
	.loh AdrpLdr	Lloh860, Lloh861
	.loh AdrpAdrp	Lloh859, Lloh860
	.loh AdrpLdr	Lloh864, Lloh865
	.loh AdrpLdr	Lloh866, Lloh867
	.loh AdrpAdrp	Lloh876, Lloh877
	.loh AdrpAdrp	Lloh875, Lloh876
	.loh AdrpAdrp	Lloh874, Lloh875
	.loh AdrpAdrp	Lloh873, Lloh874
	.loh AdrpAdrp	Lloh871, Lloh872
	.loh AdrpAdrp	Lloh870, Lloh871
	.loh AdrpAdd	Lloh868, Lloh869
	.loh AdrpAdd	Lloh880, Lloh881
	.loh AdrpLdr	Lloh878, Lloh879
	.loh AdrpLdr	Lloh882, Lloh883
	.loh AdrpAdd	Lloh884, Lloh885
	.loh AdrpAdd	Lloh886, Lloh887
	.loh AdrpAdd	Lloh888, Lloh889
	.loh AdrpLdr	Lloh890, Lloh891
	.loh AdrpLdr	Lloh895, Lloh896
	.loh AdrpAdrp	Lloh893, Lloh895
	.loh AdrpLdr	Lloh893, Lloh894
	.loh AdrpAdrp	Lloh892, Lloh893
	.loh AdrpLdr	Lloh897, Lloh898
	.loh AdrpAdd	Lloh899, Lloh900
	.loh AdrpAdd	Lloh901, Lloh902
	.loh AdrpAdd	Lloh905, Lloh906
	.loh AdrpLdr	Lloh903, Lloh904
	.loh AdrpAdd	Lloh907, Lloh908
	.loh AdrpAdd	Lloh911, Lloh912
	.loh AdrpAdd	Lloh909, Lloh910
	.loh AdrpAdd	Lloh913, Lloh914
	.loh AdrpLdr	Lloh915, Lloh916
	.loh AdrpAdd	Lloh919, Lloh920
	.loh AdrpLdr	Lloh917, Lloh918
	.loh AdrpAdd	Lloh921, Lloh922
	.loh AdrpLdr	Lloh923, Lloh924
	.loh AdrpAdd	Lloh927, Lloh928
	.loh AdrpLdr	Lloh925, Lloh926
	.loh AdrpAdd	Lloh929, Lloh930
	.loh AdrpAdd	Lloh931, Lloh932
	.loh AdrpAdd	Lloh937, Lloh938
	.loh AdrpLdr	Lloh935, Lloh936
	.loh AdrpLdr	Lloh933, Lloh934
	.loh AdrpLdr	Lloh939, Lloh940
	.loh AdrpAdd	Lloh943, Lloh944
	.loh AdrpLdr	Lloh941, Lloh942
	.loh AdrpAdd	Lloh949, Lloh950
	.loh AdrpLdr	Lloh947, Lloh948
	.loh AdrpLdr	Lloh945, Lloh946
	.loh AdrpAdd	Lloh951, Lloh952
	.loh AdrpAdd	Lloh953, Lloh954
	.loh AdrpLdr	Lloh959, Lloh960
	.loh AdrpAdrp	Lloh957, Lloh959
	.loh AdrpLdr	Lloh957, Lloh958
	.loh AdrpAdrp	Lloh955, Lloh957
	.loh AdrpLdr	Lloh955, Lloh956
	.loh AdrpAdd	Lloh965, Lloh966
	.loh AdrpAdd	Lloh963, Lloh964
	.loh AdrpAdd	Lloh961, Lloh962
	.loh AdrpLdr	Lloh967, Lloh968
	.loh AdrpLdr	Lloh975, Lloh976
	.loh AdrpAdrp	Lloh973, Lloh975
	.loh AdrpLdr	Lloh973, Lloh974
	.loh AdrpAdrp	Lloh971, Lloh973
	.loh AdrpLdr	Lloh971, Lloh972
	.loh AdrpAdrp	Lloh969, Lloh971
	.loh AdrpLdr	Lloh969, Lloh970
	.loh AdrpAdd	Lloh977, Lloh978
	.loh AdrpAdd	Lloh979, Lloh980
	.loh AdrpAdd	Lloh981, Lloh982
	.loh AdrpAdd	Lloh983, Lloh984
	.loh AdrpLdr	Lloh987, Lloh988
	.loh AdrpAdrp	Lloh985, Lloh987
	.loh AdrpLdr	Lloh985, Lloh986
	.loh AdrpLdr	Lloh993, Lloh994
	.loh AdrpAdrp	Lloh991, Lloh993
	.loh AdrpLdr	Lloh991, Lloh992
	.loh AdrpAdrp	Lloh989, Lloh991
	.loh AdrpLdr	Lloh989, Lloh990
	.loh AdrpLdr	Lloh997, Lloh998
	.loh AdrpAdrp	Lloh995, Lloh997
	.loh AdrpLdr	Lloh995, Lloh996
	.loh AdrpAdd	Lloh1001, Lloh1002
	.loh AdrpLdr	Lloh999, Lloh1000
	.loh AdrpLdr	Lloh1003, Lloh1004
	.loh AdrpLdr	Lloh1007, Lloh1008
	.loh AdrpAdrp	Lloh1005, Lloh1007
	.loh AdrpLdr	Lloh1005, Lloh1006
	.loh AdrpLdr	Lloh1009, Lloh1010
	.loh AdrpLdr	Lloh1011, Lloh1012
	.loh AdrpLdr	Lloh1013, Lloh1014
	.loh AdrpLdr	Lloh1015, Lloh1016
	.loh AdrpLdr	Lloh1017, Lloh1018
	.loh AdrpLdr	Lloh1019, Lloh1020
	.loh AdrpAdd	Lloh1021, Lloh1022
	.loh AdrpAdd	Lloh1023, Lloh1024
	.loh AdrpLdr	Lloh1027, Lloh1028
	.loh AdrpAdrp	Lloh1025, Lloh1027
	.loh AdrpLdr	Lloh1025, Lloh1026
	.loh AdrpLdr	Lloh1036, Lloh1037
	.loh AdrpLdrGotLdr	Lloh1033, Lloh1034, Lloh1035
	.loh AdrpAdrp	Lloh1031, Lloh1033
	.loh AdrpLdr	Lloh1031, Lloh1032
	.loh AdrpAdrp	Lloh1029, Lloh1031
	.loh AdrpLdr	Lloh1029, Lloh1030
	.loh AdrpAdrp	Lloh1038, Lloh1039
	.loh AdrpAdd	Lloh1040, Lloh1041
	.loh AdrpAdrp	Lloh1076, Lloh1077
	.loh AdrpAdrp	Lloh1075, Lloh1076
	.loh AdrpAdrp	Lloh1074, Lloh1075
	.loh AdrpAdrp	Lloh1073, Lloh1074
	.loh AdrpAdrp	Lloh1072, Lloh1073
	.loh AdrpAdrp	Lloh1071, Lloh1072
	.loh AdrpAdrp	Lloh1070, Lloh1071
	.loh AdrpAdrp	Lloh1069, Lloh1070
	.loh AdrpAdrp	Lloh1068, Lloh1069
	.loh AdrpAdrp	Lloh1067, Lloh1068
	.loh AdrpAdrp	Lloh1066, Lloh1067
	.loh AdrpAdrp	Lloh1065, Lloh1066
	.loh AdrpAdrp	Lloh1064, Lloh1065
	.loh AdrpAdrp	Lloh1063, Lloh1064
	.loh AdrpAdrp	Lloh1062, Lloh1063
	.loh AdrpAdrp	Lloh1061, Lloh1062
	.loh AdrpAdrp	Lloh1059, Lloh1061
	.loh AdrpLdr	Lloh1059, Lloh1060
	.loh AdrpAdrp	Lloh1058, Lloh1059
	.loh AdrpAdrp	Lloh1057, Lloh1058
	.loh AdrpAdrp	Lloh1056, Lloh1057
	.loh AdrpAdrp	Lloh1055, Lloh1056
	.loh AdrpAdrp	Lloh1054, Lloh1055
	.loh AdrpAdrp	Lloh1053, Lloh1054
	.loh AdrpAdrp	Lloh1051, Lloh1052
	.loh AdrpAdrp	Lloh1050, Lloh1051
	.loh AdrpAdrp	Lloh1049, Lloh1050
	.loh AdrpAdrp	Lloh1048, Lloh1049
	.loh AdrpAdrp	Lloh1047, Lloh1048
	.loh AdrpAdrp	Lloh1046, Lloh1047
	.loh AdrpAdrp	Lloh1045, Lloh1046
	.loh AdrpAdrp	Lloh1044, Lloh1045
	.loh AdrpAdrp	Lloh1043, Lloh1044
	.loh AdrpAdrp	Lloh1042, Lloh1043
	.loh AdrpAdd	Lloh1083, Lloh1084
	.loh AdrpAdrp	Lloh1081, Lloh1082
	.loh AdrpAdrp	Lloh1080, Lloh1081
	.loh AdrpAdrp	Lloh1078, Lloh1079
	.loh AdrpAdrp	Lloh1089, Lloh1090
	.loh AdrpAdrp	Lloh1088, Lloh1089
	.loh AdrpAdrp	Lloh1087, Lloh1088
	.loh AdrpAdrp	Lloh1086, Lloh1087
	.loh AdrpAdrp	Lloh1085, Lloh1086
	.loh AdrpAdd	Lloh1099, Lloh1100
	.loh AdrpAdrp	Lloh1097, Lloh1098
	.loh AdrpAdrp	Lloh1096, Lloh1097
	.loh AdrpAdrp	Lloh1095, Lloh1096
	.loh AdrpAdrp	Lloh1094, Lloh1095
	.loh AdrpAdrp	Lloh1093, Lloh1094
	.loh AdrpAdrp	Lloh1092, Lloh1093
	.loh AdrpAdrp	Lloh1091, Lloh1092
	.loh AdrpAdd	Lloh1101, Lloh1102
	.loh AdrpAdd	Lloh1105, Lloh1106
	.loh AdrpLdr	Lloh1103, Lloh1104
	.loh AdrpAdd	Lloh1119, Lloh1120
	.loh AdrpLdr	Lloh1117, Lloh1118
	.loh AdrpAdrp	Lloh1115, Lloh1117
	.loh AdrpLdr	Lloh1115, Lloh1116
	.loh AdrpAdrp	Lloh1113, Lloh1115
	.loh AdrpLdr	Lloh1113, Lloh1114
	.loh AdrpAdrp	Lloh1111, Lloh1113
	.loh AdrpLdr	Lloh1111, Lloh1112
	.loh AdrpAdrp	Lloh1109, Lloh1111
	.loh AdrpLdr	Lloh1109, Lloh1110
	.loh AdrpAdrp	Lloh1107, Lloh1109
	.loh AdrpLdr	Lloh1107, Lloh1108
	.loh AdrpAdd	Lloh1131, Lloh1132
	.loh AdrpLdr	Lloh1129, Lloh1130
	.loh AdrpAdd	Lloh1127, Lloh1128
	.loh AdrpAdd	Lloh1125, Lloh1126
	.loh AdrpAdd	Lloh1123, Lloh1124
	.loh AdrpAdd	Lloh1121, Lloh1122
	.loh AdrpAdd	Lloh1133, Lloh1134
	.loh AdrpAdd	Lloh1139, Lloh1140
	.loh AdrpLdr	Lloh1137, Lloh1138
	.loh AdrpAdrp	Lloh1135, Lloh1137
	.loh AdrpLdr	Lloh1135, Lloh1136
	.loh AdrpAdd	Lloh1145, Lloh1146
	.loh AdrpLdr	Lloh1143, Lloh1144
	.loh AdrpAdrp	Lloh1141, Lloh1143
	.loh AdrpLdr	Lloh1141, Lloh1142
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
	.uleb128 Ltmp631-Lfunc_begin4           ; >> Call Site 1 <<
	.uleb128 Ltmp632-Ltmp631                ;   Call between Ltmp631 and Ltmp632
	.uleb128 Ltmp633-Lfunc_begin4           ;     jumps to Ltmp633
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp634-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp635-Ltmp634                ;   Call between Ltmp634 and Ltmp635
	.uleb128 Ltmp755-Lfunc_begin4           ;     jumps to Ltmp755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp636-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp637-Ltmp636                ;   Call between Ltmp636 and Ltmp637
	.uleb128 Ltmp646-Lfunc_begin4           ;     jumps to Ltmp646
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp637-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp638-Ltmp637                ;   Call between Ltmp637 and Ltmp638
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp638-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp645-Ltmp638                ;   Call between Ltmp638 and Ltmp645
	.uleb128 Ltmp646-Lfunc_begin4           ;     jumps to Ltmp646
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp645-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp647-Ltmp645                ;   Call between Ltmp645 and Ltmp647
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp647-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp648-Ltmp647                ;   Call between Ltmp647 and Ltmp648
	.uleb128 Ltmp649-Lfunc_begin4           ;     jumps to Ltmp649
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp648-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp650-Ltmp648                ;   Call between Ltmp648 and Ltmp650
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp650-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp661-Ltmp650                ;   Call between Ltmp650 and Ltmp661
	.uleb128 Ltmp662-Lfunc_begin4           ;     jumps to Ltmp662
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp661-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp663-Ltmp661                ;   Call between Ltmp661 and Ltmp663
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp663-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp666-Ltmp663                ;   Call between Ltmp663 and Ltmp666
	.uleb128 Ltmp755-Lfunc_begin4           ;     jumps to Ltmp755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp666-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp667-Ltmp666                ;   Call between Ltmp666 and Ltmp667
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp667-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp696-Ltmp667                ;   Call between Ltmp667 and Ltmp696
	.uleb128 Ltmp755-Lfunc_begin4           ;     jumps to Ltmp755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp696-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp697-Ltmp696                ;   Call between Ltmp696 and Ltmp697
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp697-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp706-Ltmp697                ;   Call between Ltmp697 and Ltmp706
	.uleb128 Ltmp752-Lfunc_begin4           ;     jumps to Ltmp752
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp706-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp707-Ltmp706                ;   Call between Ltmp706 and Ltmp707
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp707-Lfunc_begin4           ; >> Call Site 17 <<
	.uleb128 Ltmp714-Ltmp707                ;   Call between Ltmp707 and Ltmp714
	.uleb128 Ltmp752-Lfunc_begin4           ;     jumps to Ltmp752
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp714-Lfunc_begin4           ; >> Call Site 18 <<
	.uleb128 Ltmp715-Ltmp714                ;   Call between Ltmp714 and Ltmp715
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp715-Lfunc_begin4           ; >> Call Site 19 <<
	.uleb128 Ltmp716-Ltmp715                ;   Call between Ltmp715 and Ltmp716
	.uleb128 Ltmp717-Lfunc_begin4           ;     jumps to Ltmp717
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp718-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp719-Ltmp718                ;   Call between Ltmp718 and Ltmp719
	.uleb128 Ltmp752-Lfunc_begin4           ;     jumps to Ltmp752
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp719-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp720-Ltmp719                ;   Call between Ltmp719 and Ltmp720
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp720-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Ltmp729-Ltmp720                ;   Call between Ltmp720 and Ltmp729
	.uleb128 Ltmp752-Lfunc_begin4           ;     jumps to Ltmp752
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp729-Lfunc_begin4           ; >> Call Site 23 <<
	.uleb128 Ltmp730-Ltmp729                ;   Call between Ltmp729 and Ltmp730
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp730-Lfunc_begin4           ; >> Call Site 24 <<
	.uleb128 Ltmp747-Ltmp730                ;   Call between Ltmp730 and Ltmp747
	.uleb128 Ltmp752-Lfunc_begin4           ;     jumps to Ltmp752
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp747-Lfunc_begin4           ; >> Call Site 25 <<
	.uleb128 Ltmp748-Ltmp747                ;   Call between Ltmp747 and Ltmp748
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp748-Lfunc_begin4           ; >> Call Site 26 <<
	.uleb128 Ltmp749-Ltmp748                ;   Call between Ltmp748 and Ltmp749
	.uleb128 Ltmp752-Lfunc_begin4           ;     jumps to Ltmp752
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp749-Lfunc_begin4           ; >> Call Site 27 <<
	.uleb128 Ltmp919-Ltmp749                ;   Call between Ltmp749 and Ltmp919
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp919-Lfunc_begin4           ; >> Call Site 28 <<
	.uleb128 Ltmp920-Ltmp919                ;   Call between Ltmp919 and Ltmp920
	.uleb128 Ltmp921-Lfunc_begin4           ;     jumps to Ltmp921
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp920-Lfunc_begin4           ; >> Call Site 29 <<
	.uleb128 Ltmp922-Ltmp920                ;   Call between Ltmp920 and Ltmp922
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp922-Lfunc_begin4           ; >> Call Site 30 <<
	.uleb128 Ltmp923-Ltmp922                ;   Call between Ltmp922 and Ltmp923
	.uleb128 Ltmp924-Lfunc_begin4           ;     jumps to Ltmp924
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp923-Lfunc_begin4           ; >> Call Site 31 <<
	.uleb128 Ltmp761-Ltmp923                ;   Call between Ltmp923 and Ltmp761
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp761-Lfunc_begin4           ; >> Call Site 32 <<
	.uleb128 Ltmp762-Ltmp761                ;   Call between Ltmp761 and Ltmp762
	.uleb128 Ltmp763-Lfunc_begin4           ;     jumps to Ltmp763
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp764-Lfunc_begin4           ; >> Call Site 33 <<
	.uleb128 Ltmp765-Ltmp764                ;   Call between Ltmp764 and Ltmp765
	.uleb128 Ltmp766-Lfunc_begin4           ;     jumps to Ltmp766
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp767-Lfunc_begin4           ; >> Call Site 34 <<
	.uleb128 Ltmp768-Ltmp767                ;   Call between Ltmp767 and Ltmp768
	.uleb128 Ltmp769-Lfunc_begin4           ;     jumps to Ltmp769
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp750-Lfunc_begin4           ; >> Call Site 35 <<
	.uleb128 Ltmp751-Ltmp750                ;   Call between Ltmp750 and Ltmp751
	.uleb128 Ltmp752-Lfunc_begin4           ;     jumps to Ltmp752
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp751-Lfunc_begin4           ; >> Call Site 36 <<
	.uleb128 Ltmp753-Ltmp751                ;   Call between Ltmp751 and Ltmp753
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp753-Lfunc_begin4           ; >> Call Site 37 <<
	.uleb128 Ltmp754-Ltmp753                ;   Call between Ltmp753 and Ltmp754
	.uleb128 Ltmp755-Lfunc_begin4           ;     jumps to Ltmp755
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp754-Lfunc_begin4           ; >> Call Site 38 <<
	.uleb128 Ltmp770-Ltmp754                ;   Call between Ltmp754 and Ltmp770
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp770-Lfunc_begin4           ; >> Call Site 39 <<
	.uleb128 Ltmp783-Ltmp770                ;   Call between Ltmp770 and Ltmp783
	.uleb128 Ltmp913-Lfunc_begin4           ;     jumps to Ltmp913
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp783-Lfunc_begin4           ; >> Call Site 40 <<
	.uleb128 Ltmp784-Ltmp783                ;   Call between Ltmp783 and Ltmp784
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp784-Lfunc_begin4           ; >> Call Site 41 <<
	.uleb128 Ltmp912-Ltmp784                ;   Call between Ltmp784 and Ltmp912
	.uleb128 Ltmp913-Lfunc_begin4           ;     jumps to Ltmp913
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp912-Lfunc_begin4           ; >> Call Site 42 <<
	.uleb128 Ltmp786-Ltmp912                ;   Call between Ltmp912 and Ltmp786
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp786-Lfunc_begin4           ; >> Call Site 43 <<
	.uleb128 Ltmp787-Ltmp786                ;   Call between Ltmp786 and Ltmp787
	.uleb128 Ltmp913-Lfunc_begin4           ;     jumps to Ltmp913
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp787-Lfunc_begin4           ; >> Call Site 44 <<
	.uleb128 Ltmp788-Ltmp787                ;   Call between Ltmp787 and Ltmp788
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp788-Lfunc_begin4           ; >> Call Site 45 <<
	.uleb128 Ltmp789-Ltmp788                ;   Call between Ltmp788 and Ltmp789
	.uleb128 Ltmp790-Lfunc_begin4           ;     jumps to Ltmp790
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp791-Lfunc_begin4           ; >> Call Site 46 <<
	.uleb128 Ltmp792-Ltmp791                ;   Call between Ltmp791 and Ltmp792
	.uleb128 Ltmp902-Lfunc_begin4           ;     jumps to Ltmp902
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp793-Lfunc_begin4           ; >> Call Site 47 <<
	.uleb128 Ltmp894-Ltmp793                ;   Call between Ltmp793 and Ltmp894
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp894-Lfunc_begin4           ; >> Call Site 48 <<
	.uleb128 Ltmp903-Ltmp894                ;   Call between Ltmp894 and Ltmp903
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp903-Lfunc_begin4           ; >> Call Site 49 <<
	.uleb128 Ltmp906-Ltmp903                ;   Call between Ltmp903 and Ltmp906
	.uleb128 Ltmp913-Lfunc_begin4           ;     jumps to Ltmp913
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp906-Lfunc_begin4           ; >> Call Site 50 <<
	.uleb128 Ltmp907-Ltmp906                ;   Call between Ltmp906 and Ltmp907
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp907-Lfunc_begin4           ; >> Call Site 51 <<
	.uleb128 Ltmp908-Ltmp907                ;   Call between Ltmp907 and Ltmp908
	.uleb128 Ltmp913-Lfunc_begin4           ;     jumps to Ltmp913
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp898-Lfunc_begin4           ; >> Call Site 52 <<
	.uleb128 Ltmp899-Ltmp898                ;   Call between Ltmp898 and Ltmp899
	.uleb128 Ltmp902-Lfunc_begin4           ;     jumps to Ltmp902
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp899-Lfunc_begin4           ; >> Call Site 53 <<
	.uleb128 Ltmp900-Ltmp899                ;   Call between Ltmp899 and Ltmp900
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp900-Lfunc_begin4           ; >> Call Site 54 <<
	.uleb128 Ltmp901-Ltmp900                ;   Call between Ltmp900 and Ltmp901
	.uleb128 Ltmp902-Lfunc_begin4           ;     jumps to Ltmp902
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp795-Lfunc_begin4           ; >> Call Site 55 <<
	.uleb128 Ltmp798-Ltmp795                ;   Call between Ltmp795 and Ltmp798
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp799-Lfunc_begin4           ; >> Call Site 56 <<
	.uleb128 Ltmp804-Ltmp799                ;   Call between Ltmp799 and Ltmp804
	.uleb128 Ltmp805-Lfunc_begin4           ;     jumps to Ltmp805
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp806-Lfunc_begin4           ; >> Call Site 57 <<
	.uleb128 Ltmp807-Ltmp806                ;   Call between Ltmp806 and Ltmp807
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp808-Lfunc_begin4           ; >> Call Site 58 <<
	.uleb128 Ltmp811-Ltmp808                ;   Call between Ltmp808 and Ltmp811
	.uleb128 Ltmp812-Lfunc_begin4           ;     jumps to Ltmp812
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp813-Lfunc_begin4           ; >> Call Site 59 <<
	.uleb128 Ltmp814-Ltmp813                ;   Call between Ltmp813 and Ltmp814
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp890-Lfunc_begin4           ; >> Call Site 60 <<
	.uleb128 Ltmp891-Ltmp890                ;   Call between Ltmp890 and Ltmp891
	.uleb128 Ltmp892-Lfunc_begin4           ;     jumps to Ltmp892
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp815-Lfunc_begin4           ; >> Call Site 61 <<
	.uleb128 Ltmp818-Ltmp815                ;   Call between Ltmp815 and Ltmp818
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp818-Lfunc_begin4           ; >> Call Site 62 <<
	.uleb128 Ltmp819-Ltmp818                ;   Call between Ltmp818 and Ltmp819
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp819-Lfunc_begin4           ; >> Call Site 63 <<
	.uleb128 Ltmp828-Ltmp819                ;   Call between Ltmp819 and Ltmp828
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp828-Lfunc_begin4           ; >> Call Site 64 <<
	.uleb128 Ltmp829-Ltmp828                ;   Call between Ltmp828 and Ltmp829
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp829-Lfunc_begin4           ; >> Call Site 65 <<
	.uleb128 Ltmp832-Ltmp829                ;   Call between Ltmp829 and Ltmp832
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp832-Lfunc_begin4           ; >> Call Site 66 <<
	.uleb128 Ltmp833-Ltmp832                ;   Call between Ltmp832 and Ltmp833
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp833-Lfunc_begin4           ; >> Call Site 67 <<
	.uleb128 Ltmp836-Ltmp833                ;   Call between Ltmp833 and Ltmp836
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp836-Lfunc_begin4           ; >> Call Site 68 <<
	.uleb128 Ltmp837-Ltmp836                ;   Call between Ltmp836 and Ltmp837
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp837-Lfunc_begin4           ; >> Call Site 69 <<
	.uleb128 Ltmp840-Ltmp837                ;   Call between Ltmp837 and Ltmp840
	.uleb128 Ltmp889-Lfunc_begin4           ;     jumps to Ltmp889
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp841-Lfunc_begin4           ; >> Call Site 70 <<
	.uleb128 Ltmp842-Ltmp841                ;   Call between Ltmp841 and Ltmp842
	.uleb128 Ltmp843-Lfunc_begin4           ;     jumps to Ltmp843
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp844-Lfunc_begin4           ; >> Call Site 71 <<
	.uleb128 Ltmp847-Ltmp844                ;   Call between Ltmp844 and Ltmp847
	.uleb128 Ltmp848-Lfunc_begin4           ;     jumps to Ltmp848
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp895-Lfunc_begin4           ; >> Call Site 72 <<
	.uleb128 Ltmp896-Ltmp895                ;   Call between Ltmp895 and Ltmp896
	.uleb128 Ltmp897-Lfunc_begin4           ;     jumps to Ltmp897
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp887-Lfunc_begin4           ; >> Call Site 73 <<
	.uleb128 Ltmp888-Ltmp887                ;   Call between Ltmp887 and Ltmp888
	.uleb128 Ltmp889-Lfunc_begin4           ;     jumps to Ltmp889
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp888-Lfunc_begin4           ; >> Call Site 74 <<
	.uleb128 Ltmp849-Ltmp888                ;   Call between Ltmp888 and Ltmp849
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp849-Lfunc_begin4           ; >> Call Site 75 <<
	.uleb128 Ltmp852-Ltmp849                ;   Call between Ltmp849 and Ltmp852
	.uleb128 Ltmp853-Lfunc_begin4           ;     jumps to Ltmp853
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp852-Lfunc_begin4           ; >> Call Site 76 <<
	.uleb128 Ltmp857-Ltmp852                ;   Call between Ltmp852 and Ltmp857
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp857-Lfunc_begin4           ; >> Call Site 77 <<
	.uleb128 Ltmp864-Ltmp857                ;   Call between Ltmp857 and Ltmp864
	.uleb128 Ltmp889-Lfunc_begin4           ;     jumps to Ltmp889
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp864-Lfunc_begin4           ; >> Call Site 78 <<
	.uleb128 Ltmp865-Ltmp864                ;   Call between Ltmp864 and Ltmp865
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp865-Lfunc_begin4           ; >> Call Site 79 <<
	.uleb128 Ltmp866-Ltmp865                ;   Call between Ltmp865 and Ltmp866
	.uleb128 Ltmp889-Lfunc_begin4           ;     jumps to Ltmp889
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp866-Lfunc_begin4           ; >> Call Site 80 <<
	.uleb128 Ltmp867-Ltmp866                ;   Call between Ltmp866 and Ltmp867
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp867-Lfunc_begin4           ; >> Call Site 81 <<
	.uleb128 Ltmp886-Ltmp867                ;   Call between Ltmp867 and Ltmp886
	.uleb128 Ltmp889-Lfunc_begin4           ;     jumps to Ltmp889
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp886-Lfunc_begin4           ; >> Call Site 82 <<
	.uleb128 Ltmp854-Ltmp886                ;   Call between Ltmp886 and Ltmp854
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp854-Lfunc_begin4           ; >> Call Site 83 <<
	.uleb128 Ltmp855-Ltmp854                ;   Call between Ltmp854 and Ltmp855
	.uleb128 Ltmp856-Lfunc_begin4           ;     jumps to Ltmp856
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp855-Lfunc_begin4           ; >> Call Site 84 <<
	.uleb128 Ltmp914-Ltmp855                ;   Call between Ltmp855 and Ltmp914
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp914-Lfunc_begin4           ; >> Call Site 85 <<
	.uleb128 Ltmp915-Ltmp914                ;   Call between Ltmp914 and Ltmp915
	.uleb128 Ltmp918-Lfunc_begin4           ;     jumps to Ltmp918
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp915-Lfunc_begin4           ; >> Call Site 86 <<
	.uleb128 Ltmp916-Ltmp915                ;   Call between Ltmp915 and Ltmp916
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp916-Lfunc_begin4           ; >> Call Site 87 <<
	.uleb128 Ltmp917-Ltmp916                ;   Call between Ltmp916 and Ltmp917
	.uleb128 Ltmp918-Lfunc_begin4           ;     jumps to Ltmp918
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp917-Lfunc_begin4           ; >> Call Site 88 <<
	.uleb128 Ltmp756-Ltmp917                ;   Call between Ltmp917 and Ltmp756
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp756-Lfunc_begin4           ; >> Call Site 89 <<
	.uleb128 Ltmp759-Ltmp756                ;   Call between Ltmp756 and Ltmp759
	.uleb128 Ltmp760-Lfunc_begin4           ;     jumps to Ltmp760
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp759-Lfunc_begin4           ; >> Call Site 90 <<
	.uleb128 Lfunc_end4-Ltmp759             ;   Call between Ltmp759 and Lfunc_end4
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
Ltmp1725:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1725
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_start_fallback_timer
_sc_start_fallback_timer:               ; @sc_start_fallback_timer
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
	adrp	x22, _gFallbackTimer@PAGE
	ldr	x8, [x22, _gFallbackTimer@PAGEOFF]
	cbz	x8, LBB20_2
; %bb.1:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB20_2:
	adrp	x21, _gUseTimerDriver@PAGE
	mov	w8, #1                          ; =0x1
	strb	w8, [x21, _gUseTimerDriver@PAGEOFF]
Lloh1147:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh1148:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Lloh1149:
	adrp	x8, _gDeviceMaxFps@PAGE
Lloh1150:
	ldr	w23, [x8, _gDeviceMaxFps@PAGEOFF]
	bl	_sc_render_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1151:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh1152:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_dispatch_source_create
	ldr	x8, [x22, _gFallbackTimer@PAGEOFF]
	str	x0, [x22, _gFallbackTimer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x20, [x22, _gFallbackTimer@PAGEOFF]
	cbz	x20, LBB20_4
; %bb.3:
	cmp	w23, #60
	mov	w8, #60                         ; =0x3c
	csel	w8, w23, w8, gt
	cmp	w8, #120
	mov	w9, #120                        ; =0x78
	csel	w23, w8, w9, lt
	mov	w8, #51712                      ; =0xca00
	movk	w8, #15258, lsl #16
	udiv	w21, w8, w23
	mov	x0, #0                          ; =0x0
	mov	x1, x21
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x20
	mov	x2, x21
	mov	w3, #41248                      ; =0xa120
	movk	w3, #7, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x20, [x22, _gFallbackTimer@PAGEOFF]
Lloh1153:
	adrp	x0, ___block_literal_global@PAGE
Lloh1154:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_jinsb_timer_handler
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x22, _gFallbackTimer@PAGEOFF]
	bl	_dispatch_resume
	str	x23, [sp]
Lloh1155:
	adrp	x0, l_.str.1176@PAGE
Lloh1156:
	add	x0, x0, l_.str.1176@PAGEOFF
	bl	_sc_set_driver_reason
	str	x23, [sp]
Lloh1157:
	adrp	x0, l__unnamed_cfstring_.1179@PAGE
Lloh1158:
	add	x0, x0, l__unnamed_cfstring_.1179@PAGEOFF
	bl	_rl_log
	b	LBB20_5
LBB20_4:
	strb	wzr, [x21, _gUseTimerDriver@PAGEOFF]
LBB20_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1726
	brk	#0xc471
Ltmp1726:
	b	_objc_release
	.loh AdrpLdrGot	Lloh1151, Lloh1152
	.loh AdrpLdr	Lloh1149, Lloh1150
	.loh AdrpAdrp	Lloh1148, Lloh1149
	.loh AdrpAdrp	Lloh1147, Lloh1148
	.loh AdrpAdd	Lloh1157, Lloh1158
	.loh AdrpAdd	Lloh1155, Lloh1156
	.loh AdrpAdd	Lloh1153, Lloh1154
	.cfi_endproc
                                        ; -- End function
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
Lloh1159:
	adrp	x8, _gShown@PAGE
	strb	wzr, [x8, _gShown@PAGEOFF]
Lloh1160:
	adrp	x8, _gWin@PAGE
Lloh1161:
	ldr	x0, [x8, _gWin@PAGEOFF]
	cbz	x0, LBB21_2
; %bb.1:
Lloh1162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh1163:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Ltmp925:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp926:
LBB21_2:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB21_5
; %bb.3:
	adrp	x19, _gFallbackTimer@PAGE
	ldr	x0, [x19, _gFallbackTimer@PAGEOFF]
	cbz	x0, LBB21_8
; %bb.4:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFallbackTimer@PAGEOFF]
	str	xzr, [x19, _gFallbackTimer@PAGEOFF]
	bl	_objc_release
	b	LBB21_8
LBB21_5:
Lloh1164:
	adrp	x8, _gDisplayLink@PAGE
Lloh1165:
	ldr	x0, [x8, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB21_8
; %bb.6:
Lloh1166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh1167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp928:
	mov	w19, #1                         ; =0x1
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp929:
; %bb.7:
	adrp	x8, _gDisplayLinkPaused@PAGE
	strb	w19, [x8, _gDisplayLinkPaused@PAGEOFF]
LBB21_8:
Lloh1168:
	adrp	x19, _gRenderLock@PAGE
Lloh1169:
	add	x19, x19, _gRenderLock@PAGEOFF
	mov	x0, x19
	bl	_pthread_mutex_lock
Lloh1170:
	adrp	x8, _gPushes@PAGE
	str	xzr, [x8, _gPushes@PAGEOFF]
Lloh1171:
	adrp	x8, _gDropped@PAGE
	str	xzr, [x8, _gDropped@PAGEOFF]
Lloh1172:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	xzr, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
Lloh1173:
	adrp	x8, _gLastBytes@PAGE
	str	xzr, [x8, _gLastBytes@PAGEOFF]
Lloh1174:
	adrp	x8, _gSendEwmaMs@PAGE
	str	xzr, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1175:
	adrp	x8, _gLastSendMs@PAGE
	str	xzr, [x8, _gLastSendMs@PAGEOFF]
Lloh1176:
	adrp	x8, _gLastSendAt@PAGE
	str	xzr, [x8, _gLastSendAt@PAGEOFF]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1727
	brk	#0xc471
Ltmp1727:
	b	_pthread_mutex_unlock
LBB21_9:
Ltmp930:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB21_8
LBB21_10:
Ltmp927:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB21_2
	.loh AdrpLdr	Lloh1160, Lloh1161
	.loh AdrpAdrp	Lloh1159, Lloh1160
	.loh AdrpLdr	Lloh1162, Lloh1163
	.loh AdrpLdr	Lloh1164, Lloh1165
	.loh AdrpLdr	Lloh1166, Lloh1167
	.loh AdrpAdrp	Lloh1175, Lloh1176
	.loh AdrpAdrp	Lloh1174, Lloh1175
	.loh AdrpAdrp	Lloh1173, Lloh1174
	.loh AdrpAdrp	Lloh1171, Lloh1172
	.loh AdrpAdrp	Lloh1170, Lloh1171
	.loh AdrpAdd	Lloh1168, Lloh1169
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase5-Lttbaseref5
Lttbaseref5:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Ltmp925-Lfunc_begin5           ; >> Call Site 1 <<
	.uleb128 Ltmp926-Ltmp925                ;   Call between Ltmp925 and Ltmp926
	.uleb128 Ltmp927-Lfunc_begin5           ;     jumps to Ltmp927
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp926-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp928-Ltmp926                ;   Call between Ltmp926 and Ltmp928
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp928-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp929-Ltmp928                ;   Call between Ltmp928 and Ltmp929
	.uleb128 Ltmp930-Lfunc_begin5           ;     jumps to Ltmp930
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp929-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Lfunc_end5-Ltmp929             ;   Call between Ltmp929 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1728:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1728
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
Lloh1177:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh1178:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	str	x9, [x8, _gRecordMode@PAGEOFF]
	bl	_objc_release
	adrp	x8, _gCaptureProtection@PAGE
	ldr	x0, [x8, _gCaptureProtection@PAGEOFF]
Lloh1179:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh1180:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	str	x9, [x8, _gCaptureProtection@PAGEOFF]
	bl	_objc_release
Lloh1181:
	adrp	x8, _gCaptureProtectedActive@PAGE
	strb	wzr, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh1182:
	adrp	x8, _gCaptureProbeDone@PAGE
	strb	wzr, [x8, _gCaptureProbeDone@PAGEOFF]
Lloh1183:
	adrp	x8, _gCaptureProbeSummary@PAGE
	ldr	x0, [x8, _gCaptureProbeSummary@PAGEOFF]
	str	xzr, [x8, _gCaptureProbeSummary@PAGEOFF]
	bl	_objc_release
Lloh1184:
	adrp	x8, _gCaptureMethod@PAGE
	strb	wzr, [x8, _gCaptureMethod@PAGEOFF]
Lloh1185:
	adrp	x8, _gCaptureMethodHint@PAGE
	ldr	x0, [x8, _gCaptureMethodHint@PAGEOFF]
	str	xzr, [x8, _gCaptureMethodHint@PAGEOFF]
	bl	_objc_release
Lloh1186:
	adrp	x8, _gCaptureFieldFirstResponder@PAGE
	strb	wzr, [x8, _gCaptureFieldFirstResponder@PAGEOFF]
Lloh1187:
	adrp	x8, _gCaptureFieldAlpha@PAGE
	str	wzr, [x8, _gCaptureFieldAlpha@PAGEOFF]
Lloh1188:
	adrp	x8, _gCaptureFieldMode@PAGE
	strb	wzr, [x8, _gCaptureFieldMode@PAGEOFF]
Lloh1189:
	adrp	x8, _gCaptureFieldInfo@PAGE
	strb	wzr, [x8, _gCaptureFieldInfo@PAGEOFF]
Lloh1190:
	adrp	x8, _gCaptureHierarchy@PAGE
	strb	wzr, [x8, _gCaptureHierarchy@PAGEOFF]
Lloh1191:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh1192:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
Lloh1193:
	adrp	x8, _gLastCapturePoll@PAGE
	str	xzr, [x8, _gLastCapturePoll@PAGEOFF]
Lloh1194:
	adrp	x8, _gCustomHTML@PAGE
	ldr	x0, [x8, _gCustomHTML@PAGEOFF]
	str	xzr, [x8, _gCustomHTML@PAGEOFF]
	bl	_objc_release
Lloh1195:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh1196:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh1197:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh1198:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh1199:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh1200:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh1201:
	adrp	x8, _gPrefFpsPreferred@PAGE
	str	wzr, [x8, _gPrefFpsPreferred@PAGEOFF]
Lloh1202:
	adrp	x8, _gPrefFpsMax@PAGE
	str	wzr, [x8, _gPrefFpsMax@PAGEOFF]
Lloh1203:
	adrp	x8, _gPrefFpsMin@PAGE
	str	wzr, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1204:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
Lloh1205:
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
Lloh1206:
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
	tbz	x16, #62, Ltmp1729
	brk	#0xc471
Ltmp1729:
	b	_objc_release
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
	.loh AdrpAdrp	Lloh1193, Lloh1194
	.loh AdrpAdrp	Lloh1192, Lloh1193
	.loh AdrpAdrp	Lloh1191, Lloh1192
	.loh AdrpAdrp	Lloh1190, Lloh1191
	.loh AdrpAdrp	Lloh1189, Lloh1190
	.loh AdrpAdrp	Lloh1188, Lloh1189
	.loh AdrpAdrp	Lloh1187, Lloh1188
	.loh AdrpAdrp	Lloh1186, Lloh1187
	.loh AdrpAdrp	Lloh1184, Lloh1185
	.loh AdrpAdrp	Lloh1182, Lloh1183
	.loh AdrpAdrp	Lloh1181, Lloh1182
	.loh AdrpAdd	Lloh1179, Lloh1180
	.loh AdrpAdd	Lloh1177, Lloh1178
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
Lloh1207:
	adrp	x0, _gExecLock@PAGE
Lloh1208:
	add	x0, x0, _gExecLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x8, _gNativeReady@PAGE
	strb	wzr, [x8, _gNativeReady@PAGEOFF]
	bl	_sc_capture_protection_undo
	adrp	x19, _gFallbackTimer@PAGE
	ldr	x0, [x19, _gFallbackTimer@PAGEOFF]
	cbz	x0, LBB23_2
; %bb.1:
	bl	_dispatch_source_cancel
	ldr	x0, [x19, _gFallbackTimer@PAGEOFF]
	str	xzr, [x19, _gFallbackTimer@PAGEOFF]
	bl	_objc_release
LBB23_2:
	adrp	x19, _gDisplayLink@PAGE
	ldr	x0, [x19, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB23_6
; %bb.3:
Lloh1209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh1210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp931:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp932:
; %bb.4:
	ldr	x0, [x19, _gDisplayLink@PAGEOFF]
Lloh1211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1150@PAGE
Lloh1212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1150@PAGEOFF]
Ltmp933:
	bl	_objc_msgSend
Ltmp934:
LBB23_5:
	ldr	x0, [x19, _gDisplayLink@PAGEOFF]
	str	xzr, [x19, _gDisplayLink@PAGEOFF]
	bl	_objc_release
LBB23_6:
	adrp	x22, _gDisplayLinkValid@PAGE
	strb	wzr, [x22, _gDisplayLinkValid@PAGEOFF]
	adrp	x23, _gDisplayLinkPaused@PAGE
	strb	wzr, [x23, _gDisplayLinkPaused@PAGEOFF]
	adrp	x21, _gUseTimerDriver@PAGE
	strb	wzr, [x21, _gUseTimerDriver@PAGEOFF]
	adrp	x20, _gCaptureObserverRegistered@PAGE
	ldrb	w8, [x20, _gCaptureObserverRegistered@PAGEOFF]
	adrp	x24, _gRoot@PAGE
	ldr	x9, [x24, _gRoot@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.eq	LBB23_10
; %bb.7:
Lloh1213:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1121@PAGE
Lloh1214:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1121@PAGEOFF]
Lloh1215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1123@PAGE
Lloh1216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1123@PAGEOFF]
Ltmp936:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp937:
; %bb.8:
	mov	x19, x0
	ldr	x2, [x24, _gRoot@PAGEOFF]
Lloh1217:
	adrp	x8, _UIScreenCapturedDidChangeNotification@GOTPAGE
Lloh1218:
	ldr	x8, [x8, _UIScreenCapturedDidChangeNotification@GOTPAGEOFF]
Lloh1219:
	ldr	x3, [x8]
Lloh1220:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1184@PAGE
Lloh1221:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1184@PAGEOFF]
Ltmp938:
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp939:
; %bb.9:
	mov	x0, x19
	bl	_objc_release
LBB23_10:
	strb	wzr, [x20, _gCaptureObserverRegistered@PAGEOFF]
Lloh1222:
	adrp	x8, _gScreenRemote@PAGE
	str	xzr, [x8, _gScreenRemote@PAGEOFF]
Lloh1223:
	adrp	x8, _gCaptured@PAGE
	strb	wzr, [x8, _gCaptured@PAGEOFF]
Lloh1224:
	adrp	x8, _gHiddenForRecording@PAGE
	strb	wzr, [x8, _gHiddenForRecording@PAGEOFF]
	adrp	x24, _gLayerRemote@PAGE
	ldr	x0, [x24, _gLayerRemote@PAGEOFF]
	cbz	x0, LBB23_12
; %bb.11:
Ltmp941:
	str	xzr, [sp]
Lloh1225:
	adrp	x1, l_.str.511@PAGE
Lloh1226:
	add	x1, x1, l_.str.511@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp942:
LBB23_12:
	mov	x25, #0                         ; =0x0
Lloh1227:
	adrp	x26, _gSlotImage@PAGE
Lloh1228:
	add	x26, x26, _gSlotImage@PAGEOFF
Lloh1229:
	adrp	x27, _gSlotProvider@PAGE
Lloh1230:
	add	x27, x27, _gSlotProvider@PAGEOFF
Lloh1231:
	adrp	x19, l_.str.1185@PAGE
Lloh1232:
	add	x19, x19, l_.str.1185@PAGEOFF
Lloh1233:
	adrp	x20, l_.str.849@PAGE
Lloh1234:
	add	x20, x20, l_.str.849@PAGEOFF
LBB23_13:                               ; =>This Inner Loop Header: Depth=1
	add	x8, x26, x25
	ldr	x8, [x8]
	cbz	x8, LBB23_16
; %bb.14:                               ;   in Loop: Header=BB23_13 Depth=1
Ltmp944:
	str	x8, [sp]
	mov	x0, x20
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp945:
LBB23_15:                               ;   in Loop: Header=BB23_13 Depth=1
	add	x8, x26, x25
	str	xzr, [x8]
LBB23_16:                               ;   in Loop: Header=BB23_13 Depth=1
	add	x8, x27, x25
	ldr	x8, [x8]
	cbz	x8, LBB23_19
; %bb.17:                               ;   in Loop: Header=BB23_13 Depth=1
Ltmp947:
	str	x8, [sp]
	mov	x0, x19
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp948:
LBB23_18:                               ;   in Loop: Header=BB23_13 Depth=1
	add	x8, x27, x25
	str	xzr, [x8]
LBB23_19:                               ;   in Loop: Header=BB23_13 Depth=1
	add	x25, x25, #8
	cmp	x25, #24
	b.ne	LBB23_13
	b	LBB23_24
LBB23_20:                               ;   in Loop: Header=BB23_13 Depth=1
Ltmp949:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.21:                               ;   in Loop: Header=BB23_13 Depth=1
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_18
LBB23_22:                               ;   in Loop: Header=BB23_13 Depth=1
Ltmp946:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.23:                               ;   in Loop: Header=BB23_13 Depth=1
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_15
LBB23_24:
Lloh1235:
	adrp	x8, _gSlotHasImages@PAGE
	strb	wzr, [x8, _gSlotHasImages@PAGEOFF]
	strb	wzr, [x22, _gDisplayLinkValid@PAGEOFF]
	strb	wzr, [x23, _gDisplayLinkPaused@PAGEOFF]
Lloh1236:
	adrp	x8, _gDriverReason@PAGE
	strb	wzr, [x8, _gDriverReason@PAGEOFF]
	bl	_sc_text_cache_clear
	adrp	x19, _gLayer@PAGE
	ldr	x0, [x19, _gLayer@PAGEOFF]
	cbz	x0, LBB23_27
; %bb.25:
Lloh1237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1187@PAGE
Lloh1238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1187@PAGEOFF]
Ltmp950:
	bl	_objc_msgSend
Ltmp951:
; %bb.26:
	ldr	x0, [x19, _gLayer@PAGEOFF]
	str	xzr, [x19, _gLayer@PAGEOFF]
	bl	_objc_release
LBB23_27:
	mov	x19, #0                         ; =0x0
	str	xzr, [x24, _gLayerRemote@PAGEOFF]
Lloh1239:
	adrp	x20, _gSlotCtx@PAGE
Lloh1240:
	add	x20, x20, _gSlotCtx@PAGEOFF
LBB23_28:                               ; =>This Inner Loop Header: Depth=1
	add	x22, x20, x19
	ldr	x0, [x22]
	cbz	x0, LBB23_30
; %bb.29:                               ;   in Loop: Header=BB23_28 Depth=1
	bl	_CGContextRelease
	str	xzr, [x22]
LBB23_30:                               ;   in Loop: Header=BB23_28 Depth=1
	add	x19, x19, #8
	cmp	x19, #24
	b.ne	LBB23_28
; %bb.31:
	adrp	x19, _gLocalColorSpace@PAGE
	ldr	x0, [x19, _gLocalColorSpace@PAGEOFF]
	cbz	x0, LBB23_33
; %bb.32:
	bl	_CGColorSpaceRelease
	str	xzr, [x19, _gLocalColorSpace@PAGEOFF]
LBB23_33:
	adrp	x20, _gShmRemoteBase@PAGE
	ldr	x8, [x20, _gShmRemoteBase@PAGEOFF]
	adrp	x19, _gShmTotal@PAGE
	cbz	x8, LBB23_35
; %bb.34:
	ldr	x9, [x19, _gShmTotal@PAGEOFF]
Ltmp953:
	stp	x8, x9, [sp]
Lloh1241:
	adrp	x0, l_.str.1188@PAGE
Lloh1242:
	add	x0, x0, l_.str.1188@PAGEOFF
	mov	w1, #2                          ; =0x2
	bl	_rl_c
Ltmp954:
LBB23_35:
	adrp	x22, _gShmRemoteFD@PAGE
	ldr	w8, [x22, _gShmRemoteFD@PAGEOFF]
	tbnz	w8, #31, LBB23_37
; %bb.36:
Ltmp956:
	str	x8, [sp]
Lloh1243:
	adrp	x0, l_.str.1189@PAGE
Lloh1244:
	add	x0, x0, l_.str.1189@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp957:
LBB23_37:
	adrp	x23, _gShmColorSpace@PAGE
	ldr	x8, [x23, _gShmColorSpace@PAGEOFF]
	cbz	x8, LBB23_39
; %bb.38:
Ltmp959:
	str	x8, [sp]
Lloh1245:
	adrp	x0, l_.str.1190@PAGE
Lloh1246:
	add	x0, x0, l_.str.1190@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp960:
LBB23_39:
	str	xzr, [x20, _gShmRemoteBase@PAGEOFF]
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x22, _gShmRemoteFD@PAGEOFF]
	str	xzr, [x23, _gShmColorSpace@PAGEOFF]
	adrp	x20, _gShmLocal@PAGE
	ldr	x0, [x20, _gShmLocal@PAGEOFF]
	cmn	x0, #1
	b.eq	LBB23_41
; %bb.40:
	ldr	x1, [x19, _gShmTotal@PAGEOFF]
	bl	_munmap
	mov	x8, #-1                         ; =0xffffffffffffffff
	str	x8, [x20, _gShmLocal@PAGEOFF]
LBB23_41:
	adrp	x19, _gShmFD@PAGE
	ldr	w0, [x19, _gShmFD@PAGEOFF]
	tbnz	w0, #31, LBB23_43
; %bb.42:
	bl	_close
	mov	w8, #-1                         ; =0xffffffff
	str	w8, [x19, _gShmFD@PAGEOFF]
LBB23_43:
	adrp	x8, _gShmPath@PAGE
	ldrb	w8, [x8, _gShmPath@PAGEOFF]
	cbz	w8, LBB23_45
; %bb.44:
Lloh1247:
	adrp	x19, _gShmPath@PAGE
Lloh1248:
	add	x19, x19, _gShmPath@PAGEOFF
	mov	x0, x19
	bl	_unlink
	strb	wzr, [x19]
LBB23_45:
Lloh1249:
	adrp	x19, _gRenderLock@PAGE
Lloh1250:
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
Lloh1251:
	adrp	x8, _gNeedsDraw@PAGE
	strb	wzr, [x8, _gNeedsDraw@PAGEOFF]
Lloh1252:
	adrp	x8, _gOpsCount@PAGE
	str	wzr, [x8, _gOpsCount@PAGEOFF]
Lloh1253:
	adrp	x8, _gRenderRot@PAGE
	str	wzr, [x8, _gRenderRot@PAGEOFF]
Lloh1254:
	adrp	x8, _gTargetFps@PAGE
	str	xzr, [x8, _gTargetFps@PAGEOFF]
Lloh1255:
	adrp	x8, _gDrawFps@PAGE
	str	xzr, [x8, _gDrawFps@PAGEOFF]
Lloh1256:
	adrp	x8, _gFps@PAGE
	str	xzr, [x8, _gFps@PAGEOFF]
Lloh1257:
	adrp	x8, _gDrawMs@PAGE
	str	xzr, [x8, _gDrawMs@PAGEOFF]
Lloh1258:
	adrp	x8, _gTitleLast@PAGE
	ldr	x0, [x8, _gTitleLast@PAGEOFF]
	str	xzr, [x8, _gTitleLast@PAGEOFF]
	bl	_objc_release
Lloh1259:
	adrp	x8, _gTitleSeen@PAGE
	strb	wzr, [x8, _gTitleSeen@PAGEOFF]
Lloh1260:
	adrp	x8, _gTitleReady@PAGE
	strb	wzr, [x8, _gTitleReady@PAGEOFF]
	mov	x0, x19
	bl	_pthread_mutex_unlock
	strb	wzr, [x21, _gUseTimerDriver@PAGEOFF]
Lloh1261:
	adrp	x8, _gLastTickTime@PAGE
	str	xzr, [x8, _gLastTickTime@PAGEOFF]
Lloh1262:
	adrp	x8, _gTickAcc@PAGE
	str	xzr, [x8, _gTickAcc@PAGEOFF]
Lloh1263:
	adrp	x8, _gTickCnt@PAGE
	str	wzr, [x8, _gTickCnt@PAGEOFF]
Lloh1264:
	adrp	x8, _gFpsWindowDraws@PAGE
	str	wzr, [x8, _gFpsWindowDraws@PAGEOFF]
Lloh1265:
	adrp	x8, _gTotalTicks@PAGE
	str	wzr, [x8, _gTotalTicks@PAGEOFF]
Lloh1266:
	adrp	x8, _gLastDrawTime@PAGE
	str	xzr, [x8, _gLastDrawTime@PAGEOFF]
Lloh1267:
	adrp	x0, _gExecLock@PAGE
Lloh1268:
	add	x0, x0, _gExecLock@PAGEOFF
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1730
	brk	#0xc471
Ltmp1730:
	b	_pthread_mutex_unlock
LBB23_46:
Ltmp961:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.47:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_39
LBB23_48:
Ltmp958:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.49:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_37
LBB23_50:
Ltmp955:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.51:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_35
LBB23_52:
Ltmp952:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.53:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_27
LBB23_54:
Ltmp943:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.55:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_12
LBB23_56:
Ltmp940:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.57:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_10
LBB23_58:
Ltmp935:
	cmp	w1, #1
	b.ne	LBB23_60
; %bb.59:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB23_5
LBB23_60:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1207, Lloh1208
	.loh AdrpLdr	Lloh1209, Lloh1210
	.loh AdrpLdr	Lloh1211, Lloh1212
	.loh AdrpLdr	Lloh1215, Lloh1216
	.loh AdrpAdrp	Lloh1213, Lloh1215
	.loh AdrpLdr	Lloh1213, Lloh1214
	.loh AdrpLdr	Lloh1220, Lloh1221
	.loh AdrpLdrGotLdr	Lloh1217, Lloh1218, Lloh1219
	.loh AdrpAdrp	Lloh1223, Lloh1224
	.loh AdrpAdrp	Lloh1222, Lloh1223
	.loh AdrpAdd	Lloh1225, Lloh1226
	.loh AdrpAdd	Lloh1233, Lloh1234
	.loh AdrpAdd	Lloh1231, Lloh1232
	.loh AdrpAdd	Lloh1229, Lloh1230
	.loh AdrpAdd	Lloh1227, Lloh1228
	.loh AdrpAdrp	Lloh1235, Lloh1236
	.loh AdrpLdr	Lloh1237, Lloh1238
	.loh AdrpAdd	Lloh1239, Lloh1240
	.loh AdrpAdd	Lloh1241, Lloh1242
	.loh AdrpAdd	Lloh1243, Lloh1244
	.loh AdrpAdd	Lloh1245, Lloh1246
	.loh AdrpAdd	Lloh1247, Lloh1248
	.loh AdrpAdd	Lloh1267, Lloh1268
	.loh AdrpAdrp	Lloh1265, Lloh1266
	.loh AdrpAdrp	Lloh1264, Lloh1265
	.loh AdrpAdrp	Lloh1263, Lloh1264
	.loh AdrpAdrp	Lloh1262, Lloh1263
	.loh AdrpAdrp	Lloh1261, Lloh1262
	.loh AdrpAdrp	Lloh1259, Lloh1260
	.loh AdrpAdrp	Lloh1257, Lloh1258
	.loh AdrpAdrp	Lloh1256, Lloh1257
	.loh AdrpAdrp	Lloh1255, Lloh1256
	.loh AdrpAdrp	Lloh1254, Lloh1255
	.loh AdrpAdrp	Lloh1253, Lloh1254
	.loh AdrpAdrp	Lloh1252, Lloh1253
	.loh AdrpAdrp	Lloh1251, Lloh1252
	.loh AdrpAdd	Lloh1249, Lloh1250
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table23:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase6-Lttbaseref6
Lttbaseref6:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp931-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp931
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp931-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp934-Ltmp931                ;   Call between Ltmp931 and Ltmp934
	.uleb128 Ltmp935-Lfunc_begin6           ;     jumps to Ltmp935
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp934-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp936-Ltmp934                ;   Call between Ltmp934 and Ltmp936
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp936-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp939-Ltmp936                ;   Call between Ltmp936 and Ltmp939
	.uleb128 Ltmp940-Lfunc_begin6           ;     jumps to Ltmp940
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp939-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp941-Ltmp939                ;   Call between Ltmp939 and Ltmp941
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp941-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp942-Ltmp941                ;   Call between Ltmp941 and Ltmp942
	.uleb128 Ltmp943-Lfunc_begin6           ;     jumps to Ltmp943
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp944-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp945-Ltmp944                ;   Call between Ltmp944 and Ltmp945
	.uleb128 Ltmp946-Lfunc_begin6           ;     jumps to Ltmp946
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp947-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp948-Ltmp947                ;   Call between Ltmp947 and Ltmp948
	.uleb128 Ltmp949-Lfunc_begin6           ;     jumps to Ltmp949
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp948-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp950-Ltmp948                ;   Call between Ltmp948 and Ltmp950
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp950-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp951-Ltmp950                ;   Call between Ltmp950 and Ltmp951
	.uleb128 Ltmp952-Lfunc_begin6           ;     jumps to Ltmp952
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp951-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp953-Ltmp951                ;   Call between Ltmp951 and Ltmp953
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp953-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp954-Ltmp953                ;   Call between Ltmp953 and Ltmp954
	.uleb128 Ltmp955-Lfunc_begin6           ;     jumps to Ltmp955
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp956-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Ltmp957-Ltmp956                ;   Call between Ltmp956 and Ltmp957
	.uleb128 Ltmp958-Lfunc_begin6           ;     jumps to Ltmp958
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp959-Lfunc_begin6           ; >> Call Site 14 <<
	.uleb128 Ltmp960-Ltmp959                ;   Call between Ltmp959 and Ltmp960
	.uleb128 Ltmp961-Lfunc_begin6           ;     jumps to Ltmp961
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp960-Lfunc_begin6           ; >> Call Site 15 <<
	.uleb128 Lfunc_end6-Ltmp960             ;   Call between Ltmp960 and Lfunc_end6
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
Ltmp1731:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1731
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
lCPI25_0:
	.quad	0x408f400000000000              ; double 1000
lCPI25_1:
	.quad	0x40ed4c0000000000              ; double 6.0E+4
lCPI25_2:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
lCPI25_3:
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
	cbz	x20, LBB25_4
; %bb.1:
	str	xzr, [x20]
	ldrb	w9, [x9, _gShown@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB25_3
; %bb.2:
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbnz	w8, #0, LBB25_6
LBB25_3:
	mov	w23, #0                         ; =0x0
Lloh1269:
	adrp	x8, l__unnamed_cfstring_.76@PAGE
Lloh1270:
	add	x8, x8, l__unnamed_cfstring_.76@PAGEOFF
	b	LBB25_13
LBB25_4:
	mov	w23, #0                         ; =0x0
	ldrb	w9, [x9, _gShown@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB25_38
; %bb.5:
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB25_38
LBB25_6:
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB25_11
; %bb.7:
Lloh1271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1272:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cbz	x0, LBB25_11
; %bb.8:
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	cmp	x0, #16, lsl #12                ; =65536
	b.ls	LBB25_15
; %bb.9:
Lloh1273:
	adrp	x8, _gDropped@PAGE
	ldr	x9, [x8, _gDropped@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gDropped@PAGEOFF]
Lloh1274:
	adrp	x8, _gLastDropReason@PAGE
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
Lloh1275:
	adrp	x9, l__unnamed_cfstring_.82@PAGE
Lloh1276:
	add	x9, x9, l__unnamed_cfstring_.82@PAGEOFF
	str	x9, [x8, _gLastDropReason@PAGEOFF]
	bl	_objc_release
	cbz	x20, LBB25_14
; %bb.10:
	ldr	x21, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
Lloh1277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh1278:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	mov	w8, #65536                      ; =0x10000
	stp	x0, x8, [sp]
Lloh1279:
	adrp	x2, l__unnamed_cfstring_.85@PAGE
Lloh1280:
	add	x2, x2, l__unnamed_cfstring_.85@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB25_38
LBB25_11:
	cbz	x20, LBB25_14
; %bb.12:
	mov	w23, #0                         ; =0x0
Lloh1281:
	adrp	x8, l__unnamed_cfstring_.79@PAGE
Lloh1282:
	add	x8, x8, l__unnamed_cfstring_.79@PAGEOFF
LBB25_13:
	str	x8, [x20]
	b	LBB25_38
LBB25_14:
	mov	w23, #0                         ; =0x0
	b	LBB25_38
LBB25_15:
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
Lloh1283:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh1284:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp962:
	mov	x0, x19
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp963:
; %bb.16:
	mov	x24, x0
	cbz	x0, LBB25_19
; %bb.17:
Lloh1285:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
Lloh1286:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	str	xzr, [sp, #24]
Lloh1287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh1288:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp964:
	add	x4, sp, #24
	mov	x2, x24
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp965:
; %bb.18:
	mov	x21, x0
	ldr	x22, [sp, #24]
	mov	x0, x22
	bl	_objc_retain
	b	LBB25_20
LBB25_19:
	mov	x21, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
LBB25_20:
	mov	x0, x24
	bl	_objc_release
LBB25_21:
Lloh1289:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh1290:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB25_28
; %bb.22:
	mov	x0, x21
	bl	_objc_retain
Lloh1291:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh1292:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh1293:
	adrp	x2, l__unnamed_cfstring_.104@PAGE
Lloh1294:
	add	x2, x2, l__unnamed_cfstring_.104@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGE
	cbz	x0, LBB25_24
; %bb.23:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB25_32
LBB25_24:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB25_30
; %bb.25:
Lloh1295:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh1296:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
	cmp	x0, #1, lsl #12                 ; =4096
	b.ls	LBB25_30
; %bb.26:
	cbz	x20, LBB25_34
; %bb.27:
	ldr	x23, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
Lloh1297:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh1298:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	mov	w8, #4096                       ; =0x1000
	stp	x0, x8, [sp]
Lloh1299:
	adrp	x2, l__unnamed_cfstring_.115@PAGE
Lloh1300:
	add	x2, x2, l__unnamed_cfstring_.115@PAGEOFF
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB25_35
LBB25_28:
	cbz	x20, LBB25_31
; %bb.29:
	ldr	x23, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1301:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.98@PAGE
Lloh1302:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.98@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh1303:
	adrp	x8, l__unnamed_cfstring_.101@PAGE
Lloh1304:
	add	x8, x8, l__unnamed_cfstring_.101@PAGEOFF
	cmp	x0, #0
	csel	x8, x8, x0, eq
Lloh1305:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh1306:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	str	x8, [sp]
Lloh1307:
	adrp	x2, l__unnamed_cfstring_.96@PAGE
Lloh1308:
	add	x2, x2, l__unnamed_cfstring_.96@PAGEOFF
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	mov	w23, #0                         ; =0x0
	str	x0, [x20]
	b	LBB25_36
LBB25_30:
	bl	_CACurrentMediaTime
	fsub	d0, d0, d8
Lloh1309:
	adrp	x8, lCPI25_0@PAGE
Lloh1310:
	ldr	d1, [x8, lCPI25_0@PAGEOFF]
	fmul	d0, d0, d1
Lloh1311:
	adrp	x8, lCPI25_1@PAGE
Lloh1312:
	ldr	d1, [x8, lCPI25_1@PAGEOFF]
	fcmp	d0, d1
	movi.2d	v1, #0000000000000000
	fccmp	d0, d1, #8, le
	fcsel	d8, d1, d0, lt
Lloh1313:
	adrp	x20, _gRenderLock@PAGE
Lloh1314:
	add	x20, x20, _gRenderLock@PAGEOFF
	mov	x0, x20
	bl	_pthread_mutex_lock
	mov	x0, x21
	bl	_objc_retain
	adrp	x8, _gPendingScene@PAGE
	ldr	x0, [x8, _gPendingScene@PAGEOFF]
	str	x21, [x8, _gPendingScene@PAGEOFF]
	bl	_objc_release
Lloh1315:
	adrp	x8, _gPendingGen@PAGE
	ldr	w9, [x8, _gPendingGen@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _gPendingGen@PAGEOFF]
Lloh1316:
	adrp	x8, _gPushes@PAGE
	ldr	x9, [x8, _gPushes@PAGEOFF]
	add	x9, x9, #1
	str	x9, [x8, _gPushes@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
Lloh1317:
	adrp	x8, _gLastBytes@PAGE
	str	x0, [x8, _gLastBytes@PAGEOFF]
Lloh1318:
	adrp	x8, _gLastSendMs@PAGE
	str	d8, [x8, _gLastSendMs@PAGEOFF]
	bl	_CACurrentMediaTime
Lloh1319:
	adrp	x8, _gLastSendAt@PAGE
	str	d0, [x8, _gLastSendAt@PAGEOFF]
Lloh1320:
	adrp	x8, _gSendEwmaMs@PAGE
	ldr	d0, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1321:
	adrp	x9, lCPI25_2@PAGE
Lloh1322:
	ldr	d1, [x9, lCPI25_2@PAGEOFF]
	fmul	d1, d8, d1
Lloh1323:
	adrp	x9, lCPI25_3@PAGE
Lloh1324:
	ldr	d2, [x9, lCPI25_3@PAGEOFF]
	fmadd	d1, d0, d2, d1
	fcmp	d0, #0.0
	fcsel	d0, d1, d8, gt
	str	d0, [x8, _gSendEwmaMs@PAGEOFF]
	mov	x0, x20
	bl	_pthread_mutex_unlock
	mov	w23, #1                         ; =0x1
	b	LBB25_35
LBB25_31:
	mov	w23, #0                         ; =0x0
	b	LBB25_37
LBB25_32:
	cbz	x20, LBB25_34
; %bb.33:
	mov	w23, #0                         ; =0x0
Lloh1325:
	adrp	x8, l__unnamed_cfstring_.110@PAGE
Lloh1326:
	add	x8, x8, l__unnamed_cfstring_.110@PAGEOFF
	str	x8, [x20]
	b	LBB25_35
LBB25_34:
	mov	w23, #0                         ; =0x0
LBB25_35:
	mov	x0, x24
	bl	_objc_release
	mov	x24, x21
LBB25_36:
	mov	x0, x24
	bl	_objc_release
LBB25_37:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB25_38:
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
LBB25_39:
Ltmp966:
	cmp	w1, #1
	b.ne	LBB25_41
; %bb.40:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	mov	x22, #0                         ; =0x0
	b	LBB25_21
LBB25_41:
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh1269, Lloh1270
	.loh AdrpLdr	Lloh1271, Lloh1272
	.loh AdrpAdd	Lloh1275, Lloh1276
	.loh AdrpAdrp	Lloh1273, Lloh1274
	.loh AdrpAdd	Lloh1279, Lloh1280
	.loh AdrpLdr	Lloh1277, Lloh1278
	.loh AdrpAdd	Lloh1281, Lloh1282
	.loh AdrpLdr	Lloh1283, Lloh1284
	.loh AdrpLdr	Lloh1287, Lloh1288
	.loh AdrpAdrp	Lloh1285, Lloh1287
	.loh AdrpLdr	Lloh1285, Lloh1286
	.loh AdrpLdr	Lloh1289, Lloh1290
	.loh AdrpAdd	Lloh1293, Lloh1294
	.loh AdrpLdr	Lloh1291, Lloh1292
	.loh AdrpLdr	Lloh1295, Lloh1296
	.loh AdrpAdd	Lloh1299, Lloh1300
	.loh AdrpLdr	Lloh1297, Lloh1298
	.loh AdrpAdd	Lloh1307, Lloh1308
	.loh AdrpLdr	Lloh1305, Lloh1306
	.loh AdrpAdd	Lloh1303, Lloh1304
	.loh AdrpLdr	Lloh1301, Lloh1302
	.loh AdrpLdr	Lloh1323, Lloh1324
	.loh AdrpAdrp	Lloh1321, Lloh1323
	.loh AdrpLdr	Lloh1321, Lloh1322
	.loh AdrpAdrp	Lloh1319, Lloh1320
	.loh AdrpAdrp	Lloh1317, Lloh1318
	.loh AdrpAdrp	Lloh1315, Lloh1316
	.loh AdrpAdd	Lloh1313, Lloh1314
	.loh AdrpLdr	Lloh1311, Lloh1312
	.loh AdrpAdrp	Lloh1309, Lloh1311
	.loh AdrpLdr	Lloh1309, Lloh1310
	.loh AdrpAdd	Lloh1325, Lloh1326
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
	.uleb128 Ltmp962-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp962
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp962-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp965-Ltmp962                ;   Call between Ltmp962 and Ltmp965
	.uleb128 Ltmp966-Lfunc_begin7           ;     jumps to Ltmp966
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp965-Lfunc_begin7           ; >> Call Site 3 <<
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
Ltmp1732:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1732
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
	cbz	x21, LBB26_2
; %bb.1:
	str	xzr, [x21]
LBB26_2:
Lloh1327:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1328:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbnz	w0, #0, LBB26_4
; %bb.3:
	mov	x0, x19
	bl	_objc_release
	mov	x19, #0                         ; =0x0
LBB26_4:
Lloh1329:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1330:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x20, x0
	cmp	x0, #128, lsl #12               ; =524288
	b.hi	LBB26_10
; %bb.5:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB26_7
; %bb.6:
Lloh1331:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1332:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB26_7:
	adrp	x21, _gCustomHTML@PAGE
	ldr	x8, [x21, _gCustomHTML@PAGEOFF]
	str	x0, [x21, _gCustomHTML@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _gCustomHTML@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	cbz	x0, LBB26_12
; %bb.8:
	adrp	x8, _script_canvas_load_html.logged@PAGE
	ldrb	w9, [x8, _script_canvas_load_html.logged@PAGEOFF]
	tbnz	w9, #0, LBB26_12
; %bb.9:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _script_canvas_load_html.logged@PAGEOFF]
Lloh1333:
	adrp	x0, l__unnamed_cfstring_.121@PAGE
Lloh1334:
	add	x0, x0, l__unnamed_cfstring_.121@PAGEOFF
	bl	_rl_log
	b	LBB26_12
LBB26_10:
	cbz	x21, LBB26_12
; %bb.11:
Lloh1335:
	adrp	x8, l__unnamed_cfstring_.118@PAGE
Lloh1336:
	add	x8, x8, l__unnamed_cfstring_.118@PAGEOFF
	str	x8, [x21]
LBB26_12:
	cmp	x20, #128, lsl #12              ; =524288
	cset	w20, ls
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh1327, Lloh1328
	.loh AdrpLdr	Lloh1329, Lloh1330
	.loh AdrpLdr	Lloh1331, Lloh1332
	.loh AdrpAdd	Lloh1333, Lloh1334
	.loh AdrpAdd	Lloh1335, Lloh1336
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
	cbz	x20, LBB27_5
; %bb.1:
	str	xzr, [x20]
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB27_3
; %bb.2:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbnz	w8, #0, LBB27_7
LBB27_3:
	mov	w21, #0                         ; =0x0
Lloh1337:
	adrp	x8, l__unnamed_cfstring_.76@PAGE
Lloh1338:
	add	x8, x8, l__unnamed_cfstring_.76@PAGEOFF
LBB27_4:
	str	x8, [x20]
	b	LBB27_15
LBB27_5:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB27_15
; %bb.6:
	adrp	x8, _gNativeReady@PAGE
	ldrb	w8, [x8, _gNativeReady@PAGEOFF]
	tbz	w8, #0, LBB27_15
LBB27_7:
Lloh1339:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1340:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB27_14
; %bb.8:
Lloh1341:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1342:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB27_14
; %bb.9:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #128, lsl #12               ; =524288
	b.ls	LBB27_12
; %bb.10:
	mov	w21, #0                         ; =0x0
	cbz	x20, LBB27_15
; %bb.11:
Lloh1343:
	adrp	x8, l__unnamed_cfstring_.124@PAGE
Lloh1344:
	add	x8, x8, l__unnamed_cfstring_.124@PAGEOFF
	b	LBB27_4
LBB27_12:
	adrp	x8, _gEvalIgnores@PAGE
	ldr	w9, [x8, _gEvalIgnores@PAGEOFF]
	add	w10, w9, #1
	str	w10, [x8, _gEvalIgnores@PAGEOFF]
	cbnz	w9, LBB27_14
; %bb.13:
Lloh1345:
	adrp	x0, l__unnamed_cfstring_.127@PAGE
Lloh1346:
	add	x0, x0, l__unnamed_cfstring_.127@PAGEOFF
	bl	_rl_log
LBB27_14:
	mov	w21, #1                         ; =0x1
LBB27_15:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh1337, Lloh1338
	.loh AdrpLdr	Lloh1339, Lloh1340
	.loh AdrpLdr	Lloh1341, Lloh1342
	.loh AdrpAdd	Lloh1343, Lloh1344
	.loh AdrpAdd	Lloh1345, Lloh1346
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
	b.ne	LBB28_5
; %bb.1:
	bl	_sc_check_driver_health
Lloh1347:
	adrp	x0, _gRenderLock@PAGE
Lloh1348:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
	bl	_sc_build_title_locked
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x20, _gTitleLast@PAGE
	ldr	x0, [x20, _gTitleLast@PAGEOFF]
	cbz	x0, LBB28_3
; %bb.2:
Lloh1349:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh1350:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	tbnz	w0, #0, LBB28_4
LBB28_3:
Lloh1351:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1352:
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
LBB28_4:
Lloh1353:
	adrp	x0, _gRenderLock@PAGE
Lloh1354:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
	b	LBB28_6
LBB28_5:
Lloh1355:
	adrp	x19, l__unnamed_cfstring_.60@PAGE
Lloh1356:
	add	x19, x19, l__unnamed_cfstring_.60@PAGEOFF
LBB28_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1733
	brk	#0xc471
Ltmp1733:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh1347, Lloh1348
	.loh AdrpLdr	Lloh1349, Lloh1350
	.loh AdrpLdr	Lloh1351, Lloh1352
	.loh AdrpAdd	Lloh1353, Lloh1354
	.loh AdrpAdd	Lloh1355, Lloh1356
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_check_driver_health
lCPI29_0:
	.quad	0x3ff3333333333333              ; double 1.2
lCPI29_1:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_sc_check_driver_health:                ; @sc_check_driver_health
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	adrp	x9, _gNativeReady@PAGE
	ldrb	w9, [x9, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	b.ne	LBB29_2
LBB29_1:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB29_2:
	bl	_CACurrentMediaTime
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB29_6
; %bb.3:
	adrp	x8, _gLastDisplayLinkTry@PAGE
	ldr	d1, [x8, _gLastDisplayLinkTry@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #2.00000000
	fcmp	d1, d2
	b.lt	LBB29_1
; %bb.4:
	adrp	x9, _gLastRecoverAt@PAGE
	ldr	d1, [x9, _gLastRecoverAt@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #1.50000000
	fcmp	d1, d2
	b.lt	LBB29_1
; %bb.5:
	str	d0, [x8, _gLastDisplayLinkTry@PAGEOFF]
	str	d0, [x9, _gLastRecoverAt@PAGEOFF]
	bl	_sc_render_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh1357:
	adrp	x0, ___block_literal_global.1192@PAGE
Lloh1358:
	add	x0, x0, ___block_literal_global.1192@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1734
	brk	#0xc471
Ltmp1734:
	b	_objc_release
LBB29_6:
	mov	w8, #0                          ; =0x0
Lloh1359:
	adrp	x9, _gLastTickTime@PAGE
Lloh1360:
	ldr	d1, [x9, _gLastTickTime@PAGEOFF]
	fcmp	d1, #0.0
	cset	w9, gt
	fsub	d2, d0, d1
	fmov	d3, #1.50000000
	fcmp	d2, d3
	csel	w9, wzr, w9, le
Lloh1361:
	adrp	x10, _gTotalTicks@PAGE
Lloh1362:
	ldr	w10, [x10, _gTotalTicks@PAGEOFF]
	cbnz	w10, LBB29_9
; %bb.7:
Lloh1363:
	adrp	x10, _gSetupTime@PAGE
Lloh1364:
	ldr	d3, [x10, _gSetupTime@PAGEOFF]
	fcmp	d3, #0.0
	b.le	LBB29_9
; %bb.8:
	fsub	d3, d0, d3
Lloh1365:
	adrp	x8, lCPI29_0@PAGE
Lloh1366:
	ldr	d4, [x8, lCPI29_0@PAGEOFF]
	fcmp	d3, d4
	cset	w8, gt
LBB29_9:
Lloh1367:
	adrp	x10, _gDisplayLink@PAGE
Lloh1368:
	ldr	x10, [x10, _gDisplayLink@PAGEOFF]
	cmp	x10, #0
	cset	w11, eq
	orr	w9, w11, w9
	tbnz	w9, #0, LBB29_11
; %bb.10:
	cbz	w8, LBB29_1
LBB29_11:
	adrp	x8, _gLastRecoverAt@PAGE
	ldr	d3, [x8, _gLastRecoverAt@PAGEOFF]
	fsub	d3, d0, d3
	fmov	d4, #2.00000000
	fcmp	d3, d4
	b.lt	LBB29_1
; %bb.12:
	cmp	x10, #0
	cset	w20, eq
	str	d0, [x8, _gLastRecoverAt@PAGEOFF]
	fcmp	d1, #0.0
	fmov	d0, #-1.00000000
	fcsel	d8, d2, d0, gt
	bl	_sc_render_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh1369:
	adrp	x9, lCPI29_1@PAGE
Lloh1370:
	ldr	d0, [x9, lCPI29_1@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
Lloh1371:
	adrp	x9, "___block_descriptor_41_e5_v8?0l"@PAGE
Lloh1372:
	add	x9, x9, "___block_descriptor_41_e5_v8?0l"@PAGEOFF
	adrp	x16, ___sc_check_driver_health_block_invoke_2@PAGE
	add	x16, x16, ___sc_check_driver_health_block_invoke_2@PAGEOFF
	pacia	x16, x8
	stp	x16, x9, [sp, #16]
	strb	w20, [sp, #40]
	str	d8, [sp, #32]
	mov	x0, sp
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_dispatch_async
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	b	LBB29_1
	.loh AdrpAdd	Lloh1357, Lloh1358
	.loh AdrpLdr	Lloh1361, Lloh1362
	.loh AdrpLdr	Lloh1359, Lloh1360
	.loh AdrpLdr	Lloh1363, Lloh1364
	.loh AdrpLdr	Lloh1365, Lloh1366
	.loh AdrpLdr	Lloh1367, Lloh1368
	.loh AdrpAdd	Lloh1371, Lloh1372
	.loh AdrpAdrp	Lloh1369, Lloh1371
	.loh AdrpLdr	Lloh1369, Lloh1370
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
Lloh1373:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1374:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1375:
	adrp	x8, _gFps@PAGE
Lloh1376:
	ldr	d0, [x8, _gFps@PAGEOFF]
Lloh1377:
	adrp	x8, _gDrawFps@PAGE
Lloh1378:
	ldr	d1, [x8, _gDrawFps@PAGEOFF]
Lloh1379:
	adrp	x8, _gTargetFps@PAGE
Lloh1380:
	ldr	d2, [x8, _gTargetFps@PAGEOFF]
Lloh1381:
	adrp	x8, _gDrawMs@PAGE
Lloh1382:
	ldr	d3, [x8, _gDrawMs@PAGEOFF]
Lloh1383:
	adrp	x8, _gOpsCount@PAGE
Lloh1384:
	adrp	x9, _gRenderRot@PAGE
Lloh1385:
	adrp	x10, _gViewW@PAGE
Lloh1386:
	ldr	d4, [x10, _gViewW@PAGEOFF]
Lloh1387:
	adrp	x10, _gViewH@PAGE
Lloh1388:
	ldr	d5, [x10, _gViewH@PAGEOFF]
Lloh1389:
	adrp	x10, _gDpr@PAGE
Lloh1390:
	ldr	d6, [x10, _gDpr@PAGEOFF]
Lloh1391:
	adrp	x10, _gVH@PAGE
Lloh1392:
	ldr	d7, [x10, _gVH@PAGEOFF]
Lloh1393:
	adrp	x10, _gUseTimerDriver@PAGE
	ldrb	w10, [x10, _gUseTimerDriver@PAGEOFF]
Lloh1394:
	adrp	x11, l__unnamed_cfstring_.1220@PAGE
Lloh1395:
	add	x11, x11, l__unnamed_cfstring_.1220@PAGEOFF
Lloh1396:
	adrp	x12, l__unnamed_cfstring_.202@PAGE
Lloh1397:
	add	x12, x12, l__unnamed_cfstring_.202@PAGEOFF
	cmp	w10, #0
	csel	x10, x12, x11, ne
Lloh1398:
	adrp	x11, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh1399:
	ldr	x1, [x11, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Lloh1400:
	ldr	w8, [x8, _gOpsCount@PAGEOFF]
Lloh1401:
	ldr	w9, [x9, _gRenderRot@PAGEOFF]
	stp	xzr, xzr, [sp, #72]
	str	x10, [sp, #96]
	str	d7, [sp, #88]
	stp	d5, d6, [sp, #56]
	str	d4, [sp, #48]
	stp	x8, x9, [sp, #32]
Lloh1402:
	adrp	x2, l__unnamed_cfstring_.1217@PAGE
Lloh1403:
	add	x2, x2, l__unnamed_cfstring_.1217@PAGEOFF
	stp	d2, d3, [sp, #16]
	stp	d0, d1, [sp]
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
	.loh AdrpAdd	Lloh1402, Lloh1403
	.loh AdrpLdr	Lloh1398, Lloh1399
	.loh AdrpAdd	Lloh1396, Lloh1397
	.loh AdrpAdd	Lloh1394, Lloh1395
	.loh AdrpAdrp	Lloh1391, Lloh1393
	.loh AdrpLdr	Lloh1391, Lloh1392
	.loh AdrpAdrp	Lloh1389, Lloh1391
	.loh AdrpLdr	Lloh1389, Lloh1390
	.loh AdrpAdrp	Lloh1387, Lloh1389
	.loh AdrpLdr	Lloh1387, Lloh1388
	.loh AdrpAdrp	Lloh1385, Lloh1387
	.loh AdrpLdr	Lloh1385, Lloh1386
	.loh AdrpLdr	Lloh1384, Lloh1401
	.loh AdrpLdr	Lloh1383, Lloh1400
	.loh AdrpAdrp	Lloh1381, Lloh1383
	.loh AdrpLdr	Lloh1381, Lloh1382
	.loh AdrpAdrp	Lloh1379, Lloh1381
	.loh AdrpLdr	Lloh1379, Lloh1380
	.loh AdrpAdrp	Lloh1377, Lloh1379
	.loh AdrpLdr	Lloh1377, Lloh1378
	.loh AdrpAdrp	Lloh1375, Lloh1377
	.loh AdrpLdr	Lloh1375, Lloh1376
	.loh AdrpAdrp	Lloh1373, Lloh1375
	.loh AdrpLdr	Lloh1373, Lloh1374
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
Lloh1404:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1405:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1406:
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
Lloh1407:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh1408:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	str	x8, [sp, #32]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1409:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh1410:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Lloh1411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.133@PAGE
Lloh1412:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #136]
Lloh1413:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh1414:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #40]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1415:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh1416:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
	str	x0, [sp, #144]
Lloh1417:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh1418:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #48]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1419:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh1420:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #152]
Lloh1421:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh1422:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #56]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1423:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh1424:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #160]
Lloh1425:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh1426:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #64]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1427:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh1428:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #168]
Lloh1429:
	adrp	x8, l__unnamed_cfstring_.148@PAGE
Lloh1430:
	add	x8, x8, l__unnamed_cfstring_.148@PAGEOFF
	str	x8, [sp, #72]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh1431:
	adrp	x8, l__unnamed_cfstring_.151@PAGE
Lloh1432:
	add	x8, x8, l__unnamed_cfstring_.151@PAGEOFF
	str	x0, [sp, #176]
	str	x8, [sp, #80]
Lloh1433:
	adrp	x8, _gRotationSource@PAGE
Lloh1434:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB31_2
; %bb.1:
Lloh1435:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh1436:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB31_3
LBB31_2:
Lloh1437:
	adrp	x8, l__unnamed_cfstring_.208@PAGE
Lloh1438:
	add	x8, x8, l__unnamed_cfstring_.208@PAGEOFF
LBB31_3:
	cmp	w26, #90
	mov	w9, #270                        ; =0x10e
	fcvtzs	w10, d9
	ccmp	w26, w9, #4, ne
	fcvtzs	w9, d8
	csel	w19, w10, w9, eq
	csel	w28, w9, w10, eq
	str	x8, [sp, #184]
Lloh1439:
	adrp	x8, l__unnamed_cfstring_.154@PAGE
Lloh1440:
	add	x8, x8, l__unnamed_cfstring_.154@PAGEOFF
	str	x8, [sp, #88]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh1442:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #192]
Lloh1443:
	adrp	x8, l__unnamed_cfstring_.159@PAGE
Lloh1444:
	add	x8, x8, l__unnamed_cfstring_.159@PAGEOFF
	str	x8, [sp, #96]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #200]
Lloh1445:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh1446:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
	str	x8, [sp, #104]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #208]
Lloh1447:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh1448:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #112]
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #216]
Lloh1449:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh1450:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
	str	x8, [sp, #120]
	ldr	x20, [x20, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_sc_device_max_fps
	mov	x2, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh1451:
	adrp	x8, l__unnamed_cfstring_.171@PAGE
Lloh1452:
	add	x8, x8, l__unnamed_cfstring_.171@PAGEOFF
	str	x8, [sp, #128]
Lloh1453:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh1454:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
	stp	x0, x8, [sp, #224]
Lloh1455:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh1456:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Lloh1457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.176@PAGE
Lloh1458:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.176@PAGEOFF]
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
Lloh1459:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh1460:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh1461:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB31_5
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
	tbz	x16, #62, Ltmp1735
	brk	#0xc471
Ltmp1735:
	b	_objc_autoreleaseReturnValue
LBB31_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh1433, Lloh1434
	.loh AdrpAdd	Lloh1431, Lloh1432
	.loh AdrpAdd	Lloh1429, Lloh1430
	.loh AdrpLdr	Lloh1427, Lloh1428
	.loh AdrpAdd	Lloh1425, Lloh1426
	.loh AdrpLdr	Lloh1423, Lloh1424
	.loh AdrpAdd	Lloh1421, Lloh1422
	.loh AdrpLdr	Lloh1419, Lloh1420
	.loh AdrpAdd	Lloh1417, Lloh1418
	.loh AdrpLdr	Lloh1415, Lloh1416
	.loh AdrpAdd	Lloh1413, Lloh1414
	.loh AdrpLdr	Lloh1411, Lloh1412
	.loh AdrpAdrp	Lloh1409, Lloh1411
	.loh AdrpLdr	Lloh1409, Lloh1410
	.loh AdrpAdd	Lloh1407, Lloh1408
	.loh AdrpLdrGotLdr	Lloh1404, Lloh1405, Lloh1406
	.loh AdrpAdd	Lloh1435, Lloh1436
	.loh AdrpAdd	Lloh1437, Lloh1438
	.loh AdrpLdrGotLdr	Lloh1459, Lloh1460, Lloh1461
	.loh AdrpLdr	Lloh1457, Lloh1458
	.loh AdrpAdrp	Lloh1455, Lloh1457
	.loh AdrpLdr	Lloh1455, Lloh1456
	.loh AdrpAdd	Lloh1453, Lloh1454
	.loh AdrpAdd	Lloh1451, Lloh1452
	.loh AdrpAdd	Lloh1449, Lloh1450
	.loh AdrpAdd	Lloh1447, Lloh1448
	.loh AdrpAdd	Lloh1445, Lloh1446
	.loh AdrpAdd	Lloh1443, Lloh1444
	.loh AdrpLdr	Lloh1441, Lloh1442
	.loh AdrpAdd	Lloh1439, Lloh1440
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
	b.ge	LBB32_2
; %bb.1:
Lloh1462:
	adrp	x8, _gLastRotation@PAGE
Lloh1463:
	ldr	w0, [x8, _gLastRotation@PAGEOFF]
	b	LBB32_60
LBB32_2:
	str	d0, [x8, _gLastOrientPoll@PAGEOFF]
	adrp	x8, _gOrientNotifStarted@PAGE
	ldrb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
Lloh1464:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.1223@PAGE
Lloh1465:
	ldr	x19, [x10, _OBJC_SELECTOR_REFERENCES_.1223@PAGEOFF]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.1221@PAGE
	tbnz	w9, #0, LBB32_6
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _gOrientNotifStarted@PAGEOFF]
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1221@PAGEOFF]
Ltmp967:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp968:
; %bb.4:
	mov	x20, x0
Lloh1466:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1225@PAGE
Lloh1467:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1225@PAGEOFF]
Ltmp969:
	bl	_objc_msgSend
Ltmp970:
; %bb.5:
	mov	x0, x20
	bl	_objc_release
LBB32_6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.1221@PAGEOFF]
Ltmp972:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp973:
; %bb.7:
	mov	x19, x0
Lloh1468:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1227@PAGE
Lloh1469:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1227@PAGEOFF]
Ltmp974:
	bl	_objc_msgSend
Ltmp975:
; %bb.8:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
LBB32_9:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGEOFF]
Lloh1470:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh1471:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
Ltmp977:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp978:
; %bb.10:
	mov	x22, x0
Lloh1472:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1229@PAGE
Lloh1473:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1229@PAGEOFF]
Ltmp979:
	bl	_objc_msgSend
Ltmp980:
; %bb.11:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
LBB32_12:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGEOFF]
Ltmp982:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp983:
; %bb.13:
	mov	x22, x0
	cbz	x0, LBB32_18
; %bb.14:
Lloh1474:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1231@PAGE
Lloh1475:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.1231@PAGEOFF]
Ltmp984:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp985:
; %bb.15:
	tbz	w0, #0, LBB32_18
; %bb.16:
Ltmp986:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp987:
; %bb.17:
	mov	x19, x0
	b	LBB32_19
LBB32_18:
	mov	w19, #0                         ; =0x0
LBB32_19:
	mov	x0, x22
	bl	_objc_release
LBB32_20:
Ltmp989:
Lloh1476:
	adrp	x0, l__unnamed_cfstring_.1234@PAGE
Lloh1477:
	add	x0, x0, l__unnamed_cfstring_.1234@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp990:
; %bb.21:
	cbz	x0, LBB32_36
; %bb.22:
Ltmp992:
	bl	_objc_alloc_init
Ltmp993:
; %bb.23:
	mov	x23, x0
	cbz	x0, LBB32_28
; %bb.24:
Lloh1478:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1231@PAGE
Lloh1479:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1231@PAGEOFF]
Ltmp994:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp995:
; %bb.25:
	tbz	w0, #0, LBB32_28
; %bb.26:
Ltmp996:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
Ltmp997:
; %bb.27:
	mov	x22, x0
	b	LBB32_29
LBB32_28:
	mov	w22, #0                         ; =0x0
LBB32_29:
	mov	x0, x23
	bl	_objc_release
	b	LBB32_37
LBB32_30:
Ltmp971:
	cmp	w1, #1
	b.ne	LBB32_93
; %bb.31:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB32_6
LBB32_32:
Ltmp991:
	b	LBB32_34
LBB32_33:
Ltmp998:
LBB32_34:
	cmp	w1, #1
	b.ne	LBB32_93
; %bb.35:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB32_36:
	mov	w22, #0                         ; =0x0
LBB32_37:
Ltmp999:
	bl	_sc_active_scene
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1000:
; %bb.38:
	mov	x24, x0
	cbz	x0, LBB32_41
; %bb.39:
Lloh1480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1236@PAGE
Lloh1481:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1236@PAGEOFF]
Ltmp1001:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp1002:
; %bb.40:
	mov	x23, x0
	b	LBB32_42
LBB32_41:
	mov	w23, #0                         ; =0x0
LBB32_42:
	mov	x0, x24
	bl	_objc_release
LBB32_43:
Lloh1482:
	adrp	x8, _gDevOrientRaw@PAGE
	str	w20, [x8, _gDevOrientRaw@PAGEOFF]
Lloh1483:
	adrp	x8, _gStatusBarOrientRaw@PAGE
	str	w21, [x8, _gStatusBarOrientRaw@PAGEOFF]
Lloh1484:
	adrp	x8, _gSceneOrientRaw@PAGE
	str	w23, [x8, _gSceneOrientRaw@PAGEOFF]
Lloh1485:
	adrp	x8, _gActiveOrientRaw@PAGE
	str	w19, [x8, _gActiveOrientRaw@PAGEOFF]
Lloh1486:
	adrp	x8, _gFbsOrientRaw@PAGE
	str	w22, [x8, _gFbsOrientRaw@PAGEOFF]
	cmp	w19, #2
	b.gt	LBB32_48
; %bb.44:
	cmp	w19, #1
	b.eq	LBB32_56
; %bb.45:
	cmp	w19, #2
	b.ne	LBB32_52
; %bb.46:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB32_47:
	mov	w9, #180                        ; =0xb4
	b	LBB32_59
LBB32_48:
	cmp	w19, #3
	b.eq	LBB32_57
; %bb.49:
	cmp	w19, #4
	b.ne	LBB32_52
; %bb.50:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB32_51:
	mov	w9, #270                        ; =0x10e
	b	LBB32_59
LBB32_52:
	cmp	w20, #2
	b.gt	LBB32_61
; %bb.53:
	cmp	w20, #1
	b.eq	LBB32_68
; %bb.54:
	cmp	w20, #2
	b.ne	LBB32_64
; %bb.55:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB32_47
LBB32_56:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	b	LBB32_59
LBB32_57:
	mov	w8, #0                          ; =0x0
	mov	w19, #1                         ; =0x1
LBB32_58:
	mov	w9, #90                         ; =0x5a
LBB32_59:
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
LBB32_60:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB32_61:
	cmp	w20, #3
	b.eq	LBB32_69
; %bb.62:
	cmp	w20, #4
	b.ne	LBB32_64
; %bb.63:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB32_51
LBB32_64:
	cmp	w22, #2
	b.gt	LBB32_70
; %bb.65:
	cmp	w22, #1
	b.eq	LBB32_77
; %bb.66:
	cmp	w22, #2
	b.ne	LBB32_73
; %bb.67:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB32_47
LBB32_68:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB32_59
LBB32_69:
	mov	w8, #0                          ; =0x0
	mov	w19, #3                         ; =0x3
	b	LBB32_58
LBB32_70:
	cmp	w22, #3
	b.eq	LBB32_78
; %bb.71:
	cmp	w22, #4
	b.ne	LBB32_73
; %bb.72:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB32_51
LBB32_73:
	cmp	w23, #2
	b.gt	LBB32_79
; %bb.74:
	cmp	w23, #1
	b.eq	LBB32_83
; %bb.75:
	cmp	w23, #2
	b.ne	LBB32_82
; %bb.76:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB32_47
LBB32_77:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB32_59
LBB32_78:
	mov	w8, #0                          ; =0x0
	mov	w19, #2                         ; =0x2
	b	LBB32_58
LBB32_79:
	cmp	w23, #3
	b.eq	LBB32_84
; %bb.80:
	cmp	w23, #4
	b.ne	LBB32_82
; %bb.81:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB32_51
LBB32_82:
	mov	w19, #4                         ; =0x4
	mov	w9, #-1                         ; =0xffffffff
	mov	w8, #1                          ; =0x1
	b	LBB32_59
LBB32_83:
	mov	w8, #0                          ; =0x0
	mov	w9, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB32_59
LBB32_84:
	mov	w8, #0                          ; =0x0
	mov	w19, #4                         ; =0x4
	b	LBB32_58
LBB32_85:
Ltmp1003:
	cmp	w1, #1
	b.ne	LBB32_93
; %bb.86:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w23, #0                         ; =0x0
	b	LBB32_43
LBB32_87:
Ltmp988:
	cmp	w1, #1
	b.ne	LBB32_93
; %bb.88:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #0                         ; =0x0
	b	LBB32_20
LBB32_89:
Ltmp981:
	cmp	w1, #1
	b.ne	LBB32_93
; %bb.90:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w21, #0                         ; =0x0
	b	LBB32_12
LBB32_91:
Ltmp976:
	cmp	w1, #1
	b.ne	LBB32_93
; %bb.92:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w20, #0                         ; =0x0
	b	LBB32_9
LBB32_93:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1462, Lloh1463
	.loh AdrpLdr	Lloh1464, Lloh1465
	.loh AdrpLdr	Lloh1466, Lloh1467
	.loh AdrpLdr	Lloh1468, Lloh1469
	.loh AdrpLdr	Lloh1470, Lloh1471
	.loh AdrpLdr	Lloh1472, Lloh1473
	.loh AdrpLdr	Lloh1474, Lloh1475
	.loh AdrpAdd	Lloh1476, Lloh1477
	.loh AdrpLdr	Lloh1478, Lloh1479
	.loh AdrpLdr	Lloh1480, Lloh1481
	.loh AdrpAdrp	Lloh1485, Lloh1486
	.loh AdrpAdrp	Lloh1484, Lloh1485
	.loh AdrpAdrp	Lloh1483, Lloh1484
	.loh AdrpAdrp	Lloh1482, Lloh1483
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase8-Lttbaseref8
Lttbaseref8:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp967-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp970-Ltmp967                ;   Call between Ltmp967 and Ltmp970
	.uleb128 Ltmp971-Lfunc_begin8           ;     jumps to Ltmp971
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp970-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp972-Ltmp970                ;   Call between Ltmp970 and Ltmp972
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp972-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp975-Ltmp972                ;   Call between Ltmp972 and Ltmp975
	.uleb128 Ltmp976-Lfunc_begin8           ;     jumps to Ltmp976
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp975-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp977-Ltmp975                ;   Call between Ltmp975 and Ltmp977
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp977-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp980-Ltmp977                ;   Call between Ltmp977 and Ltmp980
	.uleb128 Ltmp981-Lfunc_begin8           ;     jumps to Ltmp981
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp980-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp982-Ltmp980                ;   Call between Ltmp980 and Ltmp982
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp982-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Ltmp987-Ltmp982                ;   Call between Ltmp982 and Ltmp987
	.uleb128 Ltmp988-Lfunc_begin8           ;     jumps to Ltmp988
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp987-Lfunc_begin8           ; >> Call Site 8 <<
	.uleb128 Ltmp989-Ltmp987                ;   Call between Ltmp987 and Ltmp989
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp989-Lfunc_begin8           ; >> Call Site 9 <<
	.uleb128 Ltmp990-Ltmp989                ;   Call between Ltmp989 and Ltmp990
	.uleb128 Ltmp991-Lfunc_begin8           ;     jumps to Ltmp991
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp992-Lfunc_begin8           ; >> Call Site 10 <<
	.uleb128 Ltmp997-Ltmp992                ;   Call between Ltmp992 and Ltmp997
	.uleb128 Ltmp998-Lfunc_begin8           ;     jumps to Ltmp998
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp997-Lfunc_begin8           ; >> Call Site 11 <<
	.uleb128 Ltmp999-Ltmp997                ;   Call between Ltmp997 and Ltmp999
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp999-Lfunc_begin8           ; >> Call Site 12 <<
	.uleb128 Ltmp1002-Ltmp999               ;   Call between Ltmp999 and Ltmp1002
	.uleb128 Ltmp1003-Lfunc_begin8          ;     jumps to Ltmp1003
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1002-Lfunc_begin8          ; >> Call Site 13 <<
	.uleb128 Lfunc_end8-Ltmp1002            ;   Call between Ltmp1002 and Lfunc_end8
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
Ltmp1736:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1736
Lttbase8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_window_size
lCPI33_0:
	.quad	0x408b500000000000              ; double 874
lCPI33_1:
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
Lloh1487:
	adrp	x8, _gWin@PAGE
Lloh1488:
	ldr	x8, [x8, _gWin@PAGEOFF]
Lloh1489:
	adrp	x9, _gBounds.2@PAGE
Lloh1490:
	ldr	d1, [x9, _gBounds.2@PAGEOFF]
Lloh1491:
	adrp	x9, _gBounds.3@PAGE
Lloh1492:
	ldr	d0, [x9, _gBounds.3@PAGEOFF]
	cmp	x8, #0
	fmov	d2, #1.00000000
	fccmp	d1, d2, #4, ne
	fccmp	d0, d2, #4, gt
	b.gt	LBB33_5
; %bb.1:
Lloh1493:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGE
Lloh1494:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGEOFF]
Lloh1495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.979@PAGE
Lloh1496:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.979@PAGEOFF]
Ltmp1004:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1005:
; %bb.2:
	mov	x21, x0
Lloh1497:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.981@PAGE
Lloh1498:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.981@PAGEOFF]
Ltmp1006:
	bl	_objc_msgSend
Ltmp1007:
; %bb.3:
	mov.16b	v9, v2
	mov.16b	v8, v3
	mov	x0, x21
	bl	_objc_release
LBB33_4:
	fmov	d0, #1.00000000
	fcmp	d9, d0
Lloh1499:
	adrp	x8, lCPI33_1@PAGE
Lloh1500:
	ldr	d1, [x8, lCPI33_1@PAGEOFF]
	fcsel	d1, d9, d1, gt
	str	d1, [x20]
	fcmp	d8, d0
Lloh1501:
	adrp	x8, lCPI33_0@PAGE
Lloh1502:
	ldr	d0, [x8, lCPI33_0@PAGEOFF]
	fcsel	d0, d8, d0, gt
	b	LBB33_6
LBB33_5:
	str	d1, [x20]
LBB33_6:
	str	d0, [x19]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB33_7:
Ltmp1008:
	cmp	w1, #1
	b.ne	LBB33_9
; %bb.8:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh1503:
	adrp	x8, lCPI33_0@PAGE
Lloh1504:
	ldr	d8, [x8, lCPI33_0@PAGEOFF]
Lloh1505:
	adrp	x8, lCPI33_1@PAGE
Lloh1506:
	ldr	d9, [x8, lCPI33_1@PAGEOFF]
	b	LBB33_4
LBB33_9:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1491, Lloh1492
	.loh AdrpAdrp	Lloh1489, Lloh1491
	.loh AdrpLdr	Lloh1489, Lloh1490
	.loh AdrpLdr	Lloh1487, Lloh1488
	.loh AdrpLdr	Lloh1495, Lloh1496
	.loh AdrpAdrp	Lloh1493, Lloh1495
	.loh AdrpLdr	Lloh1493, Lloh1494
	.loh AdrpLdr	Lloh1497, Lloh1498
	.loh AdrpLdr	Lloh1501, Lloh1502
	.loh AdrpAdrp	Lloh1499, Lloh1501
	.loh AdrpLdr	Lloh1499, Lloh1500
	.loh AdrpLdr	Lloh1505, Lloh1506
	.loh AdrpAdrp	Lloh1503, Lloh1505
	.loh AdrpLdr	Lloh1503, Lloh1504
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase9-Lttbaseref9
Lttbaseref9:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp1004-Lfunc_begin9          ; >> Call Site 1 <<
	.uleb128 Ltmp1007-Ltmp1004              ;   Call between Ltmp1004 and Ltmp1007
	.uleb128 Ltmp1008-Lfunc_begin9          ;     jumps to Ltmp1008
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1007-Lfunc_begin9          ; >> Call Site 2 <<
	.uleb128 Lfunc_end9-Ltmp1007            ;   Call between Ltmp1007 and Lfunc_end9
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
Ltmp1737:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1737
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
Lloh1507:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGE
Lloh1508:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.977@PAGEOFF]
Lloh1509:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.979@PAGE
Lloh1510:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.979@PAGEOFF]
Ltmp1009:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1010:
; %bb.1:
	mov	x19, x0
Lloh1511:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1253@PAGE
Lloh1512:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1253@PAGEOFF]
Ltmp1011:
	bl	_objc_msgSend
Ltmp1012:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	w0, #60                         ; =0x3c
	cmp	x20, #0
	b.le	LBB34_4
; %bb.3:
	cmp	w20, #0
	csel	w0, w20, w0, gt
LBB34_4:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB34_5:
Ltmp1013:
	cmp	w1, #1
	b.ne	LBB34_7
; %bb.6:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w0, #60                         ; =0x3c
	b	LBB34_4
LBB34_7:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh1509, Lloh1510
	.loh AdrpAdrp	Lloh1507, Lloh1509
	.loh AdrpLdr	Lloh1507, Lloh1508
	.loh AdrpLdr	Lloh1511, Lloh1512
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table34:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase10-Lttbaseref10
Lttbaseref10:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Ltmp1009-Lfunc_begin10         ; >> Call Site 1 <<
	.uleb128 Ltmp1012-Ltmp1009              ;   Call between Ltmp1009 and Ltmp1012
	.uleb128 Ltmp1013-Lfunc_begin10         ;     jumps to Ltmp1013
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1012-Lfunc_begin10         ; >> Call Site 2 <<
	.uleb128 Lfunc_end10-Ltmp1012           ;   Call between Ltmp1012 and Lfunc_end10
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
Ltmp1738:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1738
Lttbase10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function script_canvas_status
lCPI35_0:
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
	sub	sp, sp, #3168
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
Lloh1513:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1514:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh1515:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	_CACurrentMediaTime
	mov.16b	v8, v0
	bl	_sc_check_driver_health
	mov.16b	v0, v8
	bl	_sc_detect_rotation
	str	w0, [sp, #856]                  ; 4-byte Folded Spill
	str	xzr, [sp, #944]
	str	xzr, [sp, #936]
Ltmp1014:
	add	x0, sp, #944
	add	x1, sp, #936
	bl	_sc_window_size
Ltmp1015:
; %bb.1:
	ldr	w10, [sp, #856]                 ; 4-byte Folded Reload
	cmp	w10, #90
	mov	w8, #270                        ; =0x10e
	ldr	d0, [sp, #936]
	fcvtzs	w9, d0
	ccmp	w10, w8, #4, ne
	ldr	d0, [sp, #944]
	fcvtzs	w8, d0
	csel	w10, w9, w8, eq
	str	w10, [sp, #368]                 ; 4-byte Folded Spill
	csel	w8, w8, w9, eq
	str	w8, [sp, #360]                  ; 4-byte Folded Spill
Lloh1516:
	adrp	x0, _gRenderLock@PAGE
Lloh1517:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_lock
	adrp	x19, _gNativeReady@PAGE
	ldrb	w8, [x19, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB35_3
; %bb.2:
	bl	_sc_build_title_locked
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #920]                  ; 8-byte Folded Spill
	b	LBB35_4
LBB35_3:
Lloh1518:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh1519:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #920]                  ; 8-byte Folded Spill
LBB35_4:
	ldrb	w8, [x19, _gNativeReady@PAGEOFF]
	adrp	x19, _gLastTitleChange@PAGE
	cmp	w8, #1
	b.ne	LBB35_8
; %bb.5:
	adrp	x20, _gTitleLast@PAGE
	ldr	x0, [x20, _gTitleLast@PAGEOFF]
	cbz	x0, LBB35_7
; %bb.6:
Lloh1520:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh1521:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	ldr	x2, [sp, #920]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	tbnz	w0, #0, LBB35_8
LBB35_7:
Lloh1522:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh1523:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	ldr	x0, [sp, #920]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x8, [x20, _gTitleLast@PAGEOFF]
	str	x0, [x20, _gTitleLast@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	str	d8, [x19, _gLastTitleChange@PAGEOFF]
LBB35_8:
Lloh1524:
	adrp	x8, _gFps@PAGE
Lloh1525:
	ldr	d13, [x8, _gFps@PAGEOFF]
Lloh1526:
	adrp	x8, _gDrawFps@PAGE
Lloh1527:
	ldr	d12, [x8, _gDrawFps@PAGEOFF]
Lloh1528:
	adrp	x8, _gTargetFps@PAGE
Lloh1529:
	ldr	d11, [x8, _gTargetFps@PAGEOFF]
Lloh1530:
	adrp	x8, _gDrawMs@PAGE
Lloh1531:
	ldr	d14, [x8, _gDrawMs@PAGEOFF]
Lloh1532:
	adrp	x8, _gOpsCount@PAGE
Lloh1533:
	ldr	w8, [x8, _gOpsCount@PAGEOFF]
	str	w8, [sp, #816]                  ; 4-byte Folded Spill
Lloh1534:
	adrp	x8, _gRenderRot@PAGE
Lloh1535:
	ldr	w8, [x8, _gRenderRot@PAGEOFF]
	str	w8, [sp, #808]                  ; 4-byte Folded Spill
Lloh1536:
	adrp	x8, _gPushes@PAGE
Lloh1537:
	ldr	x9, [x8, _gPushes@PAGEOFF]
Lloh1538:
	adrp	x8, _gDropped@PAGE
Lloh1539:
	ldr	x8, [x8, _gDropped@PAGEOFF]
	stp	x8, x9, [sp, #480]              ; 16-byte Folded Spill
Lloh1540:
	adrp	x8, _gSendEwmaMs@PAGE
Lloh1541:
	ldr	d10, [x8, _gSendEwmaMs@PAGEOFF]
Lloh1542:
	adrp	x8, _gLastSendMs@PAGE
Lloh1543:
	ldr	d9, [x8, _gLastSendMs@PAGEOFF]
Lloh1544:
	adrp	x8, _gLastSendAt@PAGE
Lloh1545:
	ldr	d0, [x8, _gLastSendAt@PAGEOFF]
	str	d0, [sp, #840]                  ; 8-byte Folded Spill
Lloh1546:
	adrp	x8, _gLastBytes@PAGE
Lloh1547:
	ldr	x8, [x8, _gLastBytes@PAGEOFF]
	str	x8, [sp, #432]                  ; 8-byte Folded Spill
	ldr	d0, [x19, _gLastTitleChange@PAGEOFF]
	str	d0, [sp, #912]                  ; 8-byte Folded Spill
Lloh1548:
	adrp	x8, _gLastDropReason@PAGE
Lloh1549:
	ldr	x0, [x8, _gLastDropReason@PAGEOFF]
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1550:
	adrp	x8, _gTitleSeen@PAGE
	ldrb	w21, [x8, _gTitleSeen@PAGEOFF]
Lloh1551:
	adrp	x8, _gTitleReady@PAGE
	ldrb	w24, [x8, _gTitleReady@PAGEOFF]
Lloh1552:
	adrp	x8, _gCaptured@PAGE
	ldrb	w8, [x8, _gCaptured@PAGEOFF]
	str	w8, [sp, #928]                  ; 4-byte Folded Spill
Lloh1553:
	adrp	x8, _gHiddenForRecording@PAGE
	ldrb	w27, [x8, _gHiddenForRecording@PAGEOFF]
Lloh1554:
	adrp	x8, _gCaptureProtectedActive@PAGE
	ldrb	w22, [x8, _gCaptureProtectedActive@PAGEOFF]
Lloh1555:
	adrp	x8, _gDrawClearMs@PAGE
Lloh1556:
	ldr	d0, [x8, _gDrawClearMs@PAGEOFF]
	str	d0, [sp, #720]                  ; 8-byte Folded Spill
Lloh1557:
	adrp	x8, _gDrawRenderMs@PAGE
Lloh1558:
	ldr	d0, [x8, _gDrawRenderMs@PAGEOFF]
	str	d0, [sp, #712]                  ; 8-byte Folded Spill
Lloh1559:
	adrp	x8, _gDrawPresentMs@PAGE
Lloh1560:
	ldr	d0, [x8, _gDrawPresentMs@PAGEOFF]
	str	d0, [sp, #704]                  ; 8-byte Folded Spill
Lloh1561:
	adrp	x8, _gDrawOverheadMs@PAGE
Lloh1562:
	ldr	d0, [x8, _gDrawOverheadMs@PAGEOFF]
	str	d0, [sp, #696]                  ; 8-byte Folded Spill
Lloh1563:
	adrp	x8, _gSlotHasImages@PAGE
	ldrb	w8, [x8, _gSlotHasImages@PAGEOFF]
	str	w8, [sp, #752]                  ; 4-byte Folded Spill
	adrp	x8, _gDisplayLinkValid@PAGE
	ldrb	w8, [x8, _gDisplayLinkValid@PAGEOFF]
	str	w8, [sp, #888]                  ; 4-byte Folded Spill
Lloh1564:
	adrp	x8, _gDisplayLinkPaused@PAGE
	ldrb	w20, [x8, _gDisplayLinkPaused@PAGEOFF]
Lloh1565:
	adrp	x8, _gDisplayLinkCreates@PAGE
Lloh1566:
	ldr	w8, [x8, _gDisplayLinkCreates@PAGEOFF]
	str	w8, [sp, #880]                  ; 4-byte Folded Spill
Lloh1567:
	adrp	x8, _gDisplayLinkRecreates@PAGE
Lloh1568:
	ldr	w8, [x8, _gDisplayLinkRecreates@PAGEOFF]
	str	w8, [sp, #872]                  ; 4-byte Folded Spill
Lloh1569:
	adrp	x8, _gDisplayLinkFailures@PAGE
Lloh1570:
	ldr	w8, [x8, _gDisplayLinkFailures@PAGEOFF]
	str	w8, [sp, #864]                  ; 4-byte Folded Spill
Lloh1571:
	adrp	x8, _gLastTickTime@PAGE
Lloh1572:
	ldr	d0, [x8, _gLastTickTime@PAGEOFF]
	str	d0, [sp, #680]                  ; 8-byte Folded Spill
Lloh1573:
	adrp	x8, _gLastDrawTime@PAGE
Lloh1574:
	ldr	d0, [x8, _gLastDrawTime@PAGEOFF]
	str	d0, [sp, #848]                  ; 8-byte Folded Spill
Lloh1575:
	adrp	x8, _gRenderScale@PAGE
Lloh1576:
	ldr	d15, [x8, _gRenderScale@PAGEOFF]
Lloh1577:
	adrp	x8, _gBufW@PAGE
Lloh1578:
	ldr	w8, [x8, _gBufW@PAGEOFF]
	str	w8, [sp, #904]                  ; 4-byte Folded Spill
Lloh1579:
	adrp	x8, _gBufH@PAGE
Lloh1580:
	ldr	w8, [x8, _gBufH@PAGEOFF]
	str	w8, [sp, #896]                  ; 4-byte Folded Spill
Lloh1581:
	adrp	x8, _gPresentCalls@PAGE
Lloh1582:
	ldr	x8, [x8, _gPresentCalls@PAGEOFF]
	str	x8, [sp, #744]                  ; 8-byte Folded Spill
Lloh1583:
	adrp	x8, _gLegacyPresentCalls@PAGE
Lloh1584:
	ldr	x8, [x8, _gLegacyPresentCalls@PAGEOFF]
	str	x8, [sp, #736]                  ; 8-byte Folded Spill
Lloh1585:
	adrp	x0, _gRenderLock@PAGE
Lloh1586:
	add	x0, x0, _gRenderLock@PAGEOFF
	bl	_pthread_mutex_unlock
Lloh1587:
	adrp	x8, _gRecordMode@PAGE
Lloh1588:
	ldr	x8, [x8, _gRecordMode@PAGEOFF]
Lloh1589:
	adrp	x9, l__unnamed_cfstring_@PAGE
Lloh1590:
	add	x9, x9, l__unnamed_cfstring_@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	str	x0, [sp, #496]                  ; 8-byte Folded Spill
	bl	_objc_retain
Lloh1591:
	adrp	x8, _gCaptureProtection@PAGE
Lloh1592:
	ldr	x8, [x8, _gCaptureProtection@PAGEOFF]
Lloh1593:
	adrp	x9, l__unnamed_cfstring_.30@PAGE
Lloh1594:
	add	x9, x9, l__unnamed_cfstring_.30@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	str	x0, [sp, #512]                  ; 8-byte Folded Spill
	bl	_objc_retain
	adrp	x8, _gCaptureMethod@PAGE
	ldrb	w8, [x8, _gCaptureMethod@PAGEOFF]
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.178@PAGE
	cbz	w8, LBB35_10
; %bb.9:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Lloh1595:
	adrp	x2, _gCaptureMethod@PAGE
Lloh1596:
	add	x2, x2, _gCaptureMethod@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #528]                  ; 8-byte Folded Spill
	b	LBB35_11
LBB35_10:
Lloh1597:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh1598:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #528]                  ; 8-byte Folded Spill
LBB35_11:
Lloh1599:
	adrp	x8, _gCaptureProbeSummary@PAGE
Lloh1600:
	ldr	x8, [x8, _gCaptureProbeSummary@PAGEOFF]
Lloh1601:
	adrp	x9, l__unnamed_cfstring_.181@PAGE
Lloh1602:
	add	x9, x9, l__unnamed_cfstring_.181@PAGEOFF
	cmp	x8, #0
	csel	x0, x9, x8, eq
	str	x0, [sp, #544]                  ; 8-byte Folded Spill
	bl	_objc_retain
	adrp	x8, _gCaptureHierarchy@PAGE
	ldrb	w8, [x8, _gCaptureHierarchy@PAGEOFF]
	cbz	w8, LBB35_13
; %bb.12:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Lloh1603:
	adrp	x2, _gCaptureHierarchy@PAGE
Lloh1604:
	add	x2, x2, _gCaptureHierarchy@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #560]                  ; 8-byte Folded Spill
	b	LBB35_14
LBB35_13:
Lloh1605:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh1606:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #560]                  ; 8-byte Folded Spill
LBB35_14:
	adrp	x8, _gCaptureFieldMode@PAGE
	ldrb	w8, [x8, _gCaptureFieldMode@PAGEOFF]
Lloh1607:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1608:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	cbz	w8, LBB35_16
; %bb.15:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Lloh1609:
	adrp	x2, _gCaptureFieldMode@PAGE
Lloh1610:
	add	x2, x2, _gCaptureFieldMode@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #576]                  ; 8-byte Folded Spill
	b	LBB35_17
LBB35_16:
	str	x9, [sp, #576]                  ; 8-byte Folded Spill
LBB35_17:
	adrp	x8, _gCaptureFieldInfo@PAGE
	ldrb	w8, [x8, _gCaptureFieldInfo@PAGEOFF]
	cbz	w8, LBB35_19
; %bb.18:
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x25, [x23, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Lloh1611:
	adrp	x2, _gCaptureFieldInfo@PAGE
Lloh1612:
	add	x2, x2, _gCaptureFieldInfo@PAGEOFF
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #592]                  ; 8-byte Folded Spill
	b	LBB35_20
LBB35_19:
	ldr	x25, [x23, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Lloh1613:
	adrp	x8, l__unnamed_cfstring_.60@PAGE
Lloh1614:
	add	x8, x8, l__unnamed_cfstring_.60@PAGEOFF
	str	x8, [sp, #592]                  ; 8-byte Folded Spill
LBB35_20:
Lloh1615:
	adrp	x8, l__unnamed_cfstring_.184@PAGE
Lloh1616:
	add	x8, x8, l__unnamed_cfstring_.184@PAGEOFF
	str	x8, [sp, #1760]
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	adrp	x28, _gShown@PAGE
	ldrb	w2, [x28, _gShown@PAGEOFF]
Lloh1617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.133@PAGE
Lloh1618:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	str	x0, [sp, #2344]
Lloh1619:
	adrp	x8, l__unnamed_cfstring_.187@PAGE
Lloh1620:
	add	x8, x8, l__unnamed_cfstring_.187@PAGEOFF
	str	x8, [sp, #1768]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	str	x0, [sp, #2352]
Lloh1621:
	adrp	x8, l__unnamed_cfstring_.190@PAGE
Lloh1622:
	add	x8, x8, l__unnamed_cfstring_.190@PAGEOFF
	str	x8, [sp, #1776]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1623:
	adrp	x8, l__unnamed_cfstring_.193@PAGE
Lloh1624:
	add	x8, x8, l__unnamed_cfstring_.193@PAGEOFF
Lloh1625:
	adrp	x9, l__unnamed_cfstring_.174@PAGE
Lloh1626:
	add	x9, x9, l__unnamed_cfstring_.174@PAGEOFF
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	str	x0, [sp, #2360]
	str	x9, [sp, #2368]
Lloh1627:
	adrp	x10, l__unnamed_cfstring_.171@PAGE
Lloh1628:
	add	x10, x10, l__unnamed_cfstring_.171@PAGEOFF
	str	x8, [sp, #1784]
	str	x10, [sp, #1792]
Lloh1629:
	adrp	x8, l__unnamed_cfstring_.196@PAGE
Lloh1630:
	add	x8, x8, l__unnamed_cfstring_.196@PAGEOFF
	str	x9, [sp, #2376]
	str	x9, [sp, #2384]
Lloh1631:
	adrp	x9, l__unnamed_cfstring_.199@PAGE
Lloh1632:
	add	x9, x9, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #1800]
	str	x9, [sp, #1808]
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
Lloh1633:
	adrp	x9, _gDisplayLink@PAGE
Lloh1634:
	ldr	x9, [x9, _gDisplayLink@PAGEOFF]
Lloh1635:
	adrp	x10, l__unnamed_cfstring_.205@PAGE
Lloh1636:
	add	x10, x10, l__unnamed_cfstring_.205@PAGEOFF
Lloh1637:
	adrp	x11, l__unnamed_cfstring_.208@PAGE
Lloh1638:
	add	x11, x11, l__unnamed_cfstring_.208@PAGEOFF
	cmp	x9, #0
	csel	x9, x11, x10, eq
Lloh1639:
	adrp	x10, l__unnamed_cfstring_.202@PAGE
Lloh1640:
	add	x10, x10, l__unnamed_cfstring_.202@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
	str	x8, [sp, #2392]
Lloh1641:
	adrp	x8, l__unnamed_cfstring_.211@PAGE
Lloh1642:
	add	x8, x8, l__unnamed_cfstring_.211@PAGEOFF
	str	x8, [sp, #1816]
Lloh1643:
	adrp	x9, _gDriverReason@PAGE
Lloh1644:
	add	x9, x9, _gDriverReason@PAGEOFF
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldrb	w8, [x9]
Lloh1645:
	adrp	x10, l_.str.212@PAGE
Lloh1646:
	add	x10, x10, l_.str.212@PAGEOFF
	cmp	w8, #0
	csel	x2, x10, x9, eq
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
	str	x0, [sp, #2400]
Lloh1647:
	adrp	x8, l__unnamed_cfstring_.215@PAGE
Lloh1648:
	add	x8, x8, l__unnamed_cfstring_.215@PAGEOFF
	str	x8, [sp, #1824]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp, #888]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	str	x0, [sp, #2408]
Lloh1649:
	adrp	x8, l__unnamed_cfstring_.218@PAGE
Lloh1650:
	add	x8, x8, l__unnamed_cfstring_.218@PAGEOFF
	str	x8, [sp, #1832]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	str	x0, [sp, #2416]
Lloh1651:
	adrp	x8, l__unnamed_cfstring_.221@PAGE
Lloh1652:
	add	x8, x8, l__unnamed_cfstring_.221@PAGEOFF
	str	x8, [sp, #1840]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp, #880]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	str	x0, [sp, #2424]
Lloh1653:
	adrp	x8, l__unnamed_cfstring_.224@PAGE
Lloh1654:
	add	x8, x8, l__unnamed_cfstring_.224@PAGEOFF
	str	x8, [sp, #1848]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp, #872]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
	str	x0, [sp, #2432]
Lloh1655:
	adrp	x8, l__unnamed_cfstring_.227@PAGE
Lloh1656:
	add	x8, x8, l__unnamed_cfstring_.227@PAGEOFF
	str	x8, [sp, #1856]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp, #864]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
	str	x0, [sp, #2440]
Lloh1657:
	adrp	x8, l__unnamed_cfstring_.230@PAGE
Lloh1658:
	add	x8, x8, l__unnamed_cfstring_.230@PAGEOFF
	str	x8, [sp, #1864]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1659:
	adrp	x8, _gFallbackTimer@PAGE
Lloh1660:
	ldr	x8, [x8, _gFallbackTimer@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	str	x0, [sp, #2448]
Lloh1661:
	adrp	x8, l__unnamed_cfstring_.233@PAGE
Lloh1662:
	add	x8, x8, l__unnamed_cfstring_.233@PAGEOFF
	str	x8, [sp, #1872]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1663:
	adrp	x8, _gDeviceMaxFps@PAGE
Lloh1664:
	ldr	w2, [x8, _gDeviceMaxFps@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	str	x0, [sp, #2456]
Lloh1665:
	adrp	x8, l__unnamed_cfstring_.236@PAGE
Lloh1666:
	add	x8, x8, l__unnamed_cfstring_.236@PAGEOFF
	str	x8, [sp, #1880]
	ldr	d0, [sp, #680]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.156@PAGE
	b.le	LBB35_22
; %bb.21:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	fsub	d0, d8, d0
Lloh1667:
	adrp	x8, lCPI35_0@PAGE
Lloh1668:
	ldr	d1, [x8, lCPI35_0@PAGEOFF]
	fmul	d0, d0, d1
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	b	LBB35_23
LBB35_22:
Lloh1669:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1670:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB35_23:
	str	x0, [sp, #2464]
Lloh1671:
	adrp	x8, l__unnamed_cfstring_.240@PAGE
Lloh1672:
	add	x8, x8, l__unnamed_cfstring_.240@PAGEOFF
	str	x8, [sp, #1888]
	ldr	d0, [sp, #848]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	b.le	LBB35_25
; %bb.24:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	fsub	d0, d8, d0
Lloh1673:
	adrp	x8, lCPI35_0@PAGE
Lloh1674:
	ldr	d1, [x8, lCPI35_0@PAGEOFF]
	fmul	d0, d0, d1
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	b	LBB35_26
LBB35_25:
Lloh1675:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1676:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB35_26:
Lloh1677:
	adrp	x8, l__unnamed_cfstring_.243@PAGE
Lloh1678:
	add	x8, x8, l__unnamed_cfstring_.243@PAGEOFF
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	str	x0, [sp, #2472]
	str	x8, [sp, #1896]
Lloh1679:
	adrp	x19, _gCustomHTML@PAGE
	ldr	x0, [x19, _gCustomHTML@PAGEOFF]
Lloh1680:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1681:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
Lloh1682:
	adrp	x8, l__unnamed_cfstring_.246@PAGE
Lloh1683:
	add	x8, x8, l__unnamed_cfstring_.246@PAGEOFF
Lloh1684:
	adrp	x9, l__unnamed_cfstring_.249@PAGE
Lloh1685:
	add	x9, x9, l__unnamed_cfstring_.249@PAGEOFF
	cmp	x0, #0
	csel	x8, x9, x8, eq
	str	x8, [sp, #2480]
Lloh1686:
	adrp	x8, l__unnamed_cfstring_.252@PAGE
Lloh1687:
	add	x8, x8, l__unnamed_cfstring_.252@PAGEOFF
	str	x8, [sp, #1904]
	ldr	x21, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	x0, [x19, _gCustomHTML@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x0, #0
	cset	w2, ne
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
	str	x0, [sp, #2488]
Lloh1688:
	adrp	x8, l__unnamed_cfstring_.255@PAGE
Lloh1689:
	add	x8, x8, l__unnamed_cfstring_.255@PAGEOFF
	str	x8, [sp, #1912]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	ldr	w2, [sp, #928]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1690:
	adrp	x8, l__unnamed_cfstring_.258@PAGE
Lloh1691:
	add	x8, x8, l__unnamed_cfstring_.258@PAGEOFF
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
	str	x0, [sp, #2496]
	ldr	x9, [sp, #496]                  ; 8-byte Folded Reload
	str	x9, [sp, #2504]
Lloh1692:
	adrp	x9, l__unnamed_cfstring_.261@PAGE
Lloh1693:
	add	x9, x9, l__unnamed_cfstring_.261@PAGEOFF
	str	x8, [sp, #1920]
	str	x9, [sp, #1928]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
	str	x0, [sp, #2512]
Lloh1694:
	adrp	x8, l__unnamed_cfstring_.264@PAGE
Lloh1695:
	add	x8, x8, l__unnamed_cfstring_.264@PAGEOFF
	str	x8, [sp, #1936]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldrb	w8, [x28, _gShown@PAGEOFF]
	eor	w9, w27, #0x1
	cmp	w8, #0
	csel	w2, w9, wzr, ne
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1696:
	adrp	x8, l__unnamed_cfstring_.267@PAGE
Lloh1697:
	add	x8, x8, l__unnamed_cfstring_.267@PAGEOFF
Lloh1698:
	adrp	x9, l__unnamed_cfstring_.270@PAGE
Lloh1699:
	add	x9, x9, l__unnamed_cfstring_.270@PAGEOFF
Lloh1700:
	adrp	x10, l__unnamed_cfstring_.273@PAGE
Lloh1701:
	add	x10, x10, l__unnamed_cfstring_.273@PAGEOFF
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
	str	x0, [sp, #2520]
	str	x9, [sp, #2528]
	str	x8, [sp, #1944]
	str	x10, [sp, #1952]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	adrp	x8, _gCaptureObserverRegistered@PAGE
	ldrb	w2, [x8, _gCaptureObserverRegistered@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1702:
	adrp	x8, l__unnamed_cfstring_.276@PAGE
Lloh1703:
	add	x8, x8, l__unnamed_cfstring_.276@PAGEOFF
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
	str	x0, [sp, #2536]
	ldr	x9, [sp, #512]                  ; 8-byte Folded Reload
	str	x9, [sp, #2544]
Lloh1704:
	adrp	x9, l__unnamed_cfstring_.279@PAGE
Lloh1705:
	add	x9, x9, l__unnamed_cfstring_.279@PAGEOFF
	str	x8, [sp, #1960]
	str	x9, [sp, #1968]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	str	x0, [sp, #2552]
Lloh1706:
	adrp	x8, l__unnamed_cfstring_.282@PAGE
Lloh1707:
	add	x8, x8, l__unnamed_cfstring_.282@PAGEOFF
	str	x8, [sp, #1976]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
	str	x0, [sp, #2560]
Lloh1708:
	adrp	x8, l__unnamed_cfstring_.285@PAGE
Lloh1709:
	add	x8, x8, l__unnamed_cfstring_.285@PAGEOFF
	str	x8, [sp, #1984]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	eor	w2, w22, #0x1
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1710:
	adrp	x8, l__unnamed_cfstring_.288@PAGE
Lloh1711:
	add	x8, x8, l__unnamed_cfstring_.288@PAGEOFF
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	str	x0, [sp, #2568]
	ldr	x9, [sp, #528]                  ; 8-byte Folded Reload
	str	x9, [sp, #2576]
Lloh1712:
	adrp	x9, l__unnamed_cfstring_.291@PAGE
Lloh1713:
	add	x9, x9, l__unnamed_cfstring_.291@PAGEOFF
	str	x8, [sp, #1992]
	str	x9, [sp, #2000]
	bl	_sc_capture_method_norm
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1714:
	adrp	x8, l__unnamed_cfstring_.294@PAGE
Lloh1715:
	add	x8, x8, l__unnamed_cfstring_.294@PAGEOFF
Lloh1716:
	adrp	x9, l__unnamed_cfstring_.297@PAGE
Lloh1717:
	add	x9, x9, l__unnamed_cfstring_.297@PAGEOFF
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
	str	x0, [sp, #2584]
	ldr	x10, [sp, #544]                 ; 8-byte Folded Reload
	str	x10, [sp, #2592]
	str	x8, [sp, #2008]
	str	x9, [sp, #2016]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	adrp	x8, _gCaptureFieldFirstResponder@PAGE
	ldrb	w2, [x8, _gCaptureFieldFirstResponder@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
	str	x0, [sp, #2600]
Lloh1718:
	adrp	x8, l__unnamed_cfstring_.300@PAGE
Lloh1719:
	add	x8, x8, l__unnamed_cfstring_.300@PAGEOFF
	str	x8, [sp, #2024]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1720:
	adrp	x8, _gCaptureFieldAlpha@PAGE
Lloh1721:
	ldr	s0, [x8, _gCaptureFieldAlpha@PAGEOFF]
	fcvt	d0, s0
	ldr	x27, [x24, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1722:
	adrp	x8, l__unnamed_cfstring_.303@PAGE
Lloh1723:
	add	x8, x8, l__unnamed_cfstring_.303@PAGEOFF
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
	str	x0, [sp, #2608]
	ldr	x9, [sp, #576]                  ; 8-byte Folded Reload
	str	x9, [sp, #2616]
Lloh1724:
	adrp	x9, l__unnamed_cfstring_.306@PAGE
Lloh1725:
	add	x9, x9, l__unnamed_cfstring_.306@PAGEOFF
	str	x8, [sp, #2032]
	str	x9, [sp, #2040]
Lloh1726:
	adrp	x8, l__unnamed_cfstring_.309@PAGE
Lloh1727:
	add	x8, x8, l__unnamed_cfstring_.309@PAGEOFF
Lloh1728:
	adrp	x9, l__unnamed_cfstring_.312@PAGE
Lloh1729:
	add	x9, x9, l__unnamed_cfstring_.312@PAGEOFF
	ldr	x10, [sp, #592]                 ; 8-byte Folded Reload
	str	x10, [sp, #2624]
	ldr	x10, [sp, #560]                 ; 8-byte Folded Reload
	str	x10, [sp, #2632]
	str	x8, [sp, #2048]
	str	x9, [sp, #2056]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1730:
	adrp	x19, _gCaptureReparented@PAGE
	ldrb	w2, [x19, _gCaptureReparented@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
	str	x0, [sp, #2640]
Lloh1731:
	adrp	x8, l__unnamed_cfstring_.315@PAGE
Lloh1732:
	add	x8, x8, l__unnamed_cfstring_.315@PAGEOFF
	str	x8, [sp, #2064]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldrb	w2, [x19, _gCaptureReparented@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
	str	x0, [sp, #2648]
Lloh1733:
	adrp	x8, l__unnamed_cfstring_.318@PAGE
Lloh1734:
	add	x8, x8, l__unnamed_cfstring_.318@PAGEOFF
	str	x8, [sp, #2072]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1735:
	adrp	x8, _gSecureField@PAGE
Lloh1736:
	ldr	x8, [x8, _gSecureField@PAGEOFF]
	cmp	x8, #0
	cset	w2, ne
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh1737:
	adrp	x8, l__unnamed_cfstring_.321@PAGE
Lloh1738:
	add	x8, x8, l__unnamed_cfstring_.321@PAGEOFF
Lloh1739:
	adrp	x9, _gOwner@PAGE
Lloh1740:
	ldr	x9, [x9, _gOwner@PAGEOFF]
	cmp	x9, #0
Lloh1741:
	adrp	x10, l__unnamed_cfstring_.60@PAGE
Lloh1742:
	add	x10, x10, l__unnamed_cfstring_.60@PAGEOFF
	csel	x9, x10, x9, eq
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
	str	x0, [sp, #2656]
	str	x9, [sp, #2664]
Lloh1743:
	adrp	x9, l__unnamed_cfstring_.324@PAGE
Lloh1744:
	add	x9, x9, l__unnamed_cfstring_.324@PAGEOFF
	str	x8, [sp, #2080]
	str	x9, [sp, #2088]
	ldr	x8, [sp, #920]                  ; 8-byte Folded Reload
	cmp	x8, #0
	csel	x8, x10, x8, eq
	str	x8, [sp, #2672]
Lloh1745:
	adrp	x22, l__unnamed_cfstring_.327@PAGE
Lloh1746:
	add	x22, x22, l__unnamed_cfstring_.327@PAGEOFF
	str	x22, [sp, #2096]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
	str	x0, [sp, #2680]
Lloh1747:
	adrp	x21, l__unnamed_cfstring_.330@PAGE
Lloh1748:
	add	x21, x21, l__unnamed_cfstring_.330@PAGEOFF
	str	x21, [sp, #2104]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
	str	x0, [sp, #2688]
Lloh1749:
	adrp	x8, l__unnamed_cfstring_.333@PAGE
Lloh1750:
	add	x8, x8, l__unnamed_cfstring_.333@PAGEOFF
	str	x8, [sp, #2112]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	x1, x27
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
	str	x0, [sp, #2696]
Lloh1751:
	adrp	x8, l__unnamed_cfstring_.168@PAGE
Lloh1752:
	add	x8, x8, l__unnamed_cfstring_.168@PAGEOFF
	str	x8, [sp, #2120]
	ldr	x19, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_sc_device_max_fps
	mov	x2, x0
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
	str	x0, [sp, #2704]
Lloh1753:
	adrp	x8, l__unnamed_cfstring_.336@PAGE
Lloh1754:
	add	x8, x8, l__unnamed_cfstring_.336@PAGEOFF
	str	x8, [sp, #2128]
Lloh1755:
	adrp	x8, l__unnamed_cfstring_.339@PAGE
Lloh1756:
	add	x8, x8, l__unnamed_cfstring_.339@PAGEOFF
	str	x8, [sp, #1680]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1757:
	adrp	x8, _gPrefFpsMin@PAGE
Lloh1758:
	ldr	s0, [x8, _gPrefFpsMin@PAGEOFF]
Lloh1759:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.341@PAGE
Lloh1760:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.341@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
	str	x0, [sp, #1720]
Lloh1761:
	adrp	x8, l__unnamed_cfstring_.344@PAGE
Lloh1762:
	add	x8, x8, l__unnamed_cfstring_.344@PAGEOFF
	str	x8, [sp, #1688]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1763:
	adrp	x8, _gPrefFpsMax@PAGE
Lloh1764:
	ldr	s0, [x8, _gPrefFpsMax@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
	str	x0, [sp, #1728]
Lloh1765:
	adrp	x8, l__unnamed_cfstring_.347@PAGE
Lloh1766:
	add	x8, x8, l__unnamed_cfstring_.347@PAGEOFF
	str	x8, [sp, #1696]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1767:
	adrp	x8, _gPrefFpsPreferred@PAGE
Lloh1768:
	ldr	s0, [x8, _gPrefFpsPreferred@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #320]                  ; 8-byte Folded Spill
	str	x0, [sp, #1736]
Lloh1769:
	adrp	x8, l__unnamed_cfstring_.350@PAGE
Lloh1770:
	add	x8, x8, l__unnamed_cfstring_.350@PAGEOFF
	str	x8, [sp, #1704]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	adrp	x8, _gPrefFpsApplied@PAGE
	ldrb	w2, [x8, _gPrefFpsApplied@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
	str	x0, [sp, #1744]
Lloh1771:
	adrp	x8, l__unnamed_cfstring_.353@PAGE
Lloh1772:
	add	x8, x8, l__unnamed_cfstring_.353@PAGEOFF
	str	x8, [sp, #1712]
Lloh1773:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1774:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1775:
	adrp	x2, _gPrefFpsSelector@PAGE
Lloh1776:
	add	x2, x2, _gPrefFpsSelector@PAGEOFF
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
	str	x0, [sp, #1752]
Lloh1777:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh1778:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Lloh1779:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.176@PAGE
Lloh1780:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.176@PAGEOFF]
Ltmp1016:
	add	x2, sp, #1720
	add	x3, sp, #1680
	str	x1, [sp, #928]                  ; 8-byte Folded Spill
	mov	w4, #5                          ; =0x5
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #832]                  ; 8-byte Folded Spill
Ltmp1017:
; %bb.27:
	add	x19, sp, #2344
	ldr	x8, [sp, #832]                  ; 8-byte Folded Reload
	str	x8, [x19, #368]
Lloh1781:
	adrp	x8, l__unnamed_cfstring_.356@PAGE
Lloh1782:
	add	x8, x8, l__unnamed_cfstring_.356@PAGEOFF
	str	x8, [sp, #2136]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1018:
	mov	x1, x27
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #824]                  ; 8-byte Folded Spill
Ltmp1019:
; %bb.28:
	ldr	x8, [sp, #824]                  ; 8-byte Folded Reload
	str	x8, [x19, #376]
Lloh1783:
	adrp	x8, l__unnamed_cfstring_.104@PAGE
Lloh1784:
	add	x8, x8, l__unnamed_cfstring_.104@PAGEOFF
	str	x8, [sp, #2144]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1020:
	mov	x1, x23
	ldr	w2, [sp, #816]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #816]                  ; 8-byte Folded Spill
Ltmp1021:
; %bb.29:
	add	x19, sp, #2344
	ldr	x8, [sp, #816]                  ; 8-byte Folded Reload
	str	x8, [x19, #384]
Lloh1785:
	adrp	x8, l__unnamed_cfstring_.359@PAGE
Lloh1786:
	add	x8, x8, l__unnamed_cfstring_.359@PAGEOFF
	str	x8, [sp, #2152]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1022:
	mov	x1, x23
	ldr	w2, [sp, #808]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #808]                  ; 8-byte Folded Spill
Ltmp1023:
; %bb.30:
	ldr	x8, [sp, #808]                  ; 8-byte Folded Reload
	str	x8, [x19, #392]
Lloh1787:
	adrp	x8, l__unnamed_cfstring_.362@PAGE
Lloh1788:
	add	x8, x8, l__unnamed_cfstring_.362@PAGEOFF
	str	x8, [sp, #2160]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1024:
	mov	x1, x27
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #800]                  ; 8-byte Folded Spill
Ltmp1025:
; %bb.31:
	add	x24, sp, #2344
	ldr	x8, [sp, #800]                  ; 8-byte Folded Reload
	str	x8, [x24, #400]
Lloh1789:
	adrp	x19, l__unnamed_cfstring_.365@PAGE
Lloh1790:
	add	x19, x19, l__unnamed_cfstring_.365@PAGEOFF
	str	x19, [sp, #2168]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1026:
	mov	x1, x27
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #792]                  ; 8-byte Folded Spill
Ltmp1027:
; %bb.32:
	ldr	x8, [sp, #792]                  ; 8-byte Folded Reload
	str	x8, [x24, #408]
Lloh1791:
	adrp	x24, l__unnamed_cfstring_.368@PAGE
Lloh1792:
	add	x24, x24, l__unnamed_cfstring_.368@PAGEOFF
	str	x24, [sp, #2176]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1028:
	mov	x1, x23
	ldr	w2, [sp, #904]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #784]                  ; 8-byte Folded Spill
Ltmp1029:
; %bb.33:
	add	x20, sp, #2344
	ldr	x8, [sp, #784]                  ; 8-byte Folded Reload
	str	x8, [x20, #416]
Lloh1793:
	adrp	x28, l__unnamed_cfstring_.371@PAGE
Lloh1794:
	add	x28, x28, l__unnamed_cfstring_.371@PAGEOFF
	str	x28, [sp, #2184]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1030:
	mov	x1, x23
	ldr	w2, [sp, #896]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #776]                  ; 8-byte Folded Spill
Ltmp1031:
; %bb.34:
	ldr	x8, [sp, #776]                  ; 8-byte Folded Reload
	str	x8, [x20, #424]
Lloh1795:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh1796:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
	str	x8, [sp, #2192]
	str	x19, [sp, #1264]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1032:
	mov	x1, x27
	mov.16b	v0, v15
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #768]                  ; 8-byte Folded Spill
Ltmp1033:
; %bb.35:
	ldr	x8, [sp, #768]                  ; 8-byte Folded Reload
	str	x8, [sp, #1472]
	str	x24, [sp, #1272]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1034:
	mov	x1, x23
	ldr	w2, [sp, #904]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #904]                  ; 8-byte Folded Spill
Ltmp1035:
; %bb.36:
	add	x19, sp, #1472
	ldr	x8, [sp, #904]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
	str	x28, [sp, #1280]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1036:
	mov	x1, x23
	ldr	w2, [sp, #896]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #896]                  ; 8-byte Folded Spill
Ltmp1037:
; %bb.37:
	ldr	x8, [sp, #896]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1797:
	adrp	x8, l__unnamed_cfstring_.374@PAGE
Lloh1798:
	add	x8, x8, l__unnamed_cfstring_.374@PAGEOFF
	str	x8, [sp, #1288]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1799:
	adrp	x8, _gBufStride@PAGE
Lloh1800:
	ldr	w2, [x8, _gBufStride@PAGEOFF]
Ltmp1038:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #760]                  ; 8-byte Folded Spill
Ltmp1039:
; %bb.38:
	add	x19, sp, #1472
	ldr	x8, [sp, #760]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1801:
	adrp	x8, l__unnamed_cfstring_.377@PAGE
Lloh1802:
	add	x8, x8, l__unnamed_cfstring_.377@PAGEOFF
Lloh1803:
	adrp	x9, l__unnamed_nsconstantintegernumber_.379@PAGE
Lloh1804:
	add	x9, x9, l__unnamed_nsconstantintegernumber_.379@PAGEOFF
Lloh1805:
	adrp	x10, l__unnamed_cfstring_.382@PAGE
Lloh1806:
	add	x10, x10, l__unnamed_cfstring_.382@PAGEOFF
	str	x8, [sp, #1296]
	str	x10, [sp, #1304]
Lloh1807:
	adrp	x8, l__unnamed_cfstring_.388@PAGE
Lloh1808:
	add	x8, x8, l__unnamed_cfstring_.388@PAGEOFF
	ldr	w10, [sp, #752]                 ; 4-byte Folded Reload
	cmp	w10, #0
Lloh1809:
	adrp	x10, l__unnamed_cfstring_.385@PAGE
Lloh1810:
	add	x10, x10, l__unnamed_cfstring_.385@PAGEOFF
	csel	x8, x10, x8, ne
	str	x9, [sp, #1504]
	str	x8, [sp, #1512]
Lloh1811:
	adrp	x8, l__unnamed_cfstring_.391@PAGE
Lloh1812:
	add	x8, x8, l__unnamed_cfstring_.391@PAGEOFF
	str	x8, [sp, #1312]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	mov	w8, #5                          ; =0x5
	csinc	w2, w8, wzr, eq
Ltmp1040:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #752]                  ; 8-byte Folded Spill
Ltmp1041:
; %bb.39:
	ldr	x8, [sp, #752]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh1813:
	adrp	x8, l__unnamed_cfstring_.394@PAGE
Lloh1814:
	add	x8, x8, l__unnamed_cfstring_.394@PAGEOFF
	str	x8, [sp, #1320]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	x8, [sp, #744]                  ; 8-byte Folded Reload
	ucvtf	d0, x8
Ltmp1042:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #744]                  ; 8-byte Folded Spill
Ltmp1043:
; %bb.40:
	add	x19, sp, #1472
	ldr	x8, [sp, #744]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh1815:
	adrp	x8, l__unnamed_cfstring_.397@PAGE
Lloh1816:
	add	x8, x8, l__unnamed_cfstring_.397@PAGEOFF
	str	x8, [sp, #1328]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	x8, [sp, #736]                  ; 8-byte Folded Reload
	ucvtf	d0, x8
Ltmp1044:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #736]                  ; 8-byte Folded Spill
Ltmp1045:
; %bb.41:
	ldr	x8, [sp, #736]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh1817:
	adrp	x8, l__unnamed_cfstring_.400@PAGE
Lloh1818:
	add	x8, x8, l__unnamed_cfstring_.400@PAGEOFF
	str	x8, [sp, #1336]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1046:
	mov	x1, x27
	mov.16b	v0, v14
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #728]                  ; 8-byte Folded Spill
Ltmp1047:
; %bb.42:
	add	x19, sp, #1472
	ldr	x8, [sp, #728]                  ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh1819:
	adrp	x8, l__unnamed_cfstring_.403@PAGE
Lloh1820:
	add	x8, x8, l__unnamed_cfstring_.403@PAGEOFF
	str	x8, [sp, #1344]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1048:
	mov	x1, x27
	ldr	d0, [sp, #720]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #720]                  ; 8-byte Folded Spill
Ltmp1049:
; %bb.43:
	ldr	x8, [sp, #720]                  ; 8-byte Folded Reload
	stur	x8, [x19, #80]
Lloh1821:
	adrp	x8, l__unnamed_cfstring_.406@PAGE
Lloh1822:
	add	x8, x8, l__unnamed_cfstring_.406@PAGEOFF
	str	x8, [sp, #1352]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1050:
	mov	x1, x27
	ldr	d0, [sp, #712]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #712]                  ; 8-byte Folded Spill
Ltmp1051:
; %bb.44:
	add	x19, sp, #1472
	ldr	x8, [sp, #712]                  ; 8-byte Folded Reload
	stur	x8, [x19, #88]
Lloh1823:
	adrp	x8, l__unnamed_cfstring_.409@PAGE
Lloh1824:
	add	x8, x8, l__unnamed_cfstring_.409@PAGEOFF
	str	x8, [sp, #1360]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1052:
	mov	x1, x27
	ldr	d0, [sp, #704]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #704]                  ; 8-byte Folded Spill
Ltmp1053:
; %bb.45:
	ldr	x8, [sp, #704]                  ; 8-byte Folded Reload
	stur	x8, [x19, #96]
Lloh1825:
	adrp	x8, l__unnamed_cfstring_.412@PAGE
Lloh1826:
	add	x8, x8, l__unnamed_cfstring_.412@PAGEOFF
	str	x8, [sp, #1368]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1054:
	mov	x1, x27
	ldr	d0, [sp, #696]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #696]                  ; 8-byte Folded Spill
Ltmp1055:
; %bb.46:
	add	x19, sp, #1472
	ldr	x8, [sp, #696]                  ; 8-byte Folded Reload
	stur	x8, [x19, #104]
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
Lloh1827:
	adrp	x9, _gDisplayLink@PAGE
Lloh1828:
	ldr	x9, [x9, _gDisplayLink@PAGEOFF]
	cmp	x9, #0
Lloh1829:
	adrp	x9, l__unnamed_cfstring_.205@PAGE
Lloh1830:
	add	x9, x9, l__unnamed_cfstring_.205@PAGEOFF
Lloh1831:
	adrp	x10, l__unnamed_cfstring_.208@PAGE
Lloh1832:
	add	x10, x10, l__unnamed_cfstring_.208@PAGEOFF
	csel	x9, x10, x9, eq
	cmp	w8, #0
Lloh1833:
	adrp	x8, l__unnamed_cfstring_.202@PAGE
Lloh1834:
	add	x8, x8, l__unnamed_cfstring_.202@PAGEOFF
	csel	x8, x8, x9, ne
	str	x8, [sp, #1584]
Lloh1835:
	adrp	x8, l__unnamed_cfstring_.199@PAGE
Lloh1836:
	add	x8, x8, l__unnamed_cfstring_.199@PAGEOFF
	str	x8, [sp, #1376]
Lloh1837:
	adrp	x8, l__unnamed_cfstring_.211@PAGE
Lloh1838:
	add	x8, x8, l__unnamed_cfstring_.211@PAGEOFF
	str	x8, [sp, #1384]
Lloh1839:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1840:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh1841:
	adrp	x9, _gDriverReason@PAGE
Lloh1842:
	add	x9, x9, _gDriverReason@PAGEOFF
	ldrb	w8, [x9]
	cmp	w8, #0
Lloh1843:
	adrp	x8, l_.str.212@PAGE
Lloh1844:
	add	x8, x8, l_.str.212@PAGEOFF
	csel	x2, x8, x9, eq
Ltmp1056:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #688]                  ; 8-byte Folded Spill
Ltmp1057:
; %bb.47:
	ldr	x8, [sp, #688]                  ; 8-byte Folded Reload
	stur	x8, [x19, #120]
Lloh1845:
	adrp	x8, l__unnamed_cfstring_.215@PAGE
Lloh1846:
	add	x8, x8, l__unnamed_cfstring_.215@PAGEOFF
	str	x8, [sp, #1392]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1058:
	mov	x1, x23
	ldr	w2, [sp, #888]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #888]                  ; 8-byte Folded Spill
Ltmp1059:
; %bb.48:
	add	x19, sp, #1472
	ldr	x8, [sp, #888]                  ; 8-byte Folded Reload
	stur	x8, [x19, #128]
Lloh1847:
	adrp	x8, l__unnamed_cfstring_.221@PAGE
Lloh1848:
	add	x8, x8, l__unnamed_cfstring_.221@PAGEOFF
	str	x8, [sp, #1400]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1060:
	mov	x1, x23
	ldr	w2, [sp, #880]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #880]                  ; 8-byte Folded Spill
Ltmp1061:
; %bb.49:
	ldr	x8, [sp, #880]                  ; 8-byte Folded Reload
	stur	x8, [x19, #136]
Lloh1849:
	adrp	x8, l__unnamed_cfstring_.224@PAGE
Lloh1850:
	add	x8, x8, l__unnamed_cfstring_.224@PAGEOFF
	str	x8, [sp, #1408]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1062:
	mov	x1, x23
	ldr	w2, [sp, #872]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #872]                  ; 8-byte Folded Spill
Ltmp1063:
; %bb.50:
	add	x19, sp, #1472
	ldr	x8, [sp, #872]                  ; 8-byte Folded Reload
	stur	x8, [x19, #144]
Lloh1851:
	adrp	x8, l__unnamed_cfstring_.227@PAGE
Lloh1852:
	add	x8, x8, l__unnamed_cfstring_.227@PAGEOFF
	str	x8, [sp, #1416]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1064:
	mov	x1, x23
	ldr	w2, [sp, #864]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #864]                  ; 8-byte Folded Spill
Ltmp1065:
; %bb.51:
	ldr	x8, [sp, #864]                  ; 8-byte Folded Reload
	stur	x8, [x19, #152]
Lloh1853:
	adrp	x8, l__unnamed_cfstring_.415@PAGE
Lloh1854:
	add	x8, x8, l__unnamed_cfstring_.415@PAGEOFF
	str	x8, [sp, #1424]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1066:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #672]                  ; 8-byte Folded Spill
Ltmp1067:
; %bb.52:
	add	x19, sp, #1472
	ldr	x8, [sp, #672]                  ; 8-byte Folded Reload
	stur	x8, [x19, #160]
Lloh1855:
	adrp	x8, l__unnamed_cfstring_.418@PAGE
Lloh1856:
	add	x8, x8, l__unnamed_cfstring_.418@PAGEOFF
	str	x8, [sp, #1432]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1068:
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #664]                  ; 8-byte Folded Spill
Ltmp1069:
; %bb.53:
	ldr	x8, [sp, #664]                  ; 8-byte Folded Reload
	stur	x8, [x19, #168]
	str	x22, [sp, #1440]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1070:
	mov	x1, x27
	mov.16b	v0, v13
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #656]                  ; 8-byte Folded Spill
Ltmp1071:
; %bb.54:
	add	x19, sp, #1472
	ldr	x8, [sp, #656]                  ; 8-byte Folded Reload
	stur	x8, [x19, #176]
	str	x21, [sp, #1448]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1072:
	mov	x1, x27
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #648]                  ; 8-byte Folded Spill
Ltmp1073:
; %bb.55:
	ldr	x8, [sp, #648]                  ; 8-byte Folded Reload
	stur	x8, [x19, #184]
Lloh1857:
	adrp	x8, l__unnamed_cfstring_.333@PAGE
Lloh1858:
	add	x8, x8, l__unnamed_cfstring_.333@PAGEOFF
	str	x8, [sp, #1456]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1074:
	mov	x1, x27
	mov.16b	v0, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #640]                  ; 8-byte Folded Spill
Ltmp1075:
; %bb.56:
	add	x19, sp, #1472
	ldr	x8, [sp, #640]                  ; 8-byte Folded Reload
	stur	x8, [x19, #192]
Lloh1859:
	adrp	x8, l__unnamed_cfstring_.421@PAGE
Lloh1860:
	add	x8, x8, l__unnamed_cfstring_.421@PAGEOFF
	str	x8, [sp, #1464]
Lloh1861:
	adrp	x8, l__unnamed_cfstring_.424@PAGE
Lloh1862:
	add	x8, x8, l__unnamed_cfstring_.424@PAGEOFF
	str	x8, [sp, #1232]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1863:
	adrp	x8, _gFontCount@PAGE
Lloh1864:
	ldr	w2, [x8, _gFontCount@PAGEOFF]
Ltmp1076:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #632]                  ; 8-byte Folded Spill
Ltmp1077:
; %bb.57:
	ldr	x8, [sp, #632]                  ; 8-byte Folded Reload
	str	x8, [sp, #1248]
Lloh1865:
	adrp	x8, l__unnamed_cfstring_.427@PAGE
Lloh1866:
	add	x8, x8, l__unnamed_cfstring_.427@PAGEOFF
	str	x8, [sp, #1240]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1867:
	adrp	x8, _gLineCount@PAGE
Lloh1868:
	ldr	w2, [x8, _gLineCount@PAGEOFF]
Ltmp1078:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #624]                  ; 8-byte Folded Spill
Ltmp1079:
; %bb.58:
	add	x8, sp, #1248
	ldr	x9, [sp, #624]                  ; 8-byte Folded Reload
	stur	x9, [x8, #8]
Lloh1869:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh1870:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Ltmp1080:
	add	x2, sp, #1248
	add	x3, sp, #1232
	ldr	x1, [sp, #928]                  ; 8-byte Folded Reload
	mov	w4, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #616]                  ; 8-byte Folded Spill
Ltmp1081:
; %bb.59:
	ldr	x8, [sp, #616]                  ; 8-byte Folded Reload
	stur	x8, [x19, #200]
Lloh1871:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh1872:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Ltmp1082:
	add	x2, sp, #1472
	add	x3, sp, #1264
	ldr	x1, [sp, #928]                  ; 8-byte Folded Reload
	mov	w4, #26                         ; =0x1a
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #608]                  ; 8-byte Folded Spill
Ltmp1083:
; %bb.60:
	add	x8, sp, #2344
	ldr	x9, [sp, #608]                  ; 8-byte Folded Reload
	str	x9, [x8, #432]
Lloh1873:
	adrp	x8, l__unnamed_cfstring_.430@PAGE
Lloh1874:
	add	x8, x8, l__unnamed_cfstring_.430@PAGEOFF
	str	x8, [sp, #2200]
Lloh1875:
	adrp	x8, l__unnamed_cfstring_.433@PAGE
Lloh1876:
	add	x8, x8, l__unnamed_cfstring_.433@PAGEOFF
	str	x8, [sp, #1136]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1877:
	adrp	x8, _gViewW@PAGE
Lloh1878:
	ldr	d0, [x8, _gViewW@PAGEOFF]
Ltmp1084:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #600]                  ; 8-byte Folded Spill
Ltmp1085:
; %bb.61:
	ldr	x8, [sp, #600]                  ; 8-byte Folded Reload
	str	x8, [sp, #1184]
Lloh1879:
	adrp	x8, l__unnamed_cfstring_.436@PAGE
Lloh1880:
	add	x8, x8, l__unnamed_cfstring_.436@PAGEOFF
	str	x8, [sp, #1144]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1881:
	adrp	x8, _gViewH@PAGE
Lloh1882:
	ldr	d0, [x8, _gViewH@PAGEOFF]
Ltmp1086:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #584]                  ; 8-byte Folded Spill
Ltmp1087:
; %bb.62:
	add	x19, sp, #1184
	ldr	x8, [sp, #584]                  ; 8-byte Folded Reload
	stur	x8, [x19, #8]
Lloh1883:
	adrp	x8, l__unnamed_cfstring_.439@PAGE
Lloh1884:
	add	x8, x8, l__unnamed_cfstring_.439@PAGEOFF
	str	x8, [sp, #1152]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1885:
	adrp	x8, _gDpr@PAGE
Lloh1886:
	ldr	d0, [x8, _gDpr@PAGEOFF]
Ltmp1088:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #568]                  ; 8-byte Folded Spill
Ltmp1089:
; %bb.63:
	ldr	x8, [sp, #568]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1887:
	adrp	x8, l__unnamed_cfstring_.442@PAGE
Lloh1888:
	add	x8, x8, l__unnamed_cfstring_.442@PAGEOFF
	str	x8, [sp, #1160]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1090:
	movi.2d	v0, #0000000000000000
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #552]                  ; 8-byte Folded Spill
Ltmp1091:
; %bb.64:
	add	x19, sp, #1184
	ldr	x8, [sp, #552]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1889:
	adrp	x8, l__unnamed_cfstring_.445@PAGE
Lloh1890:
	add	x8, x8, l__unnamed_cfstring_.445@PAGEOFF
	str	x8, [sp, #1168]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1092:
	movi.2d	v0, #0000000000000000
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #536]                  ; 8-byte Folded Spill
Ltmp1093:
; %bb.65:
	ldr	x8, [sp, #536]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh1891:
	adrp	x8, l__unnamed_cfstring_.448@PAGE
Lloh1892:
	add	x8, x8, l__unnamed_cfstring_.448@PAGEOFF
	str	x8, [sp, #1176]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1893:
	adrp	x8, _gVH@PAGE
Lloh1894:
	ldr	d0, [x8, _gVH@PAGEOFF]
Ltmp1094:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #520]                  ; 8-byte Folded Spill
Ltmp1095:
; %bb.66:
	add	x8, sp, #1184
	ldr	x9, [sp, #520]                  ; 8-byte Folded Reload
	stur	x9, [x8, #40]
Lloh1895:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh1896:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Ltmp1096:
	add	x2, sp, #1184
	add	x3, sp, #1136
	ldr	x1, [sp, #928]                  ; 8-byte Folded Reload
	mov	w4, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #504]                  ; 8-byte Folded Spill
Ltmp1097:
; %bb.67:
	add	x8, sp, #2344
	ldr	x9, [sp, #504]                  ; 8-byte Folded Reload
	str	x9, [x8, #440]
Lloh1897:
	adrp	x8, l__unnamed_cfstring_.451@PAGE
Lloh1898:
	add	x8, x8, l__unnamed_cfstring_.451@PAGEOFF
	str	x8, [sp, #2208]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1899:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.453@PAGE
Lloh1900:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.453@PAGEOFF]
Ltmp1098:
	mov	x1, x19
	ldr	x2, [sp, #488]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #488]                  ; 8-byte Folded Spill
Ltmp1099:
; %bb.68:
	add	x20, sp, #2344
	ldp	x2, x8, [sp, #480]              ; 16-byte Folded Reload
	str	x8, [x20, #448]
Lloh1901:
	adrp	x8, l__unnamed_cfstring_.456@PAGE
Lloh1902:
	add	x8, x8, l__unnamed_cfstring_.456@PAGEOFF
	str	x8, [sp, #2216]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1100:
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #480]                  ; 8-byte Folded Spill
Ltmp1101:
; %bb.69:
	ldr	x8, [sp, #480]                  ; 8-byte Folded Reload
	str	x8, [x20, #456]
Lloh1903:
	adrp	x8, l__unnamed_cfstring_.459@PAGE
Lloh1904:
	add	x8, x8, l__unnamed_cfstring_.459@PAGEOFF
	str	x8, [sp, #2224]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1102:
	mov	x1, x27
	mov.16b	v0, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #472]                  ; 8-byte Folded Spill
Ltmp1103:
; %bb.70:
	add	x20, sp, #2344
	ldr	x8, [sp, #472]                  ; 8-byte Folded Reload
	str	x8, [x20, #464]
Lloh1905:
	adrp	x8, l__unnamed_cfstring_.462@PAGE
Lloh1906:
	add	x8, x8, l__unnamed_cfstring_.462@PAGEOFF
	str	x8, [sp, #2232]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1104:
	mov	x1, x27
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #464]                  ; 8-byte Folded Spill
Ltmp1105:
; %bb.71:
	ldr	x8, [sp, #464]                  ; 8-byte Folded Reload
	str	x8, [x20, #472]
Lloh1907:
	adrp	x8, l__unnamed_cfstring_.465@PAGE
Lloh1908:
	add	x8, x8, l__unnamed_cfstring_.465@PAGEOFF
	str	x8, [sp, #2240]
Lloh1909:
	adrp	x20, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1910:
	add	x20, x20, l__unnamed_nsconstantintegernumber_@PAGEOFF
	ldr	d0, [sp, #840]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	b.le	LBB35_73
; %bb.72:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	fsub	d0, d8, d0
Lloh1911:
	adrp	x8, lCPI35_0@PAGE
Lloh1912:
	ldr	d1, [x8, lCPI35_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp1106:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1107:
	b	LBB35_74
LBB35_73:
	mov	x0, x20
LBB35_74:
Lloh1913:
	adrp	x8, l__unnamed_cfstring_.468@PAGE
Lloh1914:
	add	x8, x8, l__unnamed_cfstring_.468@PAGEOFF
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #2824]
	str	x20, [sp, #2832]
Lloh1915:
	adrp	x9, l__unnamed_cfstring_.471@PAGE
Lloh1916:
	add	x9, x9, l__unnamed_cfstring_.471@PAGEOFF
	str	x8, [sp, #2248]
	str	x9, [sp, #2256]
	ldr	x8, [sp, #344]                  ; 8-byte Folded Reload
	cmp	x8, #0
Lloh1917:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1918:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	csel	x8, x9, x8, eq
	str	x8, [sp, #2840]
Lloh1919:
	adrp	x8, l__unnamed_cfstring_.474@PAGE
Lloh1920:
	add	x8, x8, l__unnamed_cfstring_.474@PAGEOFF
	str	x8, [sp, #2264]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1108:
	mov	x1, x23
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #456]                  ; 8-byte Folded Spill
Ltmp1109:
; %bb.75:
	add	x20, sp, #2344
	ldr	x8, [sp, #456]                  ; 8-byte Folded Reload
	str	x8, [x20, #504]
Lloh1921:
	adrp	x8, l__unnamed_cfstring_.477@PAGE
Lloh1922:
	add	x8, x8, l__unnamed_cfstring_.477@PAGEOFF
	str	x8, [sp, #2272]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1110:
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #448]                  ; 8-byte Folded Spill
Ltmp1111:
; %bb.76:
	add	x8, x20, #512
	ldr	x9, [sp, #448]                  ; 8-byte Folded Reload
	str	x9, [x8]
Lloh1923:
	adrp	x8, l__unnamed_cfstring_.480@PAGE
Lloh1924:
	add	x8, x8, l__unnamed_cfstring_.480@PAGEOFF
	str	x8, [sp, #2280]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1112:
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]                  ; 8-byte Folded Spill
Ltmp1113:
; %bb.77:
	add	x19, sp, #2344
	add	x8, x19, #520
	ldp	x2, x9, [sp, #432]              ; 16-byte Folded Reload
	str	x9, [x8]
Lloh1925:
	adrp	x8, l__unnamed_cfstring_.483@PAGE
Lloh1926:
	add	x8, x8, l__unnamed_cfstring_.483@PAGEOFF
	str	x8, [sp, #2288]
Lloh1927:
	adrp	x8, l__unnamed_nsconstantdoublenumber_@PAGE
Lloh1928:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_@PAGEOFF
	str	x8, [sp, #2872]
Lloh1929:
	adrp	x8, l__unnamed_cfstring_.486@PAGE
Lloh1930:
	add	x8, x8, l__unnamed_cfstring_.486@PAGEOFF
	str	x8, [sp, #2296]
Lloh1931:
	adrp	x8, l__unnamed_nsconstantdoublenumber_.488@PAGE
Lloh1932:
	add	x8, x8, l__unnamed_nsconstantdoublenumber_.488@PAGEOFF
	str	x8, [sp, #2880]
Lloh1933:
	adrp	x8, l__unnamed_cfstring_.491@PAGE
Lloh1934:
	add	x8, x8, l__unnamed_cfstring_.491@PAGEOFF
	str	x8, [sp, #2304]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1935:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.493@PAGE
Lloh1936:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.493@PAGEOFF]
Ltmp1114:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #432]                  ; 8-byte Folded Spill
Ltmp1115:
; %bb.78:
	add	x8, x19, #544
	ldr	x9, [sp, #432]                  ; 8-byte Folded Reload
	str	x9, [x8]
Lloh1937:
	adrp	x8, l__unnamed_cfstring_.496@PAGE
Lloh1938:
	add	x8, x8, l__unnamed_cfstring_.496@PAGEOFF
	str	x8, [sp, #2312]
	ldr	d0, [sp, #912]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	b.le	LBB35_80
; %bb.79:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	fsub	d0, d8, d0
Lloh1939:
	adrp	x8, lCPI35_0@PAGE
Lloh1940:
	ldr	d1, [x8, lCPI35_0@PAGEOFF]
	fmul	d0, d0, d1
Ltmp1116:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1117:
	b	LBB35_81
LBB35_80:
Lloh1941:
	adrp	x0, l__unnamed_nsconstantintegernumber_@PAGE
Lloh1942:
	add	x0, x0, l__unnamed_nsconstantintegernumber_@PAGEOFF
LBB35_81:
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #2896]
Lloh1943:
	adrp	x8, l__unnamed_cfstring_.499@PAGE
Lloh1944:
	add	x8, x8, l__unnamed_cfstring_.499@PAGEOFF
	str	x8, [sp, #2320]
Lloh1945:
	adrp	x8, _gLastError@PAGE
Lloh1946:
	ldr	x8, [x8, _gLastError@PAGEOFF]
	cmp	x8, #0
Lloh1947:
	adrp	x9, l__unnamed_cfstring_.60@PAGE
Lloh1948:
	add	x9, x9, l__unnamed_cfstring_.60@PAGEOFF
	csel	x8, x9, x8, eq
Lloh1949:
	adrp	x9, l__unnamed_cfstring_.502@PAGE
Lloh1950:
	add	x9, x9, l__unnamed_cfstring_.502@PAGEOFF
	str	x8, [sp, #2904]
	str	x9, [sp, #2328]
Lloh1951:
	adrp	x8, l__unnamed_cfstring_.148@PAGE
Lloh1952:
	add	x8, x8, l__unnamed_cfstring_.148@PAGEOFF
	str	x8, [sp, #960]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1118:
	mov	x1, x23
	ldr	w2, [sp, #856]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #856]                  ; 8-byte Folded Spill
Ltmp1119:
; %bb.82:
Lloh1953:
	adrp	x8, l__unnamed_cfstring_.151@PAGE
Lloh1954:
	add	x8, x8, l__unnamed_cfstring_.151@PAGEOFF
	ldr	x9, [sp, #856]                  ; 8-byte Folded Reload
	str	x9, [sp, #1048]
	str	x8, [sp, #968]
Lloh1955:
	adrp	x8, _gRotationSource@PAGE
Lloh1956:
	ldr	w8, [x8, _gRotationSource@PAGEOFF]
	sub	w8, w8, #1
	cmp	w8, #4
	b.hi	LBB35_84
; %bb.83:
Lloh1957:
	adrp	x9, l_switch.table.script_canvas_status@PAGE
Lloh1958:
	add	x9, x9, l_switch.table.script_canvas_status@PAGEOFF
	ldr	x8, [x9, w8, uxtw #3]
	b	LBB35_85
LBB35_84:
Lloh1959:
	adrp	x8, l__unnamed_cfstring_.208@PAGE
Lloh1960:
	add	x8, x8, l__unnamed_cfstring_.208@PAGEOFF
LBB35_85:
	str	x8, [sp, #1056]
Lloh1961:
	adrp	x8, l__unnamed_cfstring_.130@PAGE
Lloh1962:
	add	x8, x8, l__unnamed_cfstring_.130@PAGEOFF
	str	x8, [sp, #976]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1963:
	adrp	x8, _gDevOrientRaw@PAGE
Lloh1964:
	ldr	w2, [x8, _gDevOrientRaw@PAGEOFF]
Ltmp1120:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #424]                  ; 8-byte Folded Spill
Ltmp1121:
; %bb.86:
	add	x19, sp, #1048
	ldr	x8, [sp, #424]                  ; 8-byte Folded Reload
	stur	x8, [x19, #16]
Lloh1965:
	adrp	x8, l__unnamed_cfstring_.136@PAGE
Lloh1966:
	add	x8, x8, l__unnamed_cfstring_.136@PAGEOFF
	str	x8, [sp, #984]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1967:
	adrp	x8, _gStatusBarOrientRaw@PAGE
Lloh1968:
	ldr	w2, [x8, _gStatusBarOrientRaw@PAGEOFF]
Ltmp1122:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #416]                  ; 8-byte Folded Spill
Ltmp1123:
; %bb.87:
	ldr	x8, [sp, #416]                  ; 8-byte Folded Reload
	stur	x8, [x19, #24]
Lloh1969:
	adrp	x8, l__unnamed_cfstring_.139@PAGE
Lloh1970:
	add	x8, x8, l__unnamed_cfstring_.139@PAGEOFF
	str	x8, [sp, #992]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1971:
	adrp	x8, _gSceneOrientRaw@PAGE
Lloh1972:
	ldr	w2, [x8, _gSceneOrientRaw@PAGEOFF]
Ltmp1124:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]                  ; 8-byte Folded Spill
Ltmp1125:
; %bb.88:
	add	x19, sp, #1048
	ldr	x8, [sp, #408]                  ; 8-byte Folded Reload
	stur	x8, [x19, #32]
Lloh1973:
	adrp	x8, l__unnamed_cfstring_.142@PAGE
Lloh1974:
	add	x8, x8, l__unnamed_cfstring_.142@PAGEOFF
	str	x8, [sp, #1000]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1975:
	adrp	x8, _gActiveOrientRaw@PAGE
Lloh1976:
	ldr	w2, [x8, _gActiveOrientRaw@PAGEOFF]
Ltmp1126:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]                  ; 8-byte Folded Spill
Ltmp1127:
; %bb.89:
	ldr	x8, [sp, #400]                  ; 8-byte Folded Reload
	stur	x8, [x19, #40]
Lloh1977:
	adrp	x8, l__unnamed_cfstring_.145@PAGE
Lloh1978:
	add	x8, x8, l__unnamed_cfstring_.145@PAGEOFF
	str	x8, [sp, #1008]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh1979:
	adrp	x8, _gFbsOrientRaw@PAGE
Lloh1980:
	ldr	w2, [x8, _gFbsOrientRaw@PAGEOFF]
Ltmp1128:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
Ltmp1129:
; %bb.90:
	add	x19, sp, #1048
	ldr	x8, [sp, #392]                  ; 8-byte Folded Reload
	stur	x8, [x19, #48]
Lloh1981:
	adrp	x8, l__unnamed_cfstring_.154@PAGE
Lloh1982:
	add	x8, x8, l__unnamed_cfstring_.154@PAGEOFF
	str	x8, [sp, #1016]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	d0, [sp, #944]
Ltmp1130:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #384]                  ; 8-byte Folded Spill
Ltmp1131:
; %bb.91:
	ldr	x8, [sp, #384]                  ; 8-byte Folded Reload
	stur	x8, [x19, #56]
Lloh1983:
	adrp	x8, l__unnamed_cfstring_.159@PAGE
Lloh1984:
	add	x8, x8, l__unnamed_cfstring_.159@PAGEOFF
	str	x8, [sp, #1024]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	d0, [sp, #936]
Ltmp1132:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
Ltmp1133:
; %bb.92:
	add	x19, sp, #1048
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	stur	x8, [x19, #64]
Lloh1985:
	adrp	x8, l__unnamed_cfstring_.162@PAGE
Lloh1986:
	add	x8, x8, l__unnamed_cfstring_.162@PAGEOFF
	str	x8, [sp, #1032]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1134:
	mov	x1, x23
	ldr	w2, [sp, #368]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
Ltmp1135:
; %bb.93:
	ldr	x8, [sp, #368]                  ; 8-byte Folded Reload
	stur	x8, [x19, #72]
Lloh1987:
	adrp	x8, l__unnamed_cfstring_.165@PAGE
Lloh1988:
	add	x8, x8, l__unnamed_cfstring_.165@PAGEOFF
	str	x8, [sp, #1040]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1136:
	mov	x1, x23
	ldr	w2, [sp, #360]                  ; 4-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
Ltmp1137:
; %bb.94:
	add	x8, sp, #1048
	ldr	x9, [sp, #360]                  ; 8-byte Folded Reload
	stur	x9, [x8, #80]
Lloh1989:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh1990:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Ltmp1138:
	add	x2, sp, #1048
	add	x3, sp, #960
	ldr	x1, [sp, #928]                  ; 8-byte Folded Reload
	mov	w4, #11                         ; =0xb
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
Ltmp1139:
; %bb.95:
Lloh1991:
	adrp	x8, l__unnamed_cfstring_.505@PAGE
Lloh1992:
	add	x8, x8, l__unnamed_cfstring_.505@PAGEOFF
	ldr	x9, [sp, #352]                  ; 8-byte Folded Reload
	str	x9, [sp, #2912]
	str	x8, [sp, #2336]
	adrp	x24, _gWin@PAGE
	ldr	x0, [x24, _gWin@PAGEOFF]
Lloh1993:
	adrp	x28, ___NSDictionary0__struct@GOTPAGE
Lloh1994:
	ldr	x28, [x28, ___NSDictionary0__struct@GOTPAGEOFF]
	cbz	x0, LBB35_129
; %bb.96:
Lloh1995:
	adrp	x8, _gRoot@PAGE
Lloh1996:
	ldr	x8, [x8, _gRoot@PAGEOFF]
	ldr	d0, [sp, #912]                  ; 8-byte Folded Reload
	cbz	x8, LBB35_130
; %bb.97:
Ltmp1140:
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp1141:
; %bb.98:
	ldr	x0, [x24, _gWin@PAGEOFF]
	str	xzr, [sp, #952]
Ltmp1143:
	add	x1, sp, #952
	bl	_sc_probe_remote_hit_test
Ltmp1144:
; %bb.99:
	mov	x21, x0
	ldr	x0, [sp, #952]
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_retain
	ldr	x20, [x24, _gWin@PAGEOFF]
	adrp	x19, _gBounds.0@PAGE
	ldr	d0, [x19, _gBounds.0@PAGEOFF]
	adrp	x22, _gBounds.1@PAGE
	ldr	d1, [x22, _gBounds.1@PAGEOFF]
	adrp	x28, _gBounds.2@PAGE
	ldr	d2, [x28, _gBounds.2@PAGEOFF]
	adrp	x25, _gBounds.3@PAGE
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
Ltmp1146:
	bl	_CGRectGetMidX
Ltmp1147:
; %bb.100:
	mov.16b	v8, v0
	ldr	d0, [x19, _gBounds.0@PAGEOFF]
	ldr	d1, [x22, _gBounds.1@PAGEOFF]
	ldr	d2, [x28, _gBounds.2@PAGEOFF]
	ldr	d3, [x25, _gBounds.3@PAGEOFF]
Ltmp1148:
	bl	_CGRectGetMidY
Ltmp1149:
; %bb.101:
	mov.16b	v1, v0
Lloh1997:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1048@PAGE
Lloh1998:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1048@PAGEOFF]
Ltmp1150:
	mov	x0, x20
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1151:
; %bb.102:
	cmp	x0, #0
	cset	w19, eq
Ltmp1153:
	bl	_objc_release
Ltmp1154:
LBB35_103:
Lloh1999:
	adrp	x8, l__unnamed_cfstring_.1256@PAGE
Lloh2000:
	add	x8, x8, l__unnamed_cfstring_.1256@PAGEOFF
	str	x8, [sp, #2928]
Lloh2001:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2002:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x0, LBB35_105
; %bb.104:
Lloh2003:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh2004:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp1155:
	bl	_objc_msgSend
Ltmp1156:
LBB35_105:
Lloh2005:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh2006:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp1157:
	str	x0, [sp]
Lloh2007:
	adrp	x2, l__unnamed_cfstring_.1259@PAGE
Lloh2008:
	add	x2, x2, l__unnamed_cfstring_.1259@PAGEOFF
	mov	x0, x20
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp1158:
; %bb.106:
Lloh2009:
	adrp	x8, l__unnamed_cfstring_.1262@PAGE
Lloh2010:
	add	x8, x8, l__unnamed_cfstring_.1262@PAGEOFF
Lloh2011:
	adrp	x9, _gWinIsPassive@PAGE
	ldrb	w2, [x9, _gWinIsPassive@PAGEOFF]
Lloh2012:
	adrp	x9, l__unnamed_cfstring_.1265@PAGE
Lloh2013:
	add	x9, x9, l__unnamed_cfstring_.1265@PAGEOFF
Lloh2014:
	adrp	x10, l__unnamed_cfstring_.972@PAGE
Lloh2015:
	add	x10, x10, l__unnamed_cfstring_.972@PAGEOFF
	cmp	w2, #0
	csel	x9, x10, x9, ne
Lloh2016:
	adrp	x10, _gWinRemoteClass@PAGE
Lloh2017:
	ldr	x10, [x10, _gWinRemoteClass@PAGEOFF]
	cmp	x10, #0
	csel	x9, x9, x10, eq
	ldr	x10, [sp, #24]                  ; 8-byte Folded Reload
	str	x10, [sp, #3040]
	str	x9, [sp, #3048]
Lloh2018:
	adrp	x9, l__unnamed_cfstring_.1268@PAGE
Lloh2019:
	add	x9, x9, l__unnamed_cfstring_.1268@PAGEOFF
	str	x8, [sp, #2936]
	str	x9, [sp, #2944]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1159:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Ltmp1160:
; %bb.107:
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	str	x8, [sp, #3056]
Lloh2020:
	adrp	x8, l__unnamed_cfstring_.1271@PAGE
Lloh2021:
	add	x8, x8, l__unnamed_cfstring_.1271@PAGEOFF
	str	x8, [sp, #2952]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	adrp	x8, _gWinForcedHitTestNil@PAGE
	ldrb	w2, [x8, _gWinForcedHitTestNil@PAGEOFF]
Ltmp1161:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1162:
; %bb.108:
	mov	x22, x0
	str	x0, [sp, #3064]
Lloh2022:
	adrp	x8, l__unnamed_cfstring_.1274@PAGE
Lloh2023:
	add	x8, x8, l__unnamed_cfstring_.1274@PAGEOFF
	str	x8, [sp, #2960]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1163:
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1164:
; %bb.109:
	mov	x21, x0
	str	x0, [sp, #3072]
Lloh2024:
	adrp	x8, l__unnamed_cfstring_.1277@PAGE
Lloh2025:
	add	x8, x8, l__unnamed_cfstring_.1277@PAGEOFF
	str	x8, [sp, #2968]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Ltmp1165:
	mov	x1, x23
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1166:
; %bb.110:
	mov	x19, x0
Lloh2026:
	adrp	x8, l__unnamed_cfstring_.1280@PAGE
Lloh2027:
	add	x8, x8, l__unnamed_cfstring_.1280@PAGEOFF
Lloh2028:
	adrp	x9, l__unnamed_cfstring_.1041@PAGE
Lloh2029:
	add	x9, x9, l__unnamed_cfstring_.1041@PAGEOFF
	ldr	x10, [sp, #8]                   ; 8-byte Folded Reload
	cmp	x10, #0
	csel	x9, x9, x10, eq
Lloh2030:
	adrp	x10, l__unnamed_cfstring_.1283@PAGE
Lloh2031:
	add	x10, x10, l__unnamed_cfstring_.1283@PAGEOFF
	str	x0, [sp, #3080]
	str	x9, [sp, #3088]
	str	x8, [sp, #2976]
	str	x10, [sp, #2984]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	adrp	x8, _gWinHasIgnoresHitTestIvar@PAGE
	ldrb	w2, [x8, _gWinHasIgnoresHitTestIvar@PAGEOFF]
Ltmp1167:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1168:
; %bb.111:
	mov	x23, x0
Lloh2032:
	adrp	x8, l__unnamed_cfstring_.1286@PAGE
Lloh2033:
	add	x8, x8, l__unnamed_cfstring_.1286@PAGEOFF
	str	x0, [sp, #3096]
	str	x8, [sp, #2992]
	ldr	x20, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	ldr	x0, [x24, _gWin@PAGEOFF]
Lloh2034:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1288@PAGE
Lloh2035:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1288@PAGEOFF]
Ltmp1169:
	bl	_objc_msgSend
Ltmp1170:
; %bb.112:
	mov	x2, x0
Lloh2036:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1290@PAGE
Lloh2037:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1290@PAGEOFF]
Ltmp1171:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1172:
; %bb.113:
	mov	x25, x0
Lloh2038:
	adrp	x8, l__unnamed_cfstring_.1293@PAGE
Lloh2039:
	add	x8, x8, l__unnamed_cfstring_.1293@PAGEOFF
Lloh2040:
	adrp	x9, l__unnamed_cfstring_.1296@PAGE
Lloh2041:
	add	x9, x9, l__unnamed_cfstring_.1296@PAGEOFF
Lloh2042:
	adrp	x10, l__unnamed_cfstring_.1299@PAGE
Lloh2043:
	add	x10, x10, l__unnamed_cfstring_.1299@PAGEOFF
	str	x0, [sp, #3104]
	str	x9, [sp, #3112]
	str	x8, [sp, #3000]
	str	x10, [sp, #3008]
Lloh2044:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2045:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2046:
	adrp	x8, _gLayerRemote@PAGE
Lloh2047:
	ldr	x8, [x8, _gLayerRemote@PAGEOFF]
Ltmp1173:
	str	x8, [sp]
Lloh2048:
	adrp	x2, l__unnamed_cfstring_.1259@PAGE
Lloh2049:
	add	x2, x2, l__unnamed_cfstring_.1259@PAGEOFF
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1174:
; %bb.114:
	mov	x24, x0
	str	x0, [sp, #3120]
Lloh2050:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh2051:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
	str	x8, [sp, #3128]
Lloh2052:
	adrp	x8, l__unnamed_cfstring_.1302@PAGE
Lloh2053:
	add	x8, x8, l__unnamed_cfstring_.1302@PAGEOFF
Lloh2054:
	adrp	x9, l__unnamed_cfstring_.171@PAGE
Lloh2055:
	add	x9, x9, l__unnamed_cfstring_.171@PAGEOFF
	str	x9, [sp, #3016]
	str	x8, [sp, #3024]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2056:
	adrp	x8, _gBounds.2@PAGE
Lloh2057:
	ldr	d0, [x8, _gBounds.2@PAGEOFF]
Ltmp1175:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1176:
; %bb.115:
	mov	x20, x0
	str	x0, [sp, #3136]
Lloh2058:
	adrp	x8, l__unnamed_cfstring_.1305@PAGE
Lloh2059:
	add	x8, x8, l__unnamed_cfstring_.1305@PAGEOFF
	str	x8, [sp, #3032]
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
Lloh2060:
	adrp	x8, _gBounds.3@PAGE
Lloh2061:
	ldr	d0, [x8, _gBounds.3@PAGEOFF]
Ltmp1177:
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1178:
; %bb.116:
	mov	x27, x0
	str	x0, [sp, #3144]
Lloh2062:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh2063:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Ltmp1179:
	add	x2, sp, #3040
	add	x3, sp, #2928
	ldr	x1, [sp, #928]                  ; 8-byte Folded Reload
	mov	w4, #14                         ; =0xe
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1180:
; %bb.117:
Ltmp1182:
	mov	x28, x0
	mov	x0, x27
	bl	_objc_release
Ltmp1183:
; %bb.118:
Ltmp1184:
	mov	x0, x20
	bl	_objc_release
Ltmp1185:
; %bb.119:
Ltmp1186:
	mov	x0, x24
	bl	_objc_release
Ltmp1187:
; %bb.120:
Ltmp1188:
	mov	x0, x25
	bl	_objc_release
Ltmp1189:
; %bb.121:
Ltmp1190:
	mov	x0, x23
	bl	_objc_release
Ltmp1191:
; %bb.122:
Ltmp1192:
	mov	x0, x19
	bl	_objc_release
Ltmp1193:
; %bb.123:
Ltmp1194:
	mov	x0, x21
	bl	_objc_release
Ltmp1195:
; %bb.124:
Ltmp1196:
	mov	x0, x22
	bl	_objc_release
Ltmp1197:
; %bb.125:
Ltmp1198:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1199:
; %bb.126:
Ltmp1200:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1201:
; %bb.127:
Ltmp1202:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1203:
; %bb.128:
Ltmp1204:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1205:
LBB35_129:
	ldr	d0, [sp, #912]                  ; 8-byte Folded Reload
LBB35_130:
	fcmp	d0, #0.0
	cset	w19, gt
	str	x28, [sp, #2920]
Lloh2064:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh2065:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Ltmp1206:
	add	x2, sp, #2344
	add	x3, sp, #1760
	ldr	x1, [sp, #928]                  ; 8-byte Folded Reload
	mov	w4, #73                         ; =0x49
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1207:
; %bb.131:
Ltmp1208:
	mov	x22, x0
	mov	x0, x28
	bl	_objc_release
Ltmp1209:
; %bb.132:
Ltmp1210:
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1211:
; %bb.133:
Ltmp1212:
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1213:
; %bb.134:
Ltmp1214:
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1215:
; %bb.135:
Ltmp1216:
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1217:
; %bb.136:
Ltmp1218:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1219:
; %bb.137:
Ltmp1220:
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1221:
; %bb.138:
Ltmp1222:
	ldr	x0, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1223:
; %bb.139:
Ltmp1224:
	ldr	x0, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1225:
; %bb.140:
Ltmp1226:
	ldr	x0, [sp, #416]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1227:
; %bb.141:
Ltmp1228:
	ldr	x0, [sp, #424]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1229:
; %bb.142:
Ltmp1230:
	ldr	x0, [sp, #856]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1231:
; %bb.143:
	cbz	w19, LBB35_145
; %bb.144:
Ltmp1232:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1233:
LBB35_145:
	ldr	d0, [sp, #840]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	cset	w19, gt
Ltmp1234:
	ldr	x0, [sp, #432]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1235:
; %bb.146:
Ltmp1236:
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1237:
; %bb.147:
Ltmp1238:
	ldr	x0, [sp, #448]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1239:
; %bb.148:
Ltmp1240:
	ldr	x0, [sp, #456]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1241:
; %bb.149:
	cbz	w19, LBB35_151
; %bb.150:
Ltmp1242:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1243:
LBB35_151:
	ldr	d0, [sp, #848]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	cset	w19, gt
Ltmp1244:
	ldr	x0, [sp, #464]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1245:
; %bb.152:
Ltmp1246:
	ldr	x0, [sp, #472]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1247:
; %bb.153:
Ltmp1248:
	ldr	x0, [sp, #480]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1249:
; %bb.154:
Ltmp1250:
	ldr	x0, [sp, #488]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1251:
; %bb.155:
Ltmp1252:
	ldr	x0, [sp, #504]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1253:
; %bb.156:
Ltmp1254:
	ldr	x0, [sp, #520]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1255:
; %bb.157:
Ltmp1256:
	ldr	x0, [sp, #536]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1257:
; %bb.158:
Ltmp1258:
	ldr	x0, [sp, #552]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1259:
; %bb.159:
Ltmp1260:
	ldr	x0, [sp, #568]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1261:
; %bb.160:
Ltmp1262:
	ldr	x0, [sp, #584]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1263:
; %bb.161:
Ltmp1264:
	ldr	x0, [sp, #600]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1265:
; %bb.162:
Ltmp1266:
	ldr	x0, [sp, #608]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1267:
; %bb.163:
Ltmp1268:
	ldr	x0, [sp, #616]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1269:
; %bb.164:
Ltmp1270:
	ldr	x0, [sp, #624]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1271:
; %bb.165:
Ltmp1272:
	ldr	x0, [sp, #632]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1273:
; %bb.166:
Ltmp1274:
	ldr	x0, [sp, #640]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1275:
; %bb.167:
Ltmp1276:
	ldr	x0, [sp, #648]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1277:
; %bb.168:
Ltmp1278:
	ldr	x0, [sp, #656]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1279:
; %bb.169:
Ltmp1280:
	ldr	x0, [sp, #664]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1281:
; %bb.170:
Ltmp1282:
	ldr	x0, [sp, #672]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1283:
; %bb.171:
Ltmp1284:
	ldr	x0, [sp, #864]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1285:
; %bb.172:
Ltmp1286:
	ldr	x0, [sp, #872]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1287:
; %bb.173:
Ltmp1288:
	ldr	x0, [sp, #880]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1289:
; %bb.174:
Ltmp1290:
	ldr	x0, [sp, #888]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1291:
; %bb.175:
Ltmp1292:
	ldr	x0, [sp, #688]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1293:
; %bb.176:
Ltmp1294:
	ldr	x0, [sp, #696]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1295:
; %bb.177:
Ltmp1296:
	ldr	x0, [sp, #704]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1297:
; %bb.178:
Ltmp1298:
	ldr	x0, [sp, #712]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1299:
; %bb.179:
Ltmp1300:
	ldr	x0, [sp, #720]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1301:
; %bb.180:
Ltmp1302:
	ldr	x0, [sp, #728]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1303:
; %bb.181:
Ltmp1304:
	ldr	x0, [sp, #736]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1305:
; %bb.182:
Ltmp1306:
	ldr	x0, [sp, #744]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1307:
; %bb.183:
Ltmp1308:
	ldr	x0, [sp, #752]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1309:
; %bb.184:
Ltmp1310:
	ldr	x0, [sp, #760]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1311:
; %bb.185:
Ltmp1312:
	ldr	x0, [sp, #896]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1313:
; %bb.186:
Ltmp1314:
	ldr	x0, [sp, #904]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1315:
; %bb.187:
Ltmp1316:
	ldr	x0, [sp, #768]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1317:
; %bb.188:
Ltmp1318:
	ldr	x0, [sp, #776]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1319:
; %bb.189:
Ltmp1320:
	ldr	x0, [sp, #784]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1321:
; %bb.190:
Ltmp1322:
	ldr	x0, [sp, #792]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1323:
; %bb.191:
Ltmp1324:
	ldr	x0, [sp, #800]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1325:
; %bb.192:
Ltmp1326:
	ldr	x0, [sp, #808]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1327:
; %bb.193:
Ltmp1328:
	ldr	x0, [sp, #816]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1329:
; %bb.194:
Ltmp1330:
	ldr	x0, [sp, #824]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1331:
; %bb.195:
Ltmp1332:
	ldr	x0, [sp, #832]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1333:
; %bb.196:
Ltmp1334:
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1335:
; %bb.197:
Ltmp1336:
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1337:
; %bb.198:
Ltmp1338:
	ldr	x0, [sp, #320]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1339:
; %bb.199:
Ltmp1340:
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1341:
; %bb.200:
Ltmp1342:
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1343:
; %bb.201:
Ltmp1344:
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1345:
; %bb.202:
Ltmp1346:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1347:
; %bb.203:
Ltmp1348:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1349:
; %bb.204:
Ltmp1350:
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1351:
; %bb.205:
Ltmp1352:
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1353:
; %bb.206:
Ltmp1354:
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1355:
; %bb.207:
Ltmp1356:
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1357:
; %bb.208:
Ltmp1358:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1359:
; %bb.209:
Ltmp1360:
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1361:
; %bb.210:
Ltmp1362:
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1363:
; %bb.211:
Ltmp1364:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1365:
; %bb.212:
Ltmp1366:
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1367:
; %bb.213:
Ltmp1368:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1369:
; %bb.214:
Ltmp1370:
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1371:
; %bb.215:
Ltmp1372:
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1373:
; %bb.216:
Ltmp1374:
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1375:
; %bb.217:
Ltmp1376:
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1377:
; %bb.218:
Ltmp1378:
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1379:
; %bb.219:
	cbz	w19, LBB35_221
; %bb.220:
Ltmp1380:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1381:
LBB35_221:
	ldr	d0, [sp, #680]                  ; 8-byte Folded Reload
	fcmp	d0, #0.0
	b.le	LBB35_223
; %bb.222:
Ltmp1382:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1383:
LBB35_223:
Ltmp1384:
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1385:
; %bb.224:
Ltmp1386:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1387:
; %bb.225:
Ltmp1388:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1389:
; %bb.226:
Ltmp1390:
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1391:
; %bb.227:
Ltmp1392:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1393:
; %bb.228:
Ltmp1394:
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1395:
; %bb.229:
Ltmp1396:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1397:
; %bb.230:
Ltmp1398:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1399:
; %bb.231:
Ltmp1400:
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1401:
; %bb.232:
Ltmp1402:
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1403:
; %bb.233:
Ltmp1404:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1405:
; %bb.234:
Ltmp1406:
	ldr	x0, [sp, #592]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1407:
; %bb.235:
Ltmp1408:
	ldr	x0, [sp, #576]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1409:
; %bb.236:
Ltmp1410:
	ldr	x0, [sp, #560]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1411:
; %bb.237:
Ltmp1412:
	ldr	x0, [sp, #544]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1413:
; %bb.238:
Ltmp1414:
	ldr	x0, [sp, #528]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1415:
; %bb.239:
Ltmp1416:
	ldr	x0, [sp, #512]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1417:
; %bb.240:
Ltmp1418:
	ldr	x0, [sp, #496]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1419:
; %bb.241:
Ltmp1420:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1421:
; %bb.242:
Ltmp1422:
	ldr	x0, [sp, #920]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1423:
; %bb.243:
	ldur	x8, [x29, #-160]
Lloh2066:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2067:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2068:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB35_245
; %bb.244:
	mov	x0, x22
	add	sp, sp, #3168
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
	tbz	x16, #62, Ltmp1739
	brk	#0xc471
Ltmp1739:
	b	_objc_autoreleaseReturnValue
LBB35_245:
	bl	___stack_chk_fail
LBB35_246:
Ltmp1145:
	b	LBB35_251
LBB35_247:
Ltmp1142:
	b	LBB35_251
LBB35_248:
Ltmp1152:
	cmp	w1, #1
	b.ne	LBB35_251
; %bb.249:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	w19, #1                         ; =0x1
	b	LBB35_103
LBB35_250:
Ltmp1181:
LBB35_251:
	cmp	w1, #1
	b.ne	LBB35_254
; %bb.252:
	bl	_objc_begin_catch
	bl	_objc_end_catch
Lloh2069:
	adrp	x28, ___NSDictionary0__struct@GOTPAGE
Lloh2070:
	ldr	x28, [x28, ___NSDictionary0__struct@GOTPAGEOFF]
	b	LBB35_129
LBB35_253:
Ltmp1424:
LBB35_254:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh1513, Lloh1514, Lloh1515
	.loh AdrpAdd	Lloh1516, Lloh1517
	.loh AdrpAdd	Lloh1518, Lloh1519
	.loh AdrpLdr	Lloh1520, Lloh1521
	.loh AdrpLdr	Lloh1522, Lloh1523
	.loh AdrpAdd	Lloh1593, Lloh1594
	.loh AdrpLdr	Lloh1591, Lloh1592
	.loh AdrpAdd	Lloh1589, Lloh1590
	.loh AdrpLdr	Lloh1587, Lloh1588
	.loh AdrpAdd	Lloh1585, Lloh1586
	.loh AdrpLdr	Lloh1583, Lloh1584
	.loh AdrpLdr	Lloh1581, Lloh1582
	.loh AdrpLdr	Lloh1579, Lloh1580
	.loh AdrpLdr	Lloh1577, Lloh1578
	.loh AdrpAdrp	Lloh1575, Lloh1577
	.loh AdrpLdr	Lloh1575, Lloh1576
	.loh AdrpAdrp	Lloh1573, Lloh1575
	.loh AdrpLdr	Lloh1573, Lloh1574
	.loh AdrpAdrp	Lloh1571, Lloh1573
	.loh AdrpLdr	Lloh1571, Lloh1572
	.loh AdrpLdr	Lloh1569, Lloh1570
	.loh AdrpLdr	Lloh1567, Lloh1568
	.loh AdrpLdr	Lloh1565, Lloh1566
	.loh AdrpAdrp	Lloh1564, Lloh1565
	.loh AdrpAdrp	Lloh1561, Lloh1563
	.loh AdrpLdr	Lloh1561, Lloh1562
	.loh AdrpAdrp	Lloh1559, Lloh1561
	.loh AdrpLdr	Lloh1559, Lloh1560
	.loh AdrpAdrp	Lloh1557, Lloh1559
	.loh AdrpLdr	Lloh1557, Lloh1558
	.loh AdrpAdrp	Lloh1555, Lloh1557
	.loh AdrpLdr	Lloh1555, Lloh1556
	.loh AdrpAdrp	Lloh1554, Lloh1555
	.loh AdrpAdrp	Lloh1553, Lloh1554
	.loh AdrpAdrp	Lloh1551, Lloh1552
	.loh AdrpAdrp	Lloh1550, Lloh1551
	.loh AdrpLdr	Lloh1548, Lloh1549
	.loh AdrpLdr	Lloh1546, Lloh1547
	.loh AdrpAdrp	Lloh1544, Lloh1546
	.loh AdrpLdr	Lloh1544, Lloh1545
	.loh AdrpAdrp	Lloh1542, Lloh1544
	.loh AdrpLdr	Lloh1542, Lloh1543
	.loh AdrpAdrp	Lloh1540, Lloh1542
	.loh AdrpLdr	Lloh1540, Lloh1541
	.loh AdrpLdr	Lloh1538, Lloh1539
	.loh AdrpAdrp	Lloh1536, Lloh1538
	.loh AdrpLdr	Lloh1536, Lloh1537
	.loh AdrpLdr	Lloh1534, Lloh1535
	.loh AdrpLdr	Lloh1532, Lloh1533
	.loh AdrpAdrp	Lloh1530, Lloh1532
	.loh AdrpLdr	Lloh1530, Lloh1531
	.loh AdrpAdrp	Lloh1528, Lloh1530
	.loh AdrpLdr	Lloh1528, Lloh1529
	.loh AdrpAdrp	Lloh1526, Lloh1528
	.loh AdrpLdr	Lloh1526, Lloh1527
	.loh AdrpAdrp	Lloh1524, Lloh1526
	.loh AdrpLdr	Lloh1524, Lloh1525
	.loh AdrpAdd	Lloh1595, Lloh1596
	.loh AdrpAdd	Lloh1597, Lloh1598
	.loh AdrpAdd	Lloh1601, Lloh1602
	.loh AdrpLdr	Lloh1599, Lloh1600
	.loh AdrpAdd	Lloh1603, Lloh1604
	.loh AdrpAdd	Lloh1605, Lloh1606
	.loh AdrpAdd	Lloh1607, Lloh1608
	.loh AdrpAdd	Lloh1609, Lloh1610
	.loh AdrpAdd	Lloh1611, Lloh1612
	.loh AdrpAdd	Lloh1613, Lloh1614
	.loh AdrpAdd	Lloh1665, Lloh1666
	.loh AdrpLdr	Lloh1663, Lloh1664
	.loh AdrpAdd	Lloh1661, Lloh1662
	.loh AdrpLdr	Lloh1659, Lloh1660
	.loh AdrpAdd	Lloh1657, Lloh1658
	.loh AdrpAdd	Lloh1655, Lloh1656
	.loh AdrpAdd	Lloh1653, Lloh1654
	.loh AdrpAdd	Lloh1651, Lloh1652
	.loh AdrpAdd	Lloh1649, Lloh1650
	.loh AdrpAdd	Lloh1647, Lloh1648
	.loh AdrpAdd	Lloh1645, Lloh1646
	.loh AdrpAdd	Lloh1643, Lloh1644
	.loh AdrpAdd	Lloh1641, Lloh1642
	.loh AdrpAdd	Lloh1639, Lloh1640
	.loh AdrpAdd	Lloh1637, Lloh1638
	.loh AdrpAdd	Lloh1635, Lloh1636
	.loh AdrpLdr	Lloh1633, Lloh1634
	.loh AdrpAdd	Lloh1631, Lloh1632
	.loh AdrpAdd	Lloh1629, Lloh1630
	.loh AdrpAdd	Lloh1627, Lloh1628
	.loh AdrpAdd	Lloh1625, Lloh1626
	.loh AdrpAdd	Lloh1623, Lloh1624
	.loh AdrpAdd	Lloh1621, Lloh1622
	.loh AdrpAdd	Lloh1619, Lloh1620
	.loh AdrpLdr	Lloh1617, Lloh1618
	.loh AdrpAdd	Lloh1615, Lloh1616
	.loh AdrpLdr	Lloh1667, Lloh1668
	.loh AdrpAdd	Lloh1669, Lloh1670
	.loh AdrpAdd	Lloh1671, Lloh1672
	.loh AdrpLdr	Lloh1673, Lloh1674
	.loh AdrpAdd	Lloh1675, Lloh1676
	.loh AdrpLdr	Lloh1779, Lloh1780
	.loh AdrpAdrp	Lloh1777, Lloh1779
	.loh AdrpLdr	Lloh1777, Lloh1778
	.loh AdrpAdd	Lloh1775, Lloh1776
	.loh AdrpLdr	Lloh1773, Lloh1774
	.loh AdrpAdd	Lloh1771, Lloh1772
	.loh AdrpAdd	Lloh1769, Lloh1770
	.loh AdrpLdr	Lloh1767, Lloh1768
	.loh AdrpAdd	Lloh1765, Lloh1766
	.loh AdrpLdr	Lloh1763, Lloh1764
	.loh AdrpAdd	Lloh1761, Lloh1762
	.loh AdrpLdr	Lloh1759, Lloh1760
	.loh AdrpAdrp	Lloh1757, Lloh1759
	.loh AdrpLdr	Lloh1757, Lloh1758
	.loh AdrpAdd	Lloh1755, Lloh1756
	.loh AdrpAdd	Lloh1753, Lloh1754
	.loh AdrpAdd	Lloh1751, Lloh1752
	.loh AdrpAdd	Lloh1749, Lloh1750
	.loh AdrpAdd	Lloh1747, Lloh1748
	.loh AdrpAdd	Lloh1745, Lloh1746
	.loh AdrpAdd	Lloh1743, Lloh1744
	.loh AdrpAdd	Lloh1741, Lloh1742
	.loh AdrpLdr	Lloh1739, Lloh1740
	.loh AdrpAdd	Lloh1737, Lloh1738
	.loh AdrpLdr	Lloh1735, Lloh1736
	.loh AdrpAdd	Lloh1733, Lloh1734
	.loh AdrpAdd	Lloh1731, Lloh1732
	.loh AdrpAdd	Lloh1728, Lloh1729
	.loh AdrpAdd	Lloh1726, Lloh1727
	.loh AdrpAdd	Lloh1724, Lloh1725
	.loh AdrpAdd	Lloh1722, Lloh1723
	.loh AdrpLdr	Lloh1720, Lloh1721
	.loh AdrpAdd	Lloh1718, Lloh1719
	.loh AdrpAdd	Lloh1716, Lloh1717
	.loh AdrpAdd	Lloh1714, Lloh1715
	.loh AdrpAdd	Lloh1712, Lloh1713
	.loh AdrpAdd	Lloh1710, Lloh1711
	.loh AdrpAdd	Lloh1708, Lloh1709
	.loh AdrpAdd	Lloh1706, Lloh1707
	.loh AdrpAdd	Lloh1704, Lloh1705
	.loh AdrpAdd	Lloh1702, Lloh1703
	.loh AdrpAdd	Lloh1700, Lloh1701
	.loh AdrpAdd	Lloh1698, Lloh1699
	.loh AdrpAdd	Lloh1696, Lloh1697
	.loh AdrpAdd	Lloh1694, Lloh1695
	.loh AdrpAdd	Lloh1692, Lloh1693
	.loh AdrpAdd	Lloh1690, Lloh1691
	.loh AdrpAdd	Lloh1688, Lloh1689
	.loh AdrpAdd	Lloh1686, Lloh1687
	.loh AdrpAdd	Lloh1684, Lloh1685
	.loh AdrpAdd	Lloh1682, Lloh1683
	.loh AdrpLdr	Lloh1680, Lloh1681
	.loh AdrpAdrp	Lloh1679, Lloh1730
	.loh AdrpAdd	Lloh1677, Lloh1678
	.loh AdrpAdd	Lloh1781, Lloh1782
	.loh AdrpAdd	Lloh1783, Lloh1784
	.loh AdrpAdd	Lloh1785, Lloh1786
	.loh AdrpAdd	Lloh1787, Lloh1788
	.loh AdrpAdd	Lloh1789, Lloh1790
	.loh AdrpAdd	Lloh1791, Lloh1792
	.loh AdrpAdd	Lloh1793, Lloh1794
	.loh AdrpAdd	Lloh1795, Lloh1796
	.loh AdrpLdr	Lloh1799, Lloh1800
	.loh AdrpAdd	Lloh1797, Lloh1798
	.loh AdrpAdd	Lloh1811, Lloh1812
	.loh AdrpAdd	Lloh1809, Lloh1810
	.loh AdrpAdd	Lloh1807, Lloh1808
	.loh AdrpAdd	Lloh1805, Lloh1806
	.loh AdrpAdd	Lloh1803, Lloh1804
	.loh AdrpAdd	Lloh1801, Lloh1802
	.loh AdrpAdd	Lloh1813, Lloh1814
	.loh AdrpAdd	Lloh1815, Lloh1816
	.loh AdrpAdd	Lloh1817, Lloh1818
	.loh AdrpAdd	Lloh1819, Lloh1820
	.loh AdrpAdd	Lloh1821, Lloh1822
	.loh AdrpAdd	Lloh1823, Lloh1824
	.loh AdrpAdd	Lloh1825, Lloh1826
	.loh AdrpAdd	Lloh1843, Lloh1844
	.loh AdrpAdd	Lloh1841, Lloh1842
	.loh AdrpLdr	Lloh1839, Lloh1840
	.loh AdrpAdd	Lloh1837, Lloh1838
	.loh AdrpAdd	Lloh1835, Lloh1836
	.loh AdrpAdd	Lloh1833, Lloh1834
	.loh AdrpAdd	Lloh1831, Lloh1832
	.loh AdrpAdd	Lloh1829, Lloh1830
	.loh AdrpLdr	Lloh1827, Lloh1828
	.loh AdrpAdd	Lloh1845, Lloh1846
	.loh AdrpAdd	Lloh1847, Lloh1848
	.loh AdrpAdd	Lloh1849, Lloh1850
	.loh AdrpAdd	Lloh1851, Lloh1852
	.loh AdrpAdd	Lloh1853, Lloh1854
	.loh AdrpAdd	Lloh1855, Lloh1856
	.loh AdrpAdd	Lloh1857, Lloh1858
	.loh AdrpLdr	Lloh1863, Lloh1864
	.loh AdrpAdd	Lloh1861, Lloh1862
	.loh AdrpAdd	Lloh1859, Lloh1860
	.loh AdrpLdr	Lloh1867, Lloh1868
	.loh AdrpAdd	Lloh1865, Lloh1866
	.loh AdrpLdr	Lloh1869, Lloh1870
	.loh AdrpLdr	Lloh1871, Lloh1872
	.loh AdrpLdr	Lloh1877, Lloh1878
	.loh AdrpAdd	Lloh1875, Lloh1876
	.loh AdrpAdd	Lloh1873, Lloh1874
	.loh AdrpLdr	Lloh1881, Lloh1882
	.loh AdrpAdd	Lloh1879, Lloh1880
	.loh AdrpLdr	Lloh1885, Lloh1886
	.loh AdrpAdd	Lloh1883, Lloh1884
	.loh AdrpAdd	Lloh1887, Lloh1888
	.loh AdrpAdd	Lloh1889, Lloh1890
	.loh AdrpLdr	Lloh1893, Lloh1894
	.loh AdrpAdd	Lloh1891, Lloh1892
	.loh AdrpLdr	Lloh1895, Lloh1896
	.loh AdrpLdr	Lloh1899, Lloh1900
	.loh AdrpAdd	Lloh1897, Lloh1898
	.loh AdrpAdd	Lloh1901, Lloh1902
	.loh AdrpAdd	Lloh1903, Lloh1904
	.loh AdrpAdd	Lloh1905, Lloh1906
	.loh AdrpAdd	Lloh1909, Lloh1910
	.loh AdrpAdd	Lloh1907, Lloh1908
	.loh AdrpLdr	Lloh1911, Lloh1912
	.loh AdrpAdd	Lloh1919, Lloh1920
	.loh AdrpAdd	Lloh1917, Lloh1918
	.loh AdrpAdd	Lloh1915, Lloh1916
	.loh AdrpAdd	Lloh1913, Lloh1914
	.loh AdrpAdd	Lloh1921, Lloh1922
	.loh AdrpAdd	Lloh1923, Lloh1924
	.loh AdrpLdr	Lloh1935, Lloh1936
	.loh AdrpAdd	Lloh1933, Lloh1934
	.loh AdrpAdd	Lloh1931, Lloh1932
	.loh AdrpAdd	Lloh1929, Lloh1930
	.loh AdrpAdd	Lloh1927, Lloh1928
	.loh AdrpAdd	Lloh1925, Lloh1926
	.loh AdrpAdd	Lloh1937, Lloh1938
	.loh AdrpLdr	Lloh1939, Lloh1940
	.loh AdrpAdd	Lloh1941, Lloh1942
	.loh AdrpAdd	Lloh1951, Lloh1952
	.loh AdrpAdd	Lloh1949, Lloh1950
	.loh AdrpAdd	Lloh1947, Lloh1948
	.loh AdrpLdr	Lloh1945, Lloh1946
	.loh AdrpAdd	Lloh1943, Lloh1944
	.loh AdrpLdr	Lloh1955, Lloh1956
	.loh AdrpAdd	Lloh1953, Lloh1954
	.loh AdrpAdd	Lloh1957, Lloh1958
	.loh AdrpAdd	Lloh1959, Lloh1960
	.loh AdrpLdr	Lloh1963, Lloh1964
	.loh AdrpAdd	Lloh1961, Lloh1962
	.loh AdrpLdr	Lloh1967, Lloh1968
	.loh AdrpAdd	Lloh1965, Lloh1966
	.loh AdrpLdr	Lloh1971, Lloh1972
	.loh AdrpAdd	Lloh1969, Lloh1970
	.loh AdrpLdr	Lloh1975, Lloh1976
	.loh AdrpAdd	Lloh1973, Lloh1974
	.loh AdrpLdr	Lloh1979, Lloh1980
	.loh AdrpAdd	Lloh1977, Lloh1978
	.loh AdrpAdd	Lloh1981, Lloh1982
	.loh AdrpAdd	Lloh1983, Lloh1984
	.loh AdrpAdd	Lloh1985, Lloh1986
	.loh AdrpAdd	Lloh1987, Lloh1988
	.loh AdrpLdr	Lloh1989, Lloh1990
	.loh AdrpLdrGot	Lloh1993, Lloh1994
	.loh AdrpAdd	Lloh1991, Lloh1992
	.loh AdrpLdr	Lloh1995, Lloh1996
	.loh AdrpLdr	Lloh1997, Lloh1998
	.loh AdrpLdr	Lloh2001, Lloh2002
	.loh AdrpAdd	Lloh1999, Lloh2000
	.loh AdrpLdr	Lloh2003, Lloh2004
	.loh AdrpAdd	Lloh2007, Lloh2008
	.loh AdrpLdr	Lloh2005, Lloh2006
	.loh AdrpAdd	Lloh2018, Lloh2019
	.loh AdrpLdr	Lloh2016, Lloh2017
	.loh AdrpAdd	Lloh2014, Lloh2015
	.loh AdrpAdd	Lloh2012, Lloh2013
	.loh AdrpAdrp	Lloh2011, Lloh2012
	.loh AdrpAdd	Lloh2009, Lloh2010
	.loh AdrpAdd	Lloh2020, Lloh2021
	.loh AdrpAdd	Lloh2022, Lloh2023
	.loh AdrpAdd	Lloh2024, Lloh2025
	.loh AdrpAdd	Lloh2030, Lloh2031
	.loh AdrpAdd	Lloh2028, Lloh2029
	.loh AdrpAdd	Lloh2026, Lloh2027
	.loh AdrpLdr	Lloh2034, Lloh2035
	.loh AdrpAdd	Lloh2032, Lloh2033
	.loh AdrpLdr	Lloh2036, Lloh2037
	.loh AdrpAdd	Lloh2048, Lloh2049
	.loh AdrpLdr	Lloh2046, Lloh2047
	.loh AdrpAdrp	Lloh2044, Lloh2046
	.loh AdrpLdr	Lloh2044, Lloh2045
	.loh AdrpAdd	Lloh2042, Lloh2043
	.loh AdrpAdd	Lloh2040, Lloh2041
	.loh AdrpAdd	Lloh2038, Lloh2039
	.loh AdrpLdr	Lloh2056, Lloh2057
	.loh AdrpAdd	Lloh2054, Lloh2055
	.loh AdrpAdd	Lloh2052, Lloh2053
	.loh AdrpAdd	Lloh2050, Lloh2051
	.loh AdrpLdr	Lloh2060, Lloh2061
	.loh AdrpAdd	Lloh2058, Lloh2059
	.loh AdrpLdr	Lloh2062, Lloh2063
	.loh AdrpLdr	Lloh2064, Lloh2065
	.loh AdrpLdrGotLdr	Lloh2066, Lloh2067, Lloh2068
	.loh AdrpLdrGot	Lloh2069, Lloh2070
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table35:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase11-Lttbaseref11
Lttbaseref11:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp1014-Lfunc_begin11         ;   Call between Lfunc_begin11 and Ltmp1014
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1014-Lfunc_begin11         ; >> Call Site 2 <<
	.uleb128 Ltmp1015-Ltmp1014              ;   Call between Ltmp1014 and Ltmp1015
	.uleb128 Ltmp1424-Lfunc_begin11         ;     jumps to Ltmp1424
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1015-Lfunc_begin11         ; >> Call Site 3 <<
	.uleb128 Ltmp1016-Ltmp1015              ;   Call between Ltmp1015 and Ltmp1016
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1016-Lfunc_begin11         ; >> Call Site 4 <<
	.uleb128 Ltmp1139-Ltmp1016              ;   Call between Ltmp1016 and Ltmp1139
	.uleb128 Ltmp1424-Lfunc_begin11         ;     jumps to Ltmp1424
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1140-Lfunc_begin11         ; >> Call Site 5 <<
	.uleb128 Ltmp1141-Ltmp1140              ;   Call between Ltmp1140 and Ltmp1141
	.uleb128 Ltmp1142-Lfunc_begin11         ;     jumps to Ltmp1142
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1143-Lfunc_begin11         ; >> Call Site 6 <<
	.uleb128 Ltmp1144-Ltmp1143              ;   Call between Ltmp1143 and Ltmp1144
	.uleb128 Ltmp1145-Lfunc_begin11         ;     jumps to Ltmp1145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1144-Lfunc_begin11         ; >> Call Site 7 <<
	.uleb128 Ltmp1146-Ltmp1144              ;   Call between Ltmp1144 and Ltmp1146
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1146-Lfunc_begin11         ; >> Call Site 8 <<
	.uleb128 Ltmp1151-Ltmp1146              ;   Call between Ltmp1146 and Ltmp1151
	.uleb128 Ltmp1152-Lfunc_begin11         ;     jumps to Ltmp1152
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1153-Lfunc_begin11         ; >> Call Site 9 <<
	.uleb128 Ltmp1154-Ltmp1153              ;   Call between Ltmp1153 and Ltmp1154
	.uleb128 Ltmp1424-Lfunc_begin11         ;     jumps to Ltmp1424
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1155-Lfunc_begin11         ; >> Call Site 10 <<
	.uleb128 Ltmp1180-Ltmp1155              ;   Call between Ltmp1155 and Ltmp1180
	.uleb128 Ltmp1181-Lfunc_begin11         ;     jumps to Ltmp1181
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1182-Lfunc_begin11         ; >> Call Site 11 <<
	.uleb128 Ltmp1423-Ltmp1182              ;   Call between Ltmp1182 and Ltmp1423
	.uleb128 Ltmp1424-Lfunc_begin11         ;     jumps to Ltmp1424
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1423-Lfunc_begin11         ; >> Call Site 12 <<
	.uleb128 Lfunc_end11-Ltmp1423           ;   Call between Ltmp1423 and Lfunc_end11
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
Ltmp1740:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1740
Lttbase11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_add_secure_field
_sc_add_secure_field:                   ; @sc_add_secure_field
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception12
; %bb.0:
	pacibsp
	sub	sp, sp, #288
	stp	x28, x27, [sp, #192]            ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
Lloh2071:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2072:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2073:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	cbz	w0, LBB36_41
; %bb.1:
	adrp	x23, _gCaptureUsedField@PAGE
	ldrb	w8, [x23, _gCaptureUsedField@PAGEOFF]
	adrp	x24, _gSecureField@PAGE
	ldr	x9, [x24, _gSecureField@PAGEOFF]
	cmp	w8, #1
	ccmp	x9, #0, #4, eq
	b.ne	LBB36_91
; %bb.2:
Lloh2074:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.574@PAGE
Lloh2075:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.574@PAGEOFF]
Ltmp1436:
	bl	_objc_alloc
Ltmp1437:
; %bb.3:
Lloh2076:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.576@PAGE
Lloh2077:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.576@PAGEOFF]
Lloh2078:
	adrp	x8, _gBounds.0@PAGE
Lloh2079:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh2080:
	adrp	x8, _gBounds.1@PAGE
Lloh2081:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	adrp	x25, _gBounds.2@PAGE
	ldr	d2, [x25, _gBounds.2@PAGEOFF]
	adrp	x26, _gBounds.3@PAGE
	ldr	d3, [x26, _gBounds.3@PAGEOFF]
Ltmp1438:
	mov	x1, x20
	bl	_objc_msgSend
Ltmp1439:
; %bb.4:
	mov	x19, x0
	cbz	x0, LBB36_90
; %bb.5:
Lloh2082:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.578@PAGE
Lloh2083:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.578@PAGEOFF]
Ltmp1440:
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1441:
; %bb.6:
Lloh2084:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.580@PAGE
Lloh2085:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.580@PAGEOFF]
Ltmp1442:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1443:
; %bb.7:
Lloh2086:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.582@PAGE
Lloh2087:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.582@PAGEOFF]
Ltmp1444:
	fmov	d0, #1.00000000
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1445:
; %bb.8:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGEOFF]
Lloh2088:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.585@PAGE
Lloh2089:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.585@PAGEOFF]
Ltmp1446:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1447:
; %bb.9:
	mov	x22, x0
Lloh2090:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.587@PAGE
Lloh2091:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.587@PAGEOFF]
Ltmp1448:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1449:
; %bb.10:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGEOFF]
Ltmp1450:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1451:
; %bb.11:
	mov	x22, x0
Lloh2092:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.589@PAGE
Lloh2093:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.589@PAGEOFF]
Ltmp1452:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1453:
; %bb.12:
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.583@PAGEOFF]
Ltmp1454:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1455:
; %bb.13:
	mov	x21, x0
Lloh2094:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.591@PAGE
Lloh2095:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.591@PAGEOFF]
Ltmp1456:
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Ltmp1457:
; %bb.14:
	mov	x0, x21
	bl	_objc_release
Lloh2096:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.596@PAGE
Lloh2097:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.596@PAGEOFF]
Ltmp1458:
Lloh2098:
	adrp	x2, l__unnamed_cfstring_.594@PAGE
Lloh2099:
	add	x2, x2, l__unnamed_cfstring_.594@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1459:
; %bb.15:
Lloh2100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.598@PAGE
Lloh2101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.598@PAGEOFF]
Ltmp1460:
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1461:
; %bb.16:
Lloh2102:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.599@PAGE
Lloh2103:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.599@PAGEOFF]
Ltmp1463:
	bl	_objc_alloc
Ltmp1464:
; %bb.17:
Lloh2104:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh2105:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
Ltmp1465:
	mov	x1, x20
	bl	_objc_msgSend
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
Ltmp1466:
; %bb.18:
Lloh2106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.601@PAGE
Lloh2107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.601@PAGEOFF]
Ltmp1467:
	mov	x0, x19
	ldr	x2, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp1468:
; %bb.19:
Lloh2108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.603@PAGE
Lloh2109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.603@PAGEOFF]
Ltmp1469:
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1470:
; %bb.20:
	adrp	x22, _gWin@PAGE
	ldr	x0, [x22, _gWin@PAGEOFF]
Lloh2110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.605@PAGE
Lloh2111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.605@PAGEOFF]
Ltmp1471:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp1472:
; %bb.21:
Lloh2112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.607@PAGE
Lloh2113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.607@PAGEOFF]
Ltmp1473:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1474:
; %bb.22:
Lloh2114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.609@PAGE
Lloh2115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.609@PAGEOFF]
Ltmp1475:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1476:
; %bb.23:
Lloh2116:
	adrp	x8, _gCaptureFieldMode@PAGE
Lloh2117:
	add	x8, x8, _gCaptureFieldMode@PAGEOFF
	ldrb	w9, [x8]
Lloh2118:
	adrp	x10, l_.str.610@PAGE
Lloh2119:
	add	x10, x10, l_.str.610@PAGEOFF
	cmp	w9, #0
	csel	x21, x10, x8, eq
Lloh2120:
	adrp	x1, l_.str.611@PAGE
Lloh2121:
	add	x1, x1, l_.str.611@PAGEOFF
	mov	x0, x21
	bl	_strstr
	cbnz	x0, LBB36_25
; %bb.24:
Lloh2122:
	adrp	x1, l_.str.612@PAGE
Lloh2123:
	add	x1, x1, l_.str.612@PAGEOFF
	mov	x0, x21
	bl	_strstr
	cbz	x0, LBB36_93
LBB36_25:
Lloh2124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.615@PAGE
Lloh2125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.615@PAGEOFF]
Ltmp1478:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1479:
; %bb.26:
	mov	x20, x0
LBB36_27:
	mov	x0, x19
	bl	_objc_retain
	ldr	x0, [x24, _gSecureField@PAGEOFF]
	str	x19, [x24, _gSecureField@PAGEOFF]
	bl	_objc_release
	mov	w8, #1                          ; =0x1
	strb	w8, [x23, _gCaptureUsedField@PAGEOFF]
Lloh2126:
	adrp	x8, _gCaptureFieldFirstResponder@PAGE
	strb	w20, [x8, _gCaptureFieldFirstResponder@PAGEOFF]
Lloh2127:
	adrp	x8, _gCaptureFieldAlpha@PAGE
	mov	w9, #1065353216                 ; =0x3f800000
	str	w9, [x8, _gCaptureFieldAlpha@PAGEOFF]
	ldr	d0, [x25, _gBounds.2@PAGEOFF]
	ldr	d1, [x26, _gBounds.3@PAGEOFF]
Ltmp1481:
	str	x20, [sp, #24]
	stp	d0, d1, [sp, #8]
Lloh2128:
	adrp	x20, _gCaptureFieldInfo@PAGE
Lloh2129:
	add	x20, x20, _gCaptureFieldInfo@PAGEOFF
Lloh2130:
	adrp	x4, l_.str.616@PAGE
Lloh2131:
	add	x4, x4, l_.str.616@PAGEOFF
	str	x21, [sp]
	mov	x0, x20
	mov	w1, #200                        ; =0xc8
	mov	w2, #0                          ; =0x0
	mov	w3, #200                        ; =0xc8
	bl	___snprintf_chk
Ltmp1482:
; %bb.28:
Ltmp1483:
	str	x20, [sp]
Lloh2132:
	adrp	x0, l__unnamed_cfstring_.619@PAGE
Lloh2133:
	add	x0, x0, l__unnamed_cfstring_.619@PAGEOFF
	bl	_rl_log
Ltmp1484:
; %bb.29:
Lloh2134:
	adrp	x1, l_.str.612@PAGE
Lloh2135:
	add	x1, x1, l_.str.612@PAGEOFF
	mov	x0, x21
	bl	_strstr
	cbz	x0, LBB36_53
LBB36_30:
Lloh2136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.621@PAGE
Lloh2137:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
Ltmp1488:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1489:
; %bb.31:
Ltmp1490:
	mov	x21, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1491:
; %bb.32:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x22, _gWin@PAGEOFF]
Ltmp1493:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1494:
; %bb.33:
Ltmp1495:
	mov	x20, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1496:
; %bb.34:
	mov	x25, x0
	mov	x0, x20
	bl	_objc_release
	cbz	x23, LBB36_55
; %bb.35:
Lloh2138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh2139:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp1498:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp1499:
; %bb.36:
	mov	x26, x0
	cbz	x25, LBB36_56
LBB36_37:
Lloh2140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh2141:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp1501:
	mov	x0, x25
	bl	_objc_msgSend
Ltmp1502:
; %bb.38:
	mov	x20, x0
	cbz	x0, LBB36_57
; %bb.39:
Ltmp1504:
Lloh2142:
	adrp	x1, l_.str.622@PAGE
Lloh2143:
	add	x1, x1, l_.str.622@PAGEOFF
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp1505:
; %bb.40:
	mov	w8, #1                          ; =0x1
	str	w8, [sp, #84]                   ; 4-byte Folded Spill
	b	LBB36_59
LBB36_41:
	adrp	x22, _gCaptureReparented@PAGE
	ldrb	w8, [x22, _gCaptureReparented@PAGEOFF]
	adrp	x21, _gCaptureHierarchy@PAGE
	cmp	w8, #1
	b.ne	LBB36_48
; %bb.42:
Lloh2144:
	adrp	x8, _gWin@PAGE
Lloh2145:
	ldr	x0, [x8, _gWin@PAGEOFF]
Lloh2146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.621@PAGE
Lloh2147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.621@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	adrp	x23, _gOrigRootLayerSuper@PAGE
	cbz	x19, LBB36_45
; %bb.43:
Lloh2148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh2149:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x8, x0
	ldr	x0, [x23, _gOrigRootLayerSuper@PAGEOFF]
	cmp	x8, #0
	ccmp	x0, #0, #4, ne
	b.eq	LBB36_45
; %bb.44:
Ltmp1425:
	str	x8, [sp]
Lloh2150:
	adrp	x1, l_.str.623@PAGE
Lloh2151:
	add	x1, x1, l_.str.623@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1426:
LBB36_45:
	adrp	x24, _gFieldLayerRemote@PAGE
	ldr	x0, [x24, _gFieldLayerRemote@PAGEOFF]
	cbz	x0, LBB36_47
; %bb.46:
Ltmp1428:
Lloh2152:
	adrp	x1, l_.str.648@PAGE
Lloh2153:
	add	x1, x1, l_.str.648@PAGEOFF
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp1429:
LBB36_47:
	strb	wzr, [x22, _gCaptureReparented@PAGEOFF]
	str	xzr, [x24, _gFieldLayerRemote@PAGEOFF]
	str	xzr, [x23, _gOrigRootLayerSuper@PAGEOFF]
	strb	wzr, [x21, _gCaptureHierarchy@PAGEOFF]
Lloh2154:
	adrp	x0, l__unnamed_cfstring_.651@PAGE
Lloh2155:
	add	x0, x0, l__unnamed_cfstring_.651@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	bl	_objc_release
LBB36_48:
	adrp	x19, _gSecureField@PAGE
	ldr	x0, [x19, _gSecureField@PAGEOFF]
	cbz	x0, LBB36_52
; %bb.49:
Lloh2156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.635@PAGE
Lloh2157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.635@PAGEOFF]
Ltmp1431:
	bl	_objc_msgSend
Ltmp1432:
; %bb.50:
	ldr	x0, [x19, _gSecureField@PAGEOFF]
Lloh2158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.637@PAGE
Lloh2159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.637@PAGEOFF]
Ltmp1433:
	bl	_objc_msgSend
Ltmp1434:
LBB36_51:
	ldr	x0, [x19, _gSecureField@PAGEOFF]
	str	xzr, [x19, _gSecureField@PAGEOFF]
	bl	_objc_release
LBB36_52:
Lloh2160:
	adrp	x8, _gCaptureUsedField@PAGE
	strb	wzr, [x8, _gCaptureUsedField@PAGEOFF]
Lloh2161:
	adrp	x8, _gCaptureFieldFirstResponder@PAGE
	strb	wzr, [x8, _gCaptureFieldFirstResponder@PAGEOFF]
Lloh2162:
	adrp	x8, _gCaptureFieldAlpha@PAGE
	str	wzr, [x8, _gCaptureFieldAlpha@PAGEOFF]
Lloh2163:
	adrp	x8, _gCaptureFieldInfo@PAGE
	strb	wzr, [x8, _gCaptureFieldInfo@PAGEOFF]
	strb	wzr, [x21, _gCaptureHierarchy@PAGEOFF]
Lloh2164:
	adrp	x8, _gCaptureFieldMode@PAGE
	strb	wzr, [x8, _gCaptureFieldMode@PAGEOFF]
	b	LBB36_91
LBB36_53:
	ldr	w8, [x21]
	sub	w8, w8, #1734, lsl #12          ; =7102464
	cmp	w8, #3169
	b.eq	LBB36_30
; %bb.54:
Ltmp1485:
Lloh2165:
	adrp	x0, _gCaptureHierarchy@PAGE
Lloh2166:
	add	x0, x0, _gCaptureHierarchy@PAGEOFF
Lloh2167:
	adrp	x4, l_.str.630@PAGE
Lloh2168:
	add	x4, x4, l_.str.630@PAGEOFF
	mov	w1, #256                        ; =0x100
	mov	w2, #0                          ; =0x0
	mov	w3, #256                        ; =0x100
	bl	___snprintf_chk
Ltmp1486:
	b	LBB36_89
LBB36_55:
	mov	x26, #0                         ; =0x0
	cbnz	x25, LBB36_37
LBB36_56:
	str	wzr, [sp, #84]                  ; 4-byte Folded Spill
	mov	x20, #0                         ; =0x0
	b	LBB36_58
LBB36_57:
	str	wzr, [sp, #84]                  ; 4-byte Folded Spill
LBB36_58:
	mov	x0, #0                          ; =0x0
LBB36_59:
	stp	x20, x0, [sp, #88]              ; 16-byte Folded Spill
	strb	wzr, [sp, #112]
	cbz	x26, LBB36_83
; %bb.60:
Ltmp1507:
Lloh2169:
	adrp	x1, l_.str.638@PAGE
Lloh2170:
	add	x1, x1, l_.str.638@PAGEOFF
	mov	x0, x26
	mov	w2, #0                          ; =0x0
	bl	_rl_m
Ltmp1508:
; %bb.61:
	mov	x20, x0
	cbz	x0, LBB36_83
; %bb.62:
Ltmp1509:
Lloh2171:
	adrp	x1, l_.str.639@PAGE
Lloh2172:
	add	x1, x1, l_.str.639@PAGEOFF
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_rl_m
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Ltmp1510:
; %bb.63:
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	cbz	x9, LBB36_83
; %bb.64:
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	str	x23, [sp, #64]                  ; 8-byte Folded Spill
	mov	x22, #0                         ; =0x0
	mov	x26, #0                         ; =0x0
Lloh2173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.643@PAGE
Lloh2174:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.643@PAGEOFF]
	sub	x8, x9, #1
	cmp	x8, #7
	mov	w9, #7                          ; =0x7
	csel	x8, x8, x9, lo
	add	x23, x8, #1
Lloh2175:
	adrp	x25, l_.str.640@PAGE
Lloh2176:
	add	x25, x25, l_.str.640@PAGEOFF
LBB36_65:                               ; =>This Inner Loop Header: Depth=1
Ltmp1511:
	str	x26, [sp]
	mov	x0, x20
	mov	x1, x25
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1512:
; %bb.66:                               ;   in Loop: Header=BB36_65 Depth=1
	mov	x27, x0
	cbz	x0, LBB36_77
; %bb.67:                               ;   in Loop: Header=BB36_65 Depth=1
	cmp	x22, #0
	csel	x22, x27, x22, eq
Ltmp1513:
	str	x27, [sp]
Lloh2177:
	adrp	x0, l_.str.641@PAGE
Lloh2178:
	add	x0, x0, l_.str.641@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp1514:
; %bb.68:                               ;   in Loop: Header=BB36_65 Depth=1
	cbz	x0, LBB36_71
; %bb.69:                               ;   in Loop: Header=BB36_65 Depth=1
Ltmp1515:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1516:
; %bb.70:                               ;   in Loop: Header=BB36_65 Depth=1
	mov	x21, x0
	b	LBB36_72
LBB36_71:                               ;   in Loop: Header=BB36_65 Depth=1
	mov	x21, #0                         ; =0x0
LBB36_72:                               ;   in Loop: Header=BB36_65 Depth=1
	mov	x0, x21
	bl	_objc_retainAutorelease
Ltmp1517:
	mov	x1, x28
	bl	_objc_msgSend
Ltmp1518:
; %bb.73:                               ;   in Loop: Header=BB36_65 Depth=1
	cmp	x0, #0
Lloh2179:
	adrp	x8, l_.str.644@PAGE
Lloh2180:
	add	x8, x8, l_.str.644@PAGEOFF
	csel	x24, x8, x0, eq
	mov	x0, x24
Lloh2181:
	adrp	x1, l_.str.645@PAGE
Lloh2182:
	add	x1, x1, l_.str.645@PAGEOFF
	bl	_strstr
	cbnz	x0, LBB36_95
; %bb.74:                               ;   in Loop: Header=BB36_65 Depth=1
	mov	x0, x24
Lloh2183:
	adrp	x1, l_.str.646@PAGE
Lloh2184:
	add	x1, x1, l_.str.646@PAGEOFF
	bl	_strstr
	cbnz	x0, LBB36_95
; %bb.75:                               ;   in Loop: Header=BB36_65 Depth=1
	mov	x0, x24
Lloh2185:
	adrp	x1, l_.str.647@PAGE
Lloh2186:
	add	x1, x1, l_.str.647@PAGEOFF
	bl	_strstr
	cbnz	x0, LBB36_95
; %bb.76:                               ;   in Loop: Header=BB36_65 Depth=1
	mov	x0, x21
	bl	_objc_release
LBB36_77:                               ;   in Loop: Header=BB36_65 Depth=1
	add	x26, x26, #1
	cmp	x23, x26
	b.ne	LBB36_65
; %bb.78:
	ldr	x26, [sp, #48]                  ; 8-byte Folded Reload
	cbz	x22, LBB36_96
; %bb.79:
Ltmp1520:
	str	x22, [sp]
Lloh2187:
	adrp	x0, l_.str.641@PAGE
Lloh2188:
	add	x0, x0, l_.str.641@PAGEOFF
	mov	w1, #1                          ; =0x1
	bl	_rl_c
Ltmp1521:
	ldp	x25, x23, [sp, #56]             ; 16-byte Folded Reload
; %bb.80:
	cbz	x0, LBB36_97
; %bb.81:
Ltmp1522:
	bl	_rl_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1523:
; %bb.82:
	mov	x21, x0
	b	LBB36_98
LBB36_83:
	mov	x22, #0                         ; =0x0
	mov	x10, #0                         ; =0x0
LBB36_84:
	ldrb	w8, [sp, #112]
Lloh2189:
	adrp	x9, l_.str.625@PAGE
Lloh2190:
	add	x9, x9, l_.str.625@PAGEOFF
	cmp	w8, #0
	add	x8, sp, #112
	csel	x8, x9, x8, eq
Ltmp1534:
	stp	x8, x10, [sp, #32]
	stp	x26, x22, [sp, #16]
Lloh2191:
	adrp	x0, _gCaptureHierarchy@PAGE
Lloh2192:
	add	x0, x0, _gCaptureHierarchy@PAGEOFF
Lloh2193:
	adrp	x4, l_.str.629@PAGE
Lloh2194:
	add	x4, x4, l_.str.629@PAGEOFF
	ldp	x8, x9, [sp, #88]               ; 16-byte Folded Reload
	stp	x8, x9, [sp]
	mov	w1, #256                        ; =0x100
	mov	w2, #0                          ; =0x0
	mov	w3, #256                        ; =0x100
	bl	___snprintf_chk
Ltmp1535:
; %bb.85:
Lloh2195:
	adrp	x0, l__unnamed_cfstring_.619@PAGE
Lloh2196:
	add	x0, x0, l__unnamed_cfstring_.619@PAGEOFF
LBB36_86:
Ltmp1536:
Lloh2197:
	adrp	x8, _gCaptureHierarchy@PAGE
Lloh2198:
	add	x8, x8, _gCaptureHierarchy@PAGEOFF
	str	x8, [sp]
	bl	_rl_log
Ltmp1537:
; %bb.87:
Ltmp1544:
	mov	x0, x25
	bl	_objc_release
Ltmp1545:
; %bb.88:
Ltmp1546:
	mov	x0, x23
	bl	_objc_release
Ltmp1547:
LBB36_89:
Ltmp1548:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1549:
LBB36_90:
Ltmp1550:
	mov	x0, x19
	bl	_objc_release
Ltmp1551:
LBB36_91:
	ldur	x8, [x29, #-96]
Lloh2199:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2200:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2201:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB36_107
; %bb.92:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #192]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
LBB36_93:
	ldr	w8, [x21]
	sub	w8, w8, #1734, lsl #12          ; =7102464
	cmp	w8, #3169
	b.eq	LBB36_25
LBB36_94:
	mov	w20, #0                         ; =0x0
	b	LBB36_27
LBB36_95:
	mov	x22, x27
	ldp	x25, x23, [sp, #56]             ; 16-byte Folded Reload
	ldr	x26, [sp, #48]                  ; 8-byte Folded Reload
	b	LBB36_100
LBB36_96:
	ldp	x25, x23, [sp, #56]             ; 16-byte Folded Reload
	b	LBB36_106
LBB36_97:
	mov	x21, #0                         ; =0x0
LBB36_98:
	mov	x0, x21
	bl	_objc_retainAutorelease
Ltmp1524:
	mov	x1, x28
	bl	_objc_msgSend
Ltmp1525:
; %bb.99:
Lloh2202:
	adrp	x8, l_.str.625@PAGE
Lloh2203:
	add	x8, x8, l_.str.625@PAGEOFF
	cmp	x0, #0
	csel	x24, x8, x0, eq
LBB36_100:
	add	x0, sp, #112
	mov	x1, x24
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
Ltmp1526:
	mov	x0, x21
	bl	_objc_release
Ltmp1527:
; %bb.101:
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	cmp	x0, #0
	ldr	w8, [sp, #84]                   ; 4-byte Folded Reload
	csel	w8, wzr, w8, eq
	cmp	w8, #1
	b.ne	LBB36_106
; %bb.102:
Ltmp1528:
	str	x26, [sp]
Lloh2204:
	adrp	x1, l_.str.623@PAGE
Lloh2205:
	add	x1, x1, l_.str.623@PAGEOFF
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1529:
; %bb.103:
Ltmp1530:
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	str	x8, [sp]
Lloh2206:
	adrp	x1, l_.str.623@PAGE
Lloh2207:
	add	x1, x1, l_.str.623@PAGEOFF
	mov	w20, #1                         ; =0x1
	mov	x0, x22
	mov	w2, #1                          ; =0x1
	bl	_rl_m
Ltmp1531:
; %bb.104:
Lloh2208:
	adrp	x8, _gCaptureReparented@PAGE
	strb	w20, [x8, _gCaptureReparented@PAGEOFF]
Lloh2209:
	adrp	x8, _gFieldLayerRemote@PAGE
	str	x26, [x8, _gFieldLayerRemote@PAGEOFF]
Lloh2210:
	adrp	x8, _gOrigRootLayerSuper@PAGE
	ldr	x10, [sp, #96]                  ; 8-byte Folded Reload
	str	x10, [x8, _gOrigRootLayerSuper@PAGEOFF]
	ldrb	w8, [sp, #112]
Lloh2211:
	adrp	x9, l_.str.625@PAGE
Lloh2212:
	add	x9, x9, l_.str.625@PAGEOFF
	cmp	w8, #0
	add	x8, sp, #112
	csel	x8, x9, x8, eq
Ltmp1532:
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	stp	x8, x9, [sp, #32]
	stp	x10, x22, [sp, #16]
Lloh2213:
	adrp	x0, _gCaptureHierarchy@PAGE
Lloh2214:
	add	x0, x0, _gCaptureHierarchy@PAGEOFF
Lloh2215:
	adrp	x4, l_.str.624@PAGE
Lloh2216:
	add	x4, x4, l_.str.624@PAGEOFF
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	stp	x8, x26, [sp]
	mov	w1, #256                        ; =0x100
	mov	w2, #0                          ; =0x0
	mov	w3, #256                        ; =0x100
	bl	___snprintf_chk
Ltmp1533:
; %bb.105:
Lloh2217:
	adrp	x0, l__unnamed_cfstring_.628@PAGE
Lloh2218:
	add	x0, x0, l__unnamed_cfstring_.628@PAGEOFF
	b	LBB36_86
LBB36_106:
	ldr	x10, [sp, #72]                  ; 8-byte Folded Reload
	b	LBB36_84
LBB36_107:
	bl	___stack_chk_fail
LBB36_108:
Ltmp1506:
	b	LBB36_127
LBB36_109:
Ltmp1503:
	b	LBB36_127
LBB36_110:
Ltmp1500:
	b	LBB36_127
LBB36_111:
Ltmp1427:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB36_134
; %bb.112:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB36_45
LBB36_113:
Ltmp1480:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB36_128
; %bb.114:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB36_94
LBB36_115:
Ltmp1430:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB36_134
; %bb.116:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB36_47
LBB36_117:
Ltmp1497:
	b	LBB36_127
LBB36_118:
Ltmp1492:
	b	LBB36_127
LBB36_119:
Ltmp1487:
	b	LBB36_127
LBB36_120:
Ltmp1538:
	b	LBB36_127
LBB36_121:
Ltmp1435:
	mov	x20, x0
	cbz	w1, LBB36_134
; %bb.122:
	cmp	w1, #1
	b.ne	LBB36_134
; %bb.123:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB36_51
LBB36_124:
Ltmp1519:
	b	LBB36_127
LBB36_125:
Ltmp1477:
	b	LBB36_127
LBB36_126:
Ltmp1462:
LBB36_127:
	mov	x20, x0
LBB36_128:
	cmp	w1, #1
	b.ne	LBB36_134
; %bb.129:
	mov	x0, x20
	bl	_objc_begin_catch
	mov	x19, x0
	bl	_objc_retain
Ltmp1539:
	str	x19, [sp]
Lloh2219:
	adrp	x0, l__unnamed_cfstring_.633@PAGE
Lloh2220:
	add	x0, x0, l__unnamed_cfstring_.633@PAGEOFF
	bl	_rl_log
Ltmp1540:
; %bb.130:
Ltmp1542:
	mov	x0, x19
	bl	_objc_release
Ltmp1543:
; %bb.131:
	bl	_objc_end_catch
	b	LBB36_91
LBB36_132:
Ltmp1541:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB36_134
LBB36_133:
Ltmp1552:
	mov	x20, x0
LBB36_134:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2071, Lloh2072, Lloh2073
	.loh AdrpLdr	Lloh2074, Lloh2075
	.loh AdrpLdr	Lloh2080, Lloh2081
	.loh AdrpAdrp	Lloh2078, Lloh2080
	.loh AdrpLdr	Lloh2078, Lloh2079
	.loh AdrpAdrp	Lloh2076, Lloh2078
	.loh AdrpLdr	Lloh2076, Lloh2077
	.loh AdrpLdr	Lloh2082, Lloh2083
	.loh AdrpLdr	Lloh2084, Lloh2085
	.loh AdrpLdr	Lloh2086, Lloh2087
	.loh AdrpLdr	Lloh2088, Lloh2089
	.loh AdrpLdr	Lloh2090, Lloh2091
	.loh AdrpLdr	Lloh2092, Lloh2093
	.loh AdrpLdr	Lloh2094, Lloh2095
	.loh AdrpAdd	Lloh2098, Lloh2099
	.loh AdrpLdr	Lloh2096, Lloh2097
	.loh AdrpLdr	Lloh2100, Lloh2101
	.loh AdrpLdr	Lloh2102, Lloh2103
	.loh AdrpLdrGot	Lloh2104, Lloh2105
	.loh AdrpLdr	Lloh2106, Lloh2107
	.loh AdrpLdr	Lloh2108, Lloh2109
	.loh AdrpLdr	Lloh2110, Lloh2111
	.loh AdrpLdr	Lloh2112, Lloh2113
	.loh AdrpLdr	Lloh2114, Lloh2115
	.loh AdrpAdd	Lloh2120, Lloh2121
	.loh AdrpAdd	Lloh2118, Lloh2119
	.loh AdrpAdd	Lloh2116, Lloh2117
	.loh AdrpAdd	Lloh2122, Lloh2123
	.loh AdrpLdr	Lloh2124, Lloh2125
	.loh AdrpAdd	Lloh2130, Lloh2131
	.loh AdrpAdd	Lloh2128, Lloh2129
	.loh AdrpAdrp	Lloh2126, Lloh2127
	.loh AdrpAdd	Lloh2132, Lloh2133
	.loh AdrpAdd	Lloh2134, Lloh2135
	.loh AdrpLdr	Lloh2136, Lloh2137
	.loh AdrpLdr	Lloh2138, Lloh2139
	.loh AdrpLdr	Lloh2140, Lloh2141
	.loh AdrpAdd	Lloh2142, Lloh2143
	.loh AdrpLdr	Lloh2146, Lloh2147
	.loh AdrpAdrp	Lloh2144, Lloh2146
	.loh AdrpLdr	Lloh2144, Lloh2145
	.loh AdrpLdr	Lloh2148, Lloh2149
	.loh AdrpAdd	Lloh2150, Lloh2151
	.loh AdrpAdd	Lloh2152, Lloh2153
	.loh AdrpAdd	Lloh2154, Lloh2155
	.loh AdrpLdr	Lloh2156, Lloh2157
	.loh AdrpLdr	Lloh2158, Lloh2159
	.loh AdrpAdrp	Lloh2163, Lloh2164
	.loh AdrpAdrp	Lloh2162, Lloh2163
	.loh AdrpAdrp	Lloh2161, Lloh2162
	.loh AdrpAdrp	Lloh2160, Lloh2161
	.loh AdrpAdd	Lloh2167, Lloh2168
	.loh AdrpAdd	Lloh2165, Lloh2166
	.loh AdrpAdd	Lloh2169, Lloh2170
	.loh AdrpAdd	Lloh2171, Lloh2172
	.loh AdrpAdd	Lloh2175, Lloh2176
	.loh AdrpLdr	Lloh2173, Lloh2174
	.loh AdrpAdd	Lloh2177, Lloh2178
	.loh AdrpAdd	Lloh2181, Lloh2182
	.loh AdrpAdd	Lloh2179, Lloh2180
	.loh AdrpAdd	Lloh2183, Lloh2184
	.loh AdrpAdd	Lloh2185, Lloh2186
	.loh AdrpAdd	Lloh2187, Lloh2188
	.loh AdrpAdd	Lloh2193, Lloh2194
	.loh AdrpAdd	Lloh2191, Lloh2192
	.loh AdrpAdd	Lloh2189, Lloh2190
	.loh AdrpAdd	Lloh2195, Lloh2196
	.loh AdrpAdd	Lloh2197, Lloh2198
	.loh AdrpLdrGotLdr	Lloh2199, Lloh2200, Lloh2201
	.loh AdrpAdd	Lloh2202, Lloh2203
	.loh AdrpAdd	Lloh2204, Lloh2205
	.loh AdrpAdd	Lloh2206, Lloh2207
	.loh AdrpAdd	Lloh2215, Lloh2216
	.loh AdrpAdd	Lloh2213, Lloh2214
	.loh AdrpAdd	Lloh2211, Lloh2212
	.loh AdrpAdrp	Lloh2209, Lloh2210
	.loh AdrpAdrp	Lloh2208, Lloh2209
	.loh AdrpAdd	Lloh2217, Lloh2218
	.loh AdrpAdd	Lloh2219, Lloh2220
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table36:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase12-Lttbaseref12
Lttbaseref12:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Ltmp1436-Lfunc_begin12         ; >> Call Site 1 <<
	.uleb128 Ltmp1449-Ltmp1436              ;   Call between Ltmp1436 and Ltmp1449
	.uleb128 Ltmp1462-Lfunc_begin12         ;     jumps to Ltmp1462
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1449-Lfunc_begin12         ; >> Call Site 2 <<
	.uleb128 Ltmp1450-Ltmp1449              ;   Call between Ltmp1449 and Ltmp1450
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1450-Lfunc_begin12         ; >> Call Site 3 <<
	.uleb128 Ltmp1453-Ltmp1450              ;   Call between Ltmp1450 and Ltmp1453
	.uleb128 Ltmp1462-Lfunc_begin12         ;     jumps to Ltmp1462
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1453-Lfunc_begin12         ; >> Call Site 4 <<
	.uleb128 Ltmp1454-Ltmp1453              ;   Call between Ltmp1453 and Ltmp1454
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1454-Lfunc_begin12         ; >> Call Site 5 <<
	.uleb128 Ltmp1457-Ltmp1454              ;   Call between Ltmp1454 and Ltmp1457
	.uleb128 Ltmp1462-Lfunc_begin12         ;     jumps to Ltmp1462
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1457-Lfunc_begin12         ; >> Call Site 6 <<
	.uleb128 Ltmp1458-Ltmp1457              ;   Call between Ltmp1457 and Ltmp1458
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1458-Lfunc_begin12         ; >> Call Site 7 <<
	.uleb128 Ltmp1461-Ltmp1458              ;   Call between Ltmp1458 and Ltmp1461
	.uleb128 Ltmp1462-Lfunc_begin12         ;     jumps to Ltmp1462
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1463-Lfunc_begin12         ; >> Call Site 8 <<
	.uleb128 Ltmp1476-Ltmp1463              ;   Call between Ltmp1463 and Ltmp1476
	.uleb128 Ltmp1477-Lfunc_begin12         ;     jumps to Ltmp1477
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1478-Lfunc_begin12         ; >> Call Site 9 <<
	.uleb128 Ltmp1479-Ltmp1478              ;   Call between Ltmp1478 and Ltmp1479
	.uleb128 Ltmp1480-Lfunc_begin12         ;     jumps to Ltmp1480
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1479-Lfunc_begin12         ; >> Call Site 10 <<
	.uleb128 Ltmp1481-Ltmp1479              ;   Call between Ltmp1479 and Ltmp1481
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1481-Lfunc_begin12         ; >> Call Site 11 <<
	.uleb128 Ltmp1484-Ltmp1481              ;   Call between Ltmp1481 and Ltmp1484
	.uleb128 Ltmp1487-Lfunc_begin12         ;     jumps to Ltmp1487
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1488-Lfunc_begin12         ; >> Call Site 12 <<
	.uleb128 Ltmp1491-Ltmp1488              ;   Call between Ltmp1488 and Ltmp1491
	.uleb128 Ltmp1492-Lfunc_begin12         ;     jumps to Ltmp1492
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1491-Lfunc_begin12         ; >> Call Site 13 <<
	.uleb128 Ltmp1493-Ltmp1491              ;   Call between Ltmp1491 and Ltmp1493
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1493-Lfunc_begin12         ; >> Call Site 14 <<
	.uleb128 Ltmp1496-Ltmp1493              ;   Call between Ltmp1493 and Ltmp1496
	.uleb128 Ltmp1497-Lfunc_begin12         ;     jumps to Ltmp1497
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1496-Lfunc_begin12         ; >> Call Site 15 <<
	.uleb128 Ltmp1498-Ltmp1496              ;   Call between Ltmp1496 and Ltmp1498
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1498-Lfunc_begin12         ; >> Call Site 16 <<
	.uleb128 Ltmp1499-Ltmp1498              ;   Call between Ltmp1498 and Ltmp1499
	.uleb128 Ltmp1500-Lfunc_begin12         ;     jumps to Ltmp1500
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1501-Lfunc_begin12         ; >> Call Site 17 <<
	.uleb128 Ltmp1502-Ltmp1501              ;   Call between Ltmp1501 and Ltmp1502
	.uleb128 Ltmp1503-Lfunc_begin12         ;     jumps to Ltmp1503
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1504-Lfunc_begin12         ; >> Call Site 18 <<
	.uleb128 Ltmp1505-Ltmp1504              ;   Call between Ltmp1504 and Ltmp1505
	.uleb128 Ltmp1506-Lfunc_begin12         ;     jumps to Ltmp1506
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1505-Lfunc_begin12         ; >> Call Site 19 <<
	.uleb128 Ltmp1425-Ltmp1505              ;   Call between Ltmp1505 and Ltmp1425
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1425-Lfunc_begin12         ; >> Call Site 20 <<
	.uleb128 Ltmp1426-Ltmp1425              ;   Call between Ltmp1425 and Ltmp1426
	.uleb128 Ltmp1427-Lfunc_begin12         ;     jumps to Ltmp1427
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1428-Lfunc_begin12         ; >> Call Site 21 <<
	.uleb128 Ltmp1429-Ltmp1428              ;   Call between Ltmp1428 and Ltmp1429
	.uleb128 Ltmp1430-Lfunc_begin12         ;     jumps to Ltmp1430
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1429-Lfunc_begin12         ; >> Call Site 22 <<
	.uleb128 Ltmp1431-Ltmp1429              ;   Call between Ltmp1429 and Ltmp1431
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1431-Lfunc_begin12         ; >> Call Site 23 <<
	.uleb128 Ltmp1434-Ltmp1431              ;   Call between Ltmp1431 and Ltmp1434
	.uleb128 Ltmp1435-Lfunc_begin12         ;     jumps to Ltmp1435
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1434-Lfunc_begin12         ; >> Call Site 24 <<
	.uleb128 Ltmp1485-Ltmp1434              ;   Call between Ltmp1434 and Ltmp1485
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1485-Lfunc_begin12         ; >> Call Site 25 <<
	.uleb128 Ltmp1486-Ltmp1485              ;   Call between Ltmp1485 and Ltmp1486
	.uleb128 Ltmp1487-Lfunc_begin12         ;     jumps to Ltmp1487
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1507-Lfunc_begin12         ; >> Call Site 26 <<
	.uleb128 Ltmp1510-Ltmp1507              ;   Call between Ltmp1507 and Ltmp1510
	.uleb128 Ltmp1538-Lfunc_begin12         ;     jumps to Ltmp1538
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1511-Lfunc_begin12         ; >> Call Site 27 <<
	.uleb128 Ltmp1516-Ltmp1511              ;   Call between Ltmp1511 and Ltmp1516
	.uleb128 Ltmp1519-Lfunc_begin12         ;     jumps to Ltmp1519
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1516-Lfunc_begin12         ; >> Call Site 28 <<
	.uleb128 Ltmp1517-Ltmp1516              ;   Call between Ltmp1516 and Ltmp1517
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1517-Lfunc_begin12         ; >> Call Site 29 <<
	.uleb128 Ltmp1518-Ltmp1517              ;   Call between Ltmp1517 and Ltmp1518
	.uleb128 Ltmp1519-Lfunc_begin12         ;     jumps to Ltmp1519
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1518-Lfunc_begin12         ; >> Call Site 30 <<
	.uleb128 Ltmp1520-Ltmp1518              ;   Call between Ltmp1518 and Ltmp1520
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1520-Lfunc_begin12         ; >> Call Site 31 <<
	.uleb128 Ltmp1537-Ltmp1520              ;   Call between Ltmp1520 and Ltmp1537
	.uleb128 Ltmp1538-Lfunc_begin12         ;     jumps to Ltmp1538
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1544-Lfunc_begin12         ; >> Call Site 32 <<
	.uleb128 Ltmp1551-Ltmp1544              ;   Call between Ltmp1544 and Ltmp1551
	.uleb128 Ltmp1552-Lfunc_begin12         ;     jumps to Ltmp1552
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1551-Lfunc_begin12         ; >> Call Site 33 <<
	.uleb128 Ltmp1524-Ltmp1551              ;   Call between Ltmp1551 and Ltmp1524
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1524-Lfunc_begin12         ; >> Call Site 34 <<
	.uleb128 Ltmp1525-Ltmp1524              ;   Call between Ltmp1524 and Ltmp1525
	.uleb128 Ltmp1538-Lfunc_begin12         ;     jumps to Ltmp1538
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1526-Lfunc_begin12         ; >> Call Site 35 <<
	.uleb128 Ltmp1527-Ltmp1526              ;   Call between Ltmp1526 and Ltmp1527
	.uleb128 Ltmp1552-Lfunc_begin12         ;     jumps to Ltmp1552
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1528-Lfunc_begin12         ; >> Call Site 36 <<
	.uleb128 Ltmp1533-Ltmp1528              ;   Call between Ltmp1528 and Ltmp1533
	.uleb128 Ltmp1538-Lfunc_begin12         ;     jumps to Ltmp1538
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1533-Lfunc_begin12         ; >> Call Site 37 <<
	.uleb128 Ltmp1539-Ltmp1533              ;   Call between Ltmp1533 and Ltmp1539
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1539-Lfunc_begin12         ; >> Call Site 38 <<
	.uleb128 Ltmp1540-Ltmp1539              ;   Call between Ltmp1539 and Ltmp1540
	.uleb128 Ltmp1541-Lfunc_begin12         ;     jumps to Ltmp1541
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1542-Lfunc_begin12         ; >> Call Site 39 <<
	.uleb128 Ltmp1543-Ltmp1542              ;   Call between Ltmp1542 and Ltmp1543
	.uleb128 Ltmp1552-Lfunc_begin12         ;     jumps to Ltmp1552
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1543-Lfunc_begin12         ; >> Call Site 40 <<
	.uleb128 Lfunc_end12-Ltmp1543           ;   Call between Ltmp1543 and Lfunc_end12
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
Ltmp1741:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1741
Lttbase12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_find_bool_setter
_sc_find_bool_setter:                   ; @sc_find_bool_setter
	.cfi_startproc
; %bb.0:
	cbz	x0, LBB37_7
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
Lloh2221:
	adrp	x23, _kCapBoolSetters@PAGE
Lloh2222:
	add	x23, x23, _kCapBoolSetters@PAGEOFF
Lloh2223:
	adrp	x21, l_.str.660@PAGE
Lloh2224:
	add	x21, x21, l_.str.660@PAGEOFF
LBB37_2:                                ; =>This Inner Loop Header: Depth=1
	add	x24, x23, x22
	ldr	x0, [x24]
	bl	_rl_sel
	str	x0, [sp]
	mov	x0, x20
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_m
	tbnz	w0, #0, LBB37_5
; %bb.3:                                ;   in Loop: Header=BB37_2 Depth=1
	add	x22, x22, #8
	cmp	x22, #160
	b.ne	LBB37_2
; %bb.4:
	mov	w0, #0                          ; =0x0
	b	LBB37_6
LBB37_5:
	ldr	x1, [x24]
	mov	x0, x19
	mov	w2, #72                         ; =0x48
	bl	_strlcpy
	mov	w0, #1                          ; =0x1
LBB37_6:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
LBB37_7:
	ret
	.loh AdrpAdd	Lloh2223, Lloh2224
	.loh AdrpAdd	Lloh2221, Lloh2222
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
	cbz	x0, LBB38_5
; %bb.1:
	mov	x19, x0
	ldrb	w8, [x0]
	cbz	w8, LBB38_5
; %bb.2:
Lloh2225:
	adrp	x20, _gCaptureMethod@PAGE
Lloh2226:
	add	x20, x20, _gCaptureMethod@PAGEOFF
	mov	x0, x20
	bl	_strlen
	cbz	x0, LBB38_6
; %bb.3:
	add	x8, x0, #1
	cmp	x8, #255
	b.hi	LBB38_5
; %bb.4:
	mov	w9, #43                         ; =0x2b
	strb	w9, [x20, x0]
	strb	wzr, [x20, x8]
	cmp	x8, #255
	b.ne	LBB38_7
LBB38_5:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB38_6:
	mov	x8, #0                          ; =0x0
LBB38_7:
	add	x0, x20, x8
	mov	w9, #256                        ; =0x100
	sub	x2, x9, x8
	mov	x1, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1742
	brk	#0xc471
Ltmp1742:
	b	_strlcpy
	.loh AdrpAdd	Lloh2225, Lloh2226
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
	cbz	x0, LBB39_8
; %bb.1:
	mov	x20, x0
Lloh2227:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGE
Lloh2228:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.715@PAGEOFF]
Lloh2229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.717@PAGE
Lloh2230:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.717@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x25, #0                         ; =0x0
Lloh2231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh2232:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Lloh2233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.719@PAGE
Lloh2234:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.719@PAGEOFF]
Lloh2235:
	adrp	x26, _kCapProbe@PAGE
Lloh2236:
	add	x26, x26, _kCapProbe@PAGEOFF
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2237:
	adrp	x23, l_.str.660@PAGE
Lloh2238:
	add	x23, x23, l_.str.660@PAGEOFF
LBB39_2:                                ; =>This Inner Loop Header: Depth=1
	add	x24, x26, x25
	ldr	x0, [x24]
	bl	_rl_sel
	str	x0, [sp]
	mov	x0, x20
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_rl_m
	tbz	w0, #0, LBB39_6
; %bb.3:                                ;   in Loop: Header=BB39_2 Depth=1
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x2, [x24]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB39_5
; %bb.4:                                ;   in Loop: Header=BB39_2 Depth=1
	mov	x0, x19
	mov	x1, x22
	mov	x2, x24
	bl	_objc_msgSend
LBB39_5:                                ;   in Loop: Header=BB39_2 Depth=1
	mov	x0, x24
	bl	_objc_release
LBB39_6:                                ;   in Loop: Header=BB39_2 Depth=1
	add	x25, x25, #8
	cmp	x25, #896
	b.ne	LBB39_2
; %bb.7:
Lloh2239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.724@PAGE
Lloh2240:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.724@PAGEOFF]
Lloh2241:
	adrp	x2, l__unnamed_cfstring_.722@PAGE
Lloh2242:
	add	x2, x2, l__unnamed_cfstring_.722@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	b	LBB39_9
LBB39_8:
Lloh2243:
	adrp	x20, l__unnamed_cfstring_.60@PAGE
Lloh2244:
	add	x20, x20, l__unnamed_cfstring_.60@PAGEOFF
LBB39_9:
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
	tbz	x16, #62, Ltmp1743
	brk	#0xc471
Ltmp1743:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh2237, Lloh2238
	.loh AdrpAdd	Lloh2235, Lloh2236
	.loh AdrpLdr	Lloh2233, Lloh2234
	.loh AdrpAdrp	Lloh2231, Lloh2233
	.loh AdrpLdr	Lloh2231, Lloh2232
	.loh AdrpLdr	Lloh2229, Lloh2230
	.loh AdrpAdrp	Lloh2227, Lloh2229
	.loh AdrpLdr	Lloh2227, Lloh2228
	.loh AdrpAdd	Lloh2241, Lloh2242
	.loh AdrpLdr	Lloh2239, Lloh2240
	.loh AdrpAdd	Lloh2243, Lloh2244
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
Lloh2245:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGE
Lloh2246:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.131@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB40_2
; %bb.1:
Lloh2247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.833@PAGE
Lloh2248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.833@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v8, v0
	b	LBB40_5
LBB40_2:
Lloh2249:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2250:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB40_5
; %bb.3:
	str	xzr, [sp, #8]
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh2251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.643@PAGE
Lloh2252:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.643@PAGEOFF]
	bl	_objc_msgSend
Lloh2253:
	adrp	x8, l_.str.644@PAGE
Lloh2254:
	add	x8, x8, l_.str.644@PAGEOFF
	cmp	x0, #0
	csel	x0, x8, x0, eq
	add	x8, sp, #8
	str	x8, [sp]
Lloh2255:
	adrp	x1, l_.str.834@PAGE
Lloh2256:
	add	x1, x1, l_.str.834@PAGEOFF
	bl	_sscanf
	cmp	w0, #1
	b.ne	LBB40_5
; %bb.4:
	ldr	d8, [sp, #8]
LBB40_5:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
	.loh AdrpLdr	Lloh2245, Lloh2246
	.loh AdrpLdr	Lloh2247, Lloh2248
	.loh AdrpLdr	Lloh2249, Lloh2250
	.loh AdrpAdd	Lloh2255, Lloh2256
	.loh AdrpAdd	Lloh2253, Lloh2254
	.loh AdrpLdr	Lloh2251, Lloh2252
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
Lloh2257:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2258:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2259:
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
	b.gt	LBB41_2
; %bb.1:
	ldr	s1, [x9, _gPrefFpsMax@PAGEOFF]
	fabd	s1, s1, s10
	fcmp	s1, s0
	b.le	LBB41_3
LBB41_2:
	mov	w24, #1                         ; =0x1
	b	LBB41_4
LBB41_3:
	ldr	s0, [x10, _gPrefFpsPreferred@PAGEOFF]
	fabd	s0, s0, s11
	fmov	s1, #0.50000000
	fcmp	s0, s1
	cset	w24, gt
LBB41_4:
	str	s9, [x8, _gPrefFpsMin@PAGEOFF]
	str	s10, [x9, _gPrefFpsMax@PAGEOFF]
	str	s11, [x10, _gPrefFpsPreferred@PAGEOFF]
Lloh2260:
	adrp	x8, _gDisplayLink@PAGE
Lloh2261:
	ldr	x21, [x8, _gDisplayLink@PAGEOFF]
	cbz	x21, LBB41_19
; %bb.5:
	mov	x0, x21
	bl	_objc_retain
Ltmp1553:
	mov	x0, x21
	bl	_rl_as_proxy
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1554:
; %bb.6:
	mov	x22, x0
	cbz	x0, LBB41_18
; %bb.7:
Lloh2262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh2263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
Ltmp1555:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp1556:
; %bb.8:
	mov	x23, x0
	cbz	x0, LBB41_18
; %bb.9:
Lloh2264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.842@PAGE
Lloh2265:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.842@PAGEOFF]
Ltmp1557:
	mov	x0, x21
	bl	_objc_opt_respondsToSelector
Ltmp1558:
; %bb.10:
	tbz	w0, #0, LBB41_18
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
Ltmp1559:
Lloh2266:
	adrp	x0, l_.str.835@PAGE
Lloh2267:
	add	x0, x0, l_.str.835@PAGEOFF
	bl	_rl_sel
Ltmp1560:
; %bb.12:
	str	x0, [sp, #304]
	str	s9, [sp, #376]
	str	s10, [sp, #392]
	str	s11, [sp, #408]
Ltmp1561:
Lloh2268:
	adrp	x0, l_.str.843@PAGE
Lloh2269:
	add	x0, x0, l_.str.843@PAGEOFF
	bl	_pump_fn
Ltmp1562:
; %bb.13:
Ltmp1563:
	add	x1, sp, #296
	add	x3, sp, #64
	mov	w2, #224                        ; =0xe0
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
Ltmp1564:
; %bb.14:
	cmp	w0, #0
	cset	w23, eq
Ltmp1566:
	mov	x0, x22
	bl	_objc_release
Ltmp1567:
; %bb.15:
Ltmp1568:
	mov	x0, x21
	bl	_objc_release
Ltmp1569:
; %bb.16:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	w23, [x8, _gPrefFpsApplied@PAGEOFF]
	tbz	w23, #0, LBB41_20
; %bb.17:
Lloh2270:
	adrp	x0, _gPrefFpsSelector@PAGE
Lloh2271:
	add	x0, x0, _gPrefFpsSelector@PAGEOFF
Lloh2272:
	adrp	x1, l_.str.835@PAGE
Lloh2273:
	add	x1, x1, l_.str.835@PAGEOFF
	mov	w2, #64                         ; =0x40
	mov	w3, #64                         ; =0x40
	bl	___strlcpy_chk
	mov	w21, #1                         ; =0x1
	b	LBB41_21
LBB41_18:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB41_19:
	adrp	x8, _gPrefFpsApplied@PAGE
	strb	wzr, [x8, _gPrefFpsApplied@PAGEOFF]
LBB41_20:
	mov	w21, #0                         ; =0x0
	adrp	x8, _gPrefFpsSelector@PAGE
	strb	wzr, [x8, _gPrefFpsSelector@PAGEOFF]
LBB41_21:
Ltmp1570:
	bl	_CACurrentMediaTime
Ltmp1571:
; %bb.22:
	tbz	w20, #0, LBB41_24
LBB41_23:
Lloh2274:
	adrp	x8, _gLastRateLog@PAGE
	str	d0, [x8, _gLastRateLog@PAGEOFF]
	fcvt	d0, s9
	fcvt	d1, s10
	fcvt	d2, s11
Lloh2275:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
Lloh2276:
	adrp	x9, l_.str.840@PAGE
Lloh2277:
	add	x9, x9, l_.str.840@PAGEOFF
Lloh2278:
	adrp	x10, l_.str.839@PAGE
Lloh2279:
	add	x10, x10, l_.str.839@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
Ltmp1572:
	stp	x21, x8, [sp, #40]
	stp	d1, d2, [sp, #24]
	str	d0, [sp, #16]
	str	x19, [sp, #8]
Lloh2280:
	adrp	x0, l__unnamed_cfstring_.838@PAGE
Lloh2281:
	add	x0, x0, l__unnamed_cfstring_.838@PAGEOFF
	str	d8, [sp]
	bl	_rl_log
Ltmp1573:
	b	LBB41_26
LBB41_24:
	cbz	w24, LBB41_26
; %bb.25:
Lloh2282:
	adrp	x8, _gLastRateLog@PAGE
Lloh2283:
	ldr	d1, [x8, _gLastRateLog@PAGEOFF]
	fsub	d1, d0, d1
	fmov	d2, #1.00000000
	fcmp	d1, d2
	b.gt	LBB41_23
LBB41_26:
	ldur	x8, [x29, #-104]
Lloh2284:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2285:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2286:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB41_28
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
LBB41_28:
	bl	___stack_chk_fail
LBB41_29:
Ltmp1565:
	cmp	w1, #1
	b.ne	LBB41_32
; %bb.30:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB41_19
LBB41_31:
Ltmp1574:
LBB41_32:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2257, Lloh2258, Lloh2259
	.loh AdrpLdr	Lloh2260, Lloh2261
	.loh AdrpLdr	Lloh2262, Lloh2263
	.loh AdrpLdr	Lloh2264, Lloh2265
	.loh AdrpAdd	Lloh2266, Lloh2267
	.loh AdrpAdd	Lloh2268, Lloh2269
	.loh AdrpAdd	Lloh2272, Lloh2273
	.loh AdrpAdd	Lloh2270, Lloh2271
	.loh AdrpAdd	Lloh2280, Lloh2281
	.loh AdrpAdd	Lloh2278, Lloh2279
	.loh AdrpAdd	Lloh2276, Lloh2277
	.loh AdrpAdrp	Lloh2274, Lloh2275
	.loh AdrpLdr	Lloh2282, Lloh2283
	.loh AdrpLdrGotLdr	Lloh2284, Lloh2285, Lloh2286
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table41:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase13-Lttbaseref13
Lttbaseref13:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp1553-Lfunc_begin13         ;   Call between Lfunc_begin13 and Ltmp1553
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1553-Lfunc_begin13         ; >> Call Site 2 <<
	.uleb128 Ltmp1564-Ltmp1553              ;   Call between Ltmp1553 and Ltmp1564
	.uleb128 Ltmp1565-Lfunc_begin13         ;     jumps to Ltmp1565
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1566-Lfunc_begin13         ; >> Call Site 3 <<
	.uleb128 Ltmp1569-Ltmp1566              ;   Call between Ltmp1566 and Ltmp1569
	.uleb128 Ltmp1574-Lfunc_begin13         ;     jumps to Ltmp1574
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1569-Lfunc_begin13         ; >> Call Site 4 <<
	.uleb128 Ltmp1570-Ltmp1569              ;   Call between Ltmp1569 and Ltmp1570
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1570-Lfunc_begin13         ; >> Call Site 5 <<
	.uleb128 Ltmp1573-Ltmp1570              ;   Call between Ltmp1570 and Ltmp1573
	.uleb128 Ltmp1574-Lfunc_begin13         ;     jumps to Ltmp1574
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1573-Lfunc_begin13         ; >> Call Site 6 <<
	.uleb128 Lfunc_end13-Ltmp1573           ;   Call between Ltmp1573 and Lfunc_end13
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
Ltmp1744:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1744
Lttbase13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_parse_color
lCPI42_0:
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
Lloh2287:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2288:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
	fmov	d8, #1.00000000
	tbz	w0, #0, LBB42_5
; %bb.1:
	mov	x0, x19
	bl	_objc_retainAutorelease
Lloh2289:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.643@PAGE
Lloh2290:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.643@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB42_5
; %bb.2:
	mov	x20, x0
LBB42_3:                                ; =>This Inner Loop Header: Depth=1
	ldrb	w21, [x20]
	cmp	w21, #32
	ccmp	w21, #9, #4, ne
	b.ne	LBB42_7
; %bb.4:                                ;   in Loop: Header=BB42_3 Depth=1
	add	x20, x20, #1
	b	LBB42_3
LBB42_5:
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
LBB42_6:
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
LBB42_7:
Lloh2291:
	adrp	x1, l_.str.958@PAGE
Lloh2292:
	add	x1, x1, l_.str.958@PAGEOFF
	mov	x0, x20
	mov	w2, #5                          ; =0x5
	bl	_strncmp
	cbz	w0, LBB42_12
; %bb.8:
Lloh2293:
	adrp	x1, l_.str.959@PAGE
Lloh2294:
	add	x1, x1, l_.str.959@PAGEOFF
	mov	x0, x20
	mov	w2, #4                          ; =0x4
	bl	_strncmp
	cbz	w0, LBB42_12
; %bb.9:
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
	cmp	w21, #35
	b.ne	LBB42_6
; %bb.10:
	mov	x0, x20
	bl	_strlen
	mov	w8, #255                        ; =0xff
	str	w8, [sp, #56]
	str	w8, [sp, #48]
	str	w8, [sp, #40]
	str	w8, [sp, #32]
	adrp	x22, lCPI42_0@PAGE
	cmp	x0, #4
	b.ne	LBB42_15
; %bb.11:
	add	x8, sp, #40
	str	x8, [sp, #16]
	add	x8, sp, #48
	add	x9, sp, #56
	stp	x9, x8, [sp]
Lloh2295:
	adrp	x1, l_.str.961@PAGE
Lloh2296:
	add	x1, x1, l_.str.961@PAGEOFF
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
	ldr	d11, [x22, lCPI42_0@PAGEOFF]
	b	LBB42_18
LBB42_12:
	mov	x0, x20
	mov	w1, #40                         ; =0x28
	bl	_strchr
	fmov	d9, #1.00000000
	fmov	d10, #1.00000000
	fmov	d11, #1.00000000
	cbz	x0, LBB42_6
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
Lloh2297:
	adrp	x1, l_.str.960@PAGE
Lloh2298:
	add	x1, x1, l_.str.960@PAGEOFF
	add	x0, x0, #1
	bl	_sscanf
	fmov	d8, #1.00000000
	cmp	w0, #3
	b.lt	LBB42_6
; %bb.14:
	ldp	d0, d4, [sp, #48]
Lloh2299:
	adrp	x8, lCPI42_0@PAGE
Lloh2300:
	ldr	d1, [x8, lCPI42_0@PAGEOFF]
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
	b	LBB42_6
LBB42_15:
	mov	x21, x0
	ldr	d11, [x22, lCPI42_0@PAGEOFF]
	cmp	x0, #7
	b.lo	LBB42_18
; %bb.16:
	add	x8, sp, #40
	str	x8, [sp, #16]
	add	x8, sp, #48
	add	x9, sp, #56
	stp	x9, x8, [sp]
Lloh2301:
	adrp	x1, l_.str.962@PAGE
Lloh2302:
	add	x1, x1, l_.str.962@PAGEOFF
	add	x0, x20, #1
	bl	_sscanf
	cmp	x21, #9
	b.lo	LBB42_18
; %bb.17:
	add	x8, sp, #32
	str	x8, [sp]
Lloh2303:
	adrp	x1, l_.str.963@PAGE
Lloh2304:
	add	x1, x1, l_.str.963@PAGEOFF
	add	x0, x20, #7
	bl	_sscanf
	ldr	s0, [sp, #32]
	ucvtf	d11, d0
LBB42_18:
	ldr	s0, [sp, #56]
	ucvtf	d0, d0
	ldr	d1, [x22, lCPI42_0@PAGEOFF]
	fdiv	d8, d0, d1
	ldr	s0, [sp, #48]
	ucvtf	d0, d0
	fdiv	d9, d0, d1
	ldr	s0, [sp, #40]
	ucvtf	d0, d0
	fdiv	d10, d0, d1
	fdiv	d11, d11, d1
	b	LBB42_6
	.loh AdrpLdr	Lloh2287, Lloh2288
	.loh AdrpLdr	Lloh2289, Lloh2290
	.loh AdrpAdd	Lloh2291, Lloh2292
	.loh AdrpAdd	Lloh2293, Lloh2294
	.loh AdrpAdd	Lloh2295, Lloh2296
	.loh AdrpAdd	Lloh2297, Lloh2298
	.loh AdrpLdr	Lloh2299, Lloh2300
	.loh AdrpAdd	Lloh2301, Lloh2302
	.loh AdrpAdd	Lloh2303, Lloh2304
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
Lloh2305:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2306:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2307:
	ldr	x9, [x9]
	stur	x9, [x29, #-88]
Lloh2308:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh2309:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Lloh2310:
	adrp	x2, l__unnamed_cfstring_.966@PAGE
Lloh2311:
	add	x2, x2, l__unnamed_cfstring_.966@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh2312:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGE
Lloh2313:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGEOFF]
	bl	_objc_opt_class
	mov	x1, x0
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
	tbz	w0, #0, LBB43_6
; %bb.1:
Lloh2314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh2315:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cbz	x0, LBB43_6
; %bb.2:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	cmp	x0, #16
	mov	w8, #16                         ; =0x10
	csel	x21, x0, x8, lo
	cbz	x0, LBB43_5
; %bb.3:
	mov	x22, #0                         ; =0x0
Lloh2316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.884@PAGE
Lloh2317:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.884@PAGEOFF]
	fmov	d9, #1.00000000
	add	x25, sp, #8
LBB43_4:                                ; =>This Inner Loop Header: Depth=1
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
	b.ne	LBB43_4
LBB43_5:
	movi.2d	v0, #0000000000000000
	add	x1, sp, #8
	mov	x0, x19
	mov	x2, x21
	b	LBB43_7
LBB43_6:
	movi.2d	v0, #0000000000000000
	mov	x0, x19
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
LBB43_7:
	bl	_CGContextSetLineDash
	mov	x0, x20
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh2318:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2319:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2320:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB43_9
; %bb.8:
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #144]              ; 16-byte Folded Reload
	add	sp, sp, #240
	retab
LBB43_9:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh2312, Lloh2313
	.loh AdrpAdd	Lloh2310, Lloh2311
	.loh AdrpLdr	Lloh2308, Lloh2309
	.loh AdrpLdrGotLdr	Lloh2305, Lloh2306, Lloh2307
	.loh AdrpLdr	Lloh2314, Lloh2315
	.loh AdrpLdr	Lloh2316, Lloh2317
	.loh AdrpLdrGotLdr	Lloh2318, Lloh2319, Lloh2320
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
Lloh2321:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh2322:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x9, _gLastError@PAGE
	ldr	x8, [x9, _gLastError@PAGEOFF]
	str	x0, [x9, _gLastError@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh2323:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh2324:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	x0, LBB44_2
; %bb.1:
	str	x19, [sp]
Lloh2325:
	adrp	x0, l__unnamed_cfstring_.1001@PAGE
Lloh2326:
	add	x0, x0, l__unnamed_cfstring_.1001@PAGEOFF
	bl	_rl_log
LBB44_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1745
	brk	#0xc471
Ltmp1745:
	b	_objc_release
	.loh AdrpLdr	Lloh2323, Lloh2324
	.loh AdrpLdr	Lloh2321, Lloh2322
	.loh AdrpAdd	Lloh2325, Lloh2326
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
Lloh2327:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2328:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2329:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh2330:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGE
Lloh2331:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.688@PAGEOFF]
Lloh2332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.690@PAGE
Lloh2333:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.690@PAGEOFF]
Ltmp1575:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1576:
; %bb.1:
Ltmp1577:
	mov	x19, x0
Lloh2334:
	adrp	x0, l__unnamed_cfstring_.1004@PAGE
Lloh2335:
	add	x0, x0, l__unnamed_cfstring_.1004@PAGEOFF
	bl	_NSSelectorFromString
	mov	x1, x0
Ltmp1578:
; %bb.2:
Ltmp1579:
	mov	x0, x19
	bl	_objc_opt_respondsToSelector
Ltmp1580:
; %bb.3:
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.845@PAGE
	str	x19, [sp, #8]                   ; 8-byte Folded Spill
	tbz	w0, #0, LBB45_26
; %bb.4:
Ltmp1582:
Lloh2336:
	adrp	x0, l__unnamed_cfstring_.1004@PAGE
Lloh2337:
	add	x0, x0, l__unnamed_cfstring_.1004@PAGEOFF
	bl	_NSSelectorFromString
Ltmp1583:
; %bb.5:
	mov	x2, x0
Lloh2338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1006@PAGE
Lloh2339:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.1006@PAGEOFF]
Ltmp1584:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1585:
; %bb.6:
	mov	x28, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	ldr	x23, [x26, _OBJC_SELECTOR_REFERENCES_.845@PAGEOFF]
Ltmp1587:
Lloh2340:
	adrp	x0, l__unnamed_nsarray_.1015@PAGE
Lloh2341:
	add	x0, x0, l__unnamed_nsarray_.1015@PAGEOFF
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1588:
; %bb.7:
	mov	x24, x0
	cbz	x0, LBB45_24
; %bb.8:
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
Lloh2342:
	adrp	x25, l__unnamed_nsarray_.1015@PAGE
Lloh2343:
	add	x25, x25, l__unnamed_nsarray_.1015@PAGEOFF
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.1016@PAGE
LBB45_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB45_10 Depth 2
	mov	x27, #0                         ; =0x0
LBB45_10:                               ;   Parent Loop BB45_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB45_12
; %bb.11:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1590:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp1591:
LBB45_12:                               ;   in Loop: Header=BB45_10 Depth=2
	ldr	x8, [sp, #104]
	add	x8, x8, x27, lsl #3
	ldr	x0, [x8]
Ltmp1593:
	bl	_NSSelectorFromString
Ltmp1594:
; %bb.13:                               ;   in Loop: Header=BB45_10 Depth=2
	cbz	x28, LBB45_21
; %bb.14:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1595:
	mov	x21, x0
	mov	x0, x28
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp1596:
; %bb.15:                               ;   in Loop: Header=BB45_10 Depth=2
	tbz	w0, #0, LBB45_21
; %bb.16:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1598:
	mov	x0, x28
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1599:
; %bb.17:                               ;   in Loop: Header=BB45_10 Depth=2
	mov	x21, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.1016@PAGEOFF]
Ltmp1600:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1601:
; %bb.18:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1602:
	mov	x0, x21
	bl	_objc_opt_isKindOfClass
Ltmp1603:
; %bb.19:                               ;   in Loop: Header=BB45_10 Depth=2
	tbnz	w0, #0, LBB45_50
; %bb.20:                               ;   in Loop: Header=BB45_10 Depth=2
Ltmp1605:
	mov	x0, x21
	bl	_objc_release
Ltmp1606:
LBB45_21:                               ;   in Loop: Header=BB45_10 Depth=2
	add	x27, x27, #1
	cmp	x24, x27
	b.ne	LBB45_10
; %bb.22:                               ;   in Loop: Header=BB45_9 Depth=1
Ltmp1607:
	add	x2, sp, #96
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1608:
; %bb.23:                               ;   in Loop: Header=BB45_9 Depth=1
	mov	x24, x0
	cbnz	x0, LBB45_9
LBB45_24:
Ltmp1610:
	mov	x0, x28
	bl	_objc_release
Ltmp1611:
; %bb.25:
	ldr	x19, [sp, #8]                   ; 8-byte Folded Reload
LBB45_26:
Ltmp1612:
Lloh2344:
	adrp	x0, l__unnamed_cfstring_.1019@PAGE
Lloh2345:
	add	x0, x0, l__unnamed_cfstring_.1019@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp1613:
; %bb.27:
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh2346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1021@PAGE
Lloh2347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1021@PAGEOFF]
Ltmp1615:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1616:
; %bb.28:
	mov	x28, x0
	ldr	x1, [x26, _OBJC_SELECTOR_REFERENCES_.845@PAGEOFF]
Ltmp1617:
	add	x2, sp, #32
	add	x3, sp, #160
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1618:
; %bb.29:
	mov	x24, x0
	cbz	x0, LBB45_49
; %bb.30:
	mov	x21, x28
	str	xzr, [sp, #24]                  ; 8-byte Folded Spill
	ldr	x8, [sp, #48]
	ldr	x28, [x8]
	mov	x23, #-1                        ; =0xffffffffffffffff
	adrp	x19, _OBJC_CLASSLIST_REFERENCES_$_.1016@PAGE
LBB45_31:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB45_32 Depth 2
	mov	x20, #0                         ; =0x0
Lloh2348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1023@PAGE
Lloh2349:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.1023@PAGEOFF]
LBB45_32:                               ;   Parent Loop BB45_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x28
	b.eq	LBB45_34
; %bb.33:                               ;   in Loop: Header=BB45_32 Depth=2
Ltmp1620:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1621:
LBB45_34:                               ;   in Loop: Header=BB45_32 Depth=2
	ldr	x8, [sp, #40]
	add	x8, x8, x20, lsl #3
	ldr	x26, [x8]
	ldr	x0, [x19, _OBJC_CLASSLIST_REFERENCES_$_.1016@PAGEOFF]
Ltmp1622:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp1623:
; %bb.35:                               ;   in Loop: Header=BB45_32 Depth=2
Ltmp1624:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp1625:
; %bb.36:                               ;   in Loop: Header=BB45_32 Depth=2
	tbz	w0, #0, LBB45_45
; %bb.37:                               ;   in Loop: Header=BB45_32 Depth=2
	cbz	x22, LBB45_40
; %bb.38:                               ;   in Loop: Header=BB45_32 Depth=2
Ltmp1627:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_opt_isKindOfClass
Ltmp1628:
; %bb.39:                               ;   in Loop: Header=BB45_32 Depth=2
	mov	x27, x0
	b	LBB45_41
LBB45_40:                               ;   in Loop: Header=BB45_32 Depth=2
	mov	w27, #0                         ; =0x0
LBB45_41:                               ;   in Loop: Header=BB45_32 Depth=2
Ltmp1629:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp1630:
; %bb.42:                               ;   in Loop: Header=BB45_32 Depth=2
	tst	w27, #0x1
	mov	w8, #2                          ; =0x2
	csel	x8, x8, xzr, ne
	cmp	x0, #0
	cinc	x27, x8, eq
	cmp	x27, x23
	b.le	LBB45_45
; %bb.43:                               ;   in Loop: Header=BB45_32 Depth=2
	mov	x0, x26
	bl	_objc_retain
Ltmp1632:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1633:
; %bb.44:                               ;   in Loop: Header=BB45_32 Depth=2
	str	x26, [sp, #24]                  ; 8-byte Folded Spill
	mov	x23, x27
LBB45_45:                               ;   in Loop: Header=BB45_32 Depth=2
	add	x20, x20, #1
	cmp	x24, x20
	b.ne	LBB45_32
; %bb.46:                               ;   in Loop: Header=BB45_31 Depth=1
Ltmp1634:
	add	x2, sp, #32
	add	x3, sp, #160
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1635:
; %bb.47:                               ;   in Loop: Header=BB45_31 Depth=1
	mov	x24, x0
	cbnz	x0, LBB45_31
; %bb.48:
	mov	x28, x21
	ldr	x21, [sp, #24]                  ; 8-byte Folded Reload
	b	LBB45_50
LBB45_49:
	mov	x21, #0                         ; =0x0
LBB45_50:
Ltmp1637:
	mov	x0, x28
	bl	_objc_release
Ltmp1638:
; %bb.51:
Ltmp1639:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp1640:
LBB45_52:
	ldur	x8, [x29, #-96]
Lloh2350:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2351:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2352:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB45_54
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
	tbz	x16, #62, Ltmp1746
	brk	#0xc471
Ltmp1746:
	b	_objc_autoreleaseReturnValue
LBB45_54:
	bl	___stack_chk_fail
LBB45_55:
Ltmp1589:
	b	LBB45_69
LBB45_56:
Ltmp1614:
	b	LBB45_69
LBB45_57:
Ltmp1609:
	b	LBB45_69
LBB45_58:
Ltmp1586:
	b	LBB45_69
LBB45_59:
Ltmp1619:
	b	LBB45_69
LBB45_60:
Ltmp1581:
	b	LBB45_69
LBB45_61:
Ltmp1636:
	b	LBB45_69
LBB45_62:
Ltmp1592:
	b	LBB45_69
LBB45_63:
Ltmp1604:
	b	LBB45_69
LBB45_64:
Ltmp1597:
	b	LBB45_69
LBB45_65:
Ltmp1641:
LBB45_66:
	bl	__Unwind_Resume
LBB45_67:
Ltmp1631:
	b	LBB45_69
LBB45_68:
Ltmp1626:
LBB45_69:
	cmp	w1, #1
	b.ne	LBB45_66
; %bb.70:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB45_52
	.loh AdrpLdr	Lloh2332, Lloh2333
	.loh AdrpAdrp	Lloh2330, Lloh2332
	.loh AdrpLdr	Lloh2330, Lloh2331
	.loh AdrpLdrGotLdr	Lloh2327, Lloh2328, Lloh2329
	.loh AdrpAdd	Lloh2334, Lloh2335
	.loh AdrpAdd	Lloh2336, Lloh2337
	.loh AdrpLdr	Lloh2338, Lloh2339
	.loh AdrpAdd	Lloh2340, Lloh2341
	.loh AdrpAdd	Lloh2342, Lloh2343
	.loh AdrpAdd	Lloh2344, Lloh2345
	.loh AdrpLdr	Lloh2346, Lloh2347
	.loh AdrpLdr	Lloh2348, Lloh2349
	.loh AdrpLdrGotLdr	Lloh2350, Lloh2351, Lloh2352
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table45:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase14-Lttbaseref14
Lttbaseref14:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Ltmp1575-Lfunc_begin14         ; >> Call Site 1 <<
	.uleb128 Ltmp1580-Ltmp1575              ;   Call between Ltmp1575 and Ltmp1580
	.uleb128 Ltmp1581-Lfunc_begin14         ;     jumps to Ltmp1581
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1582-Lfunc_begin14         ; >> Call Site 2 <<
	.uleb128 Ltmp1585-Ltmp1582              ;   Call between Ltmp1582 and Ltmp1585
	.uleb128 Ltmp1586-Lfunc_begin14         ;     jumps to Ltmp1586
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1587-Lfunc_begin14         ; >> Call Site 3 <<
	.uleb128 Ltmp1588-Ltmp1587              ;   Call between Ltmp1587 and Ltmp1588
	.uleb128 Ltmp1589-Lfunc_begin14         ;     jumps to Ltmp1589
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1590-Lfunc_begin14         ; >> Call Site 4 <<
	.uleb128 Ltmp1591-Ltmp1590              ;   Call between Ltmp1590 and Ltmp1591
	.uleb128 Ltmp1592-Lfunc_begin14         ;     jumps to Ltmp1592
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1593-Lfunc_begin14         ; >> Call Site 5 <<
	.uleb128 Ltmp1596-Ltmp1593              ;   Call between Ltmp1593 and Ltmp1596
	.uleb128 Ltmp1597-Lfunc_begin14         ;     jumps to Ltmp1597
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1598-Lfunc_begin14         ; >> Call Site 6 <<
	.uleb128 Ltmp1603-Ltmp1598              ;   Call between Ltmp1598 and Ltmp1603
	.uleb128 Ltmp1604-Lfunc_begin14         ;     jumps to Ltmp1604
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1605-Lfunc_begin14         ; >> Call Site 7 <<
	.uleb128 Ltmp1606-Ltmp1605              ;   Call between Ltmp1605 and Ltmp1606
	.uleb128 Ltmp1641-Lfunc_begin14         ;     jumps to Ltmp1641
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1607-Lfunc_begin14         ; >> Call Site 8 <<
	.uleb128 Ltmp1608-Ltmp1607              ;   Call between Ltmp1607 and Ltmp1608
	.uleb128 Ltmp1609-Lfunc_begin14         ;     jumps to Ltmp1609
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1610-Lfunc_begin14         ; >> Call Site 9 <<
	.uleb128 Ltmp1611-Ltmp1610              ;   Call between Ltmp1610 and Ltmp1611
	.uleb128 Ltmp1641-Lfunc_begin14         ;     jumps to Ltmp1641
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1612-Lfunc_begin14         ; >> Call Site 10 <<
	.uleb128 Ltmp1613-Ltmp1612              ;   Call between Ltmp1612 and Ltmp1613
	.uleb128 Ltmp1614-Lfunc_begin14         ;     jumps to Ltmp1614
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1615-Lfunc_begin14         ; >> Call Site 11 <<
	.uleb128 Ltmp1618-Ltmp1615              ;   Call between Ltmp1615 and Ltmp1618
	.uleb128 Ltmp1619-Lfunc_begin14         ;     jumps to Ltmp1619
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1620-Lfunc_begin14         ; >> Call Site 12 <<
	.uleb128 Ltmp1625-Ltmp1620              ;   Call between Ltmp1620 and Ltmp1625
	.uleb128 Ltmp1626-Lfunc_begin14         ;     jumps to Ltmp1626
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1627-Lfunc_begin14         ; >> Call Site 13 <<
	.uleb128 Ltmp1630-Ltmp1627              ;   Call between Ltmp1627 and Ltmp1630
	.uleb128 Ltmp1631-Lfunc_begin14         ;     jumps to Ltmp1631
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1630-Lfunc_begin14         ; >> Call Site 14 <<
	.uleb128 Ltmp1632-Ltmp1630              ;   Call between Ltmp1630 and Ltmp1632
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1632-Lfunc_begin14         ; >> Call Site 15 <<
	.uleb128 Ltmp1633-Ltmp1632              ;   Call between Ltmp1632 and Ltmp1633
	.uleb128 Ltmp1641-Lfunc_begin14         ;     jumps to Ltmp1641
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1634-Lfunc_begin14         ; >> Call Site 16 <<
	.uleb128 Ltmp1635-Ltmp1634              ;   Call between Ltmp1634 and Ltmp1635
	.uleb128 Ltmp1636-Lfunc_begin14         ;     jumps to Ltmp1636
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1637-Lfunc_begin14         ; >> Call Site 17 <<
	.uleb128 Ltmp1640-Ltmp1637              ;   Call between Ltmp1637 and Ltmp1640
	.uleb128 Ltmp1641-Lfunc_begin14         ;     jumps to Ltmp1641
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1640-Lfunc_begin14         ; >> Call Site 18 <<
	.uleb128 Lfunc_end14-Ltmp1640           ;   Call between Ltmp1640 and Lfunc_end14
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
Ltmp1747:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1747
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
Lloh2353:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2354:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2355:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	cbz	x19, LBB46_17
; %bb.1:
	cmp	w20, #32
	b.gt	LBB46_17
; %bb.2:
Lloh2356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.580@PAGE
Lloh2357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.580@PAGEOFF]
Ltmp1642:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1643:
LBB46_3:
Lloh2358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1035@PAGE
Lloh2359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1035@PAGEOFF]
Ltmp1645:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1646:
; %bb.4:
	mov	x21, x0
LBB46_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #32]
	stp	q0, q0, [sp]
	mov	x0, x21
	bl	_objc_retain
Lloh2360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.845@PAGE
Lloh2361:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.845@PAGEOFF]
Ltmp1648:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1649:
; %bb.6:
	mov	x23, x0
	cbz	x0, LBB46_15
; %bb.7:
	ldr	x8, [sp, #16]
	ldr	x24, [x8]
LBB46_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB46_9 Depth 2
	mov	x25, #0                         ; =0x0
LBB46_9:                                ;   Parent Loop BB46_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB46_11
; %bb.10:                               ;   in Loop: Header=BB46_9 Depth=2
Ltmp1650:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp1651:
LBB46_11:                               ;   in Loop: Header=BB46_9 Depth=2
	ldr	x8, [sp, #8]
	add	x8, x8, x25, lsl #3
	ldr	x0, [x8]
Ltmp1652:
	add	w1, w20, #1
	bl	_sc_disable_interaction_recursive
Ltmp1653:
; %bb.12:                               ;   in Loop: Header=BB46_9 Depth=2
	add	x25, x25, #1
	cmp	x23, x25
	b.ne	LBB46_9
; %bb.13:                               ;   in Loop: Header=BB46_8 Depth=1
Ltmp1654:
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1655:
; %bb.14:                               ;   in Loop: Header=BB46_8 Depth=1
	mov	x23, x0
	cbnz	x0, LBB46_8
LBB46_15:
Ltmp1656:
	mov	x0, x21
	bl	_objc_release
Ltmp1657:
; %bb.16:
Ltmp1658:
	mov	x0, x21
	bl	_objc_release
Ltmp1659:
LBB46_17:
Ltmp1660:
	mov	x0, x19
	bl	_objc_release
Ltmp1661:
; %bb.18:
	ldur	x8, [x29, #-72]
Lloh2362:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2363:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2364:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB46_20
; %bb.19:
	ldp	x29, x30, [sp, #272]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #256]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #240]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #224]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #288
	retab
LBB46_20:
	bl	___stack_chk_fail
LBB46_21:
Ltmp1647:
	cmp	w1, #1
	b.ne	LBB46_27
; %bb.22:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x21, #0                         ; =0x0
	b	LBB46_5
LBB46_23:
Ltmp1644:
	cbz	w1, LBB46_27
; %bb.24:
	cmp	w1, #1
	b.ne	LBB46_27
; %bb.25:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB46_3
LBB46_26:
Ltmp1662:
LBB46_27:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh2353, Lloh2354, Lloh2355
	.loh AdrpLdr	Lloh2356, Lloh2357
	.loh AdrpLdr	Lloh2358, Lloh2359
	.loh AdrpLdr	Lloh2360, Lloh2361
	.loh AdrpLdrGotLdr	Lloh2362, Lloh2363, Lloh2364
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table46:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase15-Lttbaseref15
Lttbaseref15:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp1642-Lfunc_begin15         ;   Call between Lfunc_begin15 and Ltmp1642
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1642-Lfunc_begin15         ; >> Call Site 2 <<
	.uleb128 Ltmp1643-Ltmp1642              ;   Call between Ltmp1642 and Ltmp1643
	.uleb128 Ltmp1644-Lfunc_begin15         ;     jumps to Ltmp1644
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1645-Lfunc_begin15         ; >> Call Site 3 <<
	.uleb128 Ltmp1646-Ltmp1645              ;   Call between Ltmp1645 and Ltmp1646
	.uleb128 Ltmp1647-Lfunc_begin15         ;     jumps to Ltmp1647
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1646-Lfunc_begin15         ; >> Call Site 4 <<
	.uleb128 Ltmp1648-Ltmp1646              ;   Call between Ltmp1646 and Ltmp1648
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1648-Lfunc_begin15         ; >> Call Site 5 <<
	.uleb128 Ltmp1661-Ltmp1648              ;   Call between Ltmp1648 and Ltmp1661
	.uleb128 Ltmp1662-Lfunc_begin15         ;     jumps to Ltmp1662
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1661-Lfunc_begin15         ; >> Call Site 6 <<
	.uleb128 Lfunc_end15-Ltmp1661           ;   Call between Ltmp1661 and Lfunc_end15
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
Ltmp1748:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1748
Lttbase15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function sc_probe_remote_hit_test
lCPI47_0:
	.quad	0x4069200000000000              ; double 201
lCPI47_1:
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
	cbz	x0, LBB47_5
; %bb.1:
Lloh2365:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.571@PAGE
Lloh2366:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.571@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	x0, LBB47_5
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
	b.le	LBB47_6
; %bb.3:
Lloh2367:
	adrp	x8, _gBounds.0@PAGE
Lloh2368:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh2369:
	adrp	x8, _gBounds.1@PAGE
Lloh2370:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
Ltmp1663:
	bl	_CGRectGetMidX
Ltmp1664:
; %bb.4:
	mov.16b	v8, v0
	b	LBB47_7
LBB47_5:
Lloh2371:
	adrp	x8, l__unnamed_cfstring_.1047@PAGE
Lloh2372:
	add	x8, x8, l__unnamed_cfstring_.1047@PAGEOFF
	str	x8, [x21]
	mov	w21, #1                         ; =0x1
	b	LBB47_17
LBB47_6:
Lloh2373:
	adrp	x8, lCPI47_0@PAGE
Lloh2374:
	ldr	d8, [x8, lCPI47_0@PAGEOFF]
LBB47_7:
	ldr	d3, [x24, _gBounds.3@PAGEOFF]
	fcmp	d3, d9
	b.le	LBB47_10
; %bb.8:
Lloh2375:
	adrp	x8, _gBounds.0@PAGE
Lloh2376:
	ldr	d0, [x8, _gBounds.0@PAGEOFF]
Lloh2377:
	adrp	x8, _gBounds.1@PAGE
Lloh2378:
	ldr	d1, [x8, _gBounds.1@PAGEOFF]
	ldr	d2, [x23, _gBounds.2@PAGEOFF]
Ltmp1666:
	bl	_CGRectGetMidY
Ltmp1667:
; %bb.9:
	mov.16b	v1, v0
	b	LBB47_11
LBB47_10:
Lloh2379:
	adrp	x8, lCPI47_1@PAGE
Lloh2380:
	ldr	d1, [x8, lCPI47_1@PAGEOFF]
LBB47_11:
Lloh2381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1048@PAGE
Lloh2382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1048@PAGEOFF]
Ltmp1668:
	mov	x0, x22
	mov.16b	v0, v8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1669:
; %bb.12:
	mov	x23, x0
	cbz	x0, LBB47_14
; %bb.13:
	mov	x0, x23
	bl	_rl_object_getClassName
Lloh2383:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2384:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2385:
	adrp	x9, l_.str.625@PAGE
Lloh2386:
	add	x9, x9, l_.str.625@PAGEOFF
	cmp	x0, #0
	csel	x9, x9, x0, eq
Lloh2387:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh2388:
	ldr	x1, [x10, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	str	x9, [sp]
Lloh2389:
	adrp	x2, l__unnamed_cfstring_.1057@PAGE
Lloh2390:
	add	x2, x2, l__unnamed_cfstring_.1057@PAGEOFF
	mov	x0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	mov	w21, #0                         ; =0x0
	b	LBB47_16
LBB47_14:
Lloh2391:
	adrp	x8, l__unnamed_cfstring_.1054@PAGE
Lloh2392:
	add	x8, x8, l__unnamed_cfstring_.1054@PAGEOFF
	str	x8, [x21]
LBB47_15:
	mov	w21, #1                         ; =0x1
LBB47_16:
	mov	x0, x22
	bl	_objc_release
LBB47_17:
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
LBB47_18:
Ltmp1665:
	b	LBB47_20
LBB47_19:
Ltmp1670:
LBB47_20:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB47_24
; %bb.21:
	mov	x0, x23
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Lloh2393:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh2394:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2395:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh2396:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp1671:
	str	x23, [sp]
Lloh2397:
	adrp	x2, l__unnamed_cfstring_.1051@PAGE
Lloh2398:
	add	x2, x2, l__unnamed_cfstring_.1051@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1672:
; %bb.22:
	bl	_objc_autorelease
	str	x0, [x21]
	mov	x0, x23
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB47_15
LBB47_23:
Ltmp1673:
	mov	x23, x0
	bl	_objc_end_catch
LBB47_24:
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2365, Lloh2366
	.loh AdrpLdr	Lloh2369, Lloh2370
	.loh AdrpAdrp	Lloh2367, Lloh2369
	.loh AdrpLdr	Lloh2367, Lloh2368
	.loh AdrpAdd	Lloh2371, Lloh2372
	.loh AdrpLdr	Lloh2373, Lloh2374
	.loh AdrpLdr	Lloh2377, Lloh2378
	.loh AdrpAdrp	Lloh2375, Lloh2377
	.loh AdrpLdr	Lloh2375, Lloh2376
	.loh AdrpLdr	Lloh2379, Lloh2380
	.loh AdrpLdr	Lloh2381, Lloh2382
	.loh AdrpAdd	Lloh2389, Lloh2390
	.loh AdrpLdr	Lloh2387, Lloh2388
	.loh AdrpAdd	Lloh2385, Lloh2386
	.loh AdrpLdr	Lloh2383, Lloh2384
	.loh AdrpAdd	Lloh2391, Lloh2392
	.loh AdrpAdd	Lloh2397, Lloh2398
	.loh AdrpLdr	Lloh2395, Lloh2396
	.loh AdrpAdrp	Lloh2393, Lloh2395
	.loh AdrpLdr	Lloh2393, Lloh2394
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table47:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase16-Lttbaseref16
Lttbaseref16:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp1663-Lfunc_begin16         ;   Call between Lfunc_begin16 and Ltmp1663
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1663-Lfunc_begin16         ; >> Call Site 2 <<
	.uleb128 Ltmp1664-Ltmp1663              ;   Call between Ltmp1663 and Ltmp1664
	.uleb128 Ltmp1665-Lfunc_begin16         ;     jumps to Ltmp1665
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1666-Lfunc_begin16         ; >> Call Site 3 <<
	.uleb128 Ltmp1669-Ltmp1666              ;   Call between Ltmp1666 and Ltmp1669
	.uleb128 Ltmp1670-Lfunc_begin16         ;     jumps to Ltmp1670
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1669-Lfunc_begin16         ; >> Call Site 4 <<
	.uleb128 Ltmp1671-Ltmp1669              ;   Call between Ltmp1669 and Ltmp1671
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1671-Lfunc_begin16         ; >> Call Site 5 <<
	.uleb128 Ltmp1672-Ltmp1671              ;   Call between Ltmp1671 and Ltmp1672
	.uleb128 Ltmp1673-Lfunc_begin16         ;     jumps to Ltmp1673
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1672-Lfunc_begin16         ; >> Call Site 6 <<
	.uleb128 Lfunc_end16-Ltmp1672           ;   Call between Ltmp1672 and Lfunc_end16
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
Ltmp1749:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1749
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
Lloh2399:
	adrp	x20, _gFontCache@PAGE
Lloh2400:
	add	x20, x20, _gFontCache@PAGEOFF
LBB48_1:                                ; =>This Inner Loop Header: Depth=1
	add	x21, x20, x19
	ldr	x0, [x21]
	cbz	x0, LBB48_3
; %bb.2:                                ;   in Loop: Header=BB48_1 Depth=1
	bl	_CFRelease
	str	xzr, [x21]
LBB48_3:                                ;   in Loop: Header=BB48_1 Depth=1
	add	x19, x19, #72
	cmp	x19, #1792
	b.ne	LBB48_1
; %bb.4:
Lloh2401:
	adrp	x19, _gLineCache@PAGE+512
Lloh2402:
	add	x19, x19, _gLineCache@PAGEOFF+512
	mov	w20, #192                       ; =0xc0
LBB48_5:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x19]
	cbz	x0, LBB48_7
; %bb.6:                                ;   in Loop: Header=BB48_5 Depth=1
	bl	_CFRelease
	str	xzr, [x19]
LBB48_7:                                ;   in Loop: Header=BB48_5 Depth=1
	add	x19, x19, #528
	subs	x20, x20, #1
	b.ne	LBB48_5
; %bb.8:
Lloh2403:
	adrp	x8, _gFontCount@PAGE
	str	wzr, [x8, _gFontCount@PAGEOFF]
Lloh2404:
	adrp	x8, _gLineCount@PAGE
	str	wzr, [x8, _gLineCount@PAGEOFF]
Lloh2405:
	adrp	x8, _gLineClock@PAGE
	str	wzr, [x8, _gLineClock@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh2399, Lloh2400
	.loh AdrpAdd	Lloh2401, Lloh2402
	.loh AdrpAdrp	Lloh2404, Lloh2405
	.loh AdrpAdrp	Lloh2403, Lloh2404
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function sc_remote_create_cgimage
lCPI49_0:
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
Lloh2406:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh2407:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2408:
	ldr	x8, [x8]
	stur	x8, [x29, #-24]
	cbz	x3, LBB49_2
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
Lloh2409:
	adrp	x9, lCPI49_0@PAGE
Lloh2410:
	ldr	q0, [x9, lCPI49_0@PAGEOFF]
	str	q0, [x8, #16]
	stp	x2, x3, [sp, #264]
	mov	w8, #16385                      ; =0x4001
	stp	x8, x4, [sp, #280]
Lloh2411:
	adrp	x0, l_.str.1148@PAGE
Lloh2412:
	add	x0, x0, l_.str.1148@PAGEOFF
	bl	_pump_fn
	add	x1, sp, #232
	mov	x3, sp
	mov	w2, #248                        ; =0xf8
	mov	w4, #0                          ; =0x0
	bl	_rl_raw
	ldr	x8, [sp]
	cmp	w0, #0
	csel	x0, x8, xzr, eq
	b	LBB49_3
LBB49_2:
	mov	x0, #0                          ; =0x0
LBB49_3:
	ldur	x8, [x29, #-24]
Lloh2413:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh2414:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh2415:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB49_5
; %bb.4:
	add	sp, sp, #496
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #32             ; 16-byte Folded Reload
	retab
LBB49_5:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh2406, Lloh2407, Lloh2408
	.loh AdrpAdd	Lloh2411, Lloh2412
	.loh AdrpLdr	Lloh2409, Lloh2410
	.loh AdrpLdrGotLdr	Lloh2413, Lloh2414, Lloh2415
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
Lloh2416:
	adrp	x8, _gWin@PAGE
Lloh2417:
	ldr	x0, [x8, _gWin@PAGEOFF]
	adrp	x20, _gRoot@PAGE
	ldr	x8, [x20, _gRoot@PAGEOFF]
	cmp	x0, #0
	ccmp	x8, #0, #4, ne
	b.ne	LBB50_2
; %bb.1:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB50_2:
Lloh2418:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.580@PAGE
Lloh2419:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.580@PAGEOFF]
Ltmp1674:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1675:
LBB50_3:
	ldr	x0, [x20, _gRoot@PAGEOFF]
Ltmp1677:
	mov	x1, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp1678:
LBB50_4:
	ldr	x0, [x20, _gRoot@PAGEOFF]
	mov	w1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1750
	brk	#0xc471
Ltmp1750:
	b	_sc_disable_interaction_recursive
LBB50_5:
Ltmp1679:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB50_4
LBB50_6:
Ltmp1676:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB50_3
	.loh AdrpLdr	Lloh2416, Lloh2417
	.loh AdrpLdr	Lloh2418, Lloh2419
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table50:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase17-Lttbaseref17
Lttbaseref17:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp1674-Lfunc_begin17         ; >> Call Site 1 <<
	.uleb128 Ltmp1675-Ltmp1674              ;   Call between Ltmp1674 and Ltmp1675
	.uleb128 Ltmp1676-Lfunc_begin17         ;     jumps to Ltmp1676
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1677-Lfunc_begin17         ; >> Call Site 2 <<
	.uleb128 Ltmp1678-Ltmp1677              ;   Call between Ltmp1677 and Ltmp1678
	.uleb128 Ltmp1679-Lfunc_begin17         ;     jumps to Ltmp1679
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1678-Lfunc_begin17         ; >> Call Site 3 <<
	.uleb128 Lfunc_end17-Ltmp1678           ;   Call between Ltmp1678 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1751:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1751
Lttbase17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_try_create_display_link
_sc_try_create_display_link:            ; @sc_try_create_display_link
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception18
; %bb.0:
	pacibsp
	sub	sp, sp, #128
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
	mov	x19, x0
	bl	_objc_retain
	adrp	x20, _gRoot@PAGE
	ldr	x8, [x20, _gRoot@PAGEOFF]
	cbz	x8, LBB51_30
; %bb.1:
	bl	_CACurrentMediaTime
	adrp	x8, _gLastDisplayLinkTry@PAGE
	str	d0, [x8, _gLastDisplayLinkTry@PAGEOFF]
	adrp	x23, _gDisplayLink@PAGE
	ldr	x0, [x23, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB51_5
; %bb.2:
Lloh2420:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh2421:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1680:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1681:
; %bb.3:
	ldr	x0, [x23, _gDisplayLink@PAGEOFF]
Lloh2422:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1150@PAGE
Lloh2423:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1150@PAGEOFF]
Ltmp1682:
	bl	_objc_msgSend
Ltmp1683:
LBB51_4:
	ldr	x0, [x23, _gDisplayLink@PAGEOFF]
	str	xzr, [x23, _gDisplayLink@PAGEOFF]
	bl	_objc_release
LBB51_5:
	adrp	x24, _gDisplayLinkValid@PAGE
	strb	wzr, [x24, _gDisplayLinkValid@PAGEOFF]
	adrp	x25, _gDisplayLinkPaused@PAGE
	strb	wzr, [x25, _gDisplayLinkPaused@PAGEOFF]
Lloh2424:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1151@PAGE
Lloh2425:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1151@PAGEOFF]
	ldr	x2, [x20, _gRoot@PAGEOFF]
Lloh2426:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1152@PAGE
Lloh2427:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.1152@PAGEOFF]
Lloh2428:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1154@PAGE
Lloh2429:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1154@PAGEOFF]
Ltmp1685:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1686:
; %bb.6:
	mov	x21, x0
	cmp	x0, #0
	cset	w20, ne
	cbz	x0, LBB51_12
; %bb.7:
Lloh2430:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1158@PAGE
Lloh2431:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1158@PAGEOFF]
Lloh2432:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1160@PAGE
Lloh2433:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1160@PAGEOFF]
Ltmp1689:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1690:
; %bb.8:
	mov	x22, x0
Lloh2434:
	adrp	x8, _NSRunLoopCommonModes@GOTPAGE
Lloh2435:
	ldr	x8, [x8, _NSRunLoopCommonModes@GOTPAGEOFF]
Lloh2436:
	ldr	x3, [x8]
Lloh2437:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1162@PAGE
Lloh2438:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1162@PAGEOFF]
Ltmp1691:
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Ltmp1692:
; %bb.9:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_retain
	ldr	x0, [x23, _gDisplayLink@PAGEOFF]
	str	x21, [x23, _gDisplayLink@PAGEOFF]
	bl	_objc_release
	mov	w8, #1                          ; =0x1
	strb	w8, [x24, _gDisplayLinkValid@PAGEOFF]
	adrp	x26, _gDisplayLinkCreates@PAGE
	ldr	w8, [x26, _gDisplayLinkCreates@PAGEOFF]
	add	w8, w8, #1
	str	w8, [x26, _gDisplayLinkCreates@PAGEOFF]
Ltmp1694:
	bl	_CACurrentMediaTime
Ltmp1695:
; %bb.10:
Lloh2439:
	adrp	x8, _gSetupTime@PAGE
	str	d0, [x8, _gSetupTime@PAGEOFF]
Lloh2440:
	adrp	x8, _gLastRecoverAt@PAGE
	str	d0, [x8, _gLastRecoverAt@PAGEOFF]
Lloh2441:
	adrp	x8, _gLastTickTime@PAGE
	str	xzr, [x8, _gLastTickTime@PAGEOFF]
Lloh2442:
	adrp	x8, _gTotalTicks@PAGE
	str	wzr, [x8, _gTotalTicks@PAGEOFF]
Lloh2443:
	adrp	x8, _gFpsWindowStart@PAGE
	str	d0, [x8, _gFpsWindowStart@PAGEOFF]
Lloh2444:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	tbz	w8, #0, LBB51_13
; %bb.11:
	strb	wzr, [x25, _gDisplayLinkPaused@PAGEOFF]
	b	LBB51_15
LBB51_12:
Lloh2445:
	adrp	x8, _gDisplayLinkFailures@PAGE
	ldr	w9, [x8, _gDisplayLinkFailures@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _gDisplayLinkFailures@PAGEOFF]
Lloh2446:
	adrp	x8, l__unnamed_cfstring_.1041@PAGE
Lloh2447:
	add	x8, x8, l__unnamed_cfstring_.1041@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Ltmp1687:
	str	x8, [sp]
Lloh2448:
	adrp	x0, l__unnamed_cfstring_.1157@PAGE
Lloh2449:
	add	x0, x0, l__unnamed_cfstring_.1157@PAGEOFF
	bl	_rl_log
Ltmp1688:
	b	LBB51_19
LBB51_13:
	ldr	x0, [x23, _gDisplayLink@PAGEOFF]
Lloh2450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh2451:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1696:
	mov	w22, #1                         ; =0x1
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1697:
; %bb.14:
	strb	w22, [x25, _gDisplayLinkPaused@PAGEOFF]
LBB51_15:
	adrp	x22, _gFallbackTimer@PAGE
	ldr	x0, [x22, _gFallbackTimer@PAGEOFF]
	cbz	x0, LBB51_17
; %bb.16:
	bl	_dispatch_source_cancel
	ldr	x0, [x22, _gFallbackTimer@PAGEOFF]
	str	xzr, [x22, _gFallbackTimer@PAGEOFF]
	bl	_objc_release
LBB51_17:
	adrp	x8, _gUseTimerDriver@PAGE
	strb	wzr, [x8, _gUseTimerDriver@PAGEOFF]
Lloh2452:
	adrp	x0, l_.str.840@PAGE
Lloh2453:
	add	x0, x0, l_.str.840@PAGEOFF
	bl	_sc_set_driver_reason
Lloh2454:
	adrp	x8, _gTargetFps@PAGE
Lloh2455:
	ldr	d0, [x8, _gTargetFps@PAGEOFF]
Ltmp1699:
	mov	w0, #0                          ; =0x0
	bl	_sc_update_display_link_rate
Ltmp1700:
; %bb.18:
Lloh2456:
	adrp	x8, _gDisplayLinkRecreates@PAGE
Lloh2457:
	adrp	x9, _gDisplayLinkFailures@PAGE
Lloh2458:
	adrp	x10, l__unnamed_cfstring_.1041@PAGE
Lloh2459:
	add	x10, x10, l__unnamed_cfstring_.1041@PAGEOFF
	cmp	x19, #0
	csel	x10, x10, x19, eq
Lloh2460:
	adrp	x11, _gDeviceMaxFps@PAGE
	ldr	w12, [x26, _gDisplayLinkCreates@PAGEOFF]
Lloh2461:
	ldr	w8, [x8, _gDisplayLinkRecreates@PAGEOFF]
Lloh2462:
	ldr	w9, [x9, _gDisplayLinkFailures@PAGEOFF]
Lloh2463:
	ldr	w11, [x11, _gDeviceMaxFps@PAGEOFF]
Ltmp1701:
	stp	x10, x11, [sp, #24]
	stp	x8, x9, [sp, #8]
	str	x12, [sp]
Lloh2464:
	adrp	x0, l__unnamed_cfstring_.1165@PAGE
Lloh2465:
	add	x0, x0, l__unnamed_cfstring_.1165@PAGEOFF
	bl	_rl_log
Ltmp1702:
LBB51_19:
	mov	x0, x21
	bl	_objc_release
	b	LBB51_31
LBB51_20:
Ltmp1698:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB51_27
; %bb.21:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB51_15
LBB51_22:
Ltmp1684:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB51_33
; %bb.23:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB51_4
LBB51_24:
Ltmp1703:
	b	LBB51_26
LBB51_25:
Ltmp1693:
LBB51_26:
	mov	x22, x0
LBB51_27:
	cmp	w1, #1
	b.ne	LBB51_33
; %bb.28:
	mov	x0, x22
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
	adrp	x8, _gDisplayLinkFailures@PAGE
	ldr	w9, [x8, _gDisplayLinkFailures@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _gDisplayLinkFailures@PAGEOFF]
	ldr	x0, [x23, _gDisplayLink@PAGEOFF]
	str	xzr, [x23, _gDisplayLink@PAGEOFF]
	bl	_objc_release
	strb	wzr, [x24, _gDisplayLinkValid@PAGEOFF]
Lloh2466:
	adrp	x8, l__unnamed_cfstring_.1041@PAGE
Lloh2467:
	add	x8, x8, l__unnamed_cfstring_.1041@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
Ltmp1704:
	stp	x8, x20, [sp]
Lloh2468:
	adrp	x0, l__unnamed_cfstring_.1168@PAGE
Lloh2469:
	add	x0, x0, l__unnamed_cfstring_.1168@PAGEOFF
	bl	_rl_log
Ltmp1705:
; %bb.29:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
LBB51_30:
	mov	w20, #0                         ; =0x0
LBB51_31:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB51_32:
Ltmp1706:
	mov	x22, x0
	bl	_objc_end_catch
LBB51_33:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2420, Lloh2421
	.loh AdrpLdr	Lloh2422, Lloh2423
	.loh AdrpLdr	Lloh2428, Lloh2429
	.loh AdrpAdrp	Lloh2426, Lloh2428
	.loh AdrpLdr	Lloh2426, Lloh2427
	.loh AdrpAdrp	Lloh2424, Lloh2426
	.loh AdrpLdr	Lloh2424, Lloh2425
	.loh AdrpLdr	Lloh2432, Lloh2433
	.loh AdrpAdrp	Lloh2430, Lloh2432
	.loh AdrpLdr	Lloh2430, Lloh2431
	.loh AdrpLdr	Lloh2437, Lloh2438
	.loh AdrpLdrGotLdr	Lloh2434, Lloh2435, Lloh2436
	.loh AdrpAdrp	Lloh2443, Lloh2444
	.loh AdrpAdrp	Lloh2442, Lloh2443
	.loh AdrpAdrp	Lloh2441, Lloh2442
	.loh AdrpAdrp	Lloh2440, Lloh2441
	.loh AdrpAdrp	Lloh2439, Lloh2440
	.loh AdrpAdd	Lloh2448, Lloh2449
	.loh AdrpAdd	Lloh2446, Lloh2447
	.loh AdrpAdrp	Lloh2445, Lloh2446
	.loh AdrpLdr	Lloh2450, Lloh2451
	.loh AdrpLdr	Lloh2454, Lloh2455
	.loh AdrpAdd	Lloh2452, Lloh2453
	.loh AdrpAdd	Lloh2464, Lloh2465
	.loh AdrpLdr	Lloh2460, Lloh2463
	.loh AdrpAdd	Lloh2458, Lloh2459
	.loh AdrpLdr	Lloh2457, Lloh2462
	.loh AdrpLdr	Lloh2456, Lloh2461
	.loh AdrpAdd	Lloh2468, Lloh2469
	.loh AdrpAdd	Lloh2466, Lloh2467
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table51:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase18-Lttbaseref18
Lttbaseref18:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Lfunc_begin18-Lfunc_begin18    ; >> Call Site 1 <<
	.uleb128 Ltmp1680-Lfunc_begin18         ;   Call between Lfunc_begin18 and Ltmp1680
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1680-Lfunc_begin18         ; >> Call Site 2 <<
	.uleb128 Ltmp1683-Ltmp1680              ;   Call between Ltmp1680 and Ltmp1683
	.uleb128 Ltmp1684-Lfunc_begin18         ;     jumps to Ltmp1684
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp1683-Lfunc_begin18         ; >> Call Site 3 <<
	.uleb128 Ltmp1685-Ltmp1683              ;   Call between Ltmp1683 and Ltmp1685
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1685-Lfunc_begin18         ; >> Call Site 4 <<
	.uleb128 Ltmp1692-Ltmp1685              ;   Call between Ltmp1685 and Ltmp1692
	.uleb128 Ltmp1693-Lfunc_begin18         ;     jumps to Ltmp1693
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1692-Lfunc_begin18         ; >> Call Site 5 <<
	.uleb128 Ltmp1694-Ltmp1692              ;   Call between Ltmp1692 and Ltmp1694
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1694-Lfunc_begin18         ; >> Call Site 6 <<
	.uleb128 Ltmp1695-Ltmp1694              ;   Call between Ltmp1694 and Ltmp1695
	.uleb128 Ltmp1703-Lfunc_begin18         ;     jumps to Ltmp1703
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1687-Lfunc_begin18         ; >> Call Site 7 <<
	.uleb128 Ltmp1688-Ltmp1687              ;   Call between Ltmp1687 and Ltmp1688
	.uleb128 Ltmp1693-Lfunc_begin18         ;     jumps to Ltmp1693
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1696-Lfunc_begin18         ; >> Call Site 8 <<
	.uleb128 Ltmp1697-Ltmp1696              ;   Call between Ltmp1696 and Ltmp1697
	.uleb128 Ltmp1698-Lfunc_begin18         ;     jumps to Ltmp1698
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1697-Lfunc_begin18         ; >> Call Site 9 <<
	.uleb128 Ltmp1699-Ltmp1697              ;   Call between Ltmp1697 and Ltmp1699
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1699-Lfunc_begin18         ; >> Call Site 10 <<
	.uleb128 Ltmp1702-Ltmp1699              ;   Call between Ltmp1699 and Ltmp1702
	.uleb128 Ltmp1703-Lfunc_begin18         ;     jumps to Ltmp1703
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp1702-Lfunc_begin18         ; >> Call Site 11 <<
	.uleb128 Ltmp1704-Ltmp1702              ;   Call between Ltmp1702 and Ltmp1704
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1704-Lfunc_begin18         ; >> Call Site 12 <<
	.uleb128 Ltmp1705-Ltmp1704              ;   Call between Ltmp1704 and Ltmp1705
	.uleb128 Ltmp1706-Lfunc_begin18         ;     jumps to Ltmp1706
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1705-Lfunc_begin18         ; >> Call Site 13 <<
	.uleb128 Lfunc_end18-Ltmp1705           ;   Call between Ltmp1705 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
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
Ltmp1752:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1752
Lttbase18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_use_timer_driver
_sc_use_timer_driver:                   ; @sc_use_timer_driver
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception19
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
Lloh2470:
	adrp	x8, l__unnamed_cfstring_.1174@PAGE
Lloh2471:
	add	x8, x8, l__unnamed_cfstring_.1174@PAGEOFF
	cmp	x19, #0
	csel	x8, x8, x19, eq
	str	x8, [sp]
Lloh2472:
	adrp	x0, l__unnamed_cfstring_.1171@PAGE
Lloh2473:
	add	x0, x0, l__unnamed_cfstring_.1171@PAGEOFF
	bl	_rl_log
	adrp	x20, _gDisplayLink@PAGE
	ldr	x0, [x20, _gDisplayLink@PAGEOFF]
	cbz	x0, LBB52_4
; %bb.1:
Lloh2474:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh2475:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp1707:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp1708:
; %bb.2:
	ldr	x0, [x20, _gDisplayLink@PAGEOFF]
Lloh2476:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.1150@PAGE
Lloh2477:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.1150@PAGEOFF]
Ltmp1709:
	bl	_objc_msgSend
Ltmp1710:
LBB52_3:
	ldr	x0, [x20, _gDisplayLink@PAGEOFF]
	str	xzr, [x20, _gDisplayLink@PAGEOFF]
	bl	_objc_release
LBB52_4:
Lloh2478:
	adrp	x8, _gDisplayLinkValid@PAGE
	strb	wzr, [x8, _gDisplayLinkValid@PAGEOFF]
Lloh2479:
	adrp	x8, _gDisplayLinkPaused@PAGE
	strb	wzr, [x8, _gDisplayLinkPaused@PAGEOFF]
	bl	_sc_start_fallback_timer
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1753
	brk	#0xc471
Ltmp1753:
	b	_objc_release
LBB52_5:
Ltmp1711:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB52_3
	.loh AdrpAdd	Lloh2472, Lloh2473
	.loh AdrpAdd	Lloh2470, Lloh2471
	.loh AdrpLdr	Lloh2474, Lloh2475
	.loh AdrpLdr	Lloh2476, Lloh2477
	.loh AdrpAdrp	Lloh2478, Lloh2479
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table52:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase19-Lttbaseref19
Lttbaseref19:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Lfunc_begin19-Lfunc_begin19    ; >> Call Site 1 <<
	.uleb128 Ltmp1707-Lfunc_begin19         ;   Call between Lfunc_begin19 and Ltmp1707
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1707-Lfunc_begin19         ; >> Call Site 2 <<
	.uleb128 Ltmp1710-Ltmp1707              ;   Call between Ltmp1707 and Ltmp1710
	.uleb128 Ltmp1711-Lfunc_begin19         ;     jumps to Ltmp1711
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp1710-Lfunc_begin19         ; >> Call Site 3 <<
	.uleb128 Lfunc_end19-Ltmp1710           ;   Call between Ltmp1710 and Lfunc_end19
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end19:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp1754:                               ; TypeInfo 1
	.long	_OBJC_EHTYPE_id@GOT-Ltmp1754
Lttbase19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function sc_set_driver_reason
_sc_set_driver_reason:                  ; @sc_set_driver_reason
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x2, x0
	add	x8, x29, #16
	str	x8, [sp, #8]
Lloh2480:
	adrp	x0, _gDriverReason@PAGE
Lloh2481:
	add	x0, x0, _gDriverReason@PAGEOFF
	add	x3, x29, #16
	mov	w1, #160                        ; =0xa0
	bl	_vsnprintf
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	retab
	.loh AdrpAdd	Lloh2480, Lloh2481
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function sc_render_queue
_sc_render_queue:                       ; @sc_render_queue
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
Lloh2482:
	adrp	x8, _sc_render_queue.once@PAGE
Lloh2483:
	ldr	x8, [x8, _sc_render_queue.once@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB54_3
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB54_2:
Lloh2484:
	adrp	x8, _gRenderQueue@PAGE
Lloh2485:
	ldr	x19, [x8, _gRenderQueue@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1755
	brk	#0xc471
Ltmp1755:
	b	_objc_autoreleaseReturnValue
LBB54_3:
	bl	_sc_render_queue.cold.1
	b	LBB54_2
	.loh AdrpLdr	Lloh2482, Lloh2483
	.loh AdrpLdr	Lloh2484, Lloh2485
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __sc_start_fallback_timer_block_invoke
___sc_start_fallback_timer_block_invoke: ; @__sc_start_fallback_timer_block_invoke
	.cfi_startproc
; %bb.0:
	b	_sc_display_tick
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __sc_render_queue_block_invoke
___sc_render_queue_block_invoke:        ; @__sc_render_queue_block_invoke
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
	mov	x0, #0                          ; =0x0
	mov	w1, #33                         ; =0x21
	mov	w2, #0                          ; =0x0
	bl	_dispatch_queue_attr_make_with_qos_class
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2486:
	adrp	x0, l_.str.1182@PAGE
Lloh2487:
	add	x0, x0, l_.str.1182@PAGEOFF
	mov	x1, x19
	bl	_dispatch_queue_create
	adrp	x9, _gRenderQueue@PAGE
	ldr	x8, [x9, _gRenderQueue@PAGEOFF]
	str	x0, [x9, _gRenderQueue@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1756
	brk	#0xc471
Ltmp1756:
	b	_objc_release
	.loh AdrpAdd	Lloh2486, Lloh2487
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __sc_check_driver_health_block_invoke
___sc_check_driver_health_block_invoke: ; @__sc_check_driver_health_block_invoke
	.cfi_startproc
; %bb.0:
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	adrp	x9, _gNativeReady@PAGE
	ldrb	w9, [x9, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	b.eq	LBB57_3
; %bb.1:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh2488:
	adrp	x0, l__unnamed_cfstring_.1195@PAGE
Lloh2489:
	add	x0, x0, l__unnamed_cfstring_.1195@PAGEOFF
	bl	_sc_try_create_display_link
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	cbz	w0, LBB57_3
; %bb.2:
Lloh2490:
	adrp	x0, l__unnamed_cfstring_.1198@PAGE
Lloh2491:
	add	x0, x0, l__unnamed_cfstring_.1198@PAGEOFF
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1757
	brk	#0xc471
Ltmp1757:
	b	_rl_log
LBB57_3:
	ret
	.loh AdrpAdd	Lloh2488, Lloh2489
	.loh AdrpAdd	Lloh2490, Lloh2491
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __sc_check_driver_health_block_invoke_2
___sc_check_driver_health_block_invoke_2: ; @__sc_check_driver_health_block_invoke_2
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	adrp	x8, _gShown@PAGE
	ldrb	w8, [x8, _gShown@PAGEOFF]
	adrp	x9, _gNativeReady@PAGE
	ldrb	w9, [x9, _gNativeReady@PAGEOFF]
	cmp	w8, #1
	ccmp	w9, #0, #4, eq
	b.eq	LBB58_4
; %bb.1:
	mov	x19, x0
	bl	_CACurrentMediaTime
	ldrb	w8, [x19, #40]
	tbnz	w8, #0, LBB58_3
; %bb.2:
Lloh2492:
	adrp	x9, _gLastTickTime@PAGE
Lloh2493:
	ldr	d1, [x9, _gLastTickTime@PAGEOFF]
	fsub	d0, d0, d1
	fcmp	d1, #0.0
	fmov	d1, #1.00000000
	fccmp	d0, d1, #2, gt
	b.ls	LBB58_4
LBB58_3:
Lloh2494:
	adrp	x9, _gDisplayLinkRecreates@PAGE
	ldr	w10, [x9, _gDisplayLinkRecreates@PAGEOFF]
	add	w10, w10, #1
	str	w10, [x9, _gDisplayLinkRecreates@PAGEOFF]
Lloh2495:
	adrp	x9, l__unnamed_cfstring_.1207@PAGE
Lloh2496:
	add	x9, x9, l__unnamed_cfstring_.1207@PAGEOFF
Lloh2497:
	adrp	x10, l__unnamed_cfstring_.1204@PAGE
Lloh2498:
	add	x10, x10, l__unnamed_cfstring_.1204@PAGEOFF
	cmp	w8, #0
	csel	x8, x10, x9, ne
	ldr	d0, [x19, #32]
Lloh2499:
	adrp	x9, _gDisplayLinkCreates@PAGE
	adrp	x19, _gDisplayLinkFailures@PAGE
Lloh2500:
	ldr	w9, [x9, _gDisplayLinkCreates@PAGEOFF]
	ldr	w10, [x19, _gDisplayLinkFailures@PAGEOFF]
	stp	x9, x10, [sp, #16]
	str	d0, [sp, #8]
	str	x8, [sp]
Lloh2501:
	adrp	x0, l__unnamed_cfstring_.1201@PAGE
Lloh2502:
	add	x0, x0, l__unnamed_cfstring_.1201@PAGEOFF
	bl	_rl_log
Lloh2503:
	adrp	x0, l__unnamed_cfstring_.1210@PAGE
Lloh2504:
	add	x0, x0, l__unnamed_cfstring_.1210@PAGEOFF
	bl	_sc_try_create_display_link
	tbz	w0, #0, LBB58_5
LBB58_4:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB58_5:
	ldr	w8, [x19, _gDisplayLinkFailures@PAGEOFF]
	cmp	w8, #3
	b.lt	LBB58_4
; %bb.6:
	adrp	x8, _gUseTimerDriver@PAGE
	ldrb	w8, [x8, _gUseTimerDriver@PAGEOFF]
	tbnz	w8, #0, LBB58_4
; %bb.7:
Lloh2505:
	adrp	x0, l__unnamed_cfstring_.1213@PAGE
Lloh2506:
	add	x0, x0, l__unnamed_cfstring_.1213@PAGEOFF
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1758
	brk	#0xc471
Ltmp1758:
	b	_sc_use_timer_driver
	.loh AdrpLdr	Lloh2492, Lloh2493
	.loh AdrpAdd	Lloh2503, Lloh2504
	.loh AdrpAdd	Lloh2501, Lloh2502
	.loh AdrpLdr	Lloh2499, Lloh2500
	.loh AdrpAdd	Lloh2497, Lloh2498
	.loh AdrpAdd	Lloh2495, Lloh2496
	.loh AdrpAdrp	Lloh2494, Lloh2495
	.loh AdrpAdd	Lloh2505, Lloh2506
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
	tbz	x16, #62, Ltmp1759
	brk	#0xc471
Ltmp1759:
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
	tbz	x16, #62, Ltmp1760
	brk	#0xc471
Ltmp1760:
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
	.p2align	2                               ; -- Begin function sc_render_queue.cold.1
_sc_render_queue.cold.1:                ; @sc_render_queue.cold.1
	.cfi_startproc
; %bb.0:
Lloh2507:
	adrp	x0, _sc_render_queue.once@PAGE
Lloh2508:
	add	x0, x0, _sc_render_queue.once@PAGEOFF
Lloh2509:
	adrp	x1, ___block_literal_global.1181@PAGE
Lloh2510:
	add	x1, x1, ___block_literal_global.1181@PAGEOFF
	b	_dispatch_once
	.loh AdrpAdd	Lloh2509, Lloh2510
	.loh AdrpAdd	Lloh2507, Lloh2508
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
	.short	23455                           ; 0x5b9f
	.short	39443                           ; 0x9a13
	.short	30340                           ; 0x7684
	.short	12539                           ; 0x30fb
	.short	35201                           ; 0x8981
	.short	23455                           ; 0x5b9f
	.short	27231                           ; 0x6a5f
	.short	30906                           ; 0x78ba
	.short	35469                           ; 0x8a8d
	.short	65289                           ; 0xff09
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.33
l__unnamed_cfstring_.33:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.32
	.quad	13                              ; 0xd

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.35
l_.str.35:
	.short	20445                           ; 0x4fdd
	.short	35703                           ; 0x8b77
	.short	65288                           ; 0xff08
	.short	26410                           ; 0x672a
	.short	23550                           ; 0x5bfe
	.short	24540                           ; 0x5fdc
	.short	12539                           ; 0x30fb
	.short	36890                           ; 0x901a
	.short	24120                           ; 0x5e38
	.short	25551                           ; 0x63cf
	.short	30011                           ; 0x753b
	.short	65289                           ; 0xff09
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.36
l__unnamed_cfstring_.36:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.35
	.quad	12                              ; 0xc

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.38
l_.str.38:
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
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.39
l__unnamed_cfstring_.39:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.38
	.quad	18                              ; 0x12

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.41
l_.str.41:
	.short	20445                           ; 0x4fdd
	.short	35703                           ; 0x8b77
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.41
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"protect"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"protected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.48
l__unnamed_cfstring_.48:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.47
	.quad	9                               ; 0x9

.zerofill __DATA,__bss,_gCaptureProtection,8,3 ; @gCaptureProtection
	.section	__TEXT,__cstring,cstring_literals
l_.str.50:                              ; @.str.50
	.asciz	"[scriptcanvas] captureProtection=%@ (method=%@; normal rendering is always the safe fallback)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.51
l__unnamed_cfstring_.51:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.50
	.quad	93                              ; 0x5d

.zerofill __DATA,__bss,_gNativeReady,1,0 ; @gNativeReady
	.section	__TEXT,__cstring,cstring_literals
l_.str.53:                              ; @.str.53
	.asciz	"auto"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.54
l__unnamed_cfstring_.54:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.53
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gCaptureMethodHint,8,3 ; @gCaptureMethodHint
	.section	__TEXT,__cstring,cstring_literals
l_.str.56:                              ; @.str.56
	.asciz	"[scriptcanvas] captureProtectionMethod=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.57
l__unnamed_cfstring_.57:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.56
	.quad	41                              ; 0x29

.zerofill __DATA,__bss,_gOwner,8,3      ; @gOwner
	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.60
l__unnamed_cfstring_.60:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.59
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.62:                              ; @.str.62
	.asciz	"not injected: tap Inject on the Log tab first"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.63
l__unnamed_cfstring_.63:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.62
	.quad	45                              ; 0x2d

.zerofill __DATA,__bss,_gLastError,8,3  ; @gLastError
	.section	__TEXT,__cstring,cstring_literals
l_.str.65:                              ; @.str.65
	.asciz	"overlay window could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.66
l__unnamed_cfstring_.66:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.65
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"native canvas setup failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_gShown,1,0      ; @gShown
.zerofill __DATA,__bss,_gWin,8,3        ; @gWin
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

.zerofill __DATA,__bss,_gLastTickTime,8,3 ; @gLastTickTime
.zerofill __DATA,__bss,_gLastRecoverAt,8,3 ; @gLastRecoverAt
.zerofill __DATA,__bss,_gUseTimerDriver,1,0 ; @gUseTimerDriver
.zerofill __DATA,__bss,_gFallbackTimer,8,3 ; @gFallbackTimer
.zerofill __DATA,__bss,_gDisplayLink,8,3 ; @gDisplayLink
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"setPaused:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

.zerofill __DATA,__bss,_gDisplayLinkPaused,1,0 ; @gDisplayLinkPaused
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
.zerofill __DATA,__bss,_gCaptureFieldFirstResponder,1,0 ; @gCaptureFieldFirstResponder
.zerofill __DATA,__bss,_gCaptureFieldAlpha,4,2 ; @gCaptureFieldAlpha
.zerofill __DATA,__bss,_gCaptureFieldMode,32,0 ; @gCaptureFieldMode
.zerofill __DATA,__bss,_gCaptureFieldInfo,200,0 ; @gCaptureFieldInfo
.zerofill __DATA,__bss,_gCaptureHierarchy,256,0 ; @gCaptureHierarchy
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
l_.str.75:                              ; @.str.75
	.asciz	"overlay is not shown (call overlay.show first)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.76
l__unnamed_cfstring_.76:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.75
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.78:                              ; @.str.78
	.asciz	"scene is empty"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.79
l__unnamed_cfstring_.79:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.78
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.81:                              ; @.str.81
	.asciz	"scene too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.82
l__unnamed_cfstring_.82:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.81
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.84:                              ; @.str.84
	.asciz	"scene too large (%lu bytes > %u)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.85
l__unnamed_cfstring_.85:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.84
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"dataUsingEncoding:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.90"
_OBJC_CLASSLIST_REFERENCES_$_.90:
	.quad	_OBJC_CLASS_$_NSJSONSerialization

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"JSONObjectWithData:options:error:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.93"
_OBJC_CLASSLIST_REFERENCES_$_.93:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.95:                              ; @.str.95
	.asciz	"invalid scene JSON: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.96
l__unnamed_cfstring_.96:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.95
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.97:               ; @OBJC_METH_VAR_NAME_.97
	.asciz	"localizedDescription"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.98
_OBJC_SELECTOR_REFERENCES_.98:
	.quad	l_OBJC_METH_VAR_NAME_.97

	.section	__TEXT,__cstring,cstring_literals
l_.str.100:                             ; @.str.100
	.asciz	"not an object"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.100
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.103:                             ; @.str.103
	.asciz	"ops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.104
l__unnamed_cfstring_.104:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.103
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.107"
_OBJC_CLASSLIST_REFERENCES_$_.107:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__cstring,cstring_literals
l_.str.109:                             ; @.str.109
	.asciz	"scene ops must be an array"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.110
l__unnamed_cfstring_.110:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.109
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.111:              ; @OBJC_METH_VAR_NAME_.111
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.112
_OBJC_SELECTOR_REFERENCES_.112:
	.quad	l_OBJC_METH_VAR_NAME_.111

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"scene has too many ops (%lu > %u)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	33                              ; 0x21

.zerofill __DATA,__bss,_gPendingScene,8,3 ; @gPendingScene
.zerofill __DATA,__bss,_gPendingGen,4,2 ; @gPendingGen
	.section	__TEXT,__cstring,cstring_literals
l_.str.117:                             ; @.str.117
	.asciz	"HTML too large (max 512 KiB)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.118
l__unnamed_cfstring_.118:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.117
	.quad	28                              ; 0x1c

.zerofill __DATA,__bss,_script_canvas_load_html.logged,1,2 ; @script_canvas_load_html.logged
	.section	__TEXT,__cstring,cstring_literals
l_.str.120:                             ; @.str.120
	.asciz	"[scriptcanvas] loadHTML: custom HTML is ignored by the native CoreGraphics renderer (API kept for compatibility)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.121
l__unnamed_cfstring_.121:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.120
	.quad	112                             ; 0x70

	.section	__TEXT,__cstring,cstring_literals
l_.str.123:                             ; @.str.123
	.asciz	"script too large"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.124
l__unnamed_cfstring_.124:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.123
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gEvalIgnores,4,2 ; @gEvalIgnores
	.section	__TEXT,__cstring,cstring_literals
l_.str.126:                             ; @.str.126
	.asciz	"[scriptcanvas] eval: JavaScript evaluation is a no-op in the native renderer (API kept for compatibility)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.127
l__unnamed_cfstring_.127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.126
	.quad	105                             ; 0x69

.zerofill __DATA,__bss,_gTitleLast,8,3  ; @gTitleLast
.zerofill __DATA,__bss,_gLastTitleChange,8,3 ; @gLastTitleChange
	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"deviceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	17                              ; 0x11

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.131"
_OBJC_CLASSLIST_REFERENCES_$_.131:
	.quad	_OBJC_CLASS_$_NSNumber

.zerofill __DATA,__bss,_gDevOrientRaw,4,2 ; @gDevOrientRaw
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.132:              ; @OBJC_METH_VAR_NAME_.132
	.asciz	"numberWithInt:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.133
_OBJC_SELECTOR_REFERENCES_.133:
	.quad	l_OBJC_METH_VAR_NAME_.132

	.section	__TEXT,__cstring,cstring_literals
l_.str.135:                             ; @.str.135
	.asciz	"statusBarOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.136
l__unnamed_cfstring_.136:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.135
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gStatusBarOrientRaw,4,2 ; @gStatusBarOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.asciz	"sceneOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.139
l__unnamed_cfstring_.139:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.138
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gSceneOrientRaw,4,2 ; @gSceneOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.141:                             ; @.str.141
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.142
l__unnamed_cfstring_.142:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.141
	.quad	26                              ; 0x1a

.zerofill __DATA,__bss,_gActiveOrientRaw,4,2 ; @gActiveOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"fbsOrientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	14                              ; 0xe

.zerofill __DATA,__bss,_gFbsOrientRaw,4,2 ; @gFbsOrientRaw
	.section	__TEXT,__cstring,cstring_literals
l_.str.147:                             ; @.str.147
	.asciz	"rotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.148
l__unnamed_cfstring_.148:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.147
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"source"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.151
l__unnamed_cfstring_.151:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.150
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.153:                             ; @.str.153
	.asciz	"windowWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.154
l__unnamed_cfstring_.154:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.153
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__cstring,cstring_literals
l_.str.158:                             ; @.str.158
	.asciz	"windowHeight"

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
	.asciz	"logicalWidth"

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
	.asciz	"logicalHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.165
l__unnamed_cfstring_.165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.164
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.167:                             ; @.str.167
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.168
l__unnamed_cfstring_.168:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.167
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"renderer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"native"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.175:              ; @OBJC_METH_VAR_NAME_.175
	.asciz	"dictionaryWithObjects:forKeys:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.176
_OBJC_SELECTOR_REFERENCES_.176:
	.quad	l_OBJC_METH_VAR_NAME_.175

.zerofill __DATA,__bss,_gTitleSeen,1,0  ; @gTitleSeen
.zerofill __DATA,__bss,_gTitleReady,1,0 ; @gTitleReady
.zerofill __DATA,__bss,_gDrawClearMs,8,3 ; @gDrawClearMs
.zerofill __DATA,__bss,_gDrawRenderMs,8,3 ; @gDrawRenderMs
.zerofill __DATA,__bss,_gDrawPresentMs,8,3 ; @gDrawPresentMs
.zerofill __DATA,__bss,_gDrawOverheadMs,8,3 ; @gDrawOverheadMs
.zerofill __DATA,__bss,_gSlotHasImages,1,0 ; @gSlotHasImages
.zerofill __DATA,__bss,_gDisplayLinkValid,1,0 ; @gDisplayLinkValid
.zerofill __DATA,__bss,_gDisplayLinkCreates,4,2 ; @gDisplayLinkCreates
.zerofill __DATA,__bss,_gDisplayLinkRecreates,4,2 ; @gDisplayLinkRecreates
.zerofill __DATA,__bss,_gDisplayLinkFailures,4,2 ; @gDisplayLinkFailures
.zerofill __DATA,__bss,_gLastDrawTime,8,3 ; @gLastDrawTime
	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gRenderScale
_gRenderScale:
	.quad	0x3ff0000000000000              ; double 1

.zerofill __DATA,__bss,_gBufW,4,2       ; @gBufW
.zerofill __DATA,__bss,_gBufH,4,2       ; @gBufH
.zerofill __DATA,__bss,_gPresentCalls,8,3 ; @gPresentCalls
.zerofill __DATA,__bss,_gLegacyPresentCalls,8,3 ; @gLegacyPresentCalls
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.177:              ; @OBJC_METH_VAR_NAME_.177
	.asciz	"stringWithUTF8String:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.178
_OBJC_SELECTOR_REFERENCES_.178:
	.quad	l_OBJC_METH_VAR_NAME_.177

	.section	__TEXT,__cstring,cstring_literals
l_.str.180:                             ; @.str.180
	.asciz	"none (auto method: no probing)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.181
l__unnamed_cfstring_.181:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.180
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.183:                             ; @.str.183
	.asciz	"shown"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.184
l__unnamed_cfstring_.184:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.183
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"ready"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.187
l__unnamed_cfstring_.187:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.186
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"titleSeen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.190
l__unnamed_cfstring_.190:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.189
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"mode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"rendererMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"driver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.201:                             ; @.str.201
	.asciz	"timer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.202
l__unnamed_cfstring_.202:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.201
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.204:                             ; @.str.204
	.asciz	"CADisplayLink"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.205
l__unnamed_cfstring_.205:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.204
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.207:                             ; @.str.207
	.asciz	"none"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.208
l__unnamed_cfstring_.208:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.207
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.210:                             ; @.str.210
	.asciz	"driverReason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.211
l__unnamed_cfstring_.211:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.210
	.quad	12                              ; 0xc

.zerofill __DATA,__bss,_gDriverReason,160,0 ; @gDriverReason
	.section	__TEXT,__cstring,cstring_literals
l_.str.212:                             ; @.str.212
	.asciz	"unknown"

l_.str.214:                             ; @.str.214
	.asciz	"displayLinkValid"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.215
l__unnamed_cfstring_.215:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.214
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.217:                             ; @.str.217
	.asciz	"displayLinkPaused"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.218
l__unnamed_cfstring_.218:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.217
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.220:                             ; @.str.220
	.asciz	"displayLinkCreates"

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
	.asciz	"displayLinkRecreates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.224
l__unnamed_cfstring_.224:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.223
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.226:                             ; @.str.226
	.asciz	"displayLinkFailures"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.227
l__unnamed_cfstring_.227:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.226
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.229:                             ; @.str.229
	.asciz	"fallbackTimer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.230
l__unnamed_cfstring_.230:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.229
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.232:                             ; @.str.232
	.asciz	"fallbackHz"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.233
l__unnamed_cfstring_.233:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.232
	.quad	10                              ; 0xa

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gDeviceMaxFps
_gDeviceMaxFps:
	.long	60                              ; 0x3c

	.section	__TEXT,__cstring,cstring_literals
l_.str.235:                             ; @.str.235
	.asciz	"lastTickAgeMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.236
l__unnamed_cfstring_.236:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.235
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.237:                             ; @.str.237
	.asciz	"i"

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_
l__unnamed_nsconstantintegernumber_:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.237
	.quad	-1                              ; 0xffffffffffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.239:                             ; @.str.239
	.asciz	"lastDrawAgeMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.240
l__unnamed_cfstring_.240:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.239
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.242:                             ; @.str.242
	.asciz	"htmlMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.243
l__unnamed_cfstring_.243:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.242
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.245:                             ; @.str.245
	.asciz	"custom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.246
l__unnamed_cfstring_.246:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.245
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.248:                             ; @.str.248
	.asciz	"default"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.249
l__unnamed_cfstring_.249:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.248
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.251:                             ; @.str.251
	.asciz	"htmlIgnored"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.252
l__unnamed_cfstring_.252:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.251
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.254:                             ; @.str.254
	.asciz	"recording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.255
l__unnamed_cfstring_.255:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.254
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.257:                             ; @.str.257
	.asciz	"recordMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.258
l__unnamed_cfstring_.258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.257
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"hiddenForRecording"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"visible"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.264
l__unnamed_cfstring_.264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.263
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"recordMethod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.269:                             ; @.str.269
	.asciz	"UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+layer.hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.270
l__unnamed_cfstring_.270:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.269
	.quad	70                              ; 0x46

	.section	__TEXT,__cstring,cstring_literals
l_.str.272:                             ; @.str.272
	.asciz	"captureObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.273
l__unnamed_cfstring_.273:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.272
	.quad	15                              ; 0xf

.zerofill __DATA,__bss,_gCaptureObserverRegistered,1,0 ; @gCaptureObserverRegistered
	.section	__TEXT,__cstring,cstring_literals
l_.str.275:                             ; @.str.275
	.asciz	"captureProtection"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.276
l__unnamed_cfstring_.276:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.275
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"captureProtected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.279
l__unnamed_cfstring_.279:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.278
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"captureSupported"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.282
l__unnamed_cfstring_.282:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.281
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.284:                             ; @.str.284
	.asciz	"captureDisabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.285
l__unnamed_cfstring_.285:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.284
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.287:                             ; @.str.287
	.asciz	"captureMethod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.288
l__unnamed_cfstring_.288:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.287
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.290:                             ; @.str.290
	.asciz	"captureMethodHint"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.291
l__unnamed_cfstring_.291:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.290
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.293:                             ; @.str.293
	.asciz	"captureCandidates"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.294
l__unnamed_cfstring_.294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.293
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.296:                             ; @.str.296
	.asciz	"captureFirstResponder"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.297
l__unnamed_cfstring_.297:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.296
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.299:                             ; @.str.299
	.asciz	"captureFieldAlpha"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.300
l__unnamed_cfstring_.300:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.299
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.302:                             ; @.str.302
	.asciz	"captureFieldMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.303
l__unnamed_cfstring_.303:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.302
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.305:                             ; @.str.305
	.asciz	"captureFieldInfo"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.306
l__unnamed_cfstring_.306:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.305
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.308:                             ; @.str.308
	.asciz	"captureHierarchy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.309
l__unnamed_cfstring_.309:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.308
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.311:                             ; @.str.311
	.asciz	"captureWindowLayerReparented"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.312
l__unnamed_cfstring_.312:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.311
	.quad	28                              ; 0x1c

.zerofill __DATA,__bss,_gCaptureReparented,1,0 ; @gCaptureReparented
	.section	__TEXT,__cstring,cstring_literals
l_.str.314:                             ; @.str.314
	.asciz	"captureReparented"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.315
l__unnamed_cfstring_.315:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.314
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.317:                             ; @.str.317
	.asciz	"captureTextField"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.318
l__unnamed_cfstring_.318:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.317
	.quad	16                              ; 0x10

.zerofill __DATA,__bss,_gSecureField,8,3 ; @gSecureField
	.section	__TEXT,__cstring,cstring_literals
l_.str.320:                             ; @.str.320
	.asciz	"owner"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.321
l__unnamed_cfstring_.321:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.320
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.323:                             ; @.str.323
	.asciz	"title"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.324
l__unnamed_cfstring_.324:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.323
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.326:                             ; @.str.326
	.asciz	"fps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.327
l__unnamed_cfstring_.327:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.326
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.329:                             ; @.str.329
	.asciz	"drawFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.330
l__unnamed_cfstring_.330:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.329
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.332:                             ; @.str.332
	.asciz	"targetFps"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.333
l__unnamed_cfstring_.333:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.332
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
	.asciz	"preferredFrameRateRange"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.336
l__unnamed_cfstring_.336:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.335
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.338:                             ; @.str.338
	.asciz	"min"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.339
l__unnamed_cfstring_.339:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.338
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.340:              ; @OBJC_METH_VAR_NAME_.340
	.asciz	"numberWithFloat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.341
_OBJC_SELECTOR_REFERENCES_.341:
	.quad	l_OBJC_METH_VAR_NAME_.340

	.section	__TEXT,__cstring,cstring_literals
l_.str.343:                             ; @.str.343
	.asciz	"max"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.344
l__unnamed_cfstring_.344:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.343
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.346:                             ; @.str.346
	.asciz	"preferred"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.347
l__unnamed_cfstring_.347:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.346
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.349:                             ; @.str.349
	.asciz	"applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.350
l__unnamed_cfstring_.350:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.349
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.352:                             ; @.str.352
	.asciz	"selector"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.353
l__unnamed_cfstring_.353:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.352
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.355:                             ; @.str.355
	.asciz	"draw_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.356
l__unnamed_cfstring_.356:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.355
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.358:                             ; @.str.358
	.asciz	"renderRotation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.359
l__unnamed_cfstring_.359:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.358
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.361:                             ; @.str.361
	.asciz	"rendererScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.362
l__unnamed_cfstring_.362:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.361
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.364:                             ; @.str.364
	.asciz	"renderScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.365
l__unnamed_cfstring_.365:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.364
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.367:                             ; @.str.367
	.asciz	"pixelWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.368
l__unnamed_cfstring_.368:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.367
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.370:                             ; @.str.370
	.asciz	"pixelHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.371
l__unnamed_cfstring_.371:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.370
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.373:                             ; @.str.373
	.asciz	"stride"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.374
l__unnamed_cfstring_.374:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.373
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gBufStride,4,2  ; @gBufStride
	.section	__TEXT,__cstring,cstring_literals
l_.str.376:                             ; @.str.376
	.asciz	"slotCount"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.377
l__unnamed_cfstring_.377:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.376
	.quad	9                               ; 0x9

	.section	__DATA,__objc_intobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantintegernumber_.379
l__unnamed_nsconstantintegernumber_.379:
	.quad	_OBJC_CLASS_$_NSConstantIntegerNumber@AUTH(da,27361,addr)
	.quad	l_.str.237
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.381:                             ; @.str.381
	.asciz	"presentMode"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.382
l__unnamed_cfstring_.382:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.381
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.384:                             ; @.str.384
	.asciz	"zeroCopySharedCGImage"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.385
l__unnamed_cfstring_.385:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.384
	.quad	21                              ; 0x15

	.section	__TEXT,__cstring,cstring_literals
l_.str.387:                             ; @.str.387
	.asciz	"legacyCGBitmapCopy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.388
l__unnamed_cfstring_.388:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.387
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.390:                             ; @.str.390
	.asciz	"remoteCallsPerFrame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.391
l__unnamed_cfstring_.391:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.390
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.393:                             ; @.str.393
	.asciz	"presentCalls"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.394
l__unnamed_cfstring_.394:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.393
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.396:                             ; @.str.396
	.asciz	"legacyPresentCalls"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.397
l__unnamed_cfstring_.397:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.396
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.399:                             ; @.str.399
	.asciz	"drawMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.400
l__unnamed_cfstring_.400:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.399
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.402:                             ; @.str.402
	.asciz	"clearMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.403
l__unnamed_cfstring_.403:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.402
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.405:                             ; @.str.405
	.asciz	"renderMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.406
l__unnamed_cfstring_.406:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.405
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.408:                             ; @.str.408
	.asciz	"presentMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.409
l__unnamed_cfstring_.409:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.408
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.411:                             ; @.str.411
	.asciz	"overheadMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.412
l__unnamed_cfstring_.412:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.411
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"sceneParseMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.417:                             ; @.str.417
	.asciz	"lastSceneParseMs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.418
l__unnamed_cfstring_.418:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.417
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.420:                             ; @.str.420
	.asciz	"textCache"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.421
l__unnamed_cfstring_.421:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.420
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.423:                             ; @.str.423
	.asciz	"fonts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.424
l__unnamed_cfstring_.424:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.423
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gFontCount,4,2  ; @gFontCount
	.section	__TEXT,__cstring,cstring_literals
l_.str.426:                             ; @.str.426
	.asciz	"lines"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.427
l__unnamed_cfstring_.427:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.426
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gLineCount,4,2  ; @gLineCount
	.section	__TEXT,__cstring,cstring_literals
l_.str.429:                             ; @.str.429
	.asciz	"viewport"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.430
l__unnamed_cfstring_.430:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.429
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.432:                             ; @.str.432
	.asciz	"innerWidth"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.433
l__unnamed_cfstring_.433:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.432
	.quad	10                              ; 0xa

.zerofill __DATA,__bss,_gViewW,8,3      ; @gViewW
	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"innerHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gViewH,8,3      ; @gViewH
	.section	__TEXT,__cstring,cstring_literals
l_.str.438:                             ; @.str.438
	.asciz	"dpr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.439
l__unnamed_cfstring_.439:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.438
	.quad	3                               ; 0x3

.zerofill __DATA,__bss,_gDpr,8,3        ; @gDpr
	.section	__TEXT,__cstring,cstring_literals
l_.str.441:                             ; @.str.441
	.asciz	"visualViewportOffsetTop"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.442
l__unnamed_cfstring_.442:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.441
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.444:                             ; @.str.444
	.asciz	"visualViewportOffsetLeft"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.445
l__unnamed_cfstring_.445:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.444
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.447:                             ; @.str.447
	.asciz	"visualViewportHeight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.448
l__unnamed_cfstring_.448:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.447
	.quad	20                              ; 0x14

.zerofill __DATA,__bss,_gVH,8,3         ; @gVH
	.section	__TEXT,__cstring,cstring_literals
l_.str.450:                             ; @.str.450
	.asciz	"pushes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.451
l__unnamed_cfstring_.451:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.450
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.452:              ; @OBJC_METH_VAR_NAME_.452
	.asciz	"numberWithUnsignedLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.453
_OBJC_SELECTOR_REFERENCES_.453:
	.quad	l_OBJC_METH_VAR_NAME_.452

	.section	__TEXT,__cstring,cstring_literals
l_.str.455:                             ; @.str.455
	.asciz	"dropped"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.456
l__unnamed_cfstring_.456:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.455
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.458:                             ; @.str.458
	.asciz	"send_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.459
l__unnamed_cfstring_.459:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.458
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.461:                             ; @.str.461
	.asciz	"last_send_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.462
l__unnamed_cfstring_.462:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.461
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.464:                             ; @.str.464
	.asciz	"last_send_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.465
l__unnamed_cfstring_.465:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.464
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.467:                             ; @.str.467
	.asciz	"last_drop_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.468
l__unnamed_cfstring_.468:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.467
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.470:                             ; @.str.470
	.asciz	"last_drop_reason"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.471
l__unnamed_cfstring_.471:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.470
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.473:                             ; @.str.473
	.asciz	"backpressured"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.474
l__unnamed_cfstring_.474:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.473
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.476:                             ; @.str.476
	.asciz	"probe_sends"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.477
l__unnamed_cfstring_.477:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.476
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.479:                             ; @.str.479
	.asciz	"backpressure_drops"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.480
l__unnamed_cfstring_.480:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.479
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.482:                             ; @.str.482
	.asciz	"max_ewma_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.483
l__unnamed_cfstring_.483:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.482
	.quad	11                              ; 0xb

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_
l__unnamed_nsconstantdoublenumber_:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4054000000000000              ; double 80

	.section	__TEXT,__cstring,cstring_literals
l_.str.485:                             ; @.str.485
	.asciz	"probe_interval_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.486
l__unnamed_cfstring_.486:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.485
	.quad	17                              ; 0x11

	.section	__DATA,__objc_doubleobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantdoublenumber_.488
l__unnamed_nsconstantdoublenumber_.488:
	.quad	_OBJC_CLASS_$_NSConstantDoubleNumber@AUTH(da,27361,addr)
	.quad	0x4087700000000000              ; double 750

	.section	__TEXT,__cstring,cstring_literals
l_.str.490:                             ; @.str.490
	.asciz	"last_scene_bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.491
l__unnamed_cfstring_.491:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.490
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.492:              ; @OBJC_METH_VAR_NAME_.492
	.asciz	"numberWithLong:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.493
_OBJC_SELECTOR_REFERENCES_.493:
	.quad	l_OBJC_METH_VAR_NAME_.492

	.section	__TEXT,__cstring,cstring_literals
l_.str.495:                             ; @.str.495
	.asciz	"title_age_ms"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.496
l__unnamed_cfstring_.496:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.495
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.498:                             ; @.str.498
	.asciz	"lastError"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.499
l__unnamed_cfstring_.499:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.498
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.501:                             ; @.str.501
	.asciz	"orientation"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.502
l__unnamed_cfstring_.502:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.501
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.504:                             ; @.str.504
	.asciz	"window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.505
l__unnamed_cfstring_.505:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.504
	.quad	6                               ; 0x6

.zerofill __DATA,__bss,_gRoot,8,3       ; @gRoot
.zerofill __DATA,__bss,_gLayer,8,3      ; @gLayer
.zerofill __DATA,__bss,_gRenderQueue,8,3 ; @gRenderQueue
.zerofill __DATA,__bss,_gWinRemoteClass,8,3 ; @gWinRemoteClass
.zerofill __DATA,__bss,_gWinHitTestTarget,8,3 ; @gWinHitTestTarget
.zerofill __DATA,__bss,_gActiveScene,8,3 ; @gActiveScene
.zerofill __DATA,__bss,_gScreenRemote,8,3 ; @gScreenRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.506:                             ; @.str.506
	.asciz	"isCaptured"

	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gExecLock
_gExecLock:
	.quad	850045863                       ; 0x32aaaba7
	.space	56

	.section	__TEXT,__cstring,cstring_literals
l_.str.508:                             ; @.str.508
	.asciz	"[scriptcanvas] screen capture state: isCaptured=%d recordMode=%@ hiddenForRecording=%d method=UIScreen.isCaptured+UIScreenCapturedDidChangeNotification+layer.hidden observer=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.509
l__unnamed_cfstring_.509:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.508
	.quad	176                             ; 0xb0

.zerofill __DATA,__bss,_gLayerRemote,8,3 ; @gLayerRemote
	.section	__TEXT,__cstring,cstring_literals
l_.str.510:                             ; @.str.510
	.asciz	"setHidden:"

l_.str.511:                             ; @.str.511
	.asciz	"setContents:"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.512:              ; @OBJC_METH_VAR_NAME_.512
	.asciz	"lowercaseString"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.513
_OBJC_SELECTOR_REFERENCES_.513:
	.quad	l_OBJC_METH_VAR_NAME_.512

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.514"
_OBJC_CLASSLIST_REFERENCES_$_.514:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.515:              ; @OBJC_METH_VAR_NAME_.515
	.asciz	"whitespaceAndNewlineCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.516
_OBJC_SELECTOR_REFERENCES_.516:
	.quad	l_OBJC_METH_VAR_NAME_.515

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.517:              ; @OBJC_METH_VAR_NAME_.517
	.asciz	"stringByTrimmingCharactersInSet:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.518
_OBJC_SELECTOR_REFERENCES_.518:
	.quad	l_OBJC_METH_VAR_NAME_.517

	.section	__TEXT,__cstring,cstring_literals
l_.str.520:                             ; @.str.520
	.asciz	"normal"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.521
l__unnamed_cfstring_.521:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.520
	.quad	6                               ; 0x6

	.section	__TEXT,__ustring
	.p2align	1, 0x0                          ; @.str.523
l_.str.523:
	.short	33258                           ; 0x81ea
	.short	21205                           ; 0x52d5
	.short	0                               ; 0x0

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.524
l__unnamed_cfstring_.524:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	2000                            ; 0x7d0
	.space	4
	.quad	l_.str.523
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.526:                             ; @.str.526
	.asciz	"textfield_fr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.527
l__unnamed_cfstring_.527:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.526
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.529:                             ; @.str.529
	.asciz	"textfieldfr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.530
l__unnamed_cfstring_.530:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.529
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.532:                             ; @.str.532
	.asciz	"securetextfield_fr"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.533
l__unnamed_cfstring_.533:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.532
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.535:                             ; @.str.535
	.asciz	"textfield_reparent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.536
l__unnamed_cfstring_.536:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.535
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.538:                             ; @.str.538
	.asciz	"textfieldreparent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.539
l__unnamed_cfstring_.539:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.538
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.541:                             ; @.str.541
	.asciz	"securetextfield_reparent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.542
l__unnamed_cfstring_.542:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.541
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.544:                             ; @.str.544
	.asciz	"textfield"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.545
l__unnamed_cfstring_.545:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.544
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.547:                             ; @.str.547
	.asciz	"securetextfield"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.548
l__unnamed_cfstring_.548:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.547
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.550:                             ; @.str.550
	.asciz	"filters"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.551
l__unnamed_cfstring_.551:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.550
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.553:                             ; @.str.553
	.asciz	"filter"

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
	.asciz	"layersecure"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.557
l__unnamed_cfstring_.557:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.556
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.559:                             ; @.str.559
	.asciz	"layer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.560
l__unnamed_cfstring_.560:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.559
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.562:                             ; @.str.562
	.asciz	"secure"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.563
l__unnamed_cfstring_.563:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.562
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.565:                             ; @.str.565
	.asciz	"_setsecure:"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.566
l__unnamed_cfstring_.566:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.565
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.568:                             ; @.str.568
	.asciz	"all"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.569
l__unnamed_cfstring_.569:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.568
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.570:              ; @OBJC_METH_VAR_NAME_.570
	.asciz	"remote"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.571
_OBJC_SELECTOR_REFERENCES_.571:
	.quad	l_OBJC_METH_VAR_NAME_.570

.zerofill __DATA,__bss,_gCaptureWinSetter,72,0 ; @gCaptureWinSetter
.zerofill __DATA,__bss,_gCaptureLayerSetter,72,0 ; @gCaptureLayerSetter
.zerofill __DATA,__bss,_gCaptureUsedFilters,1,0 ; @gCaptureUsedFilters
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.572:              ; @OBJC_METH_VAR_NAME_.572
	.asciz	"setFilters:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.573
_OBJC_SELECTOR_REFERENCES_.573:
	.quad	l_OBJC_METH_VAR_NAME_.572

.zerofill __DATA,__bss,_gCaptureUsedField,1,0 ; @gCaptureUsedField
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.574"
_OBJC_CLASSLIST_REFERENCES_$_.574:
	.quad	_OBJC_CLASS_$_UITextField

.zerofill __DATA,__bss,_gBounds.0,8,3   ; @gBounds.0
.zerofill __DATA,__bss,_gBounds.1,8,3   ; @gBounds.1
.zerofill __DATA,__bss,_gBounds.2,8,3   ; @gBounds.2
.zerofill __DATA,__bss,_gBounds.3,8,3   ; @gBounds.3
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.575:              ; @OBJC_METH_VAR_NAME_.575
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.576
_OBJC_SELECTOR_REFERENCES_.576:
	.quad	l_OBJC_METH_VAR_NAME_.575

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.577:              ; @OBJC_METH_VAR_NAME_.577
	.asciz	"setSecureTextEntry:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.578
_OBJC_SELECTOR_REFERENCES_.578:
	.quad	l_OBJC_METH_VAR_NAME_.577

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.579:              ; @OBJC_METH_VAR_NAME_.579
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.580
_OBJC_SELECTOR_REFERENCES_.580:
	.quad	l_OBJC_METH_VAR_NAME_.579

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.581:              ; @OBJC_METH_VAR_NAME_.581
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.582
_OBJC_SELECTOR_REFERENCES_.582:
	.quad	l_OBJC_METH_VAR_NAME_.581

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.583"
_OBJC_CLASSLIST_REFERENCES_$_.583:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.584:              ; @OBJC_METH_VAR_NAME_.584
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.585
_OBJC_SELECTOR_REFERENCES_.585:
	.quad	l_OBJC_METH_VAR_NAME_.584

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.586:              ; @OBJC_METH_VAR_NAME_.586
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.587
_OBJC_SELECTOR_REFERENCES_.587:
	.quad	l_OBJC_METH_VAR_NAME_.586

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.588:              ; @OBJC_METH_VAR_NAME_.588
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.589
_OBJC_SELECTOR_REFERENCES_.589:
	.quad	l_OBJC_METH_VAR_NAME_.588

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.590:              ; @OBJC_METH_VAR_NAME_.590
	.asciz	"setTintColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.591
_OBJC_SELECTOR_REFERENCES_.591:
	.quad	l_OBJC_METH_VAR_NAME_.590

	.section	__TEXT,__cstring,cstring_literals
l_.str.593:                             ; @.str.593
	.asciz	" "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.594
l__unnamed_cfstring_.594:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.593
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.595:              ; @OBJC_METH_VAR_NAME_.595
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.596
_OBJC_SELECTOR_REFERENCES_.596:
	.quad	l_OBJC_METH_VAR_NAME_.595

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.597:              ; @OBJC_METH_VAR_NAME_.597
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.598
_OBJC_SELECTOR_REFERENCES_.598:
	.quad	l_OBJC_METH_VAR_NAME_.597

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.599"
_OBJC_CLASSLIST_REFERENCES_$_.599:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.600:              ; @OBJC_METH_VAR_NAME_.600
	.asciz	"setInputView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.601
_OBJC_SELECTOR_REFERENCES_.601:
	.quad	l_OBJC_METH_VAR_NAME_.600

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.602:              ; @OBJC_METH_VAR_NAME_.602
	.asciz	"setInputAccessoryView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.603
_OBJC_SELECTOR_REFERENCES_.603:
	.quad	l_OBJC_METH_VAR_NAME_.602

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.604:              ; @OBJC_METH_VAR_NAME_.604
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.605
_OBJC_SELECTOR_REFERENCES_.605:
	.quad	l_OBJC_METH_VAR_NAME_.604

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.606:              ; @OBJC_METH_VAR_NAME_.606
	.asciz	"setNeedsLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.607
_OBJC_SELECTOR_REFERENCES_.607:
	.quad	l_OBJC_METH_VAR_NAME_.606

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.608:              ; @OBJC_METH_VAR_NAME_.608
	.asciz	"layoutIfNeeded"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.609
_OBJC_SELECTOR_REFERENCES_.609:
	.quad	l_OBJC_METH_VAR_NAME_.608

	.section	__TEXT,__cstring,cstring_literals
l_.str.610:                             ; @.str.610
	.asciz	"textfield"

l_.str.611:                             ; @.str.611
	.asciz	"_fr"

l_.str.612:                             ; @.str.612
	.asciz	"reparent"

l_.str.613:                             ; @.str.613
	.asciz	"all"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.614:              ; @OBJC_METH_VAR_NAME_.614
	.asciz	"becomeFirstResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.615
_OBJC_SELECTOR_REFERENCES_.615:
	.quad	l_OBJC_METH_VAR_NAME_.614

	.section	__TEXT,__cstring,cstring_literals
l_.str.616:                             ; @.str.616
	.asciz	"secureUITextField(mode=%s frame=%.0fx%.0f alpha=1.00 firstResponder=%d inputView=empty clearContent=yes)"

l_.str.618:                             ; @.str.618
	.asciz	"[scriptcanvas] capture step: %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.619
l__unnamed_cfstring_.619:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.618
	.quad	31                              ; 0x1f

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.620:              ; @OBJC_METH_VAR_NAME_.620
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.621
_OBJC_SELECTOR_REFERENCES_.621:
	.quad	l_OBJC_METH_VAR_NAME_.620

	.section	__TEXT,__cstring,cstring_literals
l_.str.622:                             ; @.str.622
	.asciz	"superlayer"

l_.str.623:                             ; @.str.623
	.asciz	"addSublayer:"

.zerofill __DATA,__bss,_gFieldLayerRemote,8,3 ; @gFieldLayerRemote
.zerofill __DATA,__bss,_gOrigRootLayerSuper,8,3 ; @gOrigRootLayerSuper
l_.str.624:                             ; @.str.624
	.asciz	"window.layer(0x%llx)->constraints; field.layer(0x%llx)->window.superlayer(0x%llx); window.layer->canvas(0x%llx class=%s sublayers=%llu)"

l_.str.625:                             ; @.str.625
	.asciz	"?"

l_.str.627:                             ; @.str.627
	.asciz	"[scriptcanvas] capture step: layerReparent ok: %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.628
l__unnamed_cfstring_.628:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.627
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.629:                             ; @.str.629
	.asciz	"layerReparent skipped (winLayer=0x%llx winSuper=0x%llx fieldLayer=0x%llx canvas=0x%llx class=%s sublayers=%llu)"

l_.str.630:                             ; @.str.630
	.asciz	"normal UIView hierarchy (secure field added to window, no layer reparent)"

l_.str.632:                             ; @.str.632
	.asciz	"[scriptcanvas] capture step: secure UITextField failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.633
l__unnamed_cfstring_.633:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.632
	.quad	58                              ; 0x3a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.634:              ; @OBJC_METH_VAR_NAME_.634
	.asciz	"resignFirstResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.635
_OBJC_SELECTOR_REFERENCES_.635:
	.quad	l_OBJC_METH_VAR_NAME_.634

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.636:              ; @OBJC_METH_VAR_NAME_.636
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.637
_OBJC_SELECTOR_REFERENCES_.637:
	.quad	l_OBJC_METH_VAR_NAME_.636

	.section	__TEXT,__cstring,cstring_literals
l_.str.638:                             ; @.str.638
	.asciz	"sublayers"

l_.str.639:                             ; @.str.639
	.asciz	"count"

l_.str.640:                             ; @.str.640
	.asciz	"objectAtIndex:"

l_.str.641:                             ; @.str.641
	.asciz	"object_getClassName"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.642:              ; @OBJC_METH_VAR_NAME_.642
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.643
_OBJC_SELECTOR_REFERENCES_.643:
	.quad	l_OBJC_METH_VAR_NAME_.642

	.section	__TEXT,__cstring,cstring_literals
l_.str.644:                             ; @.str.644
	.space	1

l_.str.645:                             ; @.str.645
	.asciz	"Canvas"

l_.str.646:                             ; @.str.646
	.asciz	"Secure"

l_.str.647:                             ; @.str.647
	.asciz	"canvas"

l_.str.648:                             ; @.str.648
	.asciz	"removeFromSuperlayer"

l_.str.650:                             ; @.str.650
	.asciz	"[scriptcanvas] capture step: hierarchy restored (window.layer back to its superlayer; secure field layer removed)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.651
l__unnamed_cfstring_.651:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.650
	.quad	113                             ; 0x71

	.section	__TEXT,__cstring,cstring_literals
l_.str.652:                             ; @.str.652
	.asciz	"off (normal rendering)"

l_.str.654:                             ; @.str.654
	.asciz	"[scriptcanvas] capture protection off: normal rendering"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.655
l__unnamed_cfstring_.655:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.654
	.quad	55                              ; 0x37

	.section	__TEXT,__cstring,cstring_literals
l_.str.656:                             ; @.str.656
	.asciz	"none (auto fallback: normal rendering; choose experimental captureProtectionMethod)"

l_.str.658:                             ; @.str.658
	.asciz	"[scriptcanvas] capture protection requested with method=auto -> normal rendering fallback (experimental methods: textfield|textfield_fr|textfield_reparent|filters|all)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.659
l__unnamed_cfstring_.659:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.658
	.quad	167                             ; 0xa7

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @kCapBoolSetters
_kCapBoolSetters:
	.quad	l_.str.725
	.quad	l_.str.726
	.quad	l_.str.732
	.quad	l_.str.733
	.quad	l_.str.743
	.quad	l_.str.744
	.quad	l_.str.747
	.quad	l_.str.748
	.quad	l_.str.751
	.quad	l_.str.752
	.quad	l_.str.763
	.quad	l_.str.764
	.quad	l_.str.775
	.quad	l_.str.776
	.quad	l_.str.796
	.quad	l_.str.797
	.quad	l_.str.794
	.quad	l_.str.795
	.quad	l_.str.816
	.quad	l_.str.817

	.section	__TEXT,__cstring,cstring_literals
l_.str.660:                             ; @.str.660
	.asciz	"respondsToSelector:"

l_.str.661:                             ; @.str.661
	.asciz	"isSecure"

l_.str.662:                             ; @.str.662
	.asciz	"_isSecure"

l_.str.663:                             ; @.str.663
	.asciz	"UIWindow.%s(verified=%d)"

l_.str.664:                             ; @.str.664
	.asciz	"CALayer.%s"

l_.str.665:                             ; @.str.665
	.asciz	"textfield_reparent"

l_.str.666:                             ; @.str.666
	.asciz	"secureUITextField"

l_.str.667:                             ; @.str.667
	.asciz	"layerReparent"

l_.str.668:                             ; @.str.668
	.asciz	"layerReparentSKIPPED"

l_.str.669:                             ; @.str.669
	.asciz	"secureUITextFieldFAILED"

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.563

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	__unnamed_array_storage

	.section	__TEXT,__cstring,cstring_literals
l_.str.670:                             ; @.str.670
	.asciz	"CALayer.filters=[secure]"

l_.str.672:                             ; @.str.672
	.asciz	"[scriptcanvas] capture step: CALayer.filters=[secure] applied"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.673
l__unnamed_cfstring_.673:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.672
	.quad	61                              ; 0x3d

	.section	__TEXT,__cstring,cstring_literals
l_.str.675:                             ; @.str.675
	.asciz	"[scriptcanvas] capture step: CALayer.filters=[secure] failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.676
l__unnamed_cfstring_.676:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.675
	.quad	64                              ; 0x40

	.section	__TEXT,__cstring,cstring_literals
l_.str.677:                             ; @.str.677
	.asciz	"none (fallback: normal rendering)"

l_.str.679:                             ; @.str.679
	.asciz	"[scriptcanvas] capture protection %s: active=%d method=%s hint=%s verified=%d firstResponder=%d fieldAlpha=%.2f hierarchy=%@ candidates=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.680
l__unnamed_cfstring_.680:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.679
	.quad	138                             ; 0x8a

	.section	__TEXT,__cstring,cstring_literals
l_.str.681:                             ; @.str.681
	.asciz	"applied"

l_.str.682:                             ; @.str.682
	.asciz	"fallback-normal"

l_.str.684:                             ; @.str.684
	.asciz	"-"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.685
l__unnamed_cfstring_.685:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.684
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.686:              ; @OBJC_METH_VAR_NAME_.686
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.687
_OBJC_SELECTOR_REFERENCES_.687:
	.quad	l_OBJC_METH_VAR_NAME_.686

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.688"
_OBJC_CLASSLIST_REFERENCES_$_.688:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.689:              ; @OBJC_METH_VAR_NAME_.689
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.690
_OBJC_SELECTOR_REFERENCES_.690:
	.quad	l_OBJC_METH_VAR_NAME_.689

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @kCapProbe
_kCapProbe:
	.quad	l_.str.725
	.quad	l_.str.726
	.quad	l_.str.661
	.quad	l_.str.662
	.quad	l_.str.727
	.quad	l_.str.728
	.quad	l_.str.729
	.quad	l_.str.730
	.quad	l_.str.731
	.quad	l_.str.732
	.quad	l_.str.733
	.quad	l_.str.734
	.quad	l_.str.735
	.quad	l_.str.736
	.quad	l_.str.737
	.quad	l_.str.738
	.quad	l_.str.739
	.quad	l_.str.506
	.quad	l_.str.740
	.quad	l_.str.741
	.quad	l_.str.742
	.quad	l_.str.743
	.quad	l_.str.744
	.quad	l_.str.745
	.quad	l_.str.746
	.quad	l_.str.747
	.quad	l_.str.748
	.quad	l_.str.749
	.quad	l_.str.750
	.quad	l_.str.751
	.quad	l_.str.752
	.quad	l_.str.753
	.quad	l_.str.754
	.quad	l_.str.755
	.quad	l_.str.756
	.quad	l_.str.757
	.quad	l_.str.758
	.quad	l_.str.759
	.quad	l_.str.760
	.quad	l_.str.761
	.quad	l_.str.762
	.quad	l_.str.763
	.quad	l_.str.764
	.quad	l_.str.765
	.quad	l_.str.766
	.quad	l_.str.767
	.quad	l_.str.768
	.quad	l_.str.769
	.quad	l_.str.770
	.quad	l_.str.771
	.quad	l_.str.772
	.quad	l_.str.773
	.quad	l_.str.774
	.quad	l_.str.775
	.quad	l_.str.776
	.quad	l_.str.777
	.quad	l_.str.778
	.quad	l_.str.779
	.quad	l_.str.780
	.quad	l_.str.781
	.quad	l_.str.782
	.quad	l_.str.783
	.quad	l_.str.784
	.quad	l_.str.785
	.quad	l_.str.786
	.quad	l_.str.787
	.quad	l_.str.788
	.quad	l_.str.789
	.quad	l_.str.790
	.quad	l_.str.791
	.quad	l_.str.792
	.quad	l_.str.793
	.quad	l_.str.794
	.quad	l_.str.795
	.quad	l_.str.796
	.quad	l_.str.797
	.quad	l_.str.798
	.quad	l_.str.799
	.quad	l_.str.800
	.quad	l_.str.801
	.quad	l_.str.802
	.quad	l_.str.803
	.quad	l_.str.804
	.quad	l_.str.805
	.quad	l_.str.806
	.quad	l_.str.807
	.quad	l_.str.808
	.quad	l_.str.809
	.quad	l_.str.810
	.quad	l_.str.811
	.quad	l_.str.812
	.quad	l_.str.813
	.quad	l_.str.814
	.quad	l_.str.815
	.quad	l_.str.816
	.quad	l_.str.817
	.quad	l_.str.818
	.quad	l_.str.819
	.quad	l_.str.820
	.quad	l_.str.821
	.quad	l_.str.822
	.quad	l_.str.823
	.quad	l_.str.824
	.quad	l_.str.825
	.quad	l_.str.826
	.quad	l_.str.827
	.quad	l_.str.828
	.quad	l_.str.829
	.quad	l_.str.622
	.quad	l_.str.638
	.quad	l_.str.830
	.quad	l_.str.623

	.section	__TEXT,__cstring,cstring_literals
l_.str.691:                             ; @.str.691
	.asciz	"objc_getClass"

l_.str.692:                             ; @.str.692
	.asciz	"_UISecureWindow"

l_.str.693:                             ; @.str.693
	.asciz	"class_getName"

l_.str.694:                             ; @.str.694
	.asciz	"FBScene"

l_.str.695:                             ; @.str.695
	.asciz	"UIWindow"

l_.str.696:                             ; @.str.696
	.asciz	"UIView"

l_.str.697:                             ; @.str.697
	.asciz	"UIWindowScene"

l_.str.698:                             ; @.str.698
	.asciz	"UIApplication"

l_.str.699:                             ; @.str.699
	.asciz	"UIViewController"

l_.str.700:                             ; @.str.700
	.asciz	"CALayer"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__const.sc_probe_capture_candidates.clsNames
l___const.sc_probe_capture_candidates.clsNames:
	.quad	l_.str.695
	.quad	l_.str.696
	.quad	l_.str.697
	.quad	l_.str.698
	.quad	l_.str.699
	.quad	l_.str.700
	.quad	l_.str.694

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.701"
_OBJC_CLASSLIST_REFERENCES_$_.701:
	.quad	_OBJC_CLASS_$_NSMutableString

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.702:              ; @OBJC_METH_VAR_NAME_.702
	.asciz	"string"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.703
_OBJC_SELECTOR_REFERENCES_.703:
	.quad	l_OBJC_METH_VAR_NAME_.702

	.section	__TEXT,__cstring,cstring_literals
l_.str.705:                             ; @.str.705
	.asciz	"%s=%@ "

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.706
l__unnamed_cfstring_.706:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.705
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.707:              ; @OBJC_METH_VAR_NAME_.707
	.asciz	"appendFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.708
_OBJC_SELECTOR_REFERENCES_.708:
	.quad	l_OBJC_METH_VAR_NAME_.707

	.section	__TEXT,__cstring,cstring_literals
l_.str.710:                             ; @.str.710
	.asciz	"_UISecureWindow=%@ FBSceneClass=%d UIWindow.inst[%@] UIView.inst[%@] scene[%@] CALayer.inst[%@] app[%@] winLayer[%@] classes{%@}"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.711
l__unnamed_cfstring_.711:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.710
	.quad	128                             ; 0x80

	.section	__TEXT,__cstring,cstring_literals
l_.str.713:                             ; @.str.713
	.asciz	"[scriptcanvas] capture protection candidates: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.714
l__unnamed_cfstring_.714:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.713
	.quad	48                              ; 0x30

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.715"
_OBJC_CLASSLIST_REFERENCES_$_.715:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.716:              ; @OBJC_METH_VAR_NAME_.716
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.717
_OBJC_SELECTOR_REFERENCES_.717:
	.quad	l_OBJC_METH_VAR_NAME_.716

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.718:              ; @OBJC_METH_VAR_NAME_.718
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.719
_OBJC_SELECTOR_REFERENCES_.719:
	.quad	l_OBJC_METH_VAR_NAME_.718

	.section	__TEXT,__cstring,cstring_literals
l_.str.721:                             ; @.str.721
	.asciz	","

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.722
l__unnamed_cfstring_.722:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.721
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.723:              ; @OBJC_METH_VAR_NAME_.723
	.asciz	"componentsJoinedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.724
_OBJC_SELECTOR_REFERENCES_.724:
	.quad	l_OBJC_METH_VAR_NAME_.723

	.section	__TEXT,__cstring,cstring_literals
l_.str.725:                             ; @.str.725
	.asciz	"_setSecure:"

l_.str.726:                             ; @.str.726
	.asciz	"setSecure:"

l_.str.727:                             ; @.str.727
	.asciz	"secure"

l_.str.728:                             ; @.str.728
	.asciz	"_setSecureWindow:"

l_.str.729:                             ; @.str.729
	.asciz	"setSecureWindow:"

l_.str.730:                             ; @.str.730
	.asciz	"_isSecureWindow"

l_.str.731:                             ; @.str.731
	.asciz	"isSecureWindow"

l_.str.732:                             ; @.str.732
	.asciz	"_setSecureMode:"

l_.str.733:                             ; @.str.733
	.asciz	"setSecureMode:"

l_.str.734:                             ; @.str.734
	.asciz	"_setSecureTextEntry:"

l_.str.735:                             ; @.str.735
	.asciz	"setSecureTextEntry:"

l_.str.736:                             ; @.str.736
	.asciz	"secureTextEntry"

l_.str.737:                             ; @.str.737
	.asciz	"_isSecureTextEntry"

l_.str.738:                             ; @.str.738
	.asciz	"_setCaptured:"

l_.str.739:                             ; @.str.739
	.asciz	"setCaptured:"

l_.str.740:                             ; @.str.740
	.asciz	"_isCaptured"

l_.str.741:                             ; @.str.741
	.asciz	"_setCapturedState:"

l_.str.742:                             ; @.str.742
	.asciz	"setCapturedState:"

l_.str.743:                             ; @.str.743
	.asciz	"_setCaptureProtected:"

l_.str.744:                             ; @.str.744
	.asciz	"setCaptureProtected:"

l_.str.745:                             ; @.str.745
	.asciz	"isCaptureProtected"

l_.str.746:                             ; @.str.746
	.asciz	"_isCaptureProtected"

l_.str.747:                             ; @.str.747
	.asciz	"_setScreenCaptureProtected:"

l_.str.748:                             ; @.str.748
	.asciz	"setScreenCaptureProtected:"

l_.str.749:                             ; @.str.749
	.asciz	"_setScreenRecordingProtected:"

l_.str.750:                             ; @.str.750
	.asciz	"setScreenRecordingProtected:"

l_.str.751:                             ; @.str.751
	.asciz	"_setPreventsScreenCapture:"

l_.str.752:                             ; @.str.752
	.asciz	"setPreventsScreenCapture:"

l_.str.753:                             ; @.str.753
	.asciz	"_setPreventsCapture:"

l_.str.754:                             ; @.str.754
	.asciz	"setPreventsCapture:"

l_.str.755:                             ; @.str.755
	.asciz	"_setPreventCapture:"

l_.str.756:                             ; @.str.756
	.asciz	"setPreventCapture:"

l_.str.757:                             ; @.str.757
	.asciz	"_setPreventScreenRecording:"

l_.str.758:                             ; @.str.758
	.asciz	"setPreventScreenRecording:"

l_.str.759:                             ; @.str.759
	.asciz	"_setCaptureDisabled:"

l_.str.760:                             ; @.str.760
	.asciz	"setCaptureDisabled:"

l_.str.761:                             ; @.str.761
	.asciz	"_setCaptureEnabled:"

l_.str.762:                             ; @.str.762
	.asciz	"setCaptureEnabled:"

l_.str.763:                             ; @.str.763
	.asciz	"_setDisableCapture:"

l_.str.764:                             ; @.str.764
	.asciz	"setDisableCapture:"

l_.str.765:                             ; @.str.765
	.asciz	"_setCaptureAllowed:"

l_.str.766:                             ; @.str.766
	.asciz	"setCaptureAllowed:"

l_.str.767:                             ; @.str.767
	.asciz	"_setAllowsScreenCapture:"

l_.str.768:                             ; @.str.768
	.asciz	"setAllowsScreenCapture:"

l_.str.769:                             ; @.str.769
	.asciz	"_setScreenCaptureEnabled:"

l_.str.770:                             ; @.str.770
	.asciz	"setScreenCaptureEnabled:"

l_.str.771:                             ; @.str.771
	.asciz	"_setAllowScreenCapture:"

l_.str.772:                             ; @.str.772
	.asciz	"setAllowScreenCapture:"

l_.str.773:                             ; @.str.773
	.asciz	"_setScreenCaptureDisabled:"

l_.str.774:                             ; @.str.774
	.asciz	"setScreenCaptureDisabled:"

l_.str.775:                             ; @.str.775
	.asciz	"_setSnapshotProtected:"

l_.str.776:                             ; @.str.776
	.asciz	"setSnapshotProtected:"

l_.str.777:                             ; @.str.777
	.asciz	"_setScreenshotProtected:"

l_.str.778:                             ; @.str.778
	.asciz	"setScreenshotProtected:"

l_.str.779:                             ; @.str.779
	.asciz	"_setScreenshotDisabled:"

l_.str.780:                             ; @.str.780
	.asciz	"setScreenshotDisabled:"

l_.str.781:                             ; @.str.781
	.asciz	"_setNoScreenshot:"

l_.str.782:                             ; @.str.782
	.asciz	"setNoScreenshot:"

l_.str.783:                             ; @.str.783
	.asciz	"_setHideInScreenshots:"

l_.str.784:                             ; @.str.784
	.asciz	"setHideInScreenshots:"

l_.str.785:                             ; @.str.785
	.asciz	"_setHideInRecording:"

l_.str.786:                             ; @.str.786
	.asciz	"setHideInRecording:"

l_.str.787:                             ; @.str.787
	.asciz	"_setProtectFromSnapshot:"

l_.str.788:                             ; @.str.788
	.asciz	"setProtectFromSnapshot:"

l_.str.789:                             ; @.str.789
	.asciz	"_setExcludedFromCapture:"

l_.str.790:                             ; @.str.790
	.asciz	"setExcludedFromCapture:"

l_.str.791:                             ; @.str.791
	.asciz	"_setProtected:"

l_.str.792:                             ; @.str.792
	.asciz	"setProtected:"

l_.str.793:                             ; @.str.793
	.asciz	"isProtected"

l_.str.794:                             ; @.str.794
	.asciz	"_setProtectionMode:"

l_.str.795:                             ; @.str.795
	.asciz	"setProtectionMode:"

l_.str.796:                             ; @.str.796
	.asciz	"_setRecordProtected:"

l_.str.797:                             ; @.str.797
	.asciz	"setRecordProtected:"

l_.str.798:                             ; @.str.798
	.asciz	"_setRecordMode:"

l_.str.799:                             ; @.str.799
	.asciz	"setRecordMode:"

l_.str.800:                             ; @.str.800
	.asciz	"recordMode"

l_.str.801:                             ; @.str.801
	.asciz	"_setContentProtection:"

l_.str.802:                             ; @.str.802
	.asciz	"setContentProtection:"

l_.str.803:                             ; @.str.803
	.asciz	"_setSecureContents:"

l_.str.804:                             ; @.str.804
	.asciz	"setSecureContents:"

l_.str.805:                             ; @.str.805
	.asciz	"_setSecureContent:"

l_.str.806:                             ; @.str.806
	.asciz	"setSecureContent:"

l_.str.807:                             ; @.str.807
	.asciz	"_setLayerSecure:"

l_.str.808:                             ; @.str.808
	.asciz	"setLayerSecure:"

l_.str.809:                             ; @.str.809
	.asciz	"_setSecureLayer:"

l_.str.810:                             ; @.str.810
	.asciz	"setSecureLayer:"

l_.str.811:                             ; @.str.811
	.asciz	"_setLayerProtected:"

l_.str.812:                             ; @.str.812
	.asciz	"setLayerProtected:"

l_.str.813:                             ; @.str.813
	.asciz	"_setDisableUpdateMask:"

l_.str.814:                             ; @.str.814
	.asciz	"setDisableUpdateMask:"

l_.str.815:                             ; @.str.815
	.asciz	"disableUpdateMask"

l_.str.816:                             ; @.str.816
	.asciz	"_setDebug:"

l_.str.817:                             ; @.str.817
	.asciz	"setDebug:"

l_.str.818:                             ; @.str.818
	.asciz	"_setDebugVerbose:"

l_.str.819:                             ; @.str.819
	.asciz	"setDebugVerbose:"

l_.str.820:                             ; @.str.820
	.asciz	"debugDescription"

l_.str.821:                             ; @.str.821
	.asciz	"snapshot"

l_.str.822:                             ; @.str.822
	.asciz	"_snapshot"

l_.str.823:                             ; @.str.823
	.asciz	"snapshotViewAfterScreenUpdates:"

l_.str.824:                             ; @.str.824
	.asciz	"_snapshotView"

l_.str.825:                             ; @.str.825
	.asciz	"_setSnapshotView:"

l_.str.826:                             ; @.str.826
	.asciz	"setFilters:"

l_.str.827:                             ; @.str.827
	.asciz	"filters"

l_.str.828:                             ; @.str.828
	.asciz	"_setFilters:"

l_.str.829:                             ; @.str.829
	.asciz	"layer"

l_.str.830:                             ; @.str.830
	.asciz	"firstObject"

l_.str.831:                             ; @.str.831
	.asciz	"class_getInstanceMethod"

.zerofill __DATA,__bss,_gTickAcc,8,3    ; @gTickAcc
.zerofill __DATA,__bss,_gTickCnt,4,2    ; @gTickCnt
.zerofill __DATA,__bss,_gTotalTicks,4,2 ; @gTotalTicks
.zerofill __DATA,__bss,_gFpsWindowStart,8,3 ; @gFpsWindowStart
.zerofill __DATA,__bss,_gFpsWindowDraws,4,2 ; @gFpsWindowDraws
.zerofill __DATA,__bss,_gLastClearMs,8,3 ; @gLastClearMs
.zerofill __DATA,__bss,_gLastRenderMs,8,3 ; @gLastRenderMs
.zerofill __DATA,__bss,_gLastPresentMs,8,3 ; @gLastPresentMs
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.832:              ; @OBJC_METH_VAR_NAME_.832
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.833
_OBJC_SELECTOR_REFERENCES_.833:
	.quad	l_OBJC_METH_VAR_NAME_.832

	.section	__TEXT,__cstring,cstring_literals
l_.str.834:                             ; @.str.834
	.asciz	"%lf"

l_.str.835:                             ; @.str.835
	.asciz	"setPreferredFrameRateRange:"

.zerofill __DATA,__bss,_gLastRateLog,8,3 ; @gLastRateLog
l_.str.837:                             ; @.str.837
	.asciz	"[scriptcanvas] frame rate request: targetFps=%.0f deviceMax=%d preferredFrameRateRange=%.0f/%.0f/%.0f applied=%d driver=%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.838
l__unnamed_cfstring_.838:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.837
	.quad	122                             ; 0x7a

	.section	__TEXT,__cstring,cstring_literals
l_.str.839:                             ; @.str.839
	.asciz	"timer"

l_.str.840:                             ; @.str.840
	.asciz	"CADisplayLink"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.841:              ; @OBJC_METH_VAR_NAME_.841
	.asciz	"setPreferredFrameRateRange:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.842
_OBJC_SELECTOR_REFERENCES_.842:
	.quad	l_OBJC_METH_VAR_NAME_.841

	.section	__TEXT,__cstring,cstring_literals
l_.str.843:                             ; @.str.843
	.asciz	"objc_msgSend"

.zerofill __DATA,__bss,_gSlotCtx,24,3   ; @gSlotCtx
.zerofill __DATA,__bss,_gSlotIndex,4,2  ; @gSlotIndex
	.section	__DATA,__data
	.p2align	3, 0x0                          ; @gShmLocal
_gShmLocal:
	.quad	-1

.zerofill __DATA,__bss,_gSlotSize,8,3   ; @gSlotSize
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.844:              ; @OBJC_METH_VAR_NAME_.844
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.845
_OBJC_SELECTOR_REFERENCES_.845:
	.quad	l_OBJC_METH_VAR_NAME_.844

.zerofill __DATA,__bss,_gShmRemoteBase,8,3 ; @gShmRemoteBase
.zerofill __DATA,__bss,_gSlotImage,24,3 ; @gSlotImage
.zerofill __DATA,__bss,_gShmColorSpace,8,3 ; @gShmColorSpace
	.section	__TEXT,__cstring,cstring_literals
l_.str.846:                             ; @.str.846
	.asciz	"CGBitmapContextCreate"

l_.str.847:                             ; @.str.847
	.asciz	"CGBitmapContextCreateImage"

l_.str.848:                             ; @.str.848
	.asciz	"CGContextRelease"

l_.str.849:                             ; @.str.849
	.asciz	"CGImageRelease"

l_.str.851:                             ; @.str.851
	.asciz	"t"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.852
l__unnamed_cfstring_.852:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.851
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.854:                             ; @.str.854
	.asciz	"text"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.855
l__unnamed_cfstring_.855:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.854
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.857:                             ; @.str.857
	.asciz	"line"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.858
l__unnamed_cfstring_.858:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.857
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.860:                             ; @.str.860
	.asciz	"x1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.861
l__unnamed_cfstring_.861:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.860
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.863:                             ; @.str.863
	.asciz	"y1"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.864
l__unnamed_cfstring_.864:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.863
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.866:                             ; @.str.866
	.asciz	"x2"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.867
l__unnamed_cfstring_.867:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.866
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.869:                             ; @.str.869
	.asciz	"y2"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.870
l__unnamed_cfstring_.870:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.869
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.872:                             ; @.str.872
	.asciz	"c"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.873
l__unnamed_cfstring_.873:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.872
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.875:                             ; @.str.875
	.asciz	"lw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.876
l__unnamed_cfstring_.876:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.875
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.878:                             ; @.str.878
	.asciz	"poly"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.879
l__unnamed_cfstring_.879:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.878
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.881:                             ; @.str.881
	.asciz	"pts"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.882
l__unnamed_cfstring_.882:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.881
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.883:              ; @OBJC_METH_VAR_NAME_.883
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.884
_OBJC_SELECTOR_REFERENCES_.884:
	.quad	l_OBJC_METH_VAR_NAME_.883

	.section	__TEXT,__cstring,cstring_literals
l_.str.886:                             ; @.str.886
	.asciz	"closed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.887
l__unnamed_cfstring_.887:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.886
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.888:              ; @OBJC_METH_VAR_NAME_.888
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.889
_OBJC_SELECTOR_REFERENCES_.889:
	.quad	l_OBJC_METH_VAR_NAME_.888

	.section	__TEXT,__cstring,cstring_literals
l_.str.891:                             ; @.str.891
	.asciz	"circle"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.892
l__unnamed_cfstring_.892:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.891
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.894:                             ; @.str.894
	.asciz	"x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.895
l__unnamed_cfstring_.895:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.894
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.897:                             ; @.str.897
	.asciz	"y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.898
l__unnamed_cfstring_.898:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.897
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.900:                             ; @.str.900
	.asciz	"r"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.901
l__unnamed_cfstring_.901:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.900
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.903:                             ; @.str.903
	.asciz	"fill"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.904
l__unnamed_cfstring_.904:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.903
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.906:                             ; @.str.906
	.asciz	"rect"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.907
l__unnamed_cfstring_.907:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.906
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.909:                             ; @.str.909
	.asciz	"corners"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.910
l__unnamed_cfstring_.910:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.909
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.912:                             ; @.str.912
	.asciz	"w"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.913
l__unnamed_cfstring_.913:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.912
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.915:                             ; @.str.915
	.asciz	"h"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.916
l__unnamed_cfstring_.916:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.915
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.918:                             ; @.str.918
	.asciz	"len"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.919
l__unnamed_cfstring_.919:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.918
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.921:                             ; @.str.921
	.asciz	"s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.922
l__unnamed_cfstring_.922:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.921
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.923:              ; @OBJC_METH_VAR_NAME_.923
	.asciz	"description"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.924
_OBJC_SELECTOR_REFERENCES_.924:
	.quad	l_OBJC_METH_VAR_NAME_.923

	.section	__TEXT,__cstring,cstring_literals
l_.str.926:                             ; @.str.926
	.asciz	"size"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.927
l__unnamed_cfstring_.927:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.926
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.929:                             ; @.str.929
	.asciz	"weight"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.930
l__unnamed_cfstring_.930:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.929
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.932:                             ; @.str.932
	.asciz	"mono"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.933
l__unnamed_cfstring_.933:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.932
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.935:                             ; @.str.935
	.asciz	"shadow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.936
l__unnamed_cfstring_.936:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.935
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.938:                             ; @.str.938
	.asciz	"maxw"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.939
l__unnamed_cfstring_.939:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.938
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.941:                             ; @.str.941
	.asciz	"align"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.942
l__unnamed_cfstring_.942:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.941
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.944:                             ; @.str.944
	.asciz	"left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.945
l__unnamed_cfstring_.945:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.944
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.946:                             ; @.str.946
	.asciz	"Menlo-Bold"

l_.str.947:                             ; @.str.947
	.asciz	"Menlo-Regular"

l_.str.948:                             ; @.str.948
	.asciz	"Helvetica-Bold"

l_.str.949:                             ; @.str.949
	.asciz	"Helvetica"

l_.str.950:                             ; @.str.950
	.asciz	"%s|%.2f|%d|%d|%d|%.2f,%.2f,%.2f,%.2f"

l_.str.952:                             ; @.str.952
	.asciz	"center"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.953
l__unnamed_cfstring_.953:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.952
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.955:                             ; @.str.955
	.asciz	"right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.956
l__unnamed_cfstring_.956:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.955
	.quad	5                               ; 0x5

.zerofill __DATA,__bss,_gLineCache,101376,3 ; @gLineCache
.zerofill __DATA,__bss,_gLocalColorSpace,8,3 ; @gLocalColorSpace
.zerofill __DATA,__bss,_gLineClock,4,2  ; @gLineClock
	.section	__TEXT,__cstring,cstring_literals
l_.str.957:                             ; @.str.957
	.asciz	"%s|%.2f"

.zerofill __DATA,__bss,_gFontCache,1728,3 ; @gFontCache
l_.str.958:                             ; @.str.958
	.asciz	"rgba("

l_.str.959:                             ; @.str.959
	.asciz	"rgb("

l_.str.960:                             ; @.str.960
	.asciz	"%lf , %lf , %lf , %lf"

l_.str.961:                             ; @.str.961
	.asciz	"%1x%1x%1x"

l_.str.962:                             ; @.str.962
	.asciz	"%2x%2x%2x"

l_.str.963:                             ; @.str.963
	.asciz	"%2x"

l_.str.965:                             ; @.str.965
	.asciz	"dash"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.966
l__unnamed_cfstring_.966:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.965
	.quad	4                               ; 0x4

.zerofill __DATA,__bss,_gWinIsPassive,1,0 ; @gWinIsPassive
.zerofill __DATA,__bss,_gWinForcedHitTestNil,1,0 ; @gWinForcedHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.971:                             ; @.str.971
	.asciz	"AXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.972
l__unnamed_cfstring_.972:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.971
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.973:              ; @OBJC_METH_VAR_NAME_.973
	.asciz	"alloc"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.974
_OBJC_SELECTOR_REFERENCES_.974:
	.quad	l_OBJC_METH_VAR_NAME_.973

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.975:              ; @OBJC_METH_VAR_NAME_.975
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.976
_OBJC_SELECTOR_REFERENCES_.976:
	.quad	l_OBJC_METH_VAR_NAME_.975

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.977"
_OBJC_CLASSLIST_REFERENCES_$_.977:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.978:              ; @OBJC_METH_VAR_NAME_.978
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.979
_OBJC_SELECTOR_REFERENCES_.979:
	.quad	l_OBJC_METH_VAR_NAME_.978

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.980:              ; @OBJC_METH_VAR_NAME_.980
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.981
_OBJC_SELECTOR_REFERENCES_.981:
	.quad	l_OBJC_METH_VAR_NAME_.980

	.section	__TEXT,__cstring,cstring_literals
l_.str.983:                             ; @.str.983
	.asciz	"[scriptcanvas] AXUIPassiveWindow creation failed: %@; using ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.984
l__unnamed_cfstring_.984:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.983
	.quad	78                              ; 0x4e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.985"
_OBJC_CLASSLIST_REFERENCES_$_.985:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.986:              ; @OBJC_METH_VAR_NAME_.986
	.asciz	"setOpaque:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.987
_OBJC_SELECTOR_REFERENCES_.987:
	.quad	l_OBJC_METH_VAR_NAME_.986

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.988:              ; @OBJC_METH_VAR_NAME_.988
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.989
_OBJC_SELECTOR_REFERENCES_.989:
	.quad	l_OBJC_METH_VAR_NAME_.988

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.990"
_OBJC_CLASSLIST_REFERENCES_$_.990:
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__TEXT,__cstring,cstring_literals
l_.str.992:                             ; @.str.992
	.asciz	"overlay root view could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.993
l__unnamed_cfstring_.993:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.992
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.994:              ; @OBJC_METH_VAR_NAME_.994
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.995
_OBJC_SELECTOR_REFERENCES_.995:
	.quad	l_OBJC_METH_VAR_NAME_.994

	.section	__TEXT,__cstring,cstring_literals
l_.str.997:                             ; @.str.997
	.asciz	"overlay window: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.998
l__unnamed_cfstring_.998:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.997
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1000:                            ; @.str.1000
	.asciz	"[scriptcanvas] error: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1001
l__unnamed_cfstring_.1001:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1000
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.1003:                            ; @.str.1003
	.asciz	"windowSceneManager"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1004
l__unnamed_cfstring_.1004:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1003
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1005:             ; @OBJC_METH_VAR_NAME_.1005
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1006
_OBJC_SELECTOR_REFERENCES_.1006:
	.quad	l_OBJC_METH_VAR_NAME_.1005

	.section	__TEXT,__cstring,cstring_literals
l_.str.1008:                            ; @.str.1008
	.asciz	"activeDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1009
l__unnamed_cfstring_.1009:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1008
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.1011:                            ; @.str.1011
	.asciz	"embeddedDisplayWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1012
l__unnamed_cfstring_.1012:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1011
	.quad	26                              ; 0x1a

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.1014
__unnamed_array_storage.1014:
	.quad	l__unnamed_cfstring_.1009
	.quad	l__unnamed_cfstring_.1012

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_.1015
l__unnamed_nsarray_.1015:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.1014

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1016"
_OBJC_CLASSLIST_REFERENCES_$_.1016:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.1018:                            ; @.str.1018
	.asciz	"SBWindowScene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1019
l__unnamed_cfstring_.1019:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1018
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1020:             ; @OBJC_METH_VAR_NAME_.1020
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1021
_OBJC_SELECTOR_REFERENCES_.1021:
	.quad	l_OBJC_METH_VAR_NAME_.1020

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1022:             ; @OBJC_METH_VAR_NAME_.1022
	.asciz	"activationState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1023
_OBJC_SELECTOR_REFERENCES_.1023:
	.quad	l_OBJC_METH_VAR_NAME_.1022

	.section	__TEXT,__cstring,cstring_literals
l_.str.1024:                            ; @.str.1024
	.asciz	"object_getClass"

l_.str.1025:                            ; @.str.1025
	.asciz	"sched_yield"

l_.str.1026:                            ; @.str.1026
	.asciz	"hitTest:withEvent:"

l_.str.1027:                            ; @.str.1027
	.asciz	"pointInside:withEvent:"

l_.str.1028:                            ; @.str.1028
	.asciz	"@40@0:8{CGPoint=dd}16@32"

l_.str.1029:                            ; @.str.1029
	.asciz	"class_replaceMethod"

l_.str.1030:                            ; @.str.1030
	.asciz	"B40@0:8{CGPoint=dd}16@32"

l_.str.1032:                            ; @.str.1032
	.asciz	"[scriptcanvas] forced remote hitTest/pointInside -> 0 (class=0x%llx oldHit=0x%llx oldPointInside=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1033
l__unnamed_cfstring_.1033:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1032
	.quad	104                             ; 0x68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1034:             ; @OBJC_METH_VAR_NAME_.1034
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1035
_OBJC_SELECTOR_REFERENCES_.1035:
	.quad	l_OBJC_METH_VAR_NAME_.1034

.zerofill __DATA,__bss,_gWinHasIgnoresHitTestIvar,1,0 ; @gWinHasIgnoresHitTestIvar
	.section	__TEXT,__cstring,cstring_literals
l_.str.1036:                            ; @.str.1036
	.asciz	"method_getImplementation"

l_.str.1037:                            ; @.str.1037
	.asciz	"class_getInstanceVariable"

l_.str.1038:                            ; @.str.1038
	.asciz	"_ignoresHitTest"

l_.str.1040:                            ; @.str.1040
	.asciz	"?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1041
l__unnamed_cfstring_.1041:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1040
	.quad	1                               ; 0x1

.zerofill __DATA,__bss,_gWinRemoteHitTestNil,1,0 ; @gWinRemoteHitTestNil
	.section	__TEXT,__cstring,cstring_literals
l_.str.1043:                            ; @.str.1043
	.asciz	"[scriptcanvas] passthrough verify: remoteClass=%@ AXUIPassiveWindow=%d forcedHitTestNil=%d remoteHitTestNil=%d target=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1044
l__unnamed_cfstring_.1044:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1043
	.quad	120                             ; 0x78

	.section	__TEXT,__cstring,cstring_literals
l_.str.1046:                            ; @.str.1046
	.asciz	"no-remote"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1047
l__unnamed_cfstring_.1047:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1046
	.quad	9                               ; 0x9

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1048
_OBJC_SELECTOR_REFERENCES_.1048:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.1050:                            ; @.str.1050
	.asciz	"probe-exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1051
l__unnamed_cfstring_.1051:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1050
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.1053:                            ; @.str.1053
	.asciz	"nil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1054
l__unnamed_cfstring_.1054:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1053
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.1056:                            ; @.str.1056
	.asciz	"%s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1057
l__unnamed_cfstring_.1057:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1056
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.1059:                            ; @.str.1059
	.asciz	"not injected"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1060
l__unnamed_cfstring_.1060:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1059
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.1062:                            ; @.str.1062
	.asciz	"overlay window is missing"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1063
l__unnamed_cfstring_.1063:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1062
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.1065:                            ; @.str.1065
	.asciz	"overlay bounds are empty"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1066
l__unnamed_cfstring_.1066:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1065
	.quad	24                              ; 0x18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1067:             ; @OBJC_METH_VAR_NAME_.1067
	.asciz	"scale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1068
_OBJC_SELECTOR_REFERENCES_.1068:
	.quad	l_OBJC_METH_VAR_NAME_.1067

.zerofill __DATA,__bss,_gShmTotal,8,3   ; @gShmTotal
.zerofill __DATA,__bss,_gCanvasSeq,4,2  ; @gCanvasSeq
.zerofill __DATA,__bss,_gShmPath,200,0  ; @gShmPath
	.section	__TEXT,__cstring,cstring_literals
l_.str.1069:                            ; @.str.1069
	.asciz	"/private/var/tmp/jinsb_canvas_%d_%u.bin"

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gShmFD
_gShmFD:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.1071:                            ; @.str.1071
	.asciz	"canvas shared file open(%s) failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1072
l__unnamed_cfstring_.1072:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1071
	.quad	43                              ; 0x2b

	.section	__TEXT,__cstring,cstring_literals
l_.str.1074:                            ; @.str.1074
	.asciz	"canvas shared file ftruncate failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1075
l__unnamed_cfstring_.1075:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1074
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.1077:                            ; @.str.1077
	.asciz	"canvas shared file mmap failed errno=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1078
l__unnamed_cfstring_.1078:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1077
	.quad	39                              ; 0x27

	.section	__TEXT,__cstring,cstring_literals
l_.str.1079:                            ; @.str.1079
	.asciz	"open"

l_.str.1081:                            ; @.str.1081
	.asciz	"SpringBoard could not open canvas shared file %s (ret=%lld)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1082
l__unnamed_cfstring_.1082:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1081
	.quad	59                              ; 0x3b

	.section	__DATA,__data
	.p2align	2, 0x0                          ; @gShmRemoteFD
_gShmRemoteFD:
	.long	4294967295                      ; 0xffffffff

	.section	__TEXT,__cstring,cstring_literals
l_.str.1083:                            ; @.str.1083
	.asciz	"mmap"

l_.str.1085:                            ; @.str.1085
	.asciz	"SpringBoard could not mmap canvas shared file (ret=0x%llx)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1086
l__unnamed_cfstring_.1086:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1085
	.quad	58                              ; 0x3a

	.section	__TEXT,__cstring,cstring_literals
l_.str.1087:                            ; @.str.1087
	.asciz	"CGColorSpaceCreateDeviceRGB"

l_.str.1089:                            ; @.str.1089
	.asciz	"SpringBoard CGColorSpaceCreateDeviceRGB failed"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1090
l__unnamed_cfstring_.1090:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1089
	.quad	46                              ; 0x2e

	.section	__TEXT,__cstring,cstring_literals
l_.str.1092:                            ; @.str.1092
	.asciz	"CGBitmapContextCreate failed for native canvas slot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1093
l__unnamed_cfstring_.1093:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1092
	.quad	51                              ; 0x33

.zerofill __DATA,__bss,_gSlotProvider,24,3 ; @gSlotProvider
	.section	__TEXT,__cstring,cstring_literals
l_.str.1094:                            ; @.str.1094
	.asciz	"CGDataProviderCreateWithData"

l_.str.1096:                            ; @.str.1096
	.asciz	"[scriptcanvas] zero-copy shared CGImage unavailable; using legacy per-frame bitmap copy"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1097
l__unnamed_cfstring_.1097:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1096
	.quad	87                              ; 0x57

	.section	__TEXT,__cstring,cstring_literals
l_.str.1099:                            ; @.str.1099
	.asciz	"[scriptcanvas] zero-copy shared CGImage ready: slots=%d provider=CGDataProviderCreateWithData image=CGImageCreate"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1100
l__unnamed_cfstring_.1100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1099
	.quad	113                             ; 0x71

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1101"
_OBJC_CLASSLIST_REFERENCES_$_.1101:
	.quad	_OBJC_CLASS_$_CALayer

	.section	__TEXT,__cstring,cstring_literals
l_.str.1103:                            ; @.str.1103
	.asciz	"SpringBoard CALayer could not be created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1104
l__unnamed_cfstring_.1104:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1103
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1105:             ; @OBJC_METH_VAR_NAME_.1105
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1106
_OBJC_SELECTOR_REFERENCES_.1106:
	.quad	l_OBJC_METH_VAR_NAME_.1105

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1107:             ; @OBJC_METH_VAR_NAME_.1107
	.asciz	"setContentsScale:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1108
_OBJC_SELECTOR_REFERENCES_.1108:
	.quad	l_OBJC_METH_VAR_NAME_.1107

	.section	__TEXT,__cstring,cstring_literals
l_.str.1110:                            ; @.str.1110
	.asciz	"resize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1111
l__unnamed_cfstring_.1111:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1110
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1112:             ; @OBJC_METH_VAR_NAME_.1112
	.asciz	"setContentsGravity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1113
_OBJC_SELECTOR_REFERENCES_.1113:
	.quad	l_OBJC_METH_VAR_NAME_.1112

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1114:             ; @OBJC_METH_VAR_NAME_.1114
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1115
_OBJC_SELECTOR_REFERENCES_.1115:
	.quad	l_OBJC_METH_VAR_NAME_.1114

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1116:             ; @OBJC_METH_VAR_NAME_.1116
	.asciz	"addSublayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1117
_OBJC_SELECTOR_REFERENCES_.1117:
	.quad	l_OBJC_METH_VAR_NAME_.1116

	.section	__TEXT,__cstring,cstring_literals
l_.str.1119:                            ; @.str.1119
	.asciz	"native canvas layer has no remote object"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1120
l__unnamed_cfstring_.1120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1119
	.quad	40                              ; 0x28

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1121"
_OBJC_CLASSLIST_REFERENCES_$_.1121:
	.quad	_OBJC_CLASS_$_NSNotificationCenter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1122:             ; @OBJC_METH_VAR_NAME_.1122
	.asciz	"defaultCenter"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1123
_OBJC_SELECTOR_REFERENCES_.1123:
	.quad	l_OBJC_METH_VAR_NAME_.1122

	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1124
_OBJC_SELECTOR_REFERENCES_.1124:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1125:             ; @OBJC_METH_VAR_NAME_.1125
	.asciz	"addObserver:selector:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1126
_OBJC_SELECTOR_REFERENCES_.1126:
	.quad	l_OBJC_METH_VAR_NAME_.1125

	.section	__TEXT,__cstring,cstring_literals
l_.str.1128:                            ; @.str.1128
	.asciz	"[scriptcanvas] UIScreenCapturedDidChangeNotification observer failed: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1129
l__unnamed_cfstring_.1129:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1128
	.quad	72                              ; 0x48

.zerofill __DATA,__bss,_gSetupTime,8,3  ; @gSetupTime
.zerofill __DATA,__bss,_gLastDisplayLinkTry,8,3 ; @gLastDisplayLinkTry
	.section	__TEXT,__cstring,cstring_literals
l_.str.1131:                            ; @.str.1131
	.asciz	"setup"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1132
l__unnamed_cfstring_.1132:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1131
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1134:                            ; @.str.1134
	.asciz	"CADisplayLink creation/add failed at setup"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1135
l__unnamed_cfstring_.1135:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1134
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.1137:                            ; @.str.1137
	.asciz	"[scriptcanvas] native renderer ready: mode=native layer=0x%llx bounds=%.0fx%.0f scale=%.2f buffer=%dx%d slots=%d stride=%d present=%@ shared=%@ driver=%@ deviceMax=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1138
l__unnamed_cfstring_.1138:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1137
	.quad	166                             ; 0xa6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1140:                            ; @.str.1140
	.asciz	"zeroCopySharedCGImage(1 remote call/frame)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1141
l__unnamed_cfstring_.1141:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1140
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.1143:                            ; @.str.1143
	.asciz	"legacyCGBitmapCopy(5 remote calls/frame)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1144
l__unnamed_cfstring_.1144:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1143
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.1146:                            ; @.str.1146
	.asciz	"native canvas setup exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1147
l__unnamed_cfstring_.1147:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1146
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.1148:                            ; @.str.1148
	.asciz	"CGImageCreate"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1149:             ; @OBJC_METH_VAR_NAME_.1149
	.asciz	"invalidate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1150
_OBJC_SELECTOR_REFERENCES_.1150:
	.quad	l_OBJC_METH_VAR_NAME_.1149

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1151"
_OBJC_CLASSLIST_REFERENCES_$_.1151:
	.quad	_OBJC_CLASS_$_CADisplayLink

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1152
_OBJC_SELECTOR_REFERENCES_.1152:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1153:             ; @OBJC_METH_VAR_NAME_.1153
	.asciz	"displayLinkWithTarget:selector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1154
_OBJC_SELECTOR_REFERENCES_.1154:
	.quad	l_OBJC_METH_VAR_NAME_.1153

	.section	__TEXT,__cstring,cstring_literals
l_.str.1156:                            ; @.str.1156
	.asciz	"[scriptcanvas] CADisplayLink create returned nil (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1157
l__unnamed_cfstring_.1157:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1156
	.quad	53                              ; 0x35

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1158"
_OBJC_CLASSLIST_REFERENCES_$_.1158:
	.quad	_OBJC_CLASS_$_NSRunLoop

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1159:             ; @OBJC_METH_VAR_NAME_.1159
	.asciz	"mainRunLoop"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1160
_OBJC_SELECTOR_REFERENCES_.1160:
	.quad	l_OBJC_METH_VAR_NAME_.1159

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1161:             ; @OBJC_METH_VAR_NAME_.1161
	.asciz	"addToRunLoop:forMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1162
_OBJC_SELECTOR_REFERENCES_.1162:
	.quad	l_OBJC_METH_VAR_NAME_.1161

	.section	__TEXT,__cstring,cstring_literals
l_.str.1164:                            ; @.str.1164
	.asciz	"[scriptcanvas] CADisplayLink active (#%d, recreates=%d, failures=%d): target=ScriptCanvasRootView.sc_displayTick: runloop=SpringBoard main reason=%@ deviceMax=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1165
l__unnamed_cfstring_.1165:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1164
	.quad	161                             ; 0xa1

	.section	__TEXT,__cstring,cstring_literals
l_.str.1167:                            ; @.str.1167
	.asciz	"[scriptcanvas] CADisplayLink setup failed (%@): %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1168
l__unnamed_cfstring_.1168:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1167
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.1170:                            ; @.str.1170
	.asciz	"[scriptcanvas] display driver fallback: timer (%@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1171
l__unnamed_cfstring_.1171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1170
	.quad	50                              ; 0x32

	.section	__TEXT,__cstring,cstring_literals
l_.str.1173:                            ; @.str.1173
	.asciz	"CADisplayLink unavailable"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1174
l__unnamed_cfstring_.1174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1173
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.1175:                            ; @.str.1175
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.1175
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___sc_start_fallback_timer_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1176:                            ; @.str.1176
	.asciz	"timer %d Hz (dedicated render queue; CADisplayLink retried)"

l_.str.1178:                            ; @.str.1178
	.asciz	"[scriptcanvas] display driver: fallback %d Hz timer on dedicated render queue (CADisplayLink retried every 2 s; NOT rl_tweak_queue)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1179
l__unnamed_cfstring_.1179:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1178
	.quad	131                             ; 0x83

.zerofill __DATA,__bss,_sc_render_queue.once,8,3 ; @sc_render_queue.once
	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1181
___block_literal_global.1181:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___sc_render_queue_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1182:                            ; @.str.1182
	.asciz	"com.shafuneko.jinsb.scriptcanvas.render"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1183:             ; @OBJC_METH_VAR_NAME_.1183
	.asciz	"removeObserver:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1184
_OBJC_SELECTOR_REFERENCES_.1184:
	.quad	l_OBJC_METH_VAR_NAME_.1183

	.section	__TEXT,__cstring,cstring_literals
l_.str.1185:                            ; @.str.1185
	.asciz	"CGDataProviderRelease"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1186:             ; @OBJC_METH_VAR_NAME_.1186
	.asciz	"removeFromSuperlayer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1187
_OBJC_SELECTOR_REFERENCES_.1187:
	.quad	l_OBJC_METH_VAR_NAME_.1186

	.section	__TEXT,__cstring,cstring_literals
l_.str.1188:                            ; @.str.1188
	.asciz	"munmap"

l_.str.1189:                            ; @.str.1189
	.asciz	"close"

l_.str.1190:                            ; @.str.1190
	.asciz	"CGColorSpaceRelease"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.1192
___block_literal_global.1192:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___sc_check_driver_health_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1194:                            ; @.str.1194
	.asciz	"retry from timer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1195
l__unnamed_cfstring_.1195:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1194
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.1197:                            ; @.str.1197
	.asciz	"[scriptcanvas] display driver recovered: CADisplayLink re-enabled after timer fallback"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1198
l__unnamed_cfstring_.1198:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1197
	.quad	86                              ; 0x56

	.section	__TEXT,__cstring,cstring_literals
l_.str.1200:                            ; @.str.1200
	.asciz	"[scriptcanvas] display driver: CADisplayLink %@ -> recreating (tickAge=%.2fs creates=%d failures=%d; timer only if creation fails 3x)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1201
l__unnamed_cfstring_.1201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1200
	.quad	133                             ; 0x85

	.section	__TEXT,__cstring,cstring_literals
l_.str.1203:                            ; @.str.1203
	.asciz	"missing"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1204
l__unnamed_cfstring_.1204:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1203
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.1206:                            ; @.str.1206
	.asciz	"silent"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1207
l__unnamed_cfstring_.1207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1206
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1209:                            ; @.str.1209
	.asciz	"recreate"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1210
l__unnamed_cfstring_.1210:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1209
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.1212:                            ; @.str.1212
	.asciz	"CADisplayLink recreate failed 3x"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1213
l__unnamed_cfstring_.1213:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1212
	.quad	32                              ; 0x20

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.1214:                ; @OBJC_CLASS_NAME_.1214
	.space	1

	.private_extern	"___block_descriptor_41_e5_v8?0l" ; @"__block_descriptor_41_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_41_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_41_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_41_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	41                              ; 0x29
	.quad	l_.str.1175
	.quad	l_OBJC_CLASS_NAME_.1214

	.section	__TEXT,__cstring,cstring_literals
l_.str.1216:                            ; @.str.1216
	.asciz	"rdy=1;fps=%.1f;dfps=%.1f;tfps=%.0f;draw=%.2f;ops=%d;rot=%d;vw=%.0f;vh=%.0f;dpr=%.2f;vvo=%.0f,%.0f;vvh=%.0f;mode=native;driver=%@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1217
l__unnamed_cfstring_.1217:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1216
	.quad	128                             ; 0x80

	.section	__TEXT,__cstring,cstring_literals
l_.str.1219:                            ; @.str.1219
	.asciz	"displaylink"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1220
l__unnamed_cfstring_.1220:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1219
	.quad	11                              ; 0xb

.zerofill __DATA,__bss,_gLastOrientPoll,8,3 ; @gLastOrientPoll
.zerofill __DATA,__bss,_gOrientNotifStarted,1,0 ; @gOrientNotifStarted
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1221"
_OBJC_CLASSLIST_REFERENCES_$_.1221:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1222:             ; @OBJC_METH_VAR_NAME_.1222
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1223
_OBJC_SELECTOR_REFERENCES_.1223:
	.quad	l_OBJC_METH_VAR_NAME_.1222

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1224:             ; @OBJC_METH_VAR_NAME_.1224
	.asciz	"beginGeneratingDeviceOrientationNotifications"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1225
_OBJC_SELECTOR_REFERENCES_.1225:
	.quad	l_OBJC_METH_VAR_NAME_.1224

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1226:             ; @OBJC_METH_VAR_NAME_.1226
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1227
_OBJC_SELECTOR_REFERENCES_.1227:
	.quad	l_OBJC_METH_VAR_NAME_.1226

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1228:             ; @OBJC_METH_VAR_NAME_.1228
	.asciz	"statusBarOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1229
_OBJC_SELECTOR_REFERENCES_.1229:
	.quad	l_OBJC_METH_VAR_NAME_.1228

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1230:             ; @OBJC_METH_VAR_NAME_.1230
	.asciz	"activeInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1231
_OBJC_SELECTOR_REFERENCES_.1231:
	.quad	l_OBJC_METH_VAR_NAME_.1230

	.section	__TEXT,__cstring,cstring_literals
l_.str.1233:                            ; @.str.1233
	.asciz	"FBSOrientationObserver"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1234
l__unnamed_cfstring_.1234:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1233
	.quad	22                              ; 0x16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1235:             ; @OBJC_METH_VAR_NAME_.1235
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1236
_OBJC_SELECTOR_REFERENCES_.1236:
	.quad	l_OBJC_METH_VAR_NAME_.1235

.zerofill __DATA,__bss,_gHaveRotation,1,0 ; @gHaveRotation
.zerofill __DATA,__bss,_gLastRotation,4,2 ; @gLastRotation
.zerofill __DATA,__bss,_gRotationSource,4,2 ; @gRotationSource
	.section	__TEXT,__cstring,cstring_literals
l_.str.1238:                            ; @.str.1238
	.asciz	"active"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1239
l__unnamed_cfstring_.1239:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1238
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1241:                            ; @.str.1241
	.asciz	"fbs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1242
l__unnamed_cfstring_.1242:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1241
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.1244:                            ; @.str.1244
	.asciz	"device"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1245
l__unnamed_cfstring_.1245:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1244
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1247:                            ; @.str.1247
	.asciz	"scene"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1248
l__unnamed_cfstring_.1248:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1247
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1250:                            ; @.str.1250
	.asciz	"last"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1251
l__unnamed_cfstring_.1251:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1250
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1252:             ; @OBJC_METH_VAR_NAME_.1252
	.asciz	"maximumFramesPerSecond"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1253
_OBJC_SELECTOR_REFERENCES_.1253:
	.quad	l_OBJC_METH_VAR_NAME_.1252

	.section	__TEXT,__cstring,cstring_literals
l_.str.1255:                            ; @.str.1255
	.asciz	"id"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1256
l__unnamed_cfstring_.1256:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1255
	.quad	2                               ; 0x2

	.section	__TEXT,__cstring,cstring_literals
l_.str.1258:                            ; @.str.1258
	.asciz	"0x%llx"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1259
l__unnamed_cfstring_.1259:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1258
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.1261:                            ; @.str.1261
	.asciz	"class"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1262
l__unnamed_cfstring_.1262:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1261
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1264:                            ; @.str.1264
	.asciz	"ScriptCanvasWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1265
l__unnamed_cfstring_.1265:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1264
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1267:                            ; @.str.1267
	.asciz	"isAXUIPassiveWindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1268
l__unnamed_cfstring_.1268:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1267
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.1270:                            ; @.str.1270
	.asciz	"forcedHitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1271
l__unnamed_cfstring_.1271:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1270
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.1273:                            ; @.str.1273
	.asciz	"hitTestNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1274
l__unnamed_cfstring_.1274:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1273
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.1276:                            ; @.str.1276
	.asciz	"hitTestLocalNil"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1277
l__unnamed_cfstring_.1277:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1276
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.1279:                            ; @.str.1279
	.asciz	"hitTestTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1280
l__unnamed_cfstring_.1280:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1279
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.1282:                            ; @.str.1282
	.asciz	"ignoresHitTestIvar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1283
l__unnamed_cfstring_.1283:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1282
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.1285:                            ; @.str.1285
	.asciz	"hidden"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1286
l__unnamed_cfstring_.1286:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1285
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1287:             ; @OBJC_METH_VAR_NAME_.1287
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1288
_OBJC_SELECTOR_REFERENCES_.1288:
	.quad	l_OBJC_METH_VAR_NAME_.1287

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1289:             ; @OBJC_METH_VAR_NAME_.1289
	.asciz	"numberWithBool:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.1290
_OBJC_SELECTOR_REFERENCES_.1290:
	.quad	l_OBJC_METH_VAR_NAME_.1289

	.section	__TEXT,__cstring,cstring_literals
l_.str.1292:                            ; @.str.1292
	.asciz	"webviewId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1293
l__unnamed_cfstring_.1293:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1292
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.1295:                            ; @.str.1295
	.asciz	"0x0"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1296
l__unnamed_cfstring_.1296:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1295
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.1298:                            ; @.str.1298
	.asciz	"layerId"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1299
l__unnamed_cfstring_.1299:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1298
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.1301:                            ; @.str.1301
	.asciz	"width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1302
l__unnamed_cfstring_.1302:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1301
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.1304:                            ; @.str.1304
	.asciz	"height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.1305
l__unnamed_cfstring_.1305:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.1304
	.quad	6                               ; 0x6

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ScriptCanvasWindow
	.quad	_OBJC_CLASS_$_ScriptCanvasRootView

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @switch.table.script_canvas_status
l_switch.table.script_canvas_status:
	.quad	l__unnamed_cfstring_.1239
	.quad	l__unnamed_cfstring_.1242
	.quad	l__unnamed_cfstring_.1245
	.quad	l__unnamed_cfstring_.1248
	.quad	l__unnamed_cfstring_.1251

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
