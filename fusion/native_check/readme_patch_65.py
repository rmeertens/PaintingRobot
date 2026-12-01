import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (a[:70], s.count(a)); s = s.replace(a, b)
L = s.split("\n")
i = [k for k, l in enumerate(L) if l.startswith("| 22 |")][0]
L.insert(i + 1, "| 22b | `22b_tool_station_4_ports.stl` | optional: 1 for four pens (instead of #22) | PETG/PLA | **as exported: lying on its back**, no supports; 247 mm long, so place it straight along X (or diagonally) on the Core One bed | **Tool station row, 4 ports**: same pocket, tongue and frame #19c as #22, but the **slide directions alternate** (port 1 → right, 2 ← left, 3 → right, 4 ← left), so ports 1+2 and 3+4 have their windows on the outside and sit only 50 mm apart. Ports at **nozzle X 24 / 74 / 146 / 196**, windows at **X 2 / 96 / 124 / 218** (2 mm inside the 220 mm travel), 2 mm between parked tools. 247 × 34.5 × 56 mm, 4 × M5 + drop-in T-nuts. |")
s = "\n".join(L)
rep("| **M5 × 10** button/socket head + **M5 drop-in T-nut for 2020** | 2 per front station #20 / #20c / #20d, 4 for the row #22 |",
    "| **M5 × 10** button/socket head + **M5 drop-in T-nut for 2020** | 2 per front station #20 / #20c / #20d, 4 for the row #22 or #22b |")
a = s.index("- **Changes from #20c:**")
s = s[:a] + '''- **4 ports (#22b):** with every port sliding the same way only 3 fit (4 would need 244 mm of travel). Alternating the
  slide direction lets a pair of ports put both windows on the outside, so the pair needs only tool + gap (50 mm), and
  only the middle gap needs room for the slide (72 mm). Ports at **X 24 / 74 / 146 / 196**:
  - ports **1 and 3** (arrow →): window at port X − 22 (**2**, **124**): forward to Y 0, **right 22 mm**, back.
  - ports **2 and 4** (arrow ←): window at port X + 22 (**96**, **218**): forward to Y 0, **left 22 mm**, back.
  - pick-up is the reverse (forward at the port X until the magnets snap, slide 22 mm towards the window, back to Y +46).
  The outer windows are 2 mm inside the 0…220 X travel and the parked tools are 2 mm apart, so check that your printer
  really reaches X 0 and X 220 (Ender 5 stock: yes), and slide the bar until port 1 is exactly at X 24. All the row checks
  above pass for #22b too (tools in all four ports, slide out / back out / 1 mm off / pass the row at Y +46).
''' + s[a:]
rep("(0 / omitted = as many as fit, 1 = #20d)", "(omitted = 3 ports #22, 4 = #22b with alternating slides, 1 = #20d)")
rep("builds *Tool stations (row of\n  3 + 1 port)*", "builds *Tool stations (row of\n  3, 1 port, row of 4)*")
i = s.index("64. **Tool station row (25 Nov 2026):**"); j = s.index("\n", i)
s = s[:j + 1] + '''65. **4-port tool station (25 Nov 2026):** Roland: "also make a version for 4 tool stations". Four don't fit with all ports sliding the same way (3 × 74 + 22 = 244 mm > 220), so #22b alternates the slide direction (→ ← → ←): pairs sit 50 mm apart with their windows outside, the middle gap is 72 mm, 2 mm between parked tools. Ports X 24 / 74 / 146 / 196, windows 2 / 96 / 124 / 218. All checks clean with a tool in every port. FUSION65
''' + s[j + 1:]
open(p, "w").write(s)
print("patched")
