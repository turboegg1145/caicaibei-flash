package;

import flash.display.Graphics;

class Characters {
    // =========================================================================
    // 1. STRIPED MAT (Side perspective & Top-down)
    // =========================================================================
    public static function drawMat(g:Graphics, cx:Float, cy:Float, w:Float = 340.0, h:Float = 58.0):Void {
        var topW = w * 0.78;
        var botW = w;
        var yTop = cy - h * 0.5;
        var yBot = cy + h * 0.5;
        var stripes = 13;

        g.beginFill(0x286C14, 0.35);
        g.drawEllipse(cx - botW * 0.52, yBot - 10, botW * 1.04, 18);
        g.endFill();

        for (i in 0...stripes) {
            var u0 = i / stripes;
            var u1 = (i + 1) / stripes;
            var tx0 = cx - topW * 0.5 + topW * u0;
            var tx1 = cx - topW * 0.5 + topW * u1;
            var bx0 = cx - botW * 0.5 + botW * u0;
            var bx1 = cx - botW * 0.5 + botW * u1;

            var fillCol = (i % 2 == 0) ? 0xEFE886 : 0xE4E6DC;
            g.lineStyle(1.1, 0x3A3828, 0.85);
            g.beginFill(fillCol, 1.0);
            g.moveTo(tx0, yTop);
            g.lineTo(tx1, yTop);
            g.lineTo(bx1, yBot);
            g.lineTo(bx0, yBot);
            g.lineTo(tx0, yTop);
            g.endFill();
        }

        g.lineStyle(2.0, 0x222018, 1.0);
        g.moveTo(cx - topW * 0.5, yTop);
        g.lineTo(cx + topW * 0.5, yTop);
        g.lineTo(cx + botW * 0.5, yBot);
        g.lineTo(cx - botW * 0.5, yBot);
        g.lineTo(cx - topW * 0.5, yTop);
        g.lineStyle();
    }

    public static function drawMatTopDown(g:Graphics, cx:Float, cy:Float, w:Float = 86.0, h:Float = 152.0):Void {
        var stripes = 13;
        var x0 = cx - w * 0.5;
        var y0 = cy - h * 0.5;
        var sh = h / stripes;
        for (i in 0...stripes) {
            g.lineStyle(1.0, 0x3A3828, 0.8);
            g.beginFill(i % 2 == 0 ? 0xEFE886 : 0xE4E6DC, 1.0);
            g.drawRect(x0, y0 + i * sh, w, sh);
            g.endFill();
        }
        g.lineStyle(1.8, 0x222018, 1.0);
        g.drawRect(x0, y0, w, h);
        g.lineStyle();
    }

    // =========================================================================
    // 2. POOP SWIRL & FALLING TURD
    // =========================================================================
    public static function drawPoopSwirl(g:Graphics, cx:Float, cy:Float, s:Float = 1.0):Void {
        var outline = 0x3A2406;
        var baseCol = 0xCE9B1E;
        var shadeCol = 0x9C710E;
        var hiCol = 0xF5DD5A;

        // Tier 1
        g.lineStyle(1.8 * s, outline, 1.0);
        g.beginFill(baseCol, 1.0);
        g.drawRoundRect(cx - 30 * s, cy - 13 * s, 60 * s, 15 * s, 14 * s, 14 * s);
        g.endFill();
        g.lineStyle();
        g.beginFill(shadeCol, 0.55);
        g.drawRoundRect(cx - 26 * s, cy - 5 * s, 52 * s, 6 * s, 6 * s, 6 * s);
        g.endFill();
        g.beginFill(hiCol, 0.65);
        g.drawEllipse(cx - 18 * s, cy - 11.5 * s, 24 * s, 3.5 * s);
        g.endFill();

        // Tier 2
        g.lineStyle(1.8 * s, outline, 1.0);
        g.beginFill(baseCol, 1.0);
        g.drawRoundRect(cx - 22 * s, cy - 25 * s, 44 * s, 13 * s, 12 * s, 12 * s);
        g.endFill();
        g.lineStyle();
        g.beginFill(shadeCol, 0.5);
        g.drawRoundRect(cx - 19 * s, cy - 17 * s, 38 * s, 4.5 * s, 5 * s, 5 * s);
        g.endFill();
        g.beginFill(hiCol, 0.65);
        g.drawEllipse(cx - 13 * s, cy - 23 * s, 17 * s, 3.0 * s);
        g.endFill();

        // Tier 3 + curled peak
        g.lineStyle(1.8 * s, outline, 1.0);
        g.beginFill(baseCol, 1.0);
        g.moveTo(cx - 15 * s, cy - 23 * s);
        g.curveTo(cx - 17 * s, cy - 34 * s, cx - 4 * s, cy - 36 * s);
        g.curveTo(cx + 2 * s, cy - 43 * s, cx + 6 * s, cy - 47 * s);
        g.curveTo(cx + 2 * s, cy - 38 * s, cx + 13 * s, cy - 33 * s);
        g.curveTo(cx + 18 * s, cy - 28 * s, cx + 14 * s, cy - 23 * s);
        g.lineTo(cx - 15 * s, cy - 23 * s);
        g.endFill();

        g.lineStyle();
        g.beginFill(hiCol, 0.75);
        g.drawEllipse(cx - 7 * s, cy - 34 * s, 10 * s, 4.0 * s);
        g.endFill();
    }

    public static function drawFallingTurd(g:Graphics, cx:Float, cy:Float, s:Float = 1.0, wobble:Float = 0.0):Void {
        var w = wobble * 8.0 * s;
        g.lineStyle(2.0 * s, 0x6E3204, 1.0);
        g.beginFill(0xE88612, 1.0);
        g.moveTo(cx - 14 * s + w, cy - 72 * s);
        g.curveTo(cx - 2 * s + w * 0.5, cy - 82 * s, cx + 8 * s + w * 0.3, cy - 60 * s);
        g.curveTo(cx + 18 * s - w * 0.4, cy - 10 * s, cx + 15 * s, cy + 48 * s);
        g.curveTo(cx + 14 * s, cy + 72 * s, cx - 2 * s, cy + 72 * s);
        g.curveTo(cx - 18 * s, cy + 70 * s, cx - 17 * s, cy + 44 * s);
        g.curveTo(cx - 16 * s + w * 0.4, cy - 12 * s, cx - 14 * s + w, cy - 72 * s);
        g.endFill();

        g.lineStyle();
        g.beginFill(0xF8C842, 0.75);
        g.drawEllipse(cx - 7 * s, cy - 30 * s, 8 * s, 72 * s);
        g.endFill();
        g.beginFill(0xB85606, 0.48);
        g.drawEllipse(cx + 4 * s, cy - 12 * s, 7 * s, 62 * s);
        g.endFill();
    }

