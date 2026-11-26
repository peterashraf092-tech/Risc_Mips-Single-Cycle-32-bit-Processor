module riscv_single #(parameter size = 32 ) (
    input clk,
    input rst_n,
    output [size-1:0] wrd, data_adr,
    output mem_write
);

    wire [size-1:0] pc, instr, readdata; 

    mips mips (
        .clk(clk),
        .reset(rst_n),
        .pc(pc),
        .instr(instr),
        .memwrite(mem_write),  
        .aluout(data_adr),    
        .writedata(wrd),       
        .readdata(readdata)   
    );

    inst_mem inst_memm(
        pc[7:2], instr
    );

    data_mem data_memm(
        clk, mem_write, data_adr, wrd, readdata
    );

endmodule