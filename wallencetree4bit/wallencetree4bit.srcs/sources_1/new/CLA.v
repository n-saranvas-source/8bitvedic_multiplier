`timescale 1ns / 1ps
module CLA_6bit(cout,s,a,b,cin);

input [5:0]a,b;
input cin;
output cout;
output [5:0]s;
wire p,g;
wire [5:0]pro,gen;
wire c0,c1,c2,c3,c4,c5;

assign s[0]=a[0]^b[0]^cin,
s[1]=a[1]^b[1]^c0,
s[2]=a[2]^b[2]^c1,
s[3]=a[3]^b[3]^c2,
s[4]=a[4]^b[4]^c3,
s[5]=a[5]^b[5]^c4;

assign pro=a|b;
assign gen=a&b;

assign c0=gen[0]|pro[0]&cin,
c1=gen[1]|pro[1]&gen[0]|pro[1]&pro[0]&cin,
c2=gen[2]|pro[2]&gen[1]|pro[2]&pro[1]&gen[0]|pro[2]&pro[1]&pro[0]&cin,
c3=gen[3]|pro[3]&gen[2]|pro[3]&pro[2]&gen[1]|pro[3]&pro[2]&pro[1]&gen[0]|pro[3]&pro[2]&pro[1]&pro[0]&cin,
c4=gen[4]|pro[4]&gen[3]|pro[4]&pro[3]&gen[2]|pro[4]&pro[3]&pro[2]&gen[1]|pro[4]&pro[3]&pro[2]&pro[1]&gen[0]|pro[4]&pro[3]&pro[2]&pro[1]&pro[0]&cin,
c5=gen[5]|pro[5]&gen[4]|pro[5]&pro[4]&gen[3]|pro[5]&pro[4]&pro[3]&gen[2]|pro[5]&pro[4]&pro[3]&pro[2]&gen[1]|pro[5]&pro[4]&pro[3]&pro[2]&pro[1]&gen[0]|pro[5]&pro[4]&pro[3]&pro[2]&pro[1]&pro[0]&cin;
assign g=gen[5]|pro[5]&gen[4]|pro[5]&pro[4]&gen[3]|pro[5]&pro[4]&pro[3]&gen[2]|gen[1]&pro[5]&pro[4]&pro[3]&pro[2]|gen[0]&pro[1]&pro[5]&pro[4]&pro[3]&pro[2];
assign p=pro[0]&pro[1]&pro[2]&pro[3]&pro[4]&pro[5];

assign cout=c5;



endmodule


//`timescale 1ns / 1ps
//module CLA_14bit(cout, s, a, b, cin);

//input [13:0] a, b;
//input cin;
//output cout;
//output [13:0] s;
//wire p, g;
//wire [13:0] pro, gen;
//wire [13:0] c;

//// Sum logic
//assign s[0] = a[0] ^ b[0] ^ cin;
//assign s[1] = a[1] ^ b[1] ^ c[0];
//assign s[2] = a[2] ^ b[2] ^ c[1];
//assign s[3] = a[3] ^ b[3] ^ c[2];
//assign s[4] = a[4] ^ b[4] ^ c[3];
//assign s[5] = a[5] ^ b[5] ^ c[4];
//assign s[6] = a[6] ^ b[6] ^ c[5];
//assign s[7] = a[7] ^ b[7] ^ c[6];
//assign s[8] = a[8] ^ b[8] ^ c[7];
//assign s[9] = a[9] ^ b[9] ^ c[8];
//assign s[10] = a[10] ^ b[10] ^ c[9];
//assign s[11] = a[11] ^ b[11] ^ c[10];
//assign s[12] = a[12] ^ b[12] ^ c[11];
//assign s[13] = a[13] ^ b[13] ^ c[12];

//// Generate and propagate logic
//assign pro = a | b;
//assign gen = a & b;

