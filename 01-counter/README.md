[English](README.md) | [Türkçe](README.tr.md)

# 01: 4-bit counter

A counter that adds 1 on every rising clock edge and returns to 0 when reset is high.

## Ports

| Name | Direction | Width | Description |
|------|-----------|-------|-------------|
| `clk` | input | 1 | Clock, rising edge |
| `rst` | input | 1 | Synchronous reset, active high |
| `q` | output | 4 | Current count, 0 to 15 |

## Files

- `counter.v`: the design
- `tb.v`: the testbench. It generates the clock, releases reset at t = 12 and prints `q` at t = 62.

## Run

```
iverilog -Wall -g2012 -o sim counter.v tb.v && vvp sim
surfer dump.vcd
```

Expected output:

```
q =  5
```

<!-- Add a screenshot as waveform.png, then uncomment the next line -->
<!-- ![Waveform](waveform.png) -->

## What I learned

- **X state:** `q` is `x` (unknown) until the first rising edge at t = 5. The reset is synchronous, so `rst = 1` alone is not enough. It also needs a clock edge.
- **`reg` and `wire`:** a signal assigned inside `always` or `initial` is a `reg`. A signal driven by another module's output is a `wire`.
- **Simulation flow:** `iverilog` compiles, `vvp` runs the simulation, and Surfer shows the recorded waveform.

## Experiment: a longer run

I changed `#50` to `#200` in the testbench.

- My guess: TODO
- Result: TODO
- Why: TODO
