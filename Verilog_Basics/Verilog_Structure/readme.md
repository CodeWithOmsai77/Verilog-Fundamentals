# Verilog Structure

A reference template for writing clean, modular Verilog designs along with a self-checking testbench.

## Folder Contents

* [`design_name.v`](./design_name.v) — Standard Verilog module structure template.
* [`tb_design.v`](./tb_design.v) — Self-checking testbench template.
* [`images/`](./images) — Flowcharts illustrating the design and verification flow.

---

## Flowcharts

### 1. Design / Module Structure Flow
![Verilog Module Structure Flowchart](./images/Screenshot%202026-12-22%20104514.png)

### 2. Testbench / Self-Checking Flow
![Verilog Self-Checking Testbench Flowchart](./images/Screenshot%202026-12-22%20104533.png)

---

## How to Use

1. Copy `design_name.v` and rename the file and module to match your design.
2. Copy `tb_design.v`, update the instantiation and stimulus/reference checks, and run it using your simulation tool or the root `Makefile`.
