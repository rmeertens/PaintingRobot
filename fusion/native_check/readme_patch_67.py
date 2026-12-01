import sys, re
p = sys.argv[1]; s = open(p).read()
def rep(a, b):
    global s
    assert s.count(a) == 1, (a[:70], s.count(a)); s = s.replace(a, b)
L = s.split("\n")
for k, l in enumerate(L):
    if l.startswith("| 20d |") or l.startswith("| 22 |") or l.startswith("| 22b |"):
        L[k] = l.rstrip().rstrip("|").rstrip() + " **v4 (25 Nov):** base **14.5 mm** thick for **M5 × 20 socket head bolts + hex nuts in the slot channel** (the bolt ends 5.5 mm below the extrusion top, through the whole nut, 0.5 mm above the slot bottom). |"
    if l.startswith("| **M5 × 10** button/socket head + **M5 drop-in T-nut for 2020** | 2 per front station #20 / #20c / #20d"):
        L[k] = "| **M5 × 20** socket head (BaiMoure 304 stainless set) + **M5 hex nut** in the slot channel (or a drop-in T-nut) | 2 per one-port station #20d, 4 per row #22 / #22b; M5 × 10 + drop-in T-nut for the old #20 / #20c | station → front top extrusion |"
s = "\n".join(L)
a = s.index("- **Changes from #20c:**")
s = s[:a] + '''- **v4 (25 Nov 2026), bolts:** Roland's bolts are **M5 × 20 socket head with hex nuts** ([BaiMoure set](https://www.amazon.co.uk/dp/B0FXLZ278T)).
  The base is now **14.5 mm** thick (was 5) so the 20 mm bolt ends **5.5 mm below the extrusion top**: right through
  the 4 mm nut, which sits in the slot channel under the 1.8 mm lip, and 0.5 mm above the slot bottom (2020 slot
  assumed 6.2 mm opening, 1.8 mm lip, 6.0 mm deep, ~11 mm channel; checked with the nuts and bolts modelled). A hex nut
  can't drop in from the top: slide the nuts into the top slot from one end of the front extrusion (loosen that end),
  one per bolt, before putting the station on. If your slot is shallower than 6 mm, add an M5 washer under each head.
''' + s[a:]
rep("![Two-hook frame](images/tool2h_1_tool.png)", "![M5 x 20 + hex nut in the slot](images/tool_m5_1_end.png)\n![Row v4](images/tool_m5_2_row.png)\n![Two-hook frame](images/tool2h_1_tool.png)")
i = s.index("66. **Two hooks, tighter (26 Nov 2026):**"); j = s.index("\n", i)
s = s[:j + 1] + '''67. **Bolts for the stations (25 Nov 2026):** Roland: "I have these screws: BaiMoure M5 Nut and Bolt Sets, 304 Stainless Steel 20mm Hex Socket. Make sure they perfectly fit in the T-slot by making the bottom higher". Stations v4 (#20d / #22 / #22b): base 14.5 mm thick so an M5 × 20 ends 5.5 mm below the extrusion top, through a hex nut in the slot channel and clear of the slot bottom. Bolts and nuts modelled and checked. FUSION67
''' + s[j + 1:]
open(p, "w").write(s)
print("patched")
