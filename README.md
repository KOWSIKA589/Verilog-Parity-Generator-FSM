# Serial Parity Generator using Verilog

## Overview
This project implements a serial parity generator using Verilog HDL and a Finite State Machine (FSM).

The circuit tracks the parity of incoming serial data bits and updates its state based on the received input.

## Working Principle
The design consists of two states:

- EVEN (0): Represents an even number of received 1s.
- ODD (1):  Represents an odd number of received 1s.

### State Transitions

| Present State | Input (x) | Next State |
|---------------|-----------|------------|
| EVEN          | 0         | EVEN       |
| EVEN          | 1         | ODD        |
| ODD           | 0         | ODD        |
| ODD           | 1         | EVEN       |

The output z indicates the current parity state.

## Design Details
- HDL: Verilog
- Modeling: Behavioral Modeling
- Design Type: Sequential Circuit
- Architecture: Finite State Machine (FSM)
- Clock: Positive-edge triggered

## Simulation
The testbench generates a clock signal and applies different serial input patterns to verify the parity generator operation.

The simulation waveform can be viewed using GTKWave.

## Learning Outcomes
- Understanding FSM-based sequential circuit design.
- Implementing state transitions using Verilog.
- Understanding serial parity generation.
- Writing testbenches and analyzing simulation waveforms.

## Tools Used
- Verilog HDL
- Vivado

## Author
S KOWSIKA | ECE STUDENT
