# FPGA Vision Open Online Course: Task 1, Lane Detection

Week 1 task of the **FPGA Vision Open Online Course** (Hochschule Bonn-Rhein-Sieg / Universidad Nacional de San Luis, WiSe 2026/27):

1. Simulate the lane detection algorithm (Sobel edge filter) in C.
2. Simulate the VHDL design with a self-checking testbench.

**Author:** Hasnain Ali, Pakistan

> The C code, VHDL code, testbench and test images belong to **Prof. Marco Winzker** (H-BRS) and come from
> <https://github.com/Marco-Winzker/FPGA-Vision>. This repository documents my own work with them:
> report, results, scripts and notes. See [CREDITS.md](CREDITS.md).

---

## Summary

| Step | Result |
|---|---|
| C simulation, floating-point (`lane_float`) | Edge images for Street_A, B and C |
| C simulation, fixed-point (`lane_fixed`) | Almost identical to floating-point (small rounding differences) |
| Testbench data (`lane_testbench`) | `stimuli.txt` (input) and `expected.txt` (reference output) |
| VHDL simulation in ModelSim | `Simulation completed, EVERYTHING OK` for a full 1280 x 720 frame |
| Hardware output converted to an image (`sim2bmp`) | VHDL output matches the C reference |

Full report with all details: [`report/Task1_Report_Hasnain_Ali.docx`](report/Task1_Report_Hasnain_Ali.docx)

---

## 1. C simulation: edge detection results

Each row shows the original test image, the floating-point result and the fixed-point result.
Edges (lane markings, guardrails, poles, signs) appear as dark lines on white.

<table>
  <tr>
    <th></th>
    <th>Original</th>
    <th>Floating-point<br><code>lane_float</code></th>
    <th>Fixed-point<br><code>lane_fixed</code></th>
  </tr>
  <tr>
    <td align="center"><b>Street_A</b></td>
    <td><img src="images/street_A.bmp" width="260" alt="Street_A original"></td>
    <td><img src="images/street_a_edge_float.png" width="260" alt="Street_A floating-point"></td>
    <td><img src="images/street_a_edge_fixed.png" width="260" alt="Street_A fixed-point"></td>
  </tr>
  <tr>
    <td align="center"><b>Street_B</b></td>
    <td><img src="images/street_B.bmp" width="260" alt="Street_B original"></td>
    <td><img src="images/Street_B_edge_float.bmp" width="260" alt="Street_B floating-point"></td>
    <td><img src="images/street_b_edge_fixed.jpg" width="260" alt="Street_B fixed-point"></td>
  </tr>
  <tr>
    <td align="center"><b>Street_C</b></td>
    <td><img src="images/street_C.bmp" width="260" alt="Street_C original"></td>
    <td><img src="images/Street_C_edge_float.bmp" width="260" alt="Street_C floating-point"></td>
    <td><img src="images/street_c_edge_fixed.png" width="260" alt="Street_C fixed-point"></td>
  </tr>
</table>

Observations:

- The fixed-point version (luminance `5R + 9G + 2B`, integer square root) gives almost the same picture as floating-point. The differences come from rounding.
- Street_C is a grey, low-contrast scene, so its edges are lighter than in the other two images.
- The original test images are by M. Winzker (H-BRS) and are shown only to compare the results.

---

## 2. VHDL design verified against the C reference

The testbench `sim_lane.vhd` sends the image pixel by pixel to the VHDL design, collects the output and compares
it with the expected file of the C program. All pixels matched:

![ModelSim result](images/modelsim_everything_ok.png)

- Simulation ended at **9,946,120 ns** with `Simulation completed, EVERYTHING OK`.
- ModelSim shows this as "Failure": the testbench stops the simulation on purpose with `severity failure`.
- The first two rows and columns are not compared, because the 3 x 3 filter has no complete window there.

The simulated hardware output (`street_0_response.txt`) was converted back to an image with `sim2bmp`.
Left to right: original input, C fixed-point output, output of the VHDL design.

![Original, C output and VHDL output](images/street_a_original_c_vhdl_comparison.png)

---

## 3. Problem found on Windows

Street_B and Street_C first gave almost white output images, although the programs printed `OK ...`.
The output files also had a different size than the input (all inputs have 2,764,854 bytes):

| Output file | Size before fix (bytes) | Size after fix (bytes) |
|---|---|---|
| Street_A_edge_float.bmp | 2,765,064 | 2,764,854 |
| Street_A_edge_fixed.bmp | 2,765,055 | 2,764,854 |
| Street_B_edge_float.bmp | 2,765,055 | 2,764,854 |
| Street_B_edge_fixed.bmp | 2,765,037 | 2,764,854 |
| Street_C_edge_float.bmp / _fixed.bmp | 2,764,854 (image all white) | 2,764,854 |

**Cause:** `bmp24_io.c` opened the binary BMP files in text mode. On Windows this changes bytes when writing
and stops reading at the byte `0x1A`.

**Fix:** change `"r"` to `"rb"` (line 124) and `"w"` to `"wb"` (line 188). Details: [`fix/bmp24_io_fix.md`](fix/bmp24_io_fix.md).

Lesson: a program that prints `OK` is not necessarily correct. Comparing file sizes and looking at the output found the bug.

---

## How to reproduce

1. Download the original repository (link above) and apply the fix from `fix/bmp24_io_fix.md`.
2. Install GCC (I used GCC 14.2.0 from MSYS2) and ModelSim (Intel FPGA Starter Edition 2020.1).
3. Run `scripts/run_task1.bat` from the `C-Files` folder of the original repository.
4. For the VHDL simulation follow `scripts/modelsim_commands.txt`.

## Repository contents

```
report/     Task 1 report (Word)
images/     test images, C results, ModelSim screenshot, comparison
scripts/    commands I used (Windows batch file, ModelSim commands)
fix/        description of the file-mode fix
CREDITS.md  credits and sources
```

## Tools

GCC 14.2.0 (MSYS2), ModelSim - Intel FPGA Starter Edition 2020.1, Windows.

## Credits

- **FPGA Vision Open Online Course**, Hochschule Bonn-Rhein-Sieg (H-BRS) and Universidad Nacional de San Luis (UNSL), by Andrea Schwandt, Alejandro Nuñez Manquez and Martín Guevara Lucero.
- **Prof. Dr. Marco Winzker** (H-BRS): FPGA Vision repository (C code, VHDL design, testbench, test images) and the FPGA Vision Remote Lab.
  - Repository: <https://github.com/Marco-Winzker/FPGA-Vision>
  - Remote lab: <https://www.h-brs.de/de/fpga-vision-lab>

Thank you to the course team for organising this open course and the remote lab.
More credits and notes: [CREDITS.md](CREDITS.md).
