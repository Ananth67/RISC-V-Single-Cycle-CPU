`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 09:17:39 PM
// Design Name: 
// Module Name: alu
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


module alu(
    input [31:0] src_a,
    input [31:0] src_b,
    input [2:0] alu_control,
    output wire zero,
    output reg [31:0] alu_result
);

always @(*)
    case(alu_control)
        3'b000: alu_result = src_a + src_b;
        3'b001: alu_result = src_a - src_b;
        3'b010: alu_result = src_a & src_b;
        3'b011: alu_result = src_a | src_b;
        3'b100: alu_result = ($signed(src_a) < $signed(src_b)) ? 32'd1 : 32'd0;
        default: alu_result = 32'd0;
    endcase
    
assign zero = (alu_result == 0);

endmodule




















