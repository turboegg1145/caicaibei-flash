package;

import flash.display.Graphics;
import flash.display.GradientType;
import flash.geom.Matrix;

class Backgrounds {
    /**
     * Helper: fill an ellipse cleanly on its own beginFill/endFill so Flash's
     * Even-Odd fill rule NEVER punches white XOR holes in overlapping clouds/trees/bushes!
     */
    static inline function fillEllipse(g:Graphics, x:Float, y:Float, w:Float, h:Float, col:Int, alpha:Float = 1.0):Void {
        g.beginFill(col, alpha);
        g.drawEllipse(x, y, w, h);
        g.endFill();
    }

    static inline function fillCircle(g:Graphics, cx:Float, cy:Float, r:Float, col:Int, alpha:Float = 1.0):Void {
        g.beginFill(col, alpha);
        g.drawCircle(cx, cy, r);
        g.endFill();
    }

    /**
     * Side-view sunny meadow with sky gradient, smooth clouds, lush multi-layer tree line
     * (ZERO XOR holes!), and bright green rolling meadow grass.
     */
    public static function drawMeadow(g:Graphics, horizonY:Float = 268.0, cloudShift:Float = 0.0, showRock:Bool = true):Void {
        // 1. Sky gradient
        var skyH = Math.max(95.0, horizonY - 38.0);
        DrawUtils.drawVerticalGradient(
            g, -40, 40, 880, skyH + 30,
            [0x00ADE2, 0x4ECDF0, 0xC4EEF9],
            [1.0, 1.0, 1.0],
            [0, 140, 255]
        );

        // 2. Soft cartoon clouds (each puff filled cleanly!)
        var drift = (cloudShift * 5.0) % 920.0;
        var upperClouds:Array<Array<Float>> = [
            [115, 90, 56, 17], [162, 84, 48, 15], [212, 92, 44, 14],
            [420, 84, 54, 16], [476, 90, 62, 18], [534, 84, 44, 14],
            [682, 94, 58, 17], [738, 86, 48, 16], [285, 134, 46, 13], [595, 138, 54, 14]
        ];
        for (c in upperClouds) {
            var cx = ((c[0] + drift) % 920.0) - 60.0;
            var cy = 56.0 + (c[1] - 56.0) * (skyH / 225.0);
            if (cy < horizonY - 22) {
                fillEllipse(g, cx - c[2], cy - c[3], c[2] * 2, c[3] * 2, 0x86E4F8, 0.65);
            }
        }

        // Pale white-blue lower horizon cloud bank (continuous filled silhouette)
        g.beginFill(0xDFF6FC, 0.72);
        g.moveTo(-40, horizonY + 10);
        g.lineTo(-40, horizonY - 28);
        g.curveTo(35, horizonY - 68, 115, horizonY - 36);
        g.curveTo(205, horizonY - 78, 295, horizonY - 34);
        g.curveTo(385, horizonY - 70, 485, horizonY - 38);
        g.curveTo(585, horizonY - 82, 685, horizonY - 32);
        g.curveTo(755, horizonY - 66, 840, horizonY - 26);
        g.lineTo(840, horizonY + 10);
        g.lineTo(-40, horizonY + 10);
        g.endFill();

        // 3. Distant lush tree line (3 layered continuous bumpy silhouettes = ZERO white holes!)
        var sc = horizonY < 200 ? 1.48 : 0.72;
        var treeHeights1:Array<Float> = [22, 42, 28, 48, 34, 20, 38, 44, 24, 18, 36, 28, 46, 38, 26, 50, 36, 44, 30, 38];
        var treeHeights2:Array<Float> = [18, 30, 20, 34, 26, 16, 28, 32, 18, 14, 26, 22, 34, 28, 20, 36, 28, 32, 22, 28];

        // Layer A: Deep forest green back canopy
        drawCanopyStrip(g, horizonY + 4, treeHeights1, sc * 1.15, 0x267C28, 0.0);
        // Layer B: Mid vibrant leafy canopy
        drawCanopyStrip(g, horizonY + 5, treeHeights2, sc * 0.92, 0x48BC30, 18.0);
        // Layer C: Sunlit lime leaf highlights on top clusters
        for (i in 0...treeHeights2.length) {
            if (i % 2 == 0) {
                var tx = -20.0 + i * 44.0 + 10.0;
                var h = treeHeights2[i] * sc * 0.72;
                fillEllipse(g, tx - 24 * sc, horizonY - h - 4, 48 * sc, h * 0.95, 0x7CE844, 0.72);
            }
        }

        // 4. Rolling vibrant green meadow ground
        DrawUtils.drawVerticalGradient(
            g, -40, horizonY - 1, 880, 560 - horizonY,
            [0x5CE02C, 0x78E836, 0x4BC222, 0x389E1B],
            [1.0, 1.0, 1.0, 1.0],
            [0, 95, 195, 255]
        );

        // Organic sunlit meadow patches (each filled cleanly)
        fillEllipse(g, 90, horizonY + 18, 320, 48, 0x9EF04E, 0.56);
        fillEllipse(g, 420, horizonY + 42, 340, 62, 0x9EF04E, 0.50);
        fillEllipse(g, 160, horizonY + 110, 480, 74, 0x9EF04E, 0.44);

        // Subtle winding sunny path ribbon on the right
        g.beginFill(0xC5F270, 0.46);
        g.moveTo(560, horizonY + 14);
        g.curveTo(635, horizonY + 38, 725, horizonY + 48);
        g.curveTo(775, horizonY + 54, 820, horizonY + 68);
        g.lineTo(820, horizonY + 86);
        g.curveTo(735, horizonY + 68, 645, horizonY + 56);
        g.curveTo(575, horizonY + 42, 515, horizonY + 22);
        g.endFill();

        // Deeper green foreground shadow sweeps
        fillEllipse(g, -60, horizonY + 165, 380, 82, 0x38A21D, 0.36);
        fillEllipse(g, 480, horizonY + 175, 420, 92, 0x38A21D, 0.36);

        // Distant grey-green rock mound in wide meadow shot
        if (showRock && horizonY > 220) {
            g.lineStyle(1.2, 0x2F5428, 0.7);
            g.beginFill(0x8AA896, 0.92);
            g.moveTo(418, horizonY + 14);
            g.curveTo(432, horizonY - 12, 456, horizonY - 10);
            g.curveTo(476, horizonY - 6, 486, horizonY + 14);
            g.lineTo(418, horizonY + 14);
            g.endFill();
            g.lineStyle();
            fillEllipse(g, 432, horizonY - 5, 22, 10, 0xB8D0C4, 0.7);
        }

        // Little cartoon grass tufts
        var tufts:Array<Array<Float>> = [
            [85, horizonY + 65], [175, horizonY + 135], [240, horizonY + 40],
            [595, horizonY + 55], [690, horizonY + 125], [745, horizonY + 68],
            [110, horizonY + 185], [660, horizonY + 185]
        ];
        g.lineStyle(1.6, 0x338C1A, 0.65);
        for (tf in tufts) {
            var gx = tf[0];
            var gy = tf[1];
            if (gy < 505) {
                g.moveTo(gx, gy); g.lineTo(gx - 5, gy - 11);
                g.moveTo(gx, gy); g.lineTo(gx + 1, gy - 14);
                g.moveTo(gx, gy); g.lineTo(gx + 7, gy - 10);
            }
        }
        g.lineStyle();
    }

