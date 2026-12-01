; TOOL CHANGE TEST: port(s) 1, 8 time(s) each, station moves at 50 % of their speed
; settings tools c0117b65
; AUTOMATIC TOOL CHANGES: the head must be EMPTY (all tools in the station) when this starts
; NO HOMING: only for a printer that is already homed
G21
G90
G1 Z50.00 F600 ; bed well down first
G28 X Y ; re-home X/Y (head empty)
; ===== TEST 1/8: slot 1 (yellow), pick-up 1 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station
G0 X16.50 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-5.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y46.00 F4000
G0 X0.00 F4000 ; back inside X 0-220 (still clear of the station)
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 1: put the tool back in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-5.50 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X16.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y46.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 2/8: slot 1 (yellow), pick-up 2 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station
G0 X16.50 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-5.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y46.00 F4000
G0 X0.00 F4000 ; back inside X 0-220 (still clear of the station)
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 1: put the tool back in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-5.50 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X16.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y46.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 3/8: slot 1 (yellow), pick-up 3 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station
G0 X16.50 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-5.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y46.00 F4000
G0 X0.00 F4000 ; back inside X 0-220 (still clear of the station)
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 1: put the tool back in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-5.50 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X16.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y46.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 4/8: slot 1 (yellow), pick-up 4 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station
G0 X16.50 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-5.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y46.00 F4000
G0 X0.00 F4000 ; back inside X 0-220 (still clear of the station)
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 1: put the tool back in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-5.50 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X16.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y46.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 5/8: slot 1 (yellow), pick-up 5 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station
G0 X16.50 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-5.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y46.00 F4000
G0 X0.00 F4000 ; back inside X 0-220 (still clear of the station)
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 1: put the tool back in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-5.50 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X16.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y46.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 6/8: slot 1 (yellow), pick-up 6 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station
G0 X16.50 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-5.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y46.00 F4000
G0 X0.00 F4000 ; back inside X 0-220 (still clear of the station)
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 1: put the tool back in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-5.50 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X16.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y46.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 7/8: slot 1 (yellow), pick-up 7 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station
G0 X16.50 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-5.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y46.00 F4000
G0 X0.00 F4000 ; back inside X 0-220 (still clear of the station)
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 1: put the tool back in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-5.50 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X16.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y46.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 8/8: slot 1 (yellow), pick-up 8 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station
G0 X16.50 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-5.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y46.00 F4000
G0 X0.00 F4000 ; back inside X 0-220 (still clear of the station)
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 1: put the tool back in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G0 Y46.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-5.50 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X16.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y46.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
G1 Z50.00 F600
G0 X220.00 Y220.00 F4000 ; park top-right
M400
M84 X Y ; X/Y motors off (Z stays on)
M117 Tool test done
