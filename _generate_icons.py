"""Generate Android launcher icons + native splash images from the
fingerprint logo PNG.

- legacy mipmap-*/ic_launcher.png (white square, artwork fills ~88%)
- adaptive icon foreground + monochrome (transparent, artwork inside the
  66dp safe zone of the 108dp canvas)
- drawable-*/launch_image.png (light) and drawable-night-*/launch_image.png
  (white lines for dark mode) for the native launch splash
- copies the master logo to scripture/img/fingerprint_logo.png
"""
import os

import numpy as np
from PIL import Image

SRC = r"C:\Users\gabys\AppData\Roaming\le-chat-desktop\code-attachments\f953aff4-600e-4185-b32f-0a8d41e953b3\87f5e6a8-60ce-4512-b87b-db6900b954dc\22b86656-a512-428b-bf5a-9e6850729e04-image.png"
RES = r"C:\Projects\Scripture\scripture\android\app\src\main\res"
IMG_DIR = r"C:\Projects\Scripture\scripture\img"

DENSITIES = {"mdpi": 1.0, "hdpi": 1.5, "xhdpi": 2.0, "xxhdpi": 3.0, "xxxhdpi": 4.0}

src = Image.open(SRC).convert("L")
a = np.asarray(src)
ys, xs = np.where(a < 128)
bbox = (int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1)
art = src.crop(bbox)
aw, ah = art.size
print(f"artwork bbox={bbox} size={aw}x{ah} aspect={aw / ah:.3f}")

# Black lines on transparency: alpha = 255 - luminance (keeps anti-aliasing).
rgba = Image.merge("RGBA", (
    Image.new("L", art.size, 0),
    Image.new("L", art.size, 0),
    Image.new("L", art.size, 0),
    art.point(lambda v: 255 - v),
))

# ------------------------------------------------------- 1) legacy launcher
for d, scale in DENSITIES.items():
    size = int(round(48 * scale))
    canvas = Image.new("RGB", (size, size), (255, 255, 255))
    s = 0.88 * size / max(aw, ah)
    nw, nh = max(1, round(aw * s)), max(1, round(ah * s))
    im = art.resize((nw, nh), Image.LANCZOS).convert("RGB")
    canvas.paste(im, ((size - nw) // 2, (size - nh) // 2))
    p = f"{RES}/mipmap-{d}/ic_launcher.png"
    canvas.save(p)
    print("wrote", p, canvas.size)

# --------------------------------------- 2) adaptive foreground + monochrome
for d, scale in DENSITIES.items():
    canvas_px = int(round(108 * scale))
    target_h = int(round(66 * scale))  # inside the 66dp safe zone
    s = target_h / ah
    nw, nh = max(1, round(aw * s)), target_h
    im = rgba.resize((nw, nh), Image.LANCZOS)
    canvas = Image.new("RGBA", (canvas_px, canvas_px), (0, 0, 0, 0))
    canvas.paste(im, ((canvas_px - nw) // 2, (canvas_px - nh) // 2), im)
    for name in ("ic_launcher_foreground", "ic_launcher_monochrome"):
        p = f"{RES}/mipmap-{d}/{name}.png"
        canvas.save(p)
        print("wrote", p, canvas.size)

# ---------------------------------------------------- 3) native splash image
for d, scale in DENSITIES.items():
    target_w = int(round(160 * scale))
    s = target_w / aw
    nw, nh = target_w, max(1, round(ah * s))
    light = rgba.resize((nw, nh), Image.LANCZOS)
    os.makedirs(f"{RES}/drawable-{d}", exist_ok=True)
    p = f"{RES}/drawable-{d}/launch_image.png"
    light.save(p)
    print("wrote", p, light.size)
    alpha = light.split()[3]
    white = Image.merge("RGBA", (
        Image.new("L", light.size, 255),
        Image.new("L", light.size, 255),
        Image.new("L", light.size, 255),
        alpha,
    ))
    os.makedirs(f"{RES}/drawable-night-{d}", exist_ok=True)
    p = f"{RES}/drawable-night-{d}/launch_image.png"
    white.save(p)
    print("wrote", p, white.size)

# ------------------------------------------------------------- master copy
master = Image.open(SRC).convert("RGB")
p = f"{IMG_DIR}/fingerprint_logo.png"
master.save(p)
print("wrote", p, master.size)
print("done")
