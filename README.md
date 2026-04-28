# FIFO Buffer Design using Verilog HDL (RTL Project)

## Overview

Designed and implemented an 8-depth synchronous FIFO (First-In First-Out) buffer using Verilog HDL and verified functionality through behavioral simulation in Xilinx Vivado. The design supports controlled read/write operations with full and empty flag detection for safe data transfer between digital subsystems.

This project demonstrates memory buffering techniques widely used in FPGA and ASIC communication pipelines.

---

## Features Implemented

- 8-depth FIFO memory architecture
- Synchronous read and write operations
- Write pointer management
- Read pointer management
- Full flag detection logic
- Empty flag detection logic
- Reset-based FIFO initialization
- Behavioral simulation verification using Vivado

---

## FIFO Operation Concept

FIFO follows a First-In First-Out data transfer sequence:

Write Sequence:
AA → BB → CC

Read Sequence:
AA → BB → CC

This ensures ordered data flow between producer and consumer modules in digital systems.

---

## Design Architecture

The FIFO controller performs:

Reset initialization
↓
Write operation when write_enable = HIGH
↓
Store incoming data into memory buffer
↓
Increment write pointer
↓
Read operation when read_enable = HIGH
↓
Output stored data sequentially
↓
Increment read pointer

The design prevents overflow and underflow conditions using status flags.

---

## Status Flags

| Signal | Description |
|--------|-------------|
| full | Indicates FIFO buffer is completely filled |
| empty | Indicates FIFO buffer contains no data |

These flags ensure safe memory access in communication pipelines.

---

## Simulation Results

Behavioral simulation performed using:

Xilinx Vivado Simulator

Waveform confirms:

- Reset clears FIFO pointers
- Data stored correctly during write operations
- Data retrieved sequentially during read operations
- Full flag asserted at maximum capacity
- Empty flag asserted after complete readout

Simulation waveform included:

fifo_waveform.png

---

## Tools Used

Verilog HDL  
Xilinx Vivado Simulator  
RTL Behavioral Simulation

---

## Applications

FIFO buffers are widely used in:

- UART communication buffering
- SPI data streaming systems
- Processor pipeline interfaces
- DMA controllers
- Clock domain crossing support systems
- FPGA communication subsystems

---

## Learning Outcomes

Through this project:

- Implemented memory-based RTL architecture
- Designed pointer-controlled buffer logic
- Developed full and empty detection mechanisms
- Simulated synchronous data flow systems
- Strengthened understanding of hardware buffering techniques

---

## Repository Structure

FIFO_Buffer_Verilog/

fifo.v  
fifo_tb.v  
fifo_waveform.png  
README.md

---

## Author

Abhishek B

Electronics and Communication Engineering  
Interested in RTL Design | FPGA Development | Embedded Systems | VLSI
