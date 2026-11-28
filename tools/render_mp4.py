#!/usr/bin/env python3
"""
Parallel deterministic Ruffle-to-MP4 renderer:
Captures all 3385 frames of the compiled Flash .swf inside Ruffle (Canvas) at 30fps
and optionally muxes audio.mp3 into a crisp MP4 preview.

Requirements:
  npm install @ruffle-rs/ruffle
  pip install playwright && playwright install chromium
  ffmpeg on PATH
"""
import argparse
import base64
import http.server
import os
import shutil
import subprocess
import tempfile
import threading
import time
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parent.parent
FPS = 30
DURATION = 112.833
TOTAL_FRAMES = int(round(DURATION * FPS))


def make_handler(directory):
    class QuietHandler(http.server.SimpleHTTPRequestHandler):
        def __init__(self, *args, **kwargs):
            super().__init__(*args, directory=directory, **kwargs)
        def log_message(self, *args):
            pass
    return QuietHandler


def render_chunk(args):
    idx, f_start, f_end, seg_dir, port = args
    seg_path = os.path.join(seg_dir, f"seg_{idx}.mp4")
    ff = subprocess.Popen(
        [
            "ffmpeg", "-y",
            "-f", "image2pipe", "-vcodec", "mjpeg", "-framerate", str(FPS), "-i", "-",
            "-c:v", "libx264", "-preset", "fast", "-crf", "16", "-pix_fmt", "yuv420p",
            seg_path, "-loglevel", "error",
        ],
        stdin=subprocess.PIPE,
    )
    t0 = time.time()
    with sync_playwright() as p:
        browser = p.chromium.launch(headless=True, args=["--autoplay-policy=no-user-gesture-required"])
        page = browser.new_page(viewport={"width": 800, "height": 550})
        page.goto(f"http://127.0.0.1:{port}/index.html")
        for _ in range(80):
            if page.evaluate("() => typeof window.swfPlayer.seekTo === 'function'"):
                break
            time.sleep(0.1)
        time.sleep(0.25)

        count = f_end - f_start
        for i, f in enumerate(range(f_start, f_end)):
            sec = f / float(FPS)
            b64 = page.evaluate(f"() => window.captureFrame({sec:.4f})")
            if b64:
                ff.stdin.write(base64.b64decode(b64))
            else:
                ff.stdin.write(page.screenshot(type="jpeg", quality=93))
            if (i + 1) % 250 == 0 or i == count - 1:
                print(f"[Worker {idx}] {i+1}/{count} frames ({time.time()-t0:.1f}s)", flush=True)
        browser.close()

    ff.stdin.close()
    rc = ff.wait()
    if rc != 0:
        raise RuntimeError(f"Worker {idx} ffmpeg exited with {rc}")
    return seg_path


def main():
    parser = argparse.ArgumentParser(description="Render Flash SWF to 30fps MP4 via Ruffle")
    parser.add_argument("--swf", default=str(ROOT / "caicaibei.swf"), help="Path to compiled SWF")
    parser.add_argument("--audio", default=str(ROOT / "audio.mp3"), help="Optional audio.mp3 to mux")
    parser.add_argument("--out", default=str(ROOT / "caicaibei_preview.mp4"), help="Output MP4 path")
    parser.add_argument("--ruffle-dir", default=str(ROOT / "node_modules" / "@ruffle-rs" / "ruffle"), help="Directory containing ruffle.js and WASM files")
    parser.add_argument("--workers", type=int, default=4, help="Parallel Chromium workers")
    parser.add_argument("--port", type=int, default=18775, help="Local HTTP port")
    args = parser.parse_args()

    if not os.path.isfile(args.swf):
        raise FileNotFoundError(f"SWF not found: {args.swf}. Run ./build.sh first.")
    if not os.path.isdir(args.ruffle_dir):
        raise FileNotFoundError(f"Ruffle dir not found: {args.ruffle_dir}. Run `npm install @ruffle-rs/ruffle` first.")

    with tempfile.TemporaryDirectory(prefix="caicaibei_render_") as tmp:
        srv_dir = os.path.join(tmp, "srv")
        seg_dir = os.path.join(tmp, "segs")
        os.makedirs(srv_dir)
        os.makedirs(seg_dir)

        for fn in os.listdir(args.ruffle_dir):
            src = os.path.join(args.ruffle_dir, fn)
            if os.path.isfile(src):
                shutil.copy(src, os.path.join(srv_dir, fn))
        shutil.copy(args.swf, os.path.join(srv_dir, "movie.swf"))

        Path(os.path.join(srv_dir, "index.html")).write_text("""<!DOCTYPE html>
<html><body style="margin:0;padding:0;background:#27232A;overflow:hidden;">
<div id="container" style="width:800px;height:550px;"></div>
<script src="/ruffle.js"></script>
<script>
window.RufflePlayer = window.RufflePlayer || {};
window.RufflePlayer.config = {
  autoplay: "on", unmuteOverlay: "hidden", splashScreen: false,
  warnOnUnsupportedContent: false, showSwfDownload: false,
  contextMenu: "off", preferredRenderer: "canvas",
  allowScriptAccess: true, quality: "high"
};
window.addEventListener("DOMContentLoaded", () => {
  const player = window.RufflePlayer.newest().createPlayer();
  player.style.width = "800px"; player.style.height = "550px";
  document.getElementById("container").appendChild(player);
  window.swfPlayer = player;
  player.load({ url: "/movie.swf", parameters: "seek=0.0" });
});
window.captureFrame = async function(sec) {
  window.swfPlayer.seekTo(sec);
  await new Promise(r => setTimeout(r, 48));
  const canvas = window.swfPlayer.shadowRoot.querySelector("canvas");
  return canvas ? canvas.toDataURL("image/jpeg", 0.93).slice(23) : null;
};
</script></body></html>""", encoding="utf-8")

        srv = http.server.HTTPServer(("127.0.0.1", args.port), make_handler(srv_dir))
        threading.Thread(target=srv.serve_forever, daemon=True).start()

        chunk_sz = (TOTAL_FRAMES + args.workers - 1) // args.workers
        jobs = [
            (i, i * chunk_sz, min(TOTAL_FRAMES, (i + 1) * chunk_sz), seg_dir, args.port)
            for i in range(args.workers)
            if i * chunk_sz < TOTAL_FRAMES
        ]
        t0 = time.time()
        with ProcessPoolExecutor(max_workers=args.workers) as ex:
            segs = list(ex.map(render_chunk, jobs))

        concat_txt = os.path.join(seg_dir, "concat.txt")
        Path(concat_txt).write_text("\n".join(f"file '{s}'" for s in segs) + "\n", encoding="utf-8")

        cmd = ["ffmpeg", "-y", "-f", "concat", "-safe", "0", "-i", concat_txt]
        if args.audio and os.path.isfile(args.audio):
            cmd += ["-i", args.audio, "-map", "0:v:0", "-map", "1:a:0", "-c:v", "copy", "-c:a", "aac", "-b:a", "128k", "-shortest"]
        else:
            cmd += ["-c:v", "copy"]
        cmd += ["-movflags", "+faststart", args.out, "-loglevel", "error"]
        subprocess.run(cmd, check=True)
        srv.shutdown()
        print(f"Done in {time.time()-t0:.1f}s -> {args.out}")


if __name__ == "__main__":
    main()
