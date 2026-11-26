`timescale 1ns / 1ps

module riscv_tb();

    reg clk;
    reg rst_n;

    wire [31:0] wrd , data_adr;
    wire mem_write;

    // Instantiate the Top-Level Processor
    riscv_single dut (
        .clk(clk),
        .rst_n(rst_n),
        .wrd(wrd),
        .data_adr(data_adr),
        .mem_write(mem_write)
    );

    
    initial begin
        // Initialize signals
        clk = 0;
        rst_n = 1;

        #10;
        rst_n = 0;

       
    end


    // Generate Clock (10ns period -> 100 MHz)
    always #5 clk <= ~clk;


    always @ (negedge clk)
        begin
            if(mem_write)begin
             if(data_adr == 84 & wrd == 7)begin
                $display("Simulation succeeded");
                $stop;
    end 
    else if(data_adr != 80)begin
     $display("Simulation failed");
         $stop;
        end
     end
    end
    endmodule
