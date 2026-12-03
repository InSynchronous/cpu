`timescale 1ns / 1ps

module tb_cpu;

    reg clk;
    reg reset;
    wire [1:0] led;  // your LED output

    // Instantiate CPU
    cpu UUT (
        .sysclk(clk),
        .reset(reset),
        .led(led) // connect led if you have it as output
    );

    // Clock generation
    initial clk = 0;
    always #5 clk = ~clk; // 100MHz clock -> period 10ns

    // Reset sequence
    initial begin
        reset = 1;
        #20;
        reset = 0;
    end

    // Run simulation for some time
    initial begin
        #2000; // 2000ns simulation
        $finish;
    end

endmodule