    static function drawCanopyStrip(g:Graphics, baseY:Float, heights:Array<Float>, scale:Float, color:Int, xOff:Float):Void {
        var n = heights.length;
        var step = 880.0 / (n - 1);
        g.beginFill(color, 1.0);
        g.moveTo(-40, baseY + 8);
        g.lineTo(-40, baseY - heights[0] * scale * 0.5);
        for (i in 0...n - 1) {
            var x0 = -40.0 + i * step + xOff;
            var x1 = -40.0 + (i + 1) * step + xOff;
            var xm = (x0 + x1) * 0.5;
            var h0 = heights[i] * scale;
            var h1 = heights[i + 1] * scale;
            var peak = Math.max(h0, h1) * 1.22;
            // Sub-bump 1
            g.curveTo(x0 + step * 0.22, baseY - peak, xm, baseY - (h0 + h1) * 0.42);
            // Sub-bump 2
            g.curveTo(x0 + step * 0.78, baseY - h1 * 1.15, x1, baseY - h1 * 0.55);
        }
        g.lineTo(860, baseY + 8);
        g.lineTo(-40, baseY + 8);
        g.endFill();
    }

    /**
     * Top-down aerial meadow centered around (0, 0) with lush overlapping tree canopies
     * (every canopy circle filled cleanly with ZERO XOR holes!) and the iconic red flower.
     */
    public static function drawAerialMeadow(g:Graphics):Void {
        // Base green meadow
        g.beginFill(0x5CD22B, 1.0);
        g.drawRect(-760, -760, 1520, 1520);
        g.endFill();

        // Sunlit organic bright grass patches
        fillEllipse(g, -240, -180, 480, 360, 0x89EB44, 0.65);
        fillEllipse(g, -110, -290, 260, 190, 0x89EB44, 0.55);
        fillEllipse(g, 70, 50, 280, 210, 0x89EB44, 0.55);
        fillEllipse(g, -140, -100, 280, 210, 0xA8F260, 0.42);

        // Darker moss patches
        fillEllipse(g, -420, -260, 240, 190, 0x43A822, 0.45);
        fillEllipse(g, 170, -290, 260, 210, 0x43A822, 0.45);
        fillEllipse(g, -340, 160, 280, 200, 0x43A822, 0.45);

        // Grass strokes scattered on lawn
        g.lineStyle(1.8, 0x3A8F1C, 0.62);
        var strokes:Array<Array<Float>> = [
            [-140, -60], [-180, 40], [110, -110], [150, 90], [-70, 145],
            [60, -175], [-210, -135], [210, 20], [-95, -195], [120, 165]
        ];
        for (st in strokes) {
            var sx = st[0];
            var sy = st[1];
            g.moveTo(sx - 6, sy); g.lineTo(sx - 9, sy - 10);
            g.moveTo(sx, sy + 2); g.lineTo(sx, sy - 12);
            g.moveTo(sx + 6, sy); g.lineTo(sx + 10, sy - 9);
        }
        g.lineStyle();

        // Tiny pink wildflowers
        var pinkFlowers:Array<Array<Float>> = [[125, -45], [-165, 110], [-240, -230], [190, 140]];
        for (pf in pinkFlowers) {
            for (k in 0...5) {
                var a = k * Math.PI * 2.0 / 5.0;
                fillCircle(g, pf[0] + Math.cos(a) * 6, pf[1] + Math.sin(a) * 6, 5, 0xF68CB8, 0.9);
            }
            fillCircle(g, pf[0], pf[1], 3.5, 0xF8E448, 1.0);
        }

        // Signature big RED 5-PETAL FLOWER with pointed dark-green leaves
        drawRedMeadowFlower(g, 145, -125, 1.08);
        drawRedMeadowFlower(g, -245, 225, 0.78);

        // Thick lush green tree canopies framing outer perimeter (each circle cleanly filled!)
        var trees:Array<Array<Float>> = [
            [-365, -210, 145], [-395, -55, 155], [-360, 115, 140], [-285, 285, 155],
            [-140, 375, 145], [340, -225, 150], [390, -50, 165], [365, 130, 150],
            [260, 310, 155], [-290, -340, 140], [185, -355, 140]
        ];
        for (tr in trees) {
            fillCircle(g, tr[0] + 10, tr[1] + 10, tr[2] * 1.03, 0x20681A, 0.92);
        }
        for (tr in trees) {
            fillCircle(g, tr[0], tr[1], tr[2] * 0.95, 0x358E24, 1.0);
            fillCircle(g, tr[0] - tr[2] * 0.35, tr[1] - tr[2] * 0.25, tr[2] * 0.62, 0x3B9828, 1.0);
            fillCircle(g, tr[0] + tr[2] * 0.32, tr[1] + tr[2] * 0.28, tr[2] * 0.58, 0x2E8220, 1.0);
        }
        for (tr in trees) {
            fillCircle(g, tr[0] - tr[2] * 0.18, tr[1] - tr[2] * 0.22, tr[2] * 0.50, 0x56BA32, 0.75);
        }
    }

