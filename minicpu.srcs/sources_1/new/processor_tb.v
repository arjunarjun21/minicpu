`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/22/2025 07:17:53 AM
// Design Name: 
// Module Name: processor_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns/1ps

module tb_processor;
    reg clk, rst;
    wire [7:0] led;

    // Instantiate CPU
    processor uut (
        .clk(clk),
        .rst(rst),
        .led(led)
    );

    // Clock generation (100 MHz)
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("cpu_tb.vcd");
        $dumpvars(0, tb_processor);

        // Reset
        rst = 1;
        #20;
        rst = 0;

        // Let the design run enough cycles for the program to execute
        #2000;

        // Do NOT use hierarchical access like uut.RF.regs[...] here.
        // For now, just print top-level observable signals:
        $display("\n--- Simulation finished ---");
        $display("led = %h", led);

        $finish;
    end
endmodule





