# Moore Sequence Detector (`101`)

A Verilog implementation of a **Moore Finite State Machine (FSM)** designed to detect the serial binary sequence **`101`** (with overlapping support).

## Overview

In a **Moore Machine**, the output depends **only on the current state**, not directly on the current input. Because the output is strictly tied to the state registers, Moore machines are synchronous and glitch-free, requiring one additional state compared to an equivalent Mealy machine to register the completed pattern on the next active clock edge.

### State Encoding & Behavior
* **State `0` (`S0`):** Idle / Reset state (`detected = 0`).
* **State `1` (`S1`):** Detected `1` (`detected = 0`).
* **State `2` (`S2`):** Detected `10` (`detected = 0`).
* **State `3` (`S3`):** Detected `101` (**`detected = 1`**).
* From **`S3`**, if the next input bit is `0`, the FSM transitions directly to **`S2`** (`10`) to support overlapping `101` sequences (e.g., `10101`). If the next input bit is `1`, it transitions to **`S1`**.

---

## Files in this Directory

| File | Description |
| :--- | :--- |
| `seq_101.v` | RTL design module for the `101` Moore sequence detector. |
| `tb_seq_101.v` | Stimulus testbench generating clock, reset, and serial bit patterns. |

---

## How to Run Simulation (Icarus Verilog & GTKWave)

### 1. GTKWave Waveform
![GTKWave Simulation Waveform](.//images/Screenshot%202026-12-11%20123653.png)

### 2. Console Monitor Output
![Simulation Console Output](./images/Screenshot%202026-12-11%20123506.png)

---

```bash
# Compile the design and testbench
iverilog -o sim.out seq_101.v tb_seq_101.v

# Run the simulation
vvp sim.out

# Open the waveform in GTKWave
gtkwave seq_101.vcd
