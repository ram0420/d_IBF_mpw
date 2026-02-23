# ===============================
#  Icarus Verilog Makefile
# ===============================

TOP      = TwoIBFProgramming_Tb
OUT      = program

SRC = \
	headers.v \
	CRCgenerator.v \
	IBF_Programming.v \
	$(TOP).v

all: run

# 1️⃣ Compile
compile:
	iverilog -g2012 -o $(OUT).vvp $(SRC)

# 2️⃣ Run simulation
run: compile
	vvp $(OUT).vvp

# 3️⃣ Clean generated files
clean:
	rm -f $(OUT) IBF1.txt IBF2.txt *.vcd

# 4️⃣ Re-run cleanly
rerun: clean run
