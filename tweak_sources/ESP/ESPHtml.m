// ESPHtml.m - HTML + canvas/JS renderer for the ESP overlay (jinsb tweak sources/ESP).
//
// The page runs inside a transparent WKWebView placed in a passive SpringBoard window (portrait CSS pixels,
// 402x874 on the owner's iPhone). The app pushes one JSON frame per update with window.__espFrame(...):
//   { r: rotation degrees (0/90/180/270; clockwise rotation of the logical upright screen frame in the
//        portrait canvas), c: { config }, st: { n, team, enemy, bot }, pr: "progress line",
//     e: [ { k: kind 1 team / 2 enemy / 3 bot, ti: team id, l,r,t,b: normalized box in the camera viewport,
//            hp: 0..1, ds: distance metres (only when enabled and in the top N), nm: name (optional),
//            bn: [boneMask, x0,y0, x1,y1, ... 15 normalized points] (optional) } ] }
// All coordinates are normalized to the game's camera viewport (0..1, y down); the page maps them to the
// logical upright screen (landscape 874x402 points for r=90/270, portrait 402x874 for r=0/180) and applies
// the rotation transform so drawing, the top-centre stats and the bottom-edge progress line line up with the
// physical screen in the game's orientation:
//   r=90  (UIDeviceOrientationLandscapeLeft, home button right - the owner's match orientation we measured):
//         logical (lx,ly) -> portrait (402-ly, lx):      translate(W,0); rotate(+PI/2)
//   r=270 (UIDeviceOrientationLandscapeRight, home button left):
//         logical (lx,ly) -> portrait (ly, 874-lx):      translate(0,H); rotate(-PI/2)
//   r=180: upside-down portrait; r=0: portrait.
// document.title reports ready/fps/draw/viewport so the app can read them without another JS call.
#import <Foundation/Foundation.h>

