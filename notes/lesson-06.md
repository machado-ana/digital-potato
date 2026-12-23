# Lesson 06 – Karnaugh Maps

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [map layout](#map-layout) · [grouping](#grouping) · [examples](#examples) · [exercises](#exercises)

## Concepts

- **Karnaugh map (K-map):** a visual tool to simplify Boolean expressions, which arranges the truth table in a two-dimensional grid. Maurice Karnaugh (Bell Labs) created it in 1953 as a refinement of Veitch diagrams.
- **Cell:** one combination of the inputs, that is, one minterm or maxterm.
- **Gray code:** the order of the rows and columns (`00`, `01`, `11`, `10`), in which only **1 bit** changes between neighbors.
- **Toroidal format:** opposite edges of the map touch each other: top and bottom, left and right, and the four corners.

## Map layout

| Variables | Grid (rows × columns) | Columns | Rows |
| :-------- | :-------------------- | :------ | :--- |
| 2: $z(a, b)$ | 2 × 2 | `a` | `b` |
| 3: $z(a, b, c)$ | 2 × 4 | `ab` | `c` |
| 4: $z(a, b, c, d)$ | 4 × 4 | `ab` | `cd` |

The number in each cell is the decimal value of the inputs. With 4 variables:

```
 cd\ab   00   01   11   10
       ┌────┬────┬────┬────┐
  00   │  0 │  4 │ 12 │  8 │
       ├────┼────┼────┼────┤
  01   │  1 │  5 │ 13 │  9 │
       ├────┼────┼────┼────┤
  11   │  3 │  7 │ 15 │ 11 │
       ├────┼────┼────┼────┤
  10   │  2 │  6 │ 14 │ 10 │
       └────┴────┴────┴────┘
```

## Grouping

For a sum of products, group the cells that contain `1`:

- The size of a group must be a **power of 2** (1, 2, 4, 8...).
- A group of $2^k$ cells eliminates $k$ variables. In a 4-variable map, a group of 4 eliminates 2 variables, and a group of 8 leaves only 1.
- Only the variables that stay constant within the group remain in the term.

The larger the groups, the simpler the expression.

## Examples

| Example | Simplified expression |
| :------ | :-------------------- |
| 1 – Even numbers, 3 bits | $z = \overline{c}$ |
| 2 – Prime numbers, 3 bits | $z = \overline{a} \cdot b + a \cdot c$ |
| 3 – Prime numbers, 4 bits | $z = \overline{a} \cdot \overline{b} \cdot c + \overline{a} \cdot b \cdot d + b \cdot \overline{c} \cdot d + \overline{b} \cdot c \cdot d$ |

## Exercises

| Exercise | What it practices | Module |
| :------- | :---------------- | :----- |
| 01 – Even numbers | Implementing the expression from example 1 | `find_even` |
| 02 – 3-bit primes | Implementing the expression from example 2 | `find_prime_3` |
| 03 – 4-bit primes | Implementing the expression from example 3 | `find_prime_4` |

Related lab: [lab-04](../labs/lab-04/), which implements the 4-bit prime detector.
