	.build_version ios, 15, 0	sdk_version 26, 5
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_script_canvas_html             ; -- Begin function script_canvas_html
	.p2align	2
_script_canvas_html:                    ; @script_canvas_html
	.cfi_startproc
; %bb.0:
Lloh0:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh1:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	ret
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"<!doctype html><html><head><meta charset='utf-8'><meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no,viewport-fit=cover'><style>html,body{margin:0;padding:0;width:100%;height:100%;background:transparent;overflow:hidden;-webkit-user-select:none;user-select:none}canvas{position:fixed;left:0;top:0;display:block;background:transparent}</style></head><body><canvas id='c'></canvas><script>\nvar c=document.getElementById('c'),g=c.getContext('2d'),DPR=window.devicePixelRatio||1,W=0,H=0;\nfunction fit(){W=window.innerWidth;H=window.innerHeight;c.style.width=W+'px';c.style.height=H+'px';c.width=Math.max(1,Math.floor(W*DPR));c.height=Math.max(1,Math.floor(H*DPR));}\nfit();window.addEventListener('resize',function(){fit();lastDraw=0;if(S){renderNow(performance.now(),true);}});\nvar S=null,recvSeq=0,raf=60,drawAvg=0,last=performance.now(),acc=0,cnt=0,titleT=0,lastDraw=0,drawAcc=0,drawCnt=0,drawFps=0;\nfunction targetFps(){var tf=60;if(S&&+S.targetFps>0&&+S.targetFps<60){tf=+S.targetFps;}return tf;}\nfunction renderNow(t,immediate){\nif(!S)return false;var tf=targetFps();\nif(lastDraw>0&&t>lastDraw){var gap=t-lastDraw;if(gap<4)return false;if(!immediate&&gap<(1000/tf-0.25))return false;}\nif(lastDraw>0&&t>lastDraw&&(t-lastDraw)<1000){drawAcc+=t-lastDraw;drawCnt++;}lastDraw=t;\nvar t0=performance.now();\ng.setTransform(DPR,0,0,DPR,0,0);g.clearRect(0,0,W,H);\nvar rot=S.rotation|0;g.save();var LW=W,LH=H;\nif(rot===90){LW=H;LH=W;g.translate(W,0);g.rotate(Math.PI/2);}else if(rot===270){LW=H;LH=W;g.translate(0,H);g.rotate(-Math.PI/2);}else if(rot===180){g.translate(W,H);g.rotate(Math.PI);}\nvar ops=S.ops||[];for(var i=0;i<ops.length;i++){drawOp(ops[i]);}\ng.restore();\nvar t1=performance.now();var d=t1-t0;drawAvg=drawAvg*0.8+d*0.2;return true;\n}\nwindow.__frame=function(scene){S=scene;recvSeq++;renderNow(performance.now(),true);};\nfunction dash(o){if(o.dash&&o.dash.length){g.setLineDash(o.dash);}else{g.setLineDash([]);}}\nfunction drawOp(o){\nif(!o||typeof o!=='object')return;var t=o.t;\nif(t==='text'){var size=+o.size||11;g.font=(o.weight||'500')+' '+size+'px '+(o.mono?'Menlo,monospace':'-apple-system,Helvetica');g.textAlign=o.align||'left';g.textBaseline='alphabetic';var s=String(o.s==null?'':o.s);if(o.shadow!==false){g.lineJoin='round';g.lineWidth=Math.max(2,size*0.22);g.strokeStyle='rgba(0,0,0,0.55)';if(o.maxw){g.strokeText(s,o.x,o.y,o.maxw);}else{g.strokeText(s,o.x,o.y);}}g.fillStyle=o.c||'#fff';if(o.maxw){g.fillText(s,o.x,o.y,o.maxw);}else{g.fillText(s,o.x,o.y);}return;}\nif(t==='line'){g.strokeStyle=o.c||'#fff';g.lineWidth=o.lw||1;dash(o);g.beginPath();g.moveTo(o.x1,o.y1);g.lineTo(o.x2,o.y2);g.stroke();g.setLineDash([]);return;}\nif(t==='poly'){var pts=o.pts||[];if(pts.length<4)return;g.strokeStyle=o.c||'#fff';g.lineWidth=o.lw||1;dash(o);g.beginPath();g.moveTo(pts[0],pts[1]);for(var i=2;i+1<pts.length;i+=2){g.lineTo(pts[i],pts[i+1]);}if(o.closed){g.closePath();}g.stroke();g.setLineDash([]);return;}\nif(t==='circle'){g.strokeStyle=o.c||'#fff';g.lineWidth=o.lw||1;dash(o);g.beginPath();g.arc(o.x,o.y,Math.max(0.1,+o.r||0.1),0,Math.PI*2);if(o.fill){g.fillStyle=o.c||'#fff';g.fill();}else{g.stroke();}g.setLineDash([]);return;}\nif(t==='rect'||t==='corners'){var x=+o.x||0,y=+o.y||0,w=+o.w||0,h=+o.h||0;if(w<=0||h<=0)return;g.strokeStyle=o.c||'#fff';g.lineWidth=o.lw||1;dash(o);\nif(t==='rect'){if(o.fill){g.fillStyle=o.c||'#fff';g.fillRect(x,y,w,h);}else{g.strokeRect(x,y,w,h);}}\nelse{var cl=o.len?+o.len:Math.min(w*0.30,h*0.16);if(cl<3){cl=3;}if(cl>Math.min(w,h)*0.5){cl=Math.min(w,h)*0.5;}g.beginPath();g.moveTo(x,y+cl);g.lineTo(x,y);g.lineTo(x+cl,y);g.moveTo(x+w-cl,y);g.lineTo(x+w,y);g.lineTo(x+w,y+cl);g.moveTo(x+w,y+h-cl);g.lineTo(x+w,y+h);g.lineTo(x+w-cl,y+h);g.moveTo(x+cl,y+h);g.lineTo(x,y+h);g.lineTo(x,y+h-cl);g.stroke();}\ng.setLineDash([]);return;}\n}\nfunction report(t,tf){\nif(drawAcc>0){drawFps=drawCnt*1000/drawAcc;drawAcc=0;drawCnt=0;}\nraf=acc>0?cnt*1000/acc:60;acc=0;cnt=0;titleT=t;\nvar vv=window.visualViewport;var vo=vv?((vv.offsetTop||0)+','+(vv.offsetLeft||0)):'0,0';var vh=vv?(vv.height||0):0;\nvar lhz=(S&&typeof S.loopHz==='number')?S.loopHz:0;\ndocument.title='rdy=1;fps='+raf.toFixed(1)+';dfps='+drawFps.toFixed(1)+';tfps='+tf+';draw='+drawAvg.toFixed(2)+';ops='+((S&&S.ops)?S.ops.length:0)+';rot='+((S?S.rotation:0)|0)+';vw='+W+';vh='+H+';dpr='+DPR+';vvo='+vo+';vvh='+vh+';seq='+recvSeq+';lhz='+lhz+';mode=webview;driver=rAF';\n}\nfunction frame(t){\nrequestAnimationFrame(frame);\nvar dt=t-last;last=t;if(dt>0&&dt<1000){acc+=dt;cnt++;}\nif(S){renderNow(t,false);}\nif(t-titleT>500){report(t,targetFps());}\n}\nrequestAnimationFrame(frame);\n</script></body></html>"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	4640                            ; 0x1220

	.linker_option "-framework", "UIKit"
	.linker_option "-framework", "FileProvider"
	.linker_option "-framework", "UserNotifications"
	.linker_option "-framework", "Symbols"
	.linker_option "-framework", "CoreText"
	.linker_option "-framework", "CoreImage"
	.linker_option "-framework", "ImageIO"
	.linker_option "-framework", "QuartzCore"
	.linker_option "-framework", "CoreVideo"
	.linker_option "-framework", "OpenGLES"
	.linker_option "-framework", "Metal"
	.linker_option "-framework", "IOSurface"
	.linker_option "-framework", "Foundation"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "Security"
	.linker_option "-framework", "CoreGraphics"
	.linker_option "-framework", "CoreFoundation"
	.linker_option "-framework", "UIUtilities"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

.subsections_via_symbols
