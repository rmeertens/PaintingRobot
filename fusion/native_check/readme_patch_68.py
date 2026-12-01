import sys
p = sys.argv[1]; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (a[:70], s.count(a)); s = s.replace(a, b)
L = s.split("\n")
out = []
for l in L:
    if l.startswith("| 20d |") or l.startswith("| 22 |"):
        l = l.rstrip().rstrip("|").rstrip() + " **v5 (27 Nov):** each pocket = a slide path with little clearance (0.4 below, 1.0 above, 0.3 front/back) plus a **seat** at the end (hook outline + 0.25 mm, 0.8 mm lower) that the tool drops into when the head lets go: held to ±0.25 mm and can't creep back along the slide. |"
    if l.startswith("| 22b |"):
        out.append(l.rstrip().rstrip("|").rstrip() + " *(Replaced by #22c on 27 Nov.)* |")
        out.append("| 22c | `22c_tool_station_4_ports_left_ports_1_2.stl` + `22c_tool_station_4_ports_right_ports_3_4.stl` | optional: 1 set for four pens (instead of #22b) | PETG/PLA | **as exported: lying on its back**, no supports; each half 131 mm | **4-port station v5**: like #22b (alternating slides) with the v5 seats, and **9.5 mm between the tools of a pair** (was 2: the magnets of neighbouring tools / the head pulled on each other), so it is **262 mm** long and printed as **two halves** (ports 1+2, ports 3+4, 2 × M5 each) that butt together on the extrusion. Ports at **nozzle X 16.5 / 74 / 146 / 203.5**, windows at **X −5.5 / 96 / 124 / 225.5**: **the head must reach X −5.5 … 225.5** (231 mm). `22c_tool_station_4_ports_whole.stl` is the one-piece version for a bigger printer. |")
        continue
    out.append(l)
s = "\n".join(out)
a = s.index("- **v4 (25 Nov 2026), bolts:**")
s = s[:a] + '''- **v5 (27 Nov 2026), seats:** with v3/v4 a parked tool hung too loose (1.0 mm play all round, and the magnets of the
  next tool or the head could slide it back along the slide), yet it didn't always slide in well. Now every pocket has
  a **slide path** (where the tool moves while it hangs on the head: 0.4 mm below, 1.0 above, 0.3 front/back, nothing
  rubs because the head carries it) and, at the end of the slide, a **seat**: the hook outline + 0.25 mm, 0.8 mm lower.
  When the head lets go, both hooks drop 1.15 mm into their seats and land on the neck and the 45° face together, so the
  tool is held to ±0.25 mm in x and y and pressed forward against the seat front; to move back along the slide it would
  have to lift 0.75 mm, so neighbours' magnets can't pull it out of place. On pick-up the head's cones lift it out
  (1.15 mm). The windows still have 1.5 mm and the 2 mm lead-in. Checked for every port with tools in all ports (drop
  into the seat, held in x / y, lifts out freely, slide out, back out, pass the row): clean.
- **4 ports v5 (#22c):** 9.5 mm between the tools of a pair (was 2) because the magnets of tool 1 (and the head when
  it docks there) pulled on tool 2. The station is 15 mm longer (262 mm), so it's printed in **two halves** (each with
  its own tongue and two M5 bolts) that you push together on the extrusion. **The ports now need X −5.5 … 225.5**
  (231 mm of travel). Check first: home, then `G1 X0 F3000`, `M211 S0` (soft endstops off), `G1 X-5.5`, then `G1 X225.5`;
  if the head can't get there (or hits something), say so and I'll go back to a 2 mm pair gap or reduce the slide.
''' + s[a:]
rep("![M5 x 20 + hex nut in the slot](images/tool_m5_1_end.png)", "![Seat section](images/seat_1_section.png)\n![4-port v5](images/seat_2_row4.png)\n![M5 x 20 + hex nut in the slot](images/tool_m5_1_end.png)")
i = s.index("67. **Bolts for the stations (25 Nov 2026):**"); j = s.index("\n", i)
s = s[:j + 1] + '''68. **Seats + wider 4-port (27 Nov 2026):** Roland: "the spring pen swap frame now hangs too loose in the swap station. The margin is too large, but it also feels like sometimes the tool does not slide in well at the same time. But the tools are now influenced by the magnets next to them, so the tool swap station for 4 can be 1.5cm longer with this space opening up between parked tools. Right now when tool 1 is parked tool 2 will slightly move a bit because of the magnets of tool 1 and the tool head, and the loose fitting". Stations v5: slide path + drop-in seat per pocket (tool held to ±0.25 mm, can't creep); 4-port #22c with 9.5 mm between paired tools, 262 mm in two halves, needs X −5.5 … 225.5. Tools and dock unchanged. FUSION68
''' + s[j + 1:]
open(p, "w").write(s)
print("patched")
