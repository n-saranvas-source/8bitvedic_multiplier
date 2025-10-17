`timescale 1ns / 1ps

module Fulladder(sum,cout,a,b,cin);

input a,b,cin;
output sum,cout;
wire s,x,y;
xor(s,a,b);
xor(sum,s,cin);
and(x,a,b);
and(y,s,cin);
or(cout,x,y);
endmodule

//module FullAdder (
//    input A,
//    input B,
//    input Cin,
//    output Sum,
//    output Carry
//);
//    assign Sum = A ^ B ^ Cin;
//    assign Carry = (A & B) | (B & Cin) | (A & Cin);
//endmodule
