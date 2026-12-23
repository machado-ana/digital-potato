# Lesson 04 – Basic Logic Gates

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [logic levels](#logic-levels) · [logic gates](#logic-gates) · [data flow and primitives](#data-flow-and-primitives) · [internal wires](#internal-wires) · [exercises](#exercises)

## Concepts

- **Analog and digital signals:** sampling an analog signal produces a digital representation, whose resolution depends on the number of bits in the word.
- **Logic level:** a voltage range interpreted as `0` or `1`.
- **Truth table:** lists every combination of the inputs and the output of each one. With $N$ input variables, it has $2^N$ rows.
- **Logic gate:** a circuit that performs a basic logic function.

## Logic levels

The voltage ranges depend on the technology of the logic family. For example:

| Level | Voltage range |
| :---- | :------------ |
| **High (`1`)** | Above 0.4 × VCC |
| **Undefined (`X`)** | Between 0.16 × VCC and 0.4 × VCC |
| **Low (`0`)** | Below 0.16 × VCC |

## Logic gates

| Gate | Expression | Output | Data flow | Primitive |
| :--- | :--------: | :----- | :-------- | :-------- |
| **NOT** | $\overline{A}$ | Inverts the input | `assign y = ~a;` | `not g1 (y, a);` |
| **AND** | $A \cdot B$ | `1` only when all inputs are `1` | `assign y = a & b;` | `and g1 (y, a, b);` |
| **OR** | $A + B$ | `1` when at least one input is `1` | `assign y = a \| b;` | `or g1 (y, a, b);` |
| **NAND** | $\overline{A \cdot B}$ | `0` only when all inputs are `1` | `assign y = ~(a & b);` | `nand g1 (y, a, b);` |
| **NOR** | $\overline{A + B}$ | `0` when at least one input is `1` | `assign y = ~(a \| b);` | `nor g1 (y, a, b);` |
| **XOR** | $A \oplus B$ | `1` when the inputs are different | `assign y = a ^ b;` | `xor g1 (y, a, b);` |
| **XNOR** | $\overline{A \oplus B}$ | `1` when the inputs are equal | `assign y = ~(a ^ b);` | `xnor g1 (y, a, b);` |

XOR also works as a controlled inverter: when one input is `1`, the output is the complement of the other.

## Data flow and primitives

Verilog can describe a gate in two ways:

- **Data flow:** `assign` with logical operators.
- **Primitives:** gates built into the language, such as `and` and `not`. The **first argument is always the output**, followed by the inputs.

Both accept more than two inputs:

```verilog
xnor g1 (y1, a, b, c);
assign y2 = ~(a ^ b ^ c);
```

## Internal wires

When a function uses more than one gate, `wire` signals connect the stages:

```verilog
module compound_logic (input a, b, output s);
    wire w1;
    assign w1 = a | b;
    assign s  = ~w1;
endmodule
```

## Exercises

| Exercise | What it practices | Module |
| :------- | :---------------- | :----- |
| 01 – Basic gates | Simulating NOT, OR and AND | `activity1` |
| 02 – Primitives | Rewriting exercise 01 with primitives instead of data flow | `activity1` |
| 03 – Four inputs | Building the truth table of 4-input NOR and NAND gates | `activity3` |

In GTKWave, a red signal is undefined (`X`). This happens until the testbench gives a `reg` its first value.

Related labs: [lab-01](../labs/lab-01/) · [lab-03](../labs/lab-03/).
