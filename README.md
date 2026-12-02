# VLSI Adder Architecture: CMOS Design, SIMD & FPGA Implementation

A complete VLSI design project exploring high-performance carry-lookahead adders, from transistor-level CMOS implementation and physical layout to Verilog RTL and FPGA hardware validation.

## Overview

This project develops and evaluates a **4-bit ELM (Kelliher) Carry Look-Ahead Adder** and extends it into an **8-bit SIMD-reconfigurable adder** capable of operating in two configurations:

- **8-bit mode:** A single 8-bit adder.
- **Dual 4-bit mode:** Two independent 4-bit adders operating in parallel.

The designs are implemented and verified across transistor-level SPICE simulations, physical layouts, RTL simulations, FPGA synthesis, and hardware testing.

## Project Structure

### Part I — 4-bit Carry Look-Ahead Adder

Design and implementation of a 4-bit ELM adder using static CMOS logic.

Key aspects:
- ELM tree-based carry-lookahead architecture.
- Transistor-level implementation of NAND, NOR, OAI, AOI, XOR/XNOR and majority gates.
- Positive-edge TSPC D flip-flop design.
- Transistor sizing and optimization.
- NGSPICE block-level functional verification.
- Clock-to-Q, setup and hold-time characterization.
- Individual standard-cell layouts using MAGIC.
- Full adder layout, parasitic extraction and post-layout verification.
- Power, delay and power-delay product analysis.

### Part II — SIMD-Reconfigurable 8-bit Adder

Extension of the 4-bit architecture using two cascaded ELM adder blocks.

Two operating modes are supported:

| Mode | Operation |
|---|---|
| SIMD MODE = 0 | Single 8-bit addition |
| SIMD MODE = 1 | Two independent 4-bit additions |

Key aspects:
- Cascaded 4-bit ELM adder architecture.
- Inter-block carry propagation and carry-gating logic.
- Merged NOR2 carry-gating implementation.
- Transistor-level design and layout.
- NGSPICE functional and timing verification.
- Baseline versus SIMD architecture comparison.
- Post-layout power and energy-delay analysis.

### Part III — Verilog and FPGA Implementation

RTL implementation of both architectures, followed by FPGA synthesis and physical hardware validation.

Key aspects:
- Structural Verilog modeling of the ELM carry tree.
- Registered 4-bit adder implementation.
- Registered 8-bit SIMD-reconfigurable adder.
- Self-checking Verilog testbench.
- Directed functional test vectors for all three operating configurations.
- RTL simulation using Icarus Verilog and GTKWave.
- FPGA synthesis and implementation using Xilinx Vivado 2019.2.
- Hardware validation on a Spartan-7 FPGA.
- Oscilloscope-based verification of carry propagation and isolation.

## Key Results

### 4-bit ELM Adder

| Parameter | Result |
|---|---:|
| Technology | TSMC 180 nm |
| Supply voltage | 1.8 V |
| Combinational gates | 20 |
| Combinational transistors | 142 |
| Post-layout DRC errors | 0 |
| Post-layout functional errors | 0 / 26 vectors |
| Post-layout maximum delay | 458.9 ps |
| Post-layout operating frequency | 1.43 GHz |

### 8-bit SIMD-Reconfigurable Adder

The SIMD implementation introduces only four additional transistors compared with the baseline 8-bit architecture.

| Parameter | Baseline 8-bit | SIMD 8-bit |
|---|---:|---:|
| Total transistors | 581 | 585 |
| Core area overhead | — | 0% |
| Post-layout DRC errors | 0 | 0 |
| Delay in 8-bit mode | 1052.0 ps | 961.9 ps |

The SIMD architecture achieves:
- 8.57% lower delay in 8-bit mode.
- 16.18% lower energy-delay product in 8-bit mode.
- 80.84% lower energy-delay product in dual 4-bit mode compared with the baseline 8-bit architecture.
- Two parallel 4-bit addition datapaths in dual 4-bit mode.

### FPGA Implementation

| Parameter | Result |
|---|---:|
| Target FPGA | Spartan-7 |
| LUT utilization | 17 |
| Flip-flops | 41 |
| Worst Negative Slack | +6.693 ns |
| Worst Hold Slack | +0.324 ns |
| Failed routes | 0 |
| On-chip power estimate | 0.101 W |

All 19 directed RTL test vectors passed, and hardware measurements confirmed both 8-bit carry propagation and dual 4-bit carry isolation.

## Tools & Technologies

- **Circuit Simulation:** NGSPICE
- **Physical Design & Layout:** MAGIC VLSI
- **Technology:** TSMC 180 nm
- **Hardware Description Language:** Verilog HDL
- **RTL Simulation:** Icarus Verilog
- **Waveform Analysis:** GTKWave
- **FPGA Design Suite:** Xilinx Vivado 2019.2
- **Hardware Platform:** Spartan-7 FPGA
- **Measurement:** Keysight EDUX1052A Digital Storage Oscilloscope

## References

1. T. P. Kelliher, R. M. Owens, M. J. Irwin, and T.-T. Hwang, "ELM—a fast addition algorithm discovered by a program," *IEEE Transactions on Computers*, 1992.
2. C. Nagendra, M. J. Irwin, and R. M. Owens, "Area-time-power tradeoffs in parallel adders," *IEEE Transactions on Circuits and Systems*, 1992.
3. J. M. Rabaey, *Digital Integrated Circuits: A Design Perspective*.

## Author

**Aditya Joshi**

IIIT Hyderabad

Student ID: 2025112003

---

*This project explores the complete digital VLSI design flow, connecting Boolean architecture, transistor-level circuit design, physical implementation, timing and power optimization, RTL verification, and FPGA-based hardware validation.*