//// Carry logic
//assign c[0] = gen[0] | (pro[0] & cin);
//assign c[1] = gen[1] | (pro[1] & gen[0]) | (pro[1] & pro[0] & cin);
//assign c[2] = gen[2] | (pro[2] & gen[1]) | (pro[2] & pro[1] & gen[0]) | (pro[2] & pro[1] & pro[0] & cin);
//assign c[3] = gen[3] | (pro[3] & gen[2]) | (pro[3] & pro[2] & gen[1]) | (pro[3] & pro[2] & pro[1] & gen[0]) | (pro[3] & pro[2] & pro[1] & pro[0] & cin);
//assign c[4] = gen[4] | (pro[4] & gen[3]) | (pro[4] & pro[3] & gen[2]) | (pro[4] & pro[3] & pro[2] & gen[1]) | (pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | (pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);
//assign c[5] = gen[5] | (pro[5] & gen[4]) | (pro[5] & pro[4] & gen[3]) | (pro[5] & pro[4] & pro[3] & gen[2]) | (pro[5] & pro[4] & pro[3] & pro[2] & gen[1]) | (pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | (pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);
//assign c[6] = gen[6] | (pro[6] & gen[5]) | (pro[6] & pro[5] & gen[4]) | (pro[6] & pro[5] & pro[4] & gen[3]) | (pro[6] & pro[5] & pro[4] & pro[3] & gen[2]) | (pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & gen[1]) | (pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | (pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);
//assign c[7] = gen[7] | (pro[7] & gen[6]) | (pro[7] & pro[6] & gen[5]) | (pro[7] & pro[6] & pro[5] & gen[4]) | (pro[7] & pro[6] & pro[5] & pro[4] & gen[3]) | (pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & gen[2]) | (pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & gen[1]) | (pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | (pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);
//assign c[8] = gen[8] | 
//              (pro[8] & gen[7]) | 
//              (pro[8] & pro[7] & gen[6]) | 
//              (pro[8] & pro[7] & pro[6] & gen[5]) | 
//              (pro[8] & pro[7] & pro[6] & pro[5] & gen[4]) | 
//              (pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & gen[3]) | 
//              (pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & gen[2]) | 
//              (pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & gen[1]) | 
//              (pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | 
//              (pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);

//assign c[9] = gen[9] | 
//              (pro[9] & gen[8]) | 
//              (pro[9] & pro[8] & gen[7]) | 
//              (pro[9] & pro[8] & pro[7] & gen[6]) | 
//              (pro[9] & pro[8] & pro[7] & pro[6] & gen[5]) | 
//              (pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & gen[4]) | 
//              (pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & gen[3]) | 
//              (pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & gen[2]) | 
//              (pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & gen[1]) | 
//              (pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | 
//              (pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);

//assign c[10] = gen[10] | 
//               (pro[10] & gen[9]) | 
//               (pro[10] & pro[9] & gen[8]) | 
//               (pro[10] & pro[9] & pro[8] & gen[7]) | 
//               (pro[10] & pro[9] & pro[8] & pro[7] & gen[6]) | 
//               (pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & gen[5]) | 
//               (pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & gen[4]) | 
//               (pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & gen[3]) | 
//               (pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & gen[2]) | 
//               (pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & gen[1]) | 
//               (pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | 
//               (pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);

//assign c[11] = gen[11] | 
//               (pro[11] & gen[10]) | 
//               (pro[11] & pro[10] & gen[9]) | 
//               (pro[11] & pro[10] & pro[9] & gen[8]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & gen[7]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & gen[6]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & gen[5]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & gen[4]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & gen[3]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & gen[2]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & gen[1]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | 
//               (pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);

//assign c[12] = gen[12] | 
//               (pro[12] & gen[11]) | 
//               (pro[12] & pro[11] & gen[10]) | 
//               (pro[12] & pro[11] & pro[10] & gen[9]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & gen[8]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & gen[7]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & gen[6]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & gen[5]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & gen[4]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & gen[3]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & gen[2]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & gen[1]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & gen[0]) | 
//               (pro[12] & pro[11] & pro[10] & pro[9] & pro[8] & pro[7] & pro[6] & pro[5] & pro[4] & pro[3] & pro[2] & pro[1] & pro[0] & cin);

//assign cout = c[12];


//endmodule

