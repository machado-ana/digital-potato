# Lesson 05 – Boolean Algebra and Truth Tables

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [theorems](#theorems) · [minterms and maxterms](#minterms-and-maxterms) · [canonical forms](#canonical-forms) · [exercises](#exercises)

## Concepts

- **Boolean algebra:** the algebra of variables that can only be `0` or `1`. It is named after George Boole, who introduced it in _The Mathematical Analysis of Logic_ (1847) and _The Laws of Thought_ (1854).
- **Duality:** each theorem has two versions, obtained by swapping `+` with `·` and `0` with `1`.
- **Minterm ($m$):** a **product** of all the input variables that identifies one row of the truth table.
- **Maxterm ($M$):** a **sum** of all the input variables that identifies one row of the truth table.

## Theorems

| Name | Version a | Version b |
| :--- | :-------- | :-------- |
| **Null element** | $X + 1 = 1$ | $X \cdot 0 = 0$ |
| **Identity** | $X + 0 = X$ | $X \cdot 1 = X$ |
| **Idempotence** | $X + X = X$ | $X \cdot X = X$ |
| **Complement** | $X + \overline{X} = 1$ | $X \cdot \overline{X} = 0$ |
| **Commutative** | $X + Y = Y + X$ | $X \cdot Y = Y \cdot X$ |
| **Associative** | $(X + Y) + Z = X + (Y + Z)$ | $(X \cdot Y) \cdot Z = X \cdot (Y \cdot Z)$ |
| **Distributive** | $X \cdot (Y + Z) = X \cdot Y + X \cdot Z$ | $X + Y \cdot Z = (X + Y) \cdot (X + Z)$ |
| **De Morgan** | $\overline{X + Y} = \overline{X} \cdot \overline{Y}$ | $\overline{X \cdot Y} = \overline{X} + \overline{Y}$ |
| **Combining** | $X \cdot Y + X \cdot \overline{Y} = X$ | $(X + Y) \cdot (X + \overline{Y}) = X$ |
| **Absorption** | $X + X \cdot Y = X$ | $X \cdot (X + Y) = X$ |
| **Elimination** | $X + \overline{X} \cdot Y = X + Y$ | $X \cdot (\overline{X} + Y) = X \cdot Y$ |
| **Consensus** | $X \cdot Y + \overline{X} \cdot Z + Y \cdot Z = X \cdot Y + \overline{X} \cdot Z$ | $(X + Y) \cdot (\overline{X} + Z) \cdot (Y + Z) = (X + Y) \cdot (\overline{X} + Z)$ |
| **Conversion** | $X \cdot Y + \overline{X} \cdot Z = (X + Z) \cdot (\overline{X} + Y)$ | $(X + Y) \cdot (\overline{X} + Z) = X \cdot Z + \overline{X} \cdot Y$ |

## Minterms and maxterms

|  | Minterm | Maxterm |
| :--- | :------ | :------ |
| **Operation** | Product of the inputs | Sum of the inputs |
| **Input is `0`** | Barred ($\overline{A}$) | Not barred ($A$) |
| **Input is `1`** | Not barred ($A$) | Barred ($\overline{A}$) |
| **Rows used** | Where the output is `1` | Where the output is `0` |

Applying De Morgan to the minterm of a row gives its maxterm.

## Canonical forms

Example: a function that identifies the even values of a 3-bit word $(A, B, C)$.

**Sum of products (SoP)**, with the minterms:

$$f = \sum m(0, 2, 4, 6) = \overline{A}\cdot\overline{B}\cdot\overline{C} + \overline{A}\cdot B\cdot\overline{C} + A\cdot\overline{B}\cdot\overline{C} + A\cdot B\cdot\overline{C}$$

**Product of sums (PoS)**, with the maxterms:

$$f = \prod M(1, 3, 5, 7) = (A + B + \overline{C}) \cdot (A + \overline{B} + \overline{C}) \cdot (\overline{A} + B + \overline{C}) \cdot (\overline{A} + \overline{B} + \overline{C})$$

## Exercises

Both exercises implement the same 3-input function in three equivalent outputs: `fm` (sum of products), `fM` (product of sums) and `fs` (simplified). In GTKWave, the three waveforms must be identical.

| Exercise | What it practices | Module |
| :------- | :---------------- | :----- |
| 01 – Data flow | Describing the function with `\|`, `&` and `~` | `activity1` |
| 02 – Primitives | Describing the function with `not`, `and`, `or` and internal wires | `activity2` |

In exercise 02, the internal wires are `not_A`, `not_B` and `not_C` for the inverted inputs, `Xm`, `Ym`, `Zm` and `Wm` for `fm`, and `XM`, `YM`, `ZM` and `WM` for `fM`.

Related lab: [lab-04](../labs/lab-04/).
