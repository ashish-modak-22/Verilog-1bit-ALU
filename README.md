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