    static function drawRedMeadowFlower(g:Graphics, fx:Float, fy:Float, s:Float):Void {
        g.lineStyle(3.5 * s, 0x1E6614, 1.0);
        g.moveTo(fx - 38 * s, fy + 26 * s);
        g.curveTo(fx - 12 * s, fy + 16 * s, fx, fy);
        g.lineStyle();

        g.lineStyle(1.4 * s, 0x164C0E, 1.0);
        g.beginFill(0x2A8A1C, 1.0);
        g.moveTo(fx - 10 * s, fy + 8 * s);
        g.curveTo(fx - 36 * s, fy + 26 * s, fx - 54 * s, fy + 34 * s);
        g.curveTo(fx - 30 * s, fy + 34 * s, fx - 6 * s, fy + 14 * s);
        g.endFill();
        g.beginFill(0x2F9820, 1.0);
        g.moveTo(fx + 6 * s, fy + 4 * s);
        g.curveTo(fx + 32 * s, fy + 14 * s, fx + 44 * s, fy + 30 * s);
        g.curveTo(fx + 20 * s, fy + 24 * s, fx + 2 * s, fy + 10 * s);
        g.endFill();

        for (k in 0...5) {
            var a = k * Math.PI * 2.0 / 5.0 - 0.3;
            var px = fx + Math.cos(a) * 14 * s;
            var py = fy + Math.sin(a) * 14 * s;
            g.lineStyle(1.2 * s, 0x8A120A, 1.0);
            g.beginFill(0xE82418, 1.0);
            DrawUtils.drawRotatedEllipse(g, px, py, 12 * s, 7.5 * s, a, 16);
            g.endFill();
        }
        g.lineStyle(1.0 * s, 0xA87008, 1.0);
        g.beginFill(0xFCE028, 1.0);
        g.drawCircle(fx, fy, 7.5 * s);
        g.endFill();
        g.lineStyle();
    }

