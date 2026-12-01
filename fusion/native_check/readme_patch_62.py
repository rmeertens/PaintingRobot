import re, sys
p = sys.argv[1]
s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (a[:80], s.count(a))
    s = s.replace(a, b)
# parts rows
row20 = [l for l in s.split("\n") if l.startswith("| 20 | `20_spring_pen_swap_station.stl`")][0]
rep(row20, row20 + "\n" +
"| 19c | `19c_spring_pen_swap_frame_1hook.stl` | optional, 1 per swap pen (with carriage **#18d**) — **current swap frame** | PETG | **as exported: lying on its back**, no supports (only bridges, the longest 14 mm over the pen gap) | **Spring pen swap frame with ONE hook**: like #19, but a **bridge** joins the fronts of the two arms (y −36…−44, arm height) and **one central dovetail hook** (18 mm wide, neck to y −52, 45° head to y −56, head z 46…62) sticks out of its middle. Two 6.5 mm holes in the bridge give straight access to the arm pin-clamp screws; the arm nuts slide in **from the outside** again. 48 mm wide. Engraved \"13\". |\n"
"| 20c | `20c_spring_pen_swap_station_1hook.stl` | optional, 1 per swap pen — **current station** | PETG | **standing on its right end** (as exported), no supports | **Front tool station, one pocket**: on the front top extrusion (2 × M5 + drop-in T-nuts). One L-shaped dovetail pocket: a **21 × 19 mm window** with a 2 mm 45° lead-in chamfer, then **22 mm** to the right under the lips to the end stop. **1.5 mm play** round the hook everywhere (#20: 0.6, which needed force). 52 × 34.5 × 52.4 mm. |")
# hardware
rep("| **M5 × 10** button/socket head + **M5 drop-in T-nut for 2020** | 2 per front station #20 | station → front top extrusion |",
    "| **M5 × 10** button/socket head + **M5 drop-in T-nut for 2020** | 2 per front station #20 / #20c | station → front top extrusion |")
