# Lab 07 – Multiplexers and 7-segment display

A multiplexer chooses between two 4-bit numbers, and the result appears on LEDs and on a 7-segment display of the DE10-Lite board.

Notes: [lesson-09](../../notes/lesson-09.md) · [lesson-07](../../notes/lesson-07.md)

## Activities

| Folder | What it does | Main module |
| :----- | :----------- | :---------- |
| `act-01` | 2x1 multiplexer | `mux21` |
| `act-02` | 2x4 multiplexer: two 4-bit inputs and one 4-bit output | `mux24` |
| `act-03` | Decoder from a hexadecimal digit to the 7-segment display | `hex2ssd` |
| `act-04` | Connects the multiplexer to the decoder, set up for the board | `top` |

## How it works

- **`mux21`:** `y` receives `a` when `s = 0` and `b` when `s = 1`.
- **`mux24`:** uses four `mux21` modules, one per bit, with the same selection `s`. The testbench checks all 512 combinations and counts the errors.
- **`hex2ssd`:** the display is common anode, so a segment turns on with `0`. `ssd[0]` is segment `a` and `ssd[6]` is segment `g`. The digit 9 appears without the bottom segment, as in the lab guide.

Pins of `act-04`:

| Board | Connected to |
| :---- | :----------- |
| `SW3` to `SW0` | `a` |
| `SW9` to `SW6` | `b` |
| `SW4` | Selection `s` |
| `LEDR3` to `LEDR0` | Selected number, in binary |
| `HEX0` | Selected number, in hexadecimal |

## Running

From the root of the repository:

```bash
cd labs/lab-07/act-02
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/mux24_tb.vcd
```

For `act-01` and `act-03`, change the folder and the name of the `.vcd` file (`mux21_tb` or `hex2ssd_tb`).

`act-04` uses the Makefile:

```bash
cd labs/lab-07/act-04
make view       # compile, simulate and open GTKWave
make synth      # compile for the board (needs Quartus)
make pgm        # program the board
```
