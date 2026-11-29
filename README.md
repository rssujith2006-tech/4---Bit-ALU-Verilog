4-Bit ALU Design Using Verilog HDL

1. Project Overview

This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL in Xilinx Vivado.

An ALU is a digital circuit that performs arithmetic and logical operations on binary data.

The design uses separate Verilog modules for individual operations and a main ALU module to perform the required operations.

2. Features

- 4-bit input operands (A and B)
- Opcode-based operation selection
- Modular Verilog design
- Arithmetic and logical operations
- Functional verification using a testbench
- Simulation and synthesis using Xilinx Vivado

3. Operations Implemented

- Addition
- Subtraction
- Multiplication
- Bitwise AND
- Bitwise OR
- Bitwise XOR
- Bitwise NOT
- Left Shift
- Right Shift

4. Tools and Technologies

- Verilog HDL
- Xilinx Vivado
- Vivado Simulator

5. Project Structure

```text
4-Bit-ALU-Verilog/
│
├── rtl/
│   ├── alu1.v
│   ├── and.v
│   ├── full_adder.v
│   ├── full_sub.v
│   ├── left_shift.v
│   ├── multiply.v
│   ├── not_result.v
│   ├── or1.v
│   ├── right_shift.v
│   └── xor1.v
│
├── testbench/
├── simulation/
├── schematic/

6. Verification

The ALU was tested using a Verilog testbench in Xilinx Vivado.

Simulation waveforms were used to verify the functionality of the different operations.

7. Learning Outcomes

- Understanding Verilog HDL
- Designing modular digital circuits
- Understanding arithmetic and logical operations
- Working with testbenches
- Performing simulation and synthesis in Vivado
