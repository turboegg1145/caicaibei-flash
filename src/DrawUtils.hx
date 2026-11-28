package;

import flash.display.Graphics;
import flash.display.GradientType;
import flash.geom.Matrix;

class DrawUtils {
    public static inline function clamp(v:Float, lo:Float, hi:Float):Float {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    public static inline function lerp(a:Float, b:Float, t:Float):Float {
        return a + (b - a) * t;
    }

    public static inline function norm(t:Float, t0:Float, t1:Float):Float {
        if (t1 <= t0) return t >= t1 ? 1.0 : 0.0;
        return clamp((t - t0) / (t1 - t0), 0.0, 1.0);
    }

    public static inline function easeOutCubic(u:Float):Float {
        var f = 1.0 - clamp(u, 0.0, 1.0);
        return 1.0 - f * f * f;
    }

    public static inline function easeInCubic(u:Float):Float {
        var f = clamp(u, 0.0, 1.0);
        return f * f * f;
    }

    public static inline function easeInOutQuad(u:Float):Float {
        var f = clamp(u, 0.0, 1.0);
        return f < 0.5 ? 2.0 * f * f : 1.0 - Math.pow(-2.0 * f + 2.0, 2) / 2.0;
    }

    public static function drawVerticalGradient(g:Graphics, x:Float, y:Float, w:Float, h:Float, colors:Array<UInt>, alphas:Array<Float>, ratios:Array<Int>):Void {
        var m = new Matrix();
        m.createGradientBox(w, h, Math.PI * 0.5, x, y);
        g.beginGradientFill(GradientType.LINEAR, colors, alphas, ratios, m);
        g.drawRect(x, y, w, h);
        g.endFill();
    }

    public static function drawRotatedEllipse(g:Graphics, cx:Float, cy:Float, rx:Float, ry:Float, angleRad:Float, steps:Int = 28):Void {
        var ca = Math.cos(angleRad);
        var sa = Math.sin(angleRad);
        for (i in 0...steps + 1) {
            var a = (i / steps) * Math.PI * 2.0;
            var lx = Math.cos(a) * rx;
            var ly = Math.sin(a) * ry;
            var px = cx + lx * ca - ly * sa;
            var py = cy + lx * sa + ly * ca;
            if (i == 0) g.moveTo(px, py);
            else g.lineTo(px, py);
        }
    }

    public static function drawStarburst(g:Graphics, cx:Float, cy:Float, rxOuter:Float, ryOuter:Float, rxInner:Float, ryInner:Float, spikes:Int, fillColor:Int, strokeColor:Int, strokeW:Float = 2.0, rotOffset:Float = 0.0):Void {
        g.lineStyle(strokeW, strokeColor, 1.0);
        g.beginFill(fillColor, 1.0);
        var total = spikes * 2;
        for (i in 0...total + 1) {
            var a = rotOffset + (i / total) * Math.PI * 2.0;
            var isOuter = (i % 2 == 0);
            // Slightly organic comic spike variation
            var jitter = isOuter ? (0.88 + 0.24 * Math.sin(i * 2.7)) : (0.85 + 0.2 * Math.cos(i * 1.9));
            var rx = (isOuter ? rxOuter : rxInner) * jitter;
            var ry = (isOuter ? ryOuter : ryInner) * jitter;
            var px = cx + Math.cos(a) * rx;
            var py = cy + Math.sin(a) * ry;
            if (i == 0) g.moveTo(px, py);
            else g.lineTo(px, py);
        }
        g.endFill();
        g.lineStyle();
    }

    /**
     * Draw an authentic comic oval speech bubble with curved pointer tail and crisp Chinese vector text.
     */
    public static function drawSpeechBubble(
        g:Graphics,
        cx:Float,
        cy:Float,
        rx:Float,
        ry:Float,
        tailTipX:Float,
        tailTipY:Float,
        text:String,
        fontSize:Float = 17.0,
        tailBaseAngleRad:Float = 1.57,
        tailSpreadRad:Float = 0.22
    ):Void {
        // Compute ellipse points with a gap for the tail so there's no double outline crossing the tail base
        var steps = 40;
        var aStart = tailBaseAngleRad + tailSpreadRad;
        var aEnd = tailBaseAngleRad - tailSpreadRad + Math.PI * 2.0;

        g.lineStyle(1.8, 0x1A1A1A, 1.0);
        g.beginFill(0xFFFFFF, 0.96);

        var pTail1X = cx + Math.cos(aStart) * rx;
        var pTail1Y = cy + Math.sin(aStart) * ry;
        g.moveTo(tailTipX, tailTipY);
        // Slightly curved tail edge 1
        var mid1X = lerp(tailTipX, pTail1X, 0.55) + (pTail1Y - tailTipY) * 0.10;
        var mid1Y = lerp(tailTipY, pTail1Y, 0.55) - (pTail1X - tailTipX) * 0.10;
        g.curveTo(mid1X, mid1Y, pTail1X, pTail1Y);

        for (i in 1...steps + 1) {
            var a = lerp(aStart, aEnd, i / steps);
            g.lineTo(cx + Math.cos(a) * rx, cy + Math.sin(a) * ry);
        }

        var pTail2X = cx + Math.cos(aEnd) * rx;
        var pTail2Y = cy + Math.sin(aEnd) * ry;
        var mid2X = lerp(pTail2X, tailTipX, 0.45) + (pTail2Y - tailTipY) * 0.08;
        var mid2Y = lerp(pTail2Y, tailTipY, 0.45) - (pTail2X - tailTipX) * 0.08;
        g.curveTo(mid2X, mid2Y, tailTipX, tailTipY);
        g.endFill();
        g.lineStyle();

        // Draw crisp centered vector Chinese text inside
        VectorFont.drawText(g, text, cx, cy - fontSize * 0.56, fontSize, 0x111111, 1.0, "center");
    }
}
