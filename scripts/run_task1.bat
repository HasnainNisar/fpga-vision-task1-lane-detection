@echo off
REM Run this file from the C-Files folder of the original FPGA-Vision repository
REM (after applying the fix in fix/bmp24_io_fix.md).

gcc -std=gnu89 -w -o lane_float lane_float.c -lm
gcc -std=gnu89 -w -o lane_fixed lane_fixed.c -lm
gcc -std=gnu89 -w -o lane_testbench lane_testbench.c -lm
gcc -std=gnu89 -w -o sim2bmp sim2bmp.c -lm

for %%i in (A B C) do (
  lane_float ..\Test_Images\Street_%%i
  lane_fixed ..\Test_Images\Street_%%i
)

REM data for the VHDL testbench
lane_testbench ..\Test_Images\Street_A

echo Done. Compare the *_edge_float.bmp and *_edge_fixed.bmp files in Test_Images.
