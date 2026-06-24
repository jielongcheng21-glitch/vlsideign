// ECE6250 final project
// Zhengyang Zhou, Jielong Cheng

`timescale 1ns/10ps

module regfile (clk, regwrite, ra1, ra2, wa, wd, rd1, rd2);
    // On a READ, takes in addresses on lines: ra1 and ra2
    // Spits out data for those registers on lines: rd1 and rd2
    // On a WRITE, regwrite must equal 1 (to signal a write)
    // Takes in address of register to write to on line: wa
    // Takes in data to write to register on line: wd
    // Only performs a WRITE on posedge of clk

    input        clk;
    input        regwrite;
    input  [2:0] ra1; // 3-bit address of source reg 1 (RS)
    input  [2:0] ra2; // 3-bit address of source reg 2 (RT)
    input  [2:0] wa;  // 3-bit address of destination reg (RD or RT)
    input  [7:0] wd;  // 8-bit data to write to destination
    
    output [7:0] rd1; // 8-bit data to read from RS
    output [7:0] rd2; // 8-bit data to read from RT

    // 2-dimensional register array (8x8) -- holds 8 registers of 8 bits each
    reg [7:0] REGS [7:0];

    // WRITE: Synchronous write on positive edge of clock
    always @(posedge clk) begin
        if (regwrite) begin
            REGS[wa] <= wd;
        end
    end

    // READ: Asynchronous (combinational) read
    // Note: register 0 is hardwired to 0. 
    // The ternary operator checks if the address is non-zero before fetching from REGS.
    assign rd1 = (ra1 != 3'b000) ? REGS[ra1] : 8'b0;
    assign rd2 = (ra2 != 3'b000) ? REGS[ra2] : 8'b0;

endmodule