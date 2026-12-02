# MIPS-Calculator
# MIPS Interactive Calculator

## Project Overview

This project is an interactive calculator developed in MIPS assembly language for COMP 3350 at Auburn University. The calculator provides a simple console-based interface that allows users to perform basic arithmetic operations.

## Features

- Addition
- Subtraction
- Multiplication
- Integer division with remainder
- Division-by-zero error handling
- Invalid menu selection handling
- Repeated calculations without restarting the program

## Requirements

- MARS MIPS Simulator
- Java Runtime Environment
- `calculator.asm` source file

## Setup and Execution

1. Download or clone this repository.
2. Launch the MARS MIPS Simulator.
3. Open `calculator.asm`.
4. Ensure delayed branching is disabled.
5. Press F3 to assemble the program.
6. Press F5 to run the program.
7. Follow the instructions displayed in the Run I/O console.

## Instructions

Select an operation from the main menu:

| Option | Operation |
|---|---|
| 1 | Addition |
| 2 | Subtraction |
| 3 | Multiplication |
| 4 | Division |
| 5 | Exit |

Enter two integers when prompted. The program calculates and displays the result before returning to the main menu.

## Known Limitations

The calculator currently supports integer arithmetic only. Non-integer input may cause a runtime exception in MARS.


## Author

Dillon Reed

Auburn University — COMP 3350
