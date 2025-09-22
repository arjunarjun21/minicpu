`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/22/2025 07:16:00 AM
// Design Name: 
// Module Name: processor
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


// ==========================
// 8-bit ALU: ADD, SUB, AND, OR
// ==========================
//=====================================================
// 8-bit Mini-RISC CPU
//=====================================================

module processor (
    input clk,
    input rst,
    output [7:0] led
);

    //============================
    // Internal signals
    //============================
    reg [7:0] pc;
    wire [7:0] instr;
    wire [1:0] alu_op;
    wire reg_we, mem_we;
    wire [1:0] rd_sel;

    wire [7:0] rd1, rd2;
    wire [7:0] alu_result;
    wire [7:0] mem_data;
    wire [7:0] write_back_data;

    //============================
    // Program Counter
    //============================
    always @(posedge clk or posedge rst) begin
        if (rst)
            pc <= 0;
        else
            pc <= pc + 1;
    end

    //============================
    // Instruction Memory
    //============================
    inst_mem IM (
        .addr(pc),
        .instr(instr)
    );

    //============================
    // Control Unit
    //============================
    control_unit CU (
        .instr(instr),
        .alu_op(alu_op),
        .reg_we(reg_we),
        .mem_we(mem_we),
        .rd_sel(rd_sel)
    );

    //============================
    // Register File
    //============================
    reg_file RF (
        .clk(clk),
        .rst(rst),
        .we(reg_we),
        .rd_sel(rd_sel),
        .write_data(write_back_data),
        .rd1(rd1),
        .rd2(rd2)
    );

    //============================
    // ALU
    //============================
    alu ALU (
        .a(rd1),
        .b(rd2),
        .op(alu_op),
        .result(alu_result)
    );

    //============================
    // Data Memory
    //============================
    data_mem DM (
        .clk(clk),
        .addr(pc), // simple: use PC as memory addr
        .we(mem_we),
        .write_data(rd2),
        .read_data(mem_data)
    );

    //============================
    // Write Back Mux
    //============================
    assign write_back_data = (mem_we) ? mem_data : alu_result;

    //============================
    // LED output (debug)
    //============================
    assign led = write_back_data;

endmodule

//=====================================================
// Instruction Memory
//=====================================================
module inst_mem (
    input  [7:0] addr,
    output [7:0] instr
);
    reg [7:0] mem [0:255];

    assign instr = mem[addr];

    initial begin
        if ($value$plusargs("use_program")) $readmemh("program.hex", mem);
    end
endmodule


//=====================================================
// Control Unit
//=====================================================
module control_unit (
    input [7:0] instr,
    output reg [1:0] alu_op,
    output reg reg_we,
    output reg mem_we,
    output reg [1:0] rd_sel
);
    always @(*) begin
        alu_op = 2'b00;
        reg_we = 0;
        mem_we = 0;
        rd_sel = instr[3:2];
        case(instr[7:4])
            4'b0001: begin alu_op=2'b00; reg_we=1; end // ADD
            4'b0010: begin alu_op=2'b01; reg_we=1; end // SUB
            4'b0011: begin alu_op=2'b10; reg_we=1; end // AND
            4'b0100: begin alu_op=2'b11; reg_we=1; end // OR
            4'b0101: begin reg_we=1; end               // LOAD
            4'b0110: begin mem_we=1; end               // STORE
            4'b1110: begin reg_we=0; mem_we=0; end     // HALT
            default: begin alu_op=2'b00; reg_we=0; mem_we=0; end
        endcase
    end
endmodule

//=====================================================
// Register File (4x8-bit)
//=====================================================
module RF (
    input        clk,
    input        we,
    input  [2:0] ra1, ra2, wa,
    input  [7:0] wd,
    output [7:0] rd1, rd2
);
    reg [7:0] regs [0:7];

    assign rd1 = regs[ra1];
    assign rd2 = regs[ra2];

    always @(posedge clk)
        if (we) regs[wa] <= wd;

    // Simulation-only initialization (remove or replace for synthesis)
    initial begin
        // Provide reg_init.hex in your project directory
        if ($value$plusargs("use_reg_init")) $readmemh("reg_init.hex", regs);
    end
endmodule


//=====================================================
// ALU
//=====================================================
module alu (
    input [7:0] a, b,
    input [1:0] op,
    output reg [7:0] result
);
    always @(*) begin
        case(op)
            2'b00: result = a + b;
            2'b01: result = a - b;
            2'b10: result = a & b;
            2'b11: result = a | b;
            default: result = 8'b0;
        endcase
    end
endmodule

//=====================================================
// Data Memory
//=====================================================
module DM (
    input        clk,
    input        we,
    input  [7:0] addr,
    input  [7:0] din,
    output [7:0] dout
);
    reg [7:0] mem [0:255];

    assign dout = mem[addr];

    always @(posedge clk)
        if (we) mem[addr] <= din;

    initial begin
        if ($value$plusargs("use_data_init")) $readmemh("data_mem.hex", mem);
    end
endmodule
