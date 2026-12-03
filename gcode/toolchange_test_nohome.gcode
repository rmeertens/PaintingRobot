; TOOL CHANGE TEST: port(s) 1, 2, 3, 4, random order of 40 pick-ups: 4, 2, 1, 2, 3, 2, 4, 1, 3, 2, 1, 2, 4, 3, 1, 3, 2, 3, 4, 3, 4, 1, 4, 2, 4, 2, 3, 2, 3, 2, 4, 2, 3, 1, 4, 1, 3, 4, 1, 2, station moves at 50 % of their speed
; settings tools 2f24d802
; AUTOMATIC TOOL CHANGES: the head must be EMPTY (all tools in the station) when this starts
; NO HOMING: only for a printer that is already homed
G21
G90
G1 Z50.00 F600 ; bed well down first
G28 X Y ; re-home X/Y (head empty)
; ===== TEST 1/40: slot 4 (black), pick-up 1 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 2/40: slot 2 (red), pick-up 1 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 3/40: slot 1 (yellow), pick-up 1 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X3.25 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-18.75 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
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
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-18.75 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X3.25 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 4/40: slot 2 (red), pick-up 2 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 5/40: slot 3 (green), pick-up 1 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 6/40: slot 2 (red), pick-up 3 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 7/40: slot 4 (black), pick-up 2 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 8/40: slot 1 (yellow), pick-up 2 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X3.25 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-18.75 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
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
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-18.75 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X3.25 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 9/40: slot 3 (green), pick-up 2 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 10/40: slot 2 (red), pick-up 4 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 11/40: slot 1 (yellow), pick-up 3 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X3.25 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-18.75 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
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
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-18.75 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X3.25 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 12/40: slot 2 (red), pick-up 5 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 13/40: slot 4 (black), pick-up 3 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 14/40: slot 3 (green), pick-up 3 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 15/40: slot 1 (yellow), pick-up 4 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X3.25 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-18.75 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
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
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-18.75 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X3.25 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 16/40: slot 3 (green), pick-up 4 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 17/40: slot 2 (red), pick-up 6 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 18/40: slot 3 (green), pick-up 5 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 19/40: slot 4 (black), pick-up 4 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 20/40: slot 3 (green), pick-up 6 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 21/40: slot 4 (black), pick-up 5 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 22/40: slot 1 (yellow), pick-up 5 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X3.25 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-18.75 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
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
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-18.75 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X3.25 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 23/40: slot 4 (black), pick-up 6 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 24/40: slot 2 (red), pick-up 7 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 25/40: slot 4 (black), pick-up 7 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 26/40: slot 2 (red), pick-up 8 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 27/40: slot 3 (green), pick-up 7 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 28/40: slot 2 (red), pick-up 9 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 29/40: slot 3 (green), pick-up 8 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 30/40: slot 2 (red), pick-up 10 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 31/40: slot 4 (black), pick-up 8 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 32/40: slot 2 (red), pick-up 11 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 33/40: slot 3 (green), pick-up 9 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 34/40: slot 1 (yellow), pick-up 6 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X3.25 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-18.75 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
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
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-18.75 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X3.25 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 35/40: slot 4 (black), pick-up 9 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 36/40: slot 1 (yellow), pick-up 7 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X3.25 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-18.75 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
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
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-18.75 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X3.25 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 37/40: slot 3 (green), pick-up 10 of 10 =====
; >>> TOOL pick 3: pick up the tool in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X140.50 F4000 ; opposite port 3
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X118.50 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 3: put the tool back in slot 3 (green)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X118.50 F4000 ; opposite port 3's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X140.50 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 38/40: slot 4 (black), pick-up 10 of 10 =====
; >>> TOOL pick 4: pick up the tool in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X198.00 F4000 ; opposite port 4
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X220.00 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 4: put the tool back in slot 4 (black)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X220.00 F4000 ; opposite port 4's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X198.00 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 39/40: slot 1 (yellow), pick-up 8 of 8 =====
; >>> TOOL pick 1: pick up the tool in slot 1 (yellow)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S0 ; soft endstops off: this slot's moves go outside X 0-220
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X3.25 F4000 ; opposite port 1
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X-18.75 F450 ; slide left 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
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
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X-18.75 F4000 ; opposite port 1's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X3.25 F450 ; slide right 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M211 S1 ; soft endstops back on
M220 R ; restore the speed override
; <<< TOOL
; ===== TEST 40/40: slot 2 (red), pick-up 12 of 12 =====
; >>> TOOL pick 2: pick up the tool in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before picking up (head empty, Z untouched)
G0 Y70.00 F4000 ; in front of the station
G0 X60.75 F4000 ; opposite port 2
G1 Y13.00 F4000
G1 Y0.00 F300 ; onto the tool: the magnets snap on, the cones seat
M400
G4 P300
G1 X82.75 F450 ; slide right 22 mm out of the port
G1 Y13.00 F450 ; back out of the window
G0 Y70.00 F4000
G28 X Y ; re-home X/Y with the new tool on (bed down, Z untouched)
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
; >>> TOOL park 2: put the tool back in slot 2 (red)
M400
M220 B ; save the speed override
M220 S100 ; tool moves at their real speed
G90
M211 S1 ; soft endstops on (they may still be off after a Go to entrance outside X 0-220)
G1 Z50.00 F600 ; bed well down
G28 X Y ; re-home X/Y before parking (bed down, Z untouched)
G0 Y70.00 F4000 ; in front of the station, hook clear of the parked tools
G0 X82.75 F4000 ; opposite port 2's window
G1 Y13.00 F4000
G1 Y0.00 F300 ; hook through the window
G1 X60.75 F450 ; slide left 22 mm to the end stop
M400
G4 P300
G1 Y13.00 F450 ; back off: the lips hold the hook, the magnets let go
G0 Y70.00 F4000
M400
M220 R ; restore the speed override
; <<< TOOL
G1 Z50.00 F600
G0 X220.00 Y220.00 F4000 ; park top-right
M400
M84 X Y ; X/Y motors off (Z stays on)
M117 Tool test done
