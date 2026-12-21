# Complement Generator (Verilog HDL)

A Verilog HDL implementation of a **1's and 2's Complement Generator** along with a testbench and waveform verification.

## Files in This Folder

- [`complement_generator.v`](./complement_generator.v) — RTL design module for generating complements.
- [`tb_complement.v`](./tb_complement.v) — Testbench for functional verification across multiple input cases.

## Overview

Binary complements are fundamental to digital arithmetic, especially for signed number representation and subtraction using adders:

- **1's Complement:** Inverts every bit of the binary input (`~A`).
- **2's Complement:** Adds `1` to the 1's complement (`~A + 1`).

## Waveform & Output

<p align="center">
  <img src="./images/Screenshot%202026-12-21%20122416.png" alt="Complement Generator Screenshot 1" width="48%" />
  <img src="./images/Screenshot%202026-12-21%20122525.png" alt="Complement Generator Screenshot 2" width="48%" />
</p>

## How to Run Simulation

Using **Icarus Verilog** and **GTKWave**:

```bash
# Compile the design and testbench
iverilog -o complement_sim complement_generator.v tb_complement.v

# Run the simulation
vvp complement_sim

# Open the waveform in GTKWave (replace filename if different)
gtkwave dump.vcd
