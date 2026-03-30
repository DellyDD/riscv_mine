`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2023/03/13 16:43:08
// Design Name: 
// Module Name: ALL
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


module ALL(clk,rst_n

    );
input    clk ;
input 	rst_n	;
//wire  [4:0] led;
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
//==================================cpu inst port=========================
	wire [31:0]  pc_out;
	wire [31:0]  ins1;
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
	wire                    EX_MEM_memread         ;
	wire                    EX_MEM_memtoreg        ;
	wire                    EX_MEM_memwrite        ;
	wire                    EX_MEM_regwrite        ;
	wire    [31:0]                EX_MEM_alu_out         ;
	wire    [31:0]                EX_MEM_read_data2      ;
	wire   [4:0]                 EX_MEM_rd              ;
	wire   [31:0] read_data;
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
	//wire [31:0] mux_a_out;
	//wire [31:0] mux_b_out;
	wire [4:0] ID_EX_rs1   ;
	wire [4:0] ID_EX_rs2   ;
	//wire [1:0] mux_a1;
	//wire [1:0] mux_b1;
	//wire [31:0] mux_a_out1;
	//wire [31:0] mux_b_out2;
    wire [31:0]address;
    
    
    data_mem u11(
	.clk           (clk),
    .rst_n         (rst_n)    ,
	.address       (EX_MEM_alu_out)    ,
	.write_data    (EX_MEM_read_data2)    ,
	.memwrite      (EX_MEM_memwrite)    ,
	.memread       (EX_MEM_memread)    ,
	.read_data     (read_data)
    );
    
    instruction u2(
    .address   (pc_out),
	.rst_n     (rst_n),
	.ins       (ins1)
    );
    
     top top1(
    .clk	     (clk),
    .pc_out(pc_out),
	.rst_n	(rst_n),
    .ins1(ins1),
    .EX_MEM_alu_out (EX_MEM_alu_out),
    .EX_MEM_read_data2(EX_MEM_read_data2),
    .EX_MEM_memwrite(EX_MEM_memwrite),
   .EX_MEM_memread(EX_MEM_memread),
   .read_data(read_data)
	//.led    (led)

    );
endmodule
