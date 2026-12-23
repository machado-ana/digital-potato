# Digital Potato 🥔

## Overview

This repository tracks my studies in digital circuits and Verilog for **ELTD10 – Introduction to Digital Electronics** (UNIFEI).

- **Notes** — summaries of the lectures by Professor Gustavo Della Colletta.
- **Labs** — Verilog modules and testbenches from the weekly lab sessions.
- **Assignments** (`trabalhos/`) — the two graded projects of the course.

Repository status: in progress. Labs 07 and 08 are still to be added.

## Repository structure

```
digital-potato/
├── notes/                      # Lecture notes (aula-02 to aula-10)
├── labs/                       # Lab exercises, one folder per lab
│   ├── lab-00/                 # Inverter
│   ├── lab-01/                 # 1-bit full adder with primitives
│   ├── lab-02/                 # Vectors and reduction operators
│   ├── lab-03/                 # Circuits with primitives and data flow
│   ├── lab-04/                 # 4-bit prime number detector
│   ├── lab-05/                 # 1-bit and 3-bit adders
│   └── lab-06/                 # Priority encoder and code converter
├── trabalhos/                  # Graded assignments
│   ├── t-01/                   # Water tank pump control
│   ├── t-02/                   # Priority encoder with 7-segment display
│   └── t02-makefile/           # t-02 set up for the DE10-Lite board
├── makefile/                   # Project template (Makefile and pin assignment)
├── LICENSE
└── README.md
```

Each module `name.v` has a testbench `name_tb.v`. Folder and module names are in Portuguese, as in the course: `aula` is lesson, `atv` is activity, `ex` is exercise and `somador` is adder.

## Progress

### Notes

| Lesson | Topic | Notes | Related lab |
| :----- | :---- | :---- | :---------- |
| 02 | Design flow and verification | [aula-02](./notes/aula-02.md) | [lab-00](./labs/lab-00/) |
| 03 | Number systems | [aula-03](./notes/aula-03.md) | [lab-02](./labs/lab-02/) |
| 04 | Basic logic gates | [aula-04](./notes/aula-04.md) | [lab-01](./labs/lab-01/) · [lab-03](./labs/lab-03/) |
| 05 | Boolean algebra and truth tables | [aula-05](./notes/aula-05.md) | [lab-04](./labs/lab-04/) |
| 06 | Karnaugh maps | [aula-06](./notes/aula-06.md) | [lab-04](./labs/lab-04/) |
| 07 | Applied Karnaugh maps and hierarchical design | [aula-07](./notes/aula-07.md) | [lab-05](./labs/lab-05/) |
| 08 | Encoders, decoders and code converters | [aula-08](./notes/aula-08.md) | [lab-06](./labs/lab-06/) |
| 09 | Multiplexers | [aula-09](./notes/aula-09.md) | lab-07 (to do) |
| 10 | Demultiplexers | [aula-10](./notes/aula-10.md) | — |

Lab 08 (4-bit comparator) is also to do.

### Assignments

| Assignment | What it does | Files |
| :--------- | :----------- | :---- |
| T-01 | Turns on a pump when at most one of the four level sensors is active | [statement](./trabalhos/t-01/instrucoes.md) · [circuit](./trabalhos/t-01/circuito/src/) · [report](./trabalhos/t-01/relatorio.pdf) |
| T-02 | Shows on a 7-segment display which of four switches is on, with priority D > C > B > A | [statement](./trabalhos/t-02/instrucoes.md) · [circuit](./trabalhos/t-02/circuito/) |

The statements and the report are in Portuguese.

## Running locally

You will need [Icarus Verilog](https://steveicarus.github.io/iverilog/) to simulate and [GTKWave](https://gtkwave.sourceforge.net/) to view the waveforms.

### Labs

Run the commands from the exercise folder, because the testbenches save the waveforms in `sim/`:

```bash
cd labs/lab-05/somador_3b
mkdir -p sim
iverilog -o sim/simulacao.vvp *.v
vvp sim/simulacao.vvp
gtkwave sim/somador_3b_tb.vcd
```

### Assignments

T-01 uses the Makefile:

```bash
cd trabalhos/t-01/circuito
make view       # compile, simulate and open GTKWave
```

T-02 keeps its testbenches in a separate folder:

```bash
cd trabalhos/t-02/circuito
mkdir -p sim
iverilog -o sim/topo.vvp *.v testbenches/topo_tb.v
vvp sim/topo.vvp
```

### DE10-Lite board

Synthesis requires Quartus Prime. The Makefile expects version 18.1 in `/apps/altera/18.1/`; change the `QUARTUS_*` variables if yours is elsewhere.

To start a new project, copy `makefile/`, set `PROJECT_NAME` in the `Makefile`, list the modules in `src/sources.f` and assign the pins in `pinagem.tcl`. Then:

```bash
make synth      # create the project and compile it
make pgm        # program the board over USB-Blaster
```

## License

MIT — see [LICENSE](./LICENSE).