# section
a = s.index("### The front tool station + swap spring pen (#19, #20, #18d; prototype)")
b = s.index("### The sticker palette (alternative to the jars)")
sec = '''### The front tool station + swap spring pen (#19c, #20c, #18d; prototype)
Lets the printer park the spring pen at the **front** of the printer (furthest from home) and pick it up again. The tool
docks on the **Swap dock #13** (2 magnets, weak enough for the printer to pull it off); the station holds it by **one
central dovetail hook** while the head moves away.

**Current version: one hook, 1.5 mm play (#19c + #20c, 24 Nov 2026).** The first version (#19 + #20, two hooks with
0.6 mm play) worked but needed force to go in and out; Roland wanted one hook/pocket and more room. (A fence station
with bolt-on flat hook plates was designed in between but replaced before printing; its code is kept in the Fusion
script as `UNBUILT_VARIANTS`.)

![Parked](images/swap_front_1_parked.png)
![Released](images/swap_front_2_released.png)
![Coming in](images/swap_front_3_approach.png)
![Pocket](images/swap_front_4_pocket.png)
![Swap tool](images/swap_front_5_tool.png)

- **Tool (#19c + #18d):** the 10 mm-hole spring pen (same carriage, pins, bearings, springs, screws, same pen position:
  2 mm behind the brush axis) on the swap back plate. A **bridge** joins the arm fronts (y −36…−44, z 50…58) in front of
  the pen; **one dovetail hook** in the middle: 18 mm wide (x ±9), neck to y −52, head to y −56, 4 mm wider above and
  below at 45° (head z 46…62). Centred, so the tool hangs straight. **Access holes** (6.5 mm) in the bridge for the two
  arm pin-clamp screws (x ±12.5, z 54); the hook is narrow enough to leave them a straight path. Arm nuts from the outside.
- **Station (#20c):** on top of the front top extrusion, 2 × M5 × 10 + drop-in T-nuts in the top slot (bolts at x −29.5
  and +6.5 relative to the parked tool, y −70.5). One pocket: a **window** 21 × 19 mm (x −32.5…−11.5) with a 2 mm 45°
  **lead-in chamfer** on the tool side, then **22 mm to the right** under the lips to an **end stop**. **1.5 mm play**
  round the hook in y, z and at the stop. Block y −61…−46, z 41.5…66.5; web y −64…−55; base flange y −80.5…−55.
- **Swap moves** (positions relative to the parking spot = where the tool sits in the station with the head docked,
  assumed at **nozzle Y = 0**):
  1. **Park:** travel with the tool at **Y +13 mm or more** to **X −22 mm**. Move **forward 13 mm** (hook through the
     window), **right 22 mm** (against the stop), then **back 13 mm**: the lips hold the hook, the magnets let go.
  2. **Pick up:** at **X 0, Y +13**, move **forward 13 mm** until the magnets snap (cones seat), **left 22 mm**, **back 13 mm**.
  At Y +13 a head with a tool can pass the station along X. Stations need **≥ 75 mm** between them along X.
- **Checked (CadQuery, with all hardware, the Swap dock and the Ender carriage modelled):** tool + head clear of the
  station when parked; drops 1.4 mm free onto the lower lip (blocked at 1.6); pulled back it is free for ~3 mm, then the
  dovetail holds it; end stop free 1.4 / blocked 1.6; tool + head slide out sideways the full 22 mm and move back 13 mm
  from the window without touching; coming in 1 mm off in X and Z still goes through the window; at Y +13 the head with
  the tool passes along X (−120…+120 mm); the head alone backs off the parked tool; station clear of the extrusion and
  bolts; pin-clamp screws clear of the bridge.
- **Fusion:** variant 5 in `cad-scripts/fusion_spring_pen_native.py` builds *Spring pen swap tool, 1 hook + station*
  (parked 580 mm right). FUSION_STATUS
- **Printing:** frame #19c on its back (only bridges, the longest 14 mm over the pen gap), carriage #18d standing,
  station #20c standing on its right end: no supports.
- **Assumptions to check on the real printer:** the head reaches nozzle Y = 0 and the station's X; at Y = 0 the extrusion's
  inner face is 60.5 mm in front of the carriage plate face; the dock pulls off with the head's normal Y motor current.
- **CAD:** CadQuery `cad-scripts/spring_pen/spring_pen_cartridge.py . out swap` (parts + all the motion checks; the
  previous two-hook version is `cad-scripts/old/spring_pen_cartridge_v24.py`). Station STEP `fusion/spring_pen_swap_station_1hook.step`.

**First version (#19 + #20, 23 Nov 2026, still in `prints/` and in Fusion as *Spring pen swap tool + front station*):**
a dovetail hook on the outside of each arm, two pockets per tool, 10 mm slide, 0.6 mm play (moves: forward 12, right 10,
back 12). It worked but needed force to fit. Its pictures are in `images/old_swap_v24/`.

'''
s = s[:a] + sec + s[b:]
# history
i = s.index("61. **Front tool station for the spring pen (23 Nov 2026):**")
j = s.index("\n", i)
s = s[:j + 1] + '''62. **Swap station: one hook, more room (24 Nov 2026):** Roland: "reconsider the design. it works, but it is difficult to fit it in (takes pressure to fit it) so it is hard to put it in and get it out. I rather have a larger surface and more space to put things in". First tried an open fence station with bolt-on flat hook plates (1.5 mm play, 18 mm slide); Roland then said "rather have one hole/holder instead of two - the dove tail design is not super bad but just needs more space". Final: frame #19c with a bridge across the arm fronts and ONE central 18 mm dovetail hook (access holes for the arm pin-clamp screws, arm nuts from the outside again) and station #20c with one pocket, 1.5 mm play everywhere, a 21 × 19 mm window with a 2 mm lead-in chamfer and a 22 mm slide. Swap = forward 13, right 22, back 13. All checks clean in CadQuery. The fence version stays in the Fusion script as unbuilt code; #19/#20 stay as the first version.
''' + s[j + 1:]
open(p, "w").write(s)
print("patched")
