`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:57:24 12/01/2021 
// Design Name: 
// Module Name:    mux_writedata 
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
module mux_writedata(
    rst_n           ,
    read_data       ,
	alu_out         ,
	memtoreg        ,
	write_data      
    );
    input              rst_n       ;
	input [31:0]       read_data   ;
	input [31:0]       alu_out     ;
	input              memtoreg    ;
	output reg [31:0]  write_data  ;
	
	always@(*)
	if(!rst_n)
	write_data = 'd0;
	else  if(memtoreg == 1)
	write_data = read_data;
	else
	write_data = alu_out ;
	
	

endmodule
