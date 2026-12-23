# Aula 03 — Sistemas Numéricos

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Sistemas de Numeração Posicionais

Todos os sistemas estudados são **posicionais**, onde o peso de cada dígito depende da sua posição e da base do sistema:

- **Sistema Decimal (Base 10):**
  - Símbolos: `0, 1, 2, 3, 4, 5, 6, 7, 8, 9`.
  - Exemplo: $333 = 3 \times 10^2 + 3 \times 10^1 + 3 \times 10^0$.
- **Sistema Binário (Base 2):**
  - Símbolos: `0, 1`.
  - Representação: $101_2$.
  - Exemplo: $101_2 = 1 \times 2^2 + 0 \times 2^1 + 1 \times 2^0 = 5_{10}$.
- **Sistema Hexadecimal (Base 16):**
  - Símbolos: `0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F`.
  - Representação: $101_{16}$, `101h`, `0x101`.
  - Exemplo: $101_{16} = 1 \times 16^2 + 0 \times 16^1 + 1 \times 16^0 = 257_{10}$.
- **Sistema Octal (Base 8):**
  - Símbolos: `0, 1, 2, 3, 4, 5, 6, 7`.
  - Representação: $101_8$.
  - Exemplo: $101_8 = 1 \times 8^2 + 0 \times 8^1 + 1 \times 8^0 = 65_{10}$.

---

## 2. Conversão entre Sistemas de Numeração

### Tabela de Conversão Rápida (0 a 15)

| Octal | Decimal | Hexadecimal | Binário |
| :---: | :-----: | :---------: | :-----: |
|   0   |    0    |      0      | `0000`  |
|   1   |    1    |      1      | `0001`  |
|   2   |    2    |      2      | `0010`  |
|   3   |    3    |      3      | `0011`  |
|   4   |    4    |      4      | `0100`  |
|   5   |    5    |      5      | `0101`  |
|   6   |    6    |      6      | `0110`  |
|   7   |    7    |      7      | `0111`  |
|  10   |    8    |      8      | `1000`  |
|  11   |    9    |      9      | `1001`  |
|  12   |   10    |      A      | `1010`  |
|  13   |   11    |      B      | `1011`  |
|  14   |   12    |      C      | `1100`  |
|  15   |   13    |      D      | `1101`  |
|  16   |   14    |      E      | `1110`  |
|  17   |   15    |      F      | `1111`  |

### Binário $\rightarrow$ Hexadecimal

1. Agrupar os bits de **4 em 4**, da direita para a esquerda.
2. Se o último grupo à esquerda tiver menos de 4 bits, completar com `0` à esquerda.
3. Converter cada grupo pela tabela ou somando os pesos binários.

- _Exemplo:_ `1000 0010 0111 1111` $\rightarrow$ `827F`$_{16}$.

### Binário $\rightarrow$ Octal

1. Agrupar os bits de **3 em 3**, da direita para a esquerda.
2. Se o último grupo à esquerda tiver menos de 3 bits, completar com `0` à esquerda.
3. Converter cada grupo pela tabela ou somando os pesos binários.

- _Exemplo:_ `010 000 110 111` $\rightarrow$ `2067`$_8$.

---

## 3. Palavras Digitais Padronizadas

Para valores **não sinalizados**, a faixa de representação é de $0$ a $2^n - 1$:

| Palavra       | Número de bits ($n$) | Faixa de representação |
| :------------ | :------------------: | :--------------------- |
| **nibble**    |          4           | `0` a `15`             |
| **byte**      |          8           | `0` a `255`            |
| **half-word** |          16          | `0` a `65.535`         |
| **word**      |          32          | `0` a `4.294.967.295`  |

---

## 4. Vetores e Literais em Verilog

### Declaração e Fatiamento de Vetores

```verilog
module atividade3 (
    input  [31:0] val_in,     // Entrada de 32 bits
    output [31:0] val_out_32, // Saída de 32 bits
    output [15:0] val_out_16, // Saída de 16 bits
    output [7:0]  val_out_8,  // Saída de 8 bits
    output [3:0]  val_out_4   // Saída de 4 bits
);
    assign val_out_32 = val_in;
    assign val_out_16 = val_in[15:0]; // 16 bits menos significativos
    assign val_out_8  = val_in[7:0];  // 8 bits menos significativos
    assign val_out_4  = val_in[3:0];  // 4 bits menos significativos
endmodule
```

### Sintaxe de Representação Numérica

```text
<bits>'<base numérica><valor na base desejada>
```

- `h`: hexadecimal
- `d`: decimal
- `b`: binário
- `o`: octal

---

## 5. Atividades Práticas (Hands-on)

- **Pasta de trabalho:** `~/Work/aula_03/`
- **Visualização no GTKWave:** alterar o _Data Format_ dos sinais (clique direito no sinal $\rightarrow$ _Data Format_) entre _Binary_, _Decimal_, _Octal_ e _Hex_.
- **Atividade 3 (`atividade3`):**
  - `TOP_MODULE = atividade3`, `TB_MODULE = atividade3_tb`.
  - Observar um contador ligado à entrada `val_in` e analisar o comportamento de _overflow_ (retorno a `0`) nas saídas fatiadas (ex.: `val_out_4` retorna a `0` após `15`; aumentando a contagem do _testbench_ para `300`, observar quais saídas sofrem _overflow_).
