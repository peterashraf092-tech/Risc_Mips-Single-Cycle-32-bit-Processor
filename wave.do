add wave -position insertpoint  \
sim:/riscv_tb/clk \
sim:/riscv_tb/rst_n \
sim:/riscv_tb/wrd \
sim:/riscv_tb/data_adr \
sim:/riscv_tb/mem_write
add wave -position insertpoint  \
sim:/riscv_tb/dut/mips/c/md/op \
sim:/riscv_tb/dut/mips/c/md/memtoreg \
sim:/riscv_tb/dut/mips/c/md/memwrite \
sim:/riscv_tb/dut/mips/c/md/branch \
sim:/riscv_tb/dut/mips/c/md/alusrc \
sim:/riscv_tb/dut/mips/c/md/regdst \
sim:/riscv_tb/dut/mips/c/md/regwrite \
sim:/riscv_tb/dut/mips/c/md/jump \
sim:/riscv_tb/dut/mips/c/md/aluop \
sim:/riscv_tb/dut/mips/c/md/controls
add wave -position insertpoint  \
sim:/riscv_tb/dut/mips/dp/aluout \
sim:/riscv_tb/dut/mips/dp/writedata \
sim:/riscv_tb/dut/mips/dp/readdata \
sim:/riscv_tb/dut/mips/dp/writereg \
sim:/riscv_tb/dut/mips/dp/srca \
sim:/riscv_tb/dut/mips/dp/srcb \
sim:/riscv_tb/dut/mips/dp/result
add wave -position insertpoint  \
sim:/riscv_tb/dut/inst_memm/rd \
sim:/riscv_tb/dut/inst_memm/RAM
add wave -position insertpoint  \
sim:/riscv_tb/dut/data_memm/wr_en \
sim:/riscv_tb/dut/data_memm/addr \
sim:/riscv_tb/dut/data_memm/wd \
sim:/riscv_tb/dut/data_memm/rd
add wave -position insertpoint  \
sim:/riscv_tb/dut/mips/dp/rf/we3 \
sim:/riscv_tb/dut/mips/dp/rf/ra1 \
sim:/riscv_tb/dut/mips/dp/rf/ra2 \
sim:/riscv_tb/dut/mips/dp/rf/wa3 \
sim:/riscv_tb/dut/mips/dp/rf/wd3 \
sim:/riscv_tb/dut/mips/dp/rf/rd1 \
sim:/riscv_tb/dut/mips/dp/rf/rd2
add wave -position insertpoint  \
sim:/riscv_tb/dut/mips/dp/alu_inst/ZeroFlag
add wave -position insertpoint  \
sim:/riscv_tb/dut/mips/dp/pcsrc \
sim:/riscv_tb/dut/mips/dp/alusrc
add wave -position insertpoint  \
sim:/riscv_tb/dut/mips/dp/pcplus4 \
sim:/riscv_tb/dut/mips/dp/pcbranch \
sim:/riscv_tb/dut/mips/dp/signimm \
sim:/riscv_tb/dut/mips/dp/signimmsh