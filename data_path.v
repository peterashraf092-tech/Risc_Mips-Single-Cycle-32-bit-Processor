module datapath #(parameter size = 32 ) (
    input clk , rst,
    input memtoreg , pcsrc ,
    input alusrc, regdst,
    input regwrite, jump,
    input [2:0] alucontrol,

    output zero ,
    output [size-1:0] pc,
    input [size-1:0] instr,
    output [size-1:0] aluout, writedata,
    input [size-1:0] readdata
    );

    wire [4:0]  writereg;
    wire [size-1:0] pcnext, pcnextbr, pcplus4, pcbranch;
    wire [size-1:0] signimm, signimmsh;
    wire [size-1:0] srca, srcb;
    wire [size-1:0] result;


    // flopr 
    flopr #(32) pcreg(
     .clk(clk),
     .rst(rst),
     .d(pcnext),
     .q(pc)
     );

    //  adder for pc + 4
    adder #(32) pcadd1 (
    .a(pc),
    .b(32'd4),
    .y(pcplus4)
    );

    //  shift-left-2 for sign extension
    sl2 immsh(
    .a(signimm), 
    .y(signimmsh)
    );

    // adder for branch target
    adder #(32) pcadd2(
    .a(pcplus4), 
    .b(signimmsh), 
    .y(pcbranch)
    );

    // Branch MUX
    mux2 #(32) pcbrmux(
    .d0(pcplus4), 
    .d1(pcbranch), 
    .s(pcsrc),
    .y(pcnextbr)
    );

    // Jump MUX (pcnext) - Fixed output port name to .y
    mux2 #(32) pcmux(
    .d0(pcnextbr), 
    .d1({pcplus4[31:28], instr[25:0], 2'b00}), 
    .s(jump), 
    .y(pcnext) 
    );
    
    // Register file logic
    regfile rf(
    .clk(clk),
    .we3(regwrite),
    .ra1(instr[25:21]),
    .ra2(instr[20:16]),
    .wa3(writereg),
    .wd3(result), 
    .rd1(srca), 
    .rd2(writedata)
    );

    mux2 #(5) wrmux(
    .d0(instr[20:16]),
    .d1(instr[15:11]),
    .s(regdst), 
    .y(writereg)
    );

    mux2 #(32) resmux(
    .d0(aluout), 
    .d1(readdata),
    .s(memtoreg), 
    .y(result)
    );

    signext se(
        .a(instr[15:0]), 
        .y(signimm)
    );
    
    mux2 #(32) srcbmux(
    .d0(writedata), 
    .d1(signimm), 
    .s(alusrc),
    .y(srcb)
    );

    //  ALU 
    alu alu_inst(
    .srca(srca), 
    .srcb(srcb), 
    .ALUcontrol(alucontrol),
    .ALUresult(aluout), 
    .ZeroFlag(zero)
    );

endmodule