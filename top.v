// -----------------------------------------------------------------------------
// Copyright (c) 2019-2022 All rights reserved
// -----------------------------------------------------------------------------
// Author 	: lichao 
// Wechat	: 15091626614
// File   	: top.v
// Fouction :
// Create 	: 2022-12-23 18:47:21
// Revise 	: 2022-12-23 19:44:47
// Editor 	: sublime text3, tab size (4)
// -----------------------------------------------------------------------------
`timescale 1ns/1ps
module top(
    clk		,
	rst_n	,
	ins1,
    EX_MEM_alu_out,
    EX_MEM_read_data2,
    EX_MEM_memwrite,
    EX_MEM_memread,
    read_data,
    pc_out
	//led    
    );
output [31:0]  pc_out;
input [31:0]ins1;
output [31:0]EX_MEM_alu_out;
output [31:0]EX_MEM_read_data2;
output [31:0]EX_MEM_memwrite;
output [31:0]EX_MEM_memread;
input [31:0]read_data;  
   
input   clk ;
input 	rst_n	;
//output [4:0] led;
/*wire rst_n;
reg clk;
assign rst_n = !rst;
reg [30:0] cnt;
always @(posedge sclk) begin
	if (!rst_n) begin
	cnt <= 'd0;
	end
	else if (cnt==49_999_999) begin
     cnt <= 'd0;
	end
	else begin
		cnt <= cnt + 1'b1;
	end
end
always @(posedge sclk) begin
	if (!rst_n) begin
	clk=0;
	end
	else if (cnt==49_999_999) begin
	clk =~clk;
	end
end*/
//==================================cpu inst port========================
	//wire [31:0]  pc_out;
	//wire [31:0]  ins1;
	wire [31:0]  IF_ID_pc;  
    wire [31:0]  IF_ID_ins;   
	wire [31:0]  read_data1;
	wire [31:0]  read_data2;
	wire [31:0]  read_data_1;
	wire [31:0]  read_data_2;
	wire         branch    ;
	wire         memread   ;
	wire         memtoreg  ;
	wire [1:0]   aluop1     ;
	wire         memwrite  ;
	wire         alusrc    ;
	wire         regwrite  ;
	wire [31:0]  imm1;
	wire        ID_EX_branch           ;
	wire        ID_EX_memread          ;
	wire        ID_EX_memtoreg         ;
	wire [1:0]  ID_EX_aluop            ;
	wire        ID_EX_memwrite         ;
	wire        ID_EX_alusrc           ;
	wire        ID_EX_regwrite         ;
	wire  [31:0]      ID_EX_read_data1       ;
	wire  [31:0]      ID_EX_read_data2       ;
	wire  [31:0]      ID_EX_imm              ;
	wire  [3:0]     ID_EX_funct            ;
	wire  [4:0]      ID_EX_rd               ;
	wire  [3:0] alu_con;
	wire  [31:0] alu_out;
	//wire                    EX_MEM_memread         ;
	wire                    EX_MEM_memtoreg        ;
	//wire                    EX_MEM_memwrite        ;
	wire                    EX_MEM_regwrite        ;
	//wire    [31:0]                EX_MEM_alu_out         ;
	//wire    [31:0]                EX_MEM_read_data2      ;
	wire   [4:0]                 EX_MEM_rd              ;
	//wire   [31:0] read_data;
	wire    MEM_WB_memtoreg             ;
	wire    MEM_WB_regwrite             ;
	wire  [31:0]  MEM_WB_read_data            ;
	wire  [31:0]   MEM_WB_aluout               ;
	wire  [4:0]   MEM_WB_rd                   ;
	wire  [31:0] write_data; 
    wire  [31:0] ID_EX_pc;
    wire   [31:0] pc_goto;
    wire   [31:0] EX_MEM_pc_goto;
	wire [1:0] mux_a;
	wire [1:0] mux_b;
	wire [31:0] mux_a_out;
	wire [31:0] mux_b_out;
	wire [4:0] ID_EX_rs1   ;
	wire [4:0] ID_EX_rs2   ;
	wire [1:0] mux_a1;
	wire [1:0] mux_b1;
	wire [31:0] mux_a_out1;
	wire [31:0] mux_b_out2;
   

// =========================  inst=================================
	pc u1(      
     .clk   (clk)     ,
	 .rst_n (rst_n)     ,
	 .pcwrite(pcwrite),
	 .pcsrc(en_control1),
	 .out_decide(out_decide),
	 .pc_goto(pc_goto),
	 .pc_out(pc_out)
    );

	/*instruction u2(
    .address   (pc_out),
	.rst_n     (rst_n),
	.ins       (ins1)
    );*/

	IF_ID_reg u3(
	 .clk      (clk),
     .pc       (pc_out) ,
	 .ins      (ins1),
	 .rst_n    (rst_n),
	 .IF_ID_write(IF_ID_write),
	 .IF_flush(IF_flush)   ,
	 .IF_ID_pc (IF_ID_pc) ,
	 .IF_ID_ins(IF_ID_ins)
    );

	Register u4(
	//.led(led),
	.clk        (clk),
    .rst_n      (rst_n)     ,
    .read_reg1  (IF_ID_ins[19:15])     , //ins[19:15]
	.read_reg2  (IF_ID_ins[24:20])     ,//ins[24:20]
	.write_reg  (MEM_WB_rd)     , //ins[11:7]
	.write_data (write_data)     ,
	.regwrite   (MEM_WB_regwrite)     ,
	.read_data1 (read_data_1)     ,    //read_data1
	.read_data2 (read_data_2)     //read_data2
    );

    jal_mux inst_jal(
    .rst_n      (rst_n)   ,
    .data_in1   (read_data_1)   ,
    .data_in2   (read_data_2)   ,
    .if_id_pc   (IF_ID_pc)   ,
    .opcode     (IF_ID_ins[6:0]) ,
    .data_out1  (read_data1)   ,
    .data_out2  (read_data2)
    );
	control u5(
	 .en_control(en_control),
     .rst_n    (rst_n) ,
     .opcode   (IF_ID_ins[6:0]) ,
	 .branch   (branch1) ,
	 .memread  (memread1) ,
	 .memtoreg (memtoreg1) ,
	 .aluop    (aluop1) ,
	 .memwrite (memwrite1) ,
	 .alusrc   (alusrc1) ,
	 .IF_flush (IF_flush)  ,
	 .regwrite (regwrite1)
    );

	imm_gen u6(
    .rst_n(rst_n)          ,
	.IF_ID_ins(IF_ID_ins)  ,
	.imm(imm1)       
    );

	ID_EX_reg u7(
	 .clk               (clk),
     .rst_n             (rst_n)   ,
	 .branch            (branch1)   ,
	 .memread           (memread1)   ,
	 .memtoreg          (memtoreg1)   ,
	 .aluop             (aluop1)   ,
	 .memwrite          (memwrite1)   ,
	 .alusrc            (alusrc1)   ,
	 .regwrite          (regwrite1)   ,
	 .read_data1        (read_data1)   ,
	 .read_data2        (read_data2)   ,
	 .imm               (imm1)   ,
	 .funct             ({IF_ID_ins[30],IF_ID_ins[14:12]})   ,    //ins[30| 14:12]
	 .rd                (IF_ID_ins[11:7])   ,     //ins[11:7]
	 .pc                (IF_ID_pc), 
     .rs1(IF_ID_ins[19:15]),
     .rs2(IF_ID_ins[24:20]),	 
	 .ID_EX_branch      (ID_EX_branch    )   ,
	 .ID_EX_memread     (ID_EX_memread   )   ,
	 .ID_EX_memtoreg    (ID_EX_memtoreg  )   ,
	 .ID_EX_aluop       (ID_EX_aluop     )   ,
	 .ID_EX_memwrite    (ID_EX_memwrite  )   ,
	 .ID_EX_alusrc      (ID_EX_alusrc    )   ,
	 .ID_EX_regwrite    (ID_EX_regwrite  )   ,
	 .ID_EX_read_data1  (ID_EX_read_data1)   ,
	 .ID_EX_read_data2  (ID_EX_read_data2)   ,
	 .ID_EX_imm         (ID_EX_imm       )   ,
	 .ID_EX_funct       (ID_EX_funct     )   ,
	 .ID_EX_pc          (),
	 .ID_EX_rd          (ID_EX_rd        ),
     .ID_EX_rs1(ID_EX_rs1),
     .ID_EX_rs2(ID_EX_rs2)	 
    );

	alu u8(
    .rst_n       (rst_n)           ,
    .read_data1  (mux_a_out)           ,
	.read_data2  (mux_b_out)           ,
	.imm         (ID_EX_imm)           ,
	.alusrc      (ID_EX_alusrc)           ,
	.alu_con     (alu_con)           ,
	.zero        ()           ,
	.alu_out     (alu_out)
    );

	alu_control u9(
     .rst_n   (rst_n)  ,
	 .funct   (ID_EX_funct)       , //ins[30,14-12]
	 .aluop   (ID_EX_aluop)       ,
	 .alu_con (alu_con)       
    );

	EX_MEM_reg u10(
	.clk               (clk),
    .rst_n             (rst_n)    ,
	.ID_EX_branch      (ID_EX_branch)    ,
	.ID_EX_memread     (ID_EX_memread)    ,
	.ID_EX_memtoreg    (ID_EX_memtoreg)    ,
	.ID_EX_memwrite    (ID_EX_memwrite)    ,
	.ID_EX_regwrite    (ID_EX_regwrite)    ,
	.alu_out           (alu_out)    ,
	.zero              ()    ,
	.pc_goto(),
	.read_data2        (mux_b_out)    ,
	.ID_EX_rd          (ID_EX_rd)    ,
	.EX_MEM_branch     (EX_MEM_branch)    , 
	.EX_MEM_memread    (EX_MEM_memread)    , 
	.EX_MEM_memtoreg   (EX_MEM_memtoreg)    , 
	.EX_MEM_memwrite   (EX_MEM_memwrite )    , 
	.EX_MEM_regwrite   (EX_MEM_regwrite)    , 
	.EX_MEM_alu_out    (EX_MEM_alu_out)    ,       
	.EX_MEM_zero       ()    ,       
	.EX_MEM_read_data2 (EX_MEM_read_data2)    ,  
    .EX_MEM_pc_goto(),	
	.EX_MEM_rd         (EX_MEM_rd)     
    );

	/*data_mem u11(
	.clk           (clk),
    .rst_n         (rst_n)    ,
	.address       (EX_MEM_alu_out)    ,
	.write_data    (EX_MEM_read_data2)    ,
	.memwrite      (EX_MEM_memwrite)    ,
	.memread       (EX_MEM_memread)    ,
	.read_data     (read_data)
    );*/


	MEM_WB_reg u12(
	.clk              (clk),
    .rst_n            (rst_n)       ,
	.EX_MEM_memtoreg  (EX_MEM_memtoreg)       ,
	.EX_MEM_regwrite  (EX_MEM_regwrite)       ,
	.read_data        (read_data)       ,
	.EX_MEM_aluout    (EX_MEM_alu_out)       ,
	.EX_MEM_rd        (EX_MEM_rd)       ,
	               
	.MEM_WB_memtoreg  (MEM_WB_memtoreg )       ,
	.MEM_WB_regwrite  (MEM_WB_regwrite )       ,
	.MEM_WB_read_data (MEM_WB_read_data)       ,
	.MEM_WB_aluout    (MEM_WB_aluout   )       ,
	.MEM_WB_rd        (MEM_WB_rd       )
    );

	mux_writedata u13(
    .rst_n       (rst_n)    ,
    .read_data   (MEM_WB_read_data)    ,
	.alu_out     (MEM_WB_aluout)    ,
	.memtoreg    (MEM_WB_memtoreg)    ,
	.write_data  (write_data)    
    );

	pc_goto u14(
    .rst_n(rst_n)      ,
	.pc(IF_ID_pc)      ,
	.opcode(IF_ID_ins[6:0])     ,
	.imm(imm1)         ,
	.pc_goto(pc_goto)
    );

	mux_a u15(
    .rst_n          (rst_n)                 ,
    .ID_EX_data1    (ID_EX_read_data1)      ,
	.EX_MEM_aludata (EX_MEM_alu_out)        ,
	.MEM_WB_data    (write_data)            ,
	.mux_a_in       (mux_a)                 ,
	.mux_a_out      (mux_a_out)  
	
    );

	mux_b u16(
    .rst_n           (rst_n)     ,
    .ID_EX_data2     (ID_EX_read_data2)     ,
	.EX_MEM_aludata  (EX_MEM_alu_out)     ,
	.MEM_WB_data     (write_data)     ,
	.mux_b_in        (mux_b)     ,
	.mux_b_out       (mux_b_out) 
    );

	forwarding u17(
    .rst_n            (rst_n)     ,
	.rs1              (ID_EX_rs1)     ,
	.rs2              (ID_EX_rs2)     ,
	.EX_MEM_rd        (EX_MEM_rd)     ,
	.EX_MEM_regwrite  (EX_MEM_regwrite)     ,
	.MEM_WB_rd        (MEM_WB_rd)     ,
	.MEM_WB_regwrite  (MEM_WB_regwrite)     ,
	.mux_a            (mux_a)     ,
	.mux_b            (mux_b)
    );

	hazard u18(
     .rst_n          (rst_n)     ,
	 .IF_ID_rs1      (IF_ID_ins[19:15])     ,
	 .IF_ID_rs2      (IF_ID_ins[24:20])     ,
	 .ID_EX_rd       (ID_EX_rd)     ,
	 .ID_EX_memread  (ID_EX_memread)     ,
	 .pcwrite        (pcwrite)     ,
	 .IF_ID_write    (IF_ID_write)     ,
	 .en_control     (en_control)
    );

	ID u19(
    .rst_n      (rst_n)           ,
    .opcode     (IF_ID_ins[6:0]) ,
    .en_control (en_control1) 
    );

    decide u20(
   .rst_n     (rst_n)      ,
   .en_decide (en_control1) , 
   .funct3    (IF_ID_ins[14:12]), // 
   .data1     (mux_a_out1) ,
   .data2     (mux_b_out2) ,
   .out_decide(out_decide)      

    );

	forwarding decide1(
    .rst_n           (rst_n)                 ,
	.rs1             (IF_ID_ins[19:15])      ,
	.rs2             (IF_ID_ins[24:20])      ,
	.EX_MEM_rd       (ID_EX_rd)             ,
	.EX_MEM_regwrite (ID_EX_regwrite)       ,
	.MEM_WB_rd       (EX_MEM_rd)            ,
	.MEM_WB_regwrite (EX_MEM_regwrite)       ,
	.mux_a           (mux_a1)                ,
	.mux_b           (mux_b1)
	
    );

	mux_a data1(
    .rst_n           (rst_n)             ,
    .ID_EX_data1     (read_data1)        ,
	.EX_MEM_aludata  (alu_out)    ,
	.MEM_WB_data     (write_data)        ,
	.mux_a_in        (mux_a1)            ,
	.mux_a_out       (mux_a_out1)
	
    );

	mux_b data2(
    .rst_n             (rst_n)            ,
    .ID_EX_data2       (read_data2)       ,
	.EX_MEM_aludata    (alu_out)   ,
	.MEM_WB_data       (write_data)       ,
	.mux_b_in          (mux_b1)           ,
	.mux_b_out         (mux_b_out2)
    );

endmodule
