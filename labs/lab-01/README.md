# Lab 01 – 1-bit full adder

A 1-bit full adder built only with primitives (`xor`, `and`, `or`). It adds `a`, `b` and the carry in `cin`, and gives the sum `s` and the carry out `co`.

Notes: [lesson-04](../../notes/lesson-04.md)

## Files

| File | What it does |
| :--- | :----------- |
| `act01.v` | Describes the adder with six primitives |
| `act01_tb.v` | Changes the inputs with `initial` and `always` blocks |

## How it works

- **Sum:** `s = a ^ b ^ cin`, which is `1` when the number of inputs at `1` is odd.
- **Carry out:** `co = (a & b) | (a & cin) | (b & cin)`, which is `1` when at least two inputs are `1`.
- **Internal wires:** `n1` to `n4` connect one gate to the next.

The testbench prints nothing, so check the result in GTKWave. It stops at 70 ns, as the lab guide asks, so the last case (`a = b = cin = 1`) is not simulated. [Lab 03](../lab-03/) tests all 8 cases of the same circuit.

## Running

From the root of the repository:

```bash
cd labs/lab-01
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/act01_tb.vcd
```
