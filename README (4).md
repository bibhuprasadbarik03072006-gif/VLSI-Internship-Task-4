# VLSI Design Internship – Task 4
### RTL Design of Finite State Machines (FSM) and Control Units
**Maincrafts Technology**

## Overview
This task moves from the sequential circuits of Task 3 (flip-flops, registers, counters) into
**control-driven digital design** using Finite State Machines. Four FSM-based designs were
implemented in Verilog, each with a self-checking testbench.

## Designs

| # | Module | File | Description |
|---|--------|------|-------------|
| 1 | Moore FSM | `moore_fsm.v` | Basic 3-state cycling machine, S0 → S1 → S2 → S0 |
| 2 | Mealy FSM | `mealy_fsm.v` | Output high when `in = 1` while in state S1 |
| 3 | Traffic Light Controller | `traffic_light.v` | Moore FSM cycling RED → GREEN → YELLOW → RED |
| 4 | Sequence Detector | `sequence_detector.v` | Overlapping detector for the pattern `1011` |

## Testbenches
- `tb_moore_fsm.v`
- `tb_mealy_fsm.v`
- `tb_traffic_light.v`
- `tb_sequence_detector.v`

Each testbench generates a 10 ns period clock, applies an asynchronous reset pulse, drives a
representative input stimulus, and dumps a VCD file for waveform inspection.

## Tools Used
- [EDA Playground](https://www.edaplayground.com/) (browser-based, no installation)
- Icarus Verilog (simulation)
- GTKWave (waveform viewing)

## How to Simulate
```bash
# Example for the sequence detector
iverilog -o seq.out sequence_detector.v tb_sequence_detector.v
vvp seq.out
gtkwave sequence_detector.vcd
```
Repeat with the corresponding design/testbench pair for the other three modules.

## Key Design Notes
- All FSMs use **synchronous state transitions** with an **asynchronous active-high reset**.
- The Mealy FSM output is registered (rather than purely combinational) to avoid glitches, at the
  cost of one cycle of latency.
- The sequence detector returns to **S1** (not S0) immediately after a match when the matching bit
  is `1`, which correctly handles **overlapping** occurrences of `1011` (e.g. `1011011`).

## Deliverables
- Verilog RTL modules (4)
- Testbenches (4)
- Simulation waveform screenshots (added after running on EDA Playground)
- `Task4_Report.pdf` — state diagrams, explanation, and observations

## Author
KING — VLSI Design Intern, Maincrafts Technology
