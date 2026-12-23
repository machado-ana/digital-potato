# Aula 07 — Mapa de Karnaugh Aplicado e Projeto Hierárquico

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Mapa de Karnaugh Aplicado

### Exemplo 1: Decodificador BCD para Display de 7 Segmentos (`bcd_para_7seg`)

- Utiliza display de 7 segmentos do tipo **anodo comum**, no qual o nível lógico `0` acende o segmento e o nível lógico `1` apaga (ex.: dígito `0` em `GFEDCBA` = `7'b1000000`).
- As entradas `a, b, c, d` representam o dígito BCD (`0` a `9`), e as combinações de `10` a `15` são tratadas como **condições de tanto faz (_Don't Care_, `X`)** nos mapas de Karnaugh de cada segmento (`G` a `A`).
- Equações simplificadas implementadas no módulo:

```verilog
module bcd_para_7seg (
    input a, input b, input c, input d,
    output G, output F, output E, output D,
    output C, output B, output A
);
    assign G = (~a & ~b & ~c) | (~b & c & d);
    assign F = (~a & ~b & d)  | (~b & c) | (c & d);
    assign E = (d) | (b & ~c);
    assign D = (b & ~c & ~d)  | (b & c & d) | (~a & ~b & ~c & d);
    assign C = (~b & c & ~d);
    assign B = (b & ~c & d)   | (b & c & ~d);
    assign A = (b & ~c & ~d)  | (~a & ~b & ~c & d);
endmodule
```

### Exemplo 2: Somador Completo de 1 Bit (`somador_1b`)

- Entradas: `a`, `b`, `ci` (_carry-in_). Saídas: `s` (soma) e `co` (_carry-out_).
- Equações obtidas via Mapa de Karnaugh:
  - $C_o = C_i \cdot B + B \cdot A + C_i \cdot A$
  - $S = \overline{C_i}\cdot\overline{B}\cdot A + \overline{C_i}\cdot B\cdot\overline{A} + C_i\cdot\overline{B}\cdot\overline{A} + C_i\cdot B\cdot A$

```verilog
module somador_1b (
    input a, input b, input ci,
    output s, output co
);
    assign s  = (~ci & ~b & a) | (~ci & b & ~a) | (ci & ~b & ~a) | (ci & b & a);
    assign co = (ci & b) | (ci & a) | (b & a);
endmodule
```

---

## 2. Projeto Hierárquico

### Exemplo 3: Somador de 3 Bits (`somador_3b`)

- Instancia **três módulos `somador_1b`** interligados em cascata por sinais internos `wire co0, co1;`, conectando o `co` de um estágio ao `ci` do próximo.
- _Observação para o Teros HDL:_ para que o visualizador de esquemáticos exiba o projeto hierárquico corretamente, todos os módulos precisam estar no mesmo arquivo.

### Exemplo 4: Somador com Decodificador BCD para 7 Segmentos (`topo`)

- Integra `somador_3b` e `bcd_para_7seg` utilizando fios internos `wire wa, wb, wc, wd;`:
  - `sw[2:0]` $\rightarrow$ entrada `a` do somador; `sw[5:3]` $\rightarrow$ entrada `b`; `sw[6]` $\rightarrow$ `ci`.
  - `{co, s[2:0]}` conectados a `{wa, wb, wc, wd}` na entrada do `bcd_para_7seg`, cuja saída aciona `hex0[6:0]`.
- _Limitação lógica:_ a soma de dois números de 3 bits (com _carry-in_) pode chegar a `14` (ou `15`), mas o decodificador BCD só foi projetado para exibir dígitos de `0` a `9`.

---

## 3. Fluxo de Projeto (Simulação e Síntese no Quartus)

A partir desta aula, o `Makefile` suporta dois fluxos:

- **Simulação:**
  1. Listar todos os módulos do projeto hierárquico no arquivo `sources.f` (um módulo por linha). Caso um módulo instanciado não esteja em `sources.f`, ocorrerá erro de _undefined entity_ na compilação/síntese.
  2. Informar `PROJECT_NAME` no `Makefile`.
  3. Executar `make view` (simula e abre o GTKWave) ou `make clean`.
- **Projeto Quartus Prime (Placa DE10-Lite):**
  1. Configurar `PROJECT_NAME` no `Makefile` e ajustar a seção `pinagem` no arquivo `novo_setup_project`.
  2. Executar `make project`, `make synth` e `make pgm`.

---

## 4. Atividade Prática (Hands-on)

- **Atividade única:** descompactar o projeto fornecido em `~/Work/`, inspecionar `somador_1b.v`, `somador_3b.v`, `bcd_para_7seg.v`, `topo.v` e `sources.f`, e testar o somador com display de 7 segmentos na placa **DE10-Lite**.
