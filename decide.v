`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2021/12/12 15:09:26
// Design Name: 
// Module Name: decide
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


module decide(
    rst_n       ,
    en_decide   ,  
    data1       ,
    data2       ,
    funct3      , // 
    out_decide       

    );
    input rst_n;
    input en_decide;
    input [31:0] data1;
    input [31:0] data2;
    output reg out_decide;
    input [2:0] funct3 ;
    always@(*)
    if(!rst_n)
    out_decide = 'd1;
    else
    if(en_decide)
    begin
        case(funct3)
        3'b110 : out_decide = (data1 >= data2) ? 1'b1 : 1'b0; //bltu
        3'b100 : out_decide = (data1 >= data2) ? 1'b1 : 1'b0; //blt
        3'b101 : out_decide = (data1 < data2) ? 1'b1 : 1'b0; //bge
        3'b000 : out_decide = 1'b0;   //jal
        default: out_decide = 1'b1;
        endcase
    end
    else
     out_decide = 'd0;

   
    /*
    always@(*)
    if(!rst_n)
     out_decide = 'd1;
    else if((en_decide)&&(data1>=data2))
     out_decide = 'd1;
    
    else
     out_decide = 'd0;
     */

endmodule
