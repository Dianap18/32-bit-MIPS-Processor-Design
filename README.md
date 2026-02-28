# 32-bit MIPS Processor Design

A complete 32-bit MIPS architecture implemented in **VHDL**. This project simulates a single-cycle RISC processor data path.

## Architectural Stages
* **Instruction Fetch (IF):** Program Counter (PC) and instruction memory management.
* **Instruction Decode (ID):** Opcode extraction and 32x32-bit Register File access.
* **Execution Unit (EX):** Arithmetic Logic Unit (ALU) for logical and mathematical operations.
* **Memory Access (MEM):** Data Memory read/write control.
* **Write Back (WB):** Register update logic.

## Technical Specifications
* **HDL:** VHDL
* **Tools:** Xilinx Vivado
* **Instruction Set:** R-type (Add, Sub, Or, And), I-type (ADDI, LW, SW, BEQ), J-type (Jump).

## Key Features
* **Custom ALU:** Manual logic for arithmetic operations and zero-flag detection.
* **Control Unit:** Combinational logic for signal synchronization.
* **Verification:** Validated using Assembly test programs in Vivado simulation.
