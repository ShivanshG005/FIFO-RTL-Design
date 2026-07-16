# Synchronous FIFO RTL Design

## Overview

This project implements a parameterized **Synchronous FIFO (First-In First-Out)** in SystemVerilog. The design supports configurable data width and FIFO depth using parameters and performs synchronous read and write operations on the rising edge of the clock. A self-checking SystemVerilog testbench is included to functionally verify the design using both directed and randomized test cases.

---

## Features

* Parameterized FIFO Width and Depth
* Synchronous Read and Write Operations
* Full and Empty Flag Generation
* Overflow and Underflow Protection
* Clean, Synthesizable SystemVerilog RTL
* Self-Checking SystemVerilog Testbench
* Queue-Based Reference (Golden) Model
* Directed Test Cases
* Randomized Read/Write Verification
* Automatically compare expected and actual output data
* Functional Simulation in AMD Vivado

---

## Project Structure

```text
Synchronous-FIFO/
│
├── fifo.sv
├── tb_fifo.sv
├── simulation_waveform.png
└── README.md
```

---

## Module Description

### fifo.sv

Implements the synchronous FIFO.

* Parameterized data width and depth
* Supports synchronous read and write operations
* Generates full and empty status flags
* Prevents overflow and underflow conditions

### tb_fifo.sv

Self-checking SystemVerilog testbench used to:

* Generate clock and reset
* Apply directed and randomized read/write transactions
* Use a queue-based reference model for expected results
* Automatically compare expected and actual output data
* Verify reset, write, read, simultaneous read/write, full, empty, overflow, and underflow conditions
* Display PASS/FAIL messages for each verification scenario

---

## Simulation

The design was simulated using **AMD Vivado**.

The simulation verifies:

* Reset operation
* FIFO write operation
* FIFO read operation
* Simultaneous read and write
* Full flag generation
* Empty flag generation
* Overflow protection
* Underflow protection
* Randomized read/write transactions
* Automatic data comparison using the reference model

Simulation waveform:

![FIFO Simulation](simulation_waveform.png)

---

## Tools Used

* SystemVerilog
* AMD Vivado

---

## Future Enhancements

* Almost Full and Almost Empty flags
* Configurable read latency
* Asynchronous FIFO implementation
* SystemVerilog Assertions (SVA)
* UVM-based verification environment

---

## Author

**Shivansh Gautam**
