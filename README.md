# VLSI Adder Architecture: CMOS Design, SIMD & FPGA Implementation

A complete digital VLSI design project exploring high-performance carry-lookahead adders—from transistor-level static CMOS design and MAGIC physical layout in TSMC 180 nm to structural Verilog RTL and Spartan-7 FPGA hardware validation.

## Architecture & Layout Highlight

```mermaid
flowchart LR
    subgraph IN["Input Registers (TSPC DFFs)"]
        A0["A[3:0], B[3:0], c0"]
        A1["A[7:4], B[7:4]"]
    end

    subgraph CLA0["Lower 4-bit ELM Core (CLA0)"]
        E0["ELM Tree (20 gates, 142 T)"]
    end

    subgraph GATE["Merged Carry-Gating Cell"]
        N2["NOR2_k1\ncin1 = ~(c4n_0 | SIMD_MODE)"]
    end

    subgraph CLA1["Upper 4-bit ELM Core (CLA1)"]
        E1["ELM Tree (20 gates, 142 T)"]
    end

    subgraph OUT["Output Registers (TSPC DFFs)"]
        O0["S[3:0], c4_0"]
        O1["S[7:4], c8"]
    end

    SIMD["SIMD_MODE\n(0: 8-bit | 1: Dual 4-bit)"] --> N2
    A0 --> E0
    E0 -->|"c4n_0 (~c4)"| N2
    E0 --> O0
    N2 -->|"cin1"| E1
    A1 --> E1
    E1 --> O1
```

| 4-bit ELM Adder Physical Layout (`elm_top`, 296 T, 0 DRC) |
| :---: |
| ![4-bit ELM Adder MAGIC Layout](Part-I/Layouts/Q8/elm_top.png) |
| *Custom TSMC 180 nm static CMOS layout of the registered 4-bit ELM adder core designed in MAGIC VLSI.* |

## Overview

This project develops and evaluates a **4-bit ELM (Kelliher) Carry Look-Ahead Adder** and extends it into an **8-bit SIMD-reconfigurable adder** supporting two live-selectable operating modes:

* **8-bit Mode (`SIMD_MODE = 0`):** A single 8-bit addition datapath with single-cycle inter-block carry propagation.

* **Dual 4-bit Mode (`SIMD_MODE = 1`):** Two independent 4-bit adders operating in parallel with full carry isolation.

Both architectures are verified end-to-end across schematic SPICE simulation, DRC-clean physical layout, post-layout parasitic extraction, RTL simulation, FPGA synthesis, and physical oscilloscope probing.

## Project Structure

### Part I — 4-bit Carry Look-Ahead Adder (ELM)

Design and implementation of a registered 4-bit ELM adder using static CMOS logic in TSMC 180 nm ($V_{DD} = 1.8\text{ V}$).

* ELM tree-based carry-lookahead architecture with parallel partial-sum generation.

* Custom transistor-level standard-cell library (`INV`, `NAND2`, `NOR2`, `OAI21`, `AOI21`, `XOR`/`XNOR`, `MAJ_bar`) with drive-strength sizing ($k = 0.5, 1, 1.5, 3$).

* 11-transistor positive-edge TSPC D flip-flop design and timing characterization ($t_{cq}$, $t_{su}$, $t_h$).

* Automated NGSPICE block-level verification with behavioral golden references and negative control.

* Full MAGIC VLSI layout, parasitic extraction, post-layout $f_{\max}$ bisection, and power/PDP analysis.

### Part II — SIMD-Reconfigurable 8-bit Adder

Extension of the 4-bit ELM core into an 8-bit reconfigurable architecture using two cascaded blocks.

| Mode | Operation | 
| ----- | ----- | 
| `SIMD_MODE = 0` | Single 8-bit addition | 
| `SIMD_MODE = 1` | Two independent 4-bit additions | 

* Merged `NOR2_k1` carry-gating cell ($`c_{in,1} = \overline{\overline{c_{4,0}} + \text{SIMD\_MODE}}`$) tapped directly from internal $\overline{c_{4,0}}$.

