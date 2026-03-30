`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:06:42 12/01/2021 
// Design Name: 
// Module Name:    EX_MEM_reg 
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
module EX_MEM_reg(
    rst_n                 ,
	clk                   ,
	ID_EX_branch          ,
	ID_EX_memread         ,
	ID_EX_memtoreg        ,
	ID_EX_memwrite        ,
	ID_EX_regwrite        ,
	alu_out               ,
	zero                  ,
	pc_goto               ,
	read_data2            ,
	ID_EX_rd              ,
	EX_MEM_branch         , 
	EX_MEM_memread        , 
	EX_MEM_memtoreg       , 
	EX_MEM_memwrite       , 
	EX_MEM_regwrite       , 
	EX_MEM_alu_out        ,       
	EX_MEM_zero           ,       
	EX_MEM_read_data2     ,
    EX_MEM_pc_goto        ,	
	EX_MEM_rd              
    );
    input                           rst_n                 ;
	input                           clk                   ;
	input                           ID_EX_branch          ;
	input                           ID_EX_memread         ;
	input                           ID_EX_memtoreg        ;
	input                           ID_EX_memwrite        ;
	input                           ID_EX_regwrite        ;
	input     [31:0]                alu_out               ;
	input                           zero                  ;
	input  [31:0]   pc_goto;
	input     [31:0]                read_data2            ;
	input     [4:0]                 ID_EX_rd              ;
	output   reg                      EX_MEM_branch         ;
	output   reg                      EX_MEM_memread        ;
	output   reg                      EX_MEM_memtoreg       ;
	output   reg                      EX_MEM_memwrite       ;
	output   reg                      EX_MEM_regwrite       ;
	output   reg     [31:0]           EX_MEM_alu_out        ;  
	output   reg                      EX_MEM_zero           ;  
	output   reg     [31:0]           EX_MEM_read_data2     ;  
	output   reg     [4:0]            EX_MEM_rd             ;
	output   reg  [31:0] EX_MEM_pc_goto;
	
	always@(posedge clk or negedge rst_n)
	if(!rst_n)begin
	EX_MEM_branch         <= 'd0 ;
	EX_MEM_memread        <= 'd0 ;
	EX_MEM_memtoreg       <= 'd0 ;
	EX_MEM_memwrite       <= 'd0 ;
	EX_MEM_regwrite       <= 'd0 ;
	EX_MEM_alu_out        <= 'd0 ;  
	EX_MEM_zero           <= 'd0 ;  
	EX_MEM_read_data2     <= 'd0 ;  
	EX_MEM_rd             <= 'd0 ;
	EX_MEM_pc_goto  <= 'd0;
	end
	else begin
	EX_MEM_branch     <= ID_EX_branch    ;
	EX_MEM_memread    <= ID_EX_memread   ;
	EX_MEM_memtoreg   <= ID_EX_memtoreg  ;
	EX_MEM_memwrite   <= ID_EX_memwrite  ;
	EX_MEM_regwrite   <= ID_EX_regwrite  ;
	EX_MEM_alu_out    <= alu_out         ;
	EX_MEM_zero       <= zero            ;   
	EX_MEM_read_data2 <= read_data2      ;
    EX_MEM_rd         <= ID_EX_rd        ;
	EX_MEM_pc_goto   <= pc_goto;
	end
	
endmodule                               
