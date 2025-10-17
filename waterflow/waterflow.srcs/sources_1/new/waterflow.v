`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.08.2024 11:34:42
// Design Name: 
// Module Name: waterflow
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


module waterflow(
input clk,
input reset,
input [2:0]s,
output reg fr1,fr2,fr3,dfr

    );
    
   parameter [2:0] d=3'b101,
    c0=3'b100,
    c1=3'b011,
    b0=3'b010,
    b1=3'b001,
   a=3'b000;
   
   reg [2:0] state,next_state;
   always@(*) begin
   case(state)
   a:next_state=s[0]?b1:a;
   b1:next_state=s[1]?c1:s[0]?b1:a;
   b0:next_state=s[1]?c1:s[0]?b0:a;
   c1:next_state=s[2]?d:s[1:0]?c1:b0;
   c0:next_state=s[2]?d:s[1:0]?c0:b0;
   d:next_state=s[2:0]?d:c0;
   default: next_state=3'bxxx;
   endcase
   end
   always@(posedge clk)
   begin
   if(reset)
   state=a;
   else
   state<=next_state;

   end
   always@(*)begin
   case(state)
   a:{fr3,fr2,fr1,dfr}=4'b1111;
   b1:{fr3,fr2,fr1,dfr}=4'b0010;
   b0:{fr3,fr2,fr1,dfr}=4'b0011;
   c1:{fr3,fr2,fr1,dfr}=4'b0110;
   c0:{fr3,fr2,fr1,dfr}=4'b0111;
   d:{fr3,fr2,fr1,dfr}=4'b0000;
   default: {fr3,fr2,fr1,dfr}=4'bxxxx;
   endcase
   end
endmodule
