import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (a[:70], s.count(a)); s = s.replace(a, b)
L = s.split("\n")
i = [k for k, l in enumerate(L) if l.startswith("| 20c |")][0]
L.insert(i + 1, "| 20d | `20d_tool_station_1_port.stl` | optional: 1 for a single pen | PETG/PLA | **as exported: lying on its back** (tool side on the bed), no supports (the 24 mm bridge over the dovetail cavity prints fine) | **One-port tool station** for the one-hook swap frame #19c: the #20c pocket (21 × 19 mm window with 2 mm lead-in, 22 mm slide, 1.5 mm play) with 2 mm more wall above / below the cavity, a solid back (prints flat) and a **tongue** (5.6 × 1.5 mm) under the base that drops into the **top slot of the front 2020 extrusion**, so it can't twist or tip. 2 × M5 + drop-in T-nuts. 52 × 34.5 × 56 mm, engraved \"1\" with an arrow at the window. |")
L.insert(i + 2, "| 22 | `22_tool_station_3_ports.stl` | optional: 1 for several pens | PETG/PLA | **as exported: lying on its back**, no supports | **Tool station row**: **3 identical ports** (as many as fit in the Ender 5's 220 mm X travel with 48 mm tools, 22 mm slide and 4 mm between tools), for 3 swap pens with the same frame #19c. Ports at **nozzle X 47 / 121 / 195** (74 mm apart, centred in the travel), engraved 1 / 2 / 3 with an arrow at each window. Same pocket and tongue as #20d, 4 × M5 + drop-in T-nuts. 200 × 34.5 × 56 mm (fits the Core One bed). |")
s = "\n".join(L)
rep("| **M5 × 10** button/socket head + **M5 drop-in T-nut for 2020** | 2 per front station #20 / #20c | station → front top extrusion |",
    "| **M5 × 10** button/socket head + **M5 drop-in T-nut for 2020** | 2 per front station #20 / #20c / #20d, 4 for the row #22 | station → front top extrusion (use 12 mm screws with the tongue if 10 mm only just catches the T-nut) |")
a = s.index("### The sticker palette (alternative to the jars)")
s = s[:a] + '''### Tool station row (#22) and one-port station (#20d)
For **several swap pens**: a bar on the front top extrusion with **3 identical ports**, all for the same one-hook swap frame
#19c (any tool goes in any port). Three is the most that fits: each port needs the 48 mm tool, the 22 mm slide and 4 mm
between tools (74 mm), and the left window must still be reachable at X ≥ 0. The **one-port station #20d** is the same
pocket on its own, for a single pen.

![Row](images/tool_row_1_overview.png)
![All parked](images/tool_row_2_parked.png)
![Station](images/tool_row_3_station.png)
![Tool side](images/tool_row_6_tool_side.png)
![Tongue](images/tool_row_4_tongue.png)
![One port](images/tool_row_5_one_port.png)

- **Ports (nozzle X with the tool parked, head at nozzle Y = 0):** 1 at **X 47**, 2 at **X 121**, 3 at **X 195**. Window
  (approach) X = port X − 22: 25 / 99 / 173.
- **Park a tool in port n:** travel at **Y +46 or more** (a carried tool's hook must clear the tools already parked), go
  to the port's window X, move **forward to Y 0** (hook through the window), **right 22 mm** to the stop, then **back
  13 mm or more** (the lips hold the hook, the magnets let go), then back up to Y +46 before moving along X.
- **Pick up from port n:** at the port X and Y +46 (empty head), **forward to Y 0** until the magnets snap, **left 22 mm**,
  **back to Y +46**.
- **Mounting:** the **tongue** under the base (5.6 × 1.5 mm, 0.3 mm play a side in the 6.2 mm slot opening) keeps the bar
  straight along X and stops it rotating or tipping when a tool is pulled; 4 × M5 × 10 (or 12) through the tongue into
  drop-in T-nuts. Slide the bar along the extrusion until port 1 is at nozzle X 47 (park a tool by hand with the head at
  X 47, Y 0), then tighten.
- **Changes from #20c:** 2 mm more wall above and below the dovetail cavity (the cavity no longer runs out at the top /
  bottom edge), a solid web down to the base (flat back, so it prints on its back), the tongue, engraved port numbers
  and an arrow at each window.
- **Checked (CadQuery, with the full swap tool #19c + #18d + hardware in every port, dock v3 and the Ender carriage on
  the head):** every port: drop 1.4 free / 1.6 blocked, pulled back free 1.4 then held, end stop 1.4 / 1.6; tool + head
  slide out 22 mm and go straight back to Y +46 with the other ports full; coming in 1 mm off in X and Z still fits;
  carrying any tool at Y +46 the head passes the whole row (X −30…250) with the others parked; the empty head backs off
  a parked tool; all ports inside the X travel; the bar is clear of the extrusion and the bolts and its tongue sits in
  the slot. Same for #20d.
- **CAD:** CadQuery `cad-scripts/spring_pen/tool_station_row.py <dir with cart/dock/carriage .brep> <swap tool parts> <out> [ports]`
  (0 / omitted = as many as fit, 1 = #20d); Fusion `cad-scripts/fusion_tool_station_row.py` builds *Tool stations (row of
  3 + 1 port)* with a copy of the 1-hook swap tool in every port. FUSION_ROW_STATUS STEP:
  `fusion/tool_station_row_3_ports.step`, `fusion/tool_station_1_port.step`.

''' + s[a:]
i = s.index("63. **Swap frame on the standard back plate (24 Nov 2026):**"); j = s.index("\n", i)
s = s[:j + 1] + '''64. **Tool station row (25 Nov 2026):** Roland: "tool changer looks good - now make a new one with room for as many tools as you can fit on one row for the ender 5. Make sure we have a tool changer port for one pen, and for one with many pens. Also have a small added thing so it is stable in the slow for the beam we put it on", then "it needs to be one row of multiple pen swap stations which all use the same pen swap frame - so all the same width". Row #22 with 3 identical ports (X 47 / 121 / 195, the most that fit in 220 mm with 74 mm per port) and a one-port #20d, both with a tongue for the extrusion's top slot, 2 mm more wall round the dovetail cavity and a flat back for printing. All checks clean with a tool in every port.
''' + s[j + 1:]
open(p, "w").write(s)
print("patched")
