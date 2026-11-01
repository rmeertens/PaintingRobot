#!/usr/bin/env python3
"""Write tree_brush.gcode: a fir tree lying on its side (tip to the right), filled with brush strokes.

Every stroke starts on the tree's centre line with the brush pressed down (thick) and lifts
gradually as it moves out, so it thins to a point at the tree's edge. Strokes are painted from
the tip of the tree down to the base, each spot first towards one edge, then the other; now and
then a row is skipped and painted two rows later (SKIP_CHANCE).
Uses the measured offsets in ../data/calibration.json.
Run:   python3 tree_brush.py      then   python3 octo.py send tree_brush.gcode
(Homes X/Y only: Z must still be homed from an earlier job, with the Z motor left on.)
"""
import json
import math
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
FIX = json.load(open(os.path.join(HERE, "..", "data", "fixture_coordinates.json")))
CAL = json.load(open(os.path.join(HERE, "..", "data", "calibration.json")))
OX, OY, OZ = CAL["offset"]["x"], CAL["offset"]["y"], CAL["offset"]["z"]
PW = FIX["paint_window"]
CARD_Z = FIX["card_area"]["surface_z"]

# ---------------- SHAPE (fixture mm) ----------------
LENGTH = 193.0       # base to tip of the solid (pressed) part, along the card's long side (was 188)
WIDTH = 96.0         # widest point of the solid (pressed) part; every branch's soft tail reaches TAIL beyond it
# tiers as (start, end, half-width at start, half-width at end), in fractions of LENGTH / WIDTH/2
# Each tier narrows a lot before the next one starts, so the step back in to the trunk at each
# branch is deep and the three layers read clearly.
TIERS = [(0.00, 1.00, 1.00, 0.00)]   # one tier: a single triangle from the base to the tip
SHIFT_X = 1.5        # move the whole tree right (+) or left (-) on the card (tip ends 3 mm inside the paint window)
DENT = 20.0          # the base curves in towards the tip by this much in the middle (0 = straight)
# ---------------- BRUSH ----------------
PITCH = 3.5          # spacing between strokes along the tree (about one brush width)
CENTRE_OVERLAP = 1.5 # start each stroke this far past the centre line, so the halves join
EDGE_MARGIN = 6.0    # stop this far inside the outline (strokes end before the edge)
LEAN_DEG = 8.0       # strokes sweep back towards the base as they go out, like needles (at the tip)
LEAN_BASE_DEG = 30.0 # ... increasing to this at the base, so the lowest strokes reach the corners
JITTER_DEG = 3.0     # small random variation per stroke (fixed seed)
CURVE = 10.0         # strokes bend further back as they go out: extra droop (mm) at full half-width
CURVE_JITTER = 0.3   # +/- fraction of random variation in that bend
PRESS = 1.0          # start of stroke: tip this far below the paper (was 1.5)
# Stroke profile = line 9 of calib_strokes.gcode (Roland's pick, 31 Oct): 1.5 mm pressed for
# 12 mm, then a slow S-curve lift to 9 mm above the paper over 45 mm.
# (Before: LIFT 16 over the last 75 % of each stroke; kept in tree_brush_lift16.py.)
LIFT = 9.0           # max tip height above the paper (line 9 of calib_strokes; tried 8 and 7, back to 9)
TAIL = 30.0          # each branch carries on this far past the solid outline (at the base of the tree) ...
TAIL_TIP = 12.0      # ... shrinking to this at the tip, so the top stays narrow (1 Nov: 30 everywhere was too wide)
HOLD_TOP = 0.10      # top branches: full pressure for the first 10 % of the stroke, then a smooth lift to LIFT ...
HOLD_BASE = 0.50     # ... bottom branches: first 50 %; rows in between are interpolated
HOLD_FRAC = HOLD_BASE  # (default for anything without its own value)
                     # (1 Nov: pressing until the outline + 30 mm tail stayed down too long)
