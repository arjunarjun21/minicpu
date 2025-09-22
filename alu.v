// alu.v - Simple 8-bit ALU
module alu (
    input wire [7:0] a,
    input wire [7:0] b,
    input wire [1:0] op,
    output reg [7:0] y
);

    always @(*) begin
        case (op)
            2'b00: y = a + b;   // ADD
            2'b01: y = a - b;   // SUB
            2'b10: y = a & b;   // AND
            2'b11: y = a | b;   // OR
            default: y = 8'h00;
        endcase
    end

endmodule
