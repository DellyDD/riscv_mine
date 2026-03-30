`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:47:29 11/30/2021 
// Design Name: 
// Module Name:    Register 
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
module Register(
	//led,
	clk             ,
    rst_n           ,
    read_reg1       , //ins[19:15]
	read_reg2       ,//ins[24:20]
	write_reg       , //ins[11:7]
	write_data      ,
	regwrite        ,
	read_data1      ,
	read_data2      
    );
	//output [4:0] led;
	input clk;
	input          rst_n                     ;
    input  [4:0]   read_reg1                 ;
	input  [4:0]   read_reg2                 ;
	input  [4:0]   write_reg                 ;
	input  [31:0]  write_data                ;
	input          regwrite                  ;
	output  reg [31:0] read_data1            ;
	output  reg [31:0] read_data2            ;
	

	
	reg [31:0] x0;
	reg [31:0] x1;
	reg [31:0] x2;
	reg [31:0] x3;
	reg [31:0] x4;
	reg [31:0] x5;
	reg [31:0] x6;
	reg [31:0] x7;
	reg [31:0] x8;
	reg [31:0] x9;
	reg [31:0] x10;
	reg [31:0] x11;
	reg [31:0] x12;
	reg [31:0] x13;
	reg [31:0] x14;
	reg [31:0] x15;
	reg [31:0] x16;
	reg [31:0] x17;
	reg [31:0] x18;
	reg [31:0] x19;
	reg [31:0] x20;
	reg [31:0] x21;
	reg [31:0] x22;
	reg [31:0] x23;
	reg [31:0] x24;
	reg [31:0] x25;
	reg [31:0] x26;
	reg [31:0] x27;
	reg [31:0] x28;
	reg [31:0] x29;
	reg [31:0] x30;
	reg [31:0] x31;
	
	always@(negedge clk or negedge rst_n)
	if(!rst_n)begin
	x0       <=       32'd0   ;
	x1       <=       32'd0   ;
	x2       <=       32'd0   ;
	x3       <=       32'd0   ;
	x4       <=       32'd0   ;
	x5       <=       32'd0   ;
	x6       <=       32'd0   ;
	x7       <=       32'd0   ;
	x8       <=       32'd0   ;
	x9       <=       32'd0   ;
	x10      <=       32'd0   ;
	x11      <=       32'd0   ;
	x12      <=       32'd0   ;
	x13      <=       32'd0   ;
	x14      <=       32'd0   ;
	x15      <=       32'd0   ;
	x16      <=       32'd0   ;
	x17      <=       32'd0   ;
	x18      <=       32'd0   ;
	x19      <=       32'd0   ;
	x20      <=       32'd0   ;
	x21      <=       32'd0   ;
	x22      <=       32'd0   ;
	x23      <=       32'd0   ;
	x24      <=       32'd0   ;
	x25      <=       32'd0   ;
	x26      <=       32'd0   ;
	x27      <=       32'd0   ;
	x28      <=       32'd0   ;
	x29      <=       32'd0   ;
	x30      <=       32'd0   ;
	x31      <=       32'd0   ;
	end
	else if(regwrite)begin
	case(write_reg)
	5'd0        :      x0       <=       'd0   ;
	5'd1        :      x1       <=       write_data   ;
	5'd2        :      x2       <=       write_data   ;
	5'd3        :      x3       <=       write_data   ;
	5'd4        :      x4       <=       write_data   ;
	5'd5        :      x5       <=       write_data   ;
	5'd6        :      x6       <=       write_data   ;
	5'd7        :      x7       <=       write_data   ;
	5'd8        :      x8       <=       write_data   ;
	5'd9        :      x9       <=       write_data   ;
	5'd10       :      x10      <=       write_data   ;
	5'd11       :      x11      <=       write_data   ;
	5'd12       :      x12      <=       write_data   ;
	5'd13       :      x13      <=       write_data   ;
	5'd14       :      x14      <=       write_data   ;
	5'd15       :      x15      <=       write_data   ;
	5'd16       :      x16      <=       write_data   ;
	5'd17       :      x17      <=       write_data   ;
	5'd18       :      x18      <=       write_data   ;
	5'd19       :      x19      <=       write_data   ;
	5'd20       :      x20      <=       write_data   ;
	5'd21       :      x21      <=       write_data   ;
	5'd22       :      x22      <=       write_data   ;
	5'd23       :      x23      <=       write_data   ;
	5'd24       :      x24      <=       write_data   ;
	5'd25       :      x25      <=       write_data   ;
	5'd26       :      x26      <=       write_data   ;
	5'd27       :      x27      <=       write_data   ;
	5'd28       :      x28      <=       write_data   ;
	5'd29       :      x29      <=       write_data   ;
	5'd30       :      x30      <=       write_data   ;
	5'd31       :      x31      <=       write_data   ;
	endcase                            
	end
	
	always@(*)
	if(!rst_n)
	read_data1 = 32'd0;
	else begin
	case(read_reg1)
	5'd0        :      read_data1      =     x0     ;
	5'd1        :      read_data1      =     x1     ;
	5'd2        :      read_data1      =     x2     ;
	5'd3        :      read_data1      =     x3     ;
	5'd4        :      read_data1      =     x4     ;
	5'd5        :      read_data1      =     x5     ;
	5'd6        :      read_data1      =     x6     ;
	5'd7        :      read_data1      =     x7     ;
	5'd8        :      read_data1      =     x8     ;
	5'd9        :      read_data1      =     x9     ;
	5'd10       :      read_data1      =     x10    ;
	5'd11       :      read_data1      =     x11    ;
	5'd12       :      read_data1      =     x12    ;
	5'd13       :      read_data1      =     x13    ;
	5'd14       :      read_data1      =     x14    ;
	5'd15       :      read_data1      =     x15    ;
	5'd16       :      read_data1      =     x16    ;
	5'd17       :      read_data1      =     x17    ;
	5'd18       :      read_data1      =     x18    ;
	5'd19       :      read_data1      =     x19    ;
	5'd20       :      read_data1      =     x20    ;
	5'd21       :      read_data1      =     x21    ;
	5'd22       :      read_data1      =     x22    ;
	5'd23       :      read_data1      =     x23    ;
	5'd24       :      read_data1      =     x24    ;
	5'd25       :      read_data1      =     x25    ;
	5'd26       :      read_data1      =     x26    ;
	5'd27       :      read_data1      =     x27    ;
	5'd28       :      read_data1      =     x28    ;
	5'd29       :      read_data1      =     x29    ;
	5'd30       :      read_data1      =     x30    ;
	5'd31       :      read_data1      =     x31    ;
	default     :      read_data1      =     x0     ;
	endcase
	end
	
	
	always@(*)
	if(!rst_n)
	read_data2 = 32'd0;
	else begin
	case(read_reg2)
	5'd0        :      read_data2      =     x0     ;
	5'd1        :      read_data2      =     x1     ;
	5'd2        :      read_data2      =     x2     ;
	5'd3        :      read_data2      =     x3     ;
	5'd4        :      read_data2      =     x4     ;
	5'd5        :      read_data2      =     x5     ;
	5'd6        :      read_data2      =     x6     ;
	5'd7        :      read_data2      =     x7     ;
	5'd8        :      read_data2      =     x8     ;
	5'd9        :      read_data2      =     x9     ;
	5'd10       :      read_data2      =     x10    ;
	5'd11       :      read_data2      =     x11    ;
	5'd12       :      read_data2      =     x12    ;
	5'd13       :      read_data2      =     x13    ;
	5'd14       :      read_data2      =     x14    ;
	5'd15       :      read_data2      =     x15    ;
	5'd16       :      read_data2      =     x16    ;
	5'd17       :      read_data2      =     x17    ;
	5'd18       :      read_data2      =     x18    ;
	5'd19       :      read_data2      =     x19    ;
	5'd20       :      read_data2      =     x20    ;
	5'd21       :      read_data2      =     x21    ;
	5'd22       :      read_data2      =     x22    ;
	5'd23       :      read_data2      =     x23    ;
	5'd24       :      read_data2      =     x24    ;
	5'd25       :      read_data2      =     x25    ;
	5'd26       :      read_data2      =     x26    ;
	5'd27       :      read_data2      =     x27    ;
	5'd28       :      read_data2      =     x28    ;
	5'd29       :      read_data2      =     x29    ;
	5'd30       :      read_data2      =     x30    ;
	5'd31       :      read_data2      =     x31    ;
	default     :      read_data2      =     x0     ;
	endcase
	end
	
	/*assign led = x31[4:0];*/
	
	
	

endmodule

