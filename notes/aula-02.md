# Aula 02 — Fluxo de Projeto e Verificação

> Anotações baseadas nos slides da disciplina _Introdução à Eletrônica Digital_ (UNIFEI — Prof. Gustavo Della Colletta).

---

## 1. Fluxo de Projeto e Ferramentas

O desenvolvimento e a verificação de circuitos digitais em Verilog seguem um ciclo iterativo automatizado por `Makefile`:

1. **Editor de texto:** VS Code com extensão **Teros HDL** (edição de código e visualização de esquemáticos).
2. **Simulador:** **Icarus Verilog** (`iverilog`) para compilação e simulação funcional.
3. **Visualizador:** **GTKWave** para análise das formas de onda (`.vcd`).
4. **Automação:** `Makefile` integrando compilação, simulação e abertura do visualizador.

### Estrutura Padrão de Pastas

Os projetos devem ser criados **sempre** na pasta `Work` (usando o comando _Create New Templated Folder_):

```text
projeto/
├── Makefile          # Script de automação da compilação e simulação
├── README.md         # Documentação do projeto
├── src/              # Código-fonte (Input)
│   ├── inversor.v    # Módulo principal
│   └── inversor_tb.v # Testbench
├── sim/              # Resultados de simulação (Output)
│   └── inversor_tb.vcd # Formas de onda para o GTKWave
└── .outputs/         # Binários temporários (Hidden)
    └── simulacao.vvp # Arquivo compilado pelo Icarus Verilog
```

### Receitas do `Makefile`

| Comando         | Descrição                                                              |
| :-------------- | :--------------------------------------------------------------------- |
| `make help`     | Exibe mensagem de ajuda e dicas de uso                                 |
| `make all`      | Compila, simula e abre o GTKWave de uma vez                            |
| `make compile`  | Cria `.outputs/` e compila os arquivos de `src/` usando Icarus Verilog |
| `make simulate` | Executa a simulação e move o arquivo `.vcd` para `sim/`                |
| `make view`     | Abre o GTKWave para visualização das formas de onda                    |
| `make clean`    | Apaga as pastas de simulação e `.outputs/`                             |

---

## 2. Introdução ao Verilog (HDL)

- **Simulação vs. Síntese:**
  - **Simulação:** testa o comportamento lógico do circuito no computador.
  - **Síntese:** transforma a descrição em código em conexões físicas (FPGA ou ASIC).
- **Tipos de descrição:**
  1. **Estrutural (primitivas e fluxo de dados)** — foco do curso.
  2. Comportamental (não abordada neste curso).

### Módulos

Um módulo Verilog é análogo a um circuito integrado: possui terminais, pode ser interligado a outros módulos e pode ser instanciado dentro de outro módulo.

**Primeira forma de declarar módulo (estilo ANSI):**

```verilog
module inversor ( // módulo do inversor
    input a,      // entrada do inversor
    output b      // saída do inversor
);
    assign b = ~a; // a saída é o complemento da entrada
endmodule
```

**Segunda forma de declarar módulo:**

```verilog
module inversor (a, b);
    input a;       // Entrada do inversor
    output b;      // Saída do inversor
    assign b = ~a; // A saída é o complemento da entrada
endmodule
```

### Testbench

Características do módulo de _testbench_:

1. Não possui terminais na declaração do módulo.
2. Traz uma instância do módulo sob teste (`dut` ou `uut`).
3. As **entradas** do módulo sob teste são ligadas a sinais do tipo `reg` (estímulos).
4. As **saídas** do módulo sob teste são ligadas a sinais do tipo `wire` (monitoramento).

Estrutura básica (`inversor_tb.v`):

```verilog
`timescale 1ns / 100ps // Unidade da grade / resolução temporal

module inversor_tb;
    reg a;   // Estímulo aplicado na entrada
    wire b;  // Saída monitorada

    // Configuração para gerar o arquivo de forma de onda (VCD)
    initial begin
        $dumpfile("sim/inversor_tb.vcd"); // Salva a forma de onda na pasta sim
        $dumpvars(0, inversor_tb);
    end

    // Instanciação do módulo sob teste
    inversor uut (
        .a(a),
        .b(b)
    );

    // Aplicação de estímulos e verificação
    initial begin
        a = 0;
        #10; // Aguarda 10 unidades de tempo
        if (b !== 1) $display("O teste 1 falhou");
        else         $display("O teste 1 passou");
    end
endmodule
```

---

## 3. Atividades Práticas (Hands-on)

- **Projeto inicial (`inversor`):**
  - Configurar `TOP_MODULE = inversor` e `TB_MODULE = inversor_tb` no `Makefile`.
  - Executar `make all` e monitorar os sinais `a` e `b` no GTKWave.
- **Modificação do projeto (segundo inversor):**
  - Adicionar uma segunda entrada (`c`) e uma segunda saída (`d`) no módulo `inversor`.
  - No _testbench_, criar o sinal de monitoramento `d` e ligar as entradas dos dois inversores ao mesmo sinal de estímulo `a`.
  - Executar `make clean`, depois `make all` e clicar em **reload** no GTKWave para atualizar as formas de onda.
