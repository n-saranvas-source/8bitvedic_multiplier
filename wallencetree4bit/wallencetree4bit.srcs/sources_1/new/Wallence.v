`timescale 1ns / 1ps

module Wallence(product,cout,a,b);
input [3:0] a,b;
output [6:0] product;
output cout;

wire [15:0]pp;
wire  [5:0]s,c;

//partial_pro pp0(a[0],b[0],pp[0]);
//partial_pro pp1(a[0],b[1],pp[1]);
//partial_pro pp2(a[0],b[2],pp[2]);
//partial_pro pp3(a[0],b[3],pp[3]);
//partial_pro pp4(a[1],b[0],pp[4]);
//partial_pro pp5(a[1],b[1],pp[5]);
//partial_pro pp6(a[1],b[2],pp[6]);
//partial_pro pp7(a[1],b[3],pp[7]);
//partial_pro pp8(a[2],b[0],pp[8]);
//partial_pro pp9(a[2],b[1],pp[9]);
//partial_pro pp10(a[2],b[2],pp[10]);
//partial_pro pp11(a[2],b[3],pp[11]);
//partial_pro pp12(a[3],b[0],pp[12]);
//partial_pro pp13(a[3],b[1],pp[13]);
//partial_pro pp14(a[3],b[2],pp[14]);
//partial_pro pp15(a[3],b[3],pp[15]);

 genvar i, j;
    generate
        for (i = 0; i < 4; i = i + 1) begin: row 
            for (j = 0; j < 4; j = j + 1) begin: col 
                partial_pro pp_gen(.a(a[i]), .b(b[j]), .pp(pp[4*i + j]));
            end
        end
    endgenerate
    
halfadder HA0(s[0],c[0],pp[2],pp[5]);
Fulladder FA0(s[1],c[1],pp[3],pp[6],pp[9]);
Fulladder FA1(s[2],c[2],pp[7],pp[10],pp[13]);

halfadder HA1(s[3],c[3],s[1],pp[12]);
halfadder HA2(s[4],c[4],s[2],c[1]);
Fulladder FA2(s[5],c[5],pp[11],pp[14],c[2]);

CLA_6bit cla(.cout(cout),.s({product[6],product[5],product[4],product[3],product[2],product[1]}),.a({pp[15],s[5],s[4],s[3],s[0],pp[1]}),
.b({c[5],c[4],c[3],c[0],pp[8],pp[4]}),.cin(1'b0));

assign product[0]=pp[0];

endmodule