* Zero-area-overhead physical layout achieved by placing `NOR2_k1` in the slot vacated by `CLA1`'s removed carry-in DFF.

* Post-layout NGSPICE comparison of Baseline 8-bit vs. SIMD 8-bit (`Mode 0`) vs. Dual 4-bit (`Mode 1`) across delay, power, carry isolation, and Energy-Delay Product (EDP).

### Part III — Verilog RTL & Spartan-7 FPGA Validation

Structural RTL modeling of both adders, followed by Vivado implementation and hardware testing on the **RealDigital Boolean Board** (`xc7s50csga324-1`).

* Structural Verilog (`cla4_reg.v`, `simd_cla8_reg.v`) matching the Part-I/II ELM equations and `NOR2` carry-gating topology.

* Self-checking testbench (`tb_part3.v`) verifying 19 directed vectors across all three configurations in Icarus Verilog and GTKWave.

* Hardware wrapper (`fpga_top.v`) with $100\text{ MHz} \to 97.656\text{ kHz}$ clock division, manual LED testing (`SW15 = 0`), and a built-in $24.414\text{ kHz}$ worst-case carry-ripple generator (`SW15 = 1`).

* Physical oscilloscope validation of 4-bit carry ripple, 8-bit carry propagation, and dual 4-bit carry isolation.

## Key Results

### 4-bit ELM Adder (TSMC 180 nm, 1.8 V)

| Parameter | Schematic | Post-Layout (Extracted) | 
| ----- | ----- | ----- | 
| Combinational gates / transistors | 20 / 142 | 20 / 142 | 
| Total transistors (incl. 14 TSPC DFFs) | 296 | 296 | 
| DRC / functional errors | — / 0 of 26 | 0 / 0 of 26 | 
| Worst-case combinational delay ($t_{pd,\max}$) | 425.1 ps | 459.1 ps | 
| Simulated functional $f_{\max}$ limit | 1.57 GHz (635.0 ps) | 1.52 GHz (657.8 ps) | 
| Reliable operating point (+10% margin) | 1.43 GHz (698.5 ps) | 1.38 GHz (723.6 ps) | 

### 8-bit SIMD-Reconfigurable Adder (Post-Layout, $T_{clk} = 1.30\text{ ns}$ / $769.2\text{ MHz}$)

| Parameter | Baseline 8-bit | SIMD 8-bit (`Mode 0`) | SIMD Dual 4-bit (`Mode 1`) | 
| ----- | ----- | ----- | ----- | 
| Total transistors | 581 | 585 (+0.69%) | 585 | 
| Core layout area (MAGIC, DRC = 0) | $826 \times 1650\,\lambda^2$ | $826 \times 1650\,\lambda^2$ (0% overhead) | $826 \times 1650\,\lambda^2$ | 
| Worst-case $t_{pd}$ ($c_0: 0 \to 1$) | 1052.0 ps | **961.9 ps (-8.57%)** | **463.2 ps (-55.97%)** | 
| 10-cycle average power ($P_{\text{avg}}$) | 4.639 mW | 4.651 mW (+0.27%) | 4.585 mW (-1.16%) | 
| Energy-Delay Product ($\text{EDP} = P_{\text{avg}} t_{pd}^2$) | $5.134 \times 10^{-21}\text{ J}\cdot\text{s}$ | $4.303 \times 10^{-21}\text{ J}\cdot\text{s}$ **(-16.18%)** | $0.984 \times 10^{-21}\text{ J}\cdot\text{s}$ **(-80.84%)** | 
| Carry isolation (`CLA0` $\to$ `CLA1`) | N/A | Pass-through | 1.27 mV peak (SPICE) | 

> **Why is the SIMD 8-bit adder faster than the baseline?** Instead of gating $c_{4,0}$ after `CLA0`'s downsized `INV_k05` output inverter, the SIMD design taps internal $\overline{c_{4,0}}$ directly into a single `NOR2_k1` cell ($`c_{in,1} = \overline{\overline{c_{4,0}} + \text{SIMD\_MODE}}`$). Merging carry inversion and gating provides $2\times$ effective drive across the inter-block `metal3` wire while fitting inside the slot vacated by `CLA1`'s removed carry-in DFF (0% area overhead).

