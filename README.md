[English](README.md) | [Türkçe](README.tr.md)

# FPGA LLM from scratch

I am learning Verilog by building, step by step, the hardware blocks needed to run a tiny language model. Everything runs in simulation, so no FPGA board is required.

## Why start with a counter?

Most of the work in an LLM is one operation repeated many times: `sum = sum + w * x`. A counter does `q = q + 1` on every clock edge. Replace the `1` with `w * x` and it becomes a MAC (multiply-accumulate) unit, the core of an LLM accelerator.

## Progress

| Step | Topic | What I learned | Status |
|------|-------|----------------|--------|
| [01](01-counter) | 4-bit counter | posedge, synchronous reset, X state | ✅ |
| 02 | MAC unit | | 🔨 |
| 03 | Dot product (FSM) | | ⏳ |
| 04 | Matrix-vector multiply (BRAM) | | ⏳ |
| 05 | INT8 quantization | | ⏳ |
| 06 | Run a tiny LLM | | ⏳ |

✅ done · 🔨 in progress · ⏳ planned

## Tools

- [Icarus Verilog](https://github.com/steveicarus/iverilog): simulation
- [Surfer](https://surfer-project.org): waveform viewer

On macOS: `brew install icarus-verilog surfer`

## Run

```
cd 01-counter
iverilog -Wall -g2012 -o sim counter.v tb.v && vvp sim
surfer dump.vcd
```