WINDOW_MARGIN = 3.0  # tails stop this far inside the paint window (and at the dented base)
STROKE_F = 1200
TRAVEL_F = 4000
HOVER = 19.0         # lift above the paper between strokes (above LIFT)
APPROACH = 20.0      # height above the paper for the first move after homing (clears the frame)
SEED = 3
# ---------------- STAR (painted FIRST in yellow; the tree goes on after a colour change) ----------------
STAR = False         # False = tree only (Roland didn't like the star on 1 Nov)
STAR_POINTS = 5
STAR_PASSES = 4      # times round the star loop, alternating forwards / backwards (reverse order and direction)
STAR_R = 19.0        # centre to point tip (mm)
STAR_GAP = 8.0       # star centre this far past the last painted tree stroke (the tree tip overlaps the star a bit)
# Each star stroke runs point -> point (pentagram): starts at LIFT, comes down slowly to -PRESS in the
# middle, goes back up to LIFT at the far point.
HOME_Z = True        # True: G28 all axes with the brush on (needed after a printer reset). False: home X/Y only
SHOW_START = True    # after homing, park the brush just above the first stroke's start (top of the tree, centre line)
SHOW_START_Z = 2.0   # ... this far above the paper
SKIP_CHANCE = 0.3    # chance a row (both halves at one spot) is skipped and painted two rows later
SKIP_SEED = 11       # separate seed, so the stroke shapes stay the same when the order changes
# -------------------------------------------------------
CX = (PW["x0"] + PW["x1"]) / 2
CY = (PW["y0"] + PW["y1"]) / 2
BED = (220.0, 220.0)
U0 = CX - LENGTH / 2 + SHIFT_X # fixture X of the tree's base


def half_width(f):
    """Tree half-width at fraction f (0 = base, 1 = tip): the widest tier covering that point."""
    if f < 0 or f > 1:
        return 0.0
    w = 0.0
    for a, b, wa, wb in TIERS:
        if a <= f <= b:
            w = max(w, wa + (wb - wa) * (f - a) / (b - a))
    return w * WIDTH / 2


def base_u(v):
    """Where the (dented) base is, at distance v from the centre line."""
    h = WIDTH / 2
    return DENT * max(0.0, 1 - (v / h) ** 2)


def inside(u, v, margin):
    return u >= base_u(v) + margin * 0.5 and abs(v) <= half_width(u / LENGTH) - margin


def outline():
    n = 400
    top = [(U0 + LENGTH * i / n, CY + half_width(i / n)) for i in range(n + 1)]
    bot = [(x, 2 * CY - y) for x, y in top[::-1]]
    h = WIDTH / 2
    base = [(U0 + base_u(-h + 2 * h * i / n), CY - h + 2 * h * i / n) for i in range(n + 1)]
    return top + bot + base


class Stroke(list):
    """A list of points that also carries its own .hold (fraction kept at full pressure)."""
    hold = None


