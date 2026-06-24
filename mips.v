// ECE6250 final project
// Zhengyang Zhou, Jielong Cheng

`timescale 1ns/10ps

module mips (clk, reset, memdata, memread, memwrite, adr, writedata);

    input            clk, reset;
    input      [7:0] memdata;      // Data read from memory
    output           memread;      // Memory read enable
    output           memwrite;     // Memory write enable
    output     [7:0] adr;          // Memory address
    output     [7:0] writedata;    // Data to be written to memory

    // Internal wires for connecting controller and datapath
    wire [31:0] instr;
    wire        zero, alusrca, memtoreg, iord, pcen, regwrite, regdst;
    wire [1:0]  aluop, pcsource, alusrcb;
    wire [3:0]  irwrite;
    wire [2:0]  alucont;

    // --- Main Control Unit Instantiation ---
    controller cont (
        .clk(clk), 
        .reset(reset), 
        .op(instr[31:26]), 
        .zero(zero), 
        .memread(memread), 
        .memwrite(memwrite), 
        .alusrca(alusrca), 
        .memtoreg(memtoreg), 
        .iord(iord), 
        .pcen(pcen), 
        .regwrite(regwrite), 
        .regdst(regdst), 
        .pcsource(pcsource), 
        .alusrcb(alusrcb), 
        .aluop(aluop), 
        .irwrite(irwrite)
    );

    // --- ALU Control Unit Instantiation ---
    // Translates ALUOp and funct field (instr[5:0]) into specific ALU control lines
    alucontrol ac (
        .aluop(aluop), 
        .funct(instr[5:0]), 
        .alucont(alucont)
    );

    // --- Datapath Instantiation ---
    // Implements the actual hardware execution paths 
    datapath dp (
        .clk(clk), 
        .reset(reset), 
        .memdata(memdata), 
        .alusrca(alusrca), 
        .memtoreg(memtoreg), 
        .iord(iord), 
        .pcen(pcen), 
        .regwrite(regwrite), 
        .regdst(regdst), 
        .pcsource(pcsource), 
        .alusrcb(alusrcb), 
        .irwrite(irwrite), 
        .alucont(alucont), 
        .zero(zero), 
        .instr(instr), 
        .adr(adr), 
        .writedata(writedata)
    );

endmodule