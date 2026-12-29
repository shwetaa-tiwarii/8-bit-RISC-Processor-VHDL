## 8-Bit RISC Processor using VHDL

# Overview

This project implements an 8-bit Reduced Instruction Set Computer (RISC) processor using VHDL. The processor is designed and simulated using Xilinx Vivado 2018.2.

The design demonstrates the fundamental concepts of processor architecture, including instruction fetching, decoding, execution, arithmetic and logical operations, memory access, and control-unit operation.

# Architecture

The processor consists of the following main modules:

- Program Counter (PC): Maintains the address of the instruction being executed.
- Instruction Memory: Stores the processor instructions (256 × 10 bits).
- Instruction Register (IR): Holds the fetched instruction and separates its opcode, register address, and immediate fields.
- Control Unit: Generates control signals and manages the processor's execution states.
- Register File: Contains four general-purpose 8-bit registers.
- ALU: Performs arithmetic and logical operations.
- Accumulator: Stores the intermediate and final ALU results.
- Data Memory: Provides storage for data (256 × 8 bits).

The processor follows a three-state execution sequence:

1. FETCH
2. DECODE
3. EXECUTE

The processor returns to FETCH for the next instruction or enters HALT when a halt instruction is executed.

# Instruction Format

The processor uses a 10-bit instruction format.

 Bits                Description
[9:8]              Register Address
[7:4]              4-bit Immediate
[3:0]              Opcode

# Instruction Set

Instruction        Opcode
ADD                0000
SUB                0001
AND                0010
OR                 0011
LOAD               0100
STORE              0101
JUMP               0110
HALT               0111

# Tools and Technologies

- VHDL
- Xilinx Vivado 2018.2
- Vivado XSIM Simulator
- Digital Design and Computer Architecture

# Simulation and Verification

The processor was simulated using Vivado XSIM.

The test program verifies basic data loading, arithmetic execution, data storage, and processor halt operation.

Observed simulation results:

- Register R0 = 5
- Register R1 = 3
- Accumulator = 8
- Data Memory location 2 = 8
- Processor HALT signal = 1
- Program Counter status = 6

The simulation successfully completed the implemented test sequence.

# Repository Structure

8-bit-RISC-Processor-VHDL/
│
├── src/
│   └── VHDL design source files
│
├── testbenches/
│   └── VHDL testbench files
│
├── simulation/
│   └── Simulation waveform screenshots
│
├── docs/
│   └── Processor architecture diagram
│
└── README.md

# Project Status

- ✅ Processor modules designed in VHDL
- ✅ Top-level processor integration
- ✅ Simulation testbench execution
- ✅ Simulation verification of the implemented test sequence
- ✅ Synthesis completed successfully
- ✅ Architecture documentation

# Future Improvements

- Expand instruction execution and verification.
- Verify branch and jump operations.
- Improve instruction and memory handling.
- Explore FPGA hardware implementation.

Author

Shweta Tiwari
Electronics and Communication Engineering
Sant Longowal Institute of Engineering and Technology (SLIET)
