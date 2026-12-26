`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 10:17:09 PM
// Design Name: 
// Module Name: main_decoder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module main_decoder(
input [6:0] op,
input      zero,
output reg PCSrc,
output reg branch,
output reg [1:0] ResultSrc,
output reg MemWrite,
output reg ALUSrc,
output reg [1:0] ImmSrc,
output reg RegWrite,
output reg [1:0] alu_op
);

always @(*)
    case(op)
        7'b0110011: begin
            branch = 1'b0;
            ResultSrc = 2'b00;
            MemWrite = 1'b0;
            ALUSrc = 1'b0;
            ImmSrc = 2'b00;
            RegWrite = 1'b1;
            alu_op = 2'b10;
            PCSrc = 1'b0;
        end
        
        7'b0000011: begin
            branch = 1'b0;
            ResultSrc = 2'b01;
            MemWrite = 1'b0;
            ALUSrc = 1'b1;
            ImmSrc = 2'b00;
            RegWrite = 1'b1;
            alu_op = 2'b00;
            PCSrc = 1'b0;
        end
        
        7'b0100011: begin
            branch = 1'b0;
            ResultSrc = 2'b00;
            MemWrite = 1'b1;
            ALUSrc = 1'b1;
            ImmSrc = 2'b01;
            RegWrite = 1'b0;
            alu_op = 2'b00;
            PCSrc = 1'b0;
        end
        
        7'b1100011: begin
            branch = 1'b1;
            ResultSrc = 2'b00;
            MemWrite = 1'b0;
            ALUSrc = 1'b0;
            ImmSrc = 2'b10;
            RegWrite = 1'b0;
            alu_op = 2'b01;
            PCSrc = zero & branch;
        end
        
        7'b1101111: begin
            branch = 1'b0;
            ResultSrc = 2'b10;
            MemWrite = 1'b0;
            ALUSrc = 1'b0;
            ImmSrc = 2'b11;
            RegWrite = 1'b1;
            alu_op = 2'b00;
            PCSrc = 1'b1;
        end
        
        7'b0010011: begin
            branch = 1'b0;
            ResultSrc = 2'b00;
            MemWrite = 1'b0;
            ALUSrc = 1'b1;
            ImmSrc = 2'b00;
            RegWrite = 1'b1;
            alu_op = 2'b11;
            PCSrc = 1'b0;
        end
        
        default: begin
            branch = 1'b0;
            ResultSrc = 2'b00;
            MemWrite = 1'b0;
            ALUSrc = 1'b0;
            ImmSrc = 2'b00;
            RegWrite = 1'b0;
            alu_op = 2'b00;
            PCSrc = 1'b0;
        end
        
    endcase

      
endmodule
















