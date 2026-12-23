# Lesson 03 – Number Systems

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [positional systems](#positional-systems) · [conversion](#conversion) · [digital words](#digital-words) · [vectors in Verilog](#vectors-in-verilog) · [number literals](#number-literals) · [exercises](#exercises)

## Concepts

- **Positional system:** the weight of each digit depends on its position and on the base.
- **Base:** how many symbols the system has.
- **Digital word:** a group of bits treated as a single value.
- **Vector (bus):** a Verilog signal with more than one bit.
- **Overflow:** when a value does not fit in the available bits and the count goes back to `0`.

## Positional systems

| System | Base | Symbols | Notation | Example |
| :----- | :--: | :------ | :------- | :------ |
| **Decimal** | 10 | `0` to `9` | $333$ | $3 \times 10^2 + 3 \times 10^1 + 3 \times 10^0 = 333$ |
| **Binary** | 2 | `0`, `1` | $101_2$ | $1 \times 2^2 + 0 \times 2^1 + 1 \times 2^0 = 5_{10}$ |
| **Octal** | 8 | `0` to `7` | $101_8$ | $1 \times 8^2 + 0 \times 8^1 + 1 \times 8^0 = 65_{10}$ |
| **Hexadecimal** | 16 | `0` to `9`, `A` to `F` | $101_{16}$, `101h`, `0x101` | $1 \times 16^2 + 0 \times 16^1 + 1 \times 16^0 = 257_{10}$ |

## Conversion

| Decimal | Binary | Octal | Hexadecimal |
| :-----: | :----: | :---: | :---------: |
| 0 | `0000` | 0 | 0 |
| 1 | `0001` | 1 | 1 |
| 2 | `0010` | 2 | 2 |
| 3 | `0011` | 3 | 3 |
| 4 | `0100` | 4 | 4 |
| 5 | `0101` | 5 | 5 |
| 6 | `0110` | 6 | 6 |
| 7 | `0111` | 7 | 7 |
| 8 | `1000` | 10 | 8 |
| 9 | `1001` | 11 | 9 |
| 10 | `1010` | 12 | A |
| 11 | `1011` | 13 | B |
| 12 | `1100` | 14 | C |
| 13 | `1101` | 15 | D |
| 14 | `1110` | 16 | E |
| 15 | `1111` | 17 | F |

To convert from binary:

1. Group the bits from right to left: **4 by 4** for hexadecimal, **3 by 3** for octal.
2. If the leftmost group is incomplete, fill it with `0` on the left.
3. Convert each group with the table or by adding the binary weights.

| From binary to | Grouped bits | Result |
| :------------- | :----------- | :----- |
| Hexadecimal | `1000 0010 0111 1111` | $827F_{16}$ |
| Octal | `010 000 110 111` | $2067_8$ |

## Digital words

An **unsigned** word with $n$ bits represents values from $0$ to $2^n - 1$:

| Word | Bits | Range |
| :--- | :--: | :---- |
| **nibble** | 4 | 0 to 15 |
| **byte** | 8 | 0 to 255 |
| **half-word** | 16 | 0 to 65,535 |
| **word** | 32 | 0 to 4,294,967,295 |

## Vectors in Verilog

A vector is declared as `[most significant bit:least significant bit]`. The same notation selects a slice of it:

```verilog
module activity3 (
    input  [31:0] val_in,
    output [31:0] val_out_32,
    output [15:0] val_out_16,
    output [7:0]  val_out_8,
    output [3:0]  val_out_4
);
    assign val_out_32 = val_in;
    assign val_out_16 = val_in[15:0];  // 16 least significant bits
    assign val_out_8  = val_in[7:0];   // 8 least significant bits
    assign val_out_4  = val_in[3:0];   // 4 least significant bits
endmodule
```

## Number literals

```
<number of bits>'<base><value in that base>
```

| Base | Letter | Example (value 10) |
| :--- | :----: | :----------------- |
| Binary | `b` | `4'b1010` |
| Octal | `o` | `4'o12` |
| Decimal | `d` | `4'd10` |
| Hexadecimal | `h` | `4'hA` |

## Exercises

| Exercise | What it practices | Module |
| :------- | :---------------- | :----- |
| 03 – Slices | Connecting a counter to `val_in` and watching each output overflow | `activity3` |

- `val_out_4` goes back to `0` after `15`. Increasing the testbench count to `300` shows which other outputs overflow.
- To change how GTKWave shows a value, right-click the signal and choose _Data Format_ (_Binary_, _Decimal_, _Octal_ or _Hex_).

Related lab: [lab-02](../labs/lab-02/).