    // =========================================================================
    // 3. DAD (老爸) — Authentic large-headed comic proportions!
    // =========================================================================
    static function drawDadHead(
        g:Graphics,
        hx:Float,
        hy:Float,
        s:Float,
        facingRight:Bool,
        tiltRad:Float,
        eyeMode:String,
        pupilX:Float,
        pupilY:Float,
        mouthMode:String,
        mouthOpen:Float,
        hasPoop:Bool
    ):Void {
        var dir:Float = facingRight ? -1.0 : 1.0;
        var ca = Math.cos(tiltRad);
        var sa = Math.sin(tiltRad);

        inline function px(lx:Float, ly:Float):Float {
            var mx = lx * dir;
            return hx + (mx * ca - ly * sa) * s;
        }
        inline function py(lx:Float, ly:Float):Float {
            var mx = lx * dir;
            return hy + (mx * sa + ly * ca) * s;
        }

        // Poop swirl sits right on top of bald skull
        if (hasPoop) {
            var poopX = px(-4, -46);
            var poopY = py(-4, -46);
            drawPoopSwirl(g, poopX, poopY, s * 1.02);
        }

        var skin = 0xC68F5A;
        var skinShade = 0xAD7846;
        var hairBand = 0x9E6B36;
        var ink = 0x1A110A;

        // Generous iconic oval head (rx=74, ry=49 matching original big comic head!)
        g.lineStyle(2.1 * s, ink, 1.0);
        g.beginFill(skin, 1.0);
        var steps = 36;
        for (i in 0...steps + 1) {
            var a = (i / steps) * Math.PI * 2.0;
            var rx = 74.0;
            var ry = 49.0 + (Math.cos(a) < 0 ? 3.0 : 0.0);
            var lx = Math.cos(a) * rx;
            var ly = Math.sin(a) * ry;
            if (i == 0) g.moveTo(px(lx, ly), py(lx, ly));
            else g.lineTo(px(lx, ly), py(lx, ly));
        }
        g.endFill();

        // Underside chin/cheek warm shadow
        g.lineStyle();
        g.beginFill(skinShade, 0.34);
        for (i in 0...21) {
            var a = 0.25 + (i / 20.0) * 2.6;
            var lx = Math.cos(a) * 69.0;
            var ly = Math.sin(a) * 46.0;
            if (i == 0) g.moveTo(px(lx, ly), py(lx, ly));
            else g.lineTo(px(lx, ly), py(lx, ly));
        }
        g.endFill();

        // Back-of-head brown hair band with neat radial hair strokes
        g.lineStyle(1.4 * s, ink, 0.9);
        g.beginFill(hairBand, 1.0);
        for (i in 0...17) {
            var a = -1.02 + (i / 16.0) * 2.04;
            var lx = Math.cos(a) * 74.0;
            var ly = Math.sin(a) * 49.0;
            if (i == 0) g.moveTo(px(lx, ly), py(lx, ly));
            else g.lineTo(px(lx, ly), py(lx, ly));
        }
        for (i in 0...17) {
            var a = 1.02 - (i / 16.0) * 2.04;
            var lx = Math.cos(a) * 60.0;
            var ly = Math.sin(a) * 40.0;
            g.lineTo(px(lx, ly), py(lx, ly));
        }
        g.endFill();

        g.lineStyle(1.1 * s, 0x3D240E, 0.85);
        for (k in 0...16) {
            var a = -0.95 + (k / 15.0) * 1.90;
            g.moveTo(px(Math.cos(a) * 61.0, Math.sin(a) * 41.0), py(Math.cos(a) * 61.0, Math.sin(a) * 41.0));
            g.lineTo(px(Math.cos(a) * 73.0, Math.sin(a) * 48.5), py(Math.cos(a) * 73.0, Math.sin(a) * 48.5));
        }

        // Cute C-shaped ear
        g.lineStyle(1.9 * s, ink, 1.0);
        g.beginFill(skin, 1.0);
        g.moveTo(px(28, -14), py(28, -14));
        g.curveTo(px(52, -20), py(52, -20), px(52, 4), py(52, 4));
        g.curveTo(px(52, 27), py(52, 27), px(28, 20), py(28, 20));
        g.endFill();
        g.moveTo(px(33, -5), py(33, -5));
        g.curveTo(px(44, -7), py(44, -7), px(43, 6), py(43, 6));
        g.curveTo(px(41, 14), py(41, 14), px(33, 10), py(33, 10));

        // EYES — Each eye filled in its OWN beginFill/endFill so overlap never XORs!
        if (eyeMode == "squashed") {
            drawSquashedEye(g, px(-60, -40), py(-60, -40), 25 * s, 20 * s, tiltRad + (facingRight ? 0.35 : -0.35), dir);
            drawSquashedEye(g, px(-26, -34), py(-26, -34), 27 * s, 21 * s, tiltRad + (facingRight ? 0.25 : -0.25), dir);
        } else {
            var e1x = px(-55, -36);
            var e1y = py(-55, -36);
            var e2x = px(-27, -34);
            var e2y = py(-27, -34);

            // Far eye
            g.lineStyle(1.9 * s, ink, 1.0);
            g.beginFill(0xFFFFFF, 1.0);
            g.drawEllipse(e1x - 16 * s, e1y - 18 * s, 32 * s, 36 * s);
            g.endFill();
            // Near eye
            g.lineStyle(1.9 * s, ink, 1.0);
            g.beginFill(0xFFFFFF, 1.0);
            g.drawEllipse(e2x - 17 * s, e2y - 19 * s, 34 * s, 38 * s);
            g.endFill();

            if (eyeMode == "sleep") {
                g.lineStyle(2.1 * s, ink, 1.0);
                g.moveTo(e1x - 14 * s, e1y + 1 * s);
                g.curveTo(e1x, e1y - 9 * s, e1x + 14 * s, e1y + 1 * s);
                g.moveTo(e2x - 15 * s, e2y + 2 * s);
                g.curveTo(e2x, e2y - 9 * s, e2x + 15 * s, e2y + 2 * s);
            } else if (eyeMode == "blink") {
                g.lineStyle(2.3 * s, ink, 1.0);
                g.moveTo(e1x - 14 * s, e1y + 2 * s);
                g.lineTo(e1x + 14 * s, e1y + 2 * s);
                g.moveTo(e2x - 15 * s, e2y + 2 * s);
                g.lineTo(e2x + 15 * s, e2y + 2 * s);
            } else {
                g.lineStyle();
                g.beginFill(0x111111, 1.0);
                g.drawCircle(e1x + pupilX * dir * 7 * s, e1y + pupilY * 8 * s, 4.8 * s);
                g.endFill();
                g.beginFill(0x111111, 1.0);
                g.drawCircle(e2x + pupilX * dir * 7 * s, e2y + pupilY * 8 * s, 5.1 * s);
                g.endFill();
                g.beginFill(0xFFFFFF, 0.9);
                g.drawCircle(e1x + pupilX * dir * 7 * s - 1.3 * s, e1y + pupilY * 8 * s - 1.3 * s, 1.4 * s);
                g.endFill();
                g.beginFill(0xFFFFFF, 0.9);
                g.drawCircle(e2x + pupilX * dir * 7 * s - 1.3 * s, e2y + pupilY * 8 * s - 1.3 * s, 1.4 * s);
                g.endFill();
            }
        }

        // Bold thick black curved eyebrows
        var browLift = (eyeMode == "squashed") ? -16.0 : (eyeMode == "wide" ? -5.0 : 0.0);
        g.lineStyle(5.6 * s, 0x111111, 1.0);
        g.moveTo(px(-67, -56 + browLift), py(-67, -56 + browLift));
        g.curveTo(px(-55, -64 + browLift), py(-55, -64 + browLift), px(-42, -57 + browLift), py(-42, -57 + browLift));
        g.moveTo(px(-38, -57 + browLift), py(-38, -57 + browLift));
        g.curveTo(px(-25, -66 + browLift), py(-25, -66 + browLift), px(-12, -56 + browLift), py(-12, -56 + browLift));

        // Round stubby nose
        g.lineStyle(1.9 * s, ink, 1.0);
        g.beginFill(skin, 1.0);
        g.moveTo(px(-54, -15), py(-54, -15));
        g.curveTo(px(-65, -8), py(-65, -8), px(-53, -1), py(-53, -1));
        g.curveTo(px(-40, -1), py(-40, -1), px(-40, -11), py(-40, -11));
        g.endFill();

        // Dark brush mustache right under nose
        g.lineStyle(1.4 * s, 0x150C06, 1.0);
        g.beginFill(0x2B190E, 1.0);
        g.moveTo(px(-62, 5), py(-62, 5));
        g.curveTo(px(-50, -8), py(-50, -8), px(-36, 5), py(-36, 5));
        g.curveTo(px(-49, 13), py(-49, 13), px(-62, 5), py(-62, 5));
        g.endFill();
        g.lineStyle(1.0 * s, 0x0A0603, 0.9);
        for (m in 0...7) {
            var mx = -59.0 + m * 3.6;
            g.moveTo(px(mx, -2), py(mx, -2));
            g.lineTo(px(mx, 8), py(mx, 8));
        }

        // MOUTH
        if (mouthMode == "scream") {
            g.lineStyle(2.3 * s, ink, 1.0);
            g.beginFill(0x140808, 1.0);
            g.moveTo(px(-75, 2), py(-75, 2));
            g.curveTo(px(-45, 13), py(-45, 13), px(-20, 11), py(-20, 11));
            g.curveTo(px(-25, 50), py(-25, 50), px(-54, 46), py(-54, 46));
            g.curveTo(px(-82, 37), py(-82, 37), px(-75, 2), py(-75, 2));
            g.endFill();

            // Big chunky white upper teeth
            g.lineStyle(1.5 * s, ink, 1.0);
            g.beginFill(0xFFFFFF, 1.0);
            g.moveTo(px(-73, 4), py(-73, 4));
            g.lineTo(px(-22, 12), py(-22, 12));
            g.lineTo(px(-25, 24), py(-25, 24));
            g.lineTo(px(-73, 17), py(-73, 17));
            g.lineTo(px(-73, 4), py(-73, 4));
            g.endFill();
            for (td in 1...5) {
                var u = td / 5.0;
                var tx = DrawUtils.lerp(-73, -22, u);
                var ty = DrawUtils.lerp(4, 12, u);
                g.moveTo(px(tx, ty), py(tx, ty));
                g.lineTo(px(tx - 1, ty + 12), py(tx - 1, ty + 12));
            }

            // Long bright red flailing tongue!
            g.lineStyle(2.1 * s, ink, 1.0);
            g.beginFill(0xE81C18, 1.0);
            g.moveTo(px(-34, 38), py(-34, 38));
            g.curveTo(px(-70, 42), py(-70, 42), px(-102, 24), py(-102, 24));
            g.curveTo(px(-112, 14), py(-112, 14), px(-96, 8), py(-96, 8));
            g.curveTo(px(-70, 22), py(-70, 22), px(-40, 27), py(-40, 27));
            g.curveTo(px(-30, 31), py(-30, 31), px(-34, 38), py(-34, 38));
            g.endFill();
            g.lineStyle(1.2 * s, 0x9E0E0A, 0.8);
            g.moveTo(px(-62, 28), py(-62, 28));
            g.curveTo(px(-80, 24), py(-80, 24), px(-96, 16), py(-96, 16));
        } else if (mouthMode == "talk" && mouthOpen > 0.15) {
            var mh = 12.0 + mouthOpen * 18.0;
            g.lineStyle(1.9 * s, ink, 1.0);
            g.beginFill(0x1A0B0B, 1.0);
            g.moveTo(px(-62, 13), py(-62, 13));
            g.lineTo(px(-24, 13), py(-24, 13));
            g.curveTo(px(-24, 13 + mh), py(-24, 13 + mh), px(-43, 13 + mh), py(-43, 13 + mh));
            g.curveTo(px(-62, 13 + mh), py(-62, 13 + mh), px(-62, 13), py(-62, 13));
            g.endFill();

            g.lineStyle(1.2 * s, ink, 1.0);
            g.beginFill(0xFFFFFF, 1.0);
            g.moveTo(px(-61, 13), py(-61, 13));
            g.lineTo(px(-25, 13), py(-25, 13));
            g.lineTo(px(-26, 20), py(-26, 20));
            g.lineTo(px(-60, 20), py(-60, 20));
            g.lineTo(px(-61, 13), py(-61, 13));
            g.endFill();
            for (td in 1...4) {
                var tx = -61.0 + td * 9.0;
                g.moveTo(px(tx, 13), py(tx, 13));
                g.lineTo(px(tx, 20), py(tx, 20));
            }
            if (mh > 15.0) {
                g.lineStyle();
                g.beginFill(0xE02220, 1.0);
                g.drawEllipse(px(-43, 13 + mh - 5) - 11 * s, py(-43, 13 + mh - 5) - 4.5 * s, 22 * s, 9 * s);
                g.endFill();
            }
        } else if (mouthMode == "frown") {
            g.lineStyle(2.1 * s, ink, 1.0);
            g.moveTo(px(-60, 25), py(-60, 25));
            g.curveTo(px(-42, 14), py(-42, 14), px(-22, 25), py(-22, 25));
        } else {
            g.lineStyle(1.9 * s, ink, 1.0);
            g.moveTo(px(-60, 16), py(-60, 16));
            g.curveTo(px(-40, 27), py(-40, 27), px(-16, 15), py(-15, 15));
        }
        g.lineStyle();
    }

