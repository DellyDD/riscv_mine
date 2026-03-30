`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:31:28 11/30/2021 
// Design Name: 
// Module Name:    alu 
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
module alu(
    rst_n                   ,
    read_data1              ,
	read_data2              ,
	imm                     ,
	alusrc                  ,
	alu_con                 ,
	zero                    ,
	alu_out

    );
     input                rst_n           ;
     input       [31:0]   read_data1      ;
     input       [31:0]   read_data2      ;
     input       [31:0]   imm             ;
     input                alusrc          ;
     input       [3:0]    alu_con         ;
     output               zero            ;
     output  reg [31:0]   alu_out         ;

    reg [31:0] alu_in2;
    always@(*)
	if(!rst_n)
	alu_in2 = 'd0;
	else begin
	if(alusrc == 1)
	alu_in2 = imm;
	else 
	alu_in2 = read_data2; 
    end
	
    //assign  zero = (read_data1==alu_in2) ? 1'b1 : 1'b0;
    assign zero = ~(|alu_out);
	
    always@(*)
    if(!rst_n)
    alu_out = 'd0;
    else  begin
    case(alu_con)
    4'b0010 : alu_out = read_data1 + alu_in2;     //
    4'b0110 : alu_out = read_data1 - alu_in2;     //
    4'b0000 : alu_out = read_data1 & alu_in2;    //
    4'b0001 : alu_out = read_data1 | alu_in2;   //
	4'b1000 : alu_out = read_data1 * alu_in2;   //
	4'b0100 : alu_out = read_data1 << alu_in2;  //左移
    4'b1001 : alu_out = read_data1 >> alu_in2; // 右移
    default : alu_out = 'd0;
    endcase
    end





endmodule
