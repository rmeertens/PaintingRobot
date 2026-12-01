# Ender 5 pen plotter firmware: X down to -25, no heaters (28 Nov / 1 Dec 2026)

TH3D Unified U1.R2.B3 (the version already on the printer, Marlin 1.1.9 based), configured for the Ender 5 with two
changes in `Configuration.h`:

- `#define ENDER5` (stock Ender 5, 8-bit Creality board, Sanguino 1284p)
- `#define HOME_ADJUST`, `X_HOME_ADJUST_LOCATION -25`, `Y_HOME_ADJUST_LOCATION 0`
- mesh bed leveling stays off (the old build had it; not needed for the pen plotter)
- `#define PEN_PLOTTER_FAST_CANCEL` (1 Dec, "whenever I cancel it feels like there is a delay"): Marlin keeps up to 16
  planned moves, so after a cancel the printer drew on for a few seconds. This turns on `EMERGENCY_PARSER` and the
  extended `M115` capability report: `M410` (quick stop, drops all planned moves), `M108` and `M112` are read straight
  off the serial line even when the queue is full, and OctoPrint (seeing `Cap:EMERGENCY_PARSER:1`) sends them ahead of
  everything else. The paint rig's Cancel sends `M410` right after cancelling; also put `M410` as the first line of
  OctoPrint's *Settings > GCODE Scripts > After print job is cancelled*.
- 1 Dec, second build: with the capability report on, M115 also claimed `Cap:AUTOREPORT_TEMP:1`, but TH3D leaves M155
  out of the Ender 5 (SLIM_1284P) build, so OctoPrint waited for temperature reports that never came ("Too many
  consecutive timeouts"). Auto-reporting is now off on this board: M115 says `AUTOREPORT_TEMP:0` and OctoPrint polls
  with M105 as before.
- `#define PEN_PLOTTER_NO_HEATERS` (1 Dec, Roland: "remove the ability to heat the board, and also remove the ability
  to stop if we don't receive a temperature"):
  - no heated bed: bed sensor off (`TEMP_SENSOR_BED 0`), so the bed heater is never switched on and `M140` / `M190`
    do nothing;
  - the hotend can't heat either: a dummy sensor (`TEMP_SENSOR_0 998`) always reads 20 °C and `HEATER_0_MAXTEMP 22`
    limits any set temperature to 17 °C, below what it reads, so the heater output stays 0 (`M104 S200` sets 17);
  - so no MINTEMP / MAXTEMP / heating-failed / thermal-runaway stops, even with the thermistors unplugged
    (thermal protection is compiled out; with no heater that can switch on there is nothing for it to protect).
  The LCD and OctoPrint will always show 20 °C for the hotend and no bed. `M109 R…` (wait to cool) would wait forever;
  the paint rig never sends it.

So G-code may use **X -25 ... 220** (was 0 ... 220). Homing, X 0 ... 220 and Y are exactly as before.
Compiled and checked here: 104,280 bytes of 130,048 (80 %).

Checked against the printer's `M503` (1 Dec 2026): Z 400 steps/mm (old leadscrew, so no `ENDER5_NEW_LEADSCREW`),
E 95, max feedrates 200/200/15/50, max accel 500/800/500/5000, accel 500, jerk 7/7/0.3/5: all the same as this
build's defaults. Only the hotend PID was tuned (`M301 P22.20 I1.08 D114.00`); it no longer matters, as the hotend can't heat.

Files:
- `TH3DUF_R2_ender5_xmin-25.hex`: ready to flash (no bootloader inside; the board's bootloader stays)
- `TH3DUF_R2_U1.R2.B3_ender5_xmin-25.zip`: the full source, to open in the Arduino IDE instead

## Before flashing
1. Send `M503` and save the reply (steps/mm, PID, Z offset). If it shows `M92 ... Z800`, the printer has the newer Z
   leadscrew: also uncomment `#define ENDER5_NEW_LEADSCREW` (use the source zip, not the .hex).
2. Stop the paint rig control panel (and anything else using the printer's USB port), or flashing fails with
   "access denied" / "resource busy".

## Flash from OctoPrint (the printer is plugged into OctoPrint)
Settings > Plugin Manager > Get More > "Firmware Updater", restart OctoPrint; on the OctoPrint computer
`sudo apt install avrdude`; Settings > Firmware Updater: avrdude, ATmega1284p, `/usr/bin/avrdude`, programmer
arduino, 115200 baud; upload `TH3DUF_R2_ender5_xmin-25.hex`, Flash from file.

## Or flash from the Mac (OctoPrint: Disconnect, move the USB cable to the Mac, Terminal)
```
brew install avrdude
ls /dev/cu.usbserial*            # the printer's port
avrdude -p m1284p -c arduino -P /dev/cu.usbserial-XXXX -b 115200 -D -U flash:w:TH3DUF_R2_ender5_xmin-25.hex:i
```
If it says "not in sync" / "programmer is not responding", the board has no bootloader: flashing then needs an ISP
programmer (Arduino Uno as ISP or USBasp), see TH3D's bootloader guide.

## After flashing
1. `M502` then `M500` (load and save the new defaults).
2. `M105` should answer `T:20.00 /0.00` and no bed (`B:`); `M104 S200` then `M105` shows a target of 17.
3. `M115` should list `Cap:EMERGENCY_PARSER:1`. In OctoPrint, disconnect and connect again once so it picks that up.
4. `G28 X Y`, `G1 X0 F1500`, `G1 X-11 F600`, `M114`: the head should move 11 mm left of X 0 and report X:-11.00.
