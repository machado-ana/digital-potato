SHELL := /bin/sh
# --- Project variables ---
PROJECT_NAME = ModuleNameWithoutExtension
TCL_SCRIPT   = pins.tcl
SRC_DIR      = src
SIM_DIR      = sim
OUTPUT_DIR   = .outputs

# strip removes accidental spaces at the beginning or end
TOP_MODULE   = $(strip $(PROJECT_NAME))
TB_MODULE    = $(strip $(PROJECT_NAME))_tb

# If PROJECT_NAME comes from somewhere else, make sure it is also clean
#PROJECT_NAME = inverter

# --- Binaries ---
# CURDIR holds the absolute path of the current folder
PWD          = $(CURDIR)
QUARTUS_SH   = /apps/altera/18.1/quartus/bin/quartus_sh
QUARTUS_MAP  = /apps/altera/18.1/quartus/bin/quartus_map
QUARTUS_FIT  = /apps/altera/18.1/quartus/bin/quartus_fit
QUARTUS_ASM  = /apps/altera/18.1/quartus/bin/quartus_asm
QUARTUS_STA  = /apps/altera/18.1/quartus/bin/quartus_sta
QUARTUS_PGM  = /apps/altera/18.1/quartus/bin/quartus_pgm

.DEFAULT_GOAL := help

# --- FILE DISCOVERY ---
# Extracts the file names from sources.f (removing spaces and comments)
#SRC_FILES = $(shell grep -v '^//' $(SRC_DIR)/sources.f | sed 's/[[:space:]]//g' | tr '\n' ' ')
SRC_FILES = $(shell grep -v '^//' $(SRC_DIR)/sources.f | sed 's/[[:space:]]//g')

## help: Shows this help message.
help:
	@echo "Simulation commands: make compile | make simulate | make view"
	@echo "Hardware commands:   make project | make synth    | make pgm"
	@echo "Cleanup:               make clean"

# --- SIMULATION FLOW (Icarus Verilog) ---

compile:
	@mkdir -p $(OUTPUT_DIR) $(SIM_DIR)
	iverilog -o $(OUTPUT_DIR)/simulation.vvp -f $(SRC_DIR)/sources.f $(SRC_DIR)/$(strip $(TB_MODULE)).v

simulate: compile
	vvp -n $(OUTPUT_DIR)/simulation.vvp

view: simulate
	gtkwave $(SIM_DIR)/$(TB_MODULE).vcd &

# --- HARDWARE FLOW (Quartus) ---

## project: Creates the Quartus project using the absolute path of the script.
project:
	@echo "==> Removing old project files..."
	rm -f $(PROJECT_NAME).qpf $(PROJECT_NAME).qsf
	@echo "==> Creating the base project with TCL..."
	$(QUARTUS_SH) -t "$(PWD)/$(TCL_SCRIPT)" $(PROJECT_NAME)
	@echo "==> Generating the script that adds the files..."
	@echo "project_open $(PROJECT_NAME)" > add_files.tcl
	@# No $(SRC_DIR)/ before $$file because sources.f already has the path
	@for file in $(SRC_FILES); do \
		echo "set_global_assignment -name VERILOG_FILE $$file" >> add_files.tcl; \
	done
	@echo "set_global_assignment -name TOP_LEVEL_ENTITY $(TOP_MODULE)" >> add_files.tcl
	@echo "project_close" >> add_files.tcl
	@echo "==> Adding the files in Quartus..."
	$(QUARTUS_SH) -t add_files.tcl
	@rm -f add_files.tcl
	@echo "==> Project $(PROJECT_NAME) configured successfully!"

## synth: Runs the full compilation flow.
synth: project
	@echo "==> Starting synthesis and implementation..."
	$(QUARTUS_MAP) $(PROJECT_NAME)
	$(QUARTUS_FIT) $(PROJECT_NAME)
	$(QUARTUS_ASM) $(PROJECT_NAME)
	$(QUARTUS_STA) $(PROJECT_NAME)
	@echo "==> Flow finished! The .sof file is in output_files/"

## pgm: Programs the board over USB-Blaster.
pgm:
	$(QUARTUS_PGM) -m jtag -o "p;output_files/$(strip $(PROJECT_NAME)).sof"

## clean: Removes simulation files and Quartus leftovers.
clean:
	@echo "==> Cleaning everything..."
	rm -rf $(SIM_DIR) $(OUTPUT_DIR) db incremental_db output_files
	rm -f *.qpf *.qsf *.qws *.smsg *.summary *.done *.jdi *.pin *.sof

.PHONY: all compile simulate view clean help project synth pgm
