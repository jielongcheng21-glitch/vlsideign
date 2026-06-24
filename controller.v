// ECE6250 final project
// Zhengyang Zhou, Jielong Cheng

`timescale 1ns/10ps

module controller (clk, reset, op, zero, memread, memwrite, alusrca, memtoreg, iord, pcen, regwrite, regdst,
 pcsource, alusrcb, aluop, irwrite);

    // INPUTS
    input [5:0]  op;      // OPCODE
    input        clk, reset;
    input        zero;

    // OUTPUTS
    output reg       alusrca;
    output reg [1:0] alusrcb;
    output reg [1:0] aluop;
    output reg       iord;
    output reg [3:0] irwrite;
    output reg       memread;
    output reg       memwrite;
    output reg       memtoreg;
    output reg [1:0] pcsource;
    output reg       regwrite;
    output reg       regdst;
    
    output           pcen;

    // INTERNAL REGISTERS
    reg branch;
    reg pcwrite;

    // STATES
    reg [3:0] state, nextstate;

    // OPCODES
    parameter R_TYPE = 6'b000000;
    parameter LB     = 6'b100000;
    parameter SB     = 6'b110000;
    parameter BEQ    = 6'b000100;
    parameter J      = 6'b000010;
    parameter ADDI   = 6'b001000; 

    // --- 1. State Register ---
    always @(posedge clk) begin
        if (reset)
            state <= 4'd0;
        else
            state <= nextstate;
    end

    // --- 2. Next State Logic (Combinational) ---
    always @(*) begin
        case (state)
            4'd0: nextstate = 4'd1;
            4'd1: nextstate = 4'd2;
            4'd2: nextstate = 4'd3;
            4'd3: nextstate = 4'd4;
            4'd4: begin
                // Instruction decode / branch target computation
                case (op)
                    LB:     nextstate = 4'd5;
                    SB:     nextstate = 4'd5;
                    R_TYPE: nextstate = 4'd9;
                    BEQ:    nextstate = 4'd11;
                    J:      nextstate = 4'd12;
                    ADDI:   nextstate = 4'd13; 
                    default: nextstate = 4'd0;
                endcase
            end
            4'd5: begin
                case (op)
                    LB:     nextstate = 4'd6;
                    SB:     nextstate = 4'd8;
                    default: nextstate = 4'd0;
                endcase
            end
            4'd6: nextstate = 4'd7; 
            4'd7: nextstate = 4'd0; 
            4'd8: nextstate = 4'd0; 
            4'd9: nextstate = 4'd10; 
            4'd10: nextstate = 4'd0; 
            4'd11: nextstate = 4'd0; 
            4'd12: nextstate = 4'd0; 
            
            
            4'd13: nextstate = 4'd14; 
            4'd14: nextstate = 4'd0;  

            default: nextstate = 4'd0;
        endcase
    end

    // --- 3. Output Logic (Combinational) ---
    always @(*) begin
        // Default values to prevent inferred latches
        alusrca  = 1'b0;
        alusrcb  = 2'b00;
        aluop    = 2'b00;
        iord     = 1'b0;
        irwrite  = 4'b0000;
        memread  = 1'b0; 
        memwrite = 1'b0;
        memtoreg = 1'b0;
        pcsource = 2'b00;
        regwrite = 1'b0;
        regdst   = 1'b0;
        pcwrite  = 1'b0;
        branch   = 1'b0;

        case (state)
            // (IR3 -> IR2 -> IR1 -> IR0)
            4'd0: begin alusrca = 1'b0; iord = 1'b0; irwrite = 4'b1000; alusrcb = 2'b01; aluop = 2'b00; pcwrite = 1'b1; pcsource = 2'b00; memread = 1'b1; end
            4'd1: begin alusrca = 1'b0; iord = 1'b0; irwrite = 4'b0100; alusrcb = 2'b01; aluop = 2'b00; pcwrite = 1'b1; pcsource = 2'b00; memread = 1'b1; end
            4'd2: begin alusrca = 1'b0; iord = 1'b0; irwrite = 4'b0010; alusrcb = 2'b01; aluop = 2'b00; pcwrite = 1'b1; pcsource = 2'b00; memread = 1'b1; end
            4'd3: begin alusrca = 1'b0; iord = 1'b0; irwrite = 4'b0001; alusrcb = 2'b01; aluop = 2'b00; pcwrite = 1'b1; pcsource = 2'b00; memread = 1'b1; end
            
            4'd4: begin alusrca = 1'b0; alusrcb = 2'b11; aluop = 2'b00; end
            4'd5: begin alusrca = 1'b1; alusrcb = 2'b10; aluop = 2'b00; end
            4'd6: begin iord = 1'b1; memread = 1'b1; end
            4'd7: begin regdst = 1'b0; regwrite = 1'b1; memtoreg = 1'b1; end
            4'd8: begin memwrite = 1'b1; iord = 1'b1; end
            4'd9: begin alusrca = 1'b1; alusrcb = 2'b00; aluop = 2'b10; end
            4'd10: begin regdst = 1'b1; regwrite = 1'b1; memtoreg = 1'b0; end
            4'd11: begin alusrca = 1'b1; alusrcb = 2'b00; aluop = 2'b01; branch = 1'b1; pcsource = 2'b01; end
            4'd12: begin pcwrite = 1'b1; pcsource = 2'b10; end
            
            
            4'd13: begin 
                alusrca = 1'b1; alusrcb = 2'b10; aluop = 2'b00; 
            end
            4'd14: begin 
                regdst = 1'b0; regwrite = 1'b1; memtoreg = 1'b0;
            end
        endcase
    end

    // --- 4. PC Enable Logic ---
    assign pcen = pcwrite | (branch & zero);

endmodule