# Lab 02 – Vectors and reduction operators

A circuit with a 4-bit input vector and a 2-bit output vector, to practice buses and reduction operators.

Notes: [lesson-03](../../notes/lesson-03.md)

## Files

| File | What it does |
| :--- | :----------- |
| `act01.v` | Applies the AND and OR reductions to the input |
| `act01_tb.v` | Goes through the 16 input values with a `for` loop |

## How it works

A reduction operator applies a gate to all the bits of one vector and gives a single bit:

| Output | Code | It is `1` when |
| :----- | :--- | :------------- |
| `s[0]` | `&a` | All the bits of `a` are `1` |
| `s[1]` | <code>&#124;a</code> | At least one bit of `a` is `1` |

The testbench prints each value twice, to compare the two commands: `$display` prints once, when it is called, and `$monitor` prints whenever a signal changes.

## Running

From the root of the repository:

```bash
cd labs/lab-02
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/act01_tb.vcd
```
