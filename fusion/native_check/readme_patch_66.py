import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (a[:70], s.count(a)); s = s.replace(a, b)
L = s.split("\n")
i = [k for k, l in enumerate(L) if l.startswith("| 19c |")][0]
L.insert(i + 1, "| 19d | `19d_spring_pen_swap_frame_2hooks.stl` | 1 per swap pen (with carriage **#18d**) — **current swap frame** (for the v3 stations #20d / #22 / #22b) | PETG/PLA | **as exported: lying on its back**, no supports | **Spring pen swap frame with TWO hooks**: #19c (standard back plate, upper hook) plus a **second dovetail hook below**, same shape and x, on a bridge across the front of the shelf. The bridge runs **4.5 mm below the frame** (45° wedge, so it prints without support; neck z −0.5…7.5, head −4.5…11.5, so the carriage still slides in from the front). 6.5 mm access holes for the shelf pin-clamp screws. The label \"13\" is now on the front of the lower hook. Hooks 46 mm apart, so a parked tool can't tip or sag. |")
for k, l in enumerate(L):
    if l.startswith("| 20d |") or l.startswith("| 22 |") or l.startswith("| 22b |"):
        L[k] = l.rstrip().rstrip("|").rstrip() + " **v3 (26 Nov):** second, lower pocket for the 2-hook frame **#19d** (hangs below the base, 0.5 mm behind the extrusion's inner face, down to z −10.5), and **1.0 mm** play in the pockets (v2: 1.5, too loose); windows keep 1.5 mm. 79 mm tall now. |"
s = "\n".join(L)
a = s.index("- **Changes from #20c:**")
s = s[:a] + '''- **v3 (26 Nov 2026), two hooks + tighter:** after testing v2, the parked tool sagged (it hung from one hook with 1.5 mm
  play, so it could tip) and the fit was too loose. Now the frame **#19d** has a **second dovetail hook below** (on the
  shelf, 46 mm under the upper one) and every port has a **matching lower pocket**, with the same window and slide, so
  the moves are unchanged. Play in the pockets is **1.0 mm** (v2 1.5, #20 0.6 was too tight); the windows keep 1.5 mm and
  the 2 mm lead-in. Checked with #19d in every port: drop 0.9 free / 1.1 blocked, can't tip forward more than 1 mm, held
  when the head pulls back, end stop 0.9 / 1.1, slide out / back out / 1 mm off / pass the row at Y +46, all clean.
  The lower pocket block reaches down to z −10.5, between the tool and the front extrusion's inner face, so keep the bed
  well down (it already has to be for the pen) when parking. **The v2 stations (#20d / #22 / #22b without the lower
  pocket) are in `prints/old_tool_stations_v2/`; they still take #19d but don't hold the lower hook.**
''' + s[a:]
rep("![Row](images/tool_row_1_overview.png)", "![Two-hook frame](images/tool2h_1_tool.png)\n![Row v3](images/tool2h_2_row.png)\n![Two windows per port](images/tool2h_3_tool_side.png)\n![End view](images/tool2h_4_end.png)\n![4-port row v3](images/tool2h_5_row4.png)\n![Row](images/tool_row_1_overview.png)")
i = s.index("65. **4-port tool station (25 Nov 2026):**"); j = s.index("\n", i)
s = s[:j + 1] + '''66. **Two hooks, tighter (26 Nov 2026):** Roland: "The design is really good, but the toolhead starts sagging down after connecting. Also add a dovetail on the bottom of the holders, and an extension on the bottom of the pen swap frame. The connection is too loose at the moment, make that a bit tighter again." Frame #19d gets a second dovetail hook on a bridge across the shelf that extends 4.5 mm below the frame (45° wedge; head kept below the carriage so it still slides in from the front; access holes for the shelf pin-clamp screws; label moved to the lower hook). Stations #20d / #22 / #22b v3 get a matching lower pocket (same window / slide) and 1.0 mm play (windows 1.5). All checks clean. FUSION66
''' + s[j + 1:]
open(p, "w").write(s)
print("patched")
