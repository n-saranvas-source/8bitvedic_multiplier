`timescale 1ns / 1ps

module halfadder(sum,cout,a,b);
input a,b;
output sum,cout;

xor(sum,a,b);
and(cout,a,b);

endmodule

//module HalfAdder (
//    input A,
//    input B,
//    output Sum,
//    output Carry
//);
//    assign Sum = A ^ B;
//    assign Carry = A & B;
//endmodule
