`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 07:13:41 PM
// Design Name: 
// Module Name: register_file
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


module register_file(
input              clk,
input        [4:0] A1,
input        [4:0] A2,
input        [4:0] A3,
input              WE3,
input       [31:0] WD3,
output wire [31:0] RD1,
output wire [31:0] RD2
);

reg [31:0] register[31:0];

integer i;
    initial begin
        for (i = 0; i < 32; i = i + 1)
            register[i] = 32'b0;
    end

assign RD1 = (A1 == 0) ? 32'b0 : register[A1];
assign RD2 = (A2 == 0) ? 32'b0 : register[A2];

always @(posedge clk)
    if (WE3 && A3 != 0)
        register[A3] <= WD3;
    
endmodule










