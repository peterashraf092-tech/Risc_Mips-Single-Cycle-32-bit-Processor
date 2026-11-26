// module signext #(parameter size = 32 ) (
//    input [size-1:7] inst,
//     input [1:0] immsrc , 

//     output reg [size-1:0] immext
// );

//     always @(*) begin
    
//     case (immsrc)
//         2'b00: immext = {{20{inst[31]}} , inst[31:20]}; //I type
//         2'b01: immext = {{20{inst[31]}} , inst[31:25] , inst[11:7]}; //S type  (stores)
//         2'b10: immext = {{20{inst[31]}} , inst[7] , inst[30:25] , inst[11:8] , 1'b0}; //B type  (Branches) 
//         2'b11: immext = {{12{inst[31]}} , inst[19:12] , inst[20] , inst[30:21] , 1'b0}; //J type  (Jal)

//         default: immext <= 32'bx; 
//     endcase

//     end
// endmodule
module signext(input [15:0] a,
output [31:0] y);
assign y = {{16{a[15]}}, a};
endmodule
