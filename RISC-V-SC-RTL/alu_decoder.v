`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 09:36:01 PM
// Design Name: 
// Module Name: alu_decoder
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


module alu_decoder(
input wire funct7,
input wire [2:0] funct3,
input wire [1:0] alu_op,
output wire [2:0] alu_control
);

assign alu_control = (alu_op == 2'b00) ? 3'b000:
                     (alu_op == 2'b01) ? 3'b001:
                     (alu_op == 2'b10) ? (
                        (funct3 == 3'b000 && funct7 == 1'b0) ? 3'b000:
                        (funct3 == 3'b000 && funct7 == 1'b1) ? 3'b001:
                        (funct3 == 3'b010) ? 3'b100:
                        (funct3 == 3'b110) ? 3'b011:
                        (funct3 == 3'b111) ? 3'b010:
                        3'b000):
                     (alu_op == 2'b11) ? (
                        (funct3 == 3'b000) ? 3'b000:
                        (funct3 == 3'b010) ? 3'b100:
                        (funct3 == 3'b110) ? 3'b011:
                        (funct3 == 3'b111) ? 3'b010:
                        3'b000):
                        3'b000;

endmodule
















