# Digital Password Lock using Verilog and SystemVerilog

## 1. Project Overview

This project implements a 16-bit Digital Password Lock using Verilog HDL and explores two approaches to hardware verification:

- Traditional Verilog Testbench
- SystemVerilog Class-Based Verification

The objective is to understand how digital hardware is designed and how its functionality can be verified using different testbench methodologies.

## 2. Design Features

- 16-bit password comparison.
- Access granted when the correct password is entered.
- Three consecutive incorrect attempts activate an alarm.
- System reset functionality.
- Door remains locked after the alarm is activated until reset.

**Default Password:** `16'h1234`

## 3. Project Structure

```text
Digital-Password-Lock/
│
├── RTL/
│   └── password_lock.v
│
├── Verilog_Testbench/
│   └── password_lock_tb.v
│
├── SystemVerilog_Verification/
│   └── password_lock_tb.sv
│
├── README.md
└── .gitignore
```

## 4. RTL Design

The hardware functionality is implemented using Verilog HDL.

The design includes:
- Password comparison logic.
- Failed-attempt counter.
- Door unlock control.
- Access granted indication.
- Alarm generation.
- Reset logic.

## 5. Traditional Verilog Testbench

The first verification approach uses a traditional Verilog testbench.

It uses:
- Procedural blocks (`initial` and `always`).
- Clock generation.
- Tasks for applying password inputs.
- Directed test cases.
- `$display` statements to observe simulation results.

This approach helped me understand how to stimulate the DUT and verify its basic functionality.

## 6. SystemVerilog Class-Based Verification

The second approach extends the testbench using SystemVerilog features.

Concepts implemented:

- Classes and objects.
- Constructors.
- Random variables using `rand`.
- Randomization using `randomize()`.
- Functions and tasks.
- Reference-model-based checking.
- Automated output checking using conditional statements.

A password generator class is used to generate randomized password values. A reference model predicts the expected hardware behavior, and the actual DUT outputs are compared against the expected results.

The testbench verifies:
- Correct password entry.
- Randomized incorrect password entries.
- Alarm activation after three incorrect attempts.
- Rejection of further attempts after lockout.

## 7. Traditional Verilog vs SystemVerilog Verification

| Traditional Verilog Testbench | SystemVerilog Verification |
|---|---|
| Procedural testbench | Class-based testbench |
| Mainly directed testing | Supports randomized testing |
| Tasks and initial blocks | Classes, objects, tasks and functions |
| Manual output observation | Reference-model-based checking |
| Basic verification approach | More structured verification approach |

## 8. Simulation and Tools

**Tools used:**
- Verilog HDL
- SystemVerilog
- EDA Playground
- QuestaSim 2025.2

The design and verification environment were simulated successfully.

The testbench checks the expected behavior for correct passwords, incorrect passwords and alarm activation.

## 9. Learning Progress and Future Improvements

This project is also a practical record of my ongoing learning in SystemVerilog and digital verification.

**Concepts explored so far:**
- SystemVerilog data types.
- Classes and objects.
- Constructors.
- Random variables and randomization.
- Functions and tasks.
- Basic class-based testbench development.
- Reference-model-based checking.

**Planned improvements:**
- Constraint-based randomization.
- SystemVerilog Assertions (SVA).
- Functional coverage.
- Interfaces and clocking blocks.
- More structured verification environments.
- Introduction to UVM.

This repository will be updated as I learn and implement additional SystemVerilog and verification concepts.

## 10. Project Goal

The goal is to gradually develop my understanding of RTL design and functional verification by implementing hardware projects and improving their verification environments.
