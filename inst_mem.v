// inst_mem.v - Tiny instruction memory
module inst_mem (
    input wire clk,
    input wire [3:0] addr,
    output reg [7:0] dout
);

    reg [7:0] mem [0:15];

    initial begin
        mem[0] = 8'b00000000; // ADD
        mem[1] = 8'b00000001; // SUB
        mem[2] = 8'b00000010; // AND
        mem[3] = 8'b00000011; // OR
    end

    always @(posedge clk) begin
        dout <= mem[addr];
    end

endmodule
