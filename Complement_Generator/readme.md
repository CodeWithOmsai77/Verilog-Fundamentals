# Complement Generator

A Verilog RTL implementation of a **1's and 2's Complement Generator** that computes the bitwise inverse (1's complement) and the two's complement (`~a + 1`) of a binary input operand.

*(Update the port names, bit-widths, and logic summary below if your `complement_generator.v` uses different names.)*

---

## Port Description

| Port | Direction | Width | Description |
|------|-----------|-------|-------------|
| `a` | Input | 4-bit (`[3:0]`) | Binary input operand |
| `ones_comp` | Output | 4-bit (`[3:0]`) | 1's complement output (`~a`) |
| `twos_comp` | Output | 4-bit (`[3:0]`) | 2's complement output (`~a + 1`) |

---

## Logic Summary

- `ones_comp = ~a` (inverts every bit of the input)
- `twos_comp = ~a + 1` (adds `1` to the 1's complement)

---

## Verification

The testbench verifies the complement generator across input test cases in `tb_complement.v` and generates waveform dumps for inspection in GTKWave.

### 1. Simulation Screenshot 1
![Simulation screenshot 1](./images/Screenshot%202026-12-21%20122416.png)

### 2. Simulation Screenshot 2
![Simulation screenshot 2](./images/Screenshot%202026-12-21%20122525.png)

---

## How to Run Simulation (Icarus Verilog & GTKWave)

```bash
# Compile the design and testbench
iverilog -g2012 -Wall -o complement.out complement_generator.v tb_complement.v

# Run the simulation
vvp complement.out

# Open the waveform in GTKWave (replace filename if different)
gtkwave dump.vcd