### FPGA Implementation (Spartan-7 `xc7s50csga324-1`, Boolean Board)

| Parameter | Implemented Value | Available / Constraint | 
| ----- | ----- | ----- | 
| Slice LUTs | 17 (0.05%) | 32,600 | 
| Slice Flip-Flops | 41 (0.06%) | 65,200 | 
| BRAM / URAM / DSP | 0 / 0 / 0 | 75 / 0 / 120 | 
| Worst Negative Slack (WNS) | +6.693 ns | $\ge 0\text{ ns}$ (100 MHz / 10 ns) | 
| Worst Hold Slack (WHS) | +0.324 ns | $\ge 0\text{ ns}$ | 
| Failed Routes | 0 | 0 | 
| Total On-Chip Power | 0.101 W | Static + dynamic estimate | 

All 19 directed RTL test vectors passed with `0` errors. Hardware probing on a Keysight EDUX1052A oscilloscope verified exact `24.414 kHz` carry propagation on $s_3$ and $s_7$ in 4-bit and 8-bit modes, and clean DC `3.3 V` carry isolation on $s_7$ in dual 4-bit mode.

## Hardware & Layout Showcase

| 8-bit SIMD MAGIC Layout (`585 T`, `0` DRC) | RTL Simulation (`SIMD_MODE` 0 $\to$ 1) | 
| ----- | ----- | 
| ![8-bit SIMD Layout](Part-II/Layouts/elm8_simd.png) | ![SIMD GTKWave](Part-III/Q1/SIMD_Verification.png) | 

| Oscilloscope: 8-bit Mode (`s7` tracks `c0` at `24.414 kHz`) | Oscilloscope: Dual 4-bit Mode (`s7` isolated at `3.3 V`) | 
| ----- | ----- | 
| ![DSO 8-bit Mode](Part-III/Q2/dso_capture2_8bit.jpg) | ![DSO Dual 4-bit Mode](Part-III/Q2/dso_capture3_dual4bit.jpg) | 

## Quick Start

```bash
# 1. Run Part-III RTL simulation (Icarus Verilog)
cd Part-III/Q1
iverilog -o part3_sim cla4_reg.v simd_cla8_reg.v tb_part3.v && vvp part3_sim

# 2. Run Part-II post-layout delay comparison (NGSPICE)
cd ../../Part-II/Netlists
ngspice -b p2_q3_q4a_delay.cir
```

Full methodology, transistor sizing derivations, and waveform analysis are documented in [`Report.pdf`](Report.pdf).

## Tools & Technologies

* **Circuit Simulation:** NGSPICE

* **Physical Design & Layout:** MAGIC VLSI

* **Technology:** TSMC 180 nm ($\lambda = 0.09\,\mu\text{m}$)

* **Hardware Description Language:** Verilog HDL

* **RTL Simulation:** Icarus Verilog & GTKWave

* **FPGA Design Suite:** Xilinx Vivado 2019.2

* **Hardware Platform:** RealDigital Boolean Board (Spartan-7 `xc7s50csga324-1`)

* **Measurement:** Keysight EDUX1052A Digital Storage Oscilloscope

## References

1. T. P. Kelliher, R. M. Owens, M. J. Irwin, and T.-T. Hwang, "ELM—a fast addition algorithm discovered by a program," *IEEE Transactions on Computers*, 1992.

2. C. Nagendra, M. J. Irwin, and R. M. Owens, "Area-time-power tradeoffs in parallel adders," *IEEE Transactions on Circuits and Systems*, 1992.

3. J. M. Rabaey, *Digital Integrated Circuits: A Design Perspective*.

## Author

**Aditya Joshi**

IIIT Hyderabad

*This project explores the complete digital VLSI design flow, connecting Boolean architecture, transistor-level circuit design, physical implementation, timing and power optimization, RTL verification, and FPGA-based hardware validation.*
