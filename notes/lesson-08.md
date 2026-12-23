# Lesson 08 – Encoders, Decoders and Code Converters

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [encoders](#encoders) · [decoders](#decoders) · [code converters](#code-converters) · [exercises](#exercises)

## Concepts

- **Encoder:** converts $M$ input lines into an $N$-line code.
- **Decoder:** does the opposite, activating the output line that matches the input code.
- **Code converter:** converts one code into another.
- **Active low:** a signal that is active when it is `0`.

|  | Encoder | Decoder | Code converter |
| :--- | :------ | :------ | :------------- |
| **Inputs** | $M$ lines, only one active at a time | $N$-line code | $M$-line code |
| **Outputs** | $N$-line code | $M$ lines, only one active at a time | $N$-line code |
| **Limit** | $M \le 2^N$ | $M \le 2^N$ | — |

## Encoders

Example: a decimal keypad to $BCD_{XS3}$ (excess-3), in which each digit is represented by its value plus 3. The 10 inputs go from $X_0$ (`0011`) to $X_9$ (`1100`).

- $Y_3 = X_5 + X_6 + X_7 + X_8 + X_9$
- $Y_2 = X_1 + X_2 + X_3 + X_4 + X_9$
- $Y_1 = X_0 + X_3 + X_4 + X_7 + X_8$
- $Y_0 = X_0 + X_2 + X_4 + X_6 + X_8$

Each output is the sum of the inputs whose code has a `1` in that position.

## Decoders

Example: BCD to decimal with active-low outputs. The inputs are `DCBA` and the outputs are `Y[9:0]`. For `0011`, $Y_3$ goes to `0` and the others stay at `1`.

Reading the table by the `0`s, each output has a single term, so no K-map is needed.

## Code converters

- The number of **output lines** is the number of K-maps to solve.
- The number of **input lines** is the number of variables in each map.
- Input codes that are not used are **don't cares**.

Example: $BCD_{5311}$ (inputs `HGFE`) to $BCD_{8421}$ (outputs `DCBA`). The numbers in the name of the code are the weights of its bits.

| Digit | `HGFE` | `DCBA` |
| :---: | :----: | :----: |
| 0 | `0000` | `0000` |
| 1 | `0001` | `0001` |
| 2 | `0011` | `0010` |
| 3 | `0100` | `0011` |
| 4 | `0101` | `0100` |
| 5 | `0111` | `0101` |
| 6 | `1001` | `0110` |
| 7 | `1011` | `0111` |
| 8 | `1100` | `1000` |
| 9 | `1101` | `1001` |

- $A = \overline{H}\cdot\overline{G}\cdot\overline{F}\cdot E + \overline{H}\cdot G\cdot\overline{E} + G\cdot F + H\cdot G\cdot E + H\cdot F$
- $B = \overline{H}\cdot G\cdot\overline{E} + \overline{G}\cdot F + H\cdot\overline{G}$
- $C = \overline{H}\cdot G\cdot E + H\cdot\overline{G}$
- $D = H\cdot G$

## Exercises

| Exercise | What it practices | Inputs and outputs |
| :------- | :---------------- | :----------------- |
| 01 – Decimal to $BCD_{XS3}$ encoder | Primitives: 4 independent OR gates, with no internal wires | Vectors `X` (10 bits) and `Y` (4 bits) |
| 02 – BCD to decimal decoder | Data flow, applying De Morgan to get the non-inverted output expressions | Scalars `D`, `C`, `B`, `A` and vector `Y` (10 bits) |
| 03 – $BCD_{5311}$ to $BCD_{8421}$ converter | Data flow and hierarchical design on the DE10-Lite board | Scalars `H`, `G`, `F`, `E` and `D`, `C`, `B`, `A` |

In exercise 03, `top` connects the switches `SW[3:0]` to `converter`, and `converter` to `bcd_to_7seg`, which drives the display `HEX0[6:0]`.

To simulate or program the board, follow the [flow from lesson 07](./lesson-07.md#simulation-and-synthesis). The pins are assigned in `pins.tcl`.

Related lab: [lab-06](../labs/lab-06/), with a priority encoder and the code converter.
