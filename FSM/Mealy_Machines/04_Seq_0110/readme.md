# Mealy Sequence Detector (`0110`)

A Verilog implementation of a **Mealy Finite State Machine (FSM)** designed to detect the serial binary sequence **`0110`** (with overlapping support).

## Overview

In a **Mealy Machine**, the output depends on both the **current state** and the **current input**. Because the output reacts immediately to input transitions within the same clock cycle, it requires fewer states (4 states) than an equivalent Moore machine (5 states).

### State Encoding & Behavior
* **State `2'b00` (`S0`):** Idle / Reset state (waiting for the first `0`).
* **State `2'b01` (`S1`):** Detected `0` (stays in `S1` if another `0` arrives).
* **State `2'b10` (`S2`):** Detected `01`.
* **State `2'b11` (`S3`):** Detected `011`.
* When in **`S3`** and input `I = 0`, `detected` goes **HIGH (`1`)** immediately and transitions back to **`S1`** to allow overlapping `0110` detection (e.g., `0110110` triggers two detections).

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `seq_0110.v` | RTL design module for the `0110` Mealy sequence detector. |
| `tb_seq_0110.v` | Self-checking testbench generating clock, reset, directed, overlapping, and random serial bit patterns. |

---
### 1. GTKWave Waveform
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-12%20125143.png)

### 2. Console Monitor Output
![Simulation Console Output](./images/Screenshot%202026-12-12%20125332.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -o sim.out seq_0110.v tb_seq_0110.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave seq_0110.vcd
```
