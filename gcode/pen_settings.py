"""General pen settings, shared by svg_pen.py, outline_calibrate.py, pen_height_calibrate.py and the
control panel (server.py, Settings tab). Everything lives in ../data/calibration.json:

  "pen_offset": {"x", "y", "z"}   where the pen tip is: printer = fixture + offset.
                                  X = left/right, Y = front/back, Z = height. If missing, the pencil
                                  offset or else the measured brush offset is used.
  "pen_area":   {"x0","y0","x1","y1"}  fixture mm the pen may draw in (else the paint window).
  "pen":        {"down", "lift", "draw_speed", "travel_speed", "height_cal_offset"}
                  down               mm the tip is commanded BELOW the paper while drawing
                  lift               mm above the paper between strokes
                  draw_speed         mm/min while drawing
                  travel_speed       mm/min for moves with the pen up
                  height_cal_offset  mm above the paper for the pen-height calibration
                  min_line           mm: lines shorter than this (as drawn, after scaling) are skipped;
                                     0 = draw everything. A design can override it.
                  drag               mm: a gap to the next line up to this long is drawn with the pen
                                     down (no lift); 0 = always lift. A design can override it.
                  max_x/max_y/max_z  mm/s: the printer's top speed per axis (Marlin M203), sent by the control
                                     panel at the start of every job it starts: lower = quieter (10 Dec 2026).
                                     200 / 200 / 15 = the firmware's own limits. Not part of the G-code files.
  "printer":    {"speed_percent"}  NO LONGER USED (3 Dec 2026): the print speed % is a per-design setting
                                   ("speed" in art/<name>.design.json), written into the G-code as M220.
"""
import json
import os

DATA = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data")
CAL_PATH = os.path.join(DATA, "calibration.json")
FIX_PATH = os.path.join(DATA, "fixture_coordinates.json")
PEN_DEFAULTS = {"down": 1.0, "lift": 3.0, "draw_speed": 1200, "travel_speed": 4000, "height_cal_offset": 1.0,
                "drag": 0.2, "min_line": 0.1,
                "max_x": 200, "max_y": 200, "max_z": 15}   # mm/s: M203 at the start of every job (Settings)
PRINTER_DEFAULTS = {"speed_percent": 100}


def load():
    cal = json.load(open(CAL_PATH))
    fix = json.load(open(FIX_PATH))
    if cal.get("pen_offset"):
        off, src = cal["pen_offset"], "pen_offset"
    elif cal.get("pencil_offset"):
        off, src = cal["pencil_offset"], "pencil_offset"
    else:
        off, src = cal["offset"], "brush offset"
    pen = dict(PEN_DEFAULTS)
    pen.update({k: v for k, v in (cal.get("pen") or {}).items() if k in PEN_DEFAULTS})
    pen["draw_speed"], pen["travel_speed"] = int(round(pen["draw_speed"])), int(round(pen["travel_speed"]))
    printer = dict(PRINTER_DEFAULTS)
    printer.update({k: v for k, v in (cal.get("printer") or {}).items() if k in PRINTER_DEFAULTS})
    area = cal.get("pen_area") or fix["paint_window"]
    return {"offset": {k: float(off[k]) for k in "xyz"}, "offset_source": src,
            "brush_offset": cal["offset"], "area": {k: float(area[k]) for k in ("x0", "y0", "x1", "y1")},
            "area_source": "pen_area" if cal.get("pen_area") else "paint window", "pen": pen, "printer": printer,
            "card": fix["card_area"], "window": fix["paint_window"], "card_z": fix["card_area"]["surface_z"]}


def save(offset=None, area=None, pen=None, printer=None):
    """Write the given parts into calibration.json, keeping everything else (and the notes)."""
    cal = json.load(open(CAL_PATH))
    if offset is not None:
        cal["pen_offset"] = {"x": offset["x"], "y": offset["y"], "z": offset["z"],
                             "_note": "Pen tip: printer = fixture + offset. Set in the control panel's Settings tab."}
    if area is not None:
        note = (cal.get("pen_area") or {}).get("_note")
        cal["pen_area"] = {k: area[k] for k in ("x0", "y0", "x1", "y1")}
        if note:
            cal["pen_area"]["_note"] = note
    if pen is not None:
        cal["pen"] = {k: pen[k] for k in PEN_DEFAULTS}
    if printer is not None:
        cal["printer"] = {k: printer[k] for k in PRINTER_DEFAULTS}
    tmp = CAL_PATH + ".tmp"
    with open(tmp, "w") as f:
        json.dump(cal, f, indent=2)
        f.write("\n")
    os.replace(tmp, CAL_PATH)


def fingerprint(s=None):
    """Short code for the settings that end up IN the G-code (offset, area, depth, lift, speeds; not the
    print speed %, which is applied when a job starts). svg_pen.py writes it into the file header so
    the control panel can tell whether a file was made with the current settings."""
    import hashlib
    s = s or load()
    key = {"offset": s["offset"], "area": s["area"],
           "pen": {k: float(s["pen"][k]) for k in ("down", "lift", "draw_speed", "travel_speed")}}
    for k in ("drag", "min_line"):            # only in the code when used, so old files stay "current"
        if float(s["pen"].get(k) or 0):
            key[k] = float(s["pen"][k])
    return hashlib.sha1(json.dumps(key, sort_keys=True).encode()).hexdigest()[:10]
