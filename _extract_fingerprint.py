"""Extract ridge centerlines from the fingerprint logo PNG into vector
polylines (JSON) so Flutter can animate the lines drawing themselves.

Outputs:
  scripture/assets/fingerprint_paths.json  - paths in image pixel coords
  preview PNGs next to this script for visual comparison with the original.
"""
import json
import math
import os

import numpy as np
from PIL import Image, ImageDraw
from scipy import ndimage
from skimage.measure import approximate_polygon
from skimage.morphology import skeletonize

SRC = r"C:\Users\gabys\AppData\Roaming\le-chat-desktop\code-attachments\f953aff4-600e-4185-b32f-0a8d41e953b3\87f5e6a8-60ce-4512-b87b-db6900b954dc\22b86656-a512-428b-bf5a-9e6850729e04-image.png"
OUT_JSON = r"C:\Projects\Scripture\scripture\assets\fingerprint_paths.json"
PREVIEW = r"C:\Projects\Scripture\_fingerprint_preview.png"

# ---------------------------------------------------------------- load + mask
img = Image.open(SRC).convert("L")
W, H = img.size
a = np.asarray(img)
mask = a < 128
print(f"image {W}x{H}, black px: {int(mask.sum())}")

skel = skeletonize(mask)
print(f"skeleton px: {int(skel.sum())}")

# ---------------------------------------------------------- stroke thickness
dist = ndimage.distance_transform_edt(mask)
thickness = dist[skel] * 2.0
stroke_w = float(np.median(thickness))
print(f"median stroke width: {stroke_w:.1f}px "
      f"(p10={np.percentile(thickness, 10):.1f}, p90={np.percentile(thickness, 90):.1f})")

# ------------------------------------------------------------- graph tracing
pts = set(map(tuple, np.argwhere(skel)))  # (y, x)


def neighbors(p):
    y, x = p
    out = []
    for dy in (-1, 0, 1):
        for dx in (-1, 0, 1):
            if dy == 0 and dx == 0:
                continue
            q = (y + dy, x + dx)
            if q in pts:
                out.append(q)
    return out


deg = {p: len(neighbors(p)) for p in pts}
nodes = {p for p in pts if deg[p] != 2}
print(f"nodes (endpoints/junctions): {len(nodes)} "
      f"(endpoints={sum(1 for p in nodes if deg[p] == 1)}, "
      f"junctions={sum(1 for p in nodes if deg[p] > 2)})")

visited = set()


def ekey(a, b):
    return (a, b) if a <= b else (b, a)


polylines = []


def walk(start, nxt):
    path = [start, nxt]
    visited.add(ekey(start, nxt))
    prev, cur = start, nxt
    while cur not in nodes:
        cand = [q for q in neighbors(cur) if q != prev and ekey(cur, q) not in visited]
        if not cand:
            break
        # prefer continuing straight-ish to avoid jumping across junctions
        nxt2 = cand[0]
        visited.add(ekey(cur, nxt2))
        path.append(nxt2)
        prev, cur = cur, nxt2
    return path


for n in sorted(nodes):
    for nb in neighbors(n):
        if ekey(n, nb) not in visited:
            polylines.append(walk(n, nb))

# pure loops (every pixel degree 2, no node) - pick any unvisited edge
for p in sorted(pts):
    if deg[p] != 2:
        continue
    for nb in neighbors(p):
        if ekey(p, nb) not in visited:
            polylines.append(walk(p, nb))

print(f"raw polylines: {len(polylines)}")

# ------------------------------------------------- prune, simplify, smooth
MIN_LEN = 6.0  # px; drop tiny skeleton spurs


def plen(path):
    return sum(math.hypot(path[i + 1][0] - path[i][0], path[i + 1][1] - path[i][1])
               for i in range(len(path) - 1))


def chaikin(points, iterations=2):
    pts_ = [(float(x), float(y)) for y, x in points]  # -> (x, y)
    for _ in range(iterations):
        if len(pts_) < 3:
            break
        new = [pts_[0]]
        for i in range(len(pts_) - 1):
            p, q = pts_[i], pts_[i + 1]
            new.append((0.75 * p[0] + 0.25 * q[0], 0.75 * p[1] + 0.25 * q[1]))
            new.append((0.25 * p[0] + 0.75 * q[0], 0.25 * p[1] + 0.75 * q[1]))
        new.append(pts_[-1])
        pts_ = new
    return pts_


def smooth_path(path, window=5, passes=2):
    """Sliding-average along the path; endpoints stay pinned."""
    arr = np.array([(x, y) for y, x in path], dtype=float)
    n = len(arr)
    if n < window:
        return path
    half = window // 2
    for _ in range(passes):
        out = arr.copy()
        for i in range(1, n - 1):
            lo = max(0, i - half)
            hi = min(n, i + half + 1)
            out[i] = arr[lo:hi].mean(axis=0)
        arr = out
    return [(y, x) for x, y in arr]


kept = []
dropped = 0
for path in polylines:
    if len(path) < 2:
        dropped += 1
        continue
    L = plen(path)
    if L < MIN_LEN:
        dropped += 1
        continue
    path = smooth_path(path)
    arr = np.array([(x, y) for y, x in path], dtype=float)
    simp = approximate_polygon(arr, tolerance=1.6)
    if len(simp) < 2:
        dropped += 1
        continue
    smooth = chaikin([(y, x) for x, y in simp], iterations=2)
    kept.append(smooth)

print(f"kept {len(kept)} polylines, dropped {dropped}")

# order: outermost first (distance of centroid from image centre, descending)
cx, cy = W / 2.0, H / 2.0


def centroid_dist(pl):
    xs = [p[0] for p in pl]
    ys = [p[1] for p in pl]
    return math.hypot(sum(xs) / len(xs) - cx, sum(ys) / len(ys) - cy)


kept.sort(key=centroid_dist, reverse=True)

total_pts = sum(len(p) for p in kept)
print(f"total points after smoothing: {total_pts}")

# ------------------------------------------------------------------- export
data = {
    "size": [W, H],
    "strokeWidth": round(stroke_w, 2),
    "paths": [[[round(x, 1), round(y, 1)] for x, y in pl] for pl in kept],
}
with open(OUT_JSON, "w") as f:
    json.dump(data, f, separators=(",", ":"))
print(f"wrote {OUT_JSON} ({os.path.getsize(OUT_JSON)} bytes)")

# ------------------------------------------------------------------ preview
prev = Image.new("L", (W, H), 255)
d = ImageDraw.Draw(prev)
r = stroke_w / 2.0
for pl in kept:
    xy = [(x, y) for x, y in pl]
    d.line(xy, fill=0, width=int(round(stroke_w)), joint="curve")
    for x, y in (xy[0], xy[-1]):
        d.ellipse([x - r, y - r, x + r, y + r], fill=0)
prev.save(PREVIEW)
print(f"wrote {PREVIEW}")

# side-by-side with original
combo = Image.new("L", (W * 2 + 20, H), 128)
combo.paste(img, (0, 0))
combo.paste(prev, (W + 20, 0))
combo.save(PREVIEW.replace(".png", "_combo.png"))
print("done")