    static function drawSquashedEye(g:Graphics, cx:Float, cy:Float, rx:Float, ry:Float, rotRad:Float, dir:Float):Void {
        g.lineStyle(2.1, 0x1A110A, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        DrawUtils.drawRotatedEllipse(g, cx, cy, rx, ry, rotRad, 24);
        g.endFill();

        g.lineStyle(1.2, 0xD82020, 0.90);
        for (v in 0...6) {
            var a = rotRad + v * 1.05 + 0.2;
            g.moveTo(cx + Math.cos(a) * rx * 0.92, cy + Math.sin(a) * ry * 0.92);
            g.lineTo(cx + Math.cos(a + 0.12) * rx * 0.55, cy + Math.sin(a + 0.12) * ry * 0.55);
            g.lineTo(cx + Math.cos(a - 0.08) * rx * 0.32, cy + Math.sin(a - 0.08) * ry * 0.32);
        }
        g.lineStyle();
        g.beginFill(0x111111, 1.0);
        g.drawCircle(cx - dir * rx * 0.15, cy - ry * 0.05, Math.min(rx, ry) * 0.20);
        g.endFill();
    }

    public static function drawDadFull(
        g:Graphics,
        cx:Float,
        cy:Float,
        s:Float,
        pose:String,
        snorePhase:Float = 0.0,
        facingRight:Bool = false,
        headTiltRad:Float = 0.0,
        eyeMode:String = "sleep",
        pupilX:Float = 0.0,
        pupilY:Float = 0.0,
        mouthMode:String = "smile",
        mouthOpen:Float = 0.0,
        hasPoop:Bool = false
    ):Void {
        var skin = 0xC68F5A;
        var skinShade = 0xA87342;
        var ink = 0x1A110A;
        var breathe = (pose == "sleep") ? Math.sin(snorePhase) * 3.5 * s : 0.0;

        // 1. Striped mat beneath Dad
        drawMat(g, cx, cy + 28 * s, 370 * s, 64 * s);

        // 2. Legs & feet stretched straight behind
        var legY = cy + 16 * s;
        g.lineStyle(1.9 * s, ink, 1.0);
        g.beginFill(skinShade, 1.0);
        g.moveTo(cx + 76 * s, legY - 2 * s);
        g.curveTo(cx + 112 * s, legY - 6 * s, cx + 142 * s, legY - 2 * s);
        g.curveTo(cx + 156 * s, legY - 12 * s, cx + 160 * s, legY - 4 * s);
        g.curveTo(cx + 158 * s, legY + 8 * s, cx + 140 * s, legY + 8 * s);
        g.lineTo(cx + 76 * s, legY + 8 * s);
        g.endFill();

        g.beginFill(skin, 1.0);
        g.moveTo(cx + 74 * s, legY + 4 * s);
        g.curveTo(cx + 112 * s, legY + 6 * s, cx + 148 * s, legY + 12 * s);
        g.curveTo(cx + 166 * s, legY + 6 * s, cx + 170 * s, legY + 14 * s);
        g.curveTo(cx + 168 * s, legY + 24 * s, cx + 146 * s, legY + 22 * s);
        g.curveTo(cx + 108 * s, legY + 20 * s, cx + 72 * s, legY + 18 * s);
        g.endFill();

        // 3. Torso (bare back + red swim trunks)
        var torsoTopY = (pose == "squashed") ? (cy + 7 * s) : (pose == "propped" ? (cy - 20 * s) : (cy - 10 * s - breathe));
        var torsoBotY = cy + 24 * s;
        var hipX = cx + 84 * s;
        var liftNeck = (pose == "propped") ? Math.sin(headTiltRad) * 26.0 * s : 0.0;

        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(skin, 1.0);
        if (pose == "propped") {
            g.moveTo(cx - 22 * s, cy - 30 * s - liftNeck);
            g.curveTo(cx + 28 * s, cy - 14 * s - liftNeck * 0.35, hipX, cy - 4 * s);
            g.lineTo(hipX, torsoBotY);
            g.curveTo(cx + 26 * s, torsoBotY + 2 * s, cx - 28 * s, cy + 4 * s - liftNeck * 0.4);
            g.lineTo(cx - 22 * s, cy - 30 * s - liftNeck);
        } else if (pose == "squashed") {
            g.moveTo(cx - 26 * s, cy + 6 * s);
            g.curveTo(cx + 30 * s, cy + 10 * s, hipX, cy + 4 * s);
            g.lineTo(hipX, cy + 24 * s);
            g.curveTo(cx + 30 * s, cy + 27 * s, cx - 26 * s, cy + 24 * s);
            g.lineTo(cx - 26 * s, cy + 6 * s);
        } else {
            g.moveTo(cx - 18 * s, torsoTopY + 4 * s);
            g.curveTo(cx + 28 * s, torsoTopY - 8 * s, hipX, torsoTopY + 2 * s);
            g.lineTo(hipX, torsoBotY);
            g.curveTo(cx + 30 * s, torsoBotY + 3 * s, cx - 18 * s, torsoBotY);
            g.lineTo(cx - 18 * s, torsoTopY + 4 * s);
        }
        g.endFill();

        // Red swim trunks
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(0xC81818, 1.0);
        var trLeft = cx + 44 * s;
        var trTop = (pose == "squashed") ? (cy + 6 * s) : (pose == "propped" ? (cy - 9 * s) : (torsoTopY - 1 * s));
        g.moveTo(trLeft, trTop);
        g.curveTo(cx + 68 * s, trTop - 4 * s, hipX + 4 * s, trTop + 4 * s);
        g.curveTo(hipX + 10 * s, torsoBotY - 4 * s, hipX - 2 * s, torsoBotY + 1 * s);
        g.lineTo(trLeft + 2 * s, torsoBotY + 1 * s);
        g.curveTo(trLeft - 5 * s, (trTop + torsoBotY) * 0.5, trLeft, trTop);
        g.endFill();
        g.lineStyle();
        g.beginFill(0x8E0D0D, 0.45);
        g.drawRect(trLeft + 3 * s, torsoBotY - 6 * s, (hipX - trLeft - 4 * s), 6 * s);
        g.endFill();

        // 4. Arms
        g.lineStyle(1.9 * s, ink, 1.0);
        if (pose == "propped") {
            g.beginFill(skinShade, 1.0);
            g.moveTo(cx - 10 * s, cy - 10 * s);
            g.lineTo(cx - 58 * s, cy + 20 * s);
            g.lineTo(cx - 90 * s, cy + 24 * s);
            g.curveTo(cx - 96 * s, cy + 30 * s, cx - 82 * s, cy + 32 * s);
            g.lineTo(cx - 46 * s, cy + 30 * s);
            g.lineTo(cx + 2 * s, cy - 2 * s);
            g.endFill();

            g.beginFill(skin, 1.0);
            g.moveTo(cx + 12 * s, cy - 8 * s);
            g.lineTo(cx - 34 * s, cy + 24 * s);
            g.lineTo(cx - 66 * s, cy + 28 * s);
            g.curveTo(cx - 74 * s, cy + 36 * s, cx - 58 * s, cy + 38 * s);
            g.lineTo(cx - 22 * s, cy + 34 * s);
            g.lineTo(cx + 24 * s, cy + 2 * s);
            g.endFill();
        } else if (pose == "squashed") {
            g.beginFill(skin, 1.0);
            g.drawRoundRect(cx - 90 * s, cy + 20 * s, 76 * s, 13 * s, 10 * s, 10 * s);
            g.endFill();
        }

        // 5. Head
        var hx:Float = cx - 64 * s;
        var hy:Float = cy - 14 * s;
        if (pose == "propped") {
            hx = cx - 34 * s + Math.sin(headTiltRad) * 14 * s;
            hy = cy - 46 * s - liftNeck;
        } else if (pose == "squashed") {
            hx = cx - 72 * s;
            hy = cy - 6 * s;
        }
        drawDadHead(g, hx, hy, s, facingRight, headTiltRad, eyeMode, pupilX, pupilY, mouthMode, mouthOpen, hasPoop);

        // 6. Folded front arm/hand resting beneath chin when sleeping
        if (pose == "sleep") {
            g.lineStyle(1.9 * s, ink, 1.0);
            g.beginFill(skin, 1.0);
            g.moveTo(cx - 4 * s, cy + 4 * s);
            g.curveTo(cx - 46 * s, cy + 16 * s, cx - 84 * s, cy + 18 * s);
            g.curveTo(cx - 102 * s, cy + 22 * s, cx - 94 * s, cy + 32 * s);
            g.curveTo(cx - 78 * s, cy + 36 * s, cx - 56 * s, cy + 30 * s);
            g.curveTo(cx - 20 * s, cy + 24 * s, cx + 8 * s, cy + 18 * s);
            g.endFill();
            g.beginFill(skin, 1.0);
            g.drawEllipse(cx - 104 * s, cy + 14 * s, 28 * s, 20 * s);
            g.endFill();
        }
        g.lineStyle();
    }

    public static function drawDadCloseup(
        g:Graphics,
        cx:Float,
        cy:Float,
        s:Float,
        eyeMode:String,
        pupilX:Float,
        pupilY:Float,
        mouthMode:String,
        hasPoop:Bool
    ):Void {
        g.lineStyle(2.5 * s, 0x1A110A, 1.0);
        g.beginFill(0xC68F5A, 1.0);
        g.moveTo(cx + 115 * s, cy + 8 * s);
        g.lineTo(cx + 420 * s, cy - 10 * s);
        g.lineTo(cx + 420 * s, cy + 150 * s);
        g.lineTo(cx + 95 * s, cy + 150 * s);
        g.endFill();

        drawDadHead(g, cx, cy, s * 2.38, false, 0.0, eyeMode, pupilX, pupilY, mouthMode, 0.0, hasPoop);
    }

    public static function drawDadTopDown(g:Graphics, cx:Float, cy:Float, s:Float = 1.0):Void {
        drawMatTopDown(g, cx, cy, 86 * s, 152 * s);
        var skin = 0xC68F5A;
        var ink = 0x1A110A;

        g.lineStyle(1.6 * s, ink, 1.0);
        g.beginFill(skin, 1.0);
        g.drawRoundRect(cx - 14 * s, cy + 18 * s, 11 * s, 44 * s, 6 * s, 6 * s);
        g.endFill();
        g.beginFill(skin, 1.0);
        g.drawRoundRect(cx + 3 * s, cy + 18 * s, 11 * s, 44 * s, 6 * s, 6 * s);
        g.endFill();
        g.beginFill(skin, 1.0);
        g.drawRoundRect(cx - 16 * s, cy - 26 * s, 32 * s, 46 * s, 14 * s, 14 * s);
        g.endFill();
        g.beginFill(0xC81818, 1.0);
        g.drawRoundRect(cx - 16 * s, cy + 2 * s, 32 * s, 20 * s, 6 * s, 6 * s);
        g.endFill();
        g.beginFill(skin, 1.0);
        g.drawEllipse(cx - 26 * s, cy - 34 * s, 22 * s, 10 * s);
        g.endFill();
        g.beginFill(skin, 1.0);
        g.drawEllipse(cx + 4 * s, cy - 34 * s, 22 * s, 10 * s);
        g.endFill();
        g.beginFill(skin, 1.0);
        g.drawEllipse(cx - 26 * s, cy - 64 * s, 52 * s, 38 * s);
        g.endFill();
        g.beginFill(0xFFFFFF, 1.0);
        g.drawCircle(cx - 8 * s, cy - 63 * s, 7 * s);
        g.endFill();
        g.beginFill(0xFFFFFF, 1.0);
        g.drawCircle(cx + 7 * s, cy - 63 * s, 7 * s);
        g.endFill();
        g.lineStyle();
    }

    // =========================================================================
    // 4. PIG HELICOPTER (臭皮) — Rotor, Top-Down, Side, Front Laugh
    // =========================================================================
    public static function drawRotor(g:Graphics, cx:Float, cy:Float, rx:Float, ry:Float, angle:Float, blades:Int = 10, thickness:Float = 8.0):Void {
        for (i in 0...blades) {
            var a = angle + (i / blades) * Math.PI * 2.0;
            var tx = cx + Math.cos(a) * rx;
            var ty = cy + Math.sin(a) * ry;
            var nx = -Math.sin(a);
            var ny = Math.cos(a);
            var w0 = thickness * 0.34;
            var w1 = thickness * 0.58;

            var alpha = (i % 2 == 0) ? 0.94 : 0.74;
            var col = (i % 2 == 0) ? 0x2D30A6 : 0x454AD4;
            g.lineStyle(1.0, 0x181A5C, alpha * 0.8);
            g.beginFill(col, alpha);
            g.moveTo(cx + nx * w0, cy + ny * w0);
            g.lineTo(tx + nx * w1, ty + ny * w1);
            g.lineTo(tx - nx * w1, ty - ny * w1);
            g.lineTo(cx - nx * w0, cy - ny * w0);
            g.lineTo(cx + nx * w0, cy + ny * w0);
            g.endFill();
        }
        g.lineStyle(1.4, 0x151852, 1.0);
        g.beginFill(0x2832A8, 1.0);
        g.drawCircle(cx, cy, Math.max(4.5, thickness * 0.88));
        g.endFill();
        g.lineStyle();
    }

    public static function drawPigTopDown(g:Graphics, cx:Float, cy:Float, s:Float, rotorAngle:Float, kickPhase:Float):Void {
        var pink = 0xF1B3BA;
        var ink = 0x1A1114;
        var kL = Math.sin(kickPhase) * 6 * s;
        var kR = -Math.sin(kickPhase) * 6 * s;

        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0x18181A, 1.0);
        g.drawRoundRect(cx - 48 * s, cy + 44 * s + kL, 26 * s, 54 * s, 10 * s, 10 * s);
        g.endFill();
        g.beginFill(0xD8D8DC, 1.0);
        g.drawRoundRect(cx - 44 * s, cy + 50 * s + kL, 18 * s, 42 * s, 6 * s, 6 * s);
        g.endFill();

        g.beginFill(0x18181A, 1.0);
        g.drawRoundRect(cx + 22 * s, cy + 44 * s + kR, 26 * s, 54 * s, 10 * s, 10 * s);
        g.endFill();
        g.beginFill(0xD8D8DC, 1.0);
        g.drawRoundRect(cx + 26 * s, cy + 50 * s + kR, 18 * s, 42 * s, 6 * s, 6 * s);
        g.endFill();

        g.beginFill(pink, 1.0);
        g.drawEllipse(cx - 64 * s, cy - 42 * s, 24 * s, 14 * s);
        g.endFill();
        g.beginFill(pink, 1.0);
        g.drawEllipse(cx + 40 * s, cy - 42 * s, 24 * s, 14 * s);
        g.endFill();

        g.beginFill(pink, 1.0);
        g.drawEllipse(cx - 32 * s, cy - 72 * s, 64 * s, 46 * s);
        g.endFill();

        g.beginFill(pink, 1.0);
        g.drawEllipse(cx - 56 * s, cy - 42 * s, 112 * s, 102 * s);
        g.endFill();

        g.lineStyle(2.0 * s, ink, 1.0);
        g.moveTo(cx, cy + 58 * s);
        g.curveTo(cx + 12 * s, cy + 68 * s, cx + 4 * s, cy + 74 * s);
        g.curveTo(cx - 6 * s, cy + 72 * s, cx + 2 * s, cy + 64 * s);

        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0x4652BA, 1.0);
        g.moveTo(cx - 55 * s, cy - 8 * s);
        g.curveTo(cx, cy - 30 * s, cx + 55 * s, cy - 8 * s);
        g.lineTo(cx + 56 * s, cy + 8 * s);
        g.curveTo(cx, cy - 12 * s, cx - 56 * s, cy + 8 * s);
        g.lineTo(cx - 55 * s, cy - 8 * s);
        g.endFill();

