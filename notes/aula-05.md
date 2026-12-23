# Aula 05 — Álgebra Booleana e Tabela-Verdade

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Álgebra Booleana e Teoremas

Homenagem a **George Boole**, que introduziu o sistema algébrico nas obras _The Mathematical Analysis of Logic_ (1847) e _The Laws of Thought_ (1854).

### Principais Teoremas (Versões Duais)

| Nome                  | Versão a                                                                          | Versão b                                                                            |
| :-------------------- | :-------------------------------------------------------------------------------- | :---------------------------------------------------------------------------------- |
| **Elemento unitário** | $X + 1 = 1$                                                                       | $X \cdot 0 = 0$                                                                     |
| **Elemento nulo**     | $X + 0 = X$                                                                       | $X \cdot 1 = X$                                                                     |
| **Idempotência**      | $X + X = X$                                                                       | $X \cdot X = X$                                                                     |
| **Complementaridade** | $X + \overline{X} = 1$                                                            | $X \cdot \overline{X} = 0$                                                          |
| **Comutativa**        | $X + Y = Y + X$                                                                   | $X \cdot Y = Y \cdot X$                                                             |
| **Associativa**       | $X + Y + Z = (X + Y) + Z = X + (Y + Z)$                                           | $X \cdot Y \cdot Z = (X \cdot Y) \cdot Z = X \cdot (Y \cdot Z)$                     |
| **De Morgan**         | $\overline{X + Y} = \overline{X} \cdot \overline{Y}$                              | $\overline{X \cdot Y} = \overline{X} + \overline{Y}$                                |
| **Distributiva**      | $X(Y + Z) = X \cdot Y + X \cdot Z$                                                | $X + Y \cdot Z = (X + Y) \cdot (X + Z)$                                             |
| **Combinação**        | $X \cdot Y + X \cdot \overline{Y} = X$                                            | $(X + Y) \cdot (X + \overline{Y}) = X$                                              |
| **Absorção**          | $X + X \cdot Y = X$                                                               | $X(X + Y) = X$                                                                      |
| **Eliminação**        | $X + \overline{X} \cdot Y = X + Y$                                                | $X(\overline{X} + Y) = X \cdot Y$                                                   |
| **Consenso**          | $X \cdot Y + \overline{X} \cdot Z = X \cdot Y + \overline{X} \cdot Z + Y \cdot Z$ | $(X + Y) \cdot (\overline{X} + Z) = (X + Y) \cdot (\overline{X} + Z) \cdot (Y + Z)$ |
| **Conversão**         | $X \cdot Y + \overline{X} \cdot Z = (X + Z) \cdot (\overline{X} + Y)$             | $(X + Y) \cdot (\overline{X} + Z) = X \cdot Z + \overline{X} \cdot Y$               |

---

## 2. Tabelas-Verdade: Minitermos e Maxtermos

Minitermos e maxtermos são propriedades das combinações de entrada da tabela-verdade:

- **Minitermos ($m$):** representam cada linha da tabela por um **produto** das variáveis de entrada (onde `0` aparece barrado e `1` sem barra), associados às linhas onde a saída é `1`.
- **Maxtermos ($M$):** representam cada linha da tabela por uma **soma** das variáveis de entrada (onde `1` aparece barrado e `0` sem barra), associados às linhas onde a saída é `0`.
- Para obter o maxtermo a partir do minitermo da mesma linha, basta aplicar o teorema de **De Morgan**.

### Formas Canônicas de Representação

Exemplo para a função que identifica valores pares em uma palavra de 3 bits $(A, B, C)$:

- **Forma Soma de Produtos (SoP — Minitermos):**
  $$f = \sum m(0, 2, 4, 6) = \overline{A}\cdot\overline{B}\cdot\overline{C} + \overline{A}\cdot B\cdot\overline{C} + A\cdot\overline{B}\cdot\overline{C} + A\cdot B\cdot\overline{C}$$
- **Forma Produto de Somas (PoS — Maxtermos):**
  $$f = \prod M(1, 3, 5, 7) = (A + B + \overline{C}) \cdot (A + \overline{B} + \overline{C}) \cdot (\overline{A} + B + \overline{C}) \cdot (\overline{A} + \overline{B} + \overline{C})$$

---

## 3. Atividades Práticas (Hands-on)

Ambas as atividades implementam a mesma função lógica de 3 entradas (`A, B, C`) em três saídas equivalentes: `fm` (Soma de Produtos), `fM` (Produto de Somas) e `fs` (forma simplificada).

- **Atividade 1 (`atividade1`):**
  - `TOP_MODULE = atividade1`, `TB_MODULE = atividade1_tb`.
  - Implementação utilizando **fluxo de dados** (`|`, `&`, `~`).
- **Atividade 2 (`atividade2`):**
  - `TOP_MODULE = atividade2`, `TB_MODULE = atividade2_tb`.
  - Implementação utilizando **portas lógicas primitivas** (`not`, `and`, `or`) e fios internos (`wire not_A, not_B, not_C;`, `Xm, Ym, Zm, Wm` para `fm`, e `XM, YM, ZM, WM` para `fM`).
  - Simulação com `make all` e verificação no GTKWave de que `fm`, `fM` e `fs` produzem formas de onda idênticas.
