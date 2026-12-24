`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 06:41:48 PM
// Design Name: 
// Module Name: program_counter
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


module program_counter(
input             clk,
input             reset,
input             PCSrc,
input      [31:0] Immext,
output wire [31:0] PCNext,
output wire [31:0] PCPlus4,
output wire [31:0] PCTarget,
output reg [31:0] PC
);



assign PCPlus4 = PC + 32'd4;
assign PCTarget = PC + Immext;
assign PCNext = PCSrc ? PCTarget : PCPlus4;

always @(posedge clk)
    if (reset)
        PC <= 32'd0;
    else
        PC <= PCNext;

endmodule





















