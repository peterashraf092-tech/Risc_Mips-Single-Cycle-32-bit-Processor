module mips #(parameter size = 32 )(
    input        clk, reset,
    output [size-1:0] pc,
    input  [size-1:0] instr,
    output        memwrite,
    output [size-1:0] aluout, writedata,
    input  [size-1:0] readdata);

  wire         memtoreg, branch,
               alusrc, regdst, regwrite, jump;
  wire [2:0]   alucontrol;

  controller c(instr[size-1:26], instr[5:0], zero,
               memtoreg, memwrite, pcsrc,
               alusrc, regdst, regwrite, jump,
               alucontrol);
               
  datapath dp (clk, reset, memtoreg, pcsrc,
               alusrc, regdst, regwrite, jump,
               alucontrol,
               zero, pc, instr,
               aluout, writedata, readdata);

endmodule