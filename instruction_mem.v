module inst_mem #(parameter size = 32 , mem_depth = 64)(
    input [$clog2(mem_depth)-1:0] addr,
    output [size-1:0] rd //read data
);

    reg [size-1:0] RAM [0:mem_depth-1];

    assign rd= RAM[addr]; 

    initial begin
        $readmemh("memfile.dat" , RAM); //load the data from file instmem as hexa
    end


endmodule
