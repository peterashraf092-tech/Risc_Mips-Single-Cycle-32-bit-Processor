module pc #(parameter size = 32)(
    input clk , rst_n ,
    input [size-1:0] pc_in,
    output reg [size-1:0] pc_out
);
    parameter Base_instration = 32'b0;
    always @(posedge clk or negedge rst_n) begin
        
        if(!rst_n)
            pc_out<=Base_instration;
        else 
            pc_out<=pc_in;    
    end

endmodule
