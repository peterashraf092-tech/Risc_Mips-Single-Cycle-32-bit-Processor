module sl2 #(parameter size = 32 ) (
    input [size-1:0] a,
    output [size-1:0] y
);

    assign y = a<<2;

endmodule
