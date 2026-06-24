// ECE6250 final project
// Zhengyang Zhou, Jielong Cheng

`timescale 1ns/10ps

module alucontrol (aluop, funct, alucont);
    // this module decodes the 'funct' field from the assembly instruction
    // it then determines the type of instruction it is: R, I, J
    // and creates a 3-bit control line (alucont) for the ALU itself.
    // the ALU will rely only on the alucont line and not the funct line.

    input  [1:0] aluop;
    input  [5:0] funct;
    output [2:0] alucont;
    
    reg    [2:0] alucont;

    always @(*) begin
        case (aluop)
            // ALUOp = 00: Force ADD (Memory address computation, PC+4)
            2'b00: alucont = 3'b010; 
            
            // ALUOp = 01: Force SUB (Branch equality comparison)
            2'b01: alucont = 3'b110; 
            
            // ALUOp = 10: R-type instruction, decode based on 'funct' field
            2'b10: begin
                case (funct)
                    6'b100000: alucont = 3'b010;               // add
                    6'b100010: alucont = 3'b110;               // sub
                    6'b100100: alucont = 3'b000;               // and
                    6'b100101: alucont = 3'b001;               // or
                    6'b101010: alucont = 3'b111;                // slt
                    default:   alucont = 3'b000;                // Default case
                endcase
            end
            
            default: alucont = 3'b000; 
        endcase
    end

endmodule