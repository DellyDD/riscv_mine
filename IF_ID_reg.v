`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:43:11 11/30/2021 
// Design Name: 
// Module Name:    IF_ID_reg 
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
module IF_ID_reg(
     clk        ,
     pc         ,
	 ins        ,
	 rst_n      ,
	 IF_ID_write,
	 IF_flush   ,
	 IF_ID_pc   ,
	 IF_ID_ins
    );
	input        clk;
    input [31:0] pc;
	input [31:0] ins;
	input rst_n;
	input  IF_ID_write;
	input  IF_flush;
	output reg [31:0] IF_ID_pc;
	output reg [31:0] IF_ID_ins;

	always@(posedge clk or negedge rst_n)
	if(!rst_n)begin
	IF_ID_ins <= 32'd0;
	IF_ID_pc  <= 32'd0;
	end
	else if(IF_flush == 1)
	begin
	 IF_ID_ins <= 32'd0;
	 IF_ID_pc  <= 32'd0;
	end
	else if(IF_ID_write)begin		
	   IF_ID_ins <= IF_ID_ins; 
	   IF_ID_pc  <= IF_ID_pc;
	end
	 else begin
	   IF_ID_ins <= ins; 
	   IF_ID_pc  <= pc;
	  end
 
	
endmodule
