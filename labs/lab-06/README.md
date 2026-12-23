# Lab 06 – Priority encoder and code converter

Two circuits that change how information is coded: a priority encoder that finds a free parking spot, and a converter from BCD 5311 to BCD 8421.

Notes: [lesson-08](../../notes/lesson-08.md)

## Activities

| Folder | What it does | Main module |
| :----- | :----------- | :---------- |
| `act-01` | Gives the number of the first free spot in a parking lot with 4 spots | `act01` |
| `act-02` | Converts a decimal digit from BCD 5311 to BCD 8421 | `act02` |

## How it works

**Priority encoder:** each input is a sensor, where `1` is an occupied spot and `0` is a free one. The free spot with the lowest number has priority (`-` means any value):

| `in[3]` | `in[2]` | `in[1]` | `in[0]` | `out` |
| :-----: | :-----: | :-----: | :-----: | :---: |
| `-` | `-` | `-` | `0` | `00` |
| `-` | `-` | `0` | `1` | `01` |
| `-` | `0` | `1` | `1` | `10` |
| `0` | `1` | `1` | `1` | `11` |

When all the spots are occupied, the output does not matter in the truth table. The circuit gives `11`, the same as for spot 3, so it cannot tell that the parking lot is full. This is also why `in[3]` is not in the equations.

**Code converter:** the inputs are `h`, `g`, `f`, `e` and the outputs are `d`, `c`, `b`, `a`, both from the most to the least significant bit. Only 10 of the 16 input codes are valid, so the others are "don't care" cases in the Karnaugh maps, and the testbench only applies the valid ones.

## Running

From the root of the repository:

```bash
cd labs/lab-06/act-01
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/act01_tb.vcd
```

For the converter, use the `act-02` folder and `act02_tb.vcd`.
