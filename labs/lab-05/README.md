# Lab 05 – 1-bit and 3-bit adders

A 3-bit adder built from three 1-bit adders. The goal is to practice hierarchical design: test a small module, then reuse it.

Notes: [lesson-07](../../notes/lesson-07.md)

## Activities

| Folder | What it does | Main module |
| :----- | :----------- | :---------- |
| `adder_1b` | 1-bit full adder, with the expressions from the Karnaugh maps | `adder_1b` |
| `adder_3b` | 3-bit adder that uses three `adder_1b` modules | `adder_3b` |

## How it works

- Each 1-bit adder sends its carry out to the carry in of the next one: `ci` → `co0` → `co1` → `co`. This is called a ripple-carry adder.
- `co` works as the fourth bit of the result. For example, `111 + 001` gives `s = 000` and `co = 1`, which is 8.
- The testbenches cover every case: 8 combinations for `adder_1b` and 128 for `adder_3b`.

## Running

From the root of the repository:

```bash
cd labs/lab-05/adder_3b
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/adder_3b_tb.vcd
```

For the 1-bit adder, use the `adder_1b` folder and `adder_1b_tb.vcd`.
