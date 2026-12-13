"""Optional: render the measured comparison from decode.csv using Pillow."""

from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
import csv, os

base = Path(__file__).resolve().parent
rows = list(csv.DictReader((base / "results/decode.csv").open(encoding="utf-8-sig")))
img = Image.new("RGB", (1780, 1080), "#f8fafc")
d = ImageDraw.Draw(img)
navy = "#142c46"
teal = "#047668"
blue = "#407bba"
muted = "#52677e"
orange = "#bd6125"


def text(x, y, s, size=26, color=navy, anchor="lm"):
    font = ImageFont.truetype(
        os.environ.get("PLOT_FONT", "/System/Library/Fonts/STHeiti Medium.ttc"), size
    )
    d.text((x, y), s, fill=color, font=font, anchor=anchor)


text(65, 62, "解码流水线的收益取决于对照组", 46)
text(
    65,
    127,
    "双 A800 80 GB · 总批量 128 · 连续贪心生成 24 步 · 每组 3 轮取中位数 · 单位：token/s",
    27,
    muted,
)
keys = [
    ("DP2", "双卡共置 DP2", navy),
    ("A1F1-bf16", "整批分离 A1F1", blue),
    ("A2F2-bf16-serial", "双微批串行", orange),
    ("A2F2-bf16", "双微批流水", teal),
    ("A4F4-bf16", "四微批 A4F4", orange),
    ("A4F2-bf16", "合批后 A4F2", teal),
]
for j, (kind, L, model) in enumerate(
    [
        ("moe", 128, "Qwen3-30B-A3B"),
        ("moe", 2048, "Qwen3-30B-A3B"),
        ("dense", 128, "Qwen3-32B"),
        ("dense", 512, "Qwen3-32B"),
    ]
):
    sub = {
        r["name"]: float(r["tok_s"])
        for r in rows
        if r["kind"] == kind and int(r["L"]) == L
    }
    x = 55 + (j % 2) * 845
    y = 180 + (j // 2) * 405
    maxv = 5000 if j < 2 else 2600
    d.rounded_rectangle(
        (x, y, x + 824, y + 382), 16, "white", outline="#dce4eb", width=2
    )
    text(x + 26, y + 42, model, 31)
    text(x + 792, y + 42, f"起始长度 {L:,}", 24, muted, "rm")
    for i, (name, label, col) in enumerate(keys):
        yy = y + 102 + i * 47
        val = sub[name]
        w = 467 * val / maxv
        text(x + 25, yy, label, 23, muted)
        d.rectangle([x + 218, yy - 13, x + 685, yy + 13], fill="#edf1f6")
        d.rectangle([x + 218, yy - 13, x + 218 + w, yy + 13], fill=col)
        text(x + 790, yy, f"{val:,.0f}", 25, col, "rm")
text(
    65,
    1025,
    "A / F 后的数字分别是每层注意力和 FFN 的批次数。每行均为 BF16；上下两组采用不同横轴范围。",
    25,
    muted,
)
img.save(base / "results/throughput.png")
