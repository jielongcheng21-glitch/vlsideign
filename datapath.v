// ECE6250 final project
// Zhengyang Zhou, Jielong Cheng


`timescale 1ns/10ps

module datapath (clk, reset, memdata, alusrca, memtoreg, iord, pcen, regwrite, regdst, pcsource, alusrcb,
                 irwrite, alucont, zero, instr, adr, writedata);

    input         clk, reset;
    input  [7:0]  memdata;
    input         alusrca, memtoreg, iord, pcen, regwrite, regdst;
    input  [1:0]  pcsource, alusrcb;
    input  [3:0]  irwrite;
    input  [2:0]  alucont;
    
    output        zero;
    output [31:0] instr;
    output [7:0]  adr, writedata;

    parameter CONST_ZERO = 8'b00000000;
    parameter CONST_ONE  = 8'b00000001;

    wire [2:0] ra1, ra2, wa;
    wire [7:0] pc, nextpc, md, rd1, rd2, wd, a, src1, src2, aluresult, aluout, constx4;

    // --- Instruction Decoding and Address Connections ---
    assign constx4 = {instr[5:0], 2'b00};             // Immediate left shifted by 2 (multiply by 4)
    assign ra1 = instr[23:21];                      // Source register 1 (rs)
    assign ra2 = instr[18:16];                       // Source register 2 (rt)

    // Destination register selection (rt or rd)
    mux23   regmux (instr[18:16], instr[13:11], regdst, wa);

    // --- Instruction Register IR (4-byte segmented write) ---
    flopen  ir0 (clk, irwrite[0], memdata[7:0], instr[7:0]);
    flopen  ir1 (clk, irwrite[1], memdata[7:0], instr[15:8]);
    flopen  ir2 (clk, irwrite[2], memdata[7:0], instr[23:16]);
    flopen  ir3 (clk, irwrite[3], memdata[7:0], instr[31:24]);

    // --- Program Counter PC ---
    flopenr pcreg (clk, reset, pcen, nextpc, pc);

    // --- Temporary Registers in Datapath ---
    flop    mdr (clk, memdata, md);                           // Memory data register
    flop    areg (clk, rd1, a);                               // Register A temporary register
    flop    wrd (clk, rd2, writedata);                         // Register B temporary register
    flop    res (clk, aluresult, aluout);                         // ALU output temporary register

    // --- Data Routing Multiplexers (MUX) ---
    mux2    adrmux (pc, aluout, iord, adr);                 // Memory address selection (PC or ALUOut)
    mux2    src1mux (pc, a, alusrca, src1);                  // ALU source operand A selection

    // ALU source operand B selection (4-to-1: Register B, Constant 1, Immediate, Immediate x4)
    mux4    src2mux (writedata, CONST_ONE, instr[7:0], constx4, alusrcb, src2);

    // Next PC address selection (4-to-1: ALU result, ALUOut, Immediate x4 branch target, Constant 0)
    mux4    pcmux (aluresult, aluout, constx4, CONST_ZERO, pcsource, nextpc);

    // Write-back data selection for register file (ALUOut or Memory data)
    mux2    wdmux (aluout, md, memtoreg, wd);

    // --- Core Execution and Storage Unit Instantiations ---
    // Register file
    regfile rf (clk, regwrite, ra1, ra2, wa, wd, rd1, rd2);

    // Arithmetic Logic Unit (ALU)
    alu     alunit (src1, src2, alucont, aluresult);

    // Zero detector
    zerodetect zd (aluresult, zero);

endmodule