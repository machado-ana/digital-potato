# Aula 09 — Circuitos Multiplexadores

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Multiplexadores de Canal Único

Um multiplexador (MUX) seleciona uma entre várias entradas de dados e a encaminha para uma única saída `Y` com base nas linhas de seleção `S`.

- **MUX 2x1 (`mux21a`):** 2 entradas de dados (`A, B`), 1 bit de seleção (`S`) e 1 saída (`Y`).
  - Equação lógica: $Y = \overline{S}\cdot A + S\cdot B$.
  - Quando $S = 0 \rightarrow Y = A$; quando $S = 1 \rightarrow Y = B$.
- **MUX 4x1:** 4 entradas de dados (`A, B, C, D`), **2 bits de seleção** (`S[1:0]`) e 1 saída (`Y`).
  - $S = 00 \rightarrow A$, $S = 01 \rightarrow B$, $S = 10 \rightarrow C$, $S = 11 \rightarrow D$.

---

## 2. Arranjo Hierárquico de Multiplexadores

É possível construir multiplexadores maiores instanciando blocos menores:

- **MUX 4x1 usando três unidades 2x1 (`mux41c`):**
  - Camada 1: `mux0` (seleciona entre `A` e `B` via `S[0]`, gerando `Y0`) e `mux1` (seleciona entre `C` e `D` via `S[0]`, gerando `Y1`).
  - Camada 2: `mux2` (seleciona entre `Y0` e `Y1` via `S[1]`, gerando `Y`).
- **MUX 8x1 (`mux81`):** construído na camada 1 com **dois módulos `mux41c`** e na camada 2 com **um módulo `mux21a`**.

---

## 3. Multiplexadores de Múltiplos Canais (Vetoriais)

Operam com barramentos (vetores) de dados em vez de bits individuais:

- **MUX 2x2 (`mux22a`):** duas entradas vetoriais de 2 bits (`dado_a[1:0]`, `dado_b[1:0]`), 1 bit de seleção (`s`) e saída vetorial de 2 bits (`y[1:0]`).
  - Implementado com **duas instâncias de `mux21a`** (uma para o bit `0` e outra para o bit `1`), compartilhando o mesmo seletor `s`.
- **MUX 2x4 (`mux24a`):** duas entradas vetoriais de 4 bits (`dados_a`, `dados_b`), **1 linha de seleção** (`S`) e saída vetorial de **4 bits** (`Y`), utilizando 4 instâncias de `mux21a`.

---

## 4. Atividades Práticas (Hands-on)

- **Configuração padrão:** atualizar nome do projeto no `Makefile`, listar todos os módulos hierárquicos em `sources.f`, configurar `pinagem.tcl` quando usar a placa e utilizar `make clean`, `make view`, `make project`, `make synth` e `make pgm`.
- **Atividade 1 (`mux81.v`):**
  - Construir um MUX 8x1 usando apenas `mux41c` e `mux21a` (entradas escalares `A` a `H`, seleção vetorial de 3 bits `S`, saída escalar `Y`).
  - Para visualizar o esquemático completo no Teros HDL, colar `mux41c` e `mux21a` no mesmo arquivo de `mux81.v`.
- **Atividade 2 (`mux81_tb.v`):**
  - Completar o _testbench_ com a instância do `mux81` e os estímulos de dados/seleção, simular e verificar as formas de onda.
- **Atividade 3 (`mux24a.v`):**
  - Implementar um MUX 2x4 usando apenas `mux21a` e simular com `mux24a_tb.v`.
- **Atividade 4 (`topo.v` na placa DE10-Lite):**
  - Conectar `mux24a` a `bcd_para_7seg` para exibir no display `hex0` o valor selecionado.
  - `sw[3:0]` $\rightarrow$ `dados_a`; `sw[7:4]` $\rightarrow$ `dados_b`; `sw[8]` $\rightarrow$ seleção `S` do multiplexador.
  - _Atenção:_ a ordem de significância na entrada do `bcd_para_7seg` é `abcd`.
