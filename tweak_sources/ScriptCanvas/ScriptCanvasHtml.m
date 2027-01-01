// ScriptCanvasHtml.m - built-in primitive renderer HTML for the generic canvas overlay (WKWebView, default).
//
// The page is loaded into a transparent WKWebView in SpringBoard (inset adjustment disabled so the viewport starts
// at (0,0)). Scripts push a scene with overlay.draw({...}) -> window.__frame(scene):
//   { rotation: 0|90|180|270,   // clockwise rotation of the logical upright screen frame in the portrait canvas
//     targetFps: 60,            // optional draw-rate cap (capped to 60 for the stable Canvas renderer)
//     loopHz: 60,               // optional JS read-loop Hz (echoed in the title as lhz=...)
//     ops: [ {t:'rect', x,y,w,h, c, lw, fill, dash:[..]}, {t:'corners', x,y,w,h, c, lw, len, dash},
//            {t:'line', x1,y1,x2,x3, c, lw, dash}, {t:'poly', pts:[x,y,...], c, lw, closed, dash},
//            {t:'circle', x,y,r, c, lw, fill, dash},
//            {t:'text', x,y, s, size, c, align:'left|center|right', weight:'600', mono:false, shadow:true,
//             maxw:0} ] }
// fixes18/19 latest-scene design: __frame(scene) overwrites latestScene (newest wins, no queue) and renders it
// immediately (fixes19 latency): renderNow(performance.now(), true) draws the newest scene right away so it can make
// the next display vsync instead of waiting for rAF (up to 16.7 ms). Draws closer than 4 ms are skipped; the rAF loop
// keeps running (rAF fps measurement/report) and still redraws the latest scene when due (targetFps cap, default 60;
// idle/static scenes keep being presented at 60 fps). The title reports rdy/fps (measured rAF rate)/dfps (measured
// draw rate)/tfps (applied targetFps)/draw/ops/rot/viewport/seq/lhz/mode=webview/driver=rAF.
// Coordinates are logical upright screen points (landscape 874x402 for rotation 90/270, portrait 402x874 for
// rotation 0/180). Rotation transform (measured on device):
//   90 : translate(W,0); rotate(+PI/2)     logical (lx,ly) -> portrait (W-ly, lx)
//   270: translate(0,H); rotate(-PI/2)     logical (lx,ly) -> portrait (ly, H-lx)
//   180: translate(W,H); rotate(PI)
//   0  : identity
#import <Foundation/Foundation.h>

