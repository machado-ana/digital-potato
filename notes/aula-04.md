# Aula 04 — Portas Lógicas Básicas

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Conceitos Básicos

- **Sinal Analógico vs. Sinal Digital:**
  - O processo de amostragem de um sinal analógico resulta em uma representação digitalizada cuja resolução é dada pela quantidade de bits da palavra digital.
- **Níveis Lógicos e Faixas de Tensão:**
  - As tensões analógicas são divididas em faixas que variam conforme a tecnologia da família lógica:
    - **Nível lógico alto (`1`)** (ex.: acima de `0,4 * VCC`).
    - **Indeterminado (`X`)** (ex.: entre `0,16 * VCC` e `0,4 * VCC`).
    - **Nível lógico baixo (`0`)** (ex.: abaixo de `0,16 * VCC`).
- **Tabela-Verdade:**
  - Lista todas as combinações possíveis das entradas de uma função lógica e suas respectivas saídas.
  - Para $N$ variáveis de entrada, a tabela possui $2^N$ linhas.

---

## 2. Portas Lógicas e Modelagem em Verilog

As portas podem ser descritas em Verilog por **fluxo de dados** (`assign`) ou por **primitivas** da linguagem (`gate inst_name (saida, entrada1, entrada2, ...);`).

> **Regra de sintaxe das primitivas:** o **primeiro argumento** dentro dos parênteses é sempre a **saída**, seguido pelas entradas.

### Resumo das Portas Estudadas

- **NOT (Inversora):** inverte o sinal de entrada ($\overline{A}$).
  - Fluxo de dados: `assign b1 = ~a1;`
  - Primitiva: `not inst1 (b2, a2);`
- **AND (E):** saída `1` somente quando todas as entradas são `1` ($A \cdot B$).
  - Fluxo de dados: `assign c1 = a1 & b1;`
  - Primitiva: `and inst1 (c2, a2, b2);`
- **OR (OU):** saída `1` quando pelo menos uma entrada é `1` ($A + B$).
  - Fluxo de dados: `assign c1 = a1 | b1;`
  - Primitiva: `or inst1 (c2, a2, b2);`
- **NAND (Não-E):** saída `0` somente quando todas as entradas são `1` ($\overline{A \cdot B}$).
  - Fluxo de dados: `assign c1 = ~(a1 & b1);`
  - Primitiva: `nand MyNand1 (c2, a2, b2);`
- **NOR (Não-OU):** basta que uma entrada seja `1` para que a saída seja `0` ($\overline{A + B}$).
  - Fluxo de dados: `assign c1 = ~(a1 | b1);`
  - Primitiva: `nor MyNor1 (c2, a2, b2);`
- **XOR (OU-Exclusivo):** atua como inversor controlado ($A \oplus B$).
  - Fluxo de dados: `assign c1 = a1 ^ b1;`
  - Primitiva: `xor MyXor1 (c2, a2, b2);`
- **XNOR (Coincidência / Não-OU-Exclusivo):** negação da porta XOR ($\overline{A \oplus B}$).
  - Fluxo de dados: `assign c1 = ~(a1 ^ b1);`
  - Primitiva: `xnor MyXnor1 (c2, a2, b2);`

_Nota:_ Tanto o fluxo de dados quanto as primitivas aceitam portas com mais de duas entradas (ex.: `xnor MyXnor2 (c3, a3, b3, a33);` e `assign c4 = ~(a4 ^ b4 ^ a44);`).

### Uso de Fios Internos (`wire`)

Quando uma função é composta por múltiplas portas em fluxo de dados, utilizam-se sinais `wire` para interligar os estágios:

```verilog
module logica_composta (input a, b, output s);
    wire w1;
    assign w1 = a | b;
    assign s  = ~w1;
endmodule
```

---

## 3. Atividades Práticas (Hands-on)

- **Pasta de trabalho:** `~/Work/aula_04/`
- **Atividade 1 (`atividade1`):**
  - `TOP_MODULE = atividade1`, `TB_MODULE = atividade1_tb`.
  - Simulação das portas NOT, OR e AND no GTKWave.
  - **Análise de nível indefinido (vermelho):** ocorre antes de um sinal `reg` receber seu primeiro valor inicial no _testbench_ (estado `X` até o instante em que o estímulo é atribuído).
- **Modificação da Atividade 1:**
  - Comentar as linhas em fluxo de dados e reescrever as portas utilizando **primitivas** da linguagem.
  - Executar `make clean` seguido de `make all`.
- **Atividade 3 (`atividade3`):**
  - `TOP_MODULE = atividade3`, `TB_MODULE = atividade3_tb`.
  - Simulação e construção de tabela-verdade de 4 entradas (`A, B, C, D`) com saídas para funções NOR e NAND de 4 entradas.
