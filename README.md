# FPGA-Based Convolutional Encoder using VHDL

## Project Overview

This project implements a rate 1/2 convolutional encoder using VHDL and verifies its operation using Vivado behavioral simulation.

The encoder accepts one input bit at a time and generates two encoded output bits based on the generator polynomials G1 = 111 and G2 = 101. A VHDL testbench is used to apply the input sequence 0101010101 and verify the encoded output using simulation waveforms.

## Tools Used

- Vivado 2025.2
- VHDL
- Behavioral Simulation
- Vivado XSim Simulator

## Key Features

- Rate 1/2 convolutional encoder design
- Generator polynomials: G1 = 111 and G2 = 101
- Shift-register-based sequential logic
- XOR-based encoded output generation
- VHDL testbench for input stimulus and output verification
- Behavioral simulation using Vivado XSim
- Waveform-based validation of encoded output

## Input and Output

Input sequence:

```text
0101010101
```

Expected encoded output:

```text
00, 11, 10, 00, 10, 00, 10, 00, 10, 00
```

Simulation result:

```text
Matched expected output successfully.
```

## Encoder Design

The convolutional encoder is designed using a shift register and XOR logic. The encoder stores the current input bit and the previous two input bits.

The generator polynomials used are:

```text
G1 = 111
G2 = 101
```

This means:

```text
Output 1 = current bit XOR previous bit XOR previous-previous bit
Output 2 = current bit XOR previous-previous bit
```

Since one input bit produces two output bits, this is called a rate 1/2 convolutional encoder.

## Project Structure

```text
fpga_convolutional_encoder_portfolio
│
├── README.md
├── src
│   └── convolutional_encoder.vhd
├── testbench
│   └── tb_convolutional_encoder.vhd
├── waveforms
│   └── waveform_result.png
├── images
│   └── encoder_block_diagram.png
└── docs
    └── project_report.pdf
```

## Verification Table

| Input Bit | Encoded Output |
|---|---|
| 0 | 00 |
| 1 | 11 |
| 0 | 10 |
| 1 | 00 |
| 0 | 10 |
| 1 | 00 |
| 0 | 10 |
| 1 | 00 |
| 0 | 10 |
| 1 | 00 |

The simulation output matched the expected encoded sequence successfully.

## Simulation Waveform

The Vivado behavioral simulation verified that the encoder output matched the expected encoded sequence.

![Simulation Waveform](waveforms/waveform_result.png)

## System Block Diagram

![Convolutional Encoder Block Diagram](images/encoder_block_diagram.png)

## Project Report

A detailed project report is available here:

[Download Project Report](docs/project_report.pdf)

## How to Run the Project

1. Open Vivado.
2. Create a new RTL project.
3. Add `convolutional_encoder.vhd` as a design source.
4. Add `tb_convolutional_encoder.vhd` as a simulation source.
5. Set `tb_convolutional_encoder` as the simulation top module.
6. Run Behavioral Simulation.
7. View the output waveform and compare `encoded_out` with the expected output sequence.

## Source Files

- [Convolutional Encoder VHDL Code](src/convolutional_encoder.vhd)
- [VHDL Testbench](testbench/tb_convolutional_encoder.vhd)
- [Project Report](docs/project_report.pdf)

## What I Learned

- Implementing a basic digital communication block using VHDL
- Using shift registers for sequential logic design
- Applying generator polynomials using XOR logic
- Creating a VHDL testbench for verification
- Running behavioral simulation in Vivado
- Analysing waveform outputs for FPGA design verification

## Future Improvements

- Add a Viterbi decoder to recover the original input sequence
- Test with longer and random input bit streams
- Add synthesis and implementation results
- Extend the project to include error detection under noisy channel conditions
- Implement the design on a physical FPGA development board