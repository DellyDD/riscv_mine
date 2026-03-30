`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:50:58 11/30/2021 
// Design Name: 
// Module Name:    alu_control 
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
module alu_control(
     rst_n           ,
	 funct           , //[30,14-12]
	 aluop           ,
	 alu_con         
    );
     input               rst_n       ;
     input      [3:0]    funct      ;
     input      [1:0]    aluop       ;
     output reg [3:0]    alu_con     ;
    
	always@(*)
	if(!rst_n)
	alu_con = 4'b1111;
	else  begin
	case({aluop,funct})
	6'b00_0110 : alu_con = 4'b0001; //ori(I) 00_1110
	6'b11_0010 : alu_con = 4'b0010;//sw (s) 
	6'b10_0000 : alu_con = 4'b0010;//add
	6'b10_1000 : alu_con = 4'b0110;//sub
	6'b10_0110 : alu_con = 4'b0001;//or
	6'b10_0111 : alu_con = 4'b0000;//and
	6'b10_0001 : alu_con = 4'b1000;//mul funct3 000改为001
	6'b00_0000 : alu_con = 4'b0010;//addi 00_0000
	6'b00_0001 : alu_con = 4'b0100;//slli 00_1001
	6'b00_0101 : alu_con = 4'b1001;//srli 
	6'b00_0010 : alu_con = 4'b0010;//lw
    6'b01_0000 : alu_con = 4'b0010;//jal 
	default :alu_con = 4'b1111;
	endcase
	end
	
	
endmodule
