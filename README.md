# 🔢 1-Bit ALU in Verilog
 
**A combinational 1-bit Arithmetic Logic Unit with AND, OR, XOR and ADD operations, verified in Icarus Verilog.**

<div align="center">
 
![HDL: Verilog](assets/hdl.svg)
![Simulator: Icarus Verilog](assets/simulator.svg)
![Waveform: VCD](assets/waveform.svg)
![Design: Combinational](assets/design.svg)
 
`verilog` `alu` `digital-electronics` `vlsi` `rtl-design` `testbench`

 </div>
 
---
 
## 📑 Contents
 
[Overview](#-overview) · [Architecture](#-architecture) · [Operations](#-operations) · [Project Structure](#-project-structure) · [Getting Started](#-getting-started) · [Simulation Results](#-simulation-results) · [Applications](#-applications) · [Future Scope](#-future-scope) · [Author](#-author)
 
---

## 📖 Overview
 
The ALU is the part of a processor that performs arithmetic and logic. This project implements a **single-bit slice** using continuous assignments (`assign`). Two select lines choose the operation, and a `ZERO` flag shows when the result is 0.
 
### Ports
 
| Signal | Direction | Description |
|---|---|---|
| `A`, `B` | Input | Operands |
| `Cin` | Input | Carry in (used by ADD) |
| `S1`, `S0` | Input | Operation select |
| `RESULT` | Output | Result of the selected operation |
| `Cout` | Output | Carry out (always 0 unless ADD is selected) |
| `ZERO` | Output | 1 when `RESULT` is 0 |
 
---

### Screenshots
 
![Project screenshot 1](screenshots/Screenshot%202026-12-27%20233725.png)
 
![Project screenshot 2](screenshots/Screenshot%202026-12-27%20233819.png)
 
---
 
## 🏗 Architecture
 
```mermaid
flowchart LR
    A([A]) --> AND["AND"]
    B([B]) --> AND
    A --> OR["OR"]
    B --> OR
    A --> XOR["XOR"]
    B --> XOR
    A --> ADD["Full adder"]
    B --> ADD
    C([Cin]) --> ADD
 
    AND -->|00| MUX{{"4:1 selection logic"}}
    OR -->|01| MUX
    XOR -->|10| MUX
    ADD -->|"11: sum"| MUX
    S([S1, S0]) --> MUX
 
    MUX --> R([RESULT])
    R --> INV["NOT"] --> Z([ZERO])
    ADD -->|carry| G["AND with S1 and S0"]
    S --> G
    G --> CO([Cout])
```
 
---

## ⚙ Operations
 
| S1 | S0 | Operation | RESULT | Cout |
|:-:|:-:|---|---|---|
| 0 | 0 | AND | `A & B` | 0 |
| 0 | 1 | OR | `A \| B` | 0 |
| 1 | 0 | XOR | `A ^ B` | 0 |
| 1 | 1 | ADD | `A ^ B ^ Cin` | `AB + BCin + ACin` |
 
```mermaid
flowchart TD
    S{"S1 S0"}
    S -->|00| A["AND"]
    S -->|01| O["OR"]
    S -->|10| X["XOR"]
    S -->|11| D["ADD"]
```
 
---
 
## 📂 Project Structure
 
```text
.
├── src/
│   └── alu_1bit.v          # ALU design
├── testbench/
│   └── alu_1bit_tb.v       # Testbench with 20 test cases
├── simulation/
│   └── alu_1bit.vcd        # Generated waveform
├── assets/                 # README badge images
├── screenshots/            # Project screenshots
└── README.md
```
 
---
 
## 🚀 Getting Started
 
### Prerequisites
 
- [Icarus Verilog](https://steveicarus.github.io/iverilog/) (`iverilog` and `vvp`)
- [GTKWave](https://gtkwave.sourceforge.net/), optional, for viewing waveforms
- Git
 
### Run the simulation
 
```bash
git clone https://github.com/ashish-modak-22/Verilog-1bit-ALU.git
cd Verilog-1bit-ALU
 
# Compile
iverilog -o alu_sim src/alu_1bit.v testbench/alu_1bit_tb.v
 
# Simulate
vvp alu_sim
 
# View the waveform
gtkwave simulation/alu_1bit.vcd
```
 
Run these commands from the project root, because the testbench writes to `simulation/alu_1bit.vcd`. If the `simulation` folder is missing, create it first.
 
```mermaid
flowchart LR
    D["alu_1bit.v"] --> C["iverilog"]
    T["alu_1bit_tb.v"] --> C
    C --> E["alu_sim"]
    E --> V["vvp"]
    V --> O["Console table"]
    V --> W["alu_1bit.vcd"]
    W --> G["GTKWave"]
```
 
---

## 📊 Simulation Results
 
The testbench applies all input combinations of `A` and `B` for the logic operations (with `Cin = 0`), and all combinations of `A`, `B` and `Cin` for ADD.
 
```text
S1 S0 | A B Cin | RESULT Cout ZERO
-----------------------------------
0  0  | 0 0  0  |   0      0     1
0  0  | 0 1  0  |   0      0     1
0  0  | 1 0  0  |   0      0     1
0  0  | 1 1  0  |   1      0     0
0  1  | 0 0  0  |   0      0     1
0  1  | 0 1  0  |   1      0     0
0  1  | 1 0  0  |   1      0     0
0  1  | 1 1  0  |   1      0     0
1  0  | 0 0  0  |   0      0     1
1  0  | 0 1  0  |   1      0     0
1  0  | 1 0  0  |   1      0     0
1  0  | 1 1  0  |   0      0     1
1  1  | 0 0  0  |   0      0     1
1  1  | 0 0  1  |   1      0     0
1  1  | 0 1  0  |   1      0     0
1  1  | 0 1  1  |   0      1     1
1  1  | 1 0  0  |   1      0     0
1  1  | 1 0  1  |   0      1     1
1  1  | 1 1  0  |   0      1     1
1  1  | 1 1  1  |   1      1     0
```
 
> `ZERO` reflects only `RESULT`. In an addition such as 1 + 1 + 0, `ZERO` is 1 even though `Cout` is 1.
 
 
## 💡 Applications
 
- Learning and teaching digital logic, multiplexing and full adders
- A building block for 4-bit, 8-bit or wider ALUs
- A starting point for FPGA and RTL design practice
 
---
 
## 🔮 Future Scope
 
- [ ] Chain slices into an n-bit ripple-carry ALU
- [ ] Add subtraction and more logic operations
- [ ] Make the testbench self-checking
- [ ] Synthesize and test on an FPGA
 
---
 
## 👤 Author
 
**Ashish Modak**
GitHub: [@ashish-modak-22](https://github.com/ashish-modak-22)
 
⭐ If you find this project useful, consider giving it a star.

 ---