    /**
     * Close-up blue sky with drifting cartoon clouds (every cloud cleanly filled!).
     */
    public static function drawSkyClose(g:Graphics, drift:Float):Void {
        DrawUtils.drawVerticalGradient(
            g, 0, 50, 800, 450,
            [0x00A6D8, 0x35C2EC, 0x9BE0F5],
            [1.0, 1.0, 1.0],
            [0, 140, 255]
        );
        var ox = (drift * 26.0) % 960.0;
        var clouds:Array<Array<Float>> = [
            [80, 145, 75, 24], [140, 132, 65, 22], [195, 148, 55, 20],
            [420, 115, 85, 28], [495, 128, 72, 24], [560, 112, 58, 22],
            [720, 165, 76, 26], [790, 152, 62, 22], [290, 245, 68, 22], [625, 235, 82, 26]
        ];
        for (c in clouds) {
            var cx = ((c[0] + ox) % 960.0) - 80.0;
            fillEllipse(g, cx - c[2], c[1] - c[3], c[2] * 2, c[3] * 2, 0x6ED5F2, 0.72);
        }
        for (i in 0...7) {
            var cx = ((i * 150.0 - ox * 0.4 + 960.0) % 960.0) - 80.0;
            fillEllipse(g, cx - 95, 385 + (i % 2) * 20, 190, 115, 0xCCF0FA, 0.45);
        }
    }

    /**
     * Fast vertical metallic blue-grey speed-line background for falling poop (t=55..56.9s).
     */
    public static function drawVerticalSpeedLines(g:Graphics, t:Float):Void {
        var m = new Matrix();
        m.createGradientBox(800, 450, 0, 0, 50);
        g.beginGradientFill(
            GradientType.LINEAR,
            [0x4C5C68, 0x8A9AA4, 0x266B9C, 0x7A8C98, 0xB8B8B8, 0x5E7686, 0x2A76A6],
            [1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0],
            [0, 42, 92, 138, 178, 218, 255],
            m
        );
        g.drawRect(0, 50, 800, 450);
        g.endFill();

        var scrollY = (t * 1450.0) % 450.0;
        var cols:Array<Int> = [0xC8D8E4, 0x1D547C, 0xE6EEF4, 0x3D4C58, 0x76B8DC, 0x98A8B2];
        for (i in 0...22) {
            var sx = (i * 39.0 + Math.sin(i * 1.7) * 14.0);
            var sw = 10.0 + (i % 5) * 9.0;
            var col = cols[i % cols.length];
            g.beginFill(col, 0.30);
            g.drawRect(sx, 50, sw, 450);
            g.endFill();

            var dashH = 150.0 + (i % 4) * 75.0;
            var dy = 500.0 - ((scrollY + i * 73.0) % 620.0);
            g.beginFill(i % 2 == 0 ? 0xFFFFFF : 0x163850, 0.25);
            g.drawRect(sx + sw * 0.3, dy, 4.0 + (i % 3) * 2, dashH);
            g.endFill();
        }
    }

