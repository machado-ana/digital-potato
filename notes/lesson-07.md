# Lesson 07 – Applied Karnaugh Maps and Hierarchical Design

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [BCD to 7-segment decoder](#bcd-to-7-segment-decoder) · [1-bit full adder](#1-bit-full-adder) · [3-bit adder](#3-bit-adder) · [adder with display](#adder-with-display) · [simulation and synthesis](#simulation-and-synthesis) · [exercises](#exercises)

## Concepts

- **Hierarchical design:** building a circuit by instantiating smaller modules.
- **Top module (`top`):** the outermost module, which connects the others to the board.
- **BCD:** a code that represents each decimal digit (`0` to `9`) with 4 bits.
- **Don't care (`X`):** an input combination that never occurs, so its output can be read as `0` or `1` in the K-map.
- **Common anode display:** a segment turns on with `0` and off with `1`.
- **Carry:** the bit passed on to the next position in an addition.

## BCD to 7-segment decoder

The inputs `a`, `b`, `c` and `d` form the BCD digit, with `a` as the most significant bit. The combinations from 10 to 15 are don't cares. Each segment has its own K-map.

For example, digit `0` turns on every segment except `G`, so `GFEDCBA` is `7'b1000000`.

```verilog
module bcd_to_7seg (
    input a, input b, input c, input d,
    output G, output F, output E, output D,
    output C, output B, output A
);
    assign G = (~a & ~b & ~c) | (b & c & d);
    assign F = (~a & ~b & d)  | (~b & c) | (c & d);
    assign E = (d) | (b & ~c);
    assign D = (b & ~c & ~d)  | (b & c & d) | (~a & ~b & ~c & d);
    assign C = (~b & c & ~d);
    assign B = (b & ~c & d)   | (b & c & ~d);
    assign A = (b & ~c & ~d)  | (~a & ~b & ~c & d);
endmodule
```

> **Slide correction:** the code on the slide has `(~b & c & d)` in `G`, which shows 3 and 7 incorrectly. The K-map groups on the same slides, {0, 1} and {7, 15}, give `(b & c & d)`.

## 1-bit full adder

Adds `a`, `b` and the carry-in `ci`, producing the sum `s` and the carry-out `co`. The K-maps give:

- $S = \overline{C_i}\cdot\overline{B}\cdot A + \overline{C_i}\cdot B\cdot\overline{A} + C_i\cdot\overline{B}\cdot\overline{A} + C_i\cdot B\cdot A$
- $C_o = C_i \cdot B + C_i \cdot A + B \cdot A$

```verilog
module adder_1b (
    input a, input b, input ci,
    output s, output co
);
    assign s  = (~ci & ~b & a) | (~ci & b & ~a) | (ci & ~b & ~a) | (ci & b & a);
    assign co = (ci & b) | (ci & a) | (b & a);
endmodule
```

## 3-bit adder

`adder_3b` connects three `adder_1b` modules in cascade. The internal wires `co0` and `co1` take the `co` of each stage to the `ci` of the next:

```
      a[0] b[0]          a[1] b[1]          a[2] b[2]
        │    │             │    │             │    │
      ┌─┴────┴─┐   co0   ┌─┴────┴─┐   co1   ┌─┴────┴─┐
ci ───┤ 1-bit  ├─────────┤ 1-bit  ├─────────┤ 1-bit  ├─── co
      └───┬────┘         └───┬────┘         └───┬────┘
         s[0]               s[1]               s[2]
```

For Teros HDL to draw the full schematic of a hierarchical design, all the modules must be in the same file.

## Adder with display

`top` connects `adder_3b` to `bcd_to_7seg` through the internal wires `wa`, `wb`, `wc` and `wd`:

| Signal on the board | Connected to |
| :------------------ | :----------- |
| `sw[2:0]` | Adder input `a` |
| `sw[5:3]` | Adder input `b` |
| `sw[6]` | Adder input `ci` |
| `hex0[6:0]` | Decoder output |

The decoder receives `{co, s[2:0]}` as `{wa, wb, wc, wd}`.

**Limitation:** the sum can reach 14, or 15 with the carry-in, but the decoder only shows digits from 0 to 9.

## Simulation and synthesis

From this lesson on, the `Makefile` supports two flows. Both need `PROJECT_NAME` set in the `Makefile` and every module listed in `sources.f`, one per line. A missing module causes an _undefined entity_ error.

| Flow | Extra setup | Commands |
| :--- | :---------- | :------- |
| **Simulation** | None | `make view`, `make clean` |
| **DE10-Lite board** (Quartus Prime) | Pin assignment in `pins.tcl` | `make project`, `make synth`, `make pgm` |

## Exercises

| Exercise | What it practices | Modules |
| :------- | :---------------- | :------ |
| 01 – Adder with display | Reading a hierarchical project and testing it on the DE10-Lite board | `adder_1b`, `adder_3b`, `bcd_to_7seg`, `top` |

Related lab: [lab-05](../labs/lab-05/), with the 1-bit and 3-bit adders.
