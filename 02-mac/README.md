[English](README.md) | [Türkçe](README.tr.md)

# 02: Signed MAC unit

A MAC (multiply-accumulate) unit. On every rising clock edge where `valid` is high, it computes `acc = acc + w * x`. An LLM spends most of its time on this operation, with `w` as a model weight and `x` as the current data.

## Ports

| Name | Direction | Width | Description |
|------|-----------|-------|-------------|
| `clk` | input | 1 | Clock, rising edge |
| `rst` | input | 1 | Synchronous reset, active high |
| `valid` | input | 1 | Accumulate only when high |
| `w` | input | 8, signed | Weight, -128 to 127 |
| `x` | input | 8, signed | Data, -128 to 127 |
| `acc` | output | 32, signed | Running sum |

## Run

```
iverilog -Wall -g2012 -o sim mac.v tb.v && vvp sim
surfer dump.vcd
```

## Result

| Rising edge | `valid` | `w` | `x` | `w * x` | `acc` after the edge |
|-------------|---------|-----|-----|---------|----------------------|
| t = 25 | 1 | 3 | 4 | 12 | 12 |
| t = 35 | 1 | -2 | 5 | -10 | 2 |
| t = 45 | 1 | 10 | -1 | -10 | -8 |
| t = 55, 65 | 0 | 10 | -1 | not added | -8 (holds) |

![Waveform](waveform.png)

## What is being simulated?

The behavior of the circuit at register level (RTL): which value each signal has at each moment. The simulator does not model a specific FPGA chip, its gates or its wire delays.

The simulator is event-driven. It jumps from one signal change to the next. At t = 25:

1. The testbench changes `clk` from 0 to 1.
2. This wakes up the `always @(posedge clk)` block.
3. The right-hand side is computed with the old values: `0 + 3 * 4 = 12`.
4. The nonblocking assignment (`<=`) then updates `acc` to 12.
5. Nothing else happens until the next event at t = 30.

On a real FPGA, a synthesis tool would turn the same code into a multiplier, an adder and 32 flip-flops.

## What I learned

- **`signed`:** the bits `11111110` mean 254 as unsigned and -2 as signed. If one operand is unsigned, Verilog treats the whole expression as unsigned.
- **Two's complement in hex:** `fffffff8` in the waveform is -8.
- **`valid`:** when it is low, no assignment runs, so the flip-flops keep their value.
- **Driving inputs on `negedge`:** the inputs are stable before the next `posedge` reads them.

## How wide must `acc` be?

- Largest magnitude of `w * x`: TODO
- Worst case after 172 additions: TODO
- Minimum width: TODO