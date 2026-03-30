`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:58:17 12/02/2021 
// Design Name: 
// Module Name:    pc_goto 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module pc_goto(
    rst_n      ,
	pc         ,
	imm        ,
	opcode     ,
	pc_goto
    );
    input rst_n;
	input [31:0] pc;
	input [31:0] imm;
	input [6:0] opcode;
	output reg [31:0] pc_goto;
	
	always@(*)
	if(!rst_n)
	pc_goto = 'd0;
	else if(opcode == 7'b1101111)
	pc_goto = imm << 'b1;
	else
	pc_goto = pc + (imm <<1'b1);

	

endmodule
