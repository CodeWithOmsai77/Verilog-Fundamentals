# Mealy Sequence Detector (`101`)

A Verilog implementation of a **Mealy Finite State Machine (FSM)** designed to detect the serial binary sequence **`101`** (with overlapping support).

## Overview

In a **Mealy Machine**, the output depends on both the **current state** and the **current input**. Because the output reacts immediately to input transitions within the same clock cycle, it requires fewer states than an equivalent Moore machine.

### State Encoding & Behavior
* **State `0` (`S0`):** Idle / Reset state (waiting for the first `1`).
* **State `1` (`S1`):** Detected `1`.
* **State `2` (`S2`):** Detected `10`.
* When in **`S2`** and input `I = 1`, `detected` goes **HIGH (`1`)** immediately and transitions back to **`S1`** to allow overlapping `101` detection (e.g., `10101` triggers two detections).

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `seq_101.v` | RTL design module for the `101` Mealy sequence detector. |
| `tb_seq_101.v` | Self-checking / stimulus testbench generating clock, reset, and serial bit patterns. |

---
### 1. GTKWave Waveform
![GTKWave Simulation Waveform](./images/Screenshot%202026-12-11%20125015.png)

### 2. Console Monitor Output
![Simulation Console Output](./images/Screenshot%202026-12-11%20125043.png)
## How to Run Simulation (Icarus Verilog & GTKWave)
---
```bash
# Compile the design and testbench
iverilog -o sim.out seq_101.v tb_seq_101.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave seq_101.vcd
