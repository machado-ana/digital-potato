# Lesson 10 – Demultiplexers

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [1x2 demultiplexer](#1x2-demultiplexer) · [1x4 demultiplexer](#1x4-demultiplexer) · [larger demultiplexers](#larger-demultiplexers) · [exercises](#exercises)

## Concepts

- **Demultiplexer (DEMUX):** does the opposite of a multiplexer, sending a single data input to one of several outputs.
- **Selection lines (`S`):** choose the output. The outputs that are not selected stay at `0`.

## 1x2 demultiplexer

It has the data input `Y`, the selection line `S` and the outputs `A` and `B`:

| `S` | `A` | `B` |
| :-: | :-: | :-: |
| `0` | `Y` | `0` |
| `1` | `0` | `Y` |

$$A = \overline{S}\cdot Y \qquad B = S\cdot Y$$

With data flow:

```verilog
module demux12a (input Y, input S, output A, output B);
    assign A = Y & ~S;
    assign B = Y & S;
endmodule
```

With primitives:

```verilog
module demux12b (input Y, input S, output A, output B);
    wire nS;
    not not1 (nS, S);
    and and1 (A, Y, nS);
    and and2 (B, Y, S);
endmodule
```

## 1x4 demultiplexer

It has 2 selection bits and 4 outputs:

| `S1` | `S0` | `Y` goes to |
| :--: | :--: | :---------: |
| `0` | `0` | `A` |
| `0` | `1` | `B` |
| `1` | `0` | `C` |
| `1` | `1` | `D` |

## Larger demultiplexers

- **More outputs:** connect smaller modules in stages. For example, a 1x8 DEMUX can be built from `demux14c` and `demux12a`.
- **More channels:** use one 1-bit demultiplexer per bit of the bus, all sharing the same selection lines.

## Exercises

| Exercise | What it practices | Module |
| :------- | :---------------- | :----- |
| 01 – 1x8 DEMUX | Connecting `demux14c` and `demux12a` hierarchically | `demux18` |
| 02 – Testbench | Completing the testbench and checking the outputs in GTKWave | `demux18_tb` |
| 03 – 4x4 DEMUX | Building a DEMUX with a 4-bit input and four 4-bit outputs, only with `demux12a` | `demux44a` |
| 04 – Displays | Connecting `demux44a` to four `bcd_to_7seg` modules | `top` |

Pins for exercise 04, on the DE10-Lite board:

| Switches | Connected to |
| :------- | :----------- |
| `sw[3:0]` | 4-bit value to show |
| `sw[5:4]` | Selection: which of the 4 displays receives the value |

To simulate or program the board, follow the [flow from lesson 07](./lesson-07.md#simulation-and-synthesis).
