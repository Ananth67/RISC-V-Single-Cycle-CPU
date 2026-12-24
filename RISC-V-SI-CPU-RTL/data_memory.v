`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 11:31:54 PM
// Design Name: 
// Module Name: data_memory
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


module data_memory(
input clk,
input [11:2] alu_result,
input [31:0] WD,
input WE,
output [31:0] RD
);

reg [31:0] data[1023:0];

integer i;
    initial begin
        for (i = 0; i < 1024; i = i + 1)
            data[i] = 32'b0;
    end

assign RD = data[alu_result];

always @(posedge clk)
    if(WE)
        data[alu_result] <= WD;


endmodule










