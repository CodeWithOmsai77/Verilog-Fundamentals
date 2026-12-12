# Moore Sequence Detector (`1101`)

A Verilog implementation of a **Moore Finite State Machine (FSM)** designed to detect the serial binary sequence **`1101`** (with overlapping support).

## Overview

In a **Moore Machine**, the output depends **only on the current state**, not directly on the current input. Because detection is registered as a dedicated state after receiving the final bit on the active clock edge, a Moore detector requires one additional state (5 states) compared to an equivalent Mealy detector (4 states) and asserts `detected` synchronously for a full clock cycle.

### State Encoding & Behavior
* **State `3'b000` (`S0`):** Idle / Reset state (waiting for the first `1`).
* **State `3'b001` (`S1`):** Detected `1`.
* **State `3'b010` (`S2`):** Detected `11` (stays in `S2` if another `1` arrives).
* **State `3'b011` (`S3`):** Detected `110`.
* **State `3'b100` (`S4`):** Detected `1101` — **`detected` goes HIGH (`1`)** purely based on being in state `S4`. From `S4`, input `I = 1` transitions to **`S2`** (`11`) and `I = 0` transitions to **`S0`** to support overlapping `1101` detection (e.g., `1101101` triggers two detections).

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `seq_1101.v` | RTL design module for the `1101` Moore sequence detector. |
| `tb_seq_1101.v` | Self-checking testbench generating clock, reset, directed, overlapping, and random serial bit patterns. |

---
### 1. GTKWave Waveform
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-12%20193905.png)

### 2. Console Monitor Output
![Simulation Console Output](./images/Screenshot%202026-12-12%20193955.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -o sim.out seq_1101.v tb_seq_1101.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave seq_1101.vcd
```
