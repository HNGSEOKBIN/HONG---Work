#!/usr/bin/env bash
# 영상에서 장면(슬라이드)이 바뀌는 순간을 PNG로 저장한다.
# 사용법: extract_frames.sh <영상파일> <출력폴더> [민감도 0~1, 기본 0.3]
set -euo pipefail
video="${1:?영상 파일}"; out="${2:?출력 폴더}"; th="${3:-0.3}"
command -v ffmpeg >/dev/null || { echo "ffmpeg가 필요합니다 (apt-get install -y ffmpeg)"; exit 1; }
mkdir -p "$out"
ffmpeg -hide_banner -loglevel error -i "$video" \
  -vf "select='eq(n,0)+gt(scene,$th)',showinfo" -vsync vfr "$out/slide_%03d.png"
echo "$(ls "$out"/slide_*.png | wc -l)장 저장: $out"
