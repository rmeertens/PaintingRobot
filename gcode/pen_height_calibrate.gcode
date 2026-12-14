; PEN HEIGHT CALIBRATE: holder +0.2 mm above the paper at the top-right of the paper
; fixture X204.5 Y198.4 -> printer X190.00 Y205.50 Z4.20  (offsets X -14.5 Y +7.1 Z -1.0)
; then: loosen the set screw, let the pen tip rest on the paper, tighten, and draw WITHOUT homing
M104 S0
M140 S0
M107
G21
G90
G28 ; home all (fine with the plunger in and no pen / pen pulled up)
G1 Z24.00 F600
G0 X190.00 Y205.50 F4000 ; top-right of the paper
G1 Z4.20 F300 ; +0.2 mm above the paper
M400
M117 Set pen: tip on paper
; stays here with the motors ON
