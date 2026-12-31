import QtQuick
import org.kde.plasma.plasmoid

PlasmoidItem {
    id: root
    preferredRepresentation: fullRepresentation
    fullRepresentation: Canvas {
        id: cv
        implicitWidth: 40
        implicitHeight: 40
        onPaint: {
            var ctx = getContext("2d");
            var s = Math.min(width, height);
            var cx = width/2, cy = height/2, r = s/2 - 1;
            ctx.reset();
            ctx.beginPath(); ctx.arc(cx, cy, r, 0, Math.PI*2);
            ctx.fillStyle = "#c0c0c0"; ctx.fill();
            ctx.lineWidth = Math.max(1, s*0.04); ctx.strokeStyle = "#ffffff"; ctx.stroke();
            ctx.beginPath(); ctx.arc(cx, cy, r*0.82, 0, Math.PI*2);
            ctx.fillStyle = "#000080"; ctx.fill();
            ctx.strokeStyle = "#404040"; ctx.stroke();
            for (var i=0;i<12;i++) {
                var a=i*Math.PI/6;
                ctx.beginPath();
                ctx.moveTo(cx+Math.sin(a)*r*0.68, cy-Math.cos(a)*r*0.68);
                ctx.lineTo(cx+Math.sin(a)*r*0.78, cy-Math.cos(a)*r*0.78);
                ctx.lineWidth = i%3==0 ? Math.max(1.5,s*0.05) : 1;
                ctx.strokeStyle="#ffffff"; ctx.stroke();
            }
            var d=new Date();
            var ha=((d.getHours()%12)+d.getMinutes()/60)*Math.PI/6;
            var ma=(d.getMinutes()+d.getSeconds()/60)*Math.PI/30;
            var sa=d.getSeconds()*Math.PI/30;
            function hand(a,len,w,col){
                ctx.beginPath(); ctx.moveTo(cx,cy);
                ctx.lineTo(cx+Math.sin(a)*len, cy-Math.cos(a)*len);
                ctx.lineWidth=w; ctx.lineCap="round"; ctx.strokeStyle=col; ctx.stroke();
            }
            hand(ha,r*0.45,Math.max(2,s*0.09),"#ffffff");
            hand(ma,r*0.68,Math.max(1.5,s*0.06),"#ffffff");
            hand(sa,r*0.72,1,"#ff0000");
            ctx.beginPath(); ctx.arc(cx,cy,Math.max(1.5,s*0.06),0,Math.PI*2);
            ctx.fillStyle="#c0c0c0"; ctx.fill();
            if (s>50) {
                ctx.fillStyle="#ffffff"; ctx.font="bold "+Math.round(s*0.11)+"px sans-serif";
                ctx.textAlign="center"; ctx.fillText("WALL",cx,cy+r*0.45);
            }
        }
        Timer { interval:1000; running:true; repeat:true; onTriggered: cv.requestPaint() }
        Component.onCompleted: requestPaint()
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
    }
}
