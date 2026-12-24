`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/24/2026 08:24:03 PM
// Design Name: 
// Module Name: extend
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


module extend(
input      [31:7] Imm_input,
input       [1:0] Imm_src,
output reg [31:0] Imm_extend
);


always @(*)
    case(Imm_src)
        2'b00: Imm_extend = {{20{Imm_input[31]}}, Imm_input[31:20]};
        2'b01: Imm_extend = {{20{Imm_input[31]}}, Imm_input[31:25], Imm_input[11:7]};
        2'b10: Imm_extend = {{20{Imm_input[31]}}, Imm_input[7], Imm_input[30:25], Imm_input[11:8], 1'b0};
        2'b11: Imm_extend = {{12{Imm_input[31]}},Imm_input[19:12], Imm_input[20], Imm_input[30:21], 1'b0};
        default: Imm_extend = 32'd0;
    endcase
        
endmodule



















