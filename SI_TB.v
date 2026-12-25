`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/25/2026 08:05:14 PM
// Design Name: 
// Module Name: SI_TB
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


module tb_single_cycle;

reg clk;
reg reset;

single_cycle uut (
    .clk(clk),
    .reset(reset)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    reset = 1;
    #20;
    reset = 0;
    #200;

$display("x1 = %0d", uut.rf_inst.register[1]);
$display("x2 = %0d", uut.rf_inst.register[2]);
$display("x3 = %0d", uut.rf_inst.register[3]);
$display("x4 = %0d", uut.rf_inst.register[4]);
$display("x5 = %0d", uut.rf_inst.register[5]);
$display("x6 = %0d", uut.rf_inst.register[6]);
$display("x7 = %0d", uut.rf_inst.register[7]);
$display("x8 = %0d", uut.rf_inst.register[8]);

$display("Memory[1] = %0d", uut.dm_inst.data[1]);

$finish;
end

endmodule

