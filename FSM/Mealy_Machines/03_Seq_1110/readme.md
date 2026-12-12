# Mealy Sequence Detector (`1110`)

A Verilog implementation of a **Mealy Finite State Machine (FSM)** designed to detect the serial binary sequence **`1110`**.

## Overview

In a **Mealy Machine**, the output depends on both the **current state** and the **current input**. Because the output reacts immediately to input transitions within the same clock cycle, it requires fewer states (4 states) than an equivalent Moore machine (5 states).

### State Encoding & Behavior
* **State `2'b00` (`S0`):** Idle / Reset state (waiting for the first `1`).
* **State `2'b01` (`S1`):** Detected `1`.
* **State `2'b10` (`S2`):** Detected `11`.
* **State `2'b11` (`S3`):** Detected `111` (stays in `S3` if another `1` arrives).
* When in **`S3`** and input `I = 0`, `detected` goes **HIGH (`1`)** immediately (`detected = (state == ~S0 && I == 1'b0)`) and transitions back to **`S0`**.

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `seq_1110.v` | RTL design module for the `1110` Mealy sequence detector. |
| `tb_seq_1110.v` | Self-checking testbench generating clock, reset, directed, and random serial bit patterns. |

---
### 1. GTKWave Waveform
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-12%20waveform.png)

### 2. Console Monitor Output
![Simulation Console Output](./images/Screenshot%202026-12-12%20console.png)

## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -o sim.out seq_1110.v tb_seq_1110.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave seq_1110.vcd
```
