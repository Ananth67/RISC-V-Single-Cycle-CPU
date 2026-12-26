`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/25/2026 12:31:12 AM
// Design Name: 
// Module Name: single_cycle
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


module single_cycle(
input clk,
input reset,
output wire [31:0] PC_out,
output wire [31:0] alu_result_out,
output wire [31:0] write_data_out,
output wire        MemWrite_out
);

wire [31:0] instr;
wire [31:0] PC;
wire [31:0] PCNext;
wire [31:0] PCPlus4;
wire [31:0] PCTarget;
wire [31:0] src_a;
wire [31:0] src_b;
wire [31:0] RD1;
wire [31:0] RD2;
wire [31:0] Imm_extend;
wire [31:0] alu_result;
wire [31:0] RD;
wire [31:0] result;

wire PCSrc;
wire branch;
wire [1:0] ResultSrc;
wire MemWrite;
wire [2:0] ALUControl;
wire [1:0] alu_op;
wire ALUSrc;
wire [1:0] ImmSrc;
wire RegWrite;

wire zero;

program_counter pc_inst(
    .clk(clk),
    .reset(reset),
    .PCSrc(PCSrc),
    .Immext(Imm_extend),
    .PCNext(PCNext),
    .PCPlus4(PCPlus4),
    .PCTarget(PCTarget),
    .PC(PC)
);

instruction_memory im_inst(
    .PC(PC),
    .instr(instr)
);

register_file rf_inst(
    .clk(clk),
    .A1(instr[19:15]),
    .A2(instr[24:20]),
    .A3(instr[11:7]),
    .WE3(RegWrite),
    .WD3(result),
    .RD1(RD1),
    .RD2(RD2)
);

extend ex_inst(
    .Imm_input(instr[31:7]),
    .Imm_src(ImmSrc),
    .Imm_extend(Imm_extend)
);

alu alu_inst(
    .src_a(RD1),
    .src_b(src_b),
    .alu_control(ALUControl),
    .zero(zero),
    .alu_result(alu_result)
);

alu_decoder ad_inst(
    .funct7(instr[30]),
    .funct3(instr[14:12]),
    .alu_op(alu_op),
    .alu_control(ALUControl)
);

main_decoder md_inst(
    .op(instr[6:0]),
    .zero(zero),
    .PCSrc(PCSrc),
    .branch(branch),
    .ResultSrc(ResultSrc),
    .MemWrite(MemWrite),
    .ALUSrc(ALUSrc),
    .ImmSrc(ImmSrc),
    .RegWrite(RegWrite),
    .alu_op(alu_op)
);

data_memory dm_inst(
    .clk(clk),
    .alu_result(alu_result[11:2]),
    .WD(RD2),
    .WE(MemWrite),
    .RD(RD)
);

assign src_b = (ALUSrc == 1'b0) ? RD2 : Imm_extend;
assign result = (ResultSrc == 2'b00) ? (alu_result) :
                (ResultSrc == 2'b01) ? (RD) :
                (ResultSrc == 2'b10) ? (PCPlus4):
                32'd0;
    
assign PC_out         = PC;
assign alu_result_out = alu_result;
assign write_data_out = RD2;
assign MemWrite_out   = MemWrite;

endmodule




































