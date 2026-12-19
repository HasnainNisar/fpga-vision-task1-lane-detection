# FPGA Vision Open Online Course - Task 1: Lane Detection

Week 1 task of the **FPGA Vision Open Online Course** (H-BRS / UNSL, WiSe 2026/27):

1. Simulate the lane detection algorithm (Sobel edge filter) in C.
2. Simulate the VHDL design with a self-checking testbench.

**Author:** Hasnain Ali, Pakistan

> The C code, VHDL code, testbench and test images used here belong to
> Prof. Marco Winzker (H-BRS) and are **not** included in this repository.
> Get them from the original repository: <https://github.com/Marco-Winzker/FPGA-Vision>.
> This repository contains only my own work: report, results, scripts and notes.

## What I did

| Step | Result |
|---|---|
| C simulation, floating-point (`lane_float`) | Edge images for Street_A, B, C |
| C simulation, fixed-point (`lane_fixed`) | Almost identical to floating-point (rounding differences only) |
| Testbench data (`lane_testbench`) | `stimuli.txt` (input) and `expected.txt` (reference output) |
| VHDL simulation in ModelSim | `Simulation completed, EVERYTHING OK` for a full 1280x720 frame (9,946,120 ns) |
| Hardware output to image (`sim2bmp`) | VHDL output looks the same as the C reference |

Full details with figures: [`report/Task1_Report_Hasnain_Ali.docx`](report/Task1_Report_Hasnain_Ali.docx)

![C fixed-point and VHDL output](images/street_a_original_c_vhdl_comparison.png)

![ModelSim result](images/modelsim_everything_ok.png)

## Problem found on Windows

Street_B and Street_C first gave almost white output images, although the programs
printed `OK ...`. The output file size also differed from the input size.
The cause was in `bmp24_io.c`: BMP files were opened in text mode.
Changing `"r"` to `"rb"` and `"w"` to `"wb"` fixed it. Details: [`fix/bmp24_io_fix.md`](fix/bmp24_io_fix.md).

## How to reproduce

1. Download the original repository (link above) and apply the fix from `fix/bmp24_io_fix.md`.
2. Install GCC (I used GCC 14.2.0 from MSYS2) and ModelSim (Intel FPGA Starter Edition 2020.1).
3. Run `scripts/run_task1.bat` from the `C-Files` folder of the original repository.
4. For the VHDL simulation follow `scripts/modelsim_commands.txt`.

## Repository contents

```
report/    Task 1 report (Word)
images/    my result screenshots and output images
scripts/   commands I used (Windows batch file and ModelSim commands)
fix/       description of the file-mode fix
CREDITS.md credits and sources
```

## Tools

GCC 14.2.0 (MSYS2), ModelSim - Intel FPGA Starter Edition 2020.1, Windows.
