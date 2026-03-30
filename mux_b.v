`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:39:10 12/03/2021 
// Design Name: 
// Module Name:    mux_b 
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
module mux_b(
    rst_n                ,
    ID_EX_data2          ,
	EX_MEM_aludata       ,
	MEM_WB_data          ,
	mux_b_in             ,
	mux_b_out        
    );
    input                           rst_n            ;
    input          [31:0]           ID_EX_data2          ;
	input          [31:0]           EX_MEM_aludata       ;
	input          [31:0]           MEM_WB_data          ;
	input          [1:0]            mux_b_in            ;
	output    reg  [31:0]           mux_b_out            ;
	
	always@(*)
	if(!rst_n)
	mux_b_out = 'd0;
	else 
	case(mux_b_in)
	2'b00 : mux_b_out = ID_EX_data2; 
	2'b10 : mux_b_out = EX_MEM_aludata;
	2'b01 : mux_b_out = MEM_WB_data;
	default : mux_b_out = ID_EX_data2;
	endcase


endmodule
