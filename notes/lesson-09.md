# Lesson 09 – Multiplexers

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [single-channel multiplexers](#single-channel-multiplexers) · [hierarchical multiplexers](#hierarchical-multiplexers) · [multi-channel multiplexers](#multi-channel-multiplexers) · [exercises](#exercises)

## Concepts

- **Multiplexer (MUX):** selects one of several data inputs and sends it to a single output.
- **Selection lines (`S`):** choose the input. With $n$ lines, it is possible to select up to $2^n$ inputs.
- **Channel:** each bit that is switched. A multi-channel MUX works with vectors instead of single bits.

## Single-channel multiplexers

**2x1 MUX (`mux21a`):** 2 data inputs, 1 selection bit and 1 output.

$$Y = \overline{S}\cdot A + S\cdot B$$

| `S` | `Y` |
| :-: | :-: |
| `0` | `A` |
| `1` | `B` |

**4x1 MUX:** 4 data inputs, 2 selection bits and 1 output.

| `S[1:0]` | `Y` |
| :------: | :-: |
| `00` | `A` |
| `01` | `B` |
| `10` | `C` |
| `11` | `D` |

## Hierarchical multiplexers

Larger multiplexers can be built from smaller ones. The 4x1 MUX `mux41c` uses three `mux21a`:

```
A ──┐
    ├─ mux0 ── Y0 ──┐
B ──┘   │           │
       S[0]         ├─ mux2 ── Y
C ──┐               │   │
    ├─ mux1 ── Y1 ──┘  S[1]
D ──┘   │
       S[0]
```

In the same way, the 8x1 MUX `mux81` uses two `mux41c` in the first layer and one `mux21a` in the second.

## Multi-channel multiplexers

These use one `mux21a` per bit, all sharing the same selection line:

| Module | Data inputs | Selection | Output | Instances of `mux21a` |
| :----- | :---------- | :-------- | :----- | :-------------------: |
| `mux22a` (2x2) | `data_a[1:0]`, `data_b[1:0]` | `s` | `y[1:0]` | 2 |
| `mux24a` (2x4) | `data_a[3:0]`, `data_b[3:0]` | `S` | `Y[3:0]` | 4 |

## Exercises

| Exercise | What it practices | Module |
| :------- | :---------------- | :----- |
| 01 – 8x1 MUX | Building a MUX only with `mux41c` and `mux21a` (inputs `A` to `H`, selection `S[2:0]`, output `Y`) | `mux81` |
| 02 – Testbench | Completing the testbench with the instance and the stimuli | `mux81_tb` |
| 03 – 2x4 MUX | Building a multi-channel MUX only with `mux21a` | `mux24a` |
| 04 – Display | Connecting `mux24a` to `bcd_to_7seg` to show the selected value on `hex0` | `top` |

Pins for exercise 04, on the DE10-Lite board:

| Switches | Connected to |
| :------- | :----------- |
| `sw[3:0]` | `data_a` |
| `sw[7:4]` | `data_b` |
| `sw[8]` | Selection `S` |

- In `bcd_to_7seg`, the inputs go from `a` (most significant) to `d` (least significant).
- For Teros HDL to draw the full schematic of `mux81`, paste `mux41c` and `mux21a` into the same file.
- To simulate or program the board, follow the [flow from lesson 07](./lesson-07.md#simulation-and-synthesis).

Related lab: [lab-07](../labs/lab-07/), with `mux21`, `mux24` and the display. It differs from exercise 04:

| | Exercise 04 (this lesson) | Lab 07 |
| :-- | :-- | :-- |
| Second input | `sw[7:4]` | `sw[9:6]` |
| Selection | `sw[8]` | `sw[4]` |
| Decoder | `bcd_to_7seg`, digits 0 to 9 | `hex2ssd`, digits 0 to F |
| Most significant input of the decoder | `a` | `d` |
