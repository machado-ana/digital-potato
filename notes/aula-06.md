# Aula 06 — Mapa de Karnaugh

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Introdução e Características do Mapa de Karnaugh

O **Mapa de Karnaugh** (Diagrama K ou _K-Map_), inventado em 1953 por **Maurice Karnaugh** (Bell Labs) como um refinamento dos diagramas de Veitch, é uma ferramenta visual para simplificar expressões booleanas organizando a tabela-verdade em uma grade bidimensional.

### Regras e Propriedades Fundamentais

- **Células:** cada célula do mapa representa uma combinação única das variáveis de entrada (um minitermo/maxtermo).
- **Código de Gray:** as linhas e colunas são ordenadas segundo o Código de Gray (`00`, `01`, `11`, `10`), garantindo que apenas **1 bit** mude entre células adjacentes.
- **Agrupamento:** na forma Soma de Produtos, agrupam-se células com `1` em tamanhos que sejam **potências de 2** ($1, 2, 4, 8, \dots$).
  - Quanto maior o grupo, mais variáveis são eliminadas: em um grupo de $2^k$ células, eliminam-se $k$ variáveis (ex.: uma quadra de 4 células elimina 2 variáveis; um grupo de 8 células em um mapa de 4 variáveis deixa apenas 1 variável).
- **Formato Toroidal:** o mapa é uma representação planificada cujas bordas opostas se tocam (topo com base, esquerda com direita, e os quatro cantos entre si).

### Organização dos Mapas (2, 3 e 4 Variáveis)

- **2 variáveis $z(a, b)$:** grade $2 \times 2$ (células `0, 2` na linha `b=0` e `1, 3` na linha `b=1`).
- **3 variáveis $z(a, b, c)$:** grade $2 \times 4$ com colunas `ab` em `00, 01, 11, 10` e linhas `c` em `0, 1`.
- **4 variáveis $z(a, b, c, d)$:** grade $4 \times 4$ com colunas `ab` em `00, 01, 11, 10` e linhas `cd` em `00, 01, 11, 10`.

---

## 2. Atividades Práticas (Hands-on)

- **Pasta de trabalho:** `~/Work/aula_06/`
- **Atividade 1 (`encontra_par`):**
  - `TOP_MODULE = encontra_par`, `TB_MODULE = encontra_par_tb`.
  - Criar `src/encontra_par.v` implementando a expressão simplificada do **Exemplo 1** (identificação de números pares).
  - Executar `make all` e monitorar os sinais no GTKWave.
- **Atividade 2 (`encontra_primo_3`):**
  - Implementação em Verilog da expressão simplificada do **Exemplo 2** (identificação de números primos de 3 bits) e simulação com `encontra_primo_3_tb.v`.
- **Atividade 3 (`encontra_primo_4`):**
  - `TOP_MODULE = encontra_primo_4`, `TB_MODULE = encontra_primo_4_tb`.
  - Criar `src/encontra_primo_4.v` implementando a expressão simplificada do **Exemplo 3** (números primos de 4 bits).
  - Executar `make all` e verificar no GTKWave.
