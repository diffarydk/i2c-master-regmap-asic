# Makefile -- build / lint / simulate the cold-chain monitor RTL
#
#   make lint   verilator lint of the RTL
#   make sim    compile and run the self-checking testbench (Icarus Verilog)
#   make wave   open the generated waveform (needs gtkwave)
#   make clean  remove build artefacts

IVERILOG ?= iverilog
VVP      ?= vvp
VERILATOR ?= verilator

RTL := src/uart.sv src/ema_filter.sv src/alarm_engine.sv \
       src/i2c_master.sv src/cold_chain_monitor.sv
TB  := tb/i2c_slave_model.sv tb/tb_cold_chain_monitor.sv

OUT := build/tb.out

.PHONY: all lint sim wave clean

all: lint sim

lint:
	$(VERILATOR) --lint-only -Wall -Wno-DECLFILENAME -Wno-WIDTHTRUNC \
	  -Wno-WIDTHEXPAND -Wno-UNUSEDSIGNAL -Wno-BLKSEQ -Wno-PINCONNECTEMPTY \
	  +incdir+src --top-module cold_chain_monitor $(RTL)

sim:
	mkdir -p build
	$(IVERILOG) -g2012 -I src -I tb -o $(OUT) -s tb_cold_chain_monitor $(RTL) $(TB)
	$(VVP) $(OUT)

wave:
	gtkwave ccm.vcd &

clean:
	rm -rf build ccm.vcd
