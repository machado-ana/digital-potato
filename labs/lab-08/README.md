# Lab 08 – 4-bit comparator

A circuit that tells if a 4-bit number `a` is equal to, greater than or less than `b`. It connects four 1-bit comparators in a cascade.

Notes: [comparators](../../notes/comparators.md)

## Files

| File | What it does |
| :--- | :----------- |
| `src/comp1.v` | 1-bit comparator that also receives the result of the previous bits |
| `src/comp4.v` | 4-bit comparator that uses four `comp1` modules |
| `src/top.v` | Connects `comp4` to the switches and LEDs of the board |
| `src/comp4_tb.v` | Tests `comp4` with 12 cases, grouped by the bit that decides the result |

## How it works

- The comparison starts at the most significant bit, and the first different bit decides the result.
- Each stage sends `eq`, `gt` and `lt` to the next one. After the decision, the other stages only pass it on.
- The first stage starts with `eq_in = 1`, because nothing is different yet.

Pins on the DE10-Lite board:

| Board | Connected to |
| :---- | :----------- |
| `SW3` to `SW0` | `a` |
| `SW9` to `SW6` | `b` |
| `LEDR2` | `a` equal to `b` |
| `LEDR1` | `a` greater than `b` |
| `LEDR0` | `a` less than `b` |

## Running

From the root of the repository:

```bash
cd labs/lab-08
make view TB_MODULE=comp4_tb    # compile, simulate and open GTKWave
make synth                      # compile for the board (needs Quartus)
make pgm                        # program the board
```

`TB_MODULE` is necessary because the project is `top`, but the testbench is for `comp4`.
