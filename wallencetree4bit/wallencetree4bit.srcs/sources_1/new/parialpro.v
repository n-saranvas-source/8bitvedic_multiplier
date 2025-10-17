`timescale 1ns / 1ps


module partial_pro(a,b,pp);
input a,b;
output pp;

and(pp,a,b);

endmodule
//module PartialProducts (
//    input [7:0] A,
//    input [7:0] B,
//    output [7:0][7:0] PP
//);
//    genvar i;
//    generate
//        for (i = 0; i < 8; i = i + 1) begin : PP_GEN
//            assign PP[i] = A & {8{B[i]}};
//        end
//    endgenerate
//endmodule
