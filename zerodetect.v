// ECE6250 final project
// Zhengyang Zhou, Jielong Cheng

`timescale 1ns/10ps

module zerodetect (a, y);
    input  [7:0] a;
    output       y;

    // The zero flag is 1 if and only if the 8-bit input 'a' is exactly 0.

    assign y = (a == 8'b0);

endmodule