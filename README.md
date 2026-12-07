# Verilog Digital Design Basics

[![Tests](https://github.com/asj108/verilog-digital-design-basics/actions/workflows/test.yml/badge.svg)](https://github.com/asj108/verilog-digital-design-basics/actions/workflows/test.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

The core building blocks of digital design, written in Verilog and simulated in Xilinx Vivado. Most circuits are written in more than one modelling style (**gate-level**, **dataflow** and **behavioral**) to show how the same logic can be described in different ways.

Every design is checked automatically against a reference model for **every possible input** (8,800+ checks) on each push.

## Contents

| # | Topic | Designs | Styles |
|---|---|---|---|
| 01 | [Logic gates](01-logic-gates) | AND, OR, NOT, NAND, NOR, XOR, XNOR | Dataflow |
| 02 | [Multiplexers](02-multiplexers) | 2×1, 4×1, 8×1 with enable (built from two 4×1 and a 2×1) | Gate-level, dataflow, behavioral, hierarchical |
| 03 | [Adders](03-adders) | Half adder, full adder | Gate-level, dataflow, behavioral |
| 04 | [Subtractors](04-subtractors) | Half subtractor, full subtractor (from two half subtractors) | Gate-level, dataflow, behavioral, hierarchical |
| 05 | [Decoders](05-decoders) | 2-to-4 and 3-to-8 with enable, 3-to-8 built from two 2-to-4 | Gate-level, dataflow, behavioral, hierarchical |
| 06 | [Encoder](06-encoder) | 8-to-3 encoder | Gate-level, dataflow, behavioral |
| 07 | [Magnitude comparator](07-magnitude-comparator) | 2-bit comparator (A>B, A=B, A<B) | Gate-level |
| 08 | [Parity](08-parity) | Even and odd parity generators and checkers (3-bit data) | Dataflow |
| 09 | [Flip-flops](09-flip-flops) | SR, D, JK, T (negative-edge, asynchronous reset) | Behavioral |
| 10 | [Shift register](10-shift-register) | 16-bit universal shift register: hold, shift left/right, parallel load | Behavioral |
| 11 | [Serial adder](11-serial-adder) | Bit-serial adder with a carry flip-flop | Behavioral |

Each folder has the design file(s) and a `tb_*.v` testbench.

## Running the simulations

**Vivado:** add a folder's design file(s) as design sources and its `tb_*.v` as a simulation source, then run behavioral simulation.

**Icarus Verilog:** this runs every testbench plus the full verification:
```sh
bash scripts/run_all.sh
```
Or run a single one:
```sh
iverilog -o sim.vvp 07-magnitude-comparator/*.v && vvp sim.vvp
```

## Verification
The testbenches in each folder print their outputs, which you then read by eye. The files in [`verify/`](verify) check the results automatically instead:

- **[`verify_combinational.v`](verify/verify_combinational.v)** drives every combinational design with every possible input and compares it against a reference model (for example `sum == a + b + cin`, `out == 1 << in`).
- **[`verify_sequential.v`](verify/verify_sequential.v)** drives the flip-flops, shift register and serial adder with random inputs for thousands of clock cycles. It compares them cycle by cycle against a reference model, and checks 300 random 16-bit additions through the serial adder.

GitHub Actions runs `scripts/run_all.sh` on every push and pull request.

## Design notes
- **Encoder:** a plain (non-priority) encoder. It expects exactly one input bit to be high; with several high inputs, the gate and dataflow versions OR their codes together.
- **Flip-flops** trigger on the **falling** clock edge and have an asynchronous, active-high reset. `S = R = 1` on the SR flip-flop gives `x` (invalid).
- **Serial adder:** the sum output is registered, so each sum bit appears one clock after its inputs. `cout` shows the carry *into* the current bit, so the final carry-out appears one clock after the last sum bit.

## License
[MIT](LICENSE)
