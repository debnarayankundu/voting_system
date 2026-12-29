# FPGA-Based Digital Voting Machine

## Overview

A digital voting machine implemented using Verilog HDL on the FPGA platform.

The design supports four candidates and provides separate voting and result-display modes.

## Hardware Platform

- FPGA Board: Zynq ZedBoard
- HDL: Verilog
- Design Tool: Xilinx Vivado
- Clock: 100 MHz (as specified in the current timing constraint)

## Architecture

The design consists of four major RTL modules:

### 1. Voting Machine
Top-level module responsible for connecting all submodules.

### 2. Button Control
Processes candidate button inputs and generates valid voting signals.

### 3. Vote Logger
Maintains individual vote counts for all four candidates.

### 4. Mode Control
Controls the voting and result-display modes and drives the LED outputs.

## Features

- Four-candidate voting system.
- Button-based vote registration.
- Individual vote counting.
- Voting mode.
- Result-display mode.
- LED-based vote count representation.

## Repository Structure

- `rtl/`: Verilog source files.
- `constraints/`: FPGA pin constraints.
- `simulation/`: Testbenches.
- `implementation/`: FPGA implementation reports.
- `docs/`: Design documentation.
- `images/`: Hardware photographs and screenshots.

## Future Improvements

- Improved button debouncing.
- Seven-segment display integration.
- Expanded candidate support.
- Enhanced verification and testing.
