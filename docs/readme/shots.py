import subprocess
import tempfile
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent / "shots"
WIDTH, FPS = 640, 12
FONT = ImageFont.truetype("/System/Library/Fonts/Menlo.ttc", 20)
PINK = (255, 77, 141)

CLIPS = [
    ("orbit", "proof/apps/orbit.mp4", 3, 6, "metal · 3d marble game"),
    ("stones", "proof/windows/stones-dx12-window.mp4", 4, 6, "directx 12 · game on windows"),
    ("hood", "proof/mac/hood-route.mp4", 1, 7, "scenekit · hood raider"),
    ("fps", "proof/mac/fps.mp4", 6, 5, "a shooter in 30 kb"),
    ("term", "proof/apps/term.mp4", 1, 8, "terminal on a real pty"),
    ("chat", "proof/apps/chat.mp4", 0, 8, "chat over tls"),
    ("studio", "proof/apps/studio.mp4", 1, 8, "image editor with layers"),
    ("firmware", "proof/firmware/console.mp4", 5, 9, "risc-v firmware in qemu"),
    ("piano", "proof/mac/piano.mp4", 1, 5, "piano with sound"),
    ("flythrough", "proof/gpu/dx12-flythrough.mp4", 0, 5, "directx 12 · scanned scene"),
    ("sparks", "proof/sparks/sparks.mp4", 2, 6, "16,384 sparks · only tables and rules"),
    ("agents", "proof/sparks/agents.mp4", 0, 7, "an agent changes it with instead"),
]


def label(img, text):
    d = ImageDraw.Draw(img, "RGBA")
    w = d.textlength(text, font=FONT)
    x, y, h = 14, img.height - 50, 36
    d.rounded_rectangle((x, y, x + w + 46, y + h), radius=18, fill=(10, 11, 16, 215))
    d.ellipse((x + 14, y + 13, x + 24, y + 23), fill=PINK)
    d.text((x + 34, y + 7), text, font=FONT, fill=(238, 240, 246))


def shot(name, src, start, length, caption):
    work = Path(tempfile.mkdtemp())
    subprocess.run(["ffmpeg", "-v", "error", "-ss", str(start), "-t", str(length), "-i", str(ROOT / src),
                    "-vf", f"fps={FPS},scale={WIDTH}:-2:flags=lanczos", str(work / "f%04d.png")], check=True)
    frames = sorted(work.glob("f*.png"))
    for f in frames:
        img = Image.open(f).convert("RGB")
        label(img, caption)
        img.save(f)
    args = ["img2webp", "-loop", "0", "-lossy", "-q", "62", "-m", "6", "-d", str(1000 // FPS)]
    subprocess.run(args + [str(f) for f in frames] + ["-o", str(OUT / f"{name}.webp")], check=True, capture_output=True)


if __name__ == "__main__":
    OUT.mkdir(exist_ok=True)
    for clip in CLIPS:
        if (ROOT / clip[1]).exists():
            shot(*clip)
            print(clip[0], (OUT / f"{clip[0]}.webp").stat().st_size)
