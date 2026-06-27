# 8-bit ALU

**Name:** Shrine Sigdel  
**Roll No:** 079BCT080

## Overview

This design implements an 8-bit Arithmetic Logic Unit (ALU) using a structural modeling and data modeling approach in Verilog. It utilizes dedicated submodules, including an 8-bit parallel adder/subtractor for arithmetic operations and an 8-to-1 multiplexer to select the final output.

The ALU dynamically computes status flags for Carry Out (`carry_out`) and Zero (`zero`).

## Module Hierarchy

```
alu_8bit
├── half_adder              (1-bit sum & carry)
├── full_adder              (built from 2 half_adders)
├── parallel_adder_8bit     (8 full_adders in ripple-carry)
│   └── full_adder × 8
└── mux_8bit                (8:1 mux, 3 select lines)
```

## Supported Operations

The ALU decodes operations using a 3-bit control signal (`alu_ctrl[2:0]`):

| `alu_ctrl` | Operation | Description |
| :--------: | :-------: | ----------- |
|    000     |    ADD    | Addition (`A + B`) via Parallel Adder |
|    001     |    SUB    | Subtraction (`A - B`) via 2's Complement Adder |
|    010     |    AND    | Bitwise AND (`A & B`) |
|    011     |    OR     | Bitwise OR (`A \| B`) |
|    100     |    XOR    | Bitwise XOR (`A ^ B`) |
|    101     |    NAND   | Bitwise NAND (`~(A & B)`) |
|    110     |    NOR    | Bitwise NOR (`~(A \| B)`) |
|    111     |    SLT    | Set Less Than (1 if `A < B`, else 0) |

## File Structure

```
├── rtl/
│   ├── half_adder.v
│   ├── full_adder.v
│   ├── parallel_adder_8bit.v
│   ├── mux_8bit.v
│   └── alu_8bit.v
├── tb/
│   └── tb_alu_8bit.v
├── sim/
├── README.md
└── wave.png
```

## Simulation and Verification

Compile, simulate, and analyze the waveforms using Icarus Verilog (`iverilog`) and GTKWave.

### 1. Compilation

```bash
iverilog -o sim/alu_sim.vvp tb/tb_alu_8bit.v rtl/*.v
```

### 2. Run Simulation

```bash
vvp sim/alu_sim.vvp
```

### 3. Waveform Visualization

```bash
gtkwave tb_alu_8bit.vcd
```

### Waveform Output

![ALU Simulation Waveform](wave.png)
