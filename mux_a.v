`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    11:38:56 12/03/2021 
// Design Name: 
// Module Name:    mux_a 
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
module mux_a(
    rst_n                ,
    ID_EX_data1          ,
	EX_MEM_aludata       ,
	MEM_WB_data          ,
	mux_a_in             ,
	mux_a_out        
	
    );
    input                    rst_n            ;
    input   [31:0]           ID_EX_data1          ;
	input   [31:0]           EX_MEM_aludata       ;
	input   [31:0]           MEM_WB_data          ;
	input   [1:0]            mux_a_in            ;
	output    reg  [31:0]    mux_a_out            ;
	
	always@(*)
	if(!rst_n)
	mux_a_out = 'd0;
	else 
	case(mux_a_in)
	2'b00 : mux_a_out = ID_EX_data1; 
	2'b10 : mux_a_out = EX_MEM_aludata;
	2'b01 : mux_a_out = MEM_WB_data;
	default : mux_a_out = ID_EX_data1;
	endcase
	
	

endmodule
