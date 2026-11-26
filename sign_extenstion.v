module signext #(parameter size = 32 ) (
    input [15:0] a,
    output [size-1:0] y
);

    assign y = {{16{a[15]}} , a }; 

endmodule
