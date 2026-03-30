               `timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:00:48 11/30/2021 
// Design Name: 
// Module Name:    ID_EX_reg 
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
module ID_EX_reg(
     rst_n                 ,
	 clk                   ,
	 branch                ,
	 memread               ,
	 memtoreg              ,
	 aluop                 ,
	 memwrite              ,
	 alusrc                ,
	 regwrite              ,
	 read_data1            ,
	 read_data2            ,
	 imm                   ,
	 funct                 ,    //in[30] ins[14:12]
	 rd                    ,     //ins[11:7]
	 pc                    ,  
     rs1                   ,
     rs2	               ,
	 ID_EX_branch          ,
	 ID_EX_memread         ,
	 ID_EX_memtoreg        ,
	 ID_EX_aluop           ,
	 ID_EX_memwrite        ,
	 ID_EX_alusrc          ,
	 ID_EX_regwrite        ,
	 ID_EX_read_data1      ,
	 ID_EX_read_data2      ,
	 ID_EX_imm             ,
	 ID_EX_funct           ,
	 ID_EX_pc              ,
	 ID_EX_rd              ,
	 
	 ID_EX_rs1             ,
	 ID_EX_rs2
    );

    input  rst_n                 ;
	input  clk                   ;
	input  branch                ;
	input  memread               ;
	input  memtoreg              ;
	input [1:0] aluop                 ;
	input  memwrite              ;
	input  alusrc                ;
	input  regwrite              ;
	input  [31:0] read_data1            ;
	input  [31:0] read_data2            ;
	input  [31:0] imm                   ;
	input  [3:0]  funct                ;
	input  [4:0]  rd                    ;
	input [31:0] pc;
    output reg [31:0] ID_EX_pc;	
	output   reg           ID_EX_branch           ;
	output   reg           ID_EX_memread          ;
	output   reg           ID_EX_memtoreg         ;
	output   reg [1:0]     ID_EX_aluop           ;
	output   reg           ID_EX_memwrite        ;
	output   reg           ID_EX_alusrc          ;
	output   reg           ID_EX_regwrite        ;
	output   reg [31:0]    ID_EX_read_data1      ;
	output   reg [31:0]    ID_EX_read_data2      ;
	output   reg [31:0]    ID_EX_imm             ;
	output   reg [3:0]     ID_EX_funct          ;
	output   reg [4:0]     ID_EX_rd              ;
	
    input  [4:0]     rs1;
    input  [4:0]     rs2;
    output reg [4:0] ID_EX_rs1;
    output reg [4:0] ID_EX_rs2;
	
	
    always@(posedge clk or negedge rst_n)
    if(!rst_n)begin
    ID_EX_branch     	  <='d0;
	ID_EX_memread         <='d0;
	ID_EX_memtoreg        <='d0;
	ID_EX_aluop           <='d0;
	ID_EX_memwrite        <='d0;
	ID_EX_alusrc          <='d0;
	ID_EX_regwrite        <='d0;
	ID_EX_read_data1      <='d0;
	ID_EX_read_data2      <='d0;
	ID_EX_imm             <='d0;
	ID_EX_funct           <='d0;
    ID_EX_rd              <='d0;
	ID_EX_pc              <='d0;
	ID_EX_rs1             <= 'd0;
	ID_EX_rs2             <= 'd0;
	end
	/*else if((branch==1'b1)&&(memread))begin
	ID_EX_branch       <=  branch                  ;
	ID_EX_memread      <=  memread                 ;
	ID_EX_memtoreg     <=  memtoreg                ;
	ID_EX_aluop        <=  aluop                   ;
	ID_EX_memwrite     <=  memwrite                ;
	ID_EX_alusrc       <=  alusrc                  ;
	ID_EX_regwrite     <=  regwrite                ;
	ID_EX_read_data1   <=  pc              ;
	ID_EX_read_data2   <=  'd4             ;
	ID_EX_imm          <=  imm                     ;
	ID_EX_funct        <=  funct                   ;
	ID_EX_rd           <=  rd                      ;
	ID_EX_pc           <=  pc                      ;
	ID_EX_rs1          <= rs1;
	ID_EX_rs2          <= rs2;	
	end*/
	else begin          
	ID_EX_branch       <=  branch                  ;
	ID_EX_memread      <=  memread                 ;
	ID_EX_memtoreg     <=  memtoreg                ;
	ID_EX_aluop        <=  aluop                   ;
	ID_EX_memwrite     <=  memwrite                ;
	ID_EX_alusrc       <=  alusrc                  ;
	ID_EX_regwrite     <=  regwrite                ;
	ID_EX_read_data1   <=  read_data1              ;
	ID_EX_read_data2   <=  read_data2              ;
	ID_EX_imm          <=  imm                     ;
	ID_EX_funct        <=  funct                   ;
	ID_EX_rd           <=  rd                      ;
	ID_EX_pc           <=  pc                      ;
	ID_EX_rs1          <= rs1;
	ID_EX_rs2          <= rs2;
	end
	
	
	
endmodule
