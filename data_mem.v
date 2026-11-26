module data_mem #(parameter size = 32 , mem_depth = 64)(

    input clk , wr_en ,
    input [size-1:0] addr , wd,

    output [size-1:0] rd
);

    reg [size-1:0] RAM [0:mem_depth-1];



    always @(posedge clk) begin
        if (wr_en)
            RAM[addr[$clog2(mem_depth)+1 : 2]] <= wd;
    end
    
    assign rd = RAM[addr[$clog2(mem_depth)+1 : 2]]; 

endmodule
