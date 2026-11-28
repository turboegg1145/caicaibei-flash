package;

import flash.display.Sprite;
import flash.filters.GlowFilter;

/**
 * Authentic top & bottom dark theater letterbox chrome matching the original
 * 2011 Flash animation (800x550 stage, viewport y=56..493).
 */
class FrameChrome extends Sprite {
    var logoChars:Array<Sprite>;
    var logoTexts:Array<String>;

    public function new() {
        super();
        graphics.beginFill(0x27232A, 1.0);
        graphics.drawRect(0, 0, 800, 56);
        graphics.drawRect(0, 493, 800, 57);
        graphics.endFill();

        graphics.lineStyle(1.5, 0x141218, 1.0);
        graphics.moveTo(0, 56);
        graphics.lineTo(800, 56);
        graphics.moveTo(0, 493);
        graphics.lineTo(800, 493);
        graphics.lineStyle();

        // Crisp bright yellow credits matching original top & bottom bars
        var yellow = 0xF3F196;
        VectorFont.drawText(graphics, "作者：栗瑞明", 360, 15, 24, yellow, 1.0, "left", 0.5, 0.5, yellow);
        VectorFont.drawText(graphics, "QQ：308086470", 576, 15, 24, yellow, 1.0, "left", 0.5, 0.5, yellow);

        VectorFont.drawText(graphics, "河北怀来职教中心", 16, 510, 23, yellow, 1.0, "left", 0.5, 0.4, yellow);
        VectorFont.drawText(graphics, "2011年4月20日作", 784, 510, 23, yellow, 1.0, "right", 0.5, 0.4, yellow);

        logoTexts = ["豌", "豆", "笑", "传"];
        logoChars = [];
        for (i in 0...4) {
            var sp = new Sprite();
            sp.x = 34 + i * 44;
            sp.y = 28;
            addChild(sp);
            logoChars.push(sp);
        }
        update(0.0);
    }

    public function update(t:Float):Void {
        var cycle = (t % 2.6) / 2.6;
        var angle = cycle * Math.PI * 2.0;

        var col:Int = 0xE6221C;
        var glowCol:Int = 0xFF3322;
        if (cycle < 0.25) {
            col = 0xEC281E; glowCol = 0xFF4433;
        } else if (cycle < 0.50) {
            col = 0xF43E26; glowCol = 0xFF6622;
        } else if (cycle < 0.72) {
            col = 0xB41A2C; glowCol = 0xDD1144;
        } else if (cycle < 0.88) {
            col = 0x5A26B0; glowCol = 0x3355FF;
        } else {
            col = 0xF6CE32; glowCol = 0xFF5500;
        }

        for (i in 0...4) {
            var sp = logoChars[i];
            var charAngle = angle + i * 0.14;
            var csx = Math.cos(charAngle);
            sp.scaleX = (csx >= 0 ? 1 : -1) * Math.max(0.10, Math.abs(csx));
            sp.graphics.clear();
            VectorFont.drawText(sp.graphics, logoTexts[i], 2, -20, 41, 0x240408, 0.85, "center", 0, 1.6, 0x240408);
            VectorFont.drawText(sp.graphics, logoTexts[i], 0, -22, 41, col, 1.0, "center", 0, 1.4, col);
            VectorFont.drawText(sp.graphics, logoTexts[i], -1, -23, 41, 0xFFCCCC, 0.24, "center");
            sp.filters = [new GlowFilter(glowCol, 0.62, 6, 6, 1.5, 1)];
        }
    }
}
