`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:34:00 12/01/2021 
// Design Name: 
// Module Name:    MEM_WB_reg 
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
module MEM_WB_reg(
    rst_n                    ,
	clk                      ,
	EX_MEM_memtoreg          ,
	EX_MEM_regwrite          ,
	read_data                ,
	EX_MEM_aluout            ,
	EX_MEM_rd                ,
	                         
	MEM_WB_memtoreg          ,
	MEM_WB_regwrite          ,
	MEM_WB_read_data         ,
	MEM_WB_aluout            ,
	MEM_WB_rd
    );                                            
    input             rst_n                       ;
	input             clk                         ;
    input             EX_MEM_memtoreg             ;
    input             EX_MEM_regwrite             ;
    input    [31:0]   read_data                   ;
    input    [31:0]   EX_MEM_aluout               ;
    input    [4:0]    EX_MEM_rd                   ;
                                                  
    output   reg               MEM_WB_memtoreg    ;
    output   reg               MEM_WB_regwrite    ;
    output   reg  [31:0]       MEM_WB_read_data   ;
    output   reg  [31:0]       MEM_WB_aluout      ;
    output   reg  [4:0]        MEM_WB_rd          ;
  //always@(*)   
	 
	always@(posedge clk or negedge rst_n) 
	if(!rst_n) begin
	MEM_WB_memtoreg     <= 'd0;
    MEM_WB_regwrite     <= 'd0;
    MEM_WB_read_data    <= 'd0;
    MEM_WB_aluout       <= 'd0;
    MEM_WB_rd           <= 'd0;
	end                 
    else begin          
	MEM_WB_memtoreg     <=   EX_MEM_memtoreg       ;
	MEM_WB_regwrite     <=   EX_MEM_regwrite       ;
	MEM_WB_read_data    <=   read_data             ;
	MEM_WB_aluout       <=   EX_MEM_aluout         ;
	MEM_WB_rd           <=   EX_MEM_rd             ;
	end
	


endmodule
