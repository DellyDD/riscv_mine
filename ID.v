`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2021/12/12 16:08:03
// Design Name: 
// Module Name: ID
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


module ID(
    rst_n       ,
    opcode      ,
    en_control  
    );
    input rst_n;
    input [6:0] opcode;
    output reg en_control;
                                                                                                                                                              
    always @(*) begin
        if(!rst_n)
        en_control = 'd0;
        else if((opcode == 7'b1100111) ||(opcode == 7'b1101111))
        en_control = 'd1;
        else
        en_control = 'd0;
    end


endmodule
