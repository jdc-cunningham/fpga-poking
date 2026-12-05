# FPGA Roadmap

Notes from planning chat, 12/04/2026.

## My board

**OrangeCrab 25F** — Lattice ECP5 (LFE5U-25F), 128 MB DDR3, RGB LED, button, microSD, Feather form factor.
USB-C connects **directly to the FPGA** (no separate USB-serial chip), so serial over USB needs a USB core — use a UART adapter instead.

## Toolchain (Windows + VS Code)

- [ ] Install **OSS CAD Suite** (YosysHQ, GitHub releases) — includes:
  - `yosys` — synthesis
  - `nextpnr-ecp5` — place & route
  - `ecppack` — makes the bitstream
  - `dfu-util` — uploads to the board
  - `iverilog` / `verilator` + `gtkwave` — simulation and waveform viewing
- [ ] VS Code extension: **Verilog-HDL/SystemVerilog** (mshr-h) or **TerosHDL**
- [ ] Run **Zadig** once to give the OrangeCrab's DFU device the **WinUSB** driver (common Windows gotcha)
- [ ] Clone `orangecrab-hardware/orangecrab-examples` for working blink examples and the pin file (`.pcf`)
- [ ] Set up Makefile + VS Code `tasks.json` so build + flash is one keystroke

**Flashing:** hold the button while plugging in USB-C (enters bootloader), then `dfu-util -D blink.dfu`.

No vendor IDE (Lattice Diamond) needed.

## Language: Verilog

- Open toolchain reads Verilog natively; VHDL only works through the GHDL plugin (rougher)
- Nearly all OrangeCrab / ECP5 examples are Verilog
- Less boilerplate, so you get to blinking lights faster
- SystemVerilog later; VHDL worth knowing for defense / aerospace / European industry

## Project ladder

- [ ] **1. Blink the RGB LED** — proves the whole chain from code to upload works
- [ ] **2. Breathing LED (PWM)** — fade colours; counters, comparators, clock division
- [ ] **3. Button + state machine** — debounce the button, cycle LED modes
- [ ] **4. Simulate before flashing** — testbench + GTKWave; make this a habit
- [ ] **5. UART "Hello World"** — buy a **3.3V USB-serial adapter** (~$5), send text to the PC, then echo what you type
- [ ] **6. Drive real hardware** — WS2812 LED strip, servo, 7-segment display, or SPI sensor
- [ ] **7. Main goal: your own CPU** — small RISC-V core in Verilog, run a C program on it
  - Then try **LiteX**: full RISC-V system using the DDR3; `linux-on-litex-vexriscv` can boot Linux on the OrangeCrab

**Stretch idea:** LLM writes a Verilog module → checked automatically in simulation → built and flashed.

## Partial reconfiguration (for the "hot-swap hardware" idea)

The ECP5 **can't** do partial reconfiguration — reprogramming replaces the whole design and clears its state. Lattice, Gowin, and the open-source toolchains don't support it.

**AMD (Xilinx) 7-series and newer** support it (AMD calls it **DFX**, Dynamic Function eXchange), using Vivado. Recent free editions include DFX for smaller chips — check your exact chip before buying.

**Zynq-7000** is the best fit: ARM cores running Linux next to the FPGA fabric, so Linux can swap one region while the rest keeps running.

| Board | Chip | Approx. price | Notes |
|---|---|---|---|
| **PYNQ-Z2** | Zynq 7020 | $150–220 | **Top pick.** Linux + Python/Jupyter, loads hardware "overlays" from Python |
| Digilent Zybo Z7-10 / Z7-20 | Zynq 7010 / 7020 | $200–300 | Well documented, lots of tutorials |
| AMD Kria KV260 | Zynq UltraScale+ | $250–350 | Newer, more powerful; swaps accelerators at runtime |
| Arty A7-35T / Basys 3 | Artix-7 | $130–170 | No ARM cores; works, but needs a soft CPU or PC to drive it |
| EBAZ4205 (used mining board) | Zynq 7010 | $20–40 | Cheapest; hacker project — needs your own JTAG cable and soldering |

Downsides:
- Vivado is huge (tens of GB) and slower than the open tools
- Swappable regions are fixed at build time — swapping cartridges in a fixed slot, not rewiring freely
- The swap takes milliseconds, but each module still takes minutes to build ahead of time

**Plan:** learn the basics on the OrangeCrab first, then move to a PYNQ-Z2 for partial reconfiguration. Verilog carries over; only the tools change.
