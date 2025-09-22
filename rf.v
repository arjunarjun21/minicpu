// rf.v - Simple 4x8 Register File
module rf (
    input wire clk,
    input wire rst,
    input wire [1:0] ra1, ra2, wa,  // read addr1, read addr2, write addr
    input wire [7:0] wd,            // write data
    input wire we,                  // write enable
    output wire [7:0] rd1, rd2      // read data1, read data2
);

    reg [7:0] regs [0:3];

    // Write
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            regs[0] <= 8'h05;
            regs[1] <= 8'h03;
            regs[2] <= 8'h0F;
            regs[3] <= 8'h0A;
        end else if (we) begin
            regs[wa] <= wd;
        end
    end

    // Read
    assign rd1 = regs[ra1];
    assign rd2 = regs[ra2];

endmodule
