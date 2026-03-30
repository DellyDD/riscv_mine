           `timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:36:12 11/30/2021 
// Design Name: 
// Module Name:    pc 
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
module pc(
     clk   ,
	 rst_n ,
	 pcwrite,
	 pcsrc,
	 pc_goto,
	 out_decide,
	 pc_out
    );
     input clk;
	 input rst_n;
	 input pcsrc;
	 input pcwrite;
	 input out_decide;
	 input [31:0] pc_goto;
	 output  reg [31:0] pc_out;
	 reg [31:0] pc1;

	
	 always @(posedge clk or negedge rst_n) begin
	 if(!rst_n)
	 pc1 <= 'd0;
	 else if(pcsrc == 1'b1)
	 pc1 <= pc_out;	 
	 end

	 always@(posedge clk or negedge rst_n)
	 if(!rst_n)
	 pc_out <= 'd0;
	 else  if(pcwrite == 1'b1)
	 pc_out <= pc_out;
	 else if(out_decide == 1'b1)
	 pc_out <= pc1;
	 else if(pcsrc == 1'b0)
	 pc_out<= pc_out + 'd4;
	 else
	 pc_out<= pc_goto;
	
	
	
endmodule
