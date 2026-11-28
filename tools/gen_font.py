#!/usr/bin/env python3
"""
Extract exact TrueType quadratic Bezier outlines for all Chinese & ASCII
characters used in the Flash recreation, and emit pure Haxe src/VectorFont.hx
using flash.display.Graphics.moveTo / lineTo / curveTo (zero runtime font dependency).
"""
import argparse
import os
from pathlib import Path
from fontTools.ttLib import TTCollection, TTFont
from fontTools.pens.recordingPen import RecordingPen
from fontTools.pens.basePen import decomposeQuadraticSegment

ROOT = Path(__file__).resolve().parent.parent
DEFAULT_FONT = "/usr/share/fonts/truetype/wqy/wqy-zenhei.ttc"
DEFAULT_OUT = ROOT / "src" / "VectorFont.hx"

ALL_TEXT = """
豌豆笑传之踩踩背
作者：栗瑞明 QQ：308086470
动画制作：栗瑞明
河北怀来职教中心
2011年4月20日作
怎么有股臭味啊？
臭皮？
哼！我就知道是他放的臭屁！
豌豆！过来给老爸我踩踩背！
我现在有事呢，我给你介绍个新朋友，让他给你踩踩背吧。
老爷爷！我给你踩背来啦！
啊！！！！
动画配音：奚文欣
欢迎登录我的空间
敬请欣赏更多精采动画
重播点击开始播放
ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789:!?.,- ()
"""


def extract_glyph(cmap, glyph_set, hmtx, ch):
    code = ord(ch)
    if code not in cmap:
        return (512, [])
    gname = cmap[code]
    adv, _ = hmtx[gname]
    pen = RecordingPen()
    glyph_set[gname].draw(pen)

    cmds = []
    cur = (0, 0)
    start = (0, 0)
    for op, pts in pen.value:
        if op == "moveTo":
            p = (int(round(pts[0][0])), int(round(pts[0][1])))
            cmds.extend([0, p[0], p[1]])
            cur = p
            start = p
        elif op == "lineTo":
            p = (int(round(pts[0][0])), int(round(pts[0][1])))
            cmds.extend([1, p[0], p[1]])
            cur = p
        elif op == "qCurveTo":
            if pts[-1] is None:
                off = pts[:-1]
                p0 = ((off[-1][0] + off[0][0]) / 2.0, (off[-1][1] + off[0][1]) / 2.0)
                cmds.extend([0, int(round(p0[0])), int(round(p0[1]))])
                for c, a in decomposeQuadraticSegment(off + (p0,)):
                    cmds.extend([2, int(round(c[0])), int(round(c[1])), int(round(a[0])), int(round(a[1]))])
                cur = (int(round(p0[0])), int(round(p0[1])))
                start = cur
            else:
                for c, a in decomposeQuadraticSegment(pts):
                    cmds.extend([2, int(round(c[0])), int(round(c[1])), int(round(a[0])), int(round(a[1]))])
                cur = (int(round(pts[-1][0])), int(round(pts[-1][1])))
        elif op == "closePath":
            if cur != start:
                cmds.extend([1, start[0], start[1]])
                cur = start
    return (int(adv), cmds)


