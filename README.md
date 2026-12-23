# Digital Potato 🥔

## Overview

This repository tracks my studies in digital circuits and Verilog for **ELTD10 – Introduction to Digital Electronics** (UNIFEI).

- **Notes** — summaries of the lectures by Professor Gustavo Della Colletta.
- **Labs** — Verilog modules and testbenches from the weekly lab sessions.
- **Assignments** — the two graded projects of the course.

Repository status: in progress. Labs 00 to 08 and both assignments are included; lab 08 only has the simulation so far, not the board setup.

## Repository structure

```
digital-potato/
├── notes/                      # Lecture notes (lesson-02 to lesson-10)
├── labs/                       # Lab exercises, one folder per lab
│   ├── lab-00/                 # Inverter
│   ├── lab-01/                 # 1-bit full adder with primitives
│   ├── lab-02/                 # Vectors and reduction operators
│   ├── lab-03/                 # Circuits with primitives and data flow
│   ├── lab-04/                 # 4-bit prime number detector
│   ├── lab-05/                 # 1-bit and 3-bit adders
│   ├── lab-06/                 # Priority encoder and code converter
│   ├── lab-07/                 # Multiplexers and hexadecimal 7-segment decoder
│   └── lab-08/                 # 4-bit comparator
├── assignments/                # Graded assignments
│   ├── assignment-01/          # Water tank pump control
│   ├── assignment-02/          # Priority encoder with 7-segment display
│   └── assignment-02-board/    # Assignment 02 set up for the DE10-Lite board
├── makefile/                   # Project template (Makefile and pin assignment)
├── LICENSE
└── README.md
```

Each module `name.v` has a testbench `name_tb.v`. In the labs, `act` is an activity and `ex` is an exercise.

## Progress

### Notes

| Lesson | Topic | Notes | Related lab |
| :----- | :---- | :---- | :---------- |
| 02 | Design flow and verification | [lesson-02](./notes/lesson-02.md) | [lab-00](./labs/lab-00/) |
| 03 | Number systems | [lesson-03](./notes/lesson-03.md) | [lab-02](./labs/lab-02/) |
| 04 | Basic logic gates | [lesson-04](./notes/lesson-04.md) | [lab-01](./labs/lab-01/) · [lab-03](./labs/lab-03/) |
| 05 | Boolean algebra and truth tables | [lesson-05](./notes/lesson-05.md) | [lab-04](./labs/lab-04/) |
| 06 | Karnaugh maps | [lesson-06](./notes/lesson-06.md) | [lab-04](./labs/lab-04/) |
| 07 | Applied Karnaugh maps and hierarchical design | [lesson-07](./notes/lesson-07.md) | [lab-05](./labs/lab-05/) |
| 08 | Encoders, decoders and code converters | [lesson-08](./notes/lesson-08.md) | [lab-06](./labs/lab-06/) |
| 09 | Multiplexers | [lesson-09](./notes/lesson-09.md) | [lab-07](./labs/lab-07/) |
| 10 | Demultiplexers | [lesson-10](./notes/lesson-10.md) | — |

[Lab 08](./labs/lab-08/) (4-bit comparator) has no related lesson notes.

### Assignments

| Assignment | What it does | Files |
| :--------- | :----------- | :---- |
| 01 | Turns on a pump when at most one of the four level sensors is active | [statement](./assignments/assignment-01/instructions.md) · [circuit](./assignments/assignment-01/circuit/src/) |
| 02 | Shows on a 7-segment display which of four switches is on, with priority D > C > B > A | [statement](./assignments/assignment-02/instructions.md) · [circuit](./assignments/assignment-02/circuit/) |


## Running locally

You will need [Icarus Verilog](https://steveicarus.github.io/iverilog/) to simulate and [GTKWave](https://gtkwave.sourceforge.net/) to view the waveforms.

### Labs

Run the commands from the exercise folder, because the testbenches save the waveforms in `sim/`:

```bash
cd labs/lab-05/adder_3b
mkdir -p sim
iverilog -o sim/simulation.vvp *.v
vvp sim/simulation.vvp
gtkwave sim/adder_3b_tb.vcd
```

Activity 04 of lab 07 is set up for the board, so it uses the Makefile:

```bash
cd labs/lab-07/act-04
make view       # compile, simulate and open GTKWave
```

### Assignments

Assignment 01 uses the Makefile:

```bash
cd assignments/assignment-01/circuit
make view       # compile, simulate and open GTKWave
```

Assignment 02 keeps its testbenches in a separate folder:

```bash
cd assignments/assignment-02/circuit
mkdir -p sim
iverilog -o sim/top.vvp *.v testbenches/top_tb.v
vvp sim/top.vvp
```

### DE10-Lite board

Synthesis requires Quartus Prime. The Makefile expects version 18.1 in `/apps/altera/18.1/`; change the `QUARTUS_*` variables if yours is elsewhere.

To start a new project, copy `makefile/`, set `PROJECT_NAME` in the `Makefile`, list the modules in `src/sources.f` and assign the pins in `pins.tcl`. Then:

```bash
make synth      # create the project and compile it
make pgm        # program the board over USB-Blaster
```

## License

MIT — see [LICENSE](./LICENSE).