        drawRotor(g, cx, cy - 32 * s, 230 * s, 130 * s, rotorAngle, 12, 11.5 * s);
    }

    public static function drawPigSide(
        g:Graphics,
        cx:Float,
        cy:Float,
        s:Float,
        facingRight:Bool,
        rotorAngle:Float,
        kickPhase:Float = 0.0,
        poopProgress:Float = 0.0
    ):Void {
        var dir:Float = facingRight ? -1.0 : 1.0;
        inline function px(lx:Float):Float return cx + lx * dir * s;
        inline function py(ly:Float):Float return cy + ly * s;

        var pink = 0xF1B3BA;
        var pinkShade = 0xDC98A2;
        var ink = 0x1A1114;

        // Vertical rotor shaft
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0x2862BA, 1.0);
        g.moveTo(px(-6), py(-135));
        g.lineTo(px(6), py(-135));
        g.lineTo(px(6), py(-65));
        g.lineTo(px(-6), py(-65));
        g.lineTo(px(-6), py(-135));
        g.endFill();

        // Extruding / dropping golden poop
        if (poopProgress > 0.01 && poopProgress < 2.2) {
            if (poopProgress < 1.0) {
                var len = poopProgress * 98.0;
                g.lineStyle(2.0 * s, 0x6E3204, 1.0);
                g.beginFill(0xE88A14, 1.0);
                g.moveTo(px(74), py(32));
                g.curveTo(px(94), py(42 + len * 0.4), px(96), py(48 + len));
                g.curveTo(px(86), py(58 + len), px(78), py(48 + len * 0.92));
                g.curveTo(px(78), py(46 + len * 0.35), px(66), py(42));
                g.endFill();
                g.lineStyle();
                g.beginFill(0xF8CC48, 0.75);
                g.drawEllipse(px(84) - 4 * s, py(46 + len * 0.45) - len * 0.3 * s, 8 * s, len * 0.6 * s);
                g.endFill();
            } else {
                var dropY = (poopProgress - 1.0) * 260.0;
                drawFallingTurd(g, px(90), py(110 + dropY), s * 0.78, Math.sin(poopProgress * 12) * 0.4);
            }
        }

        // Kicking legs + boots
        var k1 = Math.sin(kickPhase) * 9.0;
        var k2 = -Math.sin(kickPhase) * 9.0;

        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.moveTo(px(68), py(-32));
        g.lineTo(px(122), py(-56 + k1));
        g.lineTo(px(128), py(-42 + k1));
        g.lineTo(px(76), py(-16));
        g.endFill();
        g.beginFill(0x161618, 1.0);
        g.moveTo(px(114), py(-64 + k1));
        g.lineTo(px(140), py(-76 + k1));
        g.lineTo(px(148), py(-58 + k1));
        g.lineTo(px(192), py(-50 + k1));
        g.lineTo(px(188), py(-32 + k1));
        g.lineTo(px(122), py(-44 + k1));
        g.lineTo(px(114), py(-64 + k1));
        g.endFill();
        g.lineStyle(1.5 * s, 0xEAEAEA, 1.0);
        g.moveTo(px(138), py(-60 + k1));
        g.lineTo(px(186), py(-46 + k1));

        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.moveTo(px(76), py(2));
        g.lineTo(px(134), py(-12 + k2));
        g.lineTo(px(140), py(4 + k2));
        g.lineTo(px(78), py(20));
        g.endFill();
        g.beginFill(0x161618, 1.0);
        g.moveTo(px(132), py(-22 + k2));
        g.lineTo(px(154), py(-34 + k2));
        g.lineTo(px(196), py(18 + k2));
        g.lineTo(px(178), py(32 + k2));
        g.lineTo(px(136), py(-2 + k2));
        g.lineTo(px(132), py(-22 + k2));
        g.endFill();
        g.lineStyle(1.5 * s, 0xEAEAEA, 1.0);
        g.moveTo(px(152), py(-20 + k2));
        g.lineTo(px(188), py(22 + k2));

        // Round pink body
        g.lineStyle(2.2 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.drawEllipse(cx - 94 * s, cy - 78 * s, 188 * s, 156 * s);
        g.endFill();

        g.lineStyle();
        g.beginFill(pinkShade, 0.35);
        g.drawEllipse(cx - 72 * s, cy + 30 * s, 144 * s, 44 * s);
        g.endFill();

        g.lineStyle(1.2 * s, ink, 0.8);
        for (b in 0...18) {
            var a = -1.1 + (b / 17.0) * 2.2;
            var bx = Math.cos(a) * 94.0;
            var by = Math.sin(a) * 78.0;
            g.moveTo(px(bx * 0.94), py(by * 0.94));
            g.lineTo(px(bx * 1.04), py(by * 1.04));
        }

        // Blue vertical harness strap
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(0x1D6AC4, 1.0);
        g.moveTo(px(-14), py(-78));
        g.curveTo(px(4), py(0), px(-12), py(78));
        g.lineTo(px(12), py(78));
        g.curveTo(px(28), py(0), px(10), py(-78));
        g.lineTo(px(-14), py(-78));
        g.endFill();

        // Cheek crease
        g.lineStyle(1.6 * s, ink, 0.85);
        g.moveTo(px(-28), py(-56));
        g.curveTo(px(-14), py(-12), px(-36), py(28));

        // Floppy ear
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.moveTo(px(-60), py(-48));
        g.curveTo(px(-86), py(-76), px(-96), py(-52));
        g.curveTo(px(-82), py(-40), px(-64), py(-36));
        g.endFill();

        // Eyes (SEPARATE beginFill/endFill -> zero XOR artifact!)
        var ex1 = px(-98);
        var ey1 = py(-20);
        var ex2 = px(-72);
        var ey2 = py(-22);
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawCircle(ex1, ey1, 14 * s);
        g.endFill();
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawCircle(ex2, ey2, 16 * s);
        g.endFill();

        g.lineStyle();
        g.beginFill(0x111111, 1.0);
        g.drawCircle(ex1 - dir * 3 * s, ey1 + 2 * s, 4.2 * s);
        g.endFill();
        g.beginFill(0x111111, 1.0);
        g.drawCircle(ex2 - dir * 3 * s, ey2 + 2 * s, 4.6 * s);
        g.endFill();

        // Pig snout
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0xF6C0C6, 1.0);
        g.drawEllipse(px(-96) - 20 * s, py(4) - 16 * s, 40 * s, 32 * s);
        g.endFill();
        g.lineStyle();
        g.beginFill(0x181012, 1.0);
        g.drawEllipse(px(-103) - 3.5 * s, py(4) - 6 * s, 7 * s, 12 * s);
        g.endFill();
        g.beginFill(0x181012, 1.0);
        g.drawEllipse(px(-89) - 3.5 * s, py(4) - 6 * s, 7 * s, 12 * s);
        g.endFill();

        g.lineStyle(2.0 * s, ink, 1.0);
        g.moveTo(px(-92), py(28));
        g.curveTo(px(-72), py(42), px(-52), py(24));

        drawRotor(g, px(0), py(-134), 175 * s, 28 * s, rotorAngle, 10, 9.0 * s);
        g.lineStyle();
    }

    public static function drawPigFrontLaugh(g:Graphics, cx:Float, cy:Float, s:Float, rotorAngle:Float, laughPhase:Float):Void {
        var pink = 0xF1B3BA;
        var ink = 0x1A1114;
        var bounceY = Math.sin(laughPhase * 18.0) * 6.0 * s;
        var y = cy + bounceY;

        g.lineStyle(2.4 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.moveTo(cx - 125 * s, y + 60 * s);
        g.curveTo(cx - 215 * s, y + 86 * s, cx - 305 * s, y + 185 * s);
        g.lineTo(cx - 262 * s, y + 208 * s);
        g.curveTo(cx - 188 * s, y + 125 * s, cx - 108 * s, y + 115 * s);
        g.endFill();

        g.beginFill(pink, 1.0);
        g.moveTo(cx + 125 * s, y + 60 * s);
        g.curveTo(cx + 215 * s, y + 86 * s, cx + 305 * s, y + 185 * s);
        g.lineTo(cx + 262 * s, y + 208 * s);
        g.curveTo(cx + 188 * s, y + 125 * s, cx + 108 * s, y + 115 * s);
        g.endFill();

        // Huge round pink pig face
        g.lineStyle(2.6 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.drawEllipse(cx - 182 * s, y - 168 * s, 364 * s, 336 * s);
        g.endFill();

        // Floppy pig ears
        g.lineStyle(2.2 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.moveTo(cx - 130 * s, y - 110 * s);
        g.curveTo(cx - 98 * s, y - 136 * s, cx - 74 * s, y - 92 * s);
        g.curveTo(cx - 72 * s, y - 54 * s, cx - 108 * s, y - 58 * s);
        g.curveTo(cx - 135 * s, y - 68 * s, cx - 130 * s, y - 110 * s);
        g.endFill();

        g.beginFill(pink, 1.0);
        g.moveTo(cx + 130 * s, y - 110 * s);
        g.curveTo(cx + 98 * s, y - 136 * s, cx + 74 * s, y - 92 * s);
        g.curveTo(cx + 72 * s, y - 54 * s, cx + 108 * s, y - 58 * s);
        g.curveTo(cx + 135 * s, y - 68 * s, cx + 130 * s, y - 110 * s);
        g.endFill();

        // Laughing closed eyes (SEPARATE fills!)
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawEllipse(cx - 56 * s, y - 74 * s, 50 * s, 44 * s);
        g.endFill();
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawEllipse(cx + 6 * s, y - 74 * s, 50 * s, 44 * s);
        g.endFill();

        g.lineStyle(2.6 * s, ink, 1.0);
        g.moveTo(cx - 48 * s, y - 50 * s);
        g.curveTo(cx - 31 * s, y - 70 * s, cx - 14 * s, y - 50 * s);
        g.moveTo(cx + 14 * s, y - 50 * s);
        g.curveTo(cx + 31 * s, y - 70 * s, cx + 48 * s, y - 50 * s);

        // Big snout
        g.lineStyle(2.2 * s, ink, 1.0);
        g.beginFill(0xF6C0C6, 1.0);
        g.drawEllipse(cx - 54 * s, y - 34 * s, 108 * s, 70 * s);
        g.endFill();
        g.lineStyle();
        g.beginFill(0x160D10, 1.0);
        g.drawEllipse(cx - 28 * s, y - 14 * s, 16 * s, 26 * s);
        g.endFill();
        g.beginFill(0x160D10, 1.0);
        g.drawEllipse(cx + 12 * s, y - 14 * s, 16 * s, 26 * s);
        g.endFill();

        // Giant laughing open mouth
        var jawOpen = 114.0 + Math.sin(laughPhase * 22.0) * 14.0;
        g.lineStyle(2.6 * s, ink, 1.0);
        g.beginFill(0x14080A, 1.0);
        g.moveTo(cx - 138 * s, y + 36 * s);
        g.curveTo(cx, y + 72 * s, cx + 138 * s, y + 36 * s);
        g.curveTo(cx + 146 * s, y + 36 * s + jawOpen * s, cx, y + 48 * s + jawOpen * s);
        g.curveTo(cx - 146 * s, y + 36 * s + jawOpen * s, cx - 138 * s, y + 36 * s);
        g.endFill();

        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.moveTo(cx - 134 * s, y + 38 * s);
        g.curveTo(cx, y + 72 * s, cx + 134 * s, y + 38 * s);
        g.lineTo(cx + 126 * s, y + 68 * s);
        g.curveTo(cx, y + 104 * s, cx - 126 * s, y + 68 * s);
        g.lineTo(cx - 134 * s, y + 38 * s);
        g.endFill();
        for (td in -3...4) {
            var tx = cx + td * 35 * s;
            var arch = (1.0 - (td * td) / 14.0) * 18.0 * s;
            g.moveTo(tx, y + 38 * s + arch);
            g.lineTo(tx, y + 68 * s + arch);
        }

        g.lineStyle(1.6 * s, 0x8A0A0A, 1.0);
        g.beginFill(0xEB1818, 1.0);
        g.drawEllipse(cx - 74 * s, y + (jawOpen + 12) * s, 148 * s, 34 * s);
        g.endFill();

        // Thick bold spinning purple-blue rotor across forehead!
        drawRotor(g, cx, y - 162 * s, 410 * s, 155 * s, rotorAngle, 8, 25.0 * s);
        g.lineStyle();
    }

    // =========================================================================
    // 5. WANDOU (豌豆) — Iconic horizontal bean-shaped pink head + backwards cap!
    // =========================================================================
    public static function drawWandou(g:Graphics, cx:Float, cy:Float, s:Float, mouthOpen:Float, blink:Bool = false):Void {
        var pink = 0xF7BAC6;
        var pinkShade = 0xE29CAA;
        var ink = 0x1A1114;

        // Shirt / Red vest shoulders (partially behind foreground bushes)
        g.lineStyle(2.2 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawRoundRect(cx - 56 * s, cy + 56 * s, 96 * s, 115 * s, 32 * s, 32 * s);
        g.endFill();
        g.beginFill(0xE02222, 1.0);
        g.moveTo(cx - 58 * s, cy + 58 * s);
        g.curveTo(cx - 10 * s, cy + 48 * s, cx + 38 * s, cy + 60 * s);
        g.lineTo(cx + 42 * s, cy + 165 * s);
        g.lineTo(cx + 16 * s, cy + 165 * s);
        g.curveTo(cx + 12 * s, cy + 84 * s, cx - 8 * s, cy + 78 * s);
        g.curveTo(cx - 28 * s, cy + 84 * s, cx - 32 * s, cy + 165 * s);
        g.lineTo(cx - 60 * s, cy + 165 * s);
        g.endFill();

        // Backwards Red Baseball Cap with Yellow Visor pointing LEFT (snug on top of head!)
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(0xF5D92E, 1.0);
        g.moveTo(cx - 40 * s, cy - 66 * s);
        g.curveTo(cx - 98 * s, cy - 68 * s, cx - 114 * s, cy - 82 * s);
        g.curveTo(cx - 94 * s, cy - 50 * s, cx - 38 * s, cy - 50 * s);
        g.endFill();
        g.beginFill(0xE62222, 1.0);
        g.moveTo(cx - 48 * s, cy - 58 * s);
        g.curveTo(cx - 40 * s, cy - 96 * s, cx - 2 * s, cy - 94 * s);
        g.curveTo(cx + 36 * s, cy - 90 * s, cx + 40 * s, cy - 56 * s);
        g.curveTo(cx - 4 * s, cy - 48 * s, cx - 48 * s, cy - 58 * s);
        g.endFill();
        g.beginFill(0xF5D92E, 1.0);
        g.drawCircle(cx - 4 * s, cy - 94 * s, 4.5 * s);
        g.endFill();

        // Iconic smooth wide horizontal oval pink head matching original Wandou!
        g.lineStyle(2.2 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.drawEllipse(cx - 108 * s, cy - 64 * s, 218 * s, 130 * s);
        g.endFill();

        g.lineStyle();
        g.beginFill(pinkShade, 0.26);
        g.drawEllipse(cx - 64 * s, cy + 28 * s, 146 * s, 30 * s);
        g.endFill();

        // Big cute cartoon ear on left side of head
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(pink, 1.0);
        g.moveTo(cx - 66 * s, cy - 22 * s);
        g.curveTo(cx - 96 * s, cy - 28 * s, cx - 94 * s, cy + 2 * s);
        g.curveTo(cx - 92 * s, cy + 28 * s, cx - 60 * s, cy + 18 * s);
        g.endFill();
        g.moveTo(cx - 72 * s, cy - 10 * s);
        g.curveTo(cx - 84 * s, cy - 12 * s, cx - 82 * s, cy + 2 * s);
        g.curveTo(cx - 80 * s, cy + 12 * s, cx - 70 * s, cy + 8 * s);

        // Two large overlapping round white eyes perched on upper-right brow (SEPARATE fills!)
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawEllipse(cx + 22 * s, cy - 66 * s, 40 * s, 42 * s);
        g.endFill();
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawEllipse(cx + 58 * s, cy - 62 * s, 38 * s, 38 * s);
        g.endFill();

        if (blink) {
            g.lineStyle(2.4 * s, ink, 1.0);
            g.moveTo(cx + 28 * s, cy - 44 * s); g.lineTo(cx + 58 * s, cy - 44 * s);
            g.moveTo(cx + 68 * s, cy - 42 * s); g.lineTo(cx + 96 * s, cy - 42 * s);
        } else {
            g.lineStyle();
            g.beginFill(0x111111, 1.0);
            g.drawCircle(cx + 48 * s, cy - 44 * s, 6.2 * s);
            g.endFill();
            g.beginFill(0x111111, 1.0);
            g.drawCircle(cx + 86 * s, cy - 42 * s, 6.0 * s);
            g.endFill();
            g.beginFill(0xFFFFFF, 0.9);
            g.drawCircle(cx + 46 * s, cy - 46 * s, 1.9 * s);
            g.endFill();
            g.beginFill(0xFFFFFF, 0.9);
            g.drawCircle(cx + 84 * s, cy - 44 * s, 1.8 * s);
            g.endFill();
        }

        // Cheerful Wandou smile / lip-synced mouth
        if (mouthOpen > 0.28) {
            var mh = 10.0 + mouthOpen * 22.0;
            g.lineStyle(2.0 * s, ink, 1.0);
            g.beginFill(0x9E1E2C, 1.0);
            g.moveTo(cx + 20 * s, cy + 10 * s);
            g.curveTo(cx + 68 * s, cy + 14 * s, cx + 108 * s, cy + 4 * s);
            g.curveTo(cx + 96 * s, cy + (14 + mh) * s, cx + 60 * s, cy + (16 + mh) * s);
            g.curveTo(cx + 28 * s, cy + (16 + mh * 0.8) * s, cx + 20 * s, cy + 10 * s);
            g.endFill();
            g.lineStyle();
            g.beginFill(0xEE4A58, 1.0);
            g.drawEllipse(cx + 42 * s, cy + (6 + mh * 0.6) * s, 38 * s, 11 * s);
            g.endFill();
            g.lineStyle(1.4 * s, ink, 1.0);
            g.beginFill(0xFFFFFF, 1.0);
            g.moveTo(cx + 24 * s, cy + 11 * s);
            g.curveTo(cx + 66 * s, cy + 14 * s, cx + 104 * s, cy + 6 * s);
            g.lineTo(cx + 100 * s, cy + 16 * s);
            g.curveTo(cx + 64 * s, cy + 23 * s, cx + 28 * s, cy + 20 * s);
            g.endFill();
        } else {
            g.lineStyle(2.2 * s, ink, 1.0);
            g.moveTo(cx + 16 * s, cy + 10 * s);
            g.curveTo(cx + 68 * s, cy + 36 * s, cx + 112 * s, cy + 6 * s);
            g.moveTo(cx + 12 * s, cy + 4 * s);
            g.curveTo(cx + 16 * s, cy + 10 * s, cx + 14 * s, cy + 16 * s);
        }
        g.lineStyle();
    }

    // =========================================================================
    // 6. BLUE ELEPHANT (小象) — Chubby proportions, clean feet at y + 150*s!
    // =========================================================================
    public static function drawElephant(
        g:Graphics,
        cx:Float,
        cy:Float,
        s:Float,
        walkPhase:Float = 0.0,
        talkOpen:Float = 0.0,
        standingStill:Bool = false
    ):Void {
        var blue = 0x8EC3EF;
        var blueDark = 0x67A0D4;
        var belly = 0xEAE8EE;
        var ink = 0x161B24;

        var stride = standingStill ? 0.0 : Math.sin(walkPhase);
        var bob = standingStill ? 0.0 : Math.abs(Math.cos(walkPhase)) * -9.0 * s;
        var y = cy + bob;

        // 1. Far right leg (bottom sole sits at y + 150 * s when standingStill!)
        var rLegX = cx + 22 * s - stride * 24 * s;
        var rLift = standingStill ? 0.0 : Math.max(0.0, -stride) * -18 * s;
        var rSoleY = y + 150 * s + rLift;
        g.lineStyle(2.1 * s, ink, 1.0);
        g.beginFill(blueDark, 1.0);
        g.moveTo(cx + 16 * s, y + 66 * s);
        g.curveTo(rLegX + 28 * s, y + 108 * s, rLegX + 24 * s, rSoleY - 14 * s);
        g.lineTo(rLegX + 38 * s, rSoleY - 8 * s);
        g.curveTo(rLegX + 38 * s, rSoleY, rLegX + 20 * s, rSoleY);
        g.lineTo(rLegX - 18 * s, rSoleY);
        g.curveTo(rLegX - 20 * s, y + 114 * s, cx - 10 * s, y + 72 * s);
        g.endFill();

        // 2. Far right stubby arm
        g.beginFill(blueDark, 1.0);
        g.drawEllipse(cx + 42 * s, y - 14 * s - stride * 8 * s, 44 * s, 22 * s);
        g.endFill();

        // 3. Chubby round blue body
        g.lineStyle(2.2 * s, ink, 1.0);
        g.beginFill(blue, 1.0);
        g.drawEllipse(cx - 78 * s, y - 52 * s, 160 * s, 162 * s);
        g.endFill();

        // Big off-white oval belly patch
        g.lineStyle(1.8 * s, ink, 0.9);
        g.beginFill(belly, 1.0);
        g.drawEllipse(cx - 24 * s, y - 26 * s, 106 * s, 126 * s);
        g.endFill();

        // Cute circular belly button with 'Y' swirl
        var bx = cx + 38 * s;
        var by = y + 58 * s;
        g.lineStyle(1.5 * s, ink, 0.9);
        g.beginFill(0xDCDCE4, 1.0);
        g.drawCircle(bx, by, 11.0 * s);
        g.endFill();
        g.moveTo(bx - 4 * s, by - 5 * s); g.lineTo(bx + 1 * s, by + 1 * s);
        g.moveTo(bx + 5 * s, by - 4 * s); g.lineTo(bx + 1 * s, by + 1 * s);
        g.lineTo(bx - 1 * s, by + 7 * s);

        // 4. Near left leg (bottom sole sits at y + 150 * s!)
        var lLegX = cx - 34 * s + stride * 28 * s;
        var lLift = standingStill ? 0.0 : Math.max(0.0, stride) * -18 * s;
        var lSoleY = y + 150 * s + lLift;
        g.lineStyle(2.2 * s, ink, 1.0);
        g.beginFill(blue, 1.0);
        g.moveTo(cx - 60 * s, y + 60 * s);
        g.curveTo(lLegX - 24 * s, y + 110 * s, lLegX - 18 * s, lSoleY - 10 * s);
        g.lineTo(lLegX - 18 * s, lSoleY);
        g.lineTo(lLegX + 30 * s, lSoleY);
        g.curveTo(lLegX + 34 * s, lSoleY - 10 * s, lLegX + 18 * s, lSoleY - 16 * s);
        g.curveTo(lLegX + 24 * s, y + 102 * s, cx - 12 * s, y + 72 * s);
        g.endFill();

        // Authentic comic sketch hatch ticks on near leg & hip
        g.lineStyle(1.2 * s, 0x2A4868, 0.78);
        for (h in 0...6) {
            g.moveTo(lLegX - 11 * s, lSoleY - (56 - h * 8) * s);
            g.lineTo(lLegX - 2 * s, lSoleY - (53 - h * 8) * s);
        }

        // 5. Near left stubby blue arm swinging cheerfully
        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(blue, 1.0);
        var armSwing = stride * 14 * s;
        g.moveTo(cx - 56 * s, y - 24 * s);
        g.curveTo(cx - 76 * s, y + 18 * s, cx - 38 * s + armSwing, y + 38 * s);
        g.curveTo(cx - 10 * s + armSwing, y + 42 * s, cx - 8 * s + armSwing, y + 24 * s);
        g.curveTo(cx - 26 * s, y + 12 * s, cx - 28 * s, y - 16 * s);
        g.endFill();

        // 6. Elephant Head
        var hx = cx + 6 * s;
        var hy = y - 86 * s;

        g.lineStyle(2.0 * s, ink, 1.0);
        g.beginFill(blueDark, 1.0);
        g.drawEllipse(hx + 24 * s, hy - 54 * s, 34 * s, 46 * s);
        g.endFill();

        g.beginFill(blue, 1.0);
        g.drawEllipse(hx - 50 * s, hy - 52 * s, 106 * s, 100 * s);
        g.endFill();

        // Big floppy left ear
        g.beginFill(blue, 1.0);
        g.moveTo(hx - 24 * s, hy - 36 * s);
        g.curveTo(hx - 78 * s, hy - 58 * s, hx - 78 * s, hy - 8 * s);
        g.curveTo(hx - 76 * s, hy + 32 * s, hx - 30 * s, hy + 24 * s);
        g.curveTo(hx - 18 * s, hy + 8 * s, hx - 24 * s, hy - 36 * s);
        g.endFill();
        g.lineStyle(1.4 * s, 0x304866, 0.8);
        g.moveTo(hx - 36 * s, hy - 22 * s);
        g.curveTo(hx - 60 * s, hy - 26 * s, hx - 58 * s, hy + 4 * s);

        // Two big round white cartoon eyes (SEPARATE fills -> zero XOR artifact!)
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawEllipse(hx + 8 * s, hy - 38 * s, 23 * s, 27 * s);
        g.endFill();
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.drawEllipse(hx + 29 * s, hy - 40 * s, 21 * s, 25 * s);
        g.endFill();

        g.lineStyle();
        g.beginFill(0x111111, 1.0);
        g.drawCircle(hx + 23 * s, hy - 24 * s, 4.4 * s);
        g.endFill();
        g.beginFill(0x111111, 1.0);
        g.drawCircle(hx + 42 * s, hy - 26 * s, 4.2 * s);
        g.endFill();

        g.lineStyle(2.4 * s, ink, 1.0);
        g.moveTo(hx + 8 * s, hy - 46 * s); g.curveTo(hx + 20 * s, hy - 54 * s, hx + 29 * s, hy - 46 * s);
        g.moveTo(hx + 31 * s, hy - 48 * s); g.curveTo(hx + 40 * s, hy - 56 * s, hx + 49 * s, hy - 47 * s);

        // Open smiling mouth
        var mh = 12.0 + talkOpen * 18.0;
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0x181018, 1.0);
        g.moveTo(hx + 18 * s, hy + 14 * s);
        g.curveTo(hx + 44 * s, hy + 14 * s, hx + 50 * s, hy + (14 + mh) * s);
        g.curveTo(hx + 30 * s, hy + (22 + mh) * s, hx + 18 * s, hy + 14 * s);
        g.endFill();

        // Curved white tusk
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0xFFFFFF, 1.0);
        g.moveTo(hx + 24 * s, hy + 4 * s);
        g.curveTo(hx + 40 * s, hy + 28 * s, hx + 56 * s, hy + 20 * s);
        g.curveTo(hx + 44 * s, hy + 14 * s, hx + 38 * s, hy + 2 * s);
        g.endFill();

        // Raised curved striped trunk
        var trunkBob = Math.sin(walkPhase * 1.5) * 6.0 * s;
        g.lineStyle(2.2 * s, ink, 1.0);
        g.beginFill(blue, 1.0);
        g.moveTo(hx + 36 * s, hy - 14 * s);
        g.curveTo(hx + 68 * s, hy - 12 * s, hx + 86 * s, hy + 14 * s + trunkBob);
        g.curveTo(hx + 104 * s, hy + 34 * s + trunkBob, hx + 114 * s, hy + 8 * s + trunkBob);
        g.lineTo(hx + 128 * s, hy + 18 * s + trunkBob);
        g.curveTo(hx + 110 * s, hy + 54 * s + trunkBob, hx + 76 * s, hy + 36 * s + trunkBob);
        g.curveTo(hx + 52 * s, hy + 16 * s, hx + 28 * s, hy + 14 * s);
        g.endFill();

        g.lineStyle(1.5 * s, 0x26384E, 0.9);
        for (wr in 0...5) {
            var u = (wr + 1) / 6.0;
            var wx = hx + (42 + u * 54) * s;
            var wy = hy + (-6 + u * 26) * s + trunkBob * u;
            g.moveTo(wx - 4 * s, wy - 7 * s);
            g.curveTo(wx + 2 * s, wy, wx - 4 * s, wy + 8 * s);
        }

        var tipX = hx + 122 * s;
        var tipY = hy + 13 * s + trunkBob;
        g.lineStyle(1.8 * s, ink, 1.0);
        g.beginFill(0x28303A, 1.0);
        DrawUtils.drawRotatedEllipse(g, tipX, tipY, 10 * s, 14 * s, 0.45, 16);
        g.endFill();
        g.lineStyle();
        g.beginFill(0xFFFFFF, 0.75);
        g.drawCircle(tipX - 2.5 * s, tipY - 3 * s, 2.2 * s);
        g.endFill();
        g.beginFill(0xFFFFFF, 0.75);
        g.drawCircle(tipX + 2.5 * s, tipY + 2 * s, 2.2 * s);
        g.endFill();
        g.lineStyle();
    }
}
