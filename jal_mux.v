`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2022/04/01 15:30:34
// Design Name: 
// Module Name: jal_mux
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


module jal_mux(
    rst_n,
    data_in1,
    data_in2,
    if_id_pc,
    opcode,
    data_out1,
    data_out2

    );
    input rst_n;
    input [31:0] data_in1;
    input [31:0] data_in2;
    input [31:0] if_id_pc;
    input [6:0]  opcode;
    output reg [31:0] data_out1;
    output reg [31:0] data_out2;
    
    always@(*)
    if(!rst_n)begin
    data_out1 = 'd0;
    data_out2 = 'd0;
    end
    else if(opcode == 7'b110_1111)begin
    data_out1 = if_id_pc;
    data_out2 = 'd4;
    end
    else
    begin
        data_out1 = data_in1;
        data_out2 = data_in2;
    end
endmodule