def strokes():
    """Points per stroke, in painting order: tip -> base, middle -> edge.
    Each stroke is pressed from the centre line out to the solid outline, then carries on for TAIL mm
    (the soft, lifting tail), so every branch, top or bottom, has the same feathery end."""
    rng = random.Random(SEED)
    rows = []
    u = LENGTH - PITCH
    while u > 0:
        hw = half_width(u / LENGTH)
        row = []
        if u >= DENT + EDGE_MARGIN * 0.5:
            for side in (+1, -1):
                lean = LEAN_BASE_DEG + (LEAN_DEG - LEAN_BASE_DEG) * (u / LENGTH)
                ang = math.radians(lean + rng.uniform(-JITTER_DEG, JITTER_DEG))
                du_dv = -math.tan(ang)                     # sweep back towards the base
                k = CURVE / (WIDTH / 2 + TAIL) ** 2 * (1 + rng.uniform(-CURVE_JITTER, CURVE_JITTER))
                def off(vv):                               # how far back the stroke is at vv: lean + bend
                    vv = max(vv, 0)
                    return du_dv * vv - k * vv * vv
                def ok(vv):                                # tail limit: paint window and the dented base
                    x, y = U0 + u + off(vv), CY + side * vv
                    return (PW["x0"] + WINDOW_MARGIN <= x <= PW["x1"] - WINDOW_MARGIN and
                            PW["y0"] + WINDOW_MARGIN <= y <= PW["y1"] - WINDOW_MARGIN and
                            u + off(vv) >= base_u(vv) + EDGE_MARGIN * 0.5)
                # solid part: from the centre line out to the outline
                v = 0.0
                while inside(u + off(v + 0.25), v + 0.25, EDGE_MARGIN):
                    v += 0.25
                # tail: further out (measured along the stroke), unless the window/base stops it
                tail = TAIL_TIP + (TAIL - TAIL_TIP) * (1 - u / LENGTH)
                path = 0.0
                while path < tail and ok(v + 0.25):
                    path += math.hypot(0.25, off(v + 0.25) - off(v))
                    v += 0.25
                if v < 4:
                    continue
                start = -CENTRE_OVERLAP
                n = max(6, int((v - start) / 1.0))
                pts = []
                for i in range(n + 1):
                    vv = start + (v - start) * i / n
                    pts.append((U0 + u + off(vv), CY + side * vv))
                row.append(Stroke(pts))
        if row:
            rows.append((u, row))
        u -= PITCH
    us = [u for u, _ in rows]
    for u, row in rows:                                    # lift earlier near the top, later near the base
        f = (max(us) - u) / (max(us) - min(us)) if len(us) > 1 else 1.0
        for pts in row:
            pts.hold = HOLD_TOP + (HOLD_BASE - HOLD_TOP) * f
    return reorder([row for _, row in rows])


def reorder(rows):
    """Tip -> base, but now and then skip a row and come back to it after the next two rows."""
    rng = random.Random(SKIP_SEED)
    order, pending = [], None                      # pending = [row index, rows still to paint first]
    for i in range(len(rows)):
        if pending is None and 0 < i < len(rows) - 2 and rng.random() < SKIP_CHANCE:
            pending = [i, 2]
            continue
        order.append(i)
        if pending:
            pending[1] -= 1
            if pending[1] == 0:
                order.append(pending[0])
                pending = None
    if pending:
        order.append(pending[0])
    global ROW_ORDER
    ROW_ORDER = order
    return [pts for i in order for pts in rows[i]]


def lift_frac(t, length=None, hold=None):
    """0 = full pressure ... 1 = at LIFT, at fraction t of the stroke (0 = centre line, 1 = end)."""
    hold = HOLD_FRAC if hold is None else hold
    if t <= hold:
        return 0.0
    s = (t - hold) / (1 - hold)
    return s * s * (3 - 2 * s)                                 # smooth lift (same curve as calib_strokes)


def z_at(t, length, hold=None):
    """Brush tip height (fixture Z) along a stroke, t = 0 at the centre ... 1 at the edge."""
    return CARD_Z - PRESS + (PRESS + LIFT) * lift_frac(t, length, hold)


def stroke_len(pts):
    return sum(math.dist(pts[i], pts[i + 1]) for i in range(len(pts) - 1))


def m(x, y):
    px, py = x + OX, y + OY
    if not (0 <= px <= BED[0] and 0 <= py <= BED[1]):
        sys.exit(f"Out of reach: fixture X{x:.1f} Y{y:.1f} -> printer X{px:.1f} Y{py:.1f}")
    return px, py


S = strokes()


