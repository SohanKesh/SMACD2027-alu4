PDK_VERILOG = $(PDK_ROOT)/ihp-sg13g2/libs.ref/sg13g2_stdcell/verilog

.PHONY: sim build gls reproduce clean

sim:
	  iverilog -g2012 -o sim_alu src/alu_4bit.v tb/tb_alu_4bit.v
	  vvp sim_alu

build:
	  librelane config.json

gls:
	  iverilog -g2012 -DFUNCTIONAL -o sim_gls $(PDK_VERILOG)/sg13g2_udp.v $(PDK_VERILOG)/sg13g2_stdcell.v runs/*/final/nl/alu_4bit.nl.v tb/tb_alu_4bit.v
	  vvp sim_gls

reproduce: sim build gls
	  @echo "=== FULL REPRODUCTION COMPLETE ==="

clean:
	  rm -f sim_alu sim_gls alu_4bit.vcd