NSString *esp_html(void) {
    return @"<!doctype html><html><head><meta charset='utf-8'>"
           @"<meta name='viewport' content='width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no,viewport-fit=cover'>"
           @"<style>html,body{margin:0;padding:0;width:100%;height:100%;background:transparent;overflow:hidden;-webkit-user-select:none;user-select:none}"
           @"canvas{position:fixed;left:0;top:0;display:block;background:transparent}</style>"
           @"</head><body><canvas id='c'></canvas><script>\n"
           @"var c=document.getElementById('c'),g=c.getContext('2d'),DPR=window.devicePixelRatio||1,W=0,H=0;\n"
           @"function fit(){W=window.innerWidth;H=window.innerHeight;c.style.width=W+'px';c.style.height=H+'px';c.width=Math.max(1,Math.floor(W*DPR));c.height=Math.max(1,Math.floor(H*DPR));}\n"
           @"fit();window.addEventListener('resize',fit);\n"
           @"var S=null,raf=60,drawAvg=0,last=performance.now(),acc=0,cnt=0,titleT=0;\n"
           @"window.__espFrame=function(d){S=d;};\n"
           @"function hexRgba(hex,a){hex=String(hex||'#ffffff');if(hex.charAt(0)==='#')hex=hex.slice(1);if(hex.length===3)hex=hex.charAt(0)+hex.charAt(0)+hex.charAt(1)+hex.charAt(1)+hex.charAt(2)+hex.charAt(2);var r=parseInt(hex.slice(0,2),16),q=parseInt(hex.slice(2,4),16),b=parseInt(hex.slice(4,6),16);if(isNaN(r)||isNaN(q)||isNaN(b)){r=255;q=255;b=255;}return 'rgba('+r+','+q+','+b+','+a+')';}\n"
           @"function entColor(e,cfg,a){var hx=cfg.ec;if(e.k===3){hx=cfg.bc;}else if(e.k===1){hx=(cfg.utp&&e.ti&&cfg.pal&&cfg.pal.length)?cfg.pal[Math.abs(e.ti|0)%cfg.pal.length]:cfg.tc;}else if(e.k===2){hx=(cfg.utp&&e.ti&&cfg.pal&&cfg.pal.length)?cfg.pal[Math.abs(e.ti|0)%cfg.pal.length]:cfg.ec;}else{hx=cfg.tc;}return hexRgba(hx,a);}\n"
           @"function shadowText(t,x,y,font,fill,align,maxw){g.font=font;g.textAlign=align||'left';g.textBaseline='alphabetic';g.lineJoin='round';g.lineWidth=2.6;g.strokeStyle='rgba(0,0,0,0.55)';if(maxw){g.strokeText(t,x,y,maxw);}else{g.strokeText(t,x,y);}g.fillStyle=fill;if(maxw){g.fillText(t,x,y,maxw);}else{g.fillText(t,x,y);}}\n"
           @"function drawOne(e,cfg,LW,LH){\n"
           @"var x=e.l*LW,y=e.t*LH,w=(e.r-e.l)*LW,h=(e.b-e.t)*LH;if(!(w>0.5&&h>0.5))return;\n"
           @"var maxD=(cfg.maxD>0)?cfg.maxD:300;var df=(typeof e.ds==='number'&&e.ds>0)?Math.min(1,e.ds/maxD):0.25;\n"
           @"var a=1-0.60*df;if(e.k===3){a*=0.72;}var lw=0.9+0.7*(1-df);if(e.k===3){lw*=0.8;}\n"
           @"var cx=x+w*0.5,by=y+h;\n"
           @"if(cfg.snap){g.strokeStyle=entColor(e,cfg,0.5*a);g.lineWidth=0.8;g.beginPath();g.moveTo(LW*0.5,0);g.lineTo(cx,by);g.stroke();}\n"
           @"if(cfg.box){g.strokeStyle=entColor(e,cfg,a);g.lineWidth=lw;if(e.k===3){g.setLineDash([3,3]);}else{g.setLineDash([]);}\n"
           @"if(cfg.bstyle==='box'){g.strokeRect(x,y,w,h);}else{var cl=Math.min(w*0.30,h*0.16);if(cl<4){cl=4;}if(cl>14){cl=14;}g.beginPath();g.moveTo(x,y+cl);g.lineTo(x,y);g.lineTo(x+cl,y);g.moveTo(x+w-cl,y);g.lineTo(x+w,y);g.lineTo(x+w,y+cl);g.moveTo(x+w,y+h-cl);g.lineTo(x+w,y+h);g.lineTo(x+w-cl,y+h);g.moveTo(x+cl,y+h);g.lineTo(x,y+h);g.lineTo(x,y+h-cl);g.stroke();}g.setLineDash([]);}\n"
           @"if(cfg.bones&&e.bn&&e.bn.length>=31){var bn=e.bn,mask=bn[0]|0,pts=[];for(var i=1;i+1<bn.length;i+=2){pts.push([bn[i]*LW,bn[i+1]*LH]);}if(pts.length>=15){g.strokeStyle=entColor(e,cfg,0.9*a);g.lineWidth=Math.max(0.7,lw*0.85);g.beginPath();var segs=[[1,2],[2,3],[2,6],[3,4],[4,5],[6,7],[7,8],[2,9],[2,12],[9,10],[10,11],[12,13],[13,14]];for(var s=0;s<segs.length;s++){var pa=segs[s][0],pb=segs[s][1];if(((mask>>pa)&1)&&((mask>>pb)&1)){g.moveTo(pts[pa][0],pts[pa][1]);g.lineTo(pts[pb][0],pts[pb][1]);}}g.stroke();if(mask&1){g.beginPath();g.arc(pts[0][0],pts[0][1],Math.max(1.8,h*0.045),0,Math.PI*2);g.stroke();}}}\n"
           @"if(cfg.hpbar&&typeof e.hp==='number'&&e.hp>=0){var hp=Math.max(0,Math.min(1,e.hp));var barY=by+3;g.fillStyle='rgba(0,0,0,0.55)';g.fillRect(x,barY,w,3);g.fillStyle=hp>0.5?'rgb(48,209,88)':(hp>0.25?'rgb(255,214,10)':'rgb(255,69,58)');g.fillRect(x,barY,w*hp,3);}\n"
           @"if(cfg.names&&e.nm){shadowText(e.nm,cx,y-15,'600 10px -apple-system,Helvetica','rgba(255,255,255,'+(0.95*a)+')','center',Math.max(70,w*3));}\n"
           @"if(cfg.dist&&e.dt&&typeof e.ds==='number'&&e.ds>=0){var ty=(cfg.names&&e.nm)?y-4:y-5;shadowText(Math.round(e.ds)+'m',cx,ty,'500 9px Menlo,monospace','rgba(255,255,255,'+(0.9*a)+')','center');}\n"
           @"}\n"
           @"function frame(t){\n"
           @"var dt=t-last;last=t;var t0=performance.now();\n"
           @"g.setTransform(DPR,0,0,DPR,0,0);g.clearRect(0,0,W,H);\n"
           @"if(S){var rot=S.r|0;g.save();var LW=W,LH=H;\n"
           @"if(rot===90){LW=H;LH=W;g.translate(W,0);g.rotate(Math.PI/2);}else if(rot===270){LW=H;LH=W;g.translate(0,H);g.rotate(-Math.PI/2);}else if(rot===180){g.translate(W,H);g.rotate(Math.PI);}\n"
           @"var cfg=S.c||{},st=S.st||{},list=S.e||[];for(var i=0;i<list.length;i++){drawOne(list[i],cfg,LW,LH);}\n"
           @"if(cfg.stats){shadowText((st.n|0)+' players  '+Math.round(raf)+'fps',LW/2,15,'600 11px -apple-system,Helvetica','rgba(255,255,255,0.95)','center');if(cfg.breakdown){shadowText('team '+(st.team|0)+' | enemy '+(st.enemy|0)+' | bot '+(st.bot|0),LW/2,27,'500 9px -apple-system,Helvetica','rgba(255,255,255,0.8)','center');}}\n"
           @"if(cfg.progress&&S.pr){shadowText(S.pr,8,LH-8,'500 9px Menlo,monospace','rgba(255,255,255,0.86)','left',LW-16);}\n"
           @"g.restore();}\n"
           @"var t1=performance.now();var d=t1-t0;drawAvg=drawAvg?drawAvg*0.8+d*0.2:d;\n"
           @"if(dt>0&&dt<1000){acc+=dt;cnt++;}\n"
           @"if(t-titleT>500){raf=acc>0?cnt*1000/acc:60;acc=0;cnt=0;titleT=t;var vv=window.visualViewport;var vo=vv?((vv.offsetTop||0)+','+(vv.offsetLeft||0)):'0,0';var vh=vv?(vv.height||0):0;document.title='rdy=1;fps='+raf.toFixed(1)+';draw='+drawAvg.toFixed(2)+';n='+((S&&S.e)?S.e.length:0)+';vw='+W+';vh='+H+';dpr='+DPR+';vvo='+vo+';vvh='+vh;}\n"
           @"requestAnimationFrame(frame);\n"
           @"}\n"
           @"requestAnimationFrame(frame);\n"
           @"</script></body></html>";
}