def star_strokes():
    """Pentagram: STAR_POINTS straight strokes, each from one point to the point two along, so every
    point is the end of two strokes. Painted as one loop (0 -> 2 -> 4 -> 1 -> 3 -> 0) with one point
    aiming along the tree (+X)."""
    tip_x = max(pts[0][0] for pts in S)                   # where the painted tree ends (not the outline tip)
    cx, cy = min(tip_x + STAR_GAP, PW["x1"] - 3 - STAR_R), CY   # slide back over the tree if it wouldn't fit
    tips = [(cx + STAR_R * math.cos(2 * math.pi * k / STAR_POINTS),
             cy + STAR_R * math.sin(2 * math.pi * k / STAR_POINTS)) for k in range(STAR_POINTS)]
    out = []
    k = 0
    for _ in range(STAR_POINTS):
        a, b = tips[k], tips[(k + 2) % STAR_POINTS]
        n = max(6, int(math.dist(a, b) / 1.0))
        out.append([(a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n) for i in range(n + 1)])
        k = (k + 2) % STAR_POINTS
    fwd, back = out, [pts[::-1] for pts in reversed(out)]
    out = [pts for p in range(STAR_PASSES) for pts in (fwd if p % 2 == 0 else back)]
    return out, (cx, cy)


def star_frac(t, length=None):
    """Star stroke: at LIFT at both points, slowly down to full pressure in the middle, back up."""
    s = abs(2 * t - 1)
    return s * s * (3 - 2 * s)


STAR_S, STAR_C = star_strokes() if STAR else ([], None)
for pts in S + STAR_S:
    for x, y in pts:
        if not (PW["x0"] + 2 <= x <= PW["x1"] - 2 and PW["y0"] + 2 <= y <= PW["y1"] - 2):
            sys.exit(f"stroke leaves the paint window at X{x:.1f} Y{y:.1f}")

hover = CARD_Z + HOVER + OZ
g = [
    "; TREE BRUSH: fir on its side (tip right), strokes from the centre line out to the edge,",
    f"; thick to thin, painted tip -> base. {len(S)} strokes.",
    f"; row order (0 = tip; some rows skipped and painted two rows later): {ROW_ORDER}",
    f"; offsets from data/calibration.json: X {OX:+.1f}  Y {OY:+.1f}  Z {OZ:+.1f}",
    ("; Homes ALL axes with the brush on." if HOME_Z else
     "; NO Z HOMING: only for a printer whose Z is still homed (Z motor left on since the last job)."),
    "; Load the brush with paint by hand at the pause (no jar dipping in this file).",
    "M104 S0", "M140 S0", "M107", "G21", "G90",
    f"G1 Z{hover + 40:.2f} F600 ; lift well clear of the paper first (bed down)",
]
if HOME_Z:
    g += ["G28 ; home all axes WITH the brush on (tip only ~1 mm below the old nozzle height; the plunger floats)",
          f"G1 Z{hover + 40:.2f} F600 ; straight back up, clear of the frame"]
else:
    g += ["G28 X Y ; home X/Y only; Z is not touched (Z must still be homed from an earlier job)"]
if SHOW_START:                                             # show where the tree starts (top, on the centre line)
    sx, sy = m(S[0][0][0], CY)                            # exactly on the centre line
    g += [f"G0 X{sx:.2f} Y{sy:.2f} F{TRAVEL_F} ; over the first stroke: top of the tree, centre line",
          f"G1 Z{CARD_Z + SHOW_START_Z + OZ:.2f} F600 ; brush tip {SHOW_START_Z:g} mm above the paper",
          "M400",
          "M117 Brush = top of tree. Resume",
          "@pause ; the brush tip is just above the top of the tree, on its centre line. Press Resume",
          f"G1 Z{hover + 40:.2f} F600 ; lift for loading"]
g += [
    "M400",
    "M117 Load brush " + ("YELLOW (star)" if STAR_S else "") + ", Resume",
    "@pause ; load the brush with paint" + (" (YELLOW, the star goes first)" if STAR_S else "") + ", then press Resume",
    f"G1 Z{CARD_Z + APPROACH + OZ:.2f} F600 ; stay well clear of the paper and frame",
]
def paint(label, pts, first, frac=None):
    global g
    x0, y0 = m(*pts[0])
    g += [f"; {label}", f"G0 X{x0:.2f} Y{y0:.2f} F{TRAVEL_F}"]
    if first:
        g.append(f"G1 Z{hover:.2f} F600 ; come down to hover height only once over the card")
    L = stroke_len(pts)
    zf = (lambda t: CARD_Z - PRESS + (PRESS + LIFT) * frac(t)) if frac else (lambda t: z_at(t, L, getattr(pts, 'hold', None)))
    g.append(f"G1 Z{zf(0) + OZ:.2f} F400")
    for i, (x, y) in enumerate(pts[1:], 1):
        px, py = m(x, y)
        g.append(f"G1 X{px:.2f} Y{py:.2f} Z{zf(i / (len(pts) - 1)) + OZ:.2f} F{STROKE_F}")
    g.append(f"G1 Z{hover:.2f} F600")


