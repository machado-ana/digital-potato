# Lab 03 – Primitives and data flow

Four circuits to practice the two ways of describing logic used so far: primitives and data flow.

Notes: [lesson-04](../../notes/lesson-04.md)

## Activities

| Folder | What it does | Description |
| :----- | :----------- | :---------- |
| `act-01` | The full adder from [lab 01](../lab-01/), now with vectors | Primitives |
| `act-02` | A 4-input circuit with the internal points `pt1`, `pt2` and `pt3` as outputs, to help with debugging | Data flow and primitives |
| `ex-01` | A 4-input circuit | Primitives |
| `ex-02` | A 3-input circuit, tested with all the combinations | Data flow |

## How it works

- **`act-01`:** `in[0]`, `in[1]` and `in[2]` are the three bits to add, `out[0]` is the sum and `out[1]` is the carry.
- **`act-02`:** the inputs `d`, `c`, `b` and `a` are `in[3]` to `in[0]`. `out` is `1` when `c` and `a` are equal, except when `d = c = 1` and `b = 0`.
- **`ex-01`:** `out` is `1` when `a` and `b` are equal, when `b = c = 1`, or when `c = 0` and `d = 1`.
- **`ex-02`:** the truth table shows that `s` is `1` when at least two inputs are `1`. This is a majority circuit, the same function as the carry of an adder.

## Running

From the root of the repository:

```bash
cd labs/lab-03/act-01
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/act01_tb.vcd
```

For the others, change the folder and the name of the `.vcd` file (`act02_tb`, `ex01_tb` or `ex02_tb`).
