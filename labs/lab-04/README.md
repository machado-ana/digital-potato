# Lab 04 – 4-bit prime number detector

A circuit that receives a number from 0 to 15 and tells if it is prime, simplified with a Karnaugh map.

Notes: [lesson-05](../../notes/lesson-05.md) · [lesson-06](../../notes/lesson-06.md)

## Files

| File | What it does |
| :--- | :----------- |
| `lab04.v` | Describes the simplified expression with data flow |
| `lab04_tb.v` | Goes through the 16 input values with a `for` loop |

## How it works

The output is `1` for 2, 3, 5, 7, 11 and 13. With `a = in[3]` (most significant) to `d = in[0]`, each group of the map covers two primes:

| Term | Primes |
| :--- | :----- |
| `~a & ~b & c` | 2 and 3 |
| `~a & b & d` | 5 and 7 |
| `b & ~c & d` | 5 and 13 |
| `~b & c & d` | 3 and 11 |

The guide for this lab also includes [assignment 01](../../assignments/assignment-01/), the water tank pump control.

## Running

From the root of the repository:

```bash
cd labs/lab-04
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/lab04_tb.vcd
```
