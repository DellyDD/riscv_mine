`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:26:40 12/01/2021 
// Design Name: 
// Module Name:    data_mem 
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
module data_mem(
	clk               ,
    rst_n             ,
	address           ,
	write_data        ,
	memwrite          ,
	memread           ,
	read_data         

	                    
    );
	input  clk;
	
    input                       rst_n             ;
	input        [31:0]         address           ;
	input        [31:0]         write_data        ;
	input                       memwrite          ;
	input                       memread           ;
	output  reg [31:0]          read_data         ;
     
	   
    reg    [31:0]   m1         ;
    reg    [31:0]   m2         ;
    reg    [31:0]   m3         ;
    reg    [31:0]   m4         ;
    reg    [31:0]   m5         ;
    reg    [31:0]   m6         ;
    reg    [31:0]   m7         ;
    reg    [31:0]   m8         ;
    reg    [31:0]   m9         ;
    reg    [31:0]   m10        ;
    reg    [31:0]   m11        ;
    reg    [31:0]   m12        ;
    reg    [31:0]   m13        ;
    reg    [31:0]   m14        ;
    reg    [31:0]   m15        ;
	
	always@(negedge clk or negedge rst_n) 
	if(!rst_n)
	begin
	m1       <= 'd0;
	m2       <= 'd0;
	m3       <= 'd0;
	m4       <= 'd0;
	m5       <= 'd0;
	m6       <= 'd0;
	m7       <= 'd0;
	m8       <= 'd0;
	m9       <= 'd0;
	m10      <= 'd0;
	m11      <= 'd0;
	m12      <= 'd0;
	m13      <= 'd0;
	m14      <= 'd0;
	m15      <= 'd0;
	end
	else begin
	if(memwrite == 1)
	case(address)
	'd0       :      m1         <=  write_data ;
	'd4       :      m2         <=  write_data ;
	'd8       :      m3         <=  write_data ;
	'd12      :      m4         <=  write_data ;
	'd16      :      m5         <=  write_data ;
	'd20      :      m6         <=  write_data ;
	'd24      :      m7         <=  write_data ;
	'd28      :      m8         <=  write_data ;
	'd32      :      m9         <=  write_data ;
	'd36      :      m10        <=  write_data ;
	'd40      :      m11        <=  write_data ;
	'd44      :      m12        <=  write_data ;
	'd48      :      m13        <=  write_data ;
	'd52      :      m14        <=  write_data ;
	'd56      :      m15        <=  write_data ;
	default:	begin
	m1       <= m1 ;
	m2       <= m2 ;
	m3       <= m3 ;
	m4       <= m4 ;
	m5       <= m5 ;
	m6       <= m6 ;
	m7       <= m7 ;
	m8       <= m8 ;
	m9       <= m9 ;
	m10      <= m10;
	m11      <= m11;
	m12      <= m12;
	m13      <= m13;
	m14      <= m14;
	m15      <= m15;
	end
	endcase
	end

	
	always@(*)
	if(!rst_n)
	read_data = 'd0;
	else begin  if(memread == 1)
	case(address)
	'd0     :     read_data =    m1       ;
	'd4     :     read_data =    m2       ;
	'd8     :     read_data =    m3       ;
	'd12    :     read_data =    m4       ;
	'd16    :     read_data =    m5       ;
	'd20    :     read_data =    m6       ;
	'd24    :     read_data =    m7       ;
	'd28    :     read_data =    m8       ;
	'd32    :     read_data =    m9       ;
	'd36    :     read_data =    m10      ;
	'd40    :     read_data =    m11      ;
	'd44    :     read_data =    m12      ;
	'd48    :     read_data =    m13      ;
	'd52    :     read_data =    m14      ;
	'd56    :     read_data =    m15      ;
	default :     read_data =    'd0      ;
	endcase
	end
    
endmodule
