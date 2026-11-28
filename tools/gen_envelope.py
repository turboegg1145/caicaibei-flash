#!/usr/bin/env python3
"""
Extract a 30Hz normalized RMS audio amplitude envelope from audio.mp3
and emit src/AudioEnvelope.hx for frame-accurate lip-sync and screen shake.
"""
import argparse
import math
import struct
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main():
    parser = argparse.ArgumentParser(description="Generate src/AudioEnvelope.hx from audio.mp3")
    parser.add_argument("--audio", default=str(ROOT / "audio.mp3"), help="Input audio file")
    parser.add_argument("--out", default=str(ROOT / "src" / "AudioEnvelope.hx"), help="Output Haxe file")
    args = parser.parse_args()

    raw = subprocess.check_output([
        "ffmpeg", "-i", args.audio, "-ac", "1", "-ar", "9000", "-f", "s16le", "-", "-loglevel", "error"
    ])
    samples = struct.unpack(f"<{len(raw) // 2}h", raw)

    # 30 fps -> 300 samples per frame at 9000 Hz
    vals = []
    for i in range(0, len(samples), 300):
        chunk = samples[i : i + 300]
        if not chunk:
            break
        rms = math.sqrt(sum(s * s for s in chunk) / len(chunk)) / 32768.0
        vals.append(min(100, int(round(rms * 400))))

    lines = [
        "package;",
        "class AudioEnvelope {",
        "    // 30Hz normalized audio amplitude (0..100) for frame-accurate lip-sync & effects",
        "    public static var DATA:Array<Int> = [",
    ]
    for j in range(0, len(vals), 40):
        suffix = "," if j + 40 < len(vals) else ""
        lines.append("        " + ",".join(str(v) for v in vals[j : j + 40]) + suffix)
    lines.extend([
        "    ];",
        "    public static function getLevel(t:Float):Float {",
        "        var idx:Int = Std.int(t * 30.0);",
        "        if (idx < 0 || idx >= DATA.length) return 0.0;",
        "        return DATA[idx] / 100.0;",
        "    }",
        "}",
    ])
    Path(args.out).write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Wrote {args.out} ({len(vals)} frames)")


if __name__ == "__main__":
    main()
