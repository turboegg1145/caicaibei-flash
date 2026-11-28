#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
OUT="${1:-caicaibei.swf}"

if [[ -f "audio.mp3" ]]; then
  echo "Building Flash SWF with embedded audio.mp3 -> $OUT"
  haxe -cp src -main Main -D no-traces \
    -swf "$OUT" -swf-version 11.4 -D swf-header=800:550:30:27232A
else
  echo "audio.mp3 not found in repo root; building silent SWF (-D no_audio) -> $OUT"
  echo "Tip: extract audio from the original video first to build with soundtrack:"
  echo "     ffmpeg -i original.mp4 -vn -c:a libmp3lame -b:a 128k -ar 44100 audio.mp3"
  haxe -cp src -main Main -D no-traces -D no_audio \
    -swf "$OUT" -swf-version 11.4 -D swf-header=800:550:30:27232A
fi

ls -lh "$OUT"