def main():
    parser = argparse.ArgumentParser(description="Bake TrueType glyphs into Haxe VectorFont.hx")
    parser.add_argument("--font", default=DEFAULT_FONT, help="Path to TrueType .ttf/.ttc font with glyf table")
    parser.add_argument("--out", default=str(DEFAULT_OUT), help="Output Haxe file path")
    args = parser.parse_args()

    font = TTCollection(args.font).fonts[0] if args.font.lower().endswith(".ttc") else TTFont(args.font)
    cmap = font.getBestCmap()
    glyph_set = font.getGlyphSet()
    hmtx = font["hmtx"]
    upm = float(font["head"].unitsPerEm)

    chars = sorted(set(ch for ch in ALL_TEXT if ch not in ("\n", "\r")))
    os.makedirs(os.path.dirname(args.out), exist_ok=True)

    lines = [
        "package;",
        "import flash.display.Graphics;",
        "",
        "class VectorFont {",
        f"    public static inline var UPM:Float = {upm};",
        "    static var advMap:Map<Int, Int>;",
        "    static var cmdMap:Map<Int, Array<Int>>;",
        "    static var initialized:Bool = false;",
        "",
        "    public static function init():Void {",
        "        if (initialized) return;",
        "        initialized = true;",
        "        advMap = new Map<Int, Int>();",
        "        cmdMap = new Map<Int, Array<Int>>();",
    ]
    for ch in chars:
        code = ord(ch)
        adv, cmds = extract_glyph(cmap, glyph_set, hmtx, ch)
        lines.append(f"        advMap.set({code}, {adv});")
        lines.append(f"        cmdMap.set({code}, [{','.join(str(v) for v in cmds)}]);")

    lines.extend([
        "    }",
        "",
        "    public static function measureWidth(text:String, size:Float, letterSpacing:Float = 0.0):Float {",
        "        init();",
        "        var s:Float = size / UPM;",
        "        var w:Float = 0.0;",
        "        for (i in 0...text.length) {",
        "            var c:Int = text.charCodeAt(i);",
        "            var a:Null<Int> = advMap.get(c);",
        "            w += (a != null ? a : 512) * s;",
        "            if (i < text.length - 1) w += letterSpacing;",
        "        }",
        "        return w;",
        "    }",
        "",
        "    public static function drawText(g:Graphics, text:String, x:Float, y:Float, size:Float, color:Int, alpha:Float = 1.0, align:String = \"left\", letterSpacing:Float = 0.0, strokeWidth:Float = 0.0, strokeColor:Int = -1):Float {",
        "        init();",
        "        var totalW:Float = measureWidth(text, size, letterSpacing);",
        "        var ox:Float = x;",
        "        if (align == \"center\") ox = x - totalW * 0.5;",
        "        else if (align == \"right\") ox = x - totalW;",
        "        var s:Float = size / UPM;",
        "        var baseY:Float = y + size * 0.85;",
        "        if (strokeWidth > 0) {",
        "            g.lineStyle(strokeWidth, strokeColor >= 0 ? strokeColor : color, alpha);",
        "        } else {",
        "            g.lineStyle();",
        "        }",
        "        var curX:Float = ox;",
        "        for (i in 0...text.length) {",
        "            var c:Int = text.charCodeAt(i);",
        "            var cmds:Array<Int> = cmdMap.get(c);",
        "            if (cmds != null && cmds.length > 0) {",
        "                g.beginFill(color, alpha);",
        "                var idx:Int = 0;",
        "                var n:Int = cmds.length;",
        "                while (idx < n) {",
        "                    var op:Int = cmds[idx];",
        "                    if (op == 0) {",
        "                        g.moveTo(curX + cmds[idx + 1] * s, baseY - cmds[idx + 2] * s);",
        "                        idx += 3;",
        "                    } else if (op == 1) {",
        "                        g.lineTo(curX + cmds[idx + 1] * s, baseY - cmds[idx + 2] * s);",
        "                        idx += 3;",
        "                    } else if (op == 2) {",
        "                        g.curveTo(curX + cmds[idx + 1] * s, baseY - cmds[idx + 2] * s, curX + cmds[idx + 3] * s, baseY - cmds[idx + 4] * s);",
        "                        idx += 5;",
        "                    } else {",
        "                        break;",
        "                    }",
        "                }",
        "                g.endFill();",
        "            }",
        "            var a:Null<Int> = advMap.get(c);",
        "            curX += (a != null ? a : 512) * s + letterSpacing;",
        "        }",
        "        g.lineStyle();",
        "        return totalW;",
        "    }",
        "}",
    ])
    Path(args.out).write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Generated {args.out} with {len(chars)} glyphs")


if __name__ == "__main__":
    main()