for k, pts in enumerate(STAR_S):
    paint(f"star stroke {k + 1}", pts, k == 0, star_frac)
if STAR_S:
    g += [f"G1 Z{hover + 40:.2f} F600 ; lift for the colour change",
          f"G0 X{BED[0]:.2f} Y{BED[1]:.2f} F{TRAVEL_F} ; out of the way",
          "M400",
          "M117 Clean brush, load GREEN, Resume",
          "@pause ; rinse/dry the brush, load it with green, then press Resume",
          f"G1 Z{CARD_Z + APPROACH + OZ:.2f} F600"]
for k, pts in enumerate(S):
    paint(f"stroke {k + 1}", pts, k == 0)
g += [f"G1 Z{hover + 30:.2f} F600 ; lift clear of the paper",
      f"G0 X{BED[0]:.2f} Y{BED[1]:.2f} F{TRAVEL_F} ; park top-right",
      "M400",
      "M84 X Y ; X/Y motors off (Z stays on)",
      "M117 Tree done"]
open(os.path.join(HERE, "tree_brush.gcode"), "w").write("\n".join(g) + "\n")
print(f"wrote tree_brush.gcode: {len(S)} tree strokes + {len(STAR_S)} star strokes, {len(g)} lines")

try:
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    from matplotlib.collections import LineCollection
    fig, ax = plt.subplots(figsize=(9, 6.3))
    ax.add_patch(plt.Rectangle((PW["x0"], PW["y0"]), PW["x1"] - PW["x0"], PW["y1"] - PW["y0"],
                               fill=False, ec="#aaa", ls="--"))
    ox, oy = zip(*outline())
    ax.plot(ox, oy, color="#e0902a", lw=1, ls=":", label="tree outline (not painted)")
    for k, pts in enumerate(S):
        segs = [[pts[i], pts[i + 1]] for i in range(len(pts) - 1)]
        n = len(segs)
        L = stroke_len(pts)
        widths = [0.6 + 5.4 * max(0, 1 - (PRESS + LIFT) * lift_frac(i / n, L, getattr(pts, 'hold', None)) / (PRESS + 4)) ** 1.5
                  for i in range(n)]                       # assumes contact ends ~4 mm up
        shade = 0.25 + 0.5 * k / len(S)
        ax.add_collection(LineCollection(segs, linewidths=widths, capstyle="round",
                                         colors=[(0.08, 0.32 + 0.2 * shade, 0.17, 0.85)] * n))
    for pts in STAR_S:
        segs = [[pts[i], pts[i + 1]] for i in range(len(pts) - 1)]
        n = len(segs)
        widths = [0.6 + 5.4 * max(0, 1 - (PRESS + LIFT) * star_frac((i + 0.5) / n) / (PRESS + 4)) ** 1.5
                  for i in range(n)]
        ax.add_collection(LineCollection(segs, linewidths=widths, capstyle="round",
                                         colors=[(0.95, 0.76, 0.2, 0.95)] * n))
    ax.set_aspect("equal")
    ax.axis("off")
    ax.set_title("tree_brush.gcode - simulated brush width (thick at the centre line, thin at the edge)", fontsize=9)
    plt.savefig(os.path.join(HERE, "tree_brush_preview.png"), dpi=150, bbox_inches="tight")
    print("wrote tree_brush_preview.png")
except ImportError:
    pass
