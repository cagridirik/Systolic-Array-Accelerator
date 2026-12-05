
# Systolic Array Accelerator

A Verilog-based hardware accelerator for parallel matrix multiplication using a systolic array architecture. This project explores digital hardware design, pipelined computation, spatial data reuse, and hardware acceleration for AI workloads.

## Architecture

The architecture consists of interconnected processing elements (PEs), each performing multiply-accumulate (MAC) operations while propagating operands between neighboring processing elements.

The project is built hierarchically, starting from individual processing elements and expanding toward a scalable two-dimensional computational array.

## Current Progress

- [x] Multiply-accumulate processing element
- [x] Processing element verification
- [x] 1x2 systolic row implementation
- [x] Systolic row verification
- [x] 2x2 systolic array implementation
- [ ] End-to-end matrix multiplication verification
- [ ] Parameterized NxN systolic array
- [ ] Automated input scheduling and data skewing
- [ ] FSM-based accelerator controller
- [ ] Top-level accelerator integration
- [ ] Synthesis and performance analysis
- [ ] FPGA implementation

## Project Structure

- `rtl/` - Verilog hardware design modules
- `sim/` - Verilog testbenches
- `docs/` - Architecture and design documentation
- `synthesis/` - Planned synthesis and performance analysis

## Tools and Technologies

- Verilog HDL
- Icarus Verilog
- Visual Studio Code
- Git and GitHub

## Development Status

This project is under active development. The current focus is verifying the two-dimensional systolic architecture and extending it toward a scalable, autonomous matrix multiplication accelerator.
