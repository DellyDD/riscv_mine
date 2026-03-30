`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:12:50 11/30/2021 
// Design Name: 
// Module Name:    control 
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
module control(
	 en_control ,
     rst_n      ,
     opcode     ,
	 branch     ,
	 memread    ,
	 memtoreg   ,
	 aluop      ,
	 memwrite   ,
	 alusrc     ,
	 IF_flush   ,
	 regwrite
    );
    input                rst_n         ;
	input				 en_control    ;
	input [6:0]          opcode        ;
	output  reg          branch        ;
	output  reg          memread       ;
	output  reg          memtoreg      ;
	output  reg  [1:0]   aluop         ;
	output  reg          memwrite      ;
	output  reg          alusrc        ;
	output  reg          regwrite      ;
	output  reg          IF_flush      ;
    always@(*)
	if(!rst_n)begin
	branch       = 'd0;
	memread      = 'd0;
	memtoreg     = 'd0;
	aluop        = 'd0;
	memwrite     = 'd0;
	alusrc       = 'd0;
	IF_flush     = 'd0;
	regwrite     = 'd0;
	end
	else if(en_control == 1'b1)begin
                branch       =       1'b0  ;
				memread      =       1'b0  ;
				memtoreg     =       1'b0  ;
				aluop        =       2'b00 ;
				memwrite     =       1'b0  ;
				alusrc       =       1'b0  ;
				regwrite     =       1'b0  ;
				IF_flush     = 'd0;
	end 
   else begin
	case(opcode)
	7'b0110011:begin    //R 
				branch       =       1'b0  ;
				memread      =       1'b0  ;
				memtoreg     =       1'b0  ;
				aluop        =       2'b10 ;
				memwrite     =       1'b0  ;
				alusrc       =       1'b0  ;
				regwrite     =       1'b1  ;
				IF_flush     = 'd0;
				end
	7'b0010011: begin    //I型addi 
				branch       =       1'b0  ;
				memread      =       1'b0  ;
				memtoreg     =       1'b0  ;
				aluop        =       2'b00 ;
				memwrite     =       1'b0  ;
				alusrc       =       1'b1  ;
				regwrite     =       1'b1  ;
				IF_flush     = 'd0;
				end
    7'b0000011:begin//I型lw
				branch       =       1'b0  ;
				memread      =       1'b1  ;
				memtoreg     =       1'b1  ;
				aluop        =       2'b00 ;
				memwrite     =       1'b0  ;
				alusrc       =       1'b1  ;
				regwrite     =       1'b1  ;
				IF_flush     = 'd0;
	           end
	7'b0100011:begin //s
				branch       =       1'b0  ;
				memread      =       1'b0  ;
				memtoreg     =       1'b0  ;
				aluop        =       2'b11 ;
				memwrite     =       1'b1  ;
				alusrc       =       1'b1  ;
				regwrite     =       1'b0  ;
				IF_flush     = 'd0;
				end
	7'b1100111:begin //ub
				branch       =       1'b1  ;
				memread      =       1'b0  ;
				memtoreg     =       1'b0  ;
				aluop        =       2'b01 ;
				memwrite     =       1'b0  ;
				alusrc       =       1'b0  ;
				regwrite     =       1'b0  ;
				IF_flush     = 'd1;
				end
	7'b1101111:begin //jal
				branch       =       1'b1  ;
				memread      =       1'b0  ;
				memtoreg     =       1'b0  ;
				aluop        =       2'b01 ;
				memwrite     =       1'b0  ;
				alusrc       =       1'b0  ;
				regwrite     =       1'b1  ;
				IF_flush     =       'd1;
	           end 
	default:begin
	            branch       =     'd0;
	            memread      =     'd0;
	            memtoreg     =     'd0;
	            aluop        =     'd0;
	            memwrite     =     'd0;
	            alusrc       =     'd0;
	            regwrite     =     'd0;
				IF_flush     = 'd0;
            end				
    endcase
    end
endmodule
