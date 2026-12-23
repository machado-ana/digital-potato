# Comparators

Based on the lab 08 guide by Professor Robson Moreno (UNIFEI). It has no lesson number because the slides used for the other notes do not cover this topic.

**Topics:** [concepts](#concepts) · [comparing binary numbers](#comparing-binary-numbers) · [1-bit comparator](#1-bit-comparator) · [4-bit comparator](#4-bit-comparator) · [testing](#testing) · [exercises](#exercises)

## Concepts

- **Comparator:** a combinational circuit that tells if `A` is equal to, greater than or less than `B`.
- **Cascade:** a chain of equal stages, where each one receives the result of the previous stage.
- **Cascade inputs (`eq_in`, `gt_in`, `lt_in`):** what the more significant bits have already decided.

## Comparing binary numbers

It works as with decimal numbers: start at the most significant bit, and **the first different bit decides**. The bits after it no longer matter.

Example with `A = 1011` (11) and `B = 1100` (12):

| Bit | `A` | `B` | What happens | Result so far |
| :-: | :-: | :-: | :----------- | :------------ |
| 3 | `1` | `1` | Equal | `A = B` |
| 2 | `0` | `1` | Different, so this bit decides | `A < B` |
| 1 | `1` | `0` | Already decided, ignored | `A < B` |
| 0 | `1` | `0` | Already decided, ignored | `A < B` |

## 1-bit comparator

When the previous bits are equal (`eq_in = 1`, `gt_in = lt_in = 0`):

| `a` | `b` | `eq_out` | `gt_out` | `lt_out` |
| :-: | :-: | :------: | :------: | :------: |
| `0` | `0` | `1` | `0` | `0` |
| `0` | `1` | `0` | `0` | `1` |
| `1` | `0` | `0` | `1` | `0` |
| `1` | `1` | `1` | `0` | `0` |

$$gt_{out} = gt_{in} + eq_{in}\cdot a\cdot\overline{b}$$

$$lt_{out} = lt_{in} + eq_{in}\cdot\overline{a}\cdot b$$

$$eq_{out} = eq_{in}\cdot\overline{(a\oplus b)}$$

- **Greater:** `A` was already greater, **or** it was equal until now and `a = 1`, `b = 0`.
- **Less:** `A` was already less, **or** it was equal until now and `a = 0`, `b = 1`.
- **Equal:** it was equal until now **and** the two bits are equal (XNOR).

If the result is already decided, `eq_in` is `0`. The terms with `eq_in` become `0`, and the stage only passes the decision on.

```verilog
module comp1 (
    input a, input b,
    input eq_in, input gt_in, input lt_in,
    output eq_out, output gt_out, output lt_out
);
    assign gt_out = gt_in | (eq_in & a & ~b);
    assign lt_out = lt_in | (eq_in & ~a & b);
    assign eq_out = eq_in & ~(a ^ b);
endmodule
```

## 4-bit comparator

It uses four `comp1` modules, from bit 3 to bit 0:

```
        a[3] b[3]     a[2] b[2]     a[1] b[1]     a[0] b[0]
          │   │         │   │         │   │         │   │
eq_in=1 ┌─┴───┴─┐     ┌─┴───┴─┐     ┌─┴───┴─┐     ┌─┴───┴─┐
gt_in=0 │  c3   │ ──> │  c2   │ ──> │  c1   │ ──> │  c0   │ ──> eq, gt, lt
lt_in=0 └───────┘     └───────┘     └───────┘     └───────┘
```

- The first stage starts with `eq_in = 1` and `gt_in = lt_in = 0`, because nothing has been compared yet and the numbers are equal so far.
- With these values, exactly one of the three outputs is `1` at a time.
- For more bits, add more stages to the chain.

## Testing

Choose values that make each bit decide the result, plus some equal numbers:

| Decided at | `A` | `B` | Result |
| :--------- | :-: | :-: | :----- |
| None | `1010` | `1010` | `A = B` |
| Bit 3 | `1000` | `0111` | `A > B` |
| Bit 2 | `1011` | `1100` | `A < B` |
| Bit 1 | `0110` | `0101` | `A > B` |
| Bit 0 | `0010` | `0011` | `A < B` |

In most of these cases, the bits after the deciding one point to the opposite result. This shows that the circuit really ignores them.

## Exercises

| Exercise | What it practices | Module |
| :------- | :---------------- | :----- |
| 01 – 1-bit comparator | Describing a stage with data flow | `comp1` |
| 02 – 4-bit comparator | Connecting four stages in a cascade | `comp4` |
| 03 – Board | Testing `comp4` on the DE10-Lite board | `top` |

Pins for exercise 03, on the DE10-Lite board:

| Pins | Connected to |
| :--- | :----------- |
| `sw[3:0]` | `a` |
| `sw[9:6]` | `b` |
| `led[2]` | Equal |
| `led[1]` | `a` greater than `b` |
| `led[0]` | `a` less than `b` |

To simulate or program the board, follow the [flow from lesson 07](./lesson-07.md#simulation-and-synthesis).

Related lab: [lab-08](../labs/lab-08/).
