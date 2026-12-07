"""강의 영상/음성을 한국어로 받아쓰기한다.

사용법: python3 transcribe.py <영상또는음성> <출력.txt> [모델크기, 기본 small]
faster-whisper가 있으면 그것을, 없으면 openai-whisper를 쓴다.
설치: pip install faster-whisper   (ffmpeg 필요)
"""
import sys


def ts(sec: float) -> str:
    m, s = divmod(int(sec), 60)
    h, m = divmod(m, 60)
    return f"{h:02d}:{m:02d}:{s:02d}"


def main() -> None:
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    src, dst = sys.argv[1], sys.argv[2]
    size = sys.argv[3] if len(sys.argv) > 3 else "small"
    lines = []
    try:
        from faster_whisper import WhisperModel

        model = WhisperModel(size, device="auto", compute_type="int8")
        segments, _ = model.transcribe(src, language="ko", vad_filter=True)
        for seg in segments:
            lines.append(f"[{ts(seg.start)}] {seg.text.strip()}")
    except ImportError:
        try:
            import whisper
        except ImportError:
            sys.exit("faster-whisper 또는 openai-whisper를 설치하세요: pip install faster-whisper")
        result = whisper.load_model(size).transcribe(src, language="ko")
        for seg in result["segments"]:
            lines.append(f"[{ts(seg['start'])}] {seg['text'].strip()}")
    with open(dst, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    print(f"{len(lines)}개 구간 저장: {dst}")


if __name__ == "__main__":
    main()
