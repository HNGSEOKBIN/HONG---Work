#!/usr/bin/env bash
# 사용법: make_week_dirs.sh <주차번호> [과목폴더]
# 예: make_week_dirs.sh 9
set -euo pipefail
week=$(printf "%02d" "${1:?주차 번호를 주세요}")
course="${2:-파이썬과인공지능기초}"
root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)/$course/${week}주차"
here="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/01_영상분석/frames" "$root/02_퀴즈" "$root/03_PDF"
[ -f "$root/01_영상분석/영상분석.md" ] || sed "s/{NN}/$week/g" "$here/templates/영상분석.md" > "$root/01_영상분석/영상분석.md"
[ -f "$root/02_퀴즈/퀴즈분석.md" ] || sed "s/{NN}/$week/g" "$here/templates/퀴즈분석.md" > "$root/02_퀴즈/퀴즈분석.md"
total="$(dirname "$root")/시험대비_총정리.md"
[ -f "$total" ] || printf "# 시험대비 총정리 — 파이썬과 인공지능 기초\n\n" > "$total"
echo "$root"
