`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2021/12/07 16:14:39
// Design Name: 
// Module Name: hazard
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


module hazard(
     rst_n                ,
	 IF_ID_rs1            ,
	 IF_ID_rs2            ,
	 ID_EX_rd             ,
	 ID_EX_memread        ,
	 pcwrite              ,
	 IF_ID_write          ,
	 en_control
    );
	input                rst_n               ;
	input    [4:0]       IF_ID_rs1           ;
	input    [4:0]       IF_ID_rs2           ;
	input    [4:0]       ID_EX_rd            ;
	input                ID_EX_memread       ;
	output   reg         pcwrite             ;
	output   reg         IF_ID_write         ;
	output   reg         en_control          ;
	
	always@(*)
	if(!rst_n)begin
	pcwrite       = 'd0;
	IF_ID_write   = 'd0;
	en_control    = 'd0;
	end
	else begin
	  if(ID_EX_memread && ((ID_EX_rd == IF_ID_rs1) || (ID_EX_rd == IF_ID_rs2)))begin
	   pcwrite     = 1'b1;
	   IF_ID_write = 1'b1;
	   en_control  = 1'b1;
	   end
	   else
	   begin
	   pcwrite  =    1'b0;
	   IF_ID_write = 1'b0;
	   en_control  = 1'b0;
	   end
	end
	
endmodule
