# File-mode fix in bmp24_io.c

File: `C-Files/bmp24_io.c` of the original FPGA-Vision repository.

| Line | Original | Changed to |
|---|---|---|
| 124 | `fopen(filename,"r")` | `fopen(filename,"rb")` |
| 188 | `fopen(filename,"w")` | `fopen(filename,"wb")` |

## Why

A BMP file is binary. On Windows, text mode changes binary data:
`0x0A` is written as `0x0D 0x0A`, and the byte `0x1A` is treated as end of file when reading.
Reading stopped early and the rest of the image stayed empty (white).
Output files also had a different size than the input.

## How I found it

All inputs have 2,764,854 bytes, but some outputs had other sizes (for example 2,765,055).
After the change, every output file has exactly 2,764,854 bytes and shows a complete edge image.

After the change recompile all programs, and recreate the testbench files.
