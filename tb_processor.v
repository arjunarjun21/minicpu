`timescale 1ns/1ps

module tb_processor;
    reg clk, rst;
    wire [7:0] led;

    // Instantiate the CPU
    processor uut (
        .clk(clk),
        .rst(rst),
        .led(led)
    );

    // Clock generator (10ns period = 100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin
        // Dump waveforms for GTKWave
        $dumpfile("cpu_wave.vcd");
        $dumpvars(0, tb_processor);

        // Apply reset
        rst = 1;
        #20;
        rst = 0;

        // Let CPU run for some cycles
        #200;

        $display("Simulation finished. Final LED value = %h", led);
        $finish;
    end

endmodule
