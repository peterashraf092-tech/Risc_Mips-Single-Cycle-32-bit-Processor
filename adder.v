module adder #(parameter size = 32 )(
    input [size-1:0] a , b,
    output [size-1:0] y
);

assign y = a + b;

endmodule