NSString *script_canvas_html(void) {
    return @"<!doctype html><html><head><meta charset='utf-8'>"
           @"<meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no,viewport-fit=cover'>"
           @"<style>html,body{margin:0;padding:0;width:100%;height:100%;background:transparent;overflow:hidden;-webkit-user-select:none;user-select:none}"
           @"canvas{position:fixed;left:0;top:0;display:block;background:transparent}</style>"
           @"</head><body><canvas id='c'></canvas><script>\n"
           @"var c=document.getElementById('c'),g=c.getContext('2d'),DPR=window.devicePixelRatio||1,W=0,H=0;\n"
           @"function fit(){W=window.innerWidth;H=window.innerHeight;c.style.width=W+'px';c.style.height=H+'px';c.width=Math.max(1,Math.floor(W*DPR));c.height=Math.max(1,Math.floor(H*DPR));}\n"
           @"fit();window.addEventListener('resize',function(){fit();lastDraw=0;if(S){renderNow(performance.now(),true);}});\n"
           @"var S=null,recvSeq=0,raf=60,drawAvg=0,last=performance.now(),acc=0,cnt=0,titleT=0,lastDraw=0,drawAcc=0,drawCnt=0,drawFps=0;\n"
           @"function targetFps(){var tf=60;if(S&&+S.targetFps>0&&+S.targetFps<60){tf=+S.targetFps;}return tf;}\n"
           @"function renderNow(t,immediate){\n"
           @"if(!S)return false;var tf=targetFps();\n"
           @"if(lastDraw>0&&t>lastDraw){var gap=t-lastDraw;if(gap<4)return false;if(!immediate&&gap<(1000/tf-0.25))return false;}\n"
           @"if(lastDraw>0&&t>lastDraw&&(t-lastDraw)<1000){drawAcc+=t-lastDraw;drawCnt++;}lastDraw=t;\n"
           @"var t0=performance.now();\n"
           @"g.setTransform(DPR,0,0,DPR,0,0);g.clearRect(0,0,W,H);\n"
           @"var rot=S.rotation|0;g.save();var LW=W,LH=H;\n"
           @"if(rot===90){LW=H;LH=W;g.translate(W,0);g.rotate(Math.PI/2);}else if(rot===270){LW=H;LH=W;g.translate(0,H);g.rotate(-Math.PI/2);}else if(rot===180){g.translate(W,H);g.rotate(Math.PI);}\n"
           @"var ops=S.ops||[];for(var i=0;i<ops.length;i++){drawOp(ops[i]);}\n"
           @"g.restore();\n"
           @"var t1=performance.now();var d=t1-t0;drawAvg=drawAvg*0.8+d*0.2;return true;\n"
           @"}\n"
           @"window.__frame=function(scene){S=scene;recvSeq++;renderNow(performance.now(),true);};\n"
           @"function dash(o){if(o.dash&&o.dash.length){g.setLineDash(o.dash);}else{g.setLineDash([]);}}\n"
           @"function drawOp(o){\n"
           @"if(!o||typeof o!=='object')return;var t=o.t;\n"
           @"if(t==='text'){var size=+o.size||11;g.font=(o.weight||'500')+' '+size+'px '+(o.mono?'Menlo,monospace':'-apple-system,Helvetica');g.textAlign=o.align||'left';g.textBaseline='alphabetic';var s=String(o.s==null?'':o.s);if(o.shadow!==false){g.lineJoin='round';g.lineWidth=Math.max(2,size*0.22);g.strokeStyle='rgba(0,0,0,0.55)';if(o.maxw){g.strokeText(s,o.x,o.y,o.maxw);}else{g.strokeText(s,o.x,o.y);}}g.fillStyle=o.c||'#fff';if(o.maxw){g.fillText(s,o.x,o.y,o.maxw);}else{g.fillText(s,o.x,o.y);}return;}\n"
           @"if(t==='line'){g.strokeStyle=o.c||'#fff';g.lineWidth=o.lw||1;dash(o);g.beginPath();g.moveTo(o.x1,o.y1);g.lineTo(o.x2,o.y2);g.stroke();g.setLineDash([]);return;}\n"
           @"if(t==='poly'){var pts=o.pts||[];if(pts.length<4)return;g.strokeStyle=o.c||'#fff';g.lineWidth=o.lw||1;dash(o);g.beginPath();g.moveTo(pts[0],pts[1]);for(var i=2;i+1<pts.length;i+=2){g.lineTo(pts[i],pts[i+1]);}if(o.closed){g.closePath();}g.stroke();g.setLineDash([]);return;}\n"
           @"if(t==='circle'){g.strokeStyle=o.c||'#fff';g.lineWidth=o.lw||1;dash(o);g.beginPath();g.arc(o.x,o.y,Math.max(0.1,+o.r||0.1),0,Math.PI*2);if(o.fill){g.fillStyle=o.c||'#fff';g.fill();}else{g.stroke();}g.setLineDash([]);return;}\n"
           @"if(t==='rect'||t==='corners'){var x=+o.x||0,y=+o.y||0,w=+o.w||0,h=+o.h||0;if(w<=0||h<=0)return;g.strokeStyle=o.c||'#fff';g.lineWidth=o.lw||1;dash(o);\n"
           @"if(t==='rect'){if(o.fill){g.fillStyle=o.c||'#fff';g.fillRect(x,y,w,h);}else{g.strokeRect(x,y,w,h);}}\n"
           @"else{var cl=o.len?+o.len:Math.min(w*0.30,h*0.16);if(cl<3){cl=3;}if(cl>Math.min(w,h)*0.5){cl=Math.min(w,h)*0.5;}g.beginPath();g.moveTo(x,y+cl);g.lineTo(x,y);g.lineTo(x+cl,y);g.moveTo(x+w-cl,y);g.lineTo(x+w,y);g.lineTo(x+w,y+cl);g.moveTo(x+w,y+h-cl);g.lineTo(x+w,y+h);g.lineTo(x+w-cl,y+h);g.moveTo(x+cl,y+h);g.lineTo(x,y+h);g.lineTo(x,y+h-cl);g.stroke();}\n"
           @"g.setLineDash([]);return;}\n"
           @"}\n"
           @"function report(t,tf){\n"
           @"if(drawAcc>0){drawFps=drawCnt*1000/drawAcc;drawAcc=0;drawCnt=0;}\n"
           @"raf=acc>0?cnt*1000/acc:60;acc=0;cnt=0;titleT=t;\n"
           @"var vv=window.visualViewport;var vo=vv?((vv.offsetTop||0)+','+(vv.offsetLeft||0)):'0,0';var vh=vv?(vv.height||0):0;\n"
           @"var lhz=(S&&typeof S.loopHz==='number')?S.loopHz:0;\n"
           @"document.title='rdy=1;fps='+raf.toFixed(1)+';dfps='+drawFps.toFixed(1)+';tfps='+tf+';draw='+drawAvg.toFixed(2)+';ops='+((S&&S.ops)?S.ops.length:0)+';rot='+((S?S.rotation:0)|0)+';vw='+W+';vh='+H+';dpr='+DPR+';vvo='+vo+';vvh='+vh+';seq='+recvSeq+';lhz='+lhz+';mode=webview;driver=rAF';\n"
           @"}\n"
           @"function frame(t){\n"
           @"requestAnimationFrame(frame);\n"
           @"var dt=t-last;last=t;if(dt>0&&dt<1000){acc+=dt;cnt++;}\n"
           @"if(S){renderNow(t,false);}\n"
           @"if(t-titleT>500){report(t,targetFps());}\n"
           @"}\n"
           @"requestAnimationFrame(frame);\n"
           @"</script></body></html>";
}
