// ECE6250 final project
// Zhengyang Zhou, Jielong Cheng

`timescale 1ns/10ps

module alu (a, b, alucont, result);
    input  [7:0] a, b;
    input  [2:0] alucont;
    output [7:0] result;

    reg    [7:0] result;

    wire   [7:0] b2, sum, slt;

    // alucont[2] acts as the subtraction/inversion control bit.
    // If SUB (110) or SLT (111), alucont[2] is 1, so b is inverted.
    assign b2 = alucont[2] ? ~b : b;

    // Core adder logic: a + b OR a + (~b) + 1 (which is a - b)
    // alucont[2] serves as the carry-in (+1) for two's complement.
    assign sum = a + b2 + alucont[2];

    // SLT (Set Less Than) logic: take the sign bit of the subtraction result.
    // assume the MSB sum[7] being 1 means a < b (negative).
    assign slt = {7'b0000000, sum[7]};

    // Combinational logic MUX to select the output based on the lower 2 bits of alucont.
    always @(*) begin
        case (alucont[1:0])
            2'b00: result = a & b;             // AND (alucont = 000)
            2'b01: result = a | b;             // OR  (alucont = 001)
            2'b10: result = sum;                // ADD / SUB (alucont = 010 or 110)
            2'b11: result = slt;               // SLT (alucont = 111)
            default: result = 8'b0;            // Default output is 0
        endcase
    end

endmodule