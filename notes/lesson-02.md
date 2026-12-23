# Lesson 02 – Design Flow and Verification

Based on the slides by Professor Gustavo Della Colletta (UNIFEI).

**Topics:** [concepts](#concepts) · [tools](#tools) · [project structure](#project-structure) · [Makefile](#makefile) · [modules](#modules) · [testbenches](#testbenches) · [exercises](#exercises)

## Concepts

- **HDL:** hardware description language, such as Verilog.
- **Simulation:** tests the logical behavior of the circuit on the computer.
- **Synthesis:** turns the code into physical connections, on an FPGA or ASIC.
- **Module:** the building block of Verilog. Like an integrated circuit, it has terminals, can be connected to other modules and can be instantiated inside another module.
- **Testbench:** a module that applies stimuli to another module and checks its outputs.
- **Structural description:** describes the circuit with primitives or data flow. This is the focus of the course; behavioral description is not covered.

## Tools

| Step | Tool | Purpose |
| :--- | :--- | :------ |
| **Edit** | VS Code with the Teros HDL extension | Write the code and view schematics |
| **Simulate** | Icarus Verilog (`iverilog`) | Compile and run the functional simulation |
| **View** | GTKWave | Analyze the waveforms (`.vcd`) |
| **Automate** | `Makefile` | Run all the steps above |

The flow is iterative: edit, simulate, check the waveforms and repeat.

## Project structure

In class, projects are created inside the `Work` folder with the _Create New Templated Folder_ command:

```
project/
├── Makefile                # Automates compilation and simulation
├── README.md               # Project documentation
├── src/                    # Source code (input)
│   ├── inverter.v          # Main module
│   └── inverter_tb.v       # Testbench
├── sim/                    # Simulation results (output)
│   └── inverter_tb.vcd     # Waveforms for GTKWave
└── .outputs/               # Temporary binaries (hidden)
    └── simulation.vvp       # File compiled by Icarus Verilog
```

## Makefile

| Command | What it does |
| :------ | :----------- |
| `make help` | Shows the help message |
| `make all` | Compiles, simulates and opens GTKWave |
| `make compile` | Creates `.outputs/` and compiles the files in `src/` |
| `make simulate` | Runs the simulation and saves the `.vcd` in `sim/` |
| `make view` | Opens the waveforms in GTKWave |
| `make clean` | Deletes the simulation folder and `.outputs/` |

The [template in this repository](../makefile/Makefile) is a later version: it has no `make all`, and `make view` runs every step.

## Modules

A module can be declared in two ways. In the first (ANSI style), the port directions go in the port list:

```verilog
module inverter (
    input a,        // inverter input
    output b        // inverter output
);
    assign b = ~a;  // the output is the complement of the input
endmodule
```

In the second, they go in the body:

```verilog
module inverter (a, b);
    input a;
    output b;
    assign b = ~a;
endmodule
```

## Testbenches

- A testbench module has no terminals.
- It contains an instance of the module under test, usually named `dut` or `uut`.
- The **inputs** of the module under test are connected to `reg` signals (stimuli).
- The **outputs** are connected to `wire` signals (monitoring).

```verilog
`timescale 1ns / 100ps  // time unit / time resolution

module inverter_tb;
    reg a;              // stimulus applied to the input
    wire b;             // monitored output

    // waveform file
    initial begin
        $dumpfile("sim/inverter_tb.vcd");
        $dumpvars(0, inverter_tb);
    end

    // module under test
    inverter uut (
        .a(a),
        .b(b)
    );

    // stimuli and checks
    initial begin
        a = 0;
        #10;            // wait 10 time units
        if (b !== 1) $display("Test 1 failed");
        else         $display("Test 1 passed");
    end
endmodule
```

## Exercises

| Exercise | What it practices | Module |
| :------- | :---------------- | :----- |
| 01 – Inverter | Setting `TOP_MODULE` and `TB_MODULE` in the `Makefile`, running `make all` and viewing `a` and `b` in GTKWave | `inverter` |
| 02 – Second inverter | Adding an input `c` and an output `d`, with both inverters driven by the same stimulus `a` | `inverter` |

After changing the code, run `make clean` and `make all`, then click **reload** in GTKWave to update the waveforms.

Related lab: [lab-00](../labs/lab-00/).
