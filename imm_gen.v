`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:24:59 11/30/2021 
// Design Name: 
// Module Name:    imm_gen 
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
module imm_gen(
    rst_n          ,
	IF_ID_ins      ,
	imm       
    );
     input             rst_n        ;
	 input [31:0]      IF_ID_ins    ;
	 output reg [31:0] imm;      
    always@(*)
	if(!rst_n)
	imm = 'd0;
	else
	case(IF_ID_ins[6:0])
	7'b000_0011: imm = {{21{IF_ID_ins[31]}},IF_ID_ins[30:20]};                //I LW
	7'b001_0011: imm = {{21{IF_ID_ins[31]}},IF_ID_ins[30:20]};                //I ADDI
	//7'b110_0111: imm = {{21{IF_ID_ins[31]}},IF_ID_ins[30:20]};                //I JALR
	7'b010_0011: imm = {{21{IF_ID_ins[31]}},{IF_ID_ins[30:25],IF_ID_ins[11:7]}};             //S
	7'b011_0111: imm = {IF_ID_ins[31:12],{20{1'b0}}} ;         //U
	7'b110_1111: imm = {{{12{IF_ID_ins[31]}},IF_ID_ins[19:12]},{{IF_ID_ins[20],IF_ID_ins[30:25]},{IF_ID_ins[24:21],1'b0}}} ;                //UJ
	
	7'b110_0111: imm = {{{20{IF_ID_ins[31]}},{IF_ID_ins[7],IF_ID_ins[30:25]}},{IF_ID_ins[11:8],1'b0}} ;  //SB
	endcase
	
	
endmodule
