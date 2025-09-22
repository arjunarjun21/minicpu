// processor.v - Top-level CPU
module processor (
    input wire clk,
    input wire rst,
    output wire [7:0] led
);

    wire [7:0] alu_result;
    wire [7:0] reg_r1, reg_r2;
    wire [7:0] instr;

    // Simple instruction fetch
    inst_mem IMEM (
        .clk(clk),
        .addr(0),       // Always fetch instruction 0 for now
        .dout(instr)
    );

    // Register file
    rf RF (
        .clk(clk),
        .rst(rst),
        .ra1(0),
        .ra2(1),
        .wa(0),
        .wd(alu_result),
        .we(1'b1),
        .rd1(reg_r1),
        .rd2(reg_r2)
    );

    // ALU
    alu ALU (
        .a(reg_r1),
        .b(reg_r2),
        .op(instr[1:0]),  // Use lowest 2 bits of instruction as ALU op
        .y(alu_result)
    );

    // Output register
    assign led = alu_result;

endmodule
