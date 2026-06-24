// ECE6250 final project
// Zhengyang Zhou, Jielong Cheng

`timescale 1ns/10ps

module mux2 (d0, d1, s, y);
    input        s;
    input  [7:0] d0, d1;
    output [7:0] y;


    // If select signal 's' is 1, output d1. Otherwise, output d0.
    assign y = s ? d1 : d0;

endmodule