    /**
     * Foreground lush green leafy cartoon bushes framing Wandou (t=77.4..84.8s).
     * Taller and richer on left/right sides with ZERO XOR holes!
     */
    public static function drawWandouBushesFront(g:Graphics, t:Float):Void {
        var sway = Math.sin(t * 2.2) * 2.5;
        // Tall lush side bushes framing Wandou just like the original!
        drawBushCluster(g, 95 + sway, 435, 230, 225, 0x1D7824, 0x3CA634, 0x76DF52);
        drawBushCluster(g, 710 - sway, 415, 250, 260, 0x1A6F22, 0x389E30, 0x6ED84E);
        drawBushCluster(g, 565 - sway * 0.8, 445, 210, 210, 0x207924, 0x3FA934, 0x78DD52);
        drawBushCluster(g, 265 + sway * 0.7, 455, 190, 175, 0x227D26, 0x42B036, 0x7DE256);
        drawBushCluster(g, 410 + sway * 0.4, 488, 195, 130, 0x1A6A20, 0x369C2E, 0x6AD24B);
    }

    static function drawBushCluster(g:Graphics, cx:Float, cy:Float, w:Float, h:Float, darkCol:Int, midCol:Int, hiCol:Int):Void {
        var lobes:Array<Array<Float>> = [
            [-0.45, -0.35, 0.38], [-0.20, -0.58, 0.42], [0.08, -0.62, 0.44],
            [0.34, -0.46, 0.40], [0.48, -0.20, 0.36], [-0.48, -0.05, 0.38],
            [0.0, -0.15, 0.56]
        ];
        // Dark foliage base (each shape individually filled -> zero XOR holes!)
        for (lb in lobes) {
            fillEllipse(g, cx + lb[0] * w - lb[2] * w * 0.5, cy + lb[1] * h - lb[2] * h * 0.5, lb[2] * w, lb[2] * h * 1.15, darkCol, 1.0);
        }
        // Pointed leafy tufts sticking up
        for (k in 0...7) {
            var lx = cx + (-0.42 + k * 0.14) * w;
            var ly = cy + (-0.46 - (k % 3) * 0.16) * h;
            g.beginFill(darkCol, 1.0);
            g.moveTo(lx - 18, ly + 28);
            g.lineTo(lx - 4 + (k % 2 == 0 ? -8 : 8), ly - 18);
            g.lineTo(lx + 16, ly + 26);
            g.endFill();
        }
        // Mid-bright foliage layer
        for (lb in lobes) {
            fillEllipse(g, cx + lb[0] * w * 0.88 - lb[2] * w * 0.38, cy + lb[1] * h * 0.78 - lb[2] * h * 0.36 + 14, lb[2] * w * 0.78, lb[2] * h * 0.88, midCol, 1.0);
        }
        // Bright sunlit leaf tips
        for (k in 0...5) {
            var lx = cx + (-0.30 + k * 0.15) * w;
            var ly = cy + (-0.34 - (k % 2) * 0.14) * h + 18;
            fillEllipse(g, lx - 20, ly - 15, 40, 30, hiCol, 0.82);
        }
    }

    /**
     * Horizontal emerald-green anime speed lines for the Elephant entrance (t=84.8..89.0s).
     */
    public static function drawGreenSpeedLines(g:Graphics, t:Float):Void {
        DrawUtils.drawVerticalGradient(
            g, 0, 50, 800, 450,
            [0x045C0C, 0x169E20, 0x04520A, 0x14921E, 0x034208],
            [1.0, 1.0, 1.0, 1.0, 1.0],
            [0, 68, 132, 198, 255]
        );
        var scrollX = (t * 1550.0) % 900.0;
        for (i in 0...26) {
            var sy = 56.0 + i * 17.5;
            var sh = 3.0 + (i % 4) * 3.5;
            g.beginFill(i % 2 == 0 ? 0x2CE038 : 0x023808, 0.25 + (i % 3) * 0.08);
            g.drawRect(0, sy, 800, sh);
            g.endFill();

            var dashW = 140.0 + (i % 5) * 70.0;
            var dx = 850.0 - ((scrollX + i * 97.0) % 1050.0);
            g.beginFill(i % 3 == 0 ? 0x9EFF8A : 0x38D444, 0.30);
            g.drawRect(dx, sy + 1, dashW, 2.2 + (i % 2));
            g.endFill();
        }
    }
}
