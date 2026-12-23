# Lab 00 – Inverter

The first Verilog module: a NOT gate and its testbench. The goal is to try the whole flow, from the code to the waveform.

Notes: [lesson-02](../../notes/lesson-02.md)

## Files

| File | What it does |
| :--- | :----------- |
| `inverter.v` | Describes the inverter with `assign y = ~a` |
| `inverter_tb.v` | Applies `0`, `1` and `0` to the input, 10 time units each |

The testbench only prints a final message, so check the result in GTKWave: `y_test` must always be the opposite of `a_test`.

## Running

From the root of the repository:

```bash
cd labs/lab-00
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/simulation.vcd
```
