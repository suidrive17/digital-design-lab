
# Digital Design Lab

A collection of digital design modules implemented in SystemVerilog, focusing on RTL design, functional verification, FPGA synthesis and static timing analysis.

## Development Environment

- HDL: SystemVerilog
- IDE: AMD Vivado 2026.2
- Simulator: XSim
- Target FPGA: Artix-7 (xc7a35tcpg236-1)
- Code editor: Visual Studio Code
- Version control: Git and GitHub

## Implemented Modules

| Module | Description |
|---|---|
| Half Adder | Single-bit binary addition |
| Full Adder | Binary addition with carry input |
| Ripple Carry Adder | Multi-bit structural adder |
| Behavioral Adder | Arithmetic RTL implementation |
| 32-bit Adder | Extended arithmetic design |
| ALU | Parameterized arithmetic and logic unit |
| D Flip-Flop | Synchronous reset and enable |
| Register | Parameterized data storage |
| Binary Counter | Counter with reset and enable |
| Register File | Two read ports and one write port |
| FSM Controller | Finite state machine |
| Single-Port RAM | Synchronous read-first memory |
| Synchronous FIFO | Circular buffer with full and empty flags |

## Functional Verification

The designs are verified using SystemVerilog testbenches.

Selected verification results:

- 4-bit ALU: 2,048 tests passed
- 8-bit ALU: 524,288 tests passed
- FIFO: ordering, overflow, underflow, simultaneous read/write and pointer wrap-around tested
- RAM: synchronous read and write behavior tested

## FPGA Resource Utilization

| Design | LUTs | Flip-Flops | BRAM Tiles |
|---|---:|---:|---:|
| 8-bit Counter | 6 | 8 | 0 |
| Register File | 40 | 64 | 0 |
| FSM Controller | 3 | 3 | 0 |
| Single-Port RAM | 0 | 0 | 0.5 |
| Synchronous FIFO | 19 | 18 | 0 |

## Static Timing Analysis

The synchronous FIFO was analyzed using different clock constraints.

| Parameter | 100 MHz | 400 MHz |
|---|---:|---:|
| Clock Period | 10 ns | 2.5 ns |
| WNS | +7.149 ns | -0.351 ns |
| WHS | +0.106 ns | +0.106 ns |
| Timing Result | Passed | Failed |

These results are post-synthesis timing estimates, not post-routing or physical hardware measurements.

## Repository Structure

```text
Digital_Design_Lab.srcs/
    sources_1/new/    RTL source files
    sim_1/new/        Simulation testbenches
    constrs_1/new/    XDC constraints
Digital_Design_Lab.xpr
README.md
```

## Running Simulations

1. Open Digital_Design_Lab.xpr in Vivado.
2. Select the corresponding testbench as simulation top.
3. Run Behavioral Simulation.
4. Review the simulation waveform and console results.

## Future Development

- UART transmitter and receiver
- FIFO-based communication controller
- SPI communication
- Pipelining
- Processor architecture
