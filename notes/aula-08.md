# Aula 08 — Codificadores, Decodificadores e Conversores de Códigos

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Teoria

### Codificadores

- Convertem **$M$ linhas de entrada** em **$N$ linhas de saída**, respeitando $M \le 2^N$.
- **Regra fundamental:** apenas **uma** linha de entrada deve estar ativa por vez.
- **Exemplo (Teclado Decimal para $BCD\_{XS3}$ — Excesso de 3):**
  - 10 entradas ativas ($X_0$ a $X_9$) codificadas em 4 saídas ($Y_3 Y_2 Y_1 Y_0$, de `0011` para $X_0$ até `1100` para $X_9$):
    - $Y_3 = X_5 + X_6 + X_7 + X_8 + X_9$
    - $Y_2 = X_1 + X_2 + X_3 + X_4 + X_9$
    - $Y_1 = X_0 + X_3 + X_4 + X_7 + X_8$
    - $Y_0 = X_0 + X_2 + X_4 + X_6 + X_8$

### Decodificadores

- Convertem **$N$ linhas de entrada** em **$M$ linhas de saída** ($M \le 2^N$), ativando a linha de saída correspondente ao código binário presente na entrada.
- **Exemplo (BCD para Decimal Complementado — saídas ativas em `0`):**
  - Entradas `DCBA` e saídas `Y[9:0]` (ex.: para `0011`, a saída $Y_3$ vai a `0` e as demais permanecem em `1`).
  - Lendo pelos `0`s ativos, cada saída possui um único termo (não exigindo Mapa de Karnaugh).

### Conversores de Códigos

- Convertem um código de $M$ linhas de entrada em outro de $N$ linhas de saída.
- **Relação com Mapas de Karnaugh:**
  - O número de **linhas de saída** determina a quantidade de Mapas de Karnaugh a resolver.
  - O número de **linhas de entrada** determina o número de variáveis em cada mapa.
  - Códigos inválidos na entrada geram condições de **tanto faz (_don't care_)**.
- **Exemplo ($BCD\_{5311}$ com entradas `HGFE` para $BCD\_{8421}$ com saídas `DCBA`):**
  - $A = \overline{H}\cdot\overline{G}\cdot\overline{F}\cdot E + \overline{H}\cdot\overline{G}\cdot\overline{E} + \overline{G}\cdot F + \overline{H}\cdot G\cdot E + H\cdot F$
  - $B = \overline{H}\cdot G\cdot\overline{E} + G\cdot F + H\cdot\overline{G}$
  - $C = \overline{H}\cdot G\cdot\overline{E} + H\cdot\overline{G}$
  - $D = H\cdot G$

---

## 2. Fluxo Quartus e Simulação

- **Simulação:** listar todos os módulos em `sources.f`, definir `PROJECT_NAME` no `Makefile` e rodar `make view` (`make clean` para limpar).
- **Placa DE10-Lite:** configurar `PROJECT_NAME` no `Makefile`, ajustar a seção `pinagem` no arquivo `pinagem.tcl` e executar `make project`, `make synth` e `make pgm`.

---

## 3. Atividades Práticas (Hands-on)

1. **Codificador (`Decimal para BCD_XS3`):**
   - Implementar por **portas lógicas primitivas** (4 portas OR independentes, sem necessidade de fios internos).
   - Entrada vetorial de 10 bits (`X`) e saída vetorial de 4 bits (`Y`).
   - Simular com o _testbench_ fornecido.
2. **Decodificador (BCD para Decimal):**
   - Aplicar o teorema de **De Morgan** para obter as expressões de saída não invertidas.
   - Implementar por **fluxo de dados**, com entradas escalares (`D, C, B, A`) e saída vetorial de 10 bits (`Y`).
   - Simular com o _testbench_ fornecido.
3. **Conversor de Código ($BCD\_{5311} \rightarrow BCD\_{8421}$ na DE10-Lite):**
   - Implementar o conversor por **fluxo de dados**, com entradas escalares (`H, G, F, E`) e saídas escalares (`D, C, B, A`).
   - Projeto hierárquico `topo` conectando o `conversor` (chaves `SW[3:0]`) ao `bcd_para_7seg` (display `HEX0[6:0]`) na placa DE10 e testar conforme a tabela verdade.
