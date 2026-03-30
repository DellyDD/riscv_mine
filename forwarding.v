`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:43:40 12/03/2021 
// Design Name: 
// Module Name:    forwarding 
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
module forwarding(
    rst_n                  ,
	rs1                    ,
	rs2                    ,
	EX_MEM_rd              ,
	EX_MEM_regwrite        ,
	MEM_WB_rd              ,
	MEM_WB_regwrite        ,
	mux_a                  ,
	mux_b
	
    );
    input                        rst_n                  ;
	input    [4:0]               rs1                    ;
	input    [4:0]               rs2                    ;
	input    [4:0]               EX_MEM_rd              ;
	input                        EX_MEM_regwrite        ;
	input     [4:0]              MEM_WB_rd              ;
	input                        MEM_WB_regwrite        ;
	output    reg   [1:0]  mux_a                  ;
	output    reg   [1:0]  mux_b                  ;
	
	always@(*)
	if(!rst_n)
	mux_a = 'd0;
	else if(EX_MEM_regwrite && (EX_MEM_rd != 0) && (EX_MEM_rd == rs1))
	mux_a = 2'b10;
	else if(MEM_WB_regwrite && MEM_WB_rd != 0 && !(EX_MEM_regwrite && (EX_MEM_rd != 0) && (EX_MEM_rd==rs1)) &&(MEM_WB_rd == rs1))
	mux_a = 2'b01;
	else
	mux_a = 2'b00;
	
	always@(*)
	if(!rst_n)
	mux_b = 'd0;
	else  if(EX_MEM_regwrite && (EX_MEM_rd !=0) && (EX_MEM_rd == rs2))
	mux_b = 2'b10;
	else  if(MEM_WB_regwrite && (MEM_WB_rd !=0) && !(EX_MEM_regwrite && (EX_MEM_rd !=0)&&(EX_MEM_rd==rs2))&&(MEM_WB_rd==rs2))
	mux_b = 2'b01;
	else
	mux_b = 2'b00;
	

endmodule
