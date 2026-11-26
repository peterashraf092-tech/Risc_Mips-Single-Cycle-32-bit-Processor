module regfile #(parameter size = 32 )(
    input clk , we3,
    input [4:0] ra1 , ra2 , wa3,
    input [size-1:0] wd3,
    output [size-1:0] rd1 , rd2
);

    reg [size-1:0] regfile[size-1:0];
    always @(posedge clk) begin
        if(we3)
        regfile[wa3] <= wd3;
    end

    assign rd1 = (ra1 != 0)? regfile[ra1]:0;
    assign rd2 = (ra2 != 0)? regfile[ra2]:0;


endmodule

