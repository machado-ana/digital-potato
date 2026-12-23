# Aula 10 — Circuitos Demultiplexadores

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Demultiplexadores de Canal Único

Um demultiplexador (DEMUX) realiza a operação inversa do multiplexador: recebe uma **única entrada de dados (`Y`)** e a direciona para uma de várias saídas conforme o valor das linhas de seleção (`S`). As saídas não selecionadas permanecem em `0`.

- **DEMUX 1x2:** entrada `Y`, seletor `S` e saídas `A, B`.
  - Quando $S = 0 \rightarrow A = Y, B = 0$; quando $S = 1 \rightarrow A = 0, B = Y$.
  - Equações lógicas: $A = \overline{S}\cdot Y$ e $B = S\cdot Y$.
  - **Implementação por fluxo de dados (`demux12a`):**

    ```verilog
    module demux12a (input Y, input S, output A, output B);
        assign A = Y & ~S;
        assign B = Y & S;
    endmodule
    ```

  - **Implementação por primitivas (`demux12b`):**

    ```verilog
    module demux12b (input Y, input S, output A, output B);
        wire nS;
        not not1 (nS, S);
        and and1 (A, Y, nS);
        and and2 (B, Y, S);
    endmodule
    ```

- **DEMUX 1x4 (`demux14`):** entrada `Y`, 2 bits de seleção (`S1, S0`) e 4 saídas (`A, B, C, D`).
  - Exemplo: com `S1 = 1` e `S0 = 0`, a entrada `Y` é direcionada para a saída `C`.

---

## 2. Arranjo e Múltiplos Canais

- **Expansão hierárquica:** módulos menores (`demux12a`, `demux14c`) podem ser interconectados em estágios para ampliar o número de saídas (ex.: DEMUX 1x8).
- **Demultiplexadores de múltiplos canais (vetoriais):** roteiam barramentos de $k$ bits em paralelo utilizando uma instância de demultiplexador de 1 bit para cada bit do barramento, compartilhando os mesmos sinais de seleção.

---

## 3. Atividades Práticas (Hands-on)

- **Atividade 1 (`demux18.v`):**
  - Construir um **DEMUX 1x8** interconectando hierarquicamente módulos `demux14c` e `demux12a`.
- **Atividade 2 (`demux18_tb.v`):**
  - Completar o _testbench_ do `demux18` e verificar o roteamento nas formas de onda no GTKWave.
- **Atividade 3 (`demux44a.v`):**
  - Implementar e simular um **DEMUX 4x4** (entrada vetorial de 4 bits e 4 saídas vetoriais de 4 bits) utilizando **apenas** instâncias do módulo `demux12a`.
- **Atividade 4 (`topo.v` na placa DE10-Lite):**
  - Conectar o módulo `demux44a` a quatro instâncias de `bcd_para_7seg`.
  - `sw[3:0]`: fornece o dado binário de 4 bits a ser exibido.
  - `sw[5:4]`: atua como seleção do demultiplexador, escolhendo para qual dos 4 displays de 7 segmentos os dados de `sw[3:0]` serão direcionados.
