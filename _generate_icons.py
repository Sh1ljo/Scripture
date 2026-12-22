"""Generate the app icons and native splash images from the fingerprint logo,
in the app's own colours (see lib/theme/app_theme.dart).

- Android legacy mipmap-*/ic_launcher.png (paper square, accent lines, artwork fills ~88%)
- Android adaptive foreground + monochrome (transparent, artwork inside the
  66dp safe zone of the 108dp canvas); the background colour is
  ic_launcher_background in values/colors.xml
- Android drawable-*/launch_image.png and drawable-night-*/launch_image.png (dark
  accent by day, light accent at night) for the native launch splash before Android 12
- Android drawable-*/launch_icon.png and drawable-night-*/launch_icon.png for the
  Android 12+ system splash, which needs a square canvas: it stretches anything
  else to a square and shows only the middle circle
- iOS AppIcon.appiconset (paper, accent lines, artwork fills ~78%)

Run:  python _generate_icons.py
"""
import glob
import os

import numpy as np
from PIL import Image

APP = os.path.join(os.path.dirname(os.path.abspath(__file__)), "scripture")
SRC = f"{APP}/img/fingerprint_logo.png"
RES = f"{APP}/android/app/src/main/res"
IOS_ICONS = f"{APP}/ios/Runner/Assets.xcassets/AppIcon.appiconset"

PAPER = (0xF4, 0xEB, 0xDA)  # AppColors.light.bg
ACCENT = (0x8A, 0x3B, 0x2E)  # AppColors.light.accent
NIGHT_ACCENT = (0xD0, 0x8A, 0x6E)  # AppColors.dark.accent

# The print is drawn wider than the master, so it fills a square icon instead of
# leaving empty sides. Keep in step with FingerprintLoader._widen.
WIDEN = 1.3
# Height of the mark on the splash, in dp; bootstrap's Flutter splash matches it.
SPLASH_DP = 188

DENSITIES = {"mdpi": 1.0, "hdpi": 1.5, "xhdpi": 2.0, "xxhdpi": 3.0, "xxxhdpi": 4.0}

src = Image.open(SRC).convert("L")
ys, xs = np.where(np.asarray(src) < 128)
bbox = (int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1)
# Line coverage. The ends of the range are clipped, so faint specks in the white
# of the master do not show up on the coloured backgrounds.
mask = src.crop(bbox).point(lambda v: max(0, min(255, round((240 - v) * 255 / 225))))
mask = mask.resize((round(mask.width * WIDEN), mask.height), Image.LANCZOS)
aw, ah = mask.size
print(f"artwork bbox={bbox} size={aw}x{ah} aspect={aw / ah:.3f}")


def lines(height, color):
    """The artwork in [color] on transparency, [height] pixels tall."""
    alpha = mask.resize((max(1, round(aw * height / ah)), height), Image.LANCZOS)
    im = Image.new("RGBA", alpha.size, color + (0,))
    im.putalpha(alpha)
    return im


def centered(canvas, im):
    pos = ((canvas.width - im.width) // 2, (canvas.height - im.height) // 2)
    canvas.paste(im, pos, im)
    return canvas


def save(im, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    im.save(path)
    print("wrote", os.path.relpath(path, APP), im.size)


for d, scale in DENSITIES.items():
    size = round(48 * scale)
    save(centered(Image.new("RGB", (size, size), PAPER), lines(round(0.88 * size), ACCENT)),
         f"{RES}/mipmap-{d}/ic_launcher.png")

    size = round(108 * scale)
    icon = centered(Image.new("RGBA", (size, size), ACCENT + (0,)), lines(round(62 * scale), ACCENT))
    for name in ("ic_launcher_foreground", "ic_launcher_monochrome"):
        save(icon, f"{RES}/mipmap-{d}/{name}.png")

    height = round(SPLASH_DP * scale)
    size = round(288 * scale)
    for folder, color in (("drawable", ACCENT), ("drawable-night", NIGHT_ACCENT)):
        mark = lines(height, color)
        save(mark, f"{RES}/{folder}-{d}/launch_image.png")
        square = Image.new("RGBA", (size, size), color + (0,))
        save(centered(square, mark), f"{RES}/{folder}-{d}/launch_icon.png")

# The existing files define which sizes Xcode expects.
for path in sorted(glob.glob(f"{IOS_ICONS}/*.png")):
    with Image.open(path) as old:
        size = old.width
    save(centered(Image.new("RGB", (size, size), PAPER), lines(round(0.78 * size), ACCENT)), path